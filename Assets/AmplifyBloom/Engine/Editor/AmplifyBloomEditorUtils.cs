// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using System;
using System.Collections.Generic;
using System.IO;
using System.Reflection;
using System.Text;
using System.Linq.Expressions;
using UnityEngine;
using UnityEditor;

namespace AmplifyBloom
{
	public static class EditorUtils
	{
		public static readonly GUIContent HighPrecisionGC = new GUIContent( "Precision", "Render Texture format. Low is LDR, Medium is packed HDR, High is full HDR." );
		public static readonly GUIContent DebugToScreenGC = new GUIContent( "Debug", "Debug each bloom/feature stage to screen. A Volume set to anything other than None overrides the Instance." );
		public static readonly GUIContent LDRRangeGC = new GUIContent( "Range", "LDR Tweakable range, the brightest value kept while Precision is Low. Use to match HDR results." );
		public static readonly GUIContent OverallIntensityGC = new GUIContent( "Intensity", "Bloom intensity. Lens Dirt, Starburst, Flare and Glare use their own intensities and are not affected by it." );
		public static readonly GUIContent BloomIntensityGC = new GUIContent( "Intensity", "Bloom intensity." );
		public static readonly GUIContent ThresholdGC = new GUIContent( "Threshold", "Brightness threshold to setup what should generate bloom. How it is applied is set by Threshold Mode on the Instance." );
		public static readonly GUIContent ScatterGC = new GUIContent( "Scatter", "How far bloom spreads out from its source, the way Unity's Bloom Scatter does. Low keeps it tight, high spreads it wide and soft. Takes over from the per mip Weight column under Advanced while set." );
		public static readonly GUIContent BlurStepsGC = new GUIContent( "Steps", "Number of blur passes done on bloom results. Higher number provides smoother results but decreases performance." );
		public static readonly GUIContent BlurRadiusGC = new GUIContent( "Radius", "Blur radius amount" );
		public static readonly GUIContent UpscaleWeightGC = new GUIContent( "Weight", "Influence of the selected Mip, where Mip 1 is the largest. Ignored while Scatter is set." );
		public static readonly GUIContent FeaturesSourceIdGC = new GUIContent( "Features Source Id", "Mip source which will be used to generate features (Lens Flare, Glare and Bokeh). 1 is the largest mip; higher is cheaper but softer." );
		public static readonly GUIContent UpscaleQualityGC = new GUIContent( "Technique", "Method which will be used to upscale results. Realistic is visually more robust but less efficient." );
		public static readonly GUIContent DownscaleAmountGC = new GUIContent( "Mip Count", "Number of resizes done on main RT before performing bloom. More mips spread the bloom further, at a small performance cost." );
		public static readonly GUIContent UpscaleScaleRadiusGC = new GUIContent( "Upscale Blur Radius", "Radius used on the tent filter when upscaling to source size. Only used by the Realistic Technique." );
		public static readonly GUIContent FilterEnabledGC = new GUIContent( "Temporal Filter", "Enable temporal filter, which blends bloom with previous frames to reduce flicker. Can trail on moving highlights." );
		public static readonly GUIContent FilterCurveGC = new GUIContent( "Filter Curve", "Range of values which defines temporal filter behaviour. Its output is the blend weight of the previous frame." );
		public static readonly GUIContent FilterValueGC = new GUIContent( "Filter Value", "Position on the filter curve. With the default curve, higher values are smoother but trail more." );
		public static readonly GUIContent SeparateThresholdGC = new GUIContent( "Threshold", "Threshold value for second threshold layer. Applied after the main Threshold, only while Enabled." );
		public static readonly GUIContent BokehApplyOnBloomSourceGC = new GUIContent( "Apply on Bloom Source", "Bokeh filtering can either be applied on the bloom source and visually affect it or only affect features (lens flare/glare)." );
		public static readonly GUIContent BokehApertureShapeGC = new GUIContent( "Aperture Shape", "Type of bokeh filter which will reshape bloom results." );
		public static readonly GUIContent BokehSampleRadiusGC = new GUIContent( "Sample Radius", "Size of the bokeh shape, scaled by each pixel's circle of confusion." );
		public static readonly GUIContent BokehRotationGC = new GUIContent( "Rotation", "Filter overall rotation." );
		public static readonly GUIContent BokehApertureGC = new GUIContent( "Aperture", "Bokeh imaginary camera DOF's aperture." );
		public static readonly GUIContent BokehFocalLengthGC = new GUIContent( "Focal Length", "Bokeh imaginary camera DOF's focal length." );
		public static readonly GUIContent BokehFocalDistanceGC = new GUIContent( "Focal Distance", "Bokeh imaginary camera DOF's focal distance. Pixels at this distance stay sharp." );
		public static readonly GUIContent BokehMaxCoCDiameterGC = new GUIContent( "Max CoC Diameter", "Bokeh imaginary camera DOF's Max Circle of Confusion diameter." );
		public static readonly GUIContent LensFlareIntensityGC = new GUIContent( "Intensity", "Overall intensity for both halo and ghosts. 0 disables Lens Flare." );
		public static readonly GUIContent LensFlareBlurAmountGC = new GUIContent( "Blur amount", "Amount of blur applied on generated halo and ghosts." );
		public static readonly GUIContent LensFlareRadialTintGC = new GUIContent( "Radial Tint", "Dynamic tint color applied to halo and ghosts according to its screen position. Left most color on gradient corresponds to screen center." );
		public static readonly GUIContent LensFlareGhostsInstensityGC = new GUIContent( "Ghost Intensity", "Ghosts intensity." );
		public static readonly GUIContent LensFlareGhostAmountGC = new GUIContent( "Ghost Count", "Amount of ghosts generated from each bloom area." );
		public static readonly GUIContent LensFlareGhostDispersalGC = new GUIContent( "Ghost Dispersal", "Distance between ghost generated from the same bloom area." );
		public static readonly GUIContent LensFlareGhostChrmDistortGC = new GUIContent( "Ghost Chroma Distortion", "Amount of chromatic distortion applied on each ghost." );
		public static readonly GUIContent LensFlareGhostPowerFactorGC = new GUIContent( "Ghost Power Factor", "Multiplier on the base of the ghost fade power function." );
		public static readonly GUIContent LensFlareGhostPowerFalloffGC = new GUIContent( "Ghost Power Falloff", "Exponent on ghost fade power function." );
		public static readonly GUIContent LensFlareHalosIntensityGC = new GUIContent( "Halo Intensity", "Halo intensity." );
		public static readonly GUIContent LensFlareHaloWidthGC = new GUIContent( "Halo Width", "Width/Radius of the generated halo." );
		public static readonly GUIContent LensFlareHaloChrmDistGC = new GUIContent( "Halo Chroma Distortion", "Amount of chromatic distortion applied on halo." );
		public static readonly GUIContent LensFlareHaloPowerFactorGC = new GUIContent( "Halo Power Factor", "Multiplier on the base of the halo fade power function." );
		public static readonly GUIContent LensFlareHaloPowerFalloffGC = new GUIContent( "Halo Power Falloff", "Exponent on halo fade power function." );
		public static readonly GUIContent LensGlareIntensityGC = new GUIContent( "Intensity", "Lens Glare intensity. 0 disables it." );
		public static readonly GUIContent LensGlareOverallStreakScaleGC = new GUIContent( "Streak Scale", "Overall glare streak length modifier." );
		public static readonly GUIContent LensGlareOverallTintGC = new GUIContent( "Overall Tint", "Tint applied uniformly across each type of glare. Strongest on spectral types." );
		public static readonly GUIContent LensGlareTypeGC = new GUIContent( "Type", "Type of glare." );
		public static readonly GUIContent LensGlareCustomGC = new GUIContent( "Custom Glare", "Custom Lens Glare asset holding the star definition. Shared by every instance pointing at it. Falls back to Cheap Lens when empty." );
		public static readonly GUIContent LensGlareTintAlongGlareGC = new GUIContent( "Tint Along Glare", "Tint along each ray, strongest on spectral types. Leftmost color on the gradient corresponds to sample near bloom source." );
		public static readonly GUIContent LensGlarePerPassDispGC = new GUIContent( "Per Pass Displacement", "Sample spacing multiplier applied on each pass after the first. Higher values give longer rays." );
		public static readonly GUIContent LensGlareMaxPerRayGC = new GUIContent( "Max Per Ray Passes", "Max amount of passes used to build each ray, capping the glare type's own pass count. More passes means more defined and propagated rays but decreases performance." );
		public static readonly GUIContent LensDirtIntensityGC = new GUIContent( "Intensity", "Lens Dirt Intensity, lit by the bloom. 0 disables it." );
		public static readonly GUIContent LensDirtTextureGC = new GUIContent( "Dirt Texture", "Mask from which dirt is going to be created." );
		public static readonly GUIContent LensStarburstIntensityGC = new GUIContent( "Intensity", "Lens Starburst Intensity, lit by the bloom. 0 disables it." );
		public static readonly GUIContent LensStarburstTextureGC = new GUIContent( "Starburst Texture", "Mask from which starburst is going to be created. A second copy rotates with the camera." );
		public static readonly GUIContent BloomFoldoutGC = new GUIContent( "Bloom", "Settings for bloom generation, will affect all features." );
		public static readonly GUIContent BokehFilterFoldoutGC = new GUIContent( "Bokeh Filter", "Settings for Bokeh filter generation." );
		public static readonly GUIContent LensFlareFoldoutGC = new GUIContent( "Lens Flare", "Overall settings for Lens Flare (Halo/Ghosts) generation." );
		public static readonly GUIContent GhostsFoldoutGC = new GUIContent( "Ghosts", "Settings for Ghosts generation." );
		public static readonly GUIContent HalosFoldoutGC = new GUIContent( "Halo", "Settings for Halo generation." );
		public static readonly GUIContent LensGlareFoldoutGC = new GUIContent( "Lens Glare", "Settings for Anamorphic Lens Glare generation." );
		public static readonly GUIContent LensDirtFoldoutGC = new GUIContent( "Lens Dirt", "Settings for Lens Dirt composition." );
		public static readonly GUIContent LensStarburstFoldoutGC = new GUIContent( "Lens Starburst", "Settings for Lens Starburts composition." );
		public static readonly GUIContent TemporalFilterFoldoutGC = new GUIContent( "Temporal Filter", "Settings for temporal filtering configuration." );
		public static readonly GUIContent FeaturesThresholdFoldoutGC = new GUIContent( "Features Threshold", "Settings for features threshold." );
		public static readonly GUIContent AdvancedSettingsBokehFoldoutGC = new GUIContent( "Advanced Settings", "Advanced settings for Bokeh filter." );
		public static readonly GUIContent AdvancedSettingsGhostsFoldoutGC = new GUIContent( "Advanced Settings", "Advanced settings for Ghosts." );
		public static readonly GUIContent AdvancedSettingsHalosFoldoutGC = new GUIContent( "Advanced Settings", "Advanced settings for Halo." );
		public static readonly GUIContent AdvancedSettingsLensGlareFoldoutGC = new GUIContent( "Advanced Settings", "Advanced settings for Lens Glare." );
		public static readonly GUIContent CustomGlareNameGC = new GUIContent( "Name", "Custom glare name." );
		public static readonly GUIContent CustomGlareStarInclinationGC = new GUIContent( "Initial Offset", "Star angle initial offset, in degrees." );
		public static readonly GUIContent CustomGlareChromaticAberrationGC = new GUIContent( "Chromatic Amount", "Amount of influence from the Tint Along Glare gradient and Overall Tint. 0 leaves the glare untinted." );
		public static readonly GUIContent CustomGlareStarlinesCountGC = new GUIContent( "Star Lines Count", "Amount of generated star lines, each a ray in both directions." );
		public static readonly GUIContent CustomGlarePassCountGC = new GUIContent( "Pass Count", "Amount of passes used to generate rays. Capped by the Volume's Max Per Ray Passes." );
		public static readonly GUIContent CustomGlareSampleLengthGC = new GUIContent( "Sample Length", "Spacing between each sample when generating rays. Scaled by the Volume's Streak Scale." );
		public static readonly GUIContent CustomGlareAttenuationGC = new GUIContent( "Attenuation", "Attenuation factor along ray. Higher keeps rays bright for longer; 1 means no falloff." );
		public static readonly GUIContent CustomGlareRotationGC = new GUIContent( "Camera Influence", "Amount of influence camera rotation has on rays." );
		public static readonly GUIContent CustomGlareCustomIncrementGC = new GUIContent( "Custom Increment", "Custom angle increment between rays, in degrees. They will be evenly rotated if specified a value equal to 0." );
		public static readonly GUIContent CustomGlareLongAttenuationGC = new GUIContent( "Long Attenuation", "Second attenuation factor. Rays will alternate between Long Attenuation (1st, 3rd) and Attenuation (2nd, 4th). Only active if specified value is greater than 0." );
		public static readonly GUIContent CustomGlareFoldoutGC = new GUIContent( "Custom Label", "Properties for hovered custom glare." );
		public static readonly GUIContent MipSettingGC = new GUIContent( "Mip Settings", "Configurable settings for each mip" );
		public static readonly GUIContent LensWeightsFoldoutGC = new GUIContent( "Mip Weights", "Each mip contribution to the Lens Dirt and Starburts feature." );
		public static readonly GUIContent LensWeightGC = new GUIContent( "Mip ", "Influence of the selected Mip. Only valid when Mip Amount greater than 0." );
		public static readonly GUIContent BloomWeightsFoldoutGC = new GUIContent( "Blur Settings", "Each mip contribution to Bloom." );
		public static readonly GUIContent MainThresholdSizeGC = new GUIContent( "Source Downscale", "Initial render texture scale on which the Main Threshold will be written. Smaller is faster but coarser, and every mip scales with it." );
		public static readonly GUIContent ThresholdModeGC = new GUIContent( "Threshold Mode", "Classic subtracts the threshold from each channel. Soft-knee fades bloom in around the threshold and keeps the source hue, as URP's bloom does." );
		public static readonly GUIContent TargetTextureGC = new GUIContent( "Target Texture", "Render Bloom to a render texture instead of destination" );
		public static readonly GUIContent MaskTextureGC = new GUIContent( "Mask Texture", "Render Bloom only on certain areas specified by mask. Also masks the lens features." );
		public static readonly GUIContent FeaturesThresholdEnabledGC = new GUIContent( "Enabled", "Apply a second threshold, on top of the main one, to the Lens Flare and Glare source." );
		public static readonly GUIContent BokehFilterEnabledGC = new GUIContent( "Enabled", "Reshape out of focus bloom highlights into bokeh. Needs the camera depth texture (URP: enable Depth Texture on the pipeline asset)." );
		public static readonly GUIContent NewCustomGlareGC = new GUIContent( "New", "Create a Custom Glare asset beside this profile and assign it." );

		public static bool GroupFoldout( ref SavedBool fold, GUIContent gc )
		{
			GUILayout.BeginHorizontal();
			GUILayout.Space( 12f );
			fold.value = EditorGUILayout.Foldout( fold.value, gc, true );
			GUILayout.FlexibleSpace();
			GUILayout.EndHorizontal();
			return fold;
		}

		// @diogo: Saved beside the profile the context lives in, or under Assets when it is not an asset.
		public static AmplifyBloomCustomGlare CreateCustomGlare( UnityEngine.Object context )
		{
			string profilePath = AssetDatabase.GetAssetPath( context );
			string folder = string.IsNullOrEmpty( profilePath ) ? "Assets" : Path.GetDirectoryName( profilePath ).Replace( '\\', '/' );
			string path = AssetDatabase.GenerateUniqueAssetPath( folder + "/New Custom Lens Glare.asset" );

			var glare = ScriptableObject.CreateInstance<AmplifyBloomCustomGlare>();
			AssetDatabase.CreateAsset( glare, path );
			EditorGUIUtility.PingObject( glare );
			return glare;
		}

		public static string FindProperty<T, TValue>( Expression<Func<T, TValue>> expr )
		{
			// Get the field path as a string
			MemberExpression me;
			switch ( expr.Body.NodeType )
			{
				case ExpressionType.MemberAccess:
					me = expr.Body as MemberExpression;
					break;
				default:
					throw new InvalidOperationException();
			}

			var members = new List<string>();
			while ( me != null )
			{
				// @diogo: A field gives its own name, a property the name of its backing field.
				var name = me.Member is FieldInfo
					? me.Member.Name
					: "m_" + me.Member.Name.Substring( 0, 1 ).ToUpperInvariant() + me.Member.Name.Substring( 1 );
				members.Add( name );
				me = me.Expression as MemberExpression;
			}

			var sb = new StringBuilder();
			for ( int i = members.Count - 1; i >= 0; i-- )
			{
				sb.Append( members[ i ] );
				if ( i > 0 ) sb.Append( '.' );
			}

			return sb.ToString();
		}
	}

	public sealed class PropertyFetcher<T> : IDisposable
	{
		public readonly SerializedObject obj;

		public PropertyFetcher( SerializedObject obj )
		{
			Debug.Assert( obj != null );
			this.obj = obj;
		}
		public SerializedProperty Find( string str )
		{
			return obj.FindProperty( str );
		}

		public SerializedProperty Find<TValue>( Expression<Func<T, TValue>> expr )
		{
			string path = EditorUtils.FindProperty( expr );
			return obj.FindProperty( path );
		}

		public void Dispose()
		{
		}
	}

	public class SerializedParameter
	{
		public SerializedProperty value { get; private set; }
		private SerializedProperty baseProperty;

		public SerializedParameter( SerializedProperty property )
		{
			var path = property.propertyPath.Split( '.' );
			object obj = property.serializedObject.targetObject;
			FieldInfo field = null;

			foreach ( var p in path )
			{
				field = obj.GetType().GetField( p, BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic );
				obj = field.GetValue( obj );
			}

			Debug.Assert( field != null );

			baseProperty = property.Copy();
			value = baseProperty.FindPropertyRelative( "value" );
		}
		public static implicit operator SerializedProperty( SerializedParameter param ) { return param.value; }
	}

	public class SavedBool
	{
		private bool m_value;
		private string m_name;
		private bool m_loaded;

		public bool value
		{
			get
			{
				Load();
				return m_value;
			}
			set
			{
				Load();
				if ( m_value != value )
				{
					m_value = value;
					EditorPrefs.SetBool( m_name, value );
				}
			}
		}

		public SavedBool( string name, bool value )
		{
			m_name = name;
			m_loaded = false;
			m_value = value;
		}

		private void Load()
		{
			if ( !m_loaded )
			{
				m_loaded = true;
				m_value = EditorPrefs.GetBool( m_name, m_value );
			}
		}

		public static implicit operator bool( SavedBool s )
		{
			return s.value;
		}
	}
}
