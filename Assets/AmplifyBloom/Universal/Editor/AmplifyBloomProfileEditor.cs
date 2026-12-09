// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

#if HAS_UNIVERSAL_RENDER_PIPELINE

using System;
using System.Collections.Generic;
using System.Linq.Expressions;
using System.Reflection;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEditor;
using UnityEditor.Rendering;

namespace AmplifyBloom.Universal
{
	using SerializedParameter = SerializedDataParameter;

	[CustomEditor( typeof( Universal.AmplifyBloomProfile ) )]
	public sealed class AmplifyBloomProfileEditor : VolumeComponentEditor
	{
		// Bloom
		SerializedParameter intensity;
		SerializedParameter threshold;
		SerializedParameter scatter;
		SerializedParameter maskTexture;
		SerializedParameter debugToScreen;

		// Mip Settings
		SerializedParameter downsampleCount;
		SerializedParameter upscaleBlurRadius;
		SerializedParameter featuresSourceId;

		// Mip Weights
		SerializedParameter[] mipWeights = new SerializedParameter[ AmplifyBloomEngine.MaxDownscales ];

		// Features Threshold
		SerializedParameter featuresThresholdEnabled;
		SerializedParameter featuresThresholdValue;

		// Lens Dirt
		SerializedParameter lensDirtIntensity;
		SerializedParameter[] lensDirtMipWeights = new SerializedParameter[ AmplifyBloomEngine.MaxDownscales ];
		SerializedParameter lensDirtTexture;

		// Lens Starburst
		SerializedParameter lensStarburstIntensity;
		SerializedParameter[] lensStarburstMipWeights = new SerializedParameter[ AmplifyBloomEngine.MaxDownscales ];
		SerializedParameter lensStarburstTexture;

		// Bokeh Filter
		SerializedParameter bokehFilterEnabled;
		SerializedParameter bokehApplyOnBloomSource;
		SerializedParameter bokehApertureShape;
		SerializedParameter bokehOffsetRotation;
		SerializedParameter bokehSampleRadius;
		SerializedParameter bokehAperture;
		SerializedParameter bokehFocalLength;
		SerializedParameter bokehFocalDistance;
		SerializedParameter bokehMaxCoCDiameter;

		// Lens Flare
		SerializedParameter lensFlareIntensity;
		SerializedParameter lensFlareGaussianBlurAmount;
		SerializedParameter lensFlareGradient;

		// Lens Flare Ghosts
		SerializedParameter lensFlareGhostIntensity;
		SerializedParameter lensFlareGhostAmount;
		SerializedParameter lensFlareGhostDispersal;
		SerializedParameter lensFlareGhostChromaticDistortion;
		SerializedParameter lensFlareGhostPowerFactor;
		SerializedParameter lensFlareGhostPowerFalloff;

		// Lens Flare Halo
		SerializedParameter lensFlareHaloIntensity;
		SerializedParameter lensFlareHaloWidth;
		SerializedParameter lensFlareHaloChromaticDistortion;
		SerializedParameter lensFlareHaloPowerFactor;
		SerializedParameter lensFlareHaloPowerFalloff;

		// Lens Glare
		SerializedParameter lensGlareIntensity;
		SerializedParameter lensGlareOverallStreakScale;
		SerializedParameter lensGlareOverallTint;
		SerializedParameter lensGlareChromaticAberrationGradient;
		SerializedParameter lensGlareType;
		SerializedParameter lensGlareCustom;
		SerializedParameter lensGlarePerPassDisplacement;
		SerializedParameter lensGlareMaxPassCount;

		SavedBool foldBloom = new SavedBool( "AmplifyBloomProfile.foldBloom", true );
		SavedBool foldFeatures = new SavedBool( "AmplifyBloomProfile.foldFeatures", true );
		SavedBool foldDirt = new SavedBool( "AmplifyBloomProfile.foldDirt", true );
		SavedBool foldStarburst = new SavedBool( "AmplifyBloomProfile.foldStarburst", true );
		SavedBool foldBokeh = new SavedBool( "AmplifyBloomProfile.foldBokehFilter", true );
		SavedBool foldFlare = new SavedBool( "AmplifyBloomProfile.foldFlare", true );
		SavedBool foldGlare = new SavedBool( "AmplifyBloomProfile.foldGlare", true );
		SavedBool foldAdvanced = new SavedBool( "AmplifyBloomProfile.foldAdvanced", false );

		public override void OnEnable()
		{
			// Bloom
			intensity = FindParameter( x => x.intensity );
			threshold = FindParameter( x => x.threshold );
			scatter = FindParameter( x => x.scatter );
			maskTexture = FindParameter( x => x.maskTexture );
			debugToScreen = FindParameter( x => x.debugToScreen );

			// Mip Settings
			downsampleCount = FindParameter( x => x.downsampleCount );
			upscaleBlurRadius = FindParameter( x => x.upscaleBlurRadius );
			featuresSourceId = FindParameter( x => x.featuresSourceId );

			// Mip Weights
			mipWeights[ 0 ] = FindParameter( x => x.mipWeight0 );
			mipWeights[ 1 ] = FindParameter( x => x.mipWeight1 );
			mipWeights[ 2 ] = FindParameter( x => x.mipWeight2 );
			mipWeights[ 3 ] = FindParameter( x => x.mipWeight3 );
			mipWeights[ 4 ] = FindParameter( x => x.mipWeight4 );
			mipWeights[ 5 ] = FindParameter( x => x.mipWeight5 );

			// Features Threshold
			featuresThresholdEnabled = FindParameter( x => x.featuresThresholdEnabled );
			featuresThresholdValue = FindParameter( x => x.featuresThresholdValue );

			// Lens Dirt
			lensDirtIntensity = FindParameter( x => x.lensDirtIntensity );
			lensDirtMipWeights[ 0 ] = FindParameter( x => x.lensDirtMipWeight0 );
			lensDirtMipWeights[ 1 ] = FindParameter( x => x.lensDirtMipWeight1 );
			lensDirtMipWeights[ 2 ] = FindParameter( x => x.lensDirtMipWeight2 );
			lensDirtMipWeights[ 3 ] = FindParameter( x => x.lensDirtMipWeight3 );
			lensDirtMipWeights[ 4 ] = FindParameter( x => x.lensDirtMipWeight4 );
			lensDirtMipWeights[ 5 ] = FindParameter( x => x.lensDirtMipWeight5 );
			lensDirtTexture = FindParameter( x => x.lensDirtTexture );

			// Lens Starburst
			lensStarburstIntensity = FindParameter( x => x.lensStarburstIntensity );
			lensStarburstMipWeights[ 0 ] = FindParameter( x => x.lensStarburstMipWeight0 );
			lensStarburstMipWeights[ 1 ] = FindParameter( x => x.lensStarburstMipWeight1 );
			lensStarburstMipWeights[ 2 ] = FindParameter( x => x.lensStarburstMipWeight2 );
			lensStarburstMipWeights[ 3 ] = FindParameter( x => x.lensStarburstMipWeight3 );
			lensStarburstMipWeights[ 4 ] = FindParameter( x => x.lensStarburstMipWeight4 );
			lensStarburstMipWeights[ 5 ] = FindParameter( x => x.lensStarburstMipWeight5 );
			lensStarburstTexture = FindParameter( x => x.lensStarburstTexture );

			// Bokeh Filter
			bokehFilterEnabled = FindParameter( x => x.bokehFilterEnabled );
			bokehApplyOnBloomSource = FindParameter( x => x.bokehApplyOnBloomSource );
			bokehApertureShape = FindParameter( x => x.bokehApertureShape );
			bokehOffsetRotation = FindParameter( x => x.bokehOffsetRotation );
			bokehSampleRadius = FindParameter( x => x.bokehSampleRadius );
			bokehAperture = FindParameter( x => x.bokehAperture );
			bokehFocalLength = FindParameter( x => x.bokehFocalLength );
			bokehFocalDistance = FindParameter( x => x.bokehFocalDistance );
			bokehMaxCoCDiameter = FindParameter( x => x.bokehMaxCoCDiameter );

			// Lens Flare
			lensFlareIntensity = FindParameter( x => x.lensFlareIntensity );
			lensFlareGaussianBlurAmount = FindParameter( x => x.lensFlareGaussianBlurAmount );
			lensFlareGradient = FindParameter( x => x.lensFlareGradient );

			// Lens Flare Ghosts
			lensFlareGhostIntensity = FindParameter( x => x.lensFlareGhostIntensity );
			lensFlareGhostAmount = FindParameter( x => x.lensFlareGhostAmount );
			lensFlareGhostDispersal = FindParameter( x => x.lensFlareGhostDispersal );
			lensFlareGhostChromaticDistortion = FindParameter( x => x.lensFlareGhostChromaticDistortion );
			lensFlareGhostPowerFactor = FindParameter( x => x.lensFlareGhostPowerFactor );
			lensFlareGhostPowerFalloff = FindParameter( x => x.lensFlareGhostPowerFalloff );

			// Lens Flare Halo
			lensFlareHaloIntensity = FindParameter( x => x.lensFlareHaloIntensity );
			lensFlareHaloWidth = FindParameter( x => x.lensFlareHaloWidth );
			lensFlareHaloChromaticDistortion = FindParameter( x => x.lensFlareHaloChromaticDistortion );
			lensFlareHaloPowerFactor = FindParameter( x => x.lensFlareHaloPowerFactor );
			lensFlareHaloPowerFalloff = FindParameter( x => x.lensFlareHaloPowerFalloff );

			// Lens Glare
			lensGlareIntensity = FindParameter( x => x.lensGlareIntensity );
			lensGlareOverallStreakScale = FindParameter( x => x.lensGlareOverallStreakScale );
			lensGlareOverallTint = FindParameter( x => x.lensGlareOverallTint );
			lensGlareChromaticAberrationGradient = FindParameter( x => x.lensGlareChromaticAberrationGradient );
			lensGlareType = FindParameter( x => x.lensGlareType );
			lensGlareCustom = FindParameter( x => x.lensGlareCustom );
			lensGlarePerPassDisplacement = FindParameter( x => x.lensGlarePerPassDisplacement );
			lensGlareMaxPassCount = FindParameter( x => x.lensGlareMaxPassCount );
		}

		private void BloomGUI()
		{
			if ( Header( ref foldBloom, "Bloom" ) )
			{
				PropertyField( intensity, EditorUtils.OverallIntensityGC );
				PropertyField( threshold, EditorUtils.ThresholdGC );
				PropertyField( scatter, EditorUtils.ScatterGC );
				PropertyField( maskTexture, EditorUtils.MaskTextureGC );
				PropertyField( debugToScreen, EditorUtils.DebugToScreenGC );
			}
		}

		private void FeaturesThresholdGUI()
		{
			if ( Header( ref foldFeatures, "Features Threshold" ) )
			{
				PropertyField( featuresThresholdEnabled, EditorUtils.FeaturesThresholdEnabledGC );
				PropertyField( featuresThresholdValue, EditorUtils.SeparateThresholdGC );
			}
		}

		private void LensDirtGUI()
		{
			if ( Header( ref foldDirt, "Lens Dirt" ) )
			{
				PropertyField( lensDirtIntensity, EditorUtils.LensDirtIntensityGC );
				PropertyField( lensDirtTexture, EditorUtils.LensDirtTextureGC );
			}
		}

		private void LensStarburstGUI()
		{
			if ( Header( ref foldStarburst, "Lens Starburst" ) )
			{
				PropertyField( lensStarburstIntensity, EditorUtils.LensStarburstIntensityGC );
				PropertyField( lensStarburstTexture, EditorUtils.LensStarburstTextureGC );
			}
		}

		private void BokehFilterGUI()
		{
			if ( Header( ref foldBokeh, "Bokeh Filter" ) )
			{
				PropertyField( bokehFilterEnabled, EditorUtils.BokehFilterEnabledGC );
				PropertyField( bokehApplyOnBloomSource, EditorUtils.BokehApplyOnBloomSourceGC );
				PropertyField( bokehApertureShape, EditorUtils.BokehApertureShapeGC );
				PropertyField( bokehOffsetRotation, EditorUtils.BokehRotationGC );
				PropertyField( bokehSampleRadius, EditorUtils.BokehSampleRadiusGC );
				PropertyField( bokehAperture, EditorUtils.BokehApertureGC );
				PropertyField( bokehFocalLength, EditorUtils.BokehFocalLengthGC );
				PropertyField( bokehFocalDistance, EditorUtils.BokehFocalDistanceGC );
				PropertyField( bokehMaxCoCDiameter, EditorUtils.BokehMaxCoCDiameterGC );
			}
		}

		private void LensFlareGUI()
		{
			if ( Header( ref foldFlare, "Lens Flare" ) )
			{
				PropertyField( lensFlareIntensity, EditorUtils.LensFlareIntensityGC );
				PropertyField( lensFlareGaussianBlurAmount, EditorUtils.LensFlareBlurAmountGC );
				PropertyField( lensFlareGradient, EditorUtils.LensFlareRadialTintGC );
				EditorGUILayout.Space(5);
				PropertyField( lensFlareGhostIntensity, EditorUtils.LensFlareGhostsInstensityGC );
				PropertyField( lensFlareGhostAmount, EditorUtils.LensFlareGhostAmountGC );
				PropertyField( lensFlareGhostDispersal, EditorUtils.LensFlareGhostDispersalGC );
				PropertyField( lensFlareGhostChromaticDistortion, EditorUtils.LensFlareGhostChrmDistortGC );
				PropertyField( lensFlareGhostPowerFactor, EditorUtils.LensFlareGhostPowerFactorGC );
				PropertyField( lensFlareGhostPowerFalloff, EditorUtils.LensFlareGhostPowerFalloffGC );
				EditorGUILayout.Space(5);
				PropertyField( lensFlareHaloIntensity, EditorUtils.LensFlareHalosIntensityGC );
				PropertyField( lensFlareHaloWidth, EditorUtils.LensFlareHaloWidthGC );
				PropertyField( lensFlareHaloChromaticDistortion, EditorUtils.LensFlareHaloChrmDistGC );
				PropertyField( lensFlareHaloPowerFactor, EditorUtils.LensFlareHaloPowerFactorGC );
				PropertyField( lensFlareHaloPowerFalloff, EditorUtils.LensFlareHaloPowerFalloffGC );
			}
		}

		private void LensGlareGUI()
		{
			if ( Header( ref foldGlare, "Lens Glare" ) )
			{
				PropertyField( lensGlareIntensity, EditorUtils.LensGlareIntensityGC );
				PropertyField( lensGlareOverallStreakScale, EditorUtils.LensGlareOverallStreakScaleGC );
				PropertyField( lensGlareOverallTint, EditorUtils.LensGlareOverallTintGC );
				PropertyField( lensGlareChromaticAberrationGradient, EditorUtils.LensGlareTintAlongGlareGC );
				PropertyField( lensGlareType, EditorUtils.LensGlareTypeGC );
				if ( lensGlareType.value.intValue == ( int ) GlareLibType.Custom )
				{
					PropertyField( lensGlareCustom, EditorUtils.LensGlareCustomGC );
				}
				PropertyField( lensGlarePerPassDisplacement, EditorUtils.LensGlarePerPassDispGC );
				PropertyField( lensGlareMaxPassCount, EditorUtils.LensGlareMaxPerRayGC );
			}
		}

		private void AdvancedSettingsGUI()
		{
			if ( Header( ref foldAdvanced, "Advanced" ) )
			{
				PropertyField( downsampleCount, EditorUtils.DownscaleAmountGC );
				PropertyField( upscaleBlurRadius, EditorUtils.UpscaleScaleRadiusGC );
				PropertyField( featuresSourceId, EditorUtils.FeaturesSourceIdGC );

				var controlRect = EditorGUILayout.GetControlRect();
				Rect fieldRect = AdjustFieldRect( EditorGUI.PrefixLabel( controlRect, EmptyGC ) );

				float availableWidth = Mathf.Max( 0, fieldRect.width );
				float w1 = Mathf.Min( 58f, ( availableWidth - availableWidth * 0.3f ) / 3f );
				float w0 = availableWidth - w1 * 3f + 7f;

				Rect r1 = new Rect( fieldRect.x + w0, fieldRect.y + 3f, w1, fieldRect.height );
				Rect r2 = new Rect( fieldRect.x + w0 + w1, fieldRect.y + 3f, w1, fieldRect.height );
				Rect r3 = new Rect( fieldRect.x + w0 + w1 + w1, fieldRect.y + 3f, w1, fieldRect.height );

				EditorGUI.LabelField( r1, EditorUtils.BlurStepsGC, EditorStyles.miniLabel );
				EditorGUI.LabelField( r2, EditorUtils.BlurRadiusGC, EditorStyles.miniLabel );
				EditorGUI.LabelField( r3, EditorUtils.UpscaleWeightGC, EditorStyles.miniLabel );

				// @diogo: With Scatter driving the weights, the rows show what it worked out instead.
				int mipCount = downsampleCount.value.intValue;
				bool useScatter = scatter.overrideState.boolValue && scatter.value.floatValue >= 0f;
				for ( int i = 0; i < mipCount; i++ )
				{
					float? scatterWeight = useScatter ? AmplifyBloomSettings.ScatterWeight( scatter.value.floatValue, i, mipCount ) : null;
					PropertyField( mipWeights[ i ], new GUIContent( "Mip " + ( i + 1 ), EditorUtils.UpscaleWeightGC.tooltip ), scatterWeight );
				}
			}
		}

		public override void OnInspectorGUI()
		{
			serializedObject.Update();

			Undo.RecordObject( target, "AmplifyBloom.ImageEffect.Inspector" );

			AmplifyBloomSetupChecks.DrawWarnings();

			EditorGUI.BeginChangeCheck();
			{
				BloomGUI();
				FeaturesThresholdGUI();
				LensDirtGUI();
				LensStarburstGUI();
				BokehFilterGUI();
				LensFlareGUI();
				LensGlareGUI();
				AdvancedSettingsGUI();
			}
			if ( EditorGUI.EndChangeCheck() )
			{
				serializedObject.ApplyModifiedProperties();

				EditorApplication.QueuePlayerLoopUpdate();
				UnityEditorInternal.InternalEditorUtility.RepaintAllViews();
			}
		}

		private PropertyFetcher<Universal.AmplifyBloomProfile> propertyFetcher;
		private Dictionary<SerializedParameter, VolumeParameter> propertyFields = new Dictionary<SerializedParameter, VolumeParameter>();

		private SerializedParameter FindParameter<TValue>( Expression<Func<Universal.AmplifyBloomProfile, TValue>> expr )
		{
			propertyFetcher = ( propertyFetcher != null ) ? propertyFetcher : new PropertyFetcher<Universal.AmplifyBloomProfile>( serializedObject );
			SerializedParameter parameter = Unpack( propertyFetcher.Find( expr ) );

			var member = expr.Body as MemberExpression ?? ( expr.Body as UnaryExpression )?.Operand as MemberExpression;
			if ( member!= null && member.Member is FieldInfo field )
			{
				var bloom = parameter.value.serializedObject.targetObject as Universal.AmplifyBloomProfile;
				if ( bloom != null )
				{
					propertyFields[ parameter ] = field.GetValue( bloom ) as VolumeParameter;
				}
			}
			return parameter;
		}

		private GUIStyle smallTickboxStyle;
		private static readonly Vector3 Tickbox = new Vector3( 9f, 4f, 18f ); // offset.x, offset.y, size
		private static readonly GUIContent EmptyGC = new GUIContent( " " );
		private const float NewButtonWidth = 40f;

		private Rect GetTickboxRect( Rect controlRect )
		{
			return new Rect( controlRect.x + Tickbox.x, controlRect.y + Tickbox.y, Tickbox.z, controlRect.height );
		}

		private Rect GetLabelRect( Rect controlRect, Rect fieldRect )
		{
			return new Rect( controlRect.x + 26f, controlRect.y, controlRect.width - 26f - fieldRect.width, controlRect.height );
		}

		private Rect AdjustFieldRect( Rect fieldRect )
		{
			return new Rect( fieldRect.x - 3f, fieldRect.y, fieldRect.width + 3, fieldRect.height );
		}

		// @diogo: A scatter weight, when given, is shown read only in place of the mip's own weight.
		private void PropertyField( SerializedParameter parameter, GUIContent title = null, float? scatterWeight = null )
		{
			if ( propertyFields.TryGetValue( parameter, out var runtimeParameter ) )
			{
				var controlRect = EditorGUILayout.GetControlRect();
				var tickboxRect = GetTickboxRect( controlRect );
				Rect fieldRect = AdjustFieldRect( EditorGUI.PrefixLabel( controlRect, EmptyGC ) );
				var labelRect = GetLabelRect( controlRect, fieldRect );

				controlRect = AdjustFieldRect( controlRect );

				PreventDraggingFromStartingOverTickbox( controlRect, labelRect, tickboxRect );

				smallTickboxStyle = ( smallTickboxStyle != null ) ? smallTickboxStyle : new GUIStyle( "ShurikenToggle" );
				parameter.overrideState.boolValue = EditorGUI.Toggle( tickboxRect, parameter.overrideState.boolValue, smallTickboxStyle );

				using ( new EditorGUI.DisabledScope( !parameter.overrideState.boolValue ) )
				{
					var value = parameter.value;

					EditorGUI.LabelField( labelRect, title );

					if ( runtimeParameter is ScatterParameter )
					{
						// @diogo: Off reads as negative, so the slider shows the default until it is set,
						// which ticking the override does by itself.
						float shown = ( value.floatValue < 0f ) ? AmplifyBloomSettings.DefaultScatter : value.floatValue;
						shown = EditorGUI.Slider( controlRect, EmptyGC, shown, 0f, 1f );
						if ( parameter.overrideState.boolValue )
						{
							value.floatValue = shown;
						}
					}
					else if ( runtimeParameter is ClampedFloatParameter clampedFloat )
					{
						value.floatValue = EditorGUI.Slider( controlRect, EmptyGC, value.floatValue, clampedFloat.min, clampedFloat.max );
					}
					else if ( runtimeParameter is ClampedIntParameter clampedInt )
					{
						value.intValue = EditorGUI.IntSlider( controlRect, EmptyGC, value.intValue, clampedInt.min, clampedInt.max );
					}
					else if ( runtimeParameter is MinFloatParameter minFloat )
					{
						value.floatValue = Mathf.Max( minFloat.min, EditorGUI.FloatField( controlRect, EmptyGC, value.floatValue ) );
					}
					else if ( runtimeParameter is MipWeightParameter mipWeight )
					{
						float availableWidth = Mathf.Max( 0, fieldRect.width );
						float w1 = Mathf.Min( 58f, ( availableWidth - availableWidth * 0.3f ) / 3f );
						float w0 = availableWidth - w1 * 3f;

						Rect r0 = new Rect( fieldRect.x, fieldRect.y, w0, fieldRect.height );
						Rect r1 = new Rect( fieldRect.x + w0, fieldRect.y, w1, fieldRect.height );
						Rect r2 = new Rect( fieldRect.x + w0 + w1, fieldRect.y, w1, fieldRect.height );
						Rect r3 = new Rect( fieldRect.x + w0 + w1 + w1, fieldRect.y, w1, fieldRect.height );

						float savedLabelWidth = EditorGUIUtility.labelWidth;
						EditorGUIUtility.labelWidth = 5f;

						var mip = value.boxedValue as MipWeight;
						mip.steps = Mathf.RoundToInt( GUI.HorizontalSlider( r0, mip.steps, 0, AmplifyBloomEngine.MaxGaussian ) );
						r1 = EditorGUI.PrefixLabel( r1, EmptyGC );
						mip.steps = Mathf.Clamp( EditorGUI.IntField( r1, GUIContent.none, mip.steps ), 0, AmplifyBloomEngine.MaxGaussian );
						mip.radius = Mathf.Max( 0f, EditorGUI.FloatField( r2, " ", mip.radius ) );
						if ( scatterWeight.HasValue )
						{
							using ( new EditorGUI.DisabledScope( true ) )
							{
								EditorGUI.FloatField( r3, " ", scatterWeight.Value );
							}
						}
						else
						{
							mip.weight = Mathf.Max( 0f, EditorGUI.FloatField( r3, " ", mip.weight ) );
						}
						value.boxedValue = mip;

						EditorGUIUtility.labelWidth = savedLabelWidth;
					}
					else if ( runtimeParameter is CustomGlareParameter )
					{
						Rect objectRect = new Rect( controlRect.x, controlRect.y, controlRect.width - NewButtonWidth - 2f, controlRect.height );
						Rect buttonRect = new Rect( objectRect.xMax + 2f, controlRect.y, NewButtonWidth, controlRect.height );
						EditorGUI.PropertyField( objectRect, value, EmptyGC );
						if ( GUI.Button( buttonRect, EditorUtils.NewCustomGlareGC, EditorStyles.miniButton ) )
						{
							value.objectReferenceValue = EditorUtils.CreateCustomGlare( target );
							GUI.changed = true;
						}
					}
					else
					{
						EditorGUI.PropertyField( controlRect, value, EmptyGC );
					}
				}
			}
			else
			{
				base.PropertyField( parameter, title );
			}
		}

		private SavedBool Header( ref SavedBool fold, string title )
		{
			GUIStyle labelStyle = EditorStyles.miniLabel;
			GUIContent label = new GUIContent( title );

			Rect controlRect = EditorGUILayout.GetControlRect();
			Vector2 labelSize = labelStyle.CalcSize( label );
			Rect labelRect = new Rect( controlRect.x, controlRect.y, labelSize.x, controlRect.height );

			EditorGUI.LabelField( labelRect, label, labelStyle );

			EditorGUIUtility.AddCursorRect( labelRect, MouseCursor.Link );

			var e = Event.current;
			if ( e.type == EventType.MouseDown && e.button == 0 && labelRect.Contains( e.mousePosition ) )
			{
				fold.value = !fold.value;
				e.Use();
				GUI.changed = true;
			}
			return fold;
		}

		private void PreventDraggingFromStartingOverTickbox( Rect controlRect, Rect labelRect, Rect tickboxRect )
		{
			Rect disableDragRect = new Rect( controlRect.x, controlRect.y, labelRect.x - controlRect.x, controlRect.height );
			var e = Event.current;

			if ( e.type == EventType.MouseDrag && GUIUtility.hotControl != 0 )
			{
				return;
			}

			if ( disableDragRect.Contains( e.mousePosition ) )
			{
				EditorGUIUtility.AddCursorRect( disableDragRect, MouseCursor.Arrow );

				if ( !tickboxRect.Contains( e.mousePosition ) && ( e.type == EventType.MouseDown || e.type == EventType.MouseUp ) )
				{
					GUIUtility.hotControl = 0;
					e.Use();
				}
			}
		}
	}
}

#endif
