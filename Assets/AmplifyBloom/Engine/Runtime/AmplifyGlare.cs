// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using System;
using UnityEngine;
using UnityEngine.Rendering;

namespace AmplifyBloom
{
	public enum GlareLibType
	{
		CheapLens = 0,
		CrossScreen,
		CrossScreenSpectral,
		SnowCross,
		SnowCrossSpectral,
		SunnyCross,
		SunnyCrossSpectral,
		VerticalSlits,
		HorizontalSlits,
		Custom
	};

	[Serializable]
	public sealed class AmplifyGlareSettings
	{
		[SerializeField] private bool m_apply = true;
		[SerializeField] private float m_intensity = 0.17f;
		[SerializeField] private float m_overallStreakScale = 1f;
		[SerializeField] private Color m_overallTint = Color.white;
		[SerializeField] private Gradient m_chromaticAberrationGradient;
		[SerializeField] private GlareLibType m_currentGlareType = GlareLibType.CheapLens;

		// Custom Glare Type
		[SerializeField] private AmplifyBloomCustomGlare m_customGlare;

		// Advanced
		[SerializeField] private float m_perPassDisplacement = 4;
		[SerializeField] private int m_maxPassCount = AmplifyGlare.MaxPasses;

		public Action OnChanged;

		public bool Apply
		{
			get => m_apply;
			set => m_apply = value;
		}

		public float Intensity
		{
			get => m_intensity;
			set
			{
				value = Mathf.Max( 0f, value );
				if ( m_intensity != value )
				{
					m_intensity = value;
					OnChanged?.Invoke();
				}
			}
		}

		public float OverallStreakScale
		{
			get => m_overallStreakScale;
			set
			{
				if ( m_overallStreakScale != value )
				{
					m_overallStreakScale = value;
					OnChanged?.Invoke();
				}
			}
		}

		public Color OverallTint
		{
			get => m_overallTint;
			set
			{
				if ( m_overallTint != value )
				{
					m_overallTint = value;
					OnChanged?.Invoke();
				}
			}
		}

		public Gradient ChromaticAberrationGradient
		{
			get => m_chromaticAberrationGradient;
			set
			{
				if ( m_chromaticAberrationGradient != value )
				{
					m_chromaticAberrationGradient = value;
					OnChanged?.Invoke();
				}
			}
		}

		public GlareLibType CurrentGlareType
		{
			get => m_currentGlareType;
			set
			{
				value = ( GlareLibType )Mathf.Clamp( ( int )value, 0, ( int )GlareLibType.Custom );
				if ( m_currentGlareType != value )
				{
					m_currentGlareType = value;
					OnChanged?.Invoke();
				}
			}
		}

		public AmplifyBloomCustomGlare CustomGlare
		{
			get => m_customGlare;
			set
			{
				if ( m_customGlare != value )
				{
					m_customGlare = value;
					OnChanged?.Invoke();
				}
			}
		}

		public float PerPassDisplacement
		{
			get => m_perPassDisplacement;
			set
			{
				if ( m_perPassDisplacement != value )
				{
					m_perPassDisplacement = value;
					OnChanged?.Invoke();
				}
			}
		}

		public int GlareMaxPassCount
		{
			get => m_maxPassCount;
			set
			{
				value = Mathf.Clamp( value, 0, AmplifyGlare.MaxPasses );
				if ( m_maxPassCount != value )
				{
					m_maxPassCount = value;
					OnChanged?.Invoke();
				}
			}
		}
	}

	[Serializable]
	public class GlareDefData
	{
		public bool FoldoutValue = true;

		[SerializeField] private StarLibType m_starType = StarLibType.Cross;
		[SerializeField] private float m_starInclination = 0;
		[SerializeField] private float m_chromaticAberration = 0;
		[SerializeField] private StarDefData m_customStarData = null;

		public GlareDefData()
		{
			m_customStarData = new StarDefData();
		}

		public GlareDefData( StarLibType starType, float starInclination, float chromaticAberration )
		{
			m_starType = starType;
			m_starInclination = starInclination;
			m_chromaticAberration = chromaticAberration;
		}

		public StarLibType StarType
		{
			get => m_starType;
			set => 	m_starType = value;
		}

		public float StarInclination
		{
			get => m_starInclination;
			set => m_starInclination = value;
		}

		public float StarInclinationDeg
		{
			get => m_starInclination * Mathf.Rad2Deg;
			set => m_starInclination = value * Mathf.Deg2Rad;
		}

		public float ChromaticAberration
		{
			get => m_chromaticAberration;
			set => m_chromaticAberration = value;
		}

		public StarDefData CustomStarData
		{
			get => m_customStarData;
			set => m_customStarData = value;
		}
	}

	[Serializable]
	public sealed class AmplifyGlare : IAmplifyItem
	{
		public const int MaxLineSamples = 8;
		public const int MaxTotalSamples = 16;
		public const int MaxStarLines = 4;
		public const int MaxPasses = 4;

		[SerializeField] private AmplifyGlareSettings m_settings;
		public AmplifyGlareSettings Settings => m_settings;

		private StarDefData[] m_starDefArr;
		private GlareDefData[] m_glareDefArr;

		private Matrix4x4[] m_weigthsMat;
		private Matrix4x4[] m_offsetsMat;

		private Color m_whiteReference;

		private float m_aTanFoV;

		private AmplifyGlareCache m_amplifyGlareCache;

		private int m_currentWidth;
		private int m_currentHeight;
		private int m_currentGlareIdx;

		private bool m_isDirty = true;
		private int[] m_rtBuffer;

		private int m_customGlareRevision = -1;
#if UNITY_EDITOR
		private Gradient m_gradCopy = new Gradient();
#endif

		public AmplifyGlare( AmplifyGlareSettings settings )
		{
			m_settings = settings;
			m_settings.OnChanged -= SetDirty;
			m_settings.OnChanged += SetDirty;

			m_currentGlareIdx = ( int ) m_settings.CurrentGlareType;
			m_settings.ChromaticAberrationGradient = new Gradient();

			m_rtBuffer = new int[ MaxStarLines * MaxPasses ];

			m_weigthsMat = new Matrix4x4[ 4 ];
			m_offsetsMat = new Matrix4x4[ 4 ];

			m_amplifyGlareCache = new AmplifyGlareCache();

			m_whiteReference = new Color( 0.63f, 0.63f, 0.63f, 0.0f );
			m_aTanFoV = Mathf.Atan( Mathf.PI / MaxLineSamples );

			m_starDefArr = new StarDefData[]
			{
				new StarDefData( StarLibType.Cross,        "Cross",       2, 4, 1.0f, 0.85f, 0.000f, 0.5f, -1.00f, 90.0f ),
				new StarDefData( StarLibType.Cross_Filter, "CrossFilter", 2, 4, 1.0f, 0.95f, 0.000f, 0.5f, -1.00f, 90.0f ),
				new StarDefData( StarLibType.Snow_Cross,   "snowCross",   3, 4, 1.0f, 0.96f, 0.349f, 0.5f, -1.00f, -1.0f ),
				new StarDefData( StarLibType.Vertical,     "Vertical",    1, 4, 1.0f, 0.96f, 0.000f, 0.0f, -1.00f, -1.0f ),
				new StarDefData( StarLibType.Sunny_Cross,  "SunnyCross",  4, 4, 1.0f, 0.88f, 0.000f, 0.0f,  0.95f, 45.0f )
			};

			m_glareDefArr = new GlareDefData[]
			{
				new GlareDefData( StarLibType.Cross,        0.00f,  0.5f ), // Cheap Lens
				new GlareDefData( StarLibType.Cross_Filter, 0.44f,  0.5f ), // Cross Screen
				new GlareDefData( StarLibType.Cross_Filter, 1.22f,  1.5f ), // Cross Screen Spectral
				new GlareDefData( StarLibType.Snow_Cross,   0.17f,  0.5f ), // Snow Cross
				new GlareDefData( StarLibType.Snow_Cross,   0.70f,  1.5f ), // Snow Cross Spectral
				new GlareDefData( StarLibType.Sunny_Cross,  0.00f,  0.5f ), // Sunny Cross
				new GlareDefData( StarLibType.Sunny_Cross,  0.79f,  1.5f ), // Sunny Cross Spectral
				new GlareDefData( StarLibType.Vertical,     1.57f,  0.5f ), // Vertical Slits
				new GlareDefData( StarLibType.Vertical,     0.00f,  0.5f )  // Horizontal slits
			};
		}

		public void Init()
		{
			if( m_settings.ChromaticAberrationGradient.alphaKeys.Length == 0 && m_settings.ChromaticAberrationGradient.colorKeys.Length == 0 )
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
				m_settings.ChromaticAberrationGradient.SetKeys( colorKeys, alphaKeys );
			}
		}

		public void Cleanup()
		{
			if ( m_starDefArr != null )
			{
				for ( int i = 0; i < m_starDefArr.Length; i++ )
				{
					m_starDefArr[ i ].Destroy();
				}
				m_glareDefArr = null;
			}

			m_weigthsMat = null;
			m_offsetsMat = null;

			if ( m_rtBuffer != null  )
			{
				for ( int i = 0; i < m_rtBuffer.Length; i++ )
				{
					if ( m_rtBuffer[ i ] >= 0 )
					{
						m_rtBuffer[ i ] = -1;
					}
				}
				m_rtBuffer = null;
			}

			m_amplifyGlareCache?.Cleanup();
			m_amplifyGlareCache = null;
		}

		public void SetDirty()
		{
			Utils.DebugModeLog( "LensGlare.SetDirty()" );

			m_currentGlareIdx = ( int )m_settings.CurrentGlareType;
			m_isDirty = true;
		}

		public void OnRenderFromCache( CommandBuffer cmd, int source, int dest, int sourceWidth, int sourceHeight, Material material, float glareIntensity, float cameraRotation )
		{
			// ALLOCATE RENDER TEXTURES
			for ( int i = 0; i < m_amplifyGlareCache.TotalRT; i++ )
			{
				m_rtBuffer[ i ] = Utils.GetTempRenderTarget( cmd, sourceWidth, sourceHeight );
			}

			int rtIdx = 0;
			for ( int d = 0; d < m_amplifyGlareCache.StarDef.StarlinesCount; d++ )
			{
				for ( int p = 0; p < m_amplifyGlareCache.CurrentPassCount; p++ )
				{
					// APPLY SHADER
					UpdateMatrixesForPass( cmd, m_amplifyGlareCache.Starlines[ d ].Passes[ p ].Offsets, m_amplifyGlareCache.Starlines[ d ].Passes[ p ].Weights, glareIntensity, cameraRotation * m_amplifyGlareCache.StarDef.CameraRotInfluence );

					//CREATED WEIGHTED TEXTURE
					if ( p == 0 )
					{
						cmd.Blit( source, m_rtBuffer[ rtIdx ], material, ( int ) BloomPasses.AnamorphicGlare );
					}
					else
					{
						cmd.Blit( m_rtBuffer[ rtIdx - 1 ], m_rtBuffer[ rtIdx ], material, ( int ) BloomPasses.AnamorphicGlare );
					}
					rtIdx += 1;
				}
			}

			//ADD TO MAIN RT
			for ( int i = 0; i < m_amplifyGlareCache.StarDef.StarlinesCount; i++ )
			{
				cmd.SetGlobalVector( Utils.AnamorphicGlareWeightsStr[ i ], m_amplifyGlareCache.AverageWeight );
				int idx = ( i + 1 ) * m_amplifyGlareCache.CurrentPassCount - 1;
				cmd.SetGlobalTexture( Utils.AnamorphicRTS[ i ], m_rtBuffer[ idx ] );
			}


			int passId = ( int ) BloomPasses.WeightedAddPS1 + m_amplifyGlareCache.StarDef.StarlinesCount - 1;
			cmd.Blit( m_rtBuffer[ 0 ], dest, material, passId );

			//RELEASE RT's
			for ( rtIdx = 0; rtIdx < m_rtBuffer.Length; rtIdx++ )
			{
				Utils.ReleaseTempRenderTarget( cmd, m_rtBuffer[ rtIdx ] );
				m_rtBuffer[ rtIdx ] = -1;
			}
		}

		public void UpdateMatrixesForPass( CommandBuffer cmd, Vector4[] offsets, Vector4[] weights, float glareIntensity, float rotation )
		{
			float cosRot = Mathf.Cos( rotation );
			float sinRot = Mathf.Sin( rotation );

			for ( int i = 0; i < MaxTotalSamples; i++ )
			{
				int matIdx = i >> 2;
				int vecIdx = i & 3;
				m_offsetsMat[ matIdx ][ vecIdx, 0 ] = offsets[ i ].x * cosRot - offsets[ i ].y * sinRot;
				m_offsetsMat[ matIdx ][ vecIdx, 1 ] = offsets[ i ].x * sinRot + offsets[ i ].y * cosRot;

				m_weigthsMat[ matIdx ][ vecIdx, 0 ] = glareIntensity * weights[ i ].x;
				m_weigthsMat[ matIdx ][ vecIdx, 1 ] = glareIntensity * weights[ i ].y;
				m_weigthsMat[ matIdx ][ vecIdx, 2 ] = glareIntensity * weights[ i ].z;
			}

			for ( int i = 0; i < 4; i++ )
			{
				cmd.SetGlobalMatrix( Utils.AnamorphicGlareOffsetsMatStr[ i ], m_offsetsMat[ i ] );
				cmd.SetGlobalMatrix( Utils.AnamorphicGlareWeightsMatStr[ i ], m_weigthsMat[ i ] );
			}
		}

		public void OnRenderImage( CommandBuffer cmd, Material material, int source, int dest, int sourceWidth, int sourceHeight, float cameraRot )
		{
			// @diogo: Dest starts black so all the glare passes can be summed onto it.
			cmd.Blit( Texture2D.blackTexture, dest );

#if UNITY_EDITOR
			// @diogo: Editing Tint Along Glare mutates the gradient in place, which the reference
			// check on the settings setter never sees, so the cache would keep its old colors.
			// Comparing the keys allocates, so it is kept out of player builds, where a script
			// changing the gradient in place should call SetDirty instead.
			if ( !Utils.GradientEquals( m_settings.ChromaticAberrationGradient, m_gradCopy ) )
			{
				Utils.GradientCopy( m_settings.ChromaticAberrationGradient, m_gradCopy );
				m_isDirty = true;
			}
#endif

			// @diogo: Swapping the asset comes through the settings setter, editing one rebuilds it
			// in place and only shows up on the revision.
			AmplifyBloomCustomGlare customGlare = m_settings.CustomGlare;
			int customGlareRevision = ( customGlare != null ) ? customGlare.Revision : -1;
			if ( m_customGlareRevision != customGlareRevision )
			{
				m_customGlareRevision = customGlareRevision;
				m_isDirty = true;
			}

			if ( m_isDirty ||
				m_currentWidth != sourceWidth ||
				m_currentHeight != sourceHeight )
			{
				m_isDirty = false;
				m_currentWidth = sourceWidth;
				m_currentHeight = sourceHeight;
			}
			else
			{
				OnRenderFromCache( cmd, source, dest, sourceWidth, sourceHeight, material, m_settings.Intensity, cameraRot );
				return;
			}

			GlareDefData glareDef = null;
			bool validCustom = false;
			if ( m_settings.CurrentGlareType == GlareLibType.Custom )
			{
				if ( customGlare != null )
				{
					glareDef = customGlare.GlareDef;
					validCustom = true;
				}
				else
				{
					glareDef = m_glareDefArr[ 0 ];
				}
			}
			else
			{
				glareDef = m_glareDefArr[ m_currentGlareIdx ];
			}


			m_amplifyGlareCache.GlareDef = glareDef;

			float srcW = sourceWidth;
			float srcH = sourceHeight;

			StarDefData starDef = ( validCustom ) ? glareDef.CustomStarData : m_starDefArr[ ( int ) glareDef.StarType ];


			m_amplifyGlareCache.StarDef = starDef;
			int currPassCount = ( m_settings.GlareMaxPassCount < starDef.PassCount ) ? m_settings.GlareMaxPassCount : starDef.PassCount;
			m_amplifyGlareCache.CurrentPassCount = currPassCount;
			float radOffset = glareDef.StarInclination + starDef.Inclination;

			for ( int p = 0; p < m_settings.GlareMaxPassCount; p++ )
			{
				float ratio = ( float ) ( p + 1 ) / ( float ) m_settings.GlareMaxPassCount;

				for ( int s = 0; s < MaxLineSamples; s++ )
				{
					Color chromaticAberrColor = m_settings.OverallTint * Color.Lerp( m_settings.ChromaticAberrationGradient.Evaluate( ( float ) s / ( float ) ( MaxLineSamples - 1 ) ), m_whiteReference, ratio );
					m_amplifyGlareCache.CromaticAberrationMat[ p, s ] = Color.Lerp( m_whiteReference, chromaticAberrColor, glareDef.ChromaticAberration );
				}
			}
			m_amplifyGlareCache.TotalRT = starDef.StarlinesCount * currPassCount;

			for ( int i = 0; i < m_amplifyGlareCache.TotalRT; i++ )
			{
				m_rtBuffer[ i ] = Utils.GetTempRenderTarget( cmd, sourceWidth, sourceHeight );
			}

			int rtIdx = 0;
			for ( int d = 0; d < starDef.StarlinesCount; d++ )
			{
				StarLineData starLine = starDef.StarLinesArr[ d ];
				float angle = radOffset + starLine.Inclination;
				float sinAngle = Mathf.Sin( angle );
				float cosAngle = Mathf.Cos( angle );
				Vector2 vtStepUV = new Vector2();
				vtStepUV.x = cosAngle / srcW * ( starLine.SampleLength * m_settings.OverallStreakScale );
				vtStepUV.y = sinAngle / srcH * ( starLine.SampleLength * m_settings.OverallStreakScale );

				float attnPowScale = ( m_aTanFoV + 0.1f ) * ( 280.0f ) / ( srcW + srcH ) * 1.2f;

				for ( int p = 0; p < currPassCount; p++ )
				{
					for ( int i = 0; i < MaxLineSamples; i++ )
					{
						float lum = Mathf.Pow( starLine.Attenuation, attnPowScale * i );

						m_amplifyGlareCache.Starlines[ d ].Passes[ p ].Weights[ i ] = m_amplifyGlareCache.CromaticAberrationMat[ currPassCount - 1 - p, i ] * lum * ( p + 1.0f ) * 0.5f;

						// OFFSET OF SAMPLING COORDINATE
						m_amplifyGlareCache.Starlines[ d ].Passes[ p ].Offsets[ i ].x = vtStepUV.x * i;
						m_amplifyGlareCache.Starlines[ d ].Passes[ p ].Offsets[ i ].y = vtStepUV.y * i;
						if ( Mathf.Abs( m_amplifyGlareCache.Starlines[ d ].Passes[ p ].Offsets[ i ].x ) >= 0.9f ||
							Mathf.Abs( m_amplifyGlareCache.Starlines[ d ].Passes[ p ].Offsets[ i ].y ) >= 0.9f )
						{
							m_amplifyGlareCache.Starlines[ d ].Passes[ p ].Offsets[ i ].x = 0.0f;
							m_amplifyGlareCache.Starlines[ d ].Passes[ p ].Offsets[ i ].y = 0.0f;
							m_amplifyGlareCache.Starlines[ d ].Passes[ p ].Weights[ i ] *= 0.0f;
						}
					}

					// MIRROR STARLINE
					for ( int i = MaxLineSamples; i < MaxTotalSamples; i++ )
					{
						m_amplifyGlareCache.Starlines[ d ].Passes[ p ].Offsets[ i ] = -m_amplifyGlareCache.Starlines[ d ].Passes[ p ].Offsets[ i - MaxLineSamples ];
						m_amplifyGlareCache.Starlines[ d ].Passes[ p ].Weights[ i ] = m_amplifyGlareCache.Starlines[ d ].Passes[ p ].Weights[ i - MaxLineSamples ];
					}

					// APPLY SHADER
					UpdateMatrixesForPass( cmd, m_amplifyGlareCache.Starlines[ d ].Passes[ p ].Offsets, m_amplifyGlareCache.Starlines[ d ].Passes[ p ].Weights, m_settings.Intensity, starDef.CameraRotInfluence * cameraRot );

					//CREATED WEIGHTED TEXTURE
					if ( p == 0 )
					{
						cmd.Blit( source, m_rtBuffer[ rtIdx ], material, ( int ) BloomPasses.AnamorphicGlare );
					}
					else
					{
						cmd.Blit( m_rtBuffer[ rtIdx - 1 ], m_rtBuffer[ rtIdx ], material, ( int ) BloomPasses.AnamorphicGlare );
					}

					rtIdx += 1;
					vtStepUV *= m_settings.PerPassDisplacement;
					attnPowScale *= m_settings.PerPassDisplacement;
				}
			}

			//ADD TO MAIN RT
			m_amplifyGlareCache.AverageWeight = Vector4.one / starDef.StarlinesCount;
			for ( int i = 0; i < starDef.StarlinesCount; i++ )
			{
				cmd.SetGlobalVector( Utils.AnamorphicGlareWeightsStr[ i ], m_amplifyGlareCache.AverageWeight );
				int idx = ( i + 1 ) * currPassCount - 1;
				cmd.SetGlobalTexture( Utils.AnamorphicRTS[ i ], m_rtBuffer[ idx ] );
			}

			int passId = ( int ) BloomPasses.WeightedAddPS1 + starDef.StarlinesCount - 1;
			cmd.Blit( m_rtBuffer[ 0 ], dest, material, passId );

			//RELEASE RT's
			for ( rtIdx = 0; rtIdx < m_rtBuffer.Length; rtIdx++ )
			{
				Utils.ReleaseTempRenderTarget( cmd, m_rtBuffer[ rtIdx ] );
				m_rtBuffer[ rtIdx ] = -1;
			}
		}
	}
}
