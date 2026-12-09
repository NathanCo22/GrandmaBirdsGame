// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using System;
using UnityEngine;

namespace AmplifyBloom
{
	public class AmplifyBloomSettings
	{
		// Header
		[SerializeField] private UpscaleQualityEnum m_upscaleQuality = UpscaleQualityEnum.Realistic;
		[SerializeField] private MainThresholdSizeEnum m_mainThresholdSize = MainThresholdSizeEnum.Full;
		[SerializeField] private ThresholdModeEnum m_thresholdMode = ThresholdModeEnum.SoftKnee;
		[SerializeField] private PrecisionMode m_precision = PrecisionMode.Medium;
		[SerializeField] private float m_range = 500;
		[SerializeField] private float m_overallIntensity = 0.8f;
		[SerializeField] private float m_overallThreshold = 0.53f;

		[SerializeField] private Texture m_maskTexture = null;
		[SerializeField] private RenderTexture m_targetTexture = null;
		[SerializeField] private DebugToScreenEnum m_debugToScreen = DebugToScreenEnum.None;

		// Header: Mip Settings
		[SerializeField] private int m_bloomDownsampleCount = 6;
		[SerializeField] private float m_upscaleBlurRadius = 1f;
		[SerializeField] private int m_featuresSourceId = 0;

		// Header: Mip Weights
		[SerializeField] private int[] m_gaussianSteps = new int[ AmplifyBloomEngine.MaxDownscales ] { 1, 1, 1, 1, 1, 1 };
		[SerializeField] private float[] m_gaussianRadius = new float[ AmplifyBloomEngine.MaxDownscales ] { 1, 1, 1, 1, 1, 1 };
		[SerializeField] private float[] m_upscaleWeights = new float[ AmplifyBloomEngine.MaxDownscales ] { 0.0842f, 0.1282f, 0.1648f, 0.2197f, 0.2197f, 0.1831f };
		// @diogo: Negative leaves the weights above in charge, zero and up spreads the bloom over
		// the mips like Unity's Bloom Scatter, see the engine.
		public const float ScatterOff = -1f;
		public const float DefaultScatter = 0.7f;
		[SerializeField] private float m_scatter = ScatterOff;

		// Bloom
		//[SerializeField] private bool m_applyBloom = true;
		//[SerializeField] private float m_bloomIntensity = 0.8f;

		// Temporal Filter
		[SerializeField] private bool m_temporalFilteringActive = false;
		[SerializeField] private AnimationCurve m_temporalFilteringCurve= new AnimationCurve( new Keyframe( 0, 0 ), new Keyframe( 1, 0.999f ) );
		[SerializeField] private float m_temporalFilteringValue = 0.05f;

		// Features Threshold
		[SerializeField] private bool m_separateFeaturesThreshold = false;
		[SerializeField] private float m_featuresThreshold = 0.05f;

		// Lens Dirt
		[SerializeField] private bool m_applyLensDirt = true;
		[SerializeField] private float m_lensDirtStrength = 2f;
		[SerializeField] private float[] m_lensDirtWeights = new float[ AmplifyBloomEngine.MaxDownscales ] { 0.0670f, 0.1020f, 0.1311f, 0.1749f, 0.2332f, 0.3f };
		[SerializeField] private Texture m_lensDirtTexture;

		// Lens Starburst
		[SerializeField] private bool m_applyLensStarburst = true;
		[SerializeField] private float m_lensStarburstStrength = 2f;
		[SerializeField] private float[] m_lensStarburstWeights = new float[ AmplifyBloomEngine.MaxDownscales ] { 0.0670f, 0.1020f, 0.1311f, 0.1749f, 0.2332f, 0.3f };
		[SerializeField] private Texture m_lensStarburstTexture;


		// Bokeh Filter
		[SerializeField] private AmplifyBokehSettings m_bokehFilter = new AmplifyBokehSettings();

		// Lens Flare
		[SerializeField] private AmplifyLensFlareSettings m_lensFlare = new AmplifyLensFlareSettings();

		// Lens Glare
		[SerializeField] private AmplifyGlareSettings m_anamorphicGlare = new AmplifyGlareSettings();

		public Action OnPrecisionChanged;
		public Action OnTemporalFilterActiveChanged;

		public UpscaleQualityEnum UpscaleQuality
		{
			get => m_upscaleQuality;
			set => m_upscaleQuality = value;
		}

		public MainThresholdSizeEnum MainThresholdSize
		{
			get => m_mainThresholdSize;
			set => m_mainThresholdSize = value;
		}

		public ThresholdModeEnum ThresholdMode
		{
			get => m_thresholdMode;
			set => m_thresholdMode = value;
		}

		public PrecisionMode Precision
		{
			get => m_precision;
			set
			{
				if ( m_precision != value )
				{
					m_precision = value;
					OnPrecisionChanged?.Invoke();
				}
			}
		}

		public float Range
		{
			get => m_range;
			set => m_range = Mathf.Max( 0f, value );
		}

		public float OverallIntensity
		{
			get => m_overallIntensity;
			set => m_overallIntensity = Mathf.Max( 0f, value );
		}

		public float OverallThreshold
		{
			get => m_overallThreshold;
			set => m_overallThreshold = Mathf.Max( 0f, value );
		}

