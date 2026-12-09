// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using System;
using UnityEngine;
using UnityEngine.Rendering;

namespace AmplifyBloom
{
	[Serializable]
	public class AmplifyLensFlareSettings
	{
		[SerializeField] private bool m_apply = true;
		[SerializeField] private float m_overallIntensity = 1f;
		[SerializeField] private int m_gaussianBlurAmount = 1;
		[SerializeField] private Gradient m_gradient = new Gradient();

		// Ghosts
		[SerializeField] private float m_normalizedGhostIntensity = 0.8f;
		[SerializeField] private int m_ghostAmount = 3;
		[SerializeField] float m_ghostIntensity = 0.8f;
		[SerializeField] float m_ghostDispersal = 0.228f;
		[SerializeField] private float m_ghostChrDistortion = 2;
		[SerializeField] float m_ghostPowerFactor = 1f;
		[SerializeField] float m_ghostPowerFalloff = 4f;

		// Halo
		[SerializeField] private float m_normalizedHaloIntensity = 0.1f;
		[SerializeField] private float m_haloIntensity = 0.1f;
		[SerializeField] private float m_haloWidth = 0.573f;
		[SerializeField] private float m_haloPowerFactor = 1f;
		[SerializeField] private float m_haloPowerFalloff = 128f;
		[SerializeField] private float m_haloChrDistortion = 1.51f;

		public Action OnGradientChanged;

		public bool Apply
		{
			get => m_apply;
			set => m_apply = value;
		}

		public float OverallIntensity
		{
			get => m_overallIntensity;
			set
			{
				m_overallIntensity = Mathf.Max( 0f, value );
				m_ghostIntensity = value * m_normalizedGhostIntensity;
				m_haloIntensity = value * m_normalizedHaloIntensity;
			}
		}

		public int GaussianBlurAmount
		{
			get => m_gaussianBlurAmount;
			set => m_gaussianBlurAmount = Mathf.Clamp( value, 0, AmplifyBloomEngine.MaxGaussian );
		}

		public Gradient Gradient
		{
			get => m_gradient;
			set
			{
				if ( m_gradient != value )
				{
					m_gradient = value;
					OnGradientChanged?.Invoke();
				}
			}
		}

		public float NormalizedGhostsIntensity
		{
			get => m_normalizedGhostIntensity;
			set
			{
				m_normalizedGhostIntensity = Mathf.Max( 0f, value );
				m_ghostIntensity = m_overallIntensity * m_normalizedGhostIntensity;
			}
		}

		public float GhostIntensity
		{
			get => m_ghostIntensity;
			set => m_ghostIntensity = Mathf.Max( 0f, value );
		}

		public int GhostAmount
		{
			get => m_ghostAmount;
			set => m_ghostAmount = Mathf.Clamp( value, 0, AmplifyBloomEngine.MaxGhosts );
		}

		public float GhostDispersal
		{
			get => m_ghostDispersal;
			set => m_ghostDispersal = value;
		}

		public float GhostChrDistortion
		{
			get => m_ghostChrDistortion;
			set => m_ghostChrDistortion = value;
		}

		public float GhostPowerFactor
		{
			get => m_ghostPowerFactor;
			set => m_ghostPowerFactor = value;
		}

		public float GhostPowerFalloff
		{
			get => m_ghostPowerFalloff;
			set => m_ghostPowerFalloff = value;
		}

		public Vector4 GhostParams
		{
			get => new Vector4( GhostIntensity, GhostDispersal, GhostPowerFactor, GhostPowerFalloff );
			set
			{
				GhostIntensity = value.x;
				GhostDispersal = value.y;
				GhostPowerFactor = value.z;
				GhostPowerFalloff = value.w;
			}
		}

		public float NormalizedHaloIntensity
		{
			get => m_normalizedHaloIntensity;
			set
			{
				m_normalizedHaloIntensity = Mathf.Max( 0f, value );
				m_haloIntensity = m_overallIntensity * m_normalizedHaloIntensity;
			}
		}

		public float HaloIntensity
		{
			get => m_haloIntensity;
			set => m_haloIntensity = Mathf.Max( 0f, value );
		}

		public float HaloWidth
		{
			get => m_haloWidth;
			set => m_haloWidth = value;
		}

		public float HaloChrDistortion
		{
			get => m_haloChrDistortion;
			set => m_haloChrDistortion = value;
		}

		public float HaloPowerFactor
		{
			get => m_haloPowerFactor;
			set => m_haloPowerFactor = value;
		}

		public float HaloPowerFalloff
		{
			get => m_haloPowerFalloff;
			set => m_haloPowerFalloff = value;
		}

		public Vector4 HaloParams
		{
			get => new Vector4( HaloIntensity, HaloWidth, HaloPowerFactor, HaloPowerFalloff );
			set
			{
				HaloIntensity = value.x;
				HaloWidth = value.y;
				HaloPowerFactor = value.z;
				HaloPowerFalloff = value.w;
			}
		}
	}

	[Serializable]
	public class AmplifyLensFlare : IAmplifyItem
	{
		private const int LUTTextureWidth = 256;

		[SerializeField] private AmplifyLensFlareSettings m_settings;
		public AmplifyLensFlareSettings Settings => m_settings;

		private Texture2D m_gradTexture;
		private Color[] m_gradColor = new Color[ LUTTextureWidth ];
		private bool m_gradDirty = true;
#if UNITY_EDITOR
		private Gradient m_gradCopy = new Gradient();
#endif

		public AmplifyLensFlare( AmplifyLensFlareSettings settings )
		{
			m_settings = settings;
			m_settings.OnGradientChanged -= MarkGradientDirty;
			m_settings.OnGradientChanged += MarkGradientDirty;
		}

		private void MarkGradientDirty()
		{
			m_gradDirty = true;
		}

		public void Init()
		{
			if ( m_settings.Gradient.alphaKeys.Length == 0 && m_settings.Gradient.colorKeys.Length == 0 )
			{
				GradientColorKey[] colorKeys = new GradientColorKey[]
				{
					new GradientColorKey( Color.white,  0.00f ),
					new GradientColorKey( Color.blue,   0.25f ),
					new GradientColorKey( Color.green,  0.50f ),
					new GradientColorKey( Color.yellow, 0.75f ),
					new GradientColorKey( Color.red,    1.00f )
				};

				GradientAlphaKey[] alphaKeys = new GradientAlphaKey[]
				{
					new GradientAlphaKey( 1f, 0.00f ),
					new GradientAlphaKey( 1f, 0.25f ),
					new GradientAlphaKey( 1f, 0.50f ),
					new GradientAlphaKey( 1f, 0.75f ),
					new GradientAlphaKey( 1f, 1.00f )
				};
				m_settings.Gradient.SetKeys( colorKeys, alphaKeys );
			}
		}

		public void Cleanup()
		{
			if ( m_gradTexture != null )
			{
				GameObject.DestroyImmediate( m_gradTexture );
				m_gradTexture = null;
			}
		}

		public bool CreateLUTexture()
		{
			if ( m_gradTexture == null )
			{
				m_gradTexture = new Texture2D( LUTTextureWidth, 1, TextureFormat.ARGB32, false );
				m_gradTexture.filterMode = FilterMode.Bilinear;
				return true;
			}
			return false;
		}

		public int ApplyFlare( CommandBuffer cmd, Material material, int source, int sourceWidth, int sourceHeight )
		{
			int dest = Utils.GetTempRenderTarget( cmd, sourceWidth, sourceHeight );
			cmd.SetGlobalVector( Utils.LensFlareGhostsParamsId, m_settings.GhostParams );
			cmd.SetGlobalTexture( Utils.LensFlareLUTId, m_gradTexture );
			cmd.SetGlobalVector( Utils.LensFlareHaloParamsId, m_settings.HaloParams );
			cmd.SetGlobalFloat( Utils.LensFlareGhostChrDistortionId, m_settings.GhostChrDistortion );
			cmd.SetGlobalFloat( Utils.LensFlareHaloChrDistortionId, m_settings.HaloChrDistortion );
			cmd.Blit( source, dest, material, ( int ) BloomPasses.LensFlare0 + m_settings.GhostAmount );
			return dest;
		}

		public void TextureFromGradient()
		{
			bool rebuild = CreateLUTexture() || m_gradDirty;
#if UNITY_EDITOR
			// @diogo: Editing a gradient mutates it in place, which the setter cannot see. Comparing
			// the keys allocates, so it is kept out of player builds, where a script changing a
			// gradient in place should raise OnGradientChanged instead.
			rebuild = rebuild || !Utils.GradientEquals( m_settings.Gradient, m_gradCopy );
#endif
			if ( rebuild )
			{
				for ( int i = 0; i < LUTTextureWidth; i++ )
				{
					m_gradColor[ i ] = m_settings.Gradient.Evaluate( ( float ) i / ( float ) ( LUTTextureWidth - 1 ) );
				}

				m_gradTexture.SetPixels( m_gradColor );
				m_gradTexture.Apply();

				m_gradDirty = false;
#if UNITY_EDITOR
				Utils.GradientCopy( m_settings.Gradient, m_gradCopy );
#endif

				Utils.DebugModeLog( "LensFlare.TextureFromGradient()" );
			}
		}
	}
}
