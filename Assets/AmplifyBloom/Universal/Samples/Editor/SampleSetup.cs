// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

#if HAS_UNIVERSAL_RENDER_PIPELINE

using System;
using System.Collections.Generic;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;
using UnityEngine.SceneManagement;

namespace AmplifyBloom.Universal.Samples
{
	// @diogo: The samples render wrong, or not at all, until a Universal pipeline is active, its
	// renderer runs Amplify Bloom and the color space is Linear, and an import sets none of them.
	[InitializeOnLoad]
	internal static class SampleSetup
	{
		// @diogo: By folder rather than by scene, so every sample scene, a later one included, is covered.
		private const string SamplesFolderGuid = "758c62954f07d2c42845029d2cfc2eca";
		private const string DialogTitle = "Amplify Bloom - Samples";
		private const string DialogIntro = "The Amplify Bloom samples need a few project settings to render as intended.";
		private const string SettingsFolder = "Assets/Settings";
		private const string PipelineAssetPath = SettingsFolder + "/AmplifyBloom URP Asset.asset";
		private const string RendererAssetPath = SettingsFolder + "/AmplifyBloom URP Asset_Renderer.asset";
		private const string RendererDataListProperty = "m_RendererDataList";
		private const string RendererFeaturesProperty = "m_RendererFeatures";
		private const string RendererFeatureMapProperty = "m_RendererFeatureMap";
		private const string ResourcesProperty = "m_resources";
		private const string StartupCheckedKey = "AmplifyBloom.Universal.Samples.StartupChecked";
		private const string DeclinedKey = "AmplifyBloom.Universal.Samples.Declined";
		private const string FixHeader = "Fix will:";
		private const string UndoNote = "These changes can't be undone.";
		private const string FailedIntro = "Fix could not do the following, which is left to do by hand:";
		private const string LinearFix = "Set the color space to Linear in Player Settings, which changes how every scene in the project looks.";
		private const string DefaultRendererIndexProperty = "m_DefaultRendererIndex";
		private const string CameraRendererIndexProperty = "m_RendererIndex";
		private const string SwitchPipelineFix = "Make Universal the render pipeline of the project, with a new pipeline asset and renderer, Amplify Bloom on it, in " + SettingsFolder + ". Materials made for the Built-in pipeline stop rendering.";
		private const string WrongPipelineNote = "The active render pipeline is not Universal, so the samples can't render in this project.";

		static SampleSetup()
		{
			if ( Application.isBatchMode )
			{
				return;
			}

			EditorSceneManager.sceneOpened += OnSceneOpened;

			// @diogo: The editor can start with a sample open, which raises no sceneOpened. Once
			// per session, so a recompile does not ask again after Not Now.
			if ( !SessionState.GetBool( StartupCheckedKey, false ) )
			{
				SessionState.SetBool( StartupCheckedKey, true );
				EditorApplication.delayCall += CheckOpenScenes;
			}
		}

		private static void OnSceneOpened( Scene scene, OpenSceneMode mode )
		{
			// @diogo: Deferred so the dialog does not open in the middle of the scene load.
			string path = scene.path;
			EditorApplication.delayCall += () => OfferForScene( path );
		}

		private static void CheckOpenScenes()
		{
			for ( int i = 0; i < SceneManager.sceneCount; i++ )
			{
				OfferForScene( SceneManager.GetSceneAt( i ).path );
			}
		}

		private static void OfferForScene( string scenePath )
		{
			if ( string.IsNullOrEmpty( scenePath ) || EditorApplication.isPlayingOrWillChangePlaymode )
			{
				return;
			}

			string samplesFolder = AssetDatabase.GUIDToAssetPath( SamplesFolderGuid );
			if ( !string.IsNullOrEmpty( samplesFolder ) && scenePath.StartsWith( samplesFolder + "/", StringComparison.Ordinal ) )
			{
				// @diogo: A scene opened without loading renders nothing, so there is nothing to set up for it.
				Scene scene = SceneManager.GetSceneByPath( scenePath );
				if ( scene.isLoaded )
				{
					Offer( scene );
				}
			}
		}

		private static void Offer( Scene scene )
		{
			var fixes = new List<( string description, Func<bool> apply )>();
			var notes = new List<string>();
			CollectIssues( scene, fixes, notes );
			if ( fixes.Count == 0 && notes.Count == 0 )
			{
				return;
			}

			string message;
			if ( fixes.Count == 0 )
			{
				message = DialogIntro + "\n" + ToList( notes );
			}
			else
			{
				var descriptions = new List<string>();
				for ( int i = 0; i < fixes.Count; i++ )
				{
					descriptions.Add( fixes[ i ].description );
				}
				message = DialogIntro + "\n\n" + FixHeader + ToList( descriptions ) + "\n\n" + UndoNote;
			}

			// @diogo: An answer other than Fix holds until what the dialog would say changes, so several
			// open samples ask once, while a new problem, after a pipeline switch say, asks again.
			if ( SessionState.GetString( DeclinedKey, string.Empty ) == message )
			{
				return;
			}

			if ( fixes.Count == 0 )
			{
				EditorUtility.DisplayDialog( DialogTitle, message, "OK" );
				SessionState.SetString( DeclinedKey, message );
			}
			else if ( EditorUtility.DisplayDialog( DialogTitle, message, "Fix", "Not Now" ) )
			{
				SessionState.EraseString( DeclinedKey );
				ApplyFixes( fixes );
			}
			else
			{
				SessionState.SetString( DeclinedKey, message );
			}
		}

