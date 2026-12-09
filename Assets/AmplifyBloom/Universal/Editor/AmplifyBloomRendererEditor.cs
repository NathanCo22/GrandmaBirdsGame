// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

#if HAS_UNIVERSAL_RENDER_PIPELINE

using UnityEngine;
using UnityEditor;
using UnityEngine.Rendering;

namespace AmplifyBloom.Universal
{
	[CustomEditor( typeof( AmplifyBloomRenderer ) )]
	internal class AmplifyBloomRendererEditor : Editor
	{
		private const string SetupInfo =
			"Setup:\n" +
			"1. On a Volume profile, press Add Override and pick Post-processing/Amplify Bloom.\n" +
			"2. Enable Intensity and raise it above zero.\n" +
			"\n" +
			"The effect is skipped while Intensity and every Lens feature intensity are left at zero.\n\n" +
			"Add an Amplify Bloom Instance component to a camera to override its default per-camera settings.";

		public override void OnInspectorGUI()
		{
			EditorGUILayout.HelpBox( SetupInfo, MessageType.Info );
		}
	}
}

#endif
