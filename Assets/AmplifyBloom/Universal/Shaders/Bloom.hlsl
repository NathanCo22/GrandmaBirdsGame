// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

#ifndef AMPLIFY_BLOOM_UNIVERSAL_INCLUDED
#define AMPLIFY_BLOOM_UNIVERSAL_INCLUDED

#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

SamplerState linear_clamp_sampler;

#define ASETexDeclare( tex ) Texture2D tex
#define ASETexPass( tex ) tex
#define ASETexArgs( tex ) Texture2D tex

#define ASETexLoad( tex, coords ) tex.Load( coords )
#define ASETexSample( tex, coords ) tex.Sample( linear_clamp_sampler, UnityStereoTransformScreenSpaceTex( coords ) )

#define ASEDefineDepthTexture( tex ) \
TEXTURE2D_X_FLOAT( _CameraDepthTexture ); \
SAMPLER(sampler_CameraDepthTexture)

#define ASESampleDepthTexture( tex, coords ) SAMPLE_TEXTURE2D_X( _CameraDepthTexture, sampler_CameraDepthTexture, coords ).r;

inline float4 CustomObjectToClipPos( in float3 pos )
{
	return TransformObjectToHClip( pos );
}

half Luminance( half3 c )
{
	return dot( c, half3( 0.2126, 0.7152, 0.0722 ) );
}

struct appdata_img
{
	float4 vertex : POSITION;
	half2 texcoord : TEXCOORD0;
	UNITY_VERTEX_INPUT_INSTANCE_ID
};

struct v2f_img
{
	float4 pos : SV_POSITION;
	half2 uv : TEXCOORD0;
	UNITY_VERTEX_INPUT_INSTANCE_ID
	UNITY_VERTEX_OUTPUT_STEREO
};

v2f_img vert_img( appdata_img v )
{
	v2f_img o;
	ZERO_INITIALIZE( v2f_img, o );
	UNITY_SETUP_INSTANCE_ID( v );
	UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO( o );

	o.pos = TransformObjectToHClip( v.vertex );
	o.uv = v.texcoord;
	return o;
}

#endif
