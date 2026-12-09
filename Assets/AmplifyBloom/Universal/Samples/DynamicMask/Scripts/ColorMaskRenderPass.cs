// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using System;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;
#if UNITY_6000_0_OR_NEWER
using UnityEngine.Rendering.RenderGraphModule;
#endif

namespace AmplifyBloom.Universal.DynamicMask
{
	// @diogo: Clears the mask of a RenderColorMask to the outside color and draws the renderers
	// carrying a Dynamic Mask Target over it in the inside color, through the mask shader in Shader
	// override mode, so every renderer keeps its own material properties. Nothing else is drawn:
	// the mask has no depth buffer, each fragment is tested against the camera depth texture
	// instead, which is what keeps whatever hides a masked object out of the mask.
	class ColorMaskRenderPass : ScriptableRenderPass
	{
		private const int OpaquePass = 0;
		private const int TransparentPass = 1;

		private static readonly int InsideColorId = Shader.PropertyToID( "_ColorMaskInside" );
		private static readonly int ScreenSizeId = Shader.PropertyToID( "_ColorMaskScreenSize" );

		// @diogo: The passes Universal shaders draw a camera's color with, so the mask reaches the
		// renderers the camera shows.
		private static readonly ShaderTagId[] ShaderTags =
		{
			new ShaderTagId( "UniversalForward" ),
			new ShaderTagId( "UniversalForwardOnly" ),
			new ShaderTagId( "SRPDefaultUnlit" )
		};

		private RenderColorMask m_mask;

		public ColorMaskRenderPass()
		{
			// @diogo: Right ahead of Amplify Bloom, which reads the mask at After Rendering
			// Transparents. The pipeline schedules the depth copy ahead of the earliest pass that
			// asks for it, which compatibility mode sorts after the transparents and Render Graph
			// records ahead of them, between the skybox and the transparents. Either way the depth
			// holds every opaque, and the mask draws its own transparents.
			renderPassEvent = RenderPassEvent.AfterRenderingTransparents - 1;
		}

		public void Setup( RenderColorMask mask )
		{
			m_mask = mask;

			// @diogo: Makes the pipeline produce the camera depth texture and copy it ahead of this
			// pass.
			ConfigureInput( ScriptableRenderPassInput.Depth );
		}

		private RendererListParams CreateRendererListParams( CullingResults cullResults, Camera camera, RenderQueueRange queueRange, SortingCriteria sortingCriteria, int shaderPass )
		{
			var sortingSettings = new SortingSettings( camera ) { criteria = sortingCriteria };
			var drawingSettings = new DrawingSettings( ShaderTags[ 0 ], sortingSettings )
			{
				overrideShader = m_mask.MaskShader,
				overrideShaderPassIndex = shaderPass,
				perObjectData = PerObjectData.None,
				enableInstancing = true
			};
			for ( int i = 1; i < ShaderTags.Length; i++ )
			{
				drawingSettings.SetShaderPassName( i, ShaderTags[ i ] );
			}

			var filteringSettings = new FilteringSettings( queueRange, -1, DynamicMaskTarget.RenderingLayer );
			return new RendererListParams( cullResults, drawingSettings, filteringSettings );
		}

		private static Vector4 GetScreenSize( RenderTexture target )
		{
			return new Vector4( target.width, target.height, 1.0f / target.width, 1.0f / target.height );
		}

		// @diogo: Both paths draw with the camera's own view and projection, jitter included, the
		// ones its depth texture was rendered with, so the two rasterize alike. They go in once the
		// mask target is bound, and Unity turns the projection into the one for whatever target is
		// bound, flipped where texture rows start at the top. The pipeline itself relies on that,
		// setting them once per camera for textures and the backbuffer alike. So the mask is laid
		// out like the depth texture and the effect's own textures whichever one the camera renders
		// to, and as these are the camera's own matrices, there is nothing to put back afterwards.

		// @diogo: 6000.4 drops compatibility mode altogether, taking the entry point it recorded
		// through with it, so from there on Render Graph is the only path left to record.
#if !UNITY_6000_4_OR_NEWER
#if UNITY_6000_0_OR_NEWER
		// @diogo: The pipeline only walks this while Render Graph is turned off. Carrying the same
		// marking as what it overrides is also what settles the compatibility only members it
		// reaches for.
		[Obsolete( "Compatibility mode only, Render Graph records through RecordRenderGraph." )]
#endif
		public override void Execute( ScriptableRenderContext context, ref RenderingData renderingData )
		{
			ref var renderer = ref renderingData.cameraData.renderer;
			ref var cameraData = ref renderingData.cameraData;

			var opaqueParams = CreateRendererListParams( renderingData.cullResults, cameraData.camera, RenderQueueRange.opaque, SortingCriteria.CommonOpaque, OpaquePass );
			var transparentParams = CreateRendererListParams( renderingData.cullResults, cameraData.camera, RenderQueueRange.transparent, SortingCriteria.CommonTransparent, TransparentPass );
			RendererList opaque = context.CreateRendererList( ref opaqueParams );
			RendererList transparent = context.CreateRendererList( ref transparentParams );

			RenderTexture target = m_mask.MaskTexture;

			CommandBuffer cmd = CommandBufferPool.Get( "Color Mask" );

			cmd.SetGlobalColor( InsideColorId, m_mask.InsideColor );
			cmd.SetGlobalVector( ScreenSizeId, GetScreenSize( target ) );

			CoreUtils.SetRenderTarget( cmd, target, ClearFlag.Color, m_mask.OutsideColor );
			cmd.SetViewProjectionMatrices( cameraData.GetViewMatrix(), cameraData.GetProjectionMatrix() );
			cmd.DrawRendererList( opaque );
			cmd.DrawRendererList( transparent );

			// @diogo: The pipeline only binds the camera target for a pass when it believes another
			// one is bound, and it was never told about the mask.
			cmd.SetRenderTarget( renderer.cameraColorTargetHandle, renderer.cameraDepthTargetHandle );

			context.ExecuteCommandBuffer( cmd );
			CommandBufferPool.Release( cmd );
		}
#endif

#if UNITY_6000_0_OR_NEWER
		private class PassData
		{
			public RendererListHandle Opaque;
			public RendererListHandle Transparent;
			public Matrix4x4 View;
			public Matrix4x4 Projection;
			public Color Inside;
			public Color Outside;
			public Vector4 ScreenSize;
		}

		// @diogo: The graph only takes the mask through a handle, which wraps the component's
		// texture without owning it.
		private RTHandle m_targetHandle;

		public override void RecordRenderGraph( RenderGraph renderGraph, ContextContainer frameData )
		{
			UniversalResourceData resourceData = frameData.Get<UniversalResourceData>();
			UniversalCameraData cameraData = frameData.Get<UniversalCameraData>();
			UniversalRenderingData renderingData = frameData.Get<UniversalRenderingData>();

			// @diogo: Requested through ConfigureInput, only missing when the pipeline could not
			// provide it.
			if ( !resourceData.cameraDepthTexture.IsValid() )
			{
				return;
			}

			RenderTexture target = m_mask.MaskTexture;
			if ( m_targetHandle == null || m_targetHandle.rt != target )
			{
				ReleaseTargetHandle();
				m_targetHandle = RTHandles.Alloc( target );
			}

			using ( var builder = renderGraph.AddRasterRenderPass<PassData>( "Color Mask", out PassData passData ) )
			{
				var opaqueParams = CreateRendererListParams( renderingData.cullResults, cameraData.camera, RenderQueueRange.opaque, SortingCriteria.CommonOpaque, OpaquePass );
				var transparentParams = CreateRendererListParams( renderingData.cullResults, cameraData.camera, RenderQueueRange.transparent, SortingCriteria.CommonTransparent, TransparentPass );

				passData.Opaque = renderGraph.CreateRendererList( opaqueParams );
				passData.Transparent = renderGraph.CreateRendererList( transparentParams );
				passData.View = cameraData.GetViewMatrix();
				passData.Projection = cameraData.GetProjectionMatrix();
				passData.Inside = m_mask.InsideColor;
				passData.Outside = m_mask.OutsideColor;
				passData.ScreenSize = GetScreenSize( target );

				builder.UseRendererList( passData.Opaque );
				builder.UseRendererList( passData.Transparent );
				builder.SetRenderAttachment( renderGraph.ImportTexture( m_targetHandle ), 0, AccessFlags.Write );

				// @diogo: The shader reads the depth through the global the depth copy sets once it
				// has run. Declaring the read is what orders the copy ahead of this pass and keeps
				// it alive.
				builder.UseTexture( resourceData.cameraDepthTexture, AccessFlags.Read );

				// @diogo: Sets the mask globals and the camera matrices.
				builder.AllowGlobalStateModification( true );

				// @diogo: Nothing in the graph reads the mask, Amplify Bloom takes it from the
				// volume.
				builder.AllowPassCulling( false );

				builder.SetRenderFunc( static ( PassData data, RasterGraphContext context ) =>
				{
					var cmd = context.cmd;

					cmd.SetGlobalColor( InsideColorId, data.Inside );
					cmd.SetGlobalVector( ScreenSizeId, data.ScreenSize );

					cmd.ClearRenderTarget( RTClearFlags.Color, data.Outside, 1.0f, 0 );
					cmd.SetViewProjectionMatrices( data.View, data.Projection );
					cmd.DrawRendererList( data.Opaque );
					cmd.DrawRendererList( data.Transparent );
				} );
			}
		}

		private void ReleaseTargetHandle()
		{
			// @diogo: Allocated without ownership, releasing it leaves the component's texture
			// alone.
			if ( m_targetHandle != null )
			{
				RTHandles.Release( m_targetHandle );
				m_targetHandle = null;
			}
		}
#endif

		public void Dispose()
		{
#if UNITY_6000_0_OR_NEWER
			ReleaseTargetHandle();
#endif
			m_mask = null;
		}
	}
}