		public Texture MaskTexture
		{
			get => m_maskTexture;
			set => m_maskTexture = value;
		}

		public RenderTexture TargetTexture
		{
			get => m_targetTexture;
			set => m_targetTexture = value;
		}

		public DebugToScreenEnum DebugToScreen
		{
			get => m_debugToScreen;
			set => m_debugToScreen = value;
		}

		public int BloomDownsampleCount
		{
			get => m_bloomDownsampleCount;
			set => m_bloomDownsampleCount = Mathf.Clamp( value, AmplifyBloomEngine.MinDownscales, AmplifyBloomEngine.MaxDownscales );
		}

		public float UpscaleBlurRadius
		{
			get => m_upscaleBlurRadius;
			set => m_upscaleBlurRadius = value;
		}

		public int FeaturesSourceId
		{
			get => m_featuresSourceId;
			set => m_featuresSourceId = Mathf.Clamp( value, 0, m_bloomDownsampleCount - 1 );
		}

		public int[] GaussianSteps
		{
			get => m_gaussianSteps;
			set => m_gaussianSteps = value;
		}

		public float[] GaussianRadius
		{
			get => m_gaussianRadius;
			set => m_gaussianRadius = value;
		}

		public float[] UpscaleWeights
	{
			get => m_upscaleWeights;
			set => m_upscaleWeights = value;
		}

		public float Scatter
		{
			get => m_scatter;
			set => m_scatter = Mathf.Min( value, 1f );
		}

		// @diogo: The share of what reaches a mip that it hands down to the next. Pulled off the
		// ends of the slider like Unity does, else either end lands the whole bloom on one mip.
		public static float ScatterSpread( float scatter )
		{
			return Mathf.Lerp( 0.05f, 0.95f, scatter );
		}

		// @diogo: What a mip contributes once each one keeps its share and hands the rest down, the
		// last keeping all it is handed, so the mips add up to one whatever their count. Mip 0 is
		// the largest.
		public static float ScatterWeight( float scatter, int mip, int mipCount )
		{
			float spread = ScatterSpread( scatter );
			float weight = Mathf.Pow( spread, mip );
			if ( mip < mipCount - 1 )
			{
				weight *= 1f - spread;
			}
			return weight;
		}

		//public bool ApplyBloom
		//{
		//	get => m_applyBloom;
		//	set => m_applyBloom = value;
		//}
		//
		//public float BloomIntensity
		//{
		//	get => m_bloomIntensity;
		//	set => m_bloomIntensity = Mathf.Max( 0f, value );
		//}

		public bool TemporalFilteringActive
		{
			get => m_temporalFilteringActive;
			set
			{
				if ( m_temporalFilteringActive != value )
				{
					m_temporalFilteringActive = value;
					OnTemporalFilterActiveChanged?.Invoke();
				}
			}
		}

		public AnimationCurve TemporalFilteringCurve
		{
			get => m_temporalFilteringCurve;
			set => m_temporalFilteringCurve = value;
		}

		public float TemporalFilteringValue
		{
			get => m_temporalFilteringValue;
			set => m_temporalFilteringValue = value;
		}

		public bool SeparateFeaturesThreshold
		{
			get => m_separateFeaturesThreshold;
			set => m_separateFeaturesThreshold = value;
		}

		public float FeaturesThreshold
		{
			get => m_featuresThreshold;
			set => m_featuresThreshold = Mathf.Max( 0f, value );
		}

		public bool ApplyLensDirt
		{
			get => m_applyLensDirt;
			set => m_applyLensDirt = value;
		}

		public float LensDirtStrength
		{
			get => m_lensDirtStrength;
			set => m_lensDirtStrength = Mathf.Max( 0f, value );
		}

		public float[] LensDirtWeights
		{
			get => m_lensDirtWeights;
			set => m_lensDirtWeights = value;
		}

		public Texture LensDirtTexture
		{
			get => m_lensDirtTexture;
			set => m_lensDirtTexture = value;
		}

		public bool ApplyLensStarburst
		{
			get => m_applyLensStarburst;
			set => m_applyLensStarburst = value;
		}

		public float LensStarburstStrength
		{
			get => m_lensStarburstStrength;
			set => m_lensStarburstStrength = Mathf.Max( 0f, value );
		}

		public float[] LensStarburstWeights
		{
			get => m_lensStarburstWeights;
			set => m_lensStarburstWeights = value;
		}

		public Texture LensStarburstTexture
		{
			get => m_lensStarburstTexture;
			set => m_lensStarburstTexture = value;
		}

		public bool ApplyBokehFilter
		{
			get => m_bokehFilter.Apply;
			set => m_bokehFilter.Apply = value;
		}

		public bool ApplyLensFlare
		{
			get => m_lensFlare.Apply;
			set => m_lensFlare.Apply = value;
		}

		public bool ApplyLensGlare
		{
			get => m_anamorphicGlare.Apply;
			set => m_anamorphicGlare.Apply = value;
		}

		public AmplifyGlareSettings LensGlare => m_anamorphicGlare;
		public AmplifyBokehSettings BokehFilter => m_bokehFilter;
		public AmplifyLensFlareSettings LensFlare => m_lensFlare;
	}
}

