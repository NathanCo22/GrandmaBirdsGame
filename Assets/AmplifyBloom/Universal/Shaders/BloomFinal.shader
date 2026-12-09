// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

Shader "Hidden/Universal/AmplifyBloomFinal"
{
	Properties
	{
		_MainTex ( " ", 2D ) = "black" {}
	}

	HLSLINCLUDE
		#pragma vertex vert
		#pragma fragment frag
		#pragma target 3.5

		#pragma multi_compile_local_fragment _ AMPLIFY_BLOOM_HIGH_PRECISION

		#include "Bloom.hlsl"
		#include "../../Engine/Shaders/BloomLib.cginc"
		#include "../../Engine/Shaders/BloomFinal.hlsl"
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

		// count 1
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition( i, 1, false, false, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 1, false, false, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 1, false, false, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 1, false, false, true, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 1, false, true, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 1, false, true, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 1, false, true, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 1, false, true, true, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 1, true, false, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 1, true, false, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 1, true, false, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 1, true, false, true, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 1, true, true, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 1, true, true, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 1, true, true, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 1, true, true, true, true ); } ENDHLSL }

		// count 2
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 2, false, false, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 2, false, false, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 2, false, false, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 2, false, false, true, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 2, false, true, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 2, false, true, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 2, false, true, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 2, false, true, true, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 2, true, false, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 2, true, false, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 2, true, false, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 2, true, false, true, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 2, true, true, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 2, true, true, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 2, true, true, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 2, true, true, true, true ); } ENDHLSL }

		// count 3
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 3, false, false, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 3, false, false, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 3, false, false, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 3, false, false, true, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 3, false, true, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 3, false, true, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 3, false, true, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 3, false, true, true, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 3, true, false, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 3, true, false, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 3, true, false, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 3, true, false, true, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 3, true, true, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 3, true, true, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 3, true, true, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 3, true, true, true, true ); } ENDHLSL }

		// count 4
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 4, false, false, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 4, false, false, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 4, false, false, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 4, false, false, true, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 4, false, true, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 4, false, true, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 4, false, true, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 4, false, true, true, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 4, true, false, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 4, true, false, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 4, true, false, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 4, true, false, true, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 4, true, true, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 4, true, true, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 4, true, true, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 4, true, true, true, true ); } ENDHLSL }

		// count 5
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 5, false, false, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 5, false, false, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 5, false, false, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 5, false, false, true, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 5, false, true, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 5, false, true, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 5, false, true, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 5, false, true, true, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 5, true, false, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 5, true, false, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 5, true, false, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 5, true, false, true, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 5, true, true, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 5, true, true, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 5, true, true, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 5, true, true, true, true ); } ENDHLSL }

		// count 6
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 6, false, false, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 6, false, false, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 6, false, false, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 6, false, false, true, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 6, false, true, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 6, false, true, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 6, false, true, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 6, false, true, true, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 6, true, false, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 6, true, false, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 6, true, false, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 6, true, false, true, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 6, true, true, false, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 6, true, true, false, true ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 6, true, true, true, false ); } ENDHLSL }
		Pass { HLSLPROGRAM half4 frag( v2f i ) : SV_Target { return FinalComposition ( i, 6, true, true, true, true ); } ENDHLSL }
	}

	SubShader{ Pass { } } // Prevent "shader is not supported on this GPU"; will be excluded from generated shaders.
}
