// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using System;
using System.Collections.Generic;
using UnityEditor;

namespace AmplifyBloom
{
	// @diogo: Each pipeline needs the effect registered with it before anything renders, each its
	// own way. The addons are separate imports in their own editor assemblies and cannot be
	// reached from here, so they register their checks and the inspectors draw what comes back.
	public static class AmplifyBloomSetupChecks
	{
		private static readonly List<Func<string>> s_checks = new List<Func<string>>();

		// @diogo: Statics reset on every domain reload, when the addons register again, so the list
		// never needs pruning.
		public static void Register( Func<string> check )
		{
			s_checks.Add( check );
		}

		// @diogo: A check returns null when it has nothing to report: its pipeline is not the
		// active one, or the effect is already registered with it.
		public static void DrawWarnings()
		{
			for ( int i = 0; i < s_checks.Count; i++ )
			{
				string warning = s_checks[ i ]();
				if ( !string.IsNullOrEmpty( warning ) )
				{
					EditorGUILayout.HelpBox( warning, MessageType.Warning );
				}
			}
		}
	}
}
