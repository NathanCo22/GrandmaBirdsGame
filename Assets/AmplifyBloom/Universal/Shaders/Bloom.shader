// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

Shader "Hidden/Universal/AmplifyBloom"
{
	Properties
	{
		_MainTex ( " ", 2D ) = "black" {}
	}

	HLSLINCLUDE
		#pragma target 3.5

		#include "Bloom.hlsl"
		#include "../../Engine/Shaders/BloomLib.cginc"

		#pragma multi_compile_local_fragment _ AMPLIFY_BLOOM_HIGH_PRECISION

		uniform float4 _MainTex_TexelSize; // x: 1/width, y: 1/height, z: width, w: height

		struct v2f_img_custom
		{
			float4 pos : SV_POSITION;
			float2 uv   : TEXCOORD0;
		#if UNITY_UV_STARTS_AT_TOP
			float4 uv2 : TEXCOORD1;
		#endif
		};

		v2f_img_custom vert_img_custom( appdata_img v )
		{
			v2f_img_custom o;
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

		#include "../../Engine/Shaders/BloomFrag.cginc"
	ENDHLSL

	SubShader
	{
		PackageRequirements
		{
			"com.unity.render-pipelines.universal": "14.0"
		}

		Tags
		{
			"RenderPipeline" = "UniversalPipeline"
		}

		ZTest Always Cull Off ZWrite Off

		Pass // 0
		{
			Name "frag_threshold"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_threshold
				#pragma multi_compile_local_fragment _ AMPLIFY_BLOOM_SOFT_KNEE
			ENDHLSL
		}

		Pass // 1
		{
			Name "frag_thresholdMask"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_thresholdMask
				#pragma multi_compile_local_fragment _ AMPLIFY_BLOOM_SOFT_KNEE
			ENDHLSL
		}

		Pass // 2
		{
			Name "frag_anamorphicGlare"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_anamorphicGlare
			ENDHLSL
		}

		Pass // 3
		{
			Name "frag_lensFlare0"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_lensFlare0
			ENDHLSL
		}

		Pass // 4
		{
			Name "frag_lensFlare1"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_lensFlare1
			ENDHLSL
		}

		Pass // 5
		{
			Name "frag_lensFlare2"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_lensFlare2
			ENDHLSL
		}

		Pass // 6
		{
			Name "frag_lensFlare3"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_lensFlare3
			ENDHLSL
		}

		Pass // 7
		{
			Name "frag_lensFlare4"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_lensFlare4
			ENDHLSL
		}

		Pass // 8
		{
			Name "frag_lensFlare5"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_lensFlare5
			ENDHLSL
		}

		Pass // 9
		{
			Name "frag_downsamplerNoWeightedAvg"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_downsamplerNoWeightedAvg
			ENDHLSL
		}

		Pass // 10
		{
			Name "frag_downsampler_with_karis"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_downsampler_with_karis
			ENDHLSL
		}

		Pass // 11
		{
			Name "frag_downsampler_without_karis"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_downsampler_without_karis
			ENDHLSL
		}

		Pass // 12
		{
			Name "frag_downsampler_temp_filter_with_karis"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_downsampler_temp_filter_with_karis
			ENDHLSL
		}

		Pass // 13
		{
			Name "frag_downsampler_temp_filter_without_karis"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_downsampler_temp_filter_without_karis
			ENDHLSL
		}

		Pass // 14
		{
			Name "frag_horizontal_gaussian_blur"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_horizontal_gaussian_blur
			ENDHLSL
		}

		Pass // 15
		{
			Name "frag_vertical_gaussian_blur"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_vertical_gaussian_blur
			ENDHLSL
		}

		Pass // 16
		{
			Name "frag_vertical_gaussian_blur_temp_filter"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_vertical_gaussian_blur_temp_filter
			ENDHLSL
		}

		Pass // 17
		{
			Name "frag_upscaleTentFirstPass"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_upscaleTentFirstPass
			ENDHLSL
		}

		Pass // 18
		{
			Name "frag_upscaleTent"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_upscaleTent
			ENDHLSL
		}

		Pass // 19
		{
			Name "frag_weightedAddPS1"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_weightedAddPS1
			ENDHLSL
		}

		Pass // 20
		{
			Name "frag_weightedAddPS2"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_weightedAddPS2
			ENDHLSL
		}

		Pass // 21
		{
			Name "frag_weightedAddPS3"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_weightedAddPS3
			ENDHLSL
		}

		Pass // 22
		{
			Name "frag_weightedAddPS4"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_weightedAddPS4
			ENDHLSL
		}

		Pass // 23
		{
			Name "frag_weightedAddPS5"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_weightedAddPS5
			ENDHLSL
		}

		Pass // 24
		{
			Name "frag_weightedAddPS6"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_weightedAddPS6
			ENDHLSL
		}

		Pass // 25
		{
			Name "frag_weightedAddPS7"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_weightedAddPS7
			ENDHLSL
		}

		Pass // 26
		{
			Name "frag_weightedAddPS8"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_weightedAddPS8
			ENDHLSL
		}

		Pass // 27
		{
			Name "frag_BokehFiltering"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_BokehFiltering
			ENDHLSL
		}

		Pass // 28
		{
			Name "frag_BokehComposition2S"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_BokehComposition2S
			ENDHLSL
		}

		Pass // 29
		{
			Name "frag_BokehComposition3S"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_BokehComposition3S
			ENDHLSL
		}

		Pass // 30
		{
			Name "frag_BokehComposition4S"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_BokehComposition4S
			ENDHLSL
		}

		Pass // 31
		{
			Name "frag_BokehComposition5S"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_BokehComposition5S
			ENDHLSL
		}

		Pass // 32
		{
			Name "frag_BokehComposition6S"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_BokehComposition6S
			ENDHLSL
		}

		Pass // 33
		{
			Name "frag_decode"
			HLSLPROGRAM
				#pragma vertex vert_img
				#pragma fragment frag_decode
			ENDHLSL
		}
	}

	SubShader{ Pass { } } // Prevent "shader is not supported on this GPU"; will be excluded from generated shaders.
}
