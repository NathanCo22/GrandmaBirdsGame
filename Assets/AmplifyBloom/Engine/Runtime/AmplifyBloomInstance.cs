// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using System;
using System.Collections.Generic;
using UnityEngine;

namespace AmplifyBloom
{
	[Serializable]
	[ExecuteAlways]
	[RequireComponent( typeof( Camera ) )]
	public class AmplifyBloomInstance : MonoBehaviour
	{
		[SerializeField] private UpscaleQualityEnum m_upscaleQuality = UpscaleQualityEnum.Realistic;
		[SerializeField] private MainThresholdSizeEnum m_mainThresholdSize = MainThresholdSizeEnum.Full;
		[SerializeField] private ThresholdModeEnum m_thresholdMode = ThresholdModeEnum.SoftKnee;
		[SerializeField] private PrecisionMode m_precision = PrecisionMode.Medium;
		// @diogo: The inspector edits this through serialization, which skips the clamp on the
		// property below, so the field carries the same floor.
		[SerializeField, Min( 0f )] private float m_range = 500;
		[SerializeField] private RenderTexture m_targetTexture = null;
		[SerializeField] private DebugToScreenEnum m_debugToScreen = DebugToScreenEnum.None;
		[SerializeField] private bool m_temporalFilteringActive = false;
		[SerializeField] private float m_temporalFilteringValue = 0.05f;
		[SerializeField] private AnimationCurve m_temporalFilteringCurve = new AnimationCurve( new Keyframe( 0, 0 ), new Keyframe( 1, 0.999f ) );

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
			set => m_precision = value;
		}

		public float Range
		{
			get => m_range;
			set => m_range = Mathf.Max( 0f, value );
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

		public bool TemporalFilteringActive
		{
			get => m_temporalFilteringActive;
			set => m_temporalFilteringActive = value;
		}

		public float TemporalFilteringValue
		{
			get => m_temporalFilteringValue;
			set => m_temporalFilteringValue = value;
		}

		public AnimationCurve TemporalFilteringCurve
		{
			get => m_temporalFilteringCurve;
			set => m_temporalFilteringCurve = value;
		}

		private Camera m_camera;
		public Camera Camera
		{
			get
			{
				m_camera = ( m_camera != null ) ? m_camera : GetComponent<Camera>();
				return m_camera;
			}
		}

		[SerializeField] private AmplifyBloomResources m_resources;
		public AmplifyBloomResources Resources => m_resources;

		public void ApplyTo( AmplifyBloomEngine engine )
		{
			var settings = engine.Settings;

			settings.UpscaleQuality = UpscaleQuality;
			settings.MainThresholdSize = MainThresholdSize;
			settings.ThresholdMode = ThresholdMode;
			settings.Precision = Precision;
			settings.Range = Range;
			settings.TargetTexture = TargetTexture;
			settings.DebugToScreen = DebugToScreen;
			settings.TemporalFilteringActive = TemporalFilteringActive;
			settings.TemporalFilteringValue = TemporalFilteringValue;
			settings.TemporalFilteringCurve = TemporalFilteringCurve;
		}

		// @diogo: Only the volume rewrites its settings every frame and the engine is kept per
		// camera, so a camera that loses this component would keep running whatever it last
		// wrote. Values come off a settings object, which already defines the defaults.
		private static readonly AmplifyBloomSettings s_defaults = new AmplifyBloomSettings();

		public static void ApplyDefaultsTo( AmplifyBloomEngine engine )
		{
			var settings = engine.Settings;

			settings.UpscaleQuality = s_defaults.UpscaleQuality;
			settings.MainThresholdSize = s_defaults.MainThresholdSize;
			settings.ThresholdMode = s_defaults.ThresholdMode;
			settings.Precision = s_defaults.Precision;
			settings.Range = s_defaults.Range;
			settings.TargetTexture = s_defaults.TargetTexture;
			settings.DebugToScreen = s_defaults.DebugToScreen;
			settings.TemporalFilteringActive = s_defaults.TemporalFilteringActive;
			settings.TemporalFilteringValue = s_defaults.TemporalFilteringValue;
			settings.TemporalFilteringCurve = s_defaults.TemporalFilteringCurve;
		}
	}
}