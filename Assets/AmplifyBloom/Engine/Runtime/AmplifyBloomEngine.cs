// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using System;
using UnityEngine;
using UnityEngine.Rendering;

namespace AmplifyBloom
{
	public enum PrecisionMode
	{
		Low = 0,
		Medium,
		High
	}

	public enum BloomPasses
	{
		Threshold = 0,
		ThresholdMask = 1,
		AnamorphicGlare = 2,
		LensFlare0 = 3,
		LensFlare1 = 4,
		LensFlare2 = 5,
		LensFlare3 = 6,
		LensFlare4 = 7,
		LensFlare5 = 8,
		DownsampleNoWeightedAvg = 9,
		DownsampleWithKaris = 10,
		DownsampleWithoutKaris = 11,
		DownsampleWithTempFilterWithKaris = 12,
		DownsampleWithTempFilterWithoutKaris = 13,
		HorizontalBlur = 14,
		VerticalBlur = 15,
		VerticalBlurWithTempFilter = 16,
		UpscaleFirstPass = 17,
		Upscale = 18,
		WeightedAddPS1 = 19,
		WeightedAddPS2 = 20,
		WeightedAddPS3 = 21,
		WeightedAddPS4 = 22,
		WeightedAddPS5 = 23,
		WeightedAddPS6 = 24,
		WeightedAddPS7 = 25,
		WeightedAddPS8 = 26,
		BokehWeightedBlur = 27,
		BokehComposition2S = 28,
		BokehComposition3S = 29,
		BokehComposition4S = 30,
		BokehComposition5S = 31,
		BokehComposition6S = 32,
		Decode = 33,
		TotalPasses
	};

	public enum UpscaleQualityEnum
	{
		Realistic,
		Natural
	}

	public enum DebugToScreenEnum
	{
		None,
		Bloom,
		MainThreshold,
		FeaturesThreshold,
		TemporalFilter,
		BokehFilter,
		LensFlare,
		LensGlare,
		LensDirt,
		LensStarburst
	}

	public enum MainThresholdSizeEnum
	{
		Full = 0,
		Half,
		Quarter
	}

	public enum ThresholdModeEnum
	{
		Classic = 0,
		SoftKnee
	}

	[Serializable]
	public class AmplifyBloomEngine
	{
		public const int MaxGhosts = 5;
		public const int MinDownscales = 1;
		public const int MaxDownscales = 6;
		public const int MaxGaussian = 8;

		[SerializeField] private AmplifyBloomResources m_resources;
		// @diogo: Settings hold runtime only state, change delegates included, so the type is
		// deliberately not serializable.
		private AmplifyBloomSettings m_settings;

		[SerializeField] private AmplifyBokeh m_bokehFilter;
		[SerializeField] private AmplifyLensFlare m_lensFlare;
		[SerializeField] private AmplifyGlare m_anamorphicGlare;

		private Matrix4x4 m_starburstMatrix;

		private Material m_bloomMaterial;
		private Material m_bloomFinalMaterial;

		private RenderTexture m_tempFilterRT;
		// @diogo: Default and DefaultHDR resolve to a concrete format on creation, so the requested
		// format is kept to tell when the history has to be rebuilt.
		private RenderTextureFormat m_tempFilterRTFormat;
		private int[] m_tempUpscaleRTs = new int[ MaxDownscales ];
		private float[] m_scatterWeights = new float[ MaxDownscales ];
		private int[] m_tempAuxDownsampleRTs = new int[ MaxDownscales ];
		private Vector2Int[] m_tempDownsamplesSizes = new Vector2Int[ MaxDownscales ];
		private Vector2Int[] m_tempAuxDownsampleSizes = new Vector2Int[ MaxDownscales ];

		[NonSerialized] private bool m_silentError = false;
		[NonSerialized] private bool m_shaderError = false;
		[NonSerialized] private bool m_initialized = false;

		public AmplifyBloomSettings Settings
		{
			get
			{
				m_settings = ( m_settings != null ) ? m_settings : new AmplifyBloomSettings();
				return m_settings;
			}
		}

		public AmplifyBokeh BokehFilter => m_bokehFilter;
		public AmplifyLensFlare LensFlare => m_lensFlare;
		public AmplifyGlare AnamorphicGlare => m_anamorphicGlare;

		public bool IsInitialized => m_initialized;

		public AmplifyBloomEngine()
		{
		}

		public bool CheckInitialize( AmplifyBloomResources resources )
		{
			// @diogo: Sticky, else a broken setup rebuilds the whole engine every frame.
			if ( m_shaderError )
			{
				return false;
			}

			if ( !m_initialized || m_settings == null )
			{
				if ( m_initialized )
				{
					Cleanup();
				}

				bool nullDev = ( SystemInfo.graphicsDeviceType == GraphicsDeviceType.Null );
				if ( nullDev )
				{
					// @diogo: Reported once. Unlike the shader errors below, m_silentError is not part of
					// the sticky guard at the top, so this path is walked every frame while the effect
					// stays on the camera.
					Utils.LogOnce( "Null graphics device detected. Skipping effect silently.", LogType.Warning );
					m_silentError = true;
					return false;
				}

				Utils.DebugModeLog( "Engine.Initialize()" );

				m_settings = new AmplifyBloomSettings();
				m_bokehFilter = new AmplifyBokeh( m_settings.BokehFilter );
				m_lensFlare = new AmplifyLensFlare( m_settings.LensFlare );
				m_anamorphicGlare = new AmplifyGlare( m_settings.LensGlare );

				m_lensFlare.Init();
				m_anamorphicGlare.Init();

				m_settings.OnPrecisionChanged -= CleanupTempFilterRT;
				m_settings.OnPrecisionChanged += CleanupTempFilterRT;

				m_settings.OnTemporalFilterActiveChanged -= CleanupTempFilterRT;
				m_settings.OnTemporalFilterActiveChanged += CleanupTempFilterRT;

				for ( int i = 0; i < MaxDownscales; i++ )
				{
					m_tempDownsamplesSizes[ i ] = new Vector2Int( 0, 0 );
				}
				for ( int i = 0; i < MaxDownscales; i++ )
				{
					m_tempAuxDownsampleSizes[ i ] = new Vector2Int( 0, 0 );
				}
				m_starburstMatrix = Matrix4x4.identity;

				// @diogo: Carrying on without a material makes the blits below draw nothing, which reads
				// as a black screen instead of a failure. Bail out so the caller passes the frame through.
				if ( resources.bloomShader == null )
				{
					Utils.Log( "Main Bloom shader not found", LogType.Error );
					m_shaderError = true;
				}

				if ( resources.bloomFinalShader == null )
				{
					Utils.Log( "Bloom Composition shader not found", LogType.Error );
					m_shaderError = true;
				}

				if ( m_shaderError )
				{
					Cleanup();
					return false;
				}

				m_bloomMaterial =  ( m_bloomMaterial != null ) ? m_bloomMaterial : new Material( resources.bloomShader );
				m_bloomMaterial.hideFlags = HideFlags.DontSave;

				m_bloomFinalMaterial =  ( m_bloomFinalMaterial != null ) ? m_bloomFinalMaterial : new Material( resources.bloomFinalShader );
				m_bloomFinalMaterial.hideFlags = HideFlags.DontSave;

				m_lensFlare.TextureFromGradient();
				m_initialized = true;
			}
			return m_initialized;
		}

		public void Cleanup()
		{
			if ( m_settings != null )
			{
				m_settings.OnPrecisionChanged -= CleanupTempFilterRT;
				m_settings.OnTemporalFilterActiveChanged -= CleanupTempFilterRT;
				m_settings = null;
			}

			CleanupTempFilterRT();

			m_bokehFilter?.Cleanup();
			m_bokehFilter = null;

			m_anamorphicGlare?.Cleanup();
			m_anamorphicGlare = null;

			m_lensFlare?.Cleanup();
			m_lensFlare = null;

			if ( m_bloomMaterial != null )
			{
				Material.DestroyImmediate( m_bloomMaterial );
				m_bloomMaterial = null;
			}

			if ( m_bloomFinalMaterial != null )
			{
				Material.DestroyImmediate( m_bloomFinalMaterial );
				m_bloomFinalMaterial = null;
			}

			m_initialized = false;
		}

		private void ApplyGaussianBlur( CommandBuffer cmd, int renderTexture, int renderTextureWidth, int renderTextureHeight, int amount, float radius = 1.0f, bool applyTemporal = false )
		{
			if ( amount == 0 )
			{
				return;
			}

			cmd.SetGlobalFloat( Utils.BlurRadiusId, radius );

			int blurRT = Utils.GetTempRenderTarget( cmd, renderTextureWidth, renderTextureHeight );
			for ( int i = 0; i < amount; i++ )
			{
				cmd.Blit( renderTexture, blurRT, m_bloomMaterial, ( int ) BloomPasses.HorizontalBlur );

				if ( m_settings.TemporalFilteringActive && applyTemporal && i == ( amount - 1 ) )
				{
					if ( m_tempFilterRT != null && m_settings.TemporalFilteringActive )
					{
						float filterVal = m_settings.TemporalFilteringCurve.Evaluate( m_settings.TemporalFilteringValue );
						cmd.SetGlobalFloat( Utils.TempFilterValueId, filterVal );
						cmd.SetGlobalTexture( Utils.AnamorphicRTS[ 0 ], m_tempFilterRT );
						cmd.Blit( blurRT, renderTexture, m_bloomMaterial, ( int ) BloomPasses.VerticalBlurWithTempFilter );
					}
					else
					{
						cmd.Blit( blurRT, renderTexture, m_bloomMaterial, ( int ) BloomPasses.VerticalBlur );
					}

					bool createRT = false;
					if ( m_tempFilterRT != null )
					{
						if ( m_tempFilterRTFormat != Utils.CurrentRTFormat ||
							 m_tempFilterRT.width != renderTextureWidth ||
							 m_tempFilterRT.height != renderTextureHeight )
						{
							CleanupTempFilterRT();
							createRT = true;
						}
					}
					else
					{
						createRT = true;
					}

					if ( createRT )
					{
						CreateTempFilterRT( renderTextureWidth, renderTextureHeight, Utils.CurrentRTFormat );
					}
					m_tempFilterRT.DiscardContents();
					cmd.Blit( renderTexture, m_tempFilterRT );
				}
				else
				{
					cmd.Blit( blurRT, renderTexture, m_bloomMaterial, ( int ) BloomPasses.VerticalBlur );
				}
			}
			Utils.ReleaseTempRenderTarget( cmd, blurRT );
		}

		private void CreateTempFilterRT( int width, int height, RenderTextureFormat format )
		{
			if ( m_tempFilterRT != null )
			{
				CleanupTempFilterRT();
			}

			m_tempFilterRT = new RenderTexture( width, height, 0, format, Utils.CurrentReadWriteMode );
			m_tempFilterRTFormat = format;
			m_tempFilterRT.filterMode = Utils.CurrentFilterMode;
			m_tempFilterRT.wrapMode = Utils.CurrentWrapMode;
			m_tempFilterRT.Create();
		}

		private void CleanupTempFilterRT()
		{
			Utils.DebugModeLog( "Engine.CleanupTempFilterRT()" );

			if ( m_tempFilterRT != null )
			{
				RenderTexture.active = null;
				m_tempFilterRT.Release();
				RenderTexture.DestroyImmediate( m_tempFilterRT );
				m_tempFilterRT = null;
			}
		}

		public void RenderImage( CommandBuffer cmd, Camera camera, RenderTexture src, RenderTargetIdentifier dest )
		{
			RenderImage( cmd, camera, new RenderTargetIdentifier( src ), dest, src.width, src.height );
		}

		public void RenderImage( CommandBuffer cmd, Camera camera, RenderTargetIdentifier src, RenderTargetIdentifier dest, int width, int height )
		{
			if ( m_silentError )
			{
				cmd.Blit( src, dest );
				return;
			}

			Debug.Assert( m_initialized == true );

			if ( !Utils.IsInitialized )
			{
				Utils.InitializeIds();
			}

			if ( m_settings.BokehFilter.Apply )
			{
				camera.depthTextureMode |= DepthTextureMode.Depth;
			}

			if ( m_settings.Precision == PrecisionMode.Low )
			{
				Utils.EnsureKeywordEnabled( m_bloomMaterial, Utils.HighPrecisionKeyword, false );
				Utils.EnsureKeywordEnabled( m_bloomFinalMaterial, Utils.HighPrecisionKeyword, false );
				Utils.CurrentRTFormat = RenderTextureFormat.Default;
			}
			else
			{
				Utils.EnsureKeywordEnabled( m_bloomMaterial, Utils.HighPrecisionKeyword, true );
				Utils.EnsureKeywordEnabled( m_bloomFinalMaterial, Utils.HighPrecisionKeyword, true );

				if ( m_settings.Precision == PrecisionMode.Medium && SystemInfo.SupportsRenderTextureFormat( RenderTextureFormat.RGB111110Float ) )
				{
					Utils.CurrentRTFormat = RenderTextureFormat.RGB111110Float;
				}
				else
				{
					Utils.CurrentRTFormat = RenderTextureFormat.DefaultHDR;
				}
			}

			Transform cameraTransform = camera.transform;

			float totalCamRot = Mathf.Acos( Vector3.Dot( cameraTransform.right, Vector3.right ) );
			if ( Vector3.Cross( cameraTransform.right, Vector3.right ).y > 0 )
			{
				totalCamRot = -totalCamRot;
			}

			int lensFlareRT = -1;
			int lensGlareRT = -1;

			if ( m_settings.Precision == PrecisionMode.Low )
			{
				cmd.SetGlobalVector( Utils.BloomRangeId, new Vector2( m_settings.Range, 1f / m_settings.Range ) );
			}

			Vector4 bloomParams = new Vector4( m_settings.OverallIntensity, m_settings.OverallThreshold, m_settings.UpscaleBlurRadius, 0 );

			cmd.SetGlobalVector( Utils.BloomParamsId, bloomParams );

			// @diogo: Scatter spreads the bloom over the mips the way Unity's Bloom does. Natural
			// composes the mips straight off their own targets, so the spread goes into the
			// composition weights as is. Realistic composes off an upscale chain that sums each mip
			// onto the ones below it, which would pile the spread on top of itself, so the chain
			// runs as a lerp that lands the same spread and the composition takes its top alone.
			float[] upscaleWeights = m_settings.UpscaleWeights;
			Vector2 upscaleMix = Vector2.one;
			if ( m_settings.Scatter >= 0f )
			{
				int mipCount = m_settings.BloomDownsampleCount;
				upscaleWeights = m_scatterWeights;
				if ( m_settings.UpscaleQuality == UpscaleQualityEnum.Realistic )
				{
					float spread = AmplifyBloomSettings.ScatterSpread( m_settings.Scatter );
					upscaleMix = new Vector2( 1f - spread, spread );
					for ( int i = 0; i < mipCount; i++ )
					{
						upscaleWeights[ i ] = 0f;
					}
					upscaleWeights[ mipCount - 1 ] = 1f;
				}
				else
				{
					// @diogo: Bound from the smallest mip up, hence the flip.
					for ( int mip = 0; mip < mipCount; mip++ )
					{
						upscaleWeights[ mipCount - 1 - mip ] = AmplifyBloomSettings.ScatterWeight( m_settings.Scatter, mip, mipCount );
					}
				}
			}
			cmd.SetGlobalVector( Utils.UpscaleMixId, upscaleMix );

			int thresholdResDiv = 1;
			switch ( m_settings.MainThresholdSize )
			{
				case MainThresholdSizeEnum.Half: thresholdResDiv = 2; break;
				case MainThresholdSizeEnum.Quarter: thresholdResDiv = 4; break;
			}

			Utils.EnsureKeywordEnabled( m_bloomMaterial, Utils.SoftKneeKeyword, m_settings.ThresholdMode == ThresholdModeEnum.SoftKnee );

			// CALCULATE THRESHOLD
			int thresholdRT = Utils.GetTempRenderTarget( cmd, width / thresholdResDiv, height / thresholdResDiv );
			if ( m_settings.MaskTexture != null )
			{
				cmd.SetGlobalTexture( Utils.MaskTextureId, m_settings.MaskTexture );
				cmd.Blit( src, thresholdRT, m_bloomMaterial, ( int ) BloomPasses.ThresholdMask );
			}
			else
			{
				cmd.Blit( src, thresholdRT, m_bloomMaterial, ( int ) BloomPasses.Threshold );
			}

			if ( m_settings.DebugToScreen == DebugToScreenEnum.MainThreshold )
			{
				cmd.Blit( thresholdRT, dest, m_bloomMaterial, ( int ) BloomPasses.Decode );
				Utils.ReleaseAllRT( cmd );
				return;
			}

			// DOWNSAMPLE
			bool applyGaussian = true;
			int downsampleRT = thresholdRT;
			int downsampleWidth = width / thresholdResDiv;
			int downsampleHeight = height / thresholdResDiv;
			if ( m_settings.BloomDownsampleCount > 0 )
			{
				applyGaussian = false;
				int tempW = downsampleWidth;
				int tempH = downsampleHeight;
				for ( int i = 0; i < m_settings.BloomDownsampleCount; i++ )
				{
					m_tempDownsamplesSizes[ i ] = new Vector2Int( tempW, tempH );
					int currW = ( tempW + 1 ) >> 1;
					int currH = ( tempH + 1 ) >> 1;
					m_tempAuxDownsampleSizes[ i ] = new Vector2Int( currW, currH );
					m_tempAuxDownsampleRTs[ i ] = Utils.GetTempRenderTarget( cmd, currW, currH );
					if ( i == 0 )
					{
						if ( !m_settings.TemporalFilteringActive || m_settings.GaussianSteps[ i ] != 0 )
						{
							if ( m_settings.UpscaleQuality == UpscaleQualityEnum.Realistic )
							{
								cmd.Blit( downsampleRT, m_tempAuxDownsampleRTs[ i ], m_bloomMaterial, ( int ) BloomPasses.DownsampleWithKaris );
							}
							else
							{
								cmd.Blit( downsampleRT, m_tempAuxDownsampleRTs[ i ], m_bloomMaterial, ( int ) BloomPasses.DownsampleWithoutKaris );
							}
						}
						else
						{
							if ( m_tempFilterRT != null && m_settings.TemporalFilteringActive )
							{
								float filterVal = m_settings.TemporalFilteringCurve.Evaluate( m_settings.TemporalFilteringValue );
								cmd.SetGlobalFloat( Utils.TempFilterValueId, filterVal );
								cmd.SetGlobalTexture( Utils.AnamorphicRTS[ 0 ], m_tempFilterRT );
								if ( m_settings.UpscaleQuality == UpscaleQualityEnum.Realistic )
								{
									cmd.Blit( downsampleRT, m_tempAuxDownsampleRTs[ i ], m_bloomMaterial, ( int ) BloomPasses.DownsampleWithTempFilterWithKaris );
								}
								else
								{
									cmd.Blit( downsampleRT, m_tempAuxDownsampleRTs[ i ], m_bloomMaterial, ( int ) BloomPasses.DownsampleWithTempFilterWithoutKaris );
								}
							}
							else
							{
								if ( m_settings.UpscaleQuality == UpscaleQualityEnum.Realistic )
								{
									cmd.Blit( downsampleRT, m_tempAuxDownsampleRTs[ i ], m_bloomMaterial, ( int ) BloomPasses.DownsampleWithKaris );
								}
								else
								{
									cmd.Blit( downsampleRT, m_tempAuxDownsampleRTs[ i ], m_bloomMaterial, ( int ) BloomPasses.DownsampleWithoutKaris );
								}
							}

							bool createRT = false;
							if ( m_tempFilterRT != null )
							{
								if ( m_tempFilterRTFormat != Utils.CurrentRTFormat ||
									 m_tempFilterRT.width != currW ||
									 m_tempFilterRT.height != currH )
								{
									CleanupTempFilterRT();
									createRT = true;
								}
							}
							else
							{
								createRT = true;
							}

							if ( createRT )
							{
								CreateTempFilterRT( currW, currH, Utils.CurrentRTFormat );
							}

							m_tempFilterRT.DiscardContents();
							cmd.Blit( m_tempAuxDownsampleRTs[ i ], m_tempFilterRT );
							if ( m_settings.DebugToScreen == DebugToScreenEnum.TemporalFilter )
							{
								cmd.Blit( m_tempAuxDownsampleRTs[ i ], dest );
								Utils.ReleaseAllRT( cmd );
								return;
							}
						}
					}
					else
					{
						cmd.Blit( m_tempAuxDownsampleRTs[ i - 1 ], m_tempAuxDownsampleRTs[ i ], m_bloomMaterial, ( int ) BloomPasses.DownsampleNoWeightedAvg );
					}

					if ( m_settings.GaussianSteps[ i ] > 0 )
					{
						ApplyGaussianBlur( cmd, m_tempAuxDownsampleRTs[ i ], currW, currH, m_settings.GaussianSteps[ i ], m_settings.GaussianRadius[ i ], i == 0 );
						if ( m_settings.TemporalFilteringActive && m_settings.DebugToScreen == DebugToScreenEnum.TemporalFilter )
						{
							cmd.Blit( m_tempAuxDownsampleRTs[ i ], dest );
							Utils.ReleaseAllRT( cmd );
							return;
						}
					}

					tempW = currW;
					tempH = currH;
				}

				downsampleRT = m_tempAuxDownsampleRTs[ m_settings.FeaturesSourceId ];
				downsampleWidth = m_tempAuxDownsampleSizes[ m_settings.FeaturesSourceId ].x;
				downsampleHeight = m_tempAuxDownsampleSizes[ m_settings.FeaturesSourceId ].y;
				Utils.ReleaseTempRenderTarget( cmd, thresholdRT );
			}

			// BOKEH FILTER
			if ( m_settings.BokehFilter.Apply && m_settings.BokehFilter.ApplyOnBloomSource )
			{
				m_bokehFilter.ApplyBokehFilter( cmd, downsampleRT, downsampleWidth, downsampleHeight, m_bloomMaterial );
				if ( m_settings.DebugToScreen == DebugToScreenEnum.BokehFilter )
				{
					cmd.Blit( downsampleRT, dest );
					Utils.ReleaseAllRT( cmd );
					return;
				}
			}

			// FEATURES THRESHOLD
			int featuresRT = -1;
			bool releaseFeaturesRT = false;
			if ( m_settings.SeparateFeaturesThreshold )
			{
				bloomParams.y = m_settings.FeaturesThreshold;
				cmd.SetGlobalVector( Utils.BloomParamsId, bloomParams );
				featuresRT = Utils.GetTempRenderTarget( cmd, downsampleWidth, downsampleHeight );
				releaseFeaturesRT = true;
				cmd.Blit( downsampleRT, featuresRT, m_bloomMaterial, ( int ) BloomPasses.Threshold );
				if ( m_settings.DebugToScreen == DebugToScreenEnum.FeaturesThreshold )
				{
					cmd.Blit( featuresRT, dest );
					Utils.ReleaseAllRT( cmd );
					return;
				}
			}
			else
			{
				featuresRT = downsampleRT;
			}

			if ( m_settings.BokehFilter.Apply && !m_settings.BokehFilter.ApplyOnBloomSource )
			{
				if ( !releaseFeaturesRT )
				{
					releaseFeaturesRT = true;
					featuresRT = Utils.GetTempRenderTarget( cmd, downsampleWidth, downsampleHeight );
					cmd.Blit( downsampleRT, featuresRT );
				}

				m_bokehFilter.ApplyBokehFilter( cmd, featuresRT, downsampleWidth, downsampleHeight, m_bloomMaterial );
				if ( m_settings.DebugToScreen == DebugToScreenEnum.BokehFilter )
				{
					cmd.Blit( featuresRT, dest );
					Utils.ReleaseAllRT( cmd );
					return;
				}
			}

			// LENS FLARE
			if ( m_settings.LensFlare.Apply && m_settings.DebugToScreen != DebugToScreenEnum.Bloom )
			{
				m_lensFlare.TextureFromGradient();
				lensFlareRT = m_lensFlare.ApplyFlare( cmd, m_bloomMaterial, featuresRT, downsampleWidth, downsampleHeight );
				ApplyGaussianBlur( cmd, lensFlareRT, downsampleWidth, downsampleHeight, m_settings.LensFlare.GaussianBlurAmount );
				if ( m_settings.DebugToScreen == DebugToScreenEnum.LensFlare )
				{
					cmd.Blit( lensFlareRT, dest );
					Utils.ReleaseAllRT( cmd );
					return;
				}
			}

			//ANAMORPHIC GLARE
			if ( m_settings.LensGlare.Apply && m_settings.DebugToScreen != DebugToScreenEnum.Bloom )
			{
				lensGlareRT = Utils.GetTempRenderTarget( cmd, downsampleWidth, downsampleHeight );

				m_anamorphicGlare.OnRenderImage( cmd, m_bloomMaterial, featuresRT, lensGlareRT, downsampleWidth, downsampleHeight, totalCamRot );
				if ( m_settings.DebugToScreen == DebugToScreenEnum.LensGlare )
				{
					cmd.Blit( lensGlareRT, dest );
					Utils.ReleaseAllRT( cmd );
					return;
				}
			}

			if ( releaseFeaturesRT )
			{
				Utils.ReleaseTempRenderTarget( cmd, featuresRT );
			}

			//BLUR
			if ( applyGaussian )
			{
				ApplyGaussianBlur( cmd, downsampleRT, downsampleWidth, downsampleHeight, m_settings.GaussianSteps[ 0 ], m_settings.GaussianRadius[ 0 ] );
			}

			//UPSAMPLE
			if ( m_settings.BloomDownsampleCount > 0 )
			{
				if ( m_settings.BloomDownsampleCount == 1 )
				{
					if ( m_settings.UpscaleQuality == UpscaleQualityEnum.Realistic )
					{
						ApplyUpscale( cmd );
						cmd.SetGlobalTexture( Utils.MipResultsRTS[ 0 ], m_tempUpscaleRTs[ 0 ] );
					}
					else
					{
						cmd.SetGlobalTexture( Utils.MipResultsRTS[ 0 ], m_tempAuxDownsampleRTs[ 0 ] );
					}
					cmd.SetGlobalFloat( Utils.UpscaleWeightsStr[ 0 ], upscaleWeights[ 0 ] );
				}
				else
				{
					if ( m_settings.UpscaleQuality == UpscaleQualityEnum.Realistic )
					{
						ApplyUpscale( cmd );
						for ( int i = 0; i < m_settings.BloomDownsampleCount; i++ )
						{
							int id = m_settings.BloomDownsampleCount - i - 1;
							cmd.SetGlobalTexture( Utils.MipResultsRTS[ id ], m_tempUpscaleRTs[ i ] );
							cmd.SetGlobalFloat( Utils.UpscaleWeightsStr[ id ], upscaleWeights[ i ] );
						}
					}
					else
					{
						for ( int i = 0; i < m_settings.BloomDownsampleCount; i++ )
						{
							int id = m_settings.BloomDownsampleCount - 1 - i;
							cmd.SetGlobalTexture( Utils.MipResultsRTS[ id ], m_tempAuxDownsampleRTs[ id ] );
							cmd.SetGlobalFloat( Utils.UpscaleWeightsStr[ id ], upscaleWeights[ i ] );
						}
					}
				}
			}
			else
			{
				cmd.SetGlobalTexture( Utils.MipResultsRTS[ 0 ], downsampleRT );
				cmd.SetGlobalFloat( Utils.UpscaleWeightsStr[ 0 ], 1 );
			}

			if ( m_settings.DebugToScreen == DebugToScreenEnum.Bloom )
			{
				cmd.SetGlobalFloat( Utils.SourceContributionId, 0 );
				FinalComposition( cmd, 0, 1, src, dest, 0 );
				return;
			}

			// FINAL COMPOSITION
			if ( m_settings.BloomDownsampleCount > 1 )
			{
				for ( int i = 0; i < m_settings.BloomDownsampleCount; i++ )
				{
					cmd.SetGlobalFloat( Utils.LensDirtWeightsStr[ m_settings.BloomDownsampleCount - i - 1 ], m_settings.LensDirtWeights[ i ] );
					cmd.SetGlobalFloat( Utils.LensStarburstWeightsStr[ m_settings.BloomDownsampleCount - i - 1 ], m_settings.LensStarburstWeights[ i ] );
				}
			}
			else
			{
				cmd.SetGlobalFloat( Utils.LensDirtWeightsStr[ 0 ], m_settings.LensDirtWeights[ 0 ] );
				cmd.SetGlobalFloat( Utils.LensStarburstWeightsStr[ 0 ], m_settings.LensStarburstWeights[ 0 ] );
			}

			// LENS FLARE
			if ( m_settings.LensFlare.Apply )
			{
				cmd.SetGlobalTexture( Utils.LensFlareRTId, lensFlareRT );
			}

			//LENS GLARE
			if ( m_settings.LensGlare.Apply )
			{
				cmd.SetGlobalTexture( Utils.LensGlareRTId, lensGlareRT );
			}

			// LENS DIRT
			if ( m_settings.ApplyLensDirt )
			{
				cmd.SetGlobalTexture( Utils.LensDirtRTId, m_settings.LensDirtTexture );
				cmd.SetGlobalFloat( Utils.LensDirtStrengthId, m_settings.LensDirtStrength );

				if ( m_settings.DebugToScreen == DebugToScreenEnum.LensDirt )
				{
					FinalComposition( cmd, 0, 0, src, dest, 2 );
					return;
				}
			}

			// LENS STARBURST
			if ( m_settings.ApplyLensStarburst )
			{
				m_starburstMatrix[ 0, 0 ] = Mathf.Cos( totalCamRot );
				m_starburstMatrix[ 0, 1 ] = -Mathf.Sin( totalCamRot );
				m_starburstMatrix[ 1, 0 ] = Mathf.Sin( totalCamRot );
				m_starburstMatrix[ 1, 1 ] = Mathf.Cos( totalCamRot );

				cmd.SetGlobalMatrix( Utils.LensFlareStarMatrixId, m_starburstMatrix );
				cmd.SetGlobalFloat( Utils.LensFlareStarburstStrengthId, m_settings.LensStarburstStrength );
				cmd.SetGlobalTexture( Utils.LensStarburstRTId, m_settings.LensStarburstTexture );

				if ( m_settings.DebugToScreen == DebugToScreenEnum.LensStarburst )
				{
					FinalComposition( cmd, 0, 0, src, dest, 1 );
					return;
				}
			}

			if ( m_settings.TargetTexture != null )
			{
				m_settings.TargetTexture.DiscardContents();
				FinalComposition( cmd, 0, 1, src, m_settings.TargetTexture, -1 );
				cmd.Blit( src, dest );
			}
			else
			{
				FinalComposition( cmd, 1, 1, src, dest, -1 );
			}
		}

		private void FinalComposition( CommandBuffer cmd, float srcContribution, float upscaleContribution, RenderTargetIdentifier src, RenderTargetIdentifier dest, int forcePassId )
		{
			cmd.SetGlobalFloat( Utils.SourceContributionId, srcContribution );
			cmd.SetGlobalFloat( Utils.UpscaleContributionId, upscaleContribution );

			int passCount = 0;
			if ( forcePassId > -1 )
			{
				passCount = forcePassId;
			}
			else
			{
				if ( m_settings.LensFlare.Apply )
				{
					passCount = passCount | 8;
				}

				if ( m_settings.LensGlare.Apply )
				{
					passCount = passCount | 4;
				}

				if ( m_settings.ApplyLensDirt )
				{
					passCount = passCount | 2;
				}

				if ( m_settings.ApplyLensStarburst )
				{
					passCount = passCount | 1;
				}
			}
			passCount += ( m_settings.BloomDownsampleCount - 1 ) * 16;
			cmd.Blit( src, dest, m_bloomFinalMaterial, passCount );
			Utils.ReleaseAllRT( cmd );
		}

		private void ApplyUpscale( CommandBuffer cmd )
		{
			int beginIdx = ( m_settings.BloomDownsampleCount - 1 );
			int upscaleIdx = 0;
			for ( int downscaleIdx = beginIdx; downscaleIdx > -1; downscaleIdx-- )
			{
				m_tempUpscaleRTs[ upscaleIdx ] = Utils.GetTempRenderTarget( cmd, m_tempDownsamplesSizes[ downscaleIdx ].x, m_tempDownsamplesSizes[ downscaleIdx ].y );
				if ( downscaleIdx == beginIdx )
				{
					cmd.Blit( m_tempAuxDownsampleRTs[ beginIdx ], m_tempUpscaleRTs[ upscaleIdx ], m_bloomMaterial, ( int ) BloomPasses.UpscaleFirstPass );
				}
				else
				{
					cmd.SetGlobalTexture( Utils.AnamorphicRTS[ 0 ], m_tempUpscaleRTs[ upscaleIdx - 1 ] );
					cmd.Blit( m_tempAuxDownsampleRTs[ downscaleIdx ], m_tempUpscaleRTs[ upscaleIdx ], m_bloomMaterial, ( int ) BloomPasses.Upscale );
				}
				upscaleIdx++;
			}
		}
	}
}
