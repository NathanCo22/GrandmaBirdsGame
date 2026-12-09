// Made with Amplify Shader Editor v1.9.9.14
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "ChronoShader"
{
    Properties
    {
        [PerRendererData] _MainTex ("Sprite Texture", 2D) = "white" {}
        _Color ("Tint", Color) = (1,1,1,1)

        _StencilComp ("Stencil Comparison", Float) = 8
        _Stencil ("Stencil ID", Float) = 0
        _StencilOp ("Stencil Operation", Float) = 0
        _StencilWriteMask ("Stencil Write Mask", Float) = 255
        _StencilReadMask ("Stencil Read Mask", Float) = 255

        _ColorMask ("Color Mask", Float) = 15

        [Toggle(UNITY_UI_ALPHACLIP)] _UseUIAlphaClip ("Use Alpha Clip", Float) = 0

        _TextureSample0( "Texture Sample 0", 2D ) = "white" {}
        _Float1( "Float 1", Float ) = 1
        _Float2( "Float 2", Float ) = 1

    }

    SubShader
    {
		LOD 0

        Tags { "Queue"="Transparent" "IgnoreProjector"="True" "RenderType"="Transparent" "PreviewType"="Plane" "CanUseSpriteAtlas"="True" }

        Stencil
        {
        	Ref [_Stencil]
        	ReadMask [_StencilReadMask]
        	WriteMask [_StencilWriteMask]
        	Comp [_StencilComp]
        	Pass [_StencilOp]
        }


        Cull Off
        Lighting Off
        ZWrite Off
        ZTest [unity_GUIZTestMode]
        Blend One OneMinusSrcAlpha
        ColorMask [_ColorMask]

        
        Pass
        {
            Name "Default"
        CGPROGRAM
            #define ASE_VERSION 19914
            #define ASE_USING_SAMPLING_MACROS 1

            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.5

            #include "UnityCG.cginc"
            #include "UnityUI.cginc"

            #pragma multi_compile_local _ UNITY_UI_CLIP_RECT
            #pragma multi_compile_local _ UNITY_UI_ALPHACLIP

            #include "UnityShaderVariables.cginc"
            #define ASE_NEEDS_TEXTURE_COORDINATES0
            #define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
            #if defined(SHADER_API_D3D11) || defined(SHADER_API_XBOXONE) || defined(UNITY_COMPILER_HLSLCC) || defined(SHADER_API_PSSL) || (defined(SHADER_TARGET_SURFACE_ANALYSIS) && !defined(SHADER_TARGET_SURFACE_ANALYSIS_MOJOSHADER))//ASE Sampler Macros
            #define SAMPLE_TEXTURE2D(tex,samplerTex,coord) tex.Sample(samplerTex,coord)
            #else//ASE Sampling Macros
            #define SAMPLE_TEXTURE2D(tex,samplerTex,coord) tex2D(tex,coord)
            #endif//ASE Sampling Macros
            


            struct appdata_t
            {
                float4 vertex   : POSITION;
                float4 color    : COLOR;
                float2 texcoord : TEXCOORD0;
                UNITY_VERTEX_INPUT_INSTANCE_ID
                
            };

            struct v2f
            {
                float4 vertex   : SV_POSITION;
                fixed4 color    : COLOR;
                float2 texcoord  : TEXCOORD0;
                float4 worldPosition : TEXCOORD1;
                float4  mask : TEXCOORD2;
                UNITY_VERTEX_OUTPUT_STEREO
                
            };

            sampler2D _MainTex;
            fixed4 _Color;
            fixed4 _TextureSampleAdd;
            float4 _ClipRect;
            float4 _MainTex_ST;
            float _UIMaskSoftnessX;
            float _UIMaskSoftnessY;

            UNITY_DECLARE_TEX2D_NOSAMPLER(_TextureSample0);
            SamplerState sampler_TextureSample0;
            uniform float _Float1;
            uniform float _Float2;


            v2f vert(appdata_t v )
            {
                v2f OUT;
                UNITY_SETUP_INSTANCE_ID(v);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(OUT);

                

                v.vertex.xyz +=  float3( 0, 0, 0 ) ;

                float4 vPosition = UnityObjectToClipPos(v.vertex);
                OUT.worldPosition = v.vertex;
                OUT.vertex = vPosition;

                float2 pixelSize = vPosition.w;
                pixelSize /= float2(1, 1) * abs(mul((float2x2)UNITY_MATRIX_P, _ScreenParams.xy));

                float4 clampedRect = clamp(_ClipRect, -2e10, 2e10);
                float2 maskUV = (v.vertex.xy - clampedRect.xy) / (clampedRect.zw - clampedRect.xy);
                OUT.texcoord = v.texcoord;
                OUT.mask = float4(v.vertex.xy * 2 - clampedRect.xy - clampedRect.zw, 0.25 / (0.25 * half2(_UIMaskSoftnessX, _UIMaskSoftnessY) + abs(pixelSize.xy)));

                OUT.color = v.color * _Color;
                return OUT;
            }

            fixed4 frag(v2f IN ) : SV_Target
            {
                //Round up the alpha color coming from the interpolator (to 1.0/256.0 steps)
                //The incoming alpha could have numerical instability, which makes it very sensible to
                //HDR color transparency blend, when it blends with the world's texture.
                const half alphaPrecision = half(0xff);
                const half invAlphaPrecision = half(1.0/alphaPrecision);
                IN.color.a = round(IN.color.a * alphaPrecision)*invAlphaPrecision;

                float temp_output_59_0 = ( 1.0 - 0.3916475 );
                float2 appendResult55 = (float2(temp_output_59_0 , temp_output_59_0));
                float temp_output_58_0 = ( 0.3916475 * 0.5 );
                float2 appendResult56 = (float2(temp_output_58_0 , temp_output_58_0));
                float2 texCoord31 = IN.texcoord.xy * appendResult55 + appendResult56;
                float4 tex2DNode3 = SAMPLE_TEXTURE2D( _TextureSample0, sampler_TextureSample0, texCoord31 );
                float mulTime73 = _Time.y * ( _Float1 * -1.0 );
                float cos30 = cos( mulTime73 );
                float sin30 = sin( mulTime73 );
                float2 rotator30 = mul( texCoord31 - float2( 0.5,0.45 ) , float2x2( cos30 , -sin30 , sin30 , cos30 )) + float2( 0.5,0.45 );
                float4 tex2DNode54 = SAMPLE_TEXTURE2D( _TextureSample0, sampler_TextureSample0, rotator30 );
                float clampResult11 = clamp( ( tex2DNode54.r - ( tex2DNode54.g + tex2DNode54.b ) ) , 0.0 , 1.0 );
                float mulTime74 = _Time.y * ( _Float2 * -1.0 );
                float cos34 = cos( mulTime74 );
                float sin34 = sin( mulTime74 );
                float2 rotator34 = mul( texCoord31 - float2( 0.5,0.45 ) , float2x2( cos34 , -sin34 , sin34 , cos34 )) + float2( 0.5,0.45 );
                float4 tex2DNode53 = SAMPLE_TEXTURE2D( _TextureSample0, sampler_TextureSample0, rotator34 );
                float clampResult14 = clamp( ( tex2DNode53.b - ( tex2DNode53.r + tex2DNode53.g ) ) , 0.0 , 1.0 );
                float clampResult16 = clamp( ( tex2DNode3.g - ( tex2DNode3.r + tex2DNode3.b ) ) , 0.0 , 1.0 );
                float myVarName547 = ( clampResult11 + clampResult14 + clampResult16 );
                float myVarName443 = ( 1.0 - step( ( ( tex2DNode3.r + tex2DNode3.g + tex2DNode3.b ) - myVarName547 ) , 0.24 ) );
                float4 temp_cast_0 = (myVarName443).xxxx;
                float myVarName12 = clampResult11;
                float4 color65 = IsGammaSpace() ? float4( 1, 0, 0, 0 ) : float4( 1, 0, 0, 0 );
                float myVarName117 = clampResult14;
                float myVarName218 = clampResult16;
                float4 lerpResult66 = lerp( temp_cast_0 , ( ( myVarName12 * color65 ) + ( myVarName117 * color65 ) + ( myVarName218 * color65 ) ) , ( myVarName12 + myVarName117 + myVarName218 ));
                float4 myVarName320 = lerpResult66;
                float4 break25 = myVarName320;
                float4 appendResult26 = (float4(break25.r , break25.g , break25.b , 1.0));
                

                half4 color = appendResult26;

                #ifdef UNITY_UI_CLIP_RECT
                half2 m = saturate((_ClipRect.zw - _ClipRect.xy - abs(IN.mask.xy)) * IN.mask.zw);
                color.a *= m.x * m.y;
                #endif

                #ifdef UNITY_UI_ALPHACLIP
                clip (color.a - 0.001);
                #endif

                color.rgb *= color.a;

                return color;
            }
        ENDCG
        }
    }
    CustomEditor "AmplifyShaderEditor.MaterialInspector"
	
	Fallback Off
}
/*ASEBEGIN
Version=19914
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":60,"pos":[-1456,-288],"params":["Inherit","False","2820","1461","Comment","37","38","5","4","6","7","8","9","11","14","16","12","17","18","45","40","48","47","46","43","50","49","54","53","3","36","31","55","56","59","58","34","30","57","73","74","75","76","mask","1,1,1,1","0","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":36,"pos":[-1104,480],"params":["Inherit","False","Property","_Float1","Float 1","1","0","Create","True","0","0","0","False","0","False","Object","-1","","1","4.82","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":38,"pos":[-1104,664],"params":["Inherit","False","Property","_Float2","Float 2","2","0","Create","True","0","0","0","False","0","False","Object","-1","","1","2.42","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":75,"pos":[-968,480],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","-1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":76,"pos":[-968,664],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","-1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TextureCoordinatesNode, AmplifyShaderEditor","id":31,"pos":[-656,64],"params":["Inherit","True","0","-1","2","","3","2","SAMPLER2D","","False","0","FLOAT2","1,1","False","1","FLOAT2","0,0","False","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.SimpleTimeNode, AmplifyShaderEditor","id":73,"pos":[-832,480],"params":["Inherit","False","1","0","FLOAT","1","False","5","FLOAT","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.SimpleTimeNode, AmplifyShaderEditor","id":74,"pos":[-832,664],"params":["Inherit","False","1","0","FLOAT","1","False","5","FLOAT","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RotatorNode, AmplifyShaderEditor","id":34,"pos":[-352,408],"params":["Inherit","False","3","0","FLOAT2","0,0","False","1","FLOAT2","0.5,0.45","False","2","FLOAT","1","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RotatorNode, AmplifyShaderEditor","id":30,"pos":[-344,192],"params":["Inherit","False","3","0","FLOAT2","0,0","False","1","FLOAT2","0.5,0.45","False","2","FLOAT","1","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":5,"pos":[280,304],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":4,"pos":[320,152],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":6,"pos":[296,504],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":54,"pos":[-136,64],"params":["Inherit","True","Property","_TextureSample0","Texture Sample 0","0","0","Create","True","0","0","0","False","0","False","","-1","None","ac8a7cd734a42c542866cd2aaf8022a6","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":53,"pos":[-136,264],"params":["Inherit","True","Property","_TextureSample1","Texture Sample 1","0","0","Create","True","0","0","0","False","0","False","","-1","None","ac8a7cd734a42c542866cd2aaf8022a6","True","0","False","white","Auto","False","Instance","54","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":57,"pos":[-1408,272],"params":["Inherit","False","Constant","_Float3","Float 3","1","0","Create","True","0","0","0","False","0","False","Object","-1","","0.3916475","0","-0.5","0.5","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":7,"pos":[504,96],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":8,"pos":[512,320],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":9,"pos":[536,576],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":59,"pos":[-1088,112],"params":["Inherit","False","2","2","0","FLOAT","1","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":58,"pos":[-1088,320],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0.5","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ClampOpNode, AmplifyShaderEditor","id":11,"pos":[768,56],"params":["Inherit","True","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ClampOpNode, AmplifyShaderEditor","id":14,"pos":[768,296],"params":["Inherit","True","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ClampOpNode, AmplifyShaderEditor","id":16,"pos":[776,568],"params":["Inherit","True","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":55,"pos":[-904,80],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":56,"pos":[-904,184],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":46,"pos":[992,-232],"params":["Inherit","False","3","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":47,"pos":[1112,-240],"params":["Inherit","True","myVarName5","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":3,"pos":[-128,488],"params":["Inherit","True","Property","_TextureSample2","Texture Sample 2","0","0","Create","True","0","0","0","False","0","False","","-1","None","ac8a7cd734a42c542866cd2aaf8022a6","True","0","False","white","Auto","False","Instance","54","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":40,"pos":[232,808],"params":["Inherit","False","3","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":48,"pos":[192,944],"params":["Inherit","True","47","myVarName5","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":45,"pos":[408,896],"params":["Inherit","True","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":12,"pos":[1104,56],"params":["Inherit","True","myVarName","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":17,"pos":[1104,296],"params":["Inherit","True","myVarName1","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":18,"pos":[1112,544],"params":["Inherit","True","myVarName2","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.StepOpNode, AmplifyShaderEditor","id":49,"pos":[632,880],"params":["Inherit","True","2","0","FLOAT","0","False","1","FLOAT","0.24","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":50,"pos":[872,872],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":65,"pos":[-2032,-1280],"params":["Inherit","False","Constant","_Color0","Color 0","1","0","Create","True","0","0","0","False","0","False","Object","-1","","1,0,0,0","0,0,0,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":21,"pos":[-2104,-1024],"params":["Inherit","True","12","myVarName","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":22,"pos":[-2104,-824],"params":["Inherit","True","17","myVarName1","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":23,"pos":[-2104,-624],"params":["Inherit","True","18","myVarName2","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":43,"pos":[1120,808],"params":["Inherit","True","myVarName4","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":61,"pos":[-1632,-1056],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","COLOR","0,0,0,0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":67,"pos":[-1680,-888],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","COLOR","0,0,0,0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":68,"pos":[-1688,-752],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","COLOR","0,0,0,0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":44,"pos":[-2096,-392],"params":["Inherit","True","43","myVarName4","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":69,"pos":[-1504,-920],"params":["Inherit","True","3","3","0","COLOR","0,0,0,0","False","1","COLOR","0,0,0,0","False","2","COLOR","0,0,0,0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":70,"pos":[-1776,-624],"params":["Inherit","False","3","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":66,"pos":[-1264,-688],"params":["Inherit","True","3","0","COLOR","0,0,0,0","False","1","COLOR","0,0,0,0","False","2","FLOAT","0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":20,"pos":[-1040,-928],"params":["Inherit","False","myVarName3","-1","True","1","0","COLOR","0,0,0,0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":28,"pos":[-696,-784],"params":["Inherit","True","20","myVarName3","1","0","OBJECT","","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":27,"pos":[-552,-520],"params":["Inherit","False","Constant","_Float0","Float 0","3","0","Create","True","0","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.BreakToComponentsNode, AmplifyShaderEditor","id":25,"pos":[-448,-784],"params":["Inherit","False","COLOR","1","0","COLOR","0,0,0,0","False","16","FLOAT","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT","5","FLOAT","6","FLOAT","7","FLOAT","8","FLOAT","9","FLOAT","10","FLOAT","11","FLOAT","12","FLOAT","13","FLOAT","14","FLOAT","15"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":26,"pos":[-208,-656],"params":["Inherit","False","FLOAT4","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT4","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":62,"pos":[-1440,-1008],"params":["Inherit","False","1","0","COLOR","0,0,0,0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":19,"pos":[-1200,-960],"params":["Inherit","False","4","4","0","COLOR","0,0,0,0","False","1","COLOR","0,0,0,0","False","2","COLOR","0,0,0,0","False","3","FLOAT","0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":0,"pos":[8,-608],"params":["Float","False","True","-1","3","AmplifyShaderEditor.MaterialInspector","0","12","ChronoShader","5056123faa0c79b47ab6ad7e8bf059a4","True","Default","0","0","Default","2","False","True","3","1","False","","10","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","2","False","","False","True","True","True","True","True","0","True","_ColorMask","False","False","False","False","False","False","False","True","True","0","True","_Stencil","255","True","_StencilReadMask","255","True","_StencilWriteMask","0","True","_StencilComp","0","True","_StencilOp","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","2","False","","True","0","True","unity_GUIZTestMode","False","False","True","5","Queue=Transparent=Queue=0","IgnoreProjector=True","RenderType=Transparent=RenderType","PreviewType=Plane","CanUseSpriteAtlas=True","False","False","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","3","False","0","","0","0","Standard","0","0","1","True","False","","True","0"]}
{"wire":[75,0,36,0]}
{"wire":[76,0,38,0]}
{"wire":[31,0,55,0]}
{"wire":[31,1,56,0]}
{"wire":[73,0,75,0]}
{"wire":[74,0,76,0]}
{"wire":[34,0,31,0]}
{"wire":[34,2,74,0]}
{"wire":[30,0,31,0]}
{"wire":[30,2,73,0]}
{"wire":[5,0,53,1]}
{"wire":[5,1,53,2]}
{"wire":[4,0,54,2]}
{"wire":[4,1,54,3]}
{"wire":[6,0,3,1]}
{"wire":[6,1,3,3]}
{"wire":[54,1,30,0]}
{"wire":[53,1,34,0]}
{"wire":[7,0,54,1]}
{"wire":[7,1,4,0]}
{"wire":[8,0,53,3]}
{"wire":[8,1,5,0]}
{"wire":[9,0,3,2]}
{"wire":[9,1,6,0]}
{"wire":[59,1,57,0]}
{"wire":[58,0,57,0]}
{"wire":[11,0,7,0]}
{"wire":[14,0,8,0]}
{"wire":[16,0,9,0]}
{"wire":[55,0,59,0]}
{"wire":[55,1,59,0]}
{"wire":[56,0,58,0]}
{"wire":[56,1,58,0]}
{"wire":[46,0,11,0]}
{"wire":[46,1,14,0]}
{"wire":[46,2,16,0]}
{"wire":[47,0,46,0]}
{"wire":[3,1,31,0]}
{"wire":[40,0,3,1]}
{"wire":[40,1,3,2]}
{"wire":[40,2,3,3]}
{"wire":[45,0,40,0]}
{"wire":[45,1,48,0]}
{"wire":[12,0,11,0]}
{"wire":[17,0,14,0]}
{"wire":[18,0,16,0]}
{"wire":[49,0,45,0]}
{"wire":[50,0,49,0]}
{"wire":[43,0,50,0]}
{"wire":[61,0,21,0]}
{"wire":[61,1,65,0]}
{"wire":[67,0,22,0]}
{"wire":[67,1,65,0]}
{"wire":[68,0,23,0]}
{"wire":[68,1,65,0]}
{"wire":[69,0,61,0]}
{"wire":[69,1,67,0]}
{"wire":[69,2,68,0]}
{"wire":[70,0,21,0]}
{"wire":[70,1,22,0]}
{"wire":[70,2,23,0]}
{"wire":[66,0,44,0]}
{"wire":[66,1,69,0]}
{"wire":[66,2,70,0]}
{"wire":[20,0,66,0]}
{"wire":[25,0,28,0]}
{"wire":[26,0,25,0]}
{"wire":[26,1,25,1]}
{"wire":[26,2,25,2]}
{"wire":[26,3,27,0]}
{"wire":[62,0,61,0]}
{"wire":[19,0,62,0]}
{"wire":[19,1,67,0]}
{"wire":[19,2,68,0]}
{"wire":[19,3,44,0]}
{"wire":[0,0,26,0]}
ASEEND*/
//CHKSM=F41445E632CEC595D304C40201F47E57E2FAF0FE