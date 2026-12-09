// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using System;
using UnityEngine;

namespace AmplifyBloom
{
	[Serializable]
	public class AmplifyPassCache
	{
		[SerializeField] internal Vector4[] Offsets;
		[SerializeField] internal Vector4[] Weights;

		public AmplifyPassCache()
		{
			Offsets = new Vector4[ 16 ];
			Weights = new Vector4[ 16 ];
		}

		public void Cleanup()
		{
			Offsets = null;
			Weights = null;
		}
	}

	[Serializable]
	public class AmplifyStarlineCache
	{
		[SerializeField] internal AmplifyPassCache[] Passes;

		public AmplifyStarlineCache()
		{
			Passes = new AmplifyPassCache[ AmplifyGlare.MaxPasses ];
			for ( int i = 0; i < AmplifyGlare.MaxPasses; i++ )
			{
				Passes[ i ] = new AmplifyPassCache();
			}
		}

		public void Cleanup()
		{
			for ( int i = 0; i < AmplifyGlare.MaxPasses; i++ )
			{
				Passes[ i ].Cleanup();
			}
			Passes = null;
		}
	}

	[Serializable]
	public class AmplifyGlareCache
	{
		[SerializeField] internal AmplifyStarlineCache[] Starlines;
		[SerializeField] internal Vector4 AverageWeight;
		// @diogo: Rank two arrays are not serialized by Unity. Rebuilt in full on every glare pass
		// regardless.
		internal Vector4[,] CromaticAberrationMat;
		[SerializeField] internal int TotalRT;
		[SerializeField] internal GlareDefData GlareDef;
		[SerializeField] internal StarDefData StarDef;
		[SerializeField] internal int CurrentPassCount;

		public AmplifyGlareCache()
		{
			Starlines = new AmplifyStarlineCache[ AmplifyGlare.MaxStarLines ];
			CromaticAberrationMat = new Vector4[ AmplifyGlare.MaxPasses, AmplifyGlare.MaxLineSamples ];
			for ( int i = 0; i < AmplifyGlare.MaxStarLines; i++ )
			{
				Starlines[ i ] = new AmplifyStarlineCache();
			}
		}

		public void Cleanup()
		{
			for ( int i = 0; i < AmplifyGlare.MaxStarLines; i++ )
			{
				Starlines[ i ].Cleanup();
			}
			Starlines = null;
			CromaticAberrationMat = null;
		}
	}
}
