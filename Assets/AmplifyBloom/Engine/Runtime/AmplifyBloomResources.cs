// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using System;
using UnityEngine;

namespace AmplifyBloom
{
	[CreateAssetMenu( menuName = "Amplify Bloom/Resources" )]
	public class AmplifyBloomResources : ScriptableObject
	{
		public Shader bloomShader;
		public Shader bloomFinalShader;

		public bool IsValid()
		{
			return bloomShader != null || bloomFinalShader != null;
		}
	}
}

