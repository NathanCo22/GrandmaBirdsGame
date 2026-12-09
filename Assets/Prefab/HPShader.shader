// Made with Amplify Shader Editor v1.9.9.14
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "HPShader"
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

        _Stats123( "Stats123", 2D ) = "white" {}
        _Stats45( "Stats45", 2D ) = "white" {}
        _ColorFull( "ColorFull", Color ) = ( 0, 1, 0.04381943, 0 )
        _ColorDamaged( "ColorDamaged", Color ) = ( 1, 0.6787676, 0, 0 )
        _ColorBroken( "ColorBroken", Color ) = ( 1, 0, 0, 0 )
        _HPValue( "HPValue", Range( 0, 20 ) ) = 0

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

            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.5

            #include "UnityCG.cginc"
            #include "UnityUI.cginc"

            #pragma multi_compile_local _ UNITY_UI_CLIP_RECT
            #pragma multi_compile_local _ UNITY_UI_ALPHACLIP

            #define ASE_NEEDS_TEXTURE_COORDINATES0
            #define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0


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

            uniform sampler2D _Stats123;
            uniform float4 _ColorBroken;
            uniform float4 _ColorDamaged;
            uniform float _HPValue;
            uniform float4 _ColorFull;
            uniform sampler2D _Stats45;
            uniform float4 _Stats45_ST;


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

                float2 texCoord242 = IN.texcoord.xy * float2( 1,1 ) + float2( 0,0 );
                float cos241 = cos( 21.26 );
                float sin241 = sin( 21.26 );
                float2 rotator241 = mul( texCoord242 - float2( 0.5,0.5 ) , float2x2( cos241 , -sin241 , sin241 , cos241 )) + float2( 0.5,0.5 );
                float4 tex2DNode2 = tex2D( _Stats123, rotator241 );
                float clampResult16 = clamp( ( tex2DNode2.r - ( tex2DNode2.g + tex2DNode2.b ) ) , 0.0 , 1.0 );
                float Mask120 = clampResult16;
                float3 ColorBroken152 = _ColorBroken.rgb;
                float3 ColorDamaged151 = _ColorDamaged.rgb;
                float temp_output_224_0 = ( _HPValue * 0.5 );
                float temp_output_113_0 = ( temp_output_224_0 + 1.0 );
                float3 lerpResult172 = lerp( ColorBroken152 , ColorDamaged151 , ( 1.0 - step( ( temp_output_113_0 + -4.0 ) , 1.0 ) ));
                float3 ColorFull150 = _ColorFull.rgb;
                float3 lerpResult173 = lerp( lerpResult172 , ColorFull150 , ( 1.0 - step( ( temp_output_113_0 + -9.0 ) , 1.0 ) ));
                float clampResult17 = clamp( ( tex2DNode2.g - ( tex2DNode2.r + tex2DNode2.b ) ) , 0.0 , 1.0 );
                float Mask221 = clampResult17;
                float3 lerpResult175 = lerp( ColorBroken152 , ColorDamaged151 , ( 1.0 - step( ( temp_output_113_0 + -3.0 ) , 1.0 ) ));
                float3 lerpResult178 = lerp( lerpResult175 , ColorFull150 , ( 1.0 - step( ( temp_output_113_0 + -8.0 ) , 1.0 ) ));
                float cos245 = cos( ( 21.26 * 2.0 ) );
                float sin245 = sin( ( 21.26 * 2.0 ) );
                float2 rotator245 = mul( texCoord242 - float2( 0.5,0.5 ) , float2x2( cos245 , -sin245 , sin245 , cos245 )) + float2( 0.5,0.5 );
                float4 tex2DNode244 = tex2D( _Stats123, rotator245 );
                float clampResult18 = clamp( ( tex2DNode244.b - ( tex2DNode244.r + tex2DNode244.g ) ) , 0.0 , 1.0 );
                float Mask322 = clampResult18;
                float3 lerpResult181 = lerp( ColorBroken152 , ColorDamaged151 , ( 1.0 - step( ( temp_output_113_0 + -2.0 ) , 1.0 ) ));
                float3 lerpResult184 = lerp( lerpResult181 , ColorFull150 , ( 1.0 - step( ( temp_output_113_0 + -7.0 ) , 1.0 ) ));
                float2 uv_Stats45 = IN.texcoord.xy * _Stats45_ST.xy + _Stats45_ST.zw;
                float4 tex2DNode1 = tex2D( _Stats45, uv_Stats45 );
                float clampResult37 = clamp( ( tex2DNode1.r - ( tex2DNode1.g + tex2DNode1.b ) ) , 0.0 , 1.0 );
                float Mask442 = clampResult37;
                float3 lerpResult187 = lerp( ColorBroken152 , ColorDamaged151 , ( 1.0 - step( ( temp_output_113_0 + -1.0 ) , 1.0 ) ));
                float3 lerpResult190 = lerp( lerpResult187 , ColorFull150 , ( 1.0 - step( ( temp_output_113_0 + -6.0 ) , 1.0 ) ));
                float clampResult36 = clamp( ( tex2DNode1.g - ( tex2DNode1.r + tex2DNode1.b ) ) , 0.0 , 1.0 );
                float Mask538 = clampResult36;
                float3 lerpResult193 = lerp( ColorBroken152 , ColorDamaged151 , ( 1.0 - step( ( temp_output_224_0 + 0.0 ) , 0.5 ) ));
                float3 lerpResult196 = lerp( lerpResult193 , ColorFull150 , ( 1.0 - step( ( temp_output_113_0 + -5.0 ) , 1.0 ) ));
                float TotalMask12319 = ( clampResult16 + clampResult17 + clampResult18 );
                float temp_output_3_0_g1 = ( 1.5 - ( ( tex2DNode2.r + tex2DNode2.g + tex2DNode2.b ) - TotalMask12319 ) );
                float Mask027 = ( 1.0 - saturate( ( temp_output_3_0_g1 / fwidth( temp_output_3_0_g1 ) ) ) );
                float3 TotalColor221 = ( ( Mask120 * lerpResult173 ) + ( Mask221 * lerpResult178 ) + ( Mask322 * lerpResult184 ) + ( Mask442 * lerpResult190 ) + ( Mask538 * lerpResult196 ) + Mask027 );
                float3 break257 = TotalColor221;
                float4 appendResult259 = (float4(break257.x , break257.y , break257.z , 1.0));
                

                half4 color = appendResult259;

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
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":222,"pos":[-3974,-802],"params":["Inherit","False","4040","2468","Comment","82","146","145","139","137","135","136","132","134","133","129","131","130","128","126","127","123","125","124","120","122","121","119","117","118","115","114","116","142","141","113","140","138","208","4","172","161","173","158","153","187","188","189","191","193","194","195","197","196","157","190","156","192","198","181","182","183","176","177","179","186","155","184","178","154","180","163","162","212","213","214","215","216","217","185","175","218","219","199","210","220","221","224","HP","1,1,1,1","0","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":4,"pos":[-3924,208],"params":["Inherit","True","Property","_HPValue","HPValue","5","0","Create","True","0","0","0","False","0","False","Object","-1","","0","10","0","20","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TextureCoordinatesNode, AmplifyShaderEditor","id":242,"pos":[632,-656],"params":["Inherit","False","0","-1","2","","3","2","SAMPLER2D","","False","0","FLOAT2","1,1","False","1","FLOAT2","0,0","False","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":243,"pos":[592,-456],"params":["Inherit","False","Constant","_Float0","Float 0","6","0","Create","True","0","0","0","False","0","False","Object","-1","","21.26","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":68,"pos":[1552,-1056],"params":["Inherit","False","1337.413","2398.89","Comment","51","72","71","70","69","67","66","65","64","63","62","61","60","55","54","52","49","48","1","41","42","38","40","37","36","35","34","33","32","30","29","28","27","26","25","23","24","20","19","14","22","21","16","17","18","12","11","8","13","7","9","10","Mask Separation","1,1,1,1","0","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":224,"pos":[-3648,208],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0.5","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RotatorNode, AmplifyShaderEditor","id":241,"pos":[912,-568],"params":["Inherit","False","3","0","FLOAT2","0,0","False","1","FLOAT2","0.5,0.5","False","2","FLOAT","-1","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":1,"pos":[1616,704],"params":["Inherit","True","Property","_Stats45","Stats45","1","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":113,"pos":[-3408,192],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":14,"pos":[2448,-1008],"params":["Inherit","False","3","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":246,"pos":[797.9796,-292.4708],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","2","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":2,"pos":[1256,-584],"params":["Inherit","True","Property","_Stats123","Stats123","0","0","Create","True","0","0","0","False","0","False","","-1","9da44c525939ea9498492daa815e790b","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":49,"pos":[2000,-512],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":54,"pos":[1856,-560],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":55,"pos":[1856,-560],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":61,"pos":[1904,624],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":62,"pos":[1904,624],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":63,"pos":[1952,672],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":125,"pos":[-2976,400],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","-4","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":122,"pos":[-2976,608],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","-3","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":119,"pos":[-2976,816],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","-2","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":114,"pos":[-2976,1024],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","-1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":141,"pos":[-2976,1232],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":19,"pos":[2672,-1008],"params":["Inherit","True","TotalMask123","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RotatorNode, AmplifyShaderEditor","id":245,"pos":[984,-376],"params":["Inherit","False","3","0","FLOAT2","0,0","False","1","FLOAT2","0.5,0.5","False","2","FLOAT","-1","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":10,"pos":[2032,-448],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":9,"pos":[2032,-240],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":48,"pos":[2128,-544],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":52,"pos":[2112,-336],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":28,"pos":[2032,768],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":30,"pos":[2032,560],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":60,"pos":[2128,672],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":64,"pos":[2112,880],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":148,"pos":[432,-1328],"params":["Inherit","False","Property","_ColorDamaged","ColorDamaged","3","0","Create","True","0","0","0","False","0","False","Object","-1","","1,0.6787676,0,0","0,0,0,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":149,"pos":[432,-1136],"params":["Inherit","False","Property","_ColorBroken","ColorBroken","4","0","Create","True","0","0","0","False","0","False","Object","-1","","1,0,0,0","0,0,0,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":137,"pos":[-2976,-432],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","-8","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":134,"pos":[-2976,-224],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","-7","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":128,"pos":[-2976,192],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","-5","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.StepOpNode, AmplifyShaderEditor","id":123,"pos":[-2880,400],"params":["Inherit","True","2","0","FLOAT","0","False","1","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.StepOpNode, AmplifyShaderEditor","id":120,"pos":[-2880,608],"params":["Inherit","True","2","0","FLOAT","0","False","1","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":140,"pos":[-2976,-640],"params":["Inherit","False","2","2","0","FLOAT","-9","False","1","FLOAT","-9","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":13,"pos":[1904,-16],"params":["Inherit","True","3","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":24,"pos":[1904,192],"params":["Inherit","False","19","TotalMask123","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.StepOpNode, AmplifyShaderEditor","id":115,"pos":[-2880,1024],"params":["Inherit","True","2","0","FLOAT","0","False","1","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.StepOpNode, AmplifyShaderEditor","id":117,"pos":[-2880,816],"params":["Inherit","True","2","0","FLOAT","0","False","1","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.StepOpNode, AmplifyShaderEditor","id":142,"pos":[-2880,1232],"params":["Inherit","True","2","0","FLOAT","0","False","1","FLOAT","0.5","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":7,"pos":[1984,-704],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":244,"pos":[1248,-344],"params":["Inherit","True","Property","_TextureSample0","Texture Sample 0","0","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Instance","2","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":11,"pos":[2144,-448],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":12,"pos":[2144,-240],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":32,"pos":[2144,560],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":33,"pos":[2144,768],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":147,"pos":[432,-1520],"params":["Inherit","False","Property","_ColorFull","ColorFull","2","0","Create","True","0","0","0","False","0","False","Object","-1","","0,1,0.04381943,0","1,1,1,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":152,"pos":[704,-1120],"params":["Inherit","False","ColorBroken","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":151,"pos":[704,-1312],"params":["Inherit","False","ColorDamaged","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.StepOpNode, AmplifyShaderEditor","id":135,"pos":[-2880,-432],"params":["Inherit","True","2","0","FLOAT","0","False","1","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.StepOpNode, AmplifyShaderEditor","id":132,"pos":[-2880,-224],"params":["Inherit","True","2","0","FLOAT","0","False","1","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":131,"pos":[-2976,-16],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","-6","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.StepOpNode, AmplifyShaderEditor","id":126,"pos":[-2880,192],"params":["Inherit","True","2","0","FLOAT","0","False","1","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":124,"pos":[-2688,400],"params":["Inherit","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":121,"pos":[-2688,608],"params":["Inherit","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":118,"pos":[-2688,816],"params":["Inherit","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":116,"pos":[-2688,1024],"params":["Inherit","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.StepOpNode, AmplifyShaderEditor","id":138,"pos":[-2880,-640],"params":["Inherit","True","2","0","FLOAT","0","False","1","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":208,"pos":[-2688,1232],"params":["Inherit","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":23,"pos":[2112,-16],"params":["Inherit","True","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":8,"pos":[2120,-720],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ClampOpNode, AmplifyShaderEditor","id":18,"pos":[2288,-240],"params":["Inherit","True","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ClampOpNode, AmplifyShaderEditor","id":36,"pos":[2288,768],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ClampOpNode, AmplifyShaderEditor","id":37,"pos":[2288,560],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":150,"pos":[704,-1504],"params":["Inherit","False","ColorFull","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":139,"pos":[-2688,-640],"params":["Inherit","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":136,"pos":[-2688,-432],"params":["Inherit","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":133,"pos":[-2688,-224],"params":["Inherit","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.StepOpNode, AmplifyShaderEditor","id":129,"pos":[-2880,-16],"params":["Inherit","True","2","0","FLOAT","0","False","1","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":127,"pos":[-2688,192],"params":["Inherit","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":188,"pos":[-1760,656],"params":["Inherit","False","152","ColorBroken","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":189,"pos":[-1792,720],"params":["Inherit","False","151","ColorDamaged","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":194,"pos":[-1760,1056],"params":["Inherit","False","152","ColorBroken","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":195,"pos":[-1792,1120],"params":["Inherit","False","151","ColorDamaged","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":182,"pos":[-1776,256],"params":["Inherit","False","152","ColorBroken","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":183,"pos":[-1808,320],"params":["Inherit","False","151","ColorDamaged","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":176,"pos":[-1792,-128],"params":["Inherit","False","152","ColorBroken","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":177,"pos":[-1824,-64],"params":["Inherit","False","151","ColorDamaged","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":163,"pos":[-1792,-512],"params":["Inherit","False","152","ColorBroken","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":162,"pos":[-1824,-448],"params":["Inherit","False","151","ColorDamaged","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":212,"pos":[-1600,1200],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":213,"pos":[-1584,784],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":214,"pos":[-1616,384],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":215,"pos":[-1632,0],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":216,"pos":[-1632,-384],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":25,"pos":[2304,-16],"params":["Inherit","True","Step Antialiasing","-1","","1","2a825e80dfb3290468194f83380797bd","0","2","1","FLOAT","0","False","2","FLOAT","1.5","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ClampOpNode, AmplifyShaderEditor","id":16,"pos":[2288,-656],"params":["Inherit","True","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ClampOpNode, AmplifyShaderEditor","id":17,"pos":[2288,-448],"params":["Inherit","True","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":22,"pos":[2672,-240],"params":["Inherit","True","Mask3","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":38,"pos":[2672,768],"params":["Inherit","True","Mask5","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":42,"pos":[2672,560],"params":["Inherit","True","Mask4","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":130,"pos":[-2688,-16],"params":["Inherit","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":172,"pos":[-1584,-512],"params":["Inherit","True","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":161,"pos":[-1792,-576],"params":["Inherit","False","150","ColorFull","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":187,"pos":[-1552,656],"params":["Inherit","True","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":193,"pos":[-1552,1056],"params":["Inherit","True","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":197,"pos":[-1760,992],"params":["Inherit","False","150","ColorFull","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":181,"pos":[-1568,256],"params":["Inherit","True","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":179,"pos":[-1792,-192],"params":["Inherit","False","150","ColorFull","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":217,"pos":[-1392,-224],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":185,"pos":[-1776,192],"params":["Inherit","False","150","ColorFull","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":175,"pos":[-1584,-128],"params":["Inherit","True","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":218,"pos":[-1376,176],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":219,"pos":[-1712,912],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":199,"pos":[-1712,-656],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":26,"pos":[2496,-16],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":20,"pos":[2672,-656],"params":["Inherit","True","Mask1","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":191,"pos":[-1760,592],"params":["Inherit","False","150","ColorFull","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":21,"pos":[2672,-448],"params":["Inherit","True","Mask2","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":173,"pos":[-1328,-608],"params":["Inherit","True","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":153,"pos":[-1280,-672],"params":["Inherit","False","20","Mask1","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":196,"pos":[-1312,960],"params":["Inherit","True","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":157,"pos":[-1264,896],"params":["Inherit","False","38","Mask5","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":190,"pos":[-1312,560],"params":["Inherit","True","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":156,"pos":[-1264,496],"params":["Inherit","False","42","Mask4","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":155,"pos":[-1264,96],"params":["Inherit","False","22","Mask3","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":184,"pos":[-1312,160],"params":["Inherit","True","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":178,"pos":[-1328,-224],"params":["Inherit","True","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":154,"pos":[-1280,-288],"params":["Inherit","False","21","Mask2","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":27,"pos":[2672,-16],"params":["Inherit","True","Mask0","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":158,"pos":[-1040,-672],"params":["Inherit","True","2","2","0","FLOAT","0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":192,"pos":[-1040,496],"params":["Inherit","True","2","2","0","FLOAT","0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":198,"pos":[-1040,896],"params":["Inherit","True","2","2","0","FLOAT","0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":186,"pos":[-1040,96],"params":["Inherit","True","2","2","0","FLOAT","0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":180,"pos":[-1040,-288],"params":["Inherit","True","2","2","0","FLOAT","0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":220,"pos":[-512,432],"params":["Inherit","False","27","Mask0","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":210,"pos":[-384,48],"params":["Inherit","True","6","6","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT3","0,0,0","False","3","FLOAT3","0,0,0","False","4","FLOAT3","0,0,0","False","5","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":221,"pos":[-176,48],"params":["Inherit","False","TotalColor","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":223,"pos":[-448,-1360],"params":["Inherit","True","221","TotalColor","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":258,"pos":[-173.6477,-1112.742],"params":["Inherit","False","Constant","_Float1","Float 1","6","0","Create","True","0","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.BreakToComponentsNode, AmplifyShaderEditor","id":257,"pos":[-168,-1536],"params":["Inherit","False","FLOAT3","1","0","FLOAT3","0,0,0","False","16","FLOAT","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT","5","FLOAT","6","FLOAT","7","FLOAT","8","FLOAT","9","FLOAT","10","FLOAT","11","FLOAT","12","FLOAT","13","FLOAT","14","FLOAT","15"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":29,"pos":[2032,976],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":34,"pos":[2144,976],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ClampOpNode, AmplifyShaderEditor","id":35,"pos":[2288,976],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":40,"pos":[2448,288],"params":["Inherit","False","3","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":41,"pos":[2672,288],"params":["Inherit","True","TotalMask45","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":65,"pos":[2112,944],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":66,"pos":[1904,1008],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":67,"pos":[1904,1008],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":69,"pos":[1952,1152],"params":["Inherit","False","19","TotalMask123","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":70,"pos":[1984,1232],"params":["Inherit","False","41","TotalMask45","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":71,"pos":[2208,1168],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":72,"pos":[2672,1168],"params":["Inherit","True","TotalMasks","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":259,"pos":[32,-1536],"params":["Inherit","True","FLOAT4","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT4","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":256,"pos":[216,-1400],"params":["Float","False","True","-1","3","AmplifyShaderEditor.MaterialInspector","0","12","HPShader","5056123faa0c79b47ab6ad7e8bf059a4","True","Default","0","0","Default","2","False","True","3","1","False","","10","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","2","False","","False","True","True","True","True","True","0","True","_ColorMask","False","False","False","False","False","False","False","True","True","0","True","_Stencil","255","True","_StencilReadMask","255","True","_StencilWriteMask","0","True","_StencilComp","0","True","_StencilOp","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","2","False","","True","0","True","unity_GUIZTestMode","False","False","True","5","Queue=Transparent=Queue=0","IgnoreProjector=True","RenderType=Transparent=RenderType","PreviewType=Plane","CanUseSpriteAtlas=True","False","False","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","3","False","0","","0","0","Standard","0","0","1","True","False","","False","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":146,"pos":[-3024,1584],"params":["Inherit","False","407.7892","100","Comment","0","Lowest HP","1,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":145,"pos":[-2976,-752],"params":["Inherit","False","266.5899","100","Comment","0","Highest HP","0,1,0.2126374,1","0","0"]}
{"wire":[224,0,4,0]}
{"wire":[241,0,242,0]}
{"wire":[241,2,243,0]}
{"wire":[113,0,224,0]}
{"wire":[14,0,16,0]}
{"wire":[14,1,17,0]}
{"wire":[14,2,18,0]}
{"wire":[246,0,243,0]}
{"wire":[2,1,241,0]}
{"wire":[49,0,2,1]}
{"wire":[54,0,2,2]}
{"wire":[55,0,2,3]}
{"wire":[61,0,1,3]}
{"wire":[62,0,1,2]}
{"wire":[63,0,1,1]}
{"wire":[125,0,113,0]}
{"wire":[122,0,113,0]}
{"wire":[119,0,113,0]}
{"wire":[114,0,113,0]}
{"wire":[141,0,224,0]}
{"wire":[19,0,14,0]}
{"wire":[245,0,242,0]}
{"wire":[245,2,246,0]}
{"wire":[10,0,2,1]}
{"wire":[10,1,2,3]}
{"wire":[9,0,244,1]}
{"wire":[9,1,244,2]}
{"wire":[48,0,49,0]}
{"wire":[52,0,2,2]}
{"wire":[28,0,1,1]}
{"wire":[28,1,1,3]}
{"wire":[30,0,62,0]}
{"wire":[30,1,61,0]}
{"wire":[60,0,63,0]}
{"wire":[64,0,1,2]}
{"wire":[137,0,113,0]}
{"wire":[134,0,113,0]}
{"wire":[128,0,113,0]}
{"wire":[123,0,125,0]}
{"wire":[120,0,122,0]}
{"wire":[140,0,113,0]}
{"wire":[13,0,2,1]}
{"wire":[13,1,2,2]}
{"wire":[13,2,2,3]}
{"wire":[115,0,114,0]}
{"wire":[117,0,119,0]}
{"wire":[142,0,141,0]}
{"wire":[7,0,54,0]}
{"wire":[7,1,55,0]}
{"wire":[244,1,245,0]}
{"wire":[11,0,52,0]}
{"wire":[11,1,10,0]}
{"wire":[12,0,244,3]}
{"wire":[12,1,9,0]}
{"wire":[32,0,60,0]}
{"wire":[32,1,30,0]}
{"wire":[33,0,64,0]}
{"wire":[33,1,28,0]}
{"wire":[152,0,149,5]}
{"wire":[151,0,148,5]}
{"wire":[135,0,137,0]}
{"wire":[132,0,134,0]}
{"wire":[131,0,113,0]}
{"wire":[126,0,128,0]}
{"wire":[124,0,123,0]}
{"wire":[121,0,120,0]}
{"wire":[118,0,117,0]}
{"wire":[116,0,115,0]}
{"wire":[138,0,140,0]}
{"wire":[208,0,142,0]}
{"wire":[23,0,13,0]}
{"wire":[23,1,24,0]}
{"wire":[8,0,48,0]}
{"wire":[8,1,7,0]}
{"wire":[18,0,12,0]}
{"wire":[36,0,33,0]}
{"wire":[37,0,32,0]}
{"wire":[150,0,147,5]}
{"wire":[139,0,138,0]}
{"wire":[136,0,135,0]}
{"wire":[133,0,132,0]}
{"wire":[129,0,131,0]}
{"wire":[127,0,126,0]}
{"wire":[212,0,208,0]}
{"wire":[213,0,116,0]}
{"wire":[214,0,118,0]}
{"wire":[215,0,121,0]}
{"wire":[216,0,124,0]}
{"wire":[25,1,23,0]}
{"wire":[16,0,8,0]}
{"wire":[17,0,11,0]}
{"wire":[22,0,18,0]}
{"wire":[38,0,36,0]}
{"wire":[42,0,37,0]}
{"wire":[130,0,129,0]}
{"wire":[172,0,163,0]}
{"wire":[172,1,162,0]}
{"wire":[172,2,216,0]}
{"wire":[187,0,188,0]}
{"wire":[187,1,189,0]}
{"wire":[187,2,213,0]}
{"wire":[193,0,194,0]}
{"wire":[193,1,195,0]}
{"wire":[193,2,212,0]}
{"wire":[181,0,182,0]}
{"wire":[181,1,183,0]}
{"wire":[181,2,214,0]}
{"wire":[217,0,136,0]}
{"wire":[175,0,176,0]}
{"wire":[175,1,177,0]}
{"wire":[175,2,215,0]}
{"wire":[218,0,133,0]}
{"wire":[219,0,127,0]}
{"wire":[199,0,139,0]}
{"wire":[26,0,25,0]}
{"wire":[20,0,16,0]}
{"wire":[21,0,17,0]}
{"wire":[173,0,172,0]}
{"wire":[173,1,161,0]}
{"wire":[173,2,199,0]}
{"wire":[196,0,193,0]}
{"wire":[196,1,197,0]}
{"wire":[196,2,219,0]}
{"wire":[190,0,187,0]}
{"wire":[190,1,191,0]}
{"wire":[190,2,130,0]}
{"wire":[184,0,181,0]}
{"wire":[184,1,185,0]}
{"wire":[184,2,218,0]}
{"wire":[178,0,175,0]}
{"wire":[178,1,179,0]}
{"wire":[178,2,217,0]}
{"wire":[27,0,26,0]}
{"wire":[158,0,153,0]}
{"wire":[158,1,173,0]}
{"wire":[192,0,156,0]}
{"wire":[192,1,190,0]}
{"wire":[198,0,157,0]}
{"wire":[198,1,196,0]}
{"wire":[186,0,155,0]}
{"wire":[186,1,184,0]}
{"wire":[180,0,154,0]}
{"wire":[180,1,178,0]}
{"wire":[210,0,158,0]}
{"wire":[210,1,180,0]}
{"wire":[210,2,186,0]}
{"wire":[210,3,192,0]}
{"wire":[210,4,198,0]}
{"wire":[210,5,220,0]}
{"wire":[221,0,210,0]}
{"wire":[257,0,223,0]}
{"wire":[29,0,66,0]}
{"wire":[29,1,67,0]}
{"wire":[34,0,65,0]}
{"wire":[34,1,29,0]}
{"wire":[35,0,34,0]}
{"wire":[40,0,37,0]}
{"wire":[40,1,36,0]}
{"wire":[40,2,35,0]}
{"wire":[41,0,40,0]}
{"wire":[65,0,1,3]}
{"wire":[66,0,1,1]}
{"wire":[67,0,1,2]}
{"wire":[71,0,69,0]}
{"wire":[71,1,70,0]}
{"wire":[72,0,71,0]}
{"wire":[259,0,257,0]}
{"wire":[259,1,257,1]}
{"wire":[259,2,257,2]}
{"wire":[259,3,258,0]}
{"wire":[256,0,259,0]}
ASEEND*/
//CHKSM=E99E5DCC0AC71A6B96ECBC57A1E6AB7269813033