// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace AmplifyBloom.Universal.DynamicMask
{
	// @diogo: Holds the bloom mask of the camera it sits on and hands it to the Amplify Bloom
	// override of a volume. The mask is drawn from inside this camera's own render, by a pass this
	// component adds to the renderer right before Amplify Bloom, so the renderer needs no feature
	// for it. It paints the objects carrying a Dynamic Mask Target in the inside color wherever
	// nothing in front of them hides them and leaves the rest in the outside color, so where the
	// mask is white bloom goes through and where it is black it is held back.
	[RequireComponent( typeof( Camera ) )]
	public class RenderColorMask : MonoBehaviour
	{
		[Tooltip( "Swaps the mask colors, so bloom only shows on the masked objects instead of everywhere but on them." )]
		public bool invertMask;

		[Tooltip( "Volume holding the Amplify Bloom override that receives the mask." )]
		public Volume volume;

		[Tooltip( "Hidden/AmplifyBloom/DynamicMask/UniversalColorMask, referenced here so builds include it." )]
		public Shader maskShader;

		[Tooltip( "Draws the mask over the whole screen." )]
		public bool debug;

		private Camera m_camera;
		private RenderTexture m_maskTexture;
		private ColorMaskRenderPass m_pass;

		// @diogo: The volume's runtime copy of the profile, never the shared asset. Taking it
		// instantiates the copy, which is why this component only runs in play mode.
		private AmplifyBloomProfile m_profile;

		public RenderTexture MaskTexture => m_maskTexture;
		public Shader MaskShader => maskShader;
		public Color InsideColor => invertMask ? Color.white : Color.black;
		public Color OutsideColor => invertMask ? Color.black : Color.white;

		void OnEnable()
		{
			m_camera = GetComponent<Camera>();

			if ( maskShader == null || !maskShader.isSupported )
			{
				Debug.LogError( "RenderColorMask has no supported mask shader assigned.", this );
				enabled = false;
				return;
			}

			if ( m_profile == null && ( volume == null || !volume.profile.TryGet( out m_profile ) ) )
			{
				Debug.LogError( "The Volume assigned to RenderColorMask holds no Amplify Bloom override.", this );
				enabled = false;
				return;
			}

			m_pass = new ColorMaskRenderPass();
			RenderPipelineManager.beginCameraRendering += OnBeginCameraRendering;
		}

		void OnDisable()
		{
			RenderPipelineManager.beginCameraRendering -= OnBeginCameraRendering;

			if ( m_pass != null )
			{
				m_pass.Dispose();
				m_pass = null;
			}

			if ( m_profile != null )
			{
				m_profile.maskTexture.value = null;
				m_profile.maskTexture.overrideState = false;
			}

			ReleaseMaskTexture();
		}

		// @diogo: Ahead of rendering, so the volume stack the camera gathers this frame already
		// points at the texture the pass draws into.
		void LateUpdate()
		{
			UpdateMaskTexture();

			m_profile.maskTexture.overrideState = true;
			m_profile.maskTexture.value = m_maskTexture;
		}

		// @diogo: The texture only exists while the component is enabled and in play mode. Without
		// the shader the renderers would draw with their own materials instead.
		private void OnBeginCameraRendering( ScriptableRenderContext context, Camera camera )
		{
			if ( camera != m_camera || !isActiveAndEnabled || m_maskTexture == null || maskShader == null )
			{
				return;
			}

			m_pass.Setup( this );
			camera.GetUniversalAdditionalCameraData().scriptableRenderer.EnqueuePass( m_pass );
		}

		void OnGUI()
		{
			if ( debug && m_maskTexture != null && Event.current.type == EventType.Repaint )
			{
				GUI.DrawTexture( new Rect( 0, 0, Screen.width, Screen.height ), m_maskTexture, ScaleMode.StretchToFill, false );
			}
		}

		private void UpdateMaskTexture()
		{
			int width = Mathf.Max( 1, m_camera.pixelWidth );
			int height = Mathf.Max( 1, m_camera.pixelHeight );

			if ( m_maskTexture != null && m_maskTexture.width == width && m_maskTexture.height == height )
			{
				return;
			}

			ReleaseMaskTexture();

			// @diogo: The effect samples the mask over its full zero to one range, so it only has to
			// cover the same view as the main camera, not match its exact format or resolution.
			// Occlusion is settled against the camera depth texture, so no depth buffer of its own.
			m_maskTexture = new RenderTexture( width, height, 0, RenderTextureFormat.ARGB32, RenderTextureReadWrite.Linear )
			{
				name = "ColorMask",
				hideFlags = HideFlags.DontSave,
				antiAliasing = 1
			};
			m_maskTexture.Create();
		}

		private void ReleaseMaskTexture()
		{
			if ( m_maskTexture != null )
			{
				m_maskTexture.Release();
				Destroy( m_maskTexture );
				m_maskTexture = null;
			}
		}
	}
}