		private static void ApplyFixes( List<( string description, Func<bool> apply )> fixes )
		{
			var done = new List<string>();
			var failed = new List<string>();
			for ( int i = 0; i < fixes.Count; i++ )
			{
				if ( fixes[ i ].apply() )
				{
					done.Add( fixes[ i ].description );
				}
				else
				{
					failed.Add( fixes[ i ].description );
				}
			}

			if ( done.Count > 0 )
			{
				Debug.Log( "Amplify Bloom - sample setup:" + ToList( done ) );
			}
			if ( failed.Count > 0 )
			{
				EditorUtility.DisplayDialog( DialogTitle, FailedIntro + "\n" + ToList( failed ), "OK" );
			}
		}

		private static string ToList( List<string> items )
		{
			return "\n\u2022 " + string.Join( "\n\u2022 ", items );
		}

		// @diogo: Project settings are written with the project, the same as a change made in
		// Project Settings, so there is no asset to save.
		private static bool SetLinearColorSpace()
		{
			PlayerSettings.colorSpace = ColorSpace.Linear;
			return PlayerSettings.colorSpace == ColorSpace.Linear;
		}

		private static void CollectIssues( Scene scene, List<( string description, Func<bool> apply )> fixes, List<string> notes )
		{
			RenderPipelineAsset pipeline = GraphicsSettings.currentRenderPipeline;
			if ( pipeline == null )
			{
				fixes.Add( ( SwitchPipelineFix, CreateUniversalPipeline ) );
			}
			else if ( !( pipeline is UniversalRenderPipelineAsset ) )
			{
				notes.Add( WrongPipelineNote );
			}
			else
			{
				List<ScriptableRendererData> renderers = FindSampleRenderers( scene );
				for ( int i = 0; i < renderers.Count; i++ )
				{
					// @diogo: A local of its own, as the fix runs after the loop is over.
					ScriptableRendererData rendererData = renderers[ i ];
					AmplifyBloomRenderer feature = FindFeature( rendererData );
					if ( feature == null )
					{
						fixes.Add( ( "Add the Amplify Bloom feature to the renderer \"" + rendererData.name + "\"", () => AddFeature( rendererData ) ) );
					}
					else if ( !feature.isActive )
					{
						fixes.Add( ( "Turn on the Amplify Bloom feature of the renderer \"" + rendererData.name + "\"", () => EnableFeature( rendererData, feature ) ) );
					}
				}
			}

			// @diogo: Another pipeline can't run the samples whatever the color space, so it is left
			// alone there.
			if ( notes.Count == 0 && PlayerSettings.colorSpace != ColorSpace.Linear )
			{
				fixes.Add( ( LinearFix, SetLinearColorSpace ) );
			}
		}

		// @diogo: Same steps as the Create menu of URP, whose own helper for it is internal.
		private static bool CreateUniversalPipeline()
		{
			if ( !AssetDatabase.IsValidFolder( SettingsFolder ) )
			{
				AssetDatabase.CreateFolder( "Assets", "Settings" );
			}

			var rendererData = ScriptableObject.CreateInstance<UniversalRendererData>();
			rendererData.postProcessData = AssetDatabase.LoadAssetAtPath<PostProcessData>( UniversalRenderPipelineAsset.packagePath + "/Runtime/Data/PostProcessData.asset" );
			AssetDatabase.CreateAsset( rendererData, AssetDatabase.GenerateUniqueAssetPath( RendererAssetPath ) );

			// @diogo: The renderer data only fills in its shaders once it is an asset.
			ResourceReloader.ReloadAllNullIn( rendererData, UniversalRenderPipelineAsset.packagePath );

			UniversalRenderPipelineAsset asset = UniversalRenderPipelineAsset.Create( rendererData );
			AssetDatabase.CreateAsset( asset, AssetDatabase.GenerateUniqueAssetPath( PipelineAssetPath ) );

			// @diogo: The new renderer gets the feature here, as the dialog said, since nothing is
			// checked again after the pipeline is made.
			AddFeature( rendererData );
			AssetDatabase.SaveAssetIfDirty( asset );

			GraphicsSettings.defaultRenderPipeline = asset;
			return true;
		}

		// @diogo: The renderers the cameras of the sample pick, in every pipeline asset in use, as a
		// quality level can swap the asset and each needs the effect. A camera keeps an index into
		// the renderer list of the asset, -1 for its default renderer.
		private static List<ScriptableRendererData> FindSampleRenderers( Scene scene )
		{
			var indices = new List<int>();
			GameObject[] roots = scene.GetRootGameObjects();
			for ( int i = 0; i < roots.Length; i++ )
			{
				Camera[] cameras = roots[ i ].GetComponentsInChildren<Camera>( true );
				for ( int j = 0; j < cameras.Length; j++ )
				{
					int index = -1;
					// @diogo: The index is internal to URP, so it is read through serialization.
					if ( cameras[ j ].TryGetComponent( out UniversalAdditionalCameraData cameraData ) )
					{
						SerializedProperty rendererIndex = new SerializedObject( cameraData ).FindProperty( CameraRendererIndexProperty );
						if ( rendererIndex != null )
						{
							index = rendererIndex.intValue;
						}
					}
					if ( !indices.Contains( index ) )
					{
						indices.Add( index );
					}
				}
			}

			var assets = new List<UniversalRenderPipelineAsset>();
			AddUniversalAsset( assets, GraphicsSettings.defaultRenderPipeline );
			AddUniversalAsset( assets, GraphicsSettings.currentRenderPipeline );
			for ( int i = 0; i < QualitySettings.names.Length; i++ )
			{
				AddUniversalAsset( assets, QualitySettings.GetRenderPipelineAssetAt( i ) );
			}

			var renderers = new List<ScriptableRendererData>();
			for ( int i = 0; i < assets.Count; i++ )
			{
				// @diogo: The renderer list is internal to URP, so it is read through
				// serialization.
				var serializedAsset = new SerializedObject( assets[ i ] );
				SerializedProperty rendererDataList = serializedAsset.FindProperty( RendererDataListProperty );
				SerializedProperty defaultRendererIndex = serializedAsset.FindProperty( DefaultRendererIndexProperty );
				if ( rendererDataList == null || defaultRendererIndex == null )
				{
					continue;
				}

				for ( int j = 0; j < indices.Count; j++ )
				{
					int index = ( indices[ j ] < 0 ) ? defaultRendererIndex.intValue : indices[ j ];
					if ( index < rendererDataList.arraySize && rendererDataList.GetArrayElementAtIndex( index ).objectReferenceValue is ScriptableRendererData rendererData && !renderers.Contains( rendererData ) )
					{
						renderers.Add( rendererData );
					}
				}
			}
			return renderers;
		}

		private static void AddUniversalAsset( List<UniversalRenderPipelineAsset> assets, RenderPipelineAsset asset )
		{
			if ( asset is UniversalRenderPipelineAsset universalAsset && !assets.Contains( universalAsset ) )
			{
				assets.Add( universalAsset );
			}
		}

		private static AmplifyBloomRenderer FindFeature( ScriptableRendererData rendererData )
		{
			AmplifyBloomRenderer found = null;
			var features = rendererData.rendererFeatures;
			for ( int i = 0; i < features.Count && found == null; i++ )
			{
				if ( features[ i ] is AmplifyBloomRenderer feature )
				{
					found = feature;
				}
			}
			return found;
		}

		private static bool EnableFeature( ScriptableRendererData rendererData, AmplifyBloomRenderer feature )
		{
			feature.SetActive( true );
			EditorUtility.SetDirty( feature );
			EditorUtility.SetDirty( rendererData );
			AssetDatabase.SaveAssetIfDirty( rendererData );
			return true;
		}

		// @diogo: Mirrors what the renderer inspector does when a feature is added: a sub-asset of
		// the renderer data, referenced from the feature list and from the local id map.
		private static bool AddFeature( ScriptableRendererData rendererData )
		{
			var feature = ScriptableObject.CreateInstance<AmplifyBloomRenderer>();
			feature.name = "Amplify Bloom";

			// @diogo: A feature made in code does not get the default references of its script.
			var serializedFeature = new SerializedObject( feature );
			SerializedProperty resources = serializedFeature.FindProperty( ResourcesProperty );
			if ( resources != null && resources.objectReferenceValue == null )
			{
				var importer = AssetImporter.GetAtPath( AssetDatabase.GetAssetPath( MonoScript.FromScriptableObject( feature ) ) ) as MonoImporter;
				if ( importer != null )
				{
					resources.objectReferenceValue = importer.GetDefaultReference( ResourcesProperty );
					serializedFeature.ApplyModifiedPropertiesWithoutUndo();
				}
			}

			AssetDatabase.AddObjectToAsset( feature, rendererData );
			AssetDatabase.TryGetGUIDAndLocalFileIdentifier( feature, out string guid, out long localId );

			var serializedRenderer = new SerializedObject( rendererData );
			SerializedProperty features = serializedRenderer.FindProperty( RendererFeaturesProperty );
			SerializedProperty featureMap = serializedRenderer.FindProperty( RendererFeatureMapProperty );
			features.arraySize++;
			features.GetArrayElementAtIndex( features.arraySize - 1 ).objectReferenceValue = feature;
			featureMap.arraySize++;
			featureMap.GetArrayElementAtIndex( featureMap.arraySize - 1 ).longValue = localId;
			serializedRenderer.ApplyModifiedPropertiesWithoutUndo();

			EditorUtility.SetDirty( feature );
			EditorUtility.SetDirty( rendererData );
			AssetDatabase.SaveAssetIfDirty( rendererData );
			return true;
		}
	}
}

#endif
