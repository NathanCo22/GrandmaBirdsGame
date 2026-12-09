// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

#if HAS_UNIVERSAL_RENDER_PIPELINE

using System;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace AmplifyBloom.Universal
{
	[DisplayInfo( name = "Amplify Bloom" )]
#if UNITY_2023_1_OR_NEWER
	[Serializable, VolumeComponentMenu( "Post-processing/Amplify Bloom" )]
	[SupportedOnRenderPipeline( typeof( UniversalRenderPipelineAsset ) )]
#else
	[Serializable, VolumeComponentMenuForRenderPipeline( "Post-processing/Amplify Bloom", typeof( UniversalRenderPipeline ) )]
#endif
	public class AmplifyBloomProfile : VolumeComponent, IPostProcessComponent
	{
		// Bloom
		public MinFloatParameter intensity = new MinFloatParameter( 0.0f, 0f );
		public MinFloatParameter threshold = new MinFloatParameter( 0.53f, 0f );
		// @diogo: Off until a volume sets it, so older profiles keep rendering from their mip weights.
		public ScatterParameter scatter = new ScatterParameter( AmplifyBloomSettings.ScatterOff );
		public TextureParameter maskTexture = new TextureParameter( null );
		public DebugToScreenParameter debugToScreen = new DebugToScreenParameter( DebugToScreenEnum.None );

		// Mip Settings
		public ClampedIntParameter downsampleCount = new ClampedIntParameter( AmplifyBloomEngine.MaxDownscales, 1, AmplifyBloomEngine.MaxDownscales );
		public ClampedFloatParameter upscaleBlurRadius = new ClampedFloatParameter( 1f, 1f, 3f );
		public ClampedIntParameter featuresSourceId = new ClampedIntParameter( 1, 1, AmplifyBloomEngine.MaxDownscales );

		// Mip Weights
		public MipWeightParameter mipWeight0 = new MipWeightParameter( new MipWeight( 1, 1, 0.1831f ) );
		public MipWeightParameter mipWeight1 = new MipWeightParameter( new MipWeight( 1, 1, 0.2197f ) );
		public MipWeightParameter mipWeight2 = new MipWeightParameter( new MipWeight( 1, 1, 0.2197f ) );
		public MipWeightParameter mipWeight3 = new MipWeightParameter( new MipWeight( 1, 1, 0.1648f ) );
		public MipWeightParameter mipWeight4 = new MipWeightParameter( new MipWeight( 1, 1, 0.1282f ) );
		public MipWeightParameter mipWeight5 = new MipWeightParameter( new MipWeight( 1, 1, 0.0842f ) );

		// Features Threshold
		public BoolParameter featuresThresholdEnabled = new BoolParameter( false );
		public MinFloatParameter featuresThresholdValue = new MinFloatParameter( 0.05f, 0f );

		// Lens Dirt
		public MinFloatParameter lensDirtIntensity = new MinFloatParameter( 0f, 0f );
		public MinFloatParameter lensDirtMipWeight0 = new MinFloatParameter( 0.0670f, 0f );
		public MinFloatParameter lensDirtMipWeight1 = new MinFloatParameter( 0.1020f, 0f );
		public MinFloatParameter lensDirtMipWeight2 = new MinFloatParameter( 0.1311f, 0f );
		public MinFloatParameter lensDirtMipWeight3 = new MinFloatParameter( 0.1749f, 0f );
		public MinFloatParameter lensDirtMipWeight4 = new MinFloatParameter( 0.2332f, 0f );
		public MinFloatParameter lensDirtMipWeight5 = new MinFloatParameter( 0.3000f, 0f );
		public TextureParameter lensDirtTexture = new TextureParameter( null );

		// Lens Starburst
		public MinFloatParameter lensStarburstIntensity = new MinFloatParameter( 0f, 0f );
		public MinFloatParameter lensStarburstMipWeight0 = new MinFloatParameter( 0.0670f, 0f );
		public MinFloatParameter lensStarburstMipWeight1 = new MinFloatParameter( 0.1020f, 0f );
		public MinFloatParameter lensStarburstMipWeight2 = new MinFloatParameter( 0.1311f, 0f );
		public MinFloatParameter lensStarburstMipWeight3 = new MinFloatParameter( 0.1749f, 0f );
		public MinFloatParameter lensStarburstMipWeight4 = new MinFloatParameter( 0.2332f, 0f );
		public MinFloatParameter lensStarburstMipWeight5 = new MinFloatParameter( 0.3000f, 0f );
		public TextureParameter lensStarburstTexture = new TextureParameter( null );

		// Bokeh Filter
		public BoolParameter bokehFilterEnabled = new BoolParameter( false );
		public BoolParameter bokehApplyOnBloomSource = new BoolParameter( false );
		public ApertureShapeParameter bokehApertureShape = new ApertureShapeParameter( ApertureShape.Hexagon );
		public ClampedFloatParameter bokehOffsetRotation = new ClampedFloatParameter( 0f, 0f, 360f );
		public ClampedFloatParameter bokehSampleRadius = new ClampedFloatParameter( 0.5f, 0.01f, 1f );
		public ClampedFloatParameter bokehAperture = new ClampedFloatParameter( 0.05f, 0.01f, 0.05f );
		public ClampedFloatParameter bokehFocalLength = new ClampedFloatParameter( 0.018f, 0.018f, 0.055f );
		public ClampedFloatParameter bokehFocalDistance = new ClampedFloatParameter( 1.34f, 0.055f, 3f );
		public ClampedFloatParameter bokehMaxCoCDiameter = new ClampedFloatParameter( 0.18f, 0f, 2f );

		// Lens Flare
		public MinFloatParameter lensFlareIntensity = new MinFloatParameter( 0f, 0f );
		public ClampedIntParameter lensFlareGaussianBlurAmount = new ClampedIntParameter( 1, 0, 3 );
		public GradientParameter lensFlareGradient = new GradientParameter( new Gradient() );

		// Lens Flare Ghosts
		public MinFloatParameter lensFlareGhostIntensity = new MinFloatParameter( 0.8f, 0f );
		public ClampedIntParameter lensFlareGhostAmount = new ClampedIntParameter( 3, 0, AmplifyBloomEngine.MaxGhosts );
		public ClampedFloatParameter lensFlareGhostDispersal = new ClampedFloatParameter( 0.228f, 0.01f, 1f );
		public ClampedFloatParameter lensFlareGhostChromaticDistortion = new ClampedFloatParameter( 2f, 0f, 10f );
		public ClampedFloatParameter lensFlareGhostPowerFactor = new ClampedFloatParameter( 1f, 0f, 2f );
		public ClampedFloatParameter lensFlareGhostPowerFalloff = new ClampedFloatParameter( 4f, 1f, 128f );

		// Lens Flare Halo
		public MinFloatParameter lensFlareHaloIntensity = new MinFloatParameter( 0.1f, 0f );
		public ClampedFloatParameter lensFlareHaloWidth = new ClampedFloatParameter( 0.573f, 0f, 1f );
		public ClampedFloatParameter lensFlareHaloChromaticDistortion = new ClampedFloatParameter( 1.51f, 0f, 10f );
		public ClampedFloatParameter lensFlareHaloPowerFactor = new ClampedFloatParameter( 1f, 1f, 2f );
		public ClampedFloatParameter lensFlareHaloPowerFalloff = new ClampedFloatParameter( 128f, 1f, 128f );

		// Lens Glare
		public MinFloatParameter lensGlareIntensity = new MinFloatParameter( 0.0f, 0f );
		public ClampedFloatParameter lensGlareOverallStreakScale = new ClampedFloatParameter( 1f, 0f, 2f );
		public ColorParameter lensGlareOverallTint = new ColorParameter( Color.white );
		public GradientParameter lensGlareChromaticAberrationGradient = new GradientParameter( new Gradient() );
		public GlareLibTypeParameter lensGlareType = new GlareLibTypeParameter( GlareLibType.CheapLens );
		public CustomGlareParameter lensGlareCustom = new CustomGlareParameter( null );
		public ClampedFloatParameter lensGlarePerPassDisplacement = new ClampedFloatParameter( 4f, 1f, 8f );
		public ClampedIntParameter lensGlareMaxPassCount = new ClampedIntParameter( AmplifyGlare.MaxPasses, 1, AmplifyGlare.MaxPasses );

		public void ApplyTo( AmplifyBloomEngine engine )
		{
			var settings = engine.Settings;

			// Bloom
			settings.OverallIntensity = intensity.value;
			settings.OverallThreshold = threshold.value;
			settings.Scatter = scatter.value;
			settings.MaskTexture = maskTexture.value;

			// @diogo: The camera's own Instance has already applied, so it is only overridden while
			// the volume asks for a view of its own.
			if ( debugToScreen.value != DebugToScreenEnum.None )
			{
				settings.DebugToScreen = debugToScreen.value;
			}

			// Mip Settings
			settings.BloomDownsampleCount = downsampleCount.value;
			settings.UpscaleBlurRadius = upscaleBlurRadius.value;
			settings.FeaturesSourceId = featuresSourceId.value - 1;

			// Mip Weights
			settings.GaussianSteps[ 0 ] = ( int )mipWeight0.value.steps;
			settings.GaussianSteps[ 1 ] = ( int )mipWeight1.value.steps;
			settings.GaussianSteps[ 2 ] = ( int )mipWeight2.value.steps;
			settings.GaussianSteps[ 3 ] = ( int )mipWeight3.value.steps;
			settings.GaussianSteps[ 4 ] = ( int )mipWeight4.value.steps;
			settings.GaussianSteps[ 5 ] = ( int )mipWeight5.value.steps;

			settings.GaussianRadius[ 0 ] = mipWeight0.value.radius;
			settings.GaussianRadius[ 1 ] = mipWeight1.value.radius;
			settings.GaussianRadius[ 2 ] = mipWeight2.value.radius;
			settings.GaussianRadius[ 3 ] = mipWeight3.value.radius;
			settings.GaussianRadius[ 4 ] = mipWeight4.value.radius;
			settings.GaussianRadius[ 5 ] = mipWeight5.value.radius;

			// @diogo: The engine reads these from the smallest mip in use up, so where each mip's
			// weight lands depends on the mip count. Mips past the count go unused.
			int mipCount = settings.BloomDownsampleCount;
			SetUpscaleWeight( settings.UpscaleWeights, mipCount, 0, mipWeight0.value.weight );
			SetUpscaleWeight( settings.UpscaleWeights, mipCount, 1, mipWeight1.value.weight );
			SetUpscaleWeight( settings.UpscaleWeights, mipCount, 2, mipWeight2.value.weight );
			SetUpscaleWeight( settings.UpscaleWeights, mipCount, 3, mipWeight3.value.weight );
			SetUpscaleWeight( settings.UpscaleWeights, mipCount, 4, mipWeight4.value.weight );
			SetUpscaleWeight( settings.UpscaleWeights, mipCount, 5, mipWeight5.value.weight );

			// Features Threshold
			settings.SeparateFeaturesThreshold = featuresThresholdEnabled.value;
			settings.FeaturesThreshold = featuresThresholdValue.value;

			// Lens Dirt
			settings.ApplyLensDirt = lensDirtIntensity.value > 0;
			settings.LensDirtStrength = lensDirtIntensity.value;
			settings.LensDirtWeights[ 0 ] = lensDirtMipWeight0.value;
			settings.LensDirtWeights[ 1 ] = lensDirtMipWeight1.value;
			settings.LensDirtWeights[ 2 ] = lensDirtMipWeight2.value;
			settings.LensDirtWeights[ 3 ] = lensDirtMipWeight3.value;
			settings.LensDirtWeights[ 4 ] = lensDirtMipWeight4.value;
			settings.LensDirtWeights[ 5 ] = lensDirtMipWeight5.value;
			settings.LensDirtTexture = lensDirtTexture.value;

			// Lens Starburst
			settings.ApplyLensStarburst = lensStarburstIntensity.value > 0;
			settings.LensStarburstStrength = lensStarburstIntensity.value;
			settings.LensStarburstWeights[ 0 ] = lensStarburstMipWeight0.value;
			settings.LensStarburstWeights[ 1 ] = lensStarburstMipWeight1.value;
			settings.LensStarburstWeights[ 2 ] = lensStarburstMipWeight2.value;
			settings.LensStarburstWeights[ 3 ] = lensStarburstMipWeight3.value;
			settings.LensStarburstWeights[ 4 ] = lensStarburstMipWeight4.value;
			settings.LensStarburstWeights[ 5 ] = lensStarburstMipWeight5.value;
			settings.LensStarburstTexture = lensStarburstTexture.value;

			// Bokeh Filter
			settings.BokehFilter.Apply = bokehFilterEnabled.value;
			settings.BokehFilter.ApplyOnBloomSource = bokehApplyOnBloomSource.value;
			settings.BokehFilter.ApertureShape = bokehApertureShape.value;
			settings.BokehFilter.OffsetRotation = bokehOffsetRotation.value;
			settings.BokehFilter.SampleRadius = bokehSampleRadius.value;
			settings.BokehFilter.Aperture = bokehAperture.value;
			settings.BokehFilter.FocalLength = bokehFocalLength.value;
			settings.BokehFilter.FocalDistance = bokehFocalDistance.value;
			settings.BokehFilter.MaxCoCDiameter = bokehMaxCoCDiameter.value;

			// Lens Flare
			settings.ApplyLensFlare = lensFlareIntensity.value > 0;
			settings.LensFlare.OverallIntensity = lensFlareIntensity.value;
			settings.LensFlare.GaussianBlurAmount = lensFlareGaussianBlurAmount.value;
			if ( lensFlareGradient.value != null )
			{
				settings.LensFlare.Gradient = lensFlareGradient.value;
			}
			settings.LensFlare.NormalizedGhostsIntensity = lensFlareGhostIntensity.value;

			// Lens Flare Ghosts
			settings.LensFlare.GhostAmount = lensFlareGhostAmount.value;
			settings.LensFlare.GhostDispersal = lensFlareGhostDispersal.value;
			settings.LensFlare.GhostPowerFactor = lensFlareGhostPowerFactor.value;
			settings.LensFlare.GhostPowerFalloff = lensFlareGhostPowerFalloff.value;
			settings.LensFlare.GhostChrDistortion = lensFlareGhostChromaticDistortion.value;

			// Lens Flare Halo
			settings.LensFlare.NormalizedHaloIntensity = lensFlareHaloIntensity.value;
			settings.LensFlare.HaloWidth = lensFlareHaloWidth.value;
			settings.LensFlare.HaloChrDistortion = lensFlareHaloChromaticDistortion.value;
			settings.LensFlare.HaloPowerFactor = lensFlareHaloPowerFactor.value;
			settings.LensFlare.HaloPowerFalloff = lensFlareHaloPowerFalloff.value;

			// Lens Glare
			settings.ApplyLensGlare = lensGlareIntensity.value > 0;
			settings.LensGlare.Intensity = lensGlareIntensity.value;
			settings.LensGlare.OverallStreakScale = lensGlareOverallStreakScale.value;
			settings.LensGlare.OverallTint = lensGlareOverallTint.value;
			if ( lensGlareChromaticAberrationGradient.value != null )
			{
				settings.LensGlare.ChromaticAberrationGradient = lensGlareChromaticAberrationGradient.value;
			}
			settings.LensGlare.CurrentGlareType = lensGlareType.value;
			settings.LensGlare.CustomGlare = lensGlareCustom.value;
			settings.LensGlare.PerPassDisplacement = lensGlarePerPassDisplacement.value;
			settings.LensGlare.GlareMaxPassCount = lensGlareMaxPassCount.value;
		}

		private static void SetUpscaleWeight( float[] upscaleWeights, int mipCount, int mip, float weight )
		{
			if ( mip < mipCount )
			{
				upscaleWeights[ mipCount - 1 - mip ] = weight;
			}
		}

		public bool IsActive()
		{
			return active && (
				intensity.value > 0f ||
				lensDirtIntensity.value > 0f ||
				lensStarburstIntensity.value > 0f ||
				lensFlareIntensity.value > 0f ||
				lensGlareIntensity.value > 0f );
		}

		// @diogo: Before 6000.3 the inspector title comes from the component, not the attribute on
		// the class, which is the only source once displayName turns obsolete.
#if !UNITY_6000_3_OR_NEWER
		protected override void OnEnable()
		{
			base.OnEnable();
			displayName = "Amplify Bloom";
		}
#endif

		public bool IsTileCompatible() => false;
	}
}

#endif
