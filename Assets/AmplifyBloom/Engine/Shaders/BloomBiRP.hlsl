// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

#ifndef AMPLIFY_BLOOMBIRP_INCLUDED
#define AMPLIFY_BLOOMBIRP_INCLUDED

#include "UnityCG.cginc"

SamplerState linear_clamp_sampler;

#define ASETexDeclare( tex ) Texture2D tex
#define ASETexPass( tex ) tex
#define ASETexArgs( tex ) Texture2D tex

#define ASETexLoad( tex, coords ) tex.Load( coords )
#define ASETexSample( tex, coords ) tex.Sample( linear_clamp_sampler, UnityStereoTransformScreenSpaceTex( coords ) )

#define ASEDefineDepthTexture( tex ) UNITY_DECLARE_DEPTH_TEXTURE( tex )

#define ASESampleDepthTexture( tex, coords ) SAMPLE_DEPTH_TEXTURE( tex, coords )

inline float4 CustomObjectToClipPos( in float3 pos )
{
	return UnityObjectToClipPos( pos );
}

#endif
