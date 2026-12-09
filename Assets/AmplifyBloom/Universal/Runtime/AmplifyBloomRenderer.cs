// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

#if HAS_UNIVERSAL_RENDER_PIPELINE

using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace AmplifyBloom.Universal
{
	[DisallowMultipleRendererFeature( "Amplify Bloom" )]
	public class AmplifyBloomRenderer : ScriptableRendererFeature
	{
		[SerializeField] private AmplifyBloomResources m_resources;

		private Dictionary<Camera, AmplifyBloomRenderPass> m_passes = new();
		private List<Camera> m_staleCameras = new();

		public override void Create()
		{
			name = "Amplify Bloom";
		}

		public override void AddRenderPasses( ScriptableRenderer renderer, ref RenderingData renderingData )
		{
			ref var cameraData = ref renderingData.cameraData;
			if ( cameraData.isPreviewCamera || cameraData.cameraType == CameraType.Reflection )
			{
				return;
			}

			var volume = VolumeManager.instance.stack.GetComponent<Universal.AmplifyBloomProfile>();
			if ( volume == null || !volume.IsActive() )
			{
				return;
			}

			var camera = cameraData.camera;

			// @diogo: The Scene View camera is internal, so it follows the Post Processing toggle of the view.
			if ( cameraData.isSceneViewCamera && !cameraData.postProcessEnabled )
			{
				return;
			}

			// @diogo: Optional, a camera without one renders with default per-camera settings.
			// The Scene View camera is internal and can never carry one.
			camera.TryGetComponent( out AmplifyBloomInstance instance );

			if ( !m_passes.TryGetValue( camera, out AmplifyBloomRenderPass pass ) )
			{
				DisposeStalePasses();

				pass = new AmplifyBloomRenderPass( m_resources );
				m_passes.Add( camera, pass );
			}

			pass.Setup( instance );
			renderer.EnqueuePass( pass );
		}

		// @diogo: Cameras are destroyed without notice (closing a Scene View, unloading a scene),
		// so release what their passes hold as soon as a new camera shows up.
		private void DisposeStalePasses()
		{
			foreach ( var entry in m_passes )
			{
				if ( entry.Key == null )
				{
					entry.Value.Dispose();
					m_staleCameras.Add( entry.Key );
				}
			}

			for ( int i = 0; i < m_staleCameras.Count; i++ )
			{
				m_passes.Remove( m_staleCameras[ i ] );
			}
			m_staleCameras.Clear();
		}

		protected override void Dispose( bool disposing )
		{
			if ( disposing && m_passes != null )
			{
				foreach ( var pass in m_passes.Values )
				{
					pass.Dispose();
				}
				m_passes.Clear();
			}
		}
	}
}

#endif
