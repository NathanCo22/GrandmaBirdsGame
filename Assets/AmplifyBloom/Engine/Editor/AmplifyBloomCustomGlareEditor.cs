// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using UnityEngine;
using UnityEditor;

namespace AmplifyBloom
{
	[CustomEditor( typeof( AmplifyBloomCustomGlare ) )]
	public class AmplifyBloomCustomGlareEditor : Editor
	{
		private const string UsageInfo = "Assign this asset to the Custom Glare slot that shows up on Lens Glare once Type is set to Custom.";

		private SerializedProperty m_starInclinationProperty;
		private SerializedProperty m_chromaticAberrationProperty;
		private SerializedProperty m_starlinesCountProperty;
		private SerializedProperty m_passCountProperty;
		private SerializedProperty m_sampleLengthProperty;
		private SerializedProperty m_attenuationProperty;
		private SerializedProperty m_cameraRotInfluenceProperty;
		private SerializedProperty m_customIncrementProperty;
		private SerializedProperty m_longAttenuationProperty;

		void OnEnable()
		{
			m_starInclinationProperty = serializedObject.FindProperty( "m_starInclination" );
			m_chromaticAberrationProperty = serializedObject.FindProperty( "m_chromaticAberration" );
			m_starlinesCountProperty = serializedObject.FindProperty( "m_starlinesCount" );
			m_passCountProperty = serializedObject.FindProperty( "m_passCount" );
			m_sampleLengthProperty = serializedObject.FindProperty( "m_sampleLength" );
			m_attenuationProperty = serializedObject.FindProperty( "m_attenuation" );
			m_cameraRotInfluenceProperty = serializedObject.FindProperty( "m_cameraRotInfluence" );
			m_customIncrementProperty = serializedObject.FindProperty( "m_customIncrement" );
			m_longAttenuationProperty = serializedObject.FindProperty( "m_longAttenuation" );
		}

		public override void OnInspectorGUI()
		{
			serializedObject.Update();

			EditorGUILayout.HelpBox( UsageInfo, MessageType.Info );

			EditorGUILayout.Slider( m_starInclinationProperty, 0f, 360f, EditorUtils.CustomGlareStarInclinationGC );
			EditorGUILayout.Slider( m_chromaticAberrationProperty, 0f, 1f, EditorUtils.CustomGlareChromaticAberrationGC );

			// @diogo: Both counts index fixed size caches in AmplifyGlare, hence the hard ceiling.
			EditorGUILayout.IntSlider( m_starlinesCountProperty, 1, AmplifyGlare.MaxStarLines, EditorUtils.CustomGlareStarlinesCountGC );
			EditorGUILayout.IntSlider( m_passCountProperty, 1, AmplifyGlare.MaxPasses, EditorUtils.CustomGlarePassCountGC );

			EditorGUILayout.PropertyField( m_sampleLengthProperty, EditorUtils.CustomGlareSampleLengthGC );
			EditorGUILayout.Slider( m_attenuationProperty, 0f, 1f, EditorUtils.CustomGlareAttenuationGC );
			EditorGUILayout.Slider( m_cameraRotInfluenceProperty, 0f, 1f, EditorUtils.CustomGlareRotationGC );
			EditorGUILayout.Slider( m_customIncrementProperty, 0f, 180f, EditorUtils.CustomGlareCustomIncrementGC );
			EditorGUILayout.Slider( m_longAttenuationProperty, 0f, 1f, EditorUtils.CustomGlareLongAttenuationGC );

			// @diogo: Writing the properties back runs OnValidate, which rebuilds the star lines.
			serializedObject.ApplyModifiedProperties();
		}
	}
}
