// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

#if HAS_UNIVERSAL_RENDER_PIPELINE

using System;
using UnityEngine;
using UnityEngine.Rendering;

namespace AmplifyBloom.Universal
{
	[Serializable]
	public sealed class CurveParameter : VolumeParameter<AnimationCurve>
	{
		public CurveParameter( AnimationCurve value, bool overrideState = false ) : base( value, overrideState ) { }
	}

	[Serializable]
	public sealed class GradientParameter : VolumeParameter<Gradient>
	{
		public GradientParameter( Gradient value, bool overrideState = false ) : base( value, overrideState ) { }
	}

	[Serializable]
	public sealed class GlareLibTypeParameter : VolumeParameter<GlareLibType>
	{
		public GlareLibTypeParameter( GlareLibType value, bool overrideState = false ) : base( value, overrideState ) { }
	}

	[Serializable]
	public sealed class CustomGlareParameter : VolumeParameter<AmplifyBloomCustomGlare>
	{
		public CustomGlareParameter( AmplifyBloomCustomGlare value, bool overrideState = false ) : base( value, overrideState ) { }
	}

	[Serializable]
	public sealed class ApertureShapeParameter : VolumeParameter<ApertureShape>
	{
		public ApertureShapeParameter( ApertureShape value, bool overrideState = false ) : base( value, overrideState ) { }
	}

	// @diogo: Negative means no Scatter at all, see AmplifyBloomSettings.ScatterOff.
	[Serializable]
	public sealed class ScatterParameter : VolumeParameter<float>
	{
		public ScatterParameter( float value, bool overrideState = false ) : base( value, overrideState ) { }

		// @diogo: Off is nothing to blend through, so it switches over like a bool instead of
		// sliding across zero.
		public override void Interp( float from, float to, float t )
		{
			m_Value = ( from < 0f || to < 0f ) ? ( t > 0f ? to : from ) : from + ( to - from ) * t;
		}
	}

	[Serializable]
	public sealed class DebugToScreenParameter : VolumeParameter<DebugToScreenEnum>
	{
		public DebugToScreenParameter( DebugToScreenEnum value, bool overrideState = false ) : base( value, overrideState ) { }
	}

	[Serializable]
	public class MipWeight
	{
		public int steps;
		public float radius;
		public float weight;

		public MipWeight( int steps, float radius, float weight )
		{
			this.steps  = steps;
			this.radius  = radius;
			this.weight  = weight;
		}
	}

	[Serializable]
	public sealed class MipWeightParameter : VolumeParameter<MipWeight>
	{
		public MipWeightParameter( MipWeight value, bool overrideState = false ) : base( value, overrideState ) { }

		public override void Interp( MipWeight from, MipWeight to, float t )
		{
			from.steps = ( int )( from.steps + ( to.steps - from.steps ) * t );
			from.radius = from.radius + ( to.radius - from.radius ) * t;
			from.weight = from.weight + ( to.weight - from.weight ) * t;
		}
	}
}

#endif
