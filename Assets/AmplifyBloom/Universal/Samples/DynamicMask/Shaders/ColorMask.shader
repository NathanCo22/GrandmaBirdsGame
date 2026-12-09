// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

// Override shader for the Color Mask pass of RenderColorMask, which only draws the objects
// carrying a Dynamic Mask Target with it:
//   0 opaque, cut out where the material cuts out    1 transparent, blended by the material's alpha
// @diogo: In Shader override mode every renderer keeps its own material properties, so cutout and
// transparency follow the material, read by the names the Universal Lit, Simple Lit and Unlit
// shaders give them. Nothing here is declared in a UnityPerMaterial buffer, its layout would have
// to match every material drawn with it, so these draws stay off the SRP Batcher.
//
// @diogo: The mask has no depth buffer. Each fragment is tested against the camera depth texture
// at the same spot on screen instead, and dropped where something closer to the camera hides it.
//
// @diogo: Built on UnityCG alone, so it imports cleanly in projects without the Universal
// package. The Universal pipeline is not camera relative and sets the same built in object and
// view projection matrices UnityCG transforms with, so the result lines up with the camera
// exactly.
Shader "Hidden/AmplifyBloom/DynamicMask/UniversalColorMask"
{
	Properties
	{
		// @diogo: Defaults for materials that lack these, their own values win where they have them.
		_BaseMap( "", 2D ) = "white" {}
		_BaseColor( "", Color ) = ( 1, 1, 1, 1 )
		_Cutoff( "", Float ) = 0.5
		_AlphaClip( "", Float ) = 0
		_Cull( "", Float ) = 2
	}

	CGINCLUDE
		#include "UnityCG.cginc"

		sampler2D _BaseMap;
		float4 _BaseMap_ST;
		half4 _BaseColor;
		half _Cutoff;
		half _AlphaClip;

		UNITY_DECLARE_DEPTH_TEXTURE( _CameraDepthTexture );

		// @diogo: Globals, set by the Color Mask pass for every camera it draws a mask for.
		half4 _ColorMaskInside;
		float4 _ColorMaskScreenSize;

		struct appdata
		{
			float4 vertex : POSITION;
			float2 texcoord : TEXCOORD0;
			UNITY_VERTEX_INPUT_INSTANCE_ID
		};

		struct v2f
		{
			float4 vertex : SV_POSITION;
			float2 texcoord : TEXCOORD0;
			float eyeDepth : TEXCOORD1;
		};

		v2f vert( appdata v )
		{
			v2f o;
			UNITY_SETUP_INSTANCE_ID( v );
			o.vertex = UnityObjectToClipPos( v.vertex.xyz );
			o.texcoord = TRANSFORM_TEX( v.texcoord, _BaseMap );
			o.eyeDepth = -UnityObjectToViewPos( v.vertex.xyz ).z;
			return o;
		}

		float SceneEyeDepth( float2 uv )
		{
			float depth = SAMPLE_DEPTH_TEXTURE( _CameraDepthTexture, uv );
			if ( unity_OrthoParams.w > 0.5 )
			{
				// @diogo: Orthographic depth runs straight from the near to the far plane,
				// backwards where the platform reverses it.
			#if defined( UNITY_REVERSED_Z )
				depth = 1.0 - depth;
			#endif
				return lerp( _ProjectionParams.y, _ProjectionParams.z, depth );
			}
			return LinearEyeDepth( depth );
		}

		void ClipHidden( v2f i )
		{
			// @diogo: The mask and the depth texture cover the same view, laid out the same way, so
			// the fragment's position over the mask's size finds its spot in the depth texture
			// whatever either resolution is.
			float sceneDepth = SceneEyeDepth( i.vertex.xy * _ColorMaskScreenSize.zw );

			// @diogo: Slack so a masked surface is not hidden by its own depth: a sliver of the
			// distance for precision, plus its own slope over a pixel and a half for depth texels
			// that sit beside the fragment, as they do when the camera renders at a lower scale
			// than the mask.
			float slack = sceneDepth * 0.002 + fwidth( i.eyeDepth ) * 1.5;
			clip( sceneDepth + slack - i.eyeDepth );
		}

		half Alpha( v2f i )
		{
			half alpha = tex2D( _BaseMap, i.texcoord ).a * _BaseColor.a;
		#if defined( _ALPHATEST_ON )
			clip( alpha - _Cutoff );
		#else
			// @diogo: Material keywords are not guaranteed to carry over to an override shader, the
			// property the Universal material editor sets _ALPHATEST_ON from is.
			if ( _AlphaClip >= 0.5 )
			{
				clip( alpha - _Cutoff );
			}
		#endif
			return alpha;
		}

		half4 fragOpaque( v2f i ) : SV_Target
		{
			ClipHidden( i );
			Alpha( i );
			return _ColorMaskInside;
		}

		half4 fragTransparent( v2f i ) : SV_Target
		{
			ClipHidden( i );
			return half4( _ColorMaskInside.rgb, Alpha( i ) );
		}
	ENDCG

	SubShader
	{
		// @diogo: The effect multiplies by every channel of the mask, alpha is left as the clear set
		// it.
		ColorMask RGB
		Cull [_Cull]

		// @diogo: There is no depth buffer to test against or write to, the shader tests itself.
		ZWrite Off
		ZTest Always

		Pass
		{
			Name "Opaque"
			Blend Off

			CGPROGRAM
				#pragma target 3.0
				#pragma vertex vert
				#pragma fragment fragOpaque
				#pragma multi_compile_instancing
				#pragma multi_compile_local _ _ALPHATEST_ON
			ENDCG
		}

		Pass
		{
			Name "Transparent"
			Blend SrcAlpha OneMinusSrcAlpha

			CGPROGRAM
				#pragma target 3.0
				#pragma vertex vert
				#pragma fragment fragTransparent
				#pragma multi_compile_instancing
				#pragma multi_compile_local _ _ALPHATEST_ON
			ENDCG
		}
	}

	Fallback Off
}
