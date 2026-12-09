// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

#if HAS_UNIVERSAL_RENDER_PIPELINE

using UnityEditor;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace AmplifyBloom.Universal
{
	// @diogo: URP only runs the effect through its renderer feature, and nothing adds that on
	// import, so the effect stays silent until someone adds it by hand. Flagged in the
	// inspectors because a renderer that never runs the pass looks like a broken effect.
	[InitializeOnLoad]
	internal static class AmplifyBloomSetup
	{
		private const string NotAddedInfo = "Amplify Bloom is not added to any Universal Renderer, so the effect does not render. Add the Amplify Bloom renderer feature to the renderer your cameras use.";

		private const string RendererDataListProperty = "m_RendererDataList";

		// @diogo: Polled rather than latched, so the box returns on its own if the feature is
		// removed from the renderer, without a domain reload. The interval keeps an open
		// inspector cheap.
		private const double CheckInterval = 0.5;
		private static double s_nextCheck;
		private static bool s_added;

		static AmplifyBloomSetup()
		{
			AmplifyBloomSetupChecks.Register( Check );
		}

		private static string Check()
		{
			if ( !( GraphicsSettings.currentRenderPipeline is UniversalRenderPipelineAsset asset ) )
			{
				return null;
			}

			if ( EditorApplication.timeSinceStartup >= s_nextCheck )
			{
				s_nextCheck = EditorApplication.timeSinceStartup + CheckInterval;
				s_added = IsRendererFeatureAdded( asset );
			}
			return s_added ? null : NotAddedInfo;
		}

		// @diogo: Every renderer on the asset is searched, not just the default one: a camera can
		// pick any of them and only one needs to carry the effect.
		private static bool IsRendererFeatureAdded( UniversalRenderPipelineAsset asset )
		{
			// @diogo: The renderer list is internal to URP, so read it through serialization. What
			// comes out is public, so the features can be matched by type.
			SerializedObject serializedAsset = new SerializedObject( asset );
			SerializedProperty rendererDataList = serializedAsset.FindProperty( RendererDataListProperty );
			if ( rendererDataList == null )
			{
				// @diogo: Nothing to look through, so nothing to warn about either.
				return true;
			}

			bool added = false;
			for ( int i = 0; i < rendererDataList.arraySize && !added; i++ )
			{
				added = ContainsFeature( rendererDataList.GetArrayElementAtIndex( i ).objectReferenceValue as ScriptableRendererData );
			}
			return added;
		}

		private static bool ContainsFeature( ScriptableRendererData rendererData )
		{
			bool found = false;
			if ( rendererData != null )
			{
				var features = rendererData.rendererFeatures;
				for ( int i = 0; i < features.Count && !found; i++ )
				{
					found = features[ i ] is AmplifyBloomRenderer;
				}
			}
			return found;
		}
	}
}

#endif
