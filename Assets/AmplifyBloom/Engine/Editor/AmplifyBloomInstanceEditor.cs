// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using UnityEngine;
using UnityEditor;

namespace AmplifyBloom
{
	[CanEditMultipleObjects]
	[CustomEditor( typeof( AmplifyBloomInstance ) )]
	public class AmplifyBloomInstanceEditor : Editor
	{
		private SerializedProperty m_upscaleQualityProperty;
		private SerializedProperty m_mainThresholdSizeProperty;
		private SerializedProperty m_thresholdModeProperty;
		private SerializedProperty m_precisionProperty;
		private SerializedProperty m_rangeProperty;
		private SerializedProperty m_targetTextureProperty;
		private SerializedProperty m_debugToScreenProperty;
		private SerializedProperty m_temporalFilteringActiveProperty;
		private SerializedProperty m_temporalFilteringCurveProperty;
		private SerializedProperty m_temporalFilteringValueProperty;

		private readonly Rect TemporalCurveRanges = new Rect( 0, 0, 1, 0.999f );
		private readonly Color TemporalCurveColor = new Color( 0, 1, 0, 1 );

		void OnEnable()
		{
			m_upscaleQualityProperty = serializedObject.FindProperty( "m_upscaleQuality" );
			m_mainThresholdSizeProperty = serializedObject.FindProperty( "m_mainThresholdSize" );
			m_thresholdModeProperty = serializedObject.FindProperty( "m_thresholdMode" );
			m_precisionProperty = serializedObject.FindProperty( "m_precision" );
			m_rangeProperty = serializedObject.FindProperty( "m_range" );
			m_targetTextureProperty = serializedObject.FindProperty( "m_targetTexture" );
			m_debugToScreenProperty = serializedObject.FindProperty( "m_debugToScreen" );
			m_temporalFilteringActiveProperty = serializedObject.FindProperty( "m_temporalFilteringActive" );
			m_temporalFilteringCurveProperty = serializedObject.FindProperty( "m_temporalFilteringCurve" );
			m_temporalFilteringValueProperty = serializedObject.FindProperty( "m_temporalFilteringValue" );
		}

		public override void OnInspectorGUI()
		{
			serializedObject.Update();

			AmplifyBloomSetupChecks.DrawWarnings();

			EditorGUILayout.PropertyField( m_upscaleQualityProperty, EditorUtils.UpscaleQualityGC );
			EditorGUILayout.PropertyField( m_mainThresholdSizeProperty, EditorUtils.MainThresholdSizeGC );

			GUILayout.BeginHorizontal();
			float originalLabelWidth = EditorGUIUtility.labelWidth;
			EditorGUILayout.PropertyField( m_precisionProperty, EditorUtils.HighPrecisionGC );

			// @diogo: Range only matters while packing into a low precision target, and a mixed
			// selection has no single answer to gate on.
			GUI.enabled = !m_precisionProperty.hasMultipleDifferentValues && m_precisionProperty.enumValueIndex == ( int )PrecisionMode.Low;
			{
				EditorGUIUtility.labelWidth = 45;
				EditorGUILayout.PropertyField( m_rangeProperty, EditorUtils.LDRRangeGC );
			}
			EditorGUIUtility.labelWidth = originalLabelWidth;
			GUI.enabled = true;
			GUILayout.EndHorizontal();

			EditorGUILayout.PropertyField( m_thresholdModeProperty, EditorUtils.ThresholdModeGC );

			EditorGUILayout.PropertyField( m_targetTextureProperty, EditorUtils.TargetTextureGC );

			EditorGUILayout.PropertyField( m_debugToScreenProperty, EditorUtils.DebugToScreenGC );

			EditorGUILayout.PropertyField( m_temporalFilteringActiveProperty, EditorUtils.FilterEnabledGC );
			if ( m_temporalFilteringActiveProperty.boolValue )
			{
				EditorGUI.indentLevel++;
				EditorGUILayout.CurveField( m_temporalFilteringCurveProperty, TemporalCurveColor, TemporalCurveRanges, EditorUtils.FilterCurveGC );
				EditorGUILayout.Slider( m_temporalFilteringValueProperty, 0.01f, 1f, EditorUtils.FilterValueGC );
				EditorGUI.indentLevel--;
			}

			serializedObject.ApplyModifiedProperties();
		}
	}

}
