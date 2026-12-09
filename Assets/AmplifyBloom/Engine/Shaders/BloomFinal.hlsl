// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

#ifndef AMPLIFY_BLOOMFINAL_INCLUDED
#define AMPLIFY_BLOOMFINAL_INCLUDED

#include "BloomLib.cginc"

uniform half4 _MainTex_TexelSize;// x: 1/width, y: 1/height, z: width, w: height

ASETexDeclare( _MainTex );
ASETexDeclare( _MipResultsRTS0 );
ASETexDeclare( _MipResultsRTS1 );
ASETexDeclare( _MipResultsRTS2 );
ASETexDeclare( _MipResultsRTS3 );
ASETexDeclare( _MipResultsRTS4 );
ASETexDeclare( _MipResultsRTS5 );

uniform half _UpscaleWeights0;
uniform half _UpscaleWeights1;
uniform half _UpscaleWeights2;
uniform half _UpscaleWeights3;
uniform half _UpscaleWeights4;
uniform half _UpscaleWeights5;

uniform half _LensStarburstWeights0;
uniform half _LensStarburstWeights1;
uniform half _LensStarburstWeights2;
uniform half _LensStarburstWeights3;
uniform half _LensStarburstWeights4;
uniform half _LensStarburstWeights5;

uniform half _LensDirtWeights0;
uniform half _LensDirtWeights1;
uniform half _LensDirtWeights2;
uniform half _LensDirtWeights3;
uniform half _LensDirtWeights4;
uniform half _LensDirtWeights5;

ASETexDeclare( _LensDirt );
ASETexDeclare( _LensStarburst );
ASETexDeclare( _LensFlare );
ASETexDeclare( _LensGlare );

uniform half _LensDirtStrength;
uniform half4x4 _LensFlareStarMatrix;
uniform half _LensFlareStarburstStrength;

uniform half _SourceContribution;
uniform half _UpscaleContribution;
uniform half4 _BloomParams;// x: overallIntensity, y: threshold, z: blur radius, w: bloom scale

struct v2f
{
	float4 pos : SV_POSITION;
	half2 uv : TEXCOORD0;
#if UNITY_UV_STARTS_AT_TOP
	half4 uv2 : TEXCOORD1;
#endif
};

v2f vert( appdata_img v )
{
	v2f o;

	o.pos = CustomObjectToClipPos( v.vertex );
	o.uv = float4( v.texcoord.xy, 1, 1 );

#ifdef UNITY_HALF_TEXEL_OFFSET
	o.uv.y += _MainTex_TexelSize.y;
#endif

#if UNITY_UV_STARTS_AT_TOP
	o.uv2 = float4( v.texcoord.xy, 1, 1 );

	if ( _MainTex_TexelSize.y < 0.0 )
		o.uv.y = 1.0 - o.uv.y;
#endif
	return o;
}

inline half3 CalculateStarburst( half4 bloomColor, half2 uv ,half3 weightedStarburstColor )
{
	half2 imageCenter = half2( 0.5, 0.5 );
	half4 starburstColor = ASETexSample( _LensStarburst, uv );
	half2 starburstUV = uv - imageCenter;
	starburstUV = mul( _LensFlareStarMatrix, half4( starburstUV, 0, 1 ) ).xy;
	starburstUV += imageCenter;
	starburstColor += ASETexSample( _LensStarburst, starburstUV );
	bloomColor.rgb += weightedStarburstColor * starburstColor.rgb * _LensFlareStarburstStrength;
	return bloomColor;
}

inline half4 FinalComposition( v2f input, const int count, const bool flare, const bool glare, const bool dirt, const bool starburst )
{
#ifdef UNITY_UV_STARTS_AT_TOP
	half2 uv = input.uv2;
#else
	half2 uv = input.uv;
#endif

	half3 upscaleColor = half3( 0, 0, 0 );
	half3 weightedDirtColor = half3( 0, 0, 0 );
	half3 weightedStarburstColor = half3( 0, 0, 0 );

	half3 b0 = 0;
	half3 b1 = 0;
	half3 b2 = 0;
	half3 b3 = 0;
	half3 b4 = 0;
	half3 b5 = 0;

	b0 = DecodeColor( ASETexSample( _MipResultsRTS0, input.uv ) );
	if ( count > 1 ) b1 = DecodeColor( ASETexSample( _MipResultsRTS1, input.uv ) );
	if ( count > 2 ) b2 = DecodeColor( ASETexSample( _MipResultsRTS2, input.uv ) );
	if ( count > 3 ) b3 = DecodeColor( ASETexSample( _MipResultsRTS3, input.uv ) );
	if ( count > 4 ) b4 = DecodeColor( ASETexSample( _MipResultsRTS4, input.uv ) );
	if ( count > 5 ) b5 = DecodeColor( ASETexSample( _MipResultsRTS5, input.uv ) );

	upscaleColor = _UpscaleWeights0 * b0;
	if ( count > 1 ) upscaleColor += _UpscaleWeights1 * b1;
	if ( count > 2 ) upscaleColor += _UpscaleWeights2 * b2;
	if ( count > 3 ) upscaleColor += _UpscaleWeights3 * b3;
	if ( count > 4 ) upscaleColor += _UpscaleWeights4 * b4;
	if ( count > 5 ) upscaleColor += _UpscaleWeights5 * b5;

	if ( dirt )
	{
		weightedDirtColor = _LensDirtWeights0 * b0;
		if ( count > 1 ) weightedDirtColor += _LensDirtWeights1 * b1;
		if ( count > 2 ) weightedDirtColor += _LensDirtWeights2 * b2;
		if ( count > 3 ) weightedDirtColor += _LensDirtWeights3 * b3;
		if ( count > 4 ) weightedDirtColor += _LensDirtWeights4 * b4;
		if ( count > 5 ) weightedDirtColor += _LensDirtWeights5 * b5;
	}

	if ( starburst )
	{
		weightedStarburstColor = _LensStarburstWeights0 * b0;
		if ( count > 1 ) weightedStarburstColor += _LensStarburstWeights1 * b1;
		if ( count > 2 ) weightedStarburstColor += _LensStarburstWeights2 * b2;
		if ( count > 3 ) weightedStarburstColor += _LensStarburstWeights3 * b3;
		if ( count > 4 ) weightedStarburstColor += _LensStarburstWeights4 * b4;
		if ( count > 5 ) weightedStarburstColor += _LensStarburstWeights5 * b5;
	}

	half4 color = _SourceContribution * ASETexSample( _MainTex, uv );
	half4 originalUpscaleColor = half4( upscaleColor, 1 );
	half4 bloomColor = _UpscaleContribution * originalUpscaleColor * _BloomParams.x;

	if ( flare )
	{
		half4 lensFlareColor = ASETexSample( _LensFlare, input.uv );
		bloomColor += lensFlareColor;
		originalUpscaleColor += lensFlareColor;
	}

	if ( glare )
	{
		half4 lensGlareColor = ASETexSample( _LensGlare, input.uv );
		bloomColor += lensGlareColor;
		originalUpscaleColor += lensGlareColor;
	}

	if ( dirt )
	{
		bloomColor.rgb += weightedDirtColor * _LensDirtStrength * ASETexSample( _LensDirt, input.uv ).rgb;
	}

	if ( starburst )
	{
		bloomColor.rgb = CalculateStarburst( bloomColor, input.uv, weightedStarburstColor );
	}

	return half4( ( color + bloomColor ).rgb, color.a );
}

#endif