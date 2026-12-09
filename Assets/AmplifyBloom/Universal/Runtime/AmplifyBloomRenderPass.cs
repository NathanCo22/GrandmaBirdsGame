// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

#if HAS_UNIVERSAL_RENDER_PIPELINE

using System;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;
#if UNITY_6000_0_OR_NEWER
using UnityEngine.Rendering.RenderGraphModule;
#endif

namespace AmplifyBloom.Universal
{
	class AmplifyBloomRenderPass : ScriptableRenderPass
	{
		private AmplifyBloomResources m_resources;
		private AmplifyBloomInstance m_instance;
		private AmplifyBloomEngine m_engine = new AmplifyBloomEngine();

		public AmplifyBloomRenderPass( AmplifyBloomResources resources )
		{
			renderPassEvent = RenderPassEvent.AfterRenderingTransparents;
			m_resources = resources;
		}

		// @diogo: Null on the Scene View camera, which can't hold an Amplify Bloom Instance component.
		public void Setup( AmplifyBloomInstance instance )
		{
			m_instance = instance;
		}

		// @diogo: Shared by both paths, which differ only in how they get the camera color and the
		// command buffer. The color is an identifier so a Render Graph texture handle and a
		// pipeline target both fit. depthTexture is the camera's resolved setting, with its own
		// override already applied over the pipeline asset's.
		private void RenderBloom( CommandBuffer cmd, Camera camera, RenderTargetIdentifier color, RenderTextureDescriptor descriptor, bool depthTexture )
		{
			var volume = VolumeManager.instance.stack.GetComponent<Universal.AmplifyBloomProfile>();

			var sourceCopyRT = Utils.GetTempRenderTarget( cmd, descriptor );

			cmd.Blit( color, sourceCopyRT );

			// @diogo: Per-camera settings go first, so the volume gets the last word on what both carry.
			if ( m_instance != null )
			{
				m_instance.ApplyTo( m_engine );
			}
			else
			{
				AmplifyBloomInstance.ApplyDefaultsTo( m_engine );
			}
			volume.ApplyTo( m_engine );

			if ( m_engine.Settings.BokehFilter.Apply && !depthTexture )
			{
				Utils.LogErrorOnce( "[AmplifyBloom] Bokeh Filter requires enabling Depth Texture on the Universal Pipeline asset or on the camera." );
			}

			m_engine.RenderImage( cmd, camera, sourceCopyRT, color, descriptor.width, descriptor.height );

			Utils.ReleaseTempRenderTarget( cmd, sourceCopyRT );
		}

		// @diogo: 6000.4 drops compatibility mode altogether, and Execute with it, so from there on
		// Render Graph is the only path left to record.
#if !UNITY_6000_4_OR_NEWER
#if UNITY_6000_0_OR_NEWER
		// @diogo: The pipeline only calls this while Render Graph is off. Carrying the same marking
		// as what it overrides also settles the compatibility only members it uses.
		[Obsolete( "Compatibility mode only, Render Graph records through RecordRenderGraph." )]
#endif
		public override void Execute( ScriptableRenderContext context, ref RenderingData renderingData )
		{
			ref var renderer = ref renderingData.cameraData.renderer;
			ref var camera = ref renderingData.cameraData.camera;

			if ( !m_engine.CheckInitialize( m_resources ) )
			{
				Utils.LogErrorOnce( "[AmplifyBloom] Failed initializing Amplify Bloom Engine for Camera ", camera );
				return;
			}

			var descriptor = renderingData.cameraData.cameraTargetDescriptor;
			descriptor.depthBufferBits = 0;

			CommandBuffer cmd = CommandBufferPool.Get( "Amplify Bloom" );

			RenderBloom( cmd, camera, renderer.cameraColorTargetHandle, descriptor, renderingData.cameraData.requiresDepthTexture );

			context.ExecuteCommandBuffer( cmd );
			CommandBufferPool.Release( cmd );
		}
#endif

#if UNITY_6000_0_OR_NEWER
		private class PassData
		{
			public Camera Camera;
			public TextureHandle Color;
			public RenderTextureDescriptor Descriptor;
			public bool DepthTexture;
		}

		public override void RecordRenderGraph( RenderGraph renderGraph, ContextContainer frameData )
		{
			UniversalResourceData resourceData = frameData.Get<UniversalResourceData>();
			UniversalCameraData cameraData = frameData.Get<UniversalCameraData>();

			if ( !m_engine.CheckInitialize( m_resources ) )
			{
				Utils.LogErrorOnce( "[AmplifyBloom] Failed initializing Amplify Bloom Engine for Camera ", cameraData.camera );
				return;
			}

			// @diogo: The effect is a chain of blits over global shader state, not a single raster
			// pass, so it is an unsafe pass that reads and writes the camera color.
			using ( var builder = renderGraph.AddUnsafePass<PassData>( "Amplify Bloom", out PassData passData ) )
			{
				var descriptor = cameraData.cameraTargetDescriptor;
				descriptor.depthBufferBits = 0;

				passData.Camera = cameraData.camera;
				passData.Color = resourceData.activeColorTexture;
				passData.Descriptor = descriptor;
				passData.DepthTexture = cameraData.requiresDepthTexture;

				builder.UseTexture( passData.Color, AccessFlags.ReadWrite );

				builder.SetRenderFunc( ( PassData data, UnsafeGraphContext context ) =>
				{
					RenderBloom( CommandBufferHelpers.GetNativeCommandBuffer( context.cmd ), data.Camera, data.Color, data.Descriptor, data.DepthTexture );
				} );
			}
		}
#endif

		public void Dispose()
		{
			m_engine?.Cleanup();
			m_engine = null;
		}
	}
}

#endif
