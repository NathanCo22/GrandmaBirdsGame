// Made with Amplify Shader Editor v1.9.9.10
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "AmplifyShaderPack/UI SpriteFX 3"
{
	Properties
	{
		[PerRendererData] _MainTex ("Sprite Texture", 2D) = "white" {}
		_Color ("Tint", Color) = (1,1,1,1)
		[MaterialToggle] PixelSnap ("Pixel snap", Float) = 0
		[PerRendererData] _AlphaTex ("External Alpha", 2D) = "white" {}
		_Fire( "Fire", 2D ) = "black" {}
		[NoScaleOffset] _BlendFireMask( "Blend Fire Mask", 2D ) = "white" {}
		[NoScaleOffset][Normal] _DistortionNormalMap( "Distortion Normal Map", 2D ) = "bump" {}
		_DistortAmount( "Distort Amount", Range( 0, 1 ) ) = 0
		[NoScaleOffset] _MainFX( "Main FX", 2D ) = "white" {}
		[NoScaleOffset] _EnergyFlow( "Energy Flow", 2D ) = "white" {}
		[NoScaleOffset] _Flow( "Flow", 2D ) = "white" {}
		[NoScaleOffset] _FlowDirection( "Flow Direction", 2D ) = "white" {}
		[NoScaleOffset] _Rotation( "Rotation", 2D ) = "black" {}
		[NoScaleOffset] _RotationMask( "Rotation Mask", 2D ) = "black" {}
		_RotationPosScale( "Rotation Pos Scale", Vector ) = ( 0, 0, 1, 1 )

	}

	SubShader
	{
		LOD 0

		Tags { "Queue"="Transparent" "IgnoreProjector"="True" "RenderType"="Transparent" "PreviewType"="Plane" "CanUseSpriteAtlas"="True" }

		Cull Off
		Lighting Off
		ZWrite Off
		Blend One OneMinusSrcAlpha

		
		Pass
		{
		CGPROGRAM
			#define ASE_VERSION 19910

			#ifndef UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX
			#define UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input)
			#endif
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			#pragma multi_compile _ PIXELSNAP_ON
			#pragma multi_compile _ ETC1_EXTERNAL_ALPHA
			#include "UnityCG.cginc"
			#include "UnityShaderVariables.cginc"
			#include "UnityStandardUtils.cginc"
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
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
				
			};

			uniform fixed4 _Color;
			uniform float _EnableExternalAlpha;
			uniform sampler2D _MainTex;
			uniform sampler2D _AlphaTex;
			uniform sampler2D _Flow;
			uniform sampler2D _FlowDirection;
			uniform float4 _FlowDirection_ST;
			uniform float4 _MainTex_ST;
			uniform sampler2D _Fire;
			uniform sampler2D _DistortionNormalMap;
			uniform float4 _Fire_ST;
			uniform float _DistortAmount;
			uniform sampler2D _BlendFireMask;
			uniform sampler2D _MainFX;
			uniform sampler2D _EnergyFlow;
			uniform float4 _EnergyFlow_ST;
			uniform sampler2D _Rotation;
			uniform float4 _RotationPosScale;
			uniform sampler2D _RotationMask;


			v2f vert( appdata_t IN  )
			{
				v2f OUT;
				UNITY_SETUP_INSTANCE_ID(IN);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(OUT);
				UNITY_TRANSFER_INSTANCE_ID(IN, OUT);
				

				IN.vertex.xyz +=  float3(0,0,0) ;
				OUT.vertex = UnityObjectToClipPos(IN.vertex);
				OUT.texcoord = IN.texcoord;
				OUT.color = IN.color * _Color;
				#ifdef PIXELSNAP_ON
				OUT.vertex = UnityPixelSnap (OUT.vertex);
				#endif

				return OUT;
			}

			fixed4 SampleSpriteTexture (float2 uv)
			{
				fixed4 color = tex2D (_MainTex, uv);

#if ETC1_EXTERNAL_ALPHA
				// get the color from an external texture (usecase: Alpha support for ETC1 on android)
				fixed4 alpha = tex2D (_AlphaTex, uv);
				color.a = lerp (color.a, alpha.r, _EnableExternalAlpha);
#endif //ETC1_EXTERNAL_ALPHA

				return color;
			}

			fixed4 frag(v2f IN  ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID( IN );
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( IN );

				float2 uv_FlowDirection = IN.texcoord.xy * _FlowDirection_ST.xy + _FlowDirection_ST.zw;
				float4 tex2DNode14_g583 = tex2D( _FlowDirection, uv_FlowDirection );
				float2 appendResult20_g583 = (float2(tex2DNode14_g583.r , tex2DNode14_g583.g));
				float TimeVar197_g583 = _SinTime.w;
				float2 temp_cast_0 = (TimeVar197_g583).xx;
				float2 temp_output_18_0_g583 = ( appendResult20_g583 - temp_cast_0 );
				float4 tex2DNode72_g583 = tex2D( _Flow, temp_output_18_0_g583 );
				float4 _FlowTint = float4(0,0.213793,1,1);
				float2 uv_MainTex = IN.texcoord.xy * _MainTex_ST.xy + _MainTex_ST.zw;
				float4 temp_output_192_0_g582 = ( tex2D( _MainTex, uv_MainTex ) * _Color );
				float2 uv_Fire = IN.texcoord.xy * _Fire_ST.xy + _Fire_ST.zw;
				float2 MainUvs222_g582 = uv_Fire;
				float4 tex2DNode65_g582 = tex2D( _DistortionNormalMap, MainUvs222_g582 );
				float4 appendResult82_g582 = (float4(0.0 , tex2DNode65_g582.g , 0.0 , tex2DNode65_g582.r));
				float2 temp_output_84_0_g582 = (UnpackScaleNormal( appendResult82_g582, _DistortAmount )).xy;
				float2 panner179_g582 = ( 1.0 * _Time.y * float2( 0,-0.1 ) + MainUvs222_g582);
				float2 temp_output_71_0_g582 = ( temp_output_84_0_g582 + panner179_g582 );
				float4 tex2DNode96_g582 = tex2D( _Fire, temp_output_71_0_g582 );
				float2 uv_BlendFireMask232_g582 = IN.texcoord.xy;
				float4 temp_output_192_0_g583 = ( temp_output_192_0_g582 + ( ( tex2DNode96_g582 * tex2DNode96_g582.a * tex2D( _BlendFireMask, uv_BlendFireMask232_g582 ).g ) * (temp_output_192_0_g582).a ) );
				float4 temp_output_192_0_g585 = ( ( ( tex2DNode72_g583 * tex2DNode14_g583.a ) * _FlowTint ) + temp_output_192_0_g583 );
				float2 uv_EnergyFlow = IN.texcoord.xy * _EnergyFlow_ST.xy + _EnergyFlow_ST.zw;
				float4 tex2DNode14_g585 = tex2D( _EnergyFlow, uv_EnergyFlow );
				float2 appendResult20_g585 = (float2(tex2DNode14_g585.r , tex2DNode14_g585.g));
				float2 appendResult753 = (float2(_SinTime.y , _SinTime.x));
				float2 temp_output_18_0_g585 = ( appendResult20_g585 - appendResult753 );
				float4 tex2DNode72_g585 = tex2D( _MainFX, temp_output_18_0_g585 );
				float4 temp_output_192_0_g586 = ( temp_output_192_0_g585 + ( ( ( tex2DNode72_g585 * tex2DNode14_g585.a ) * _FlowTint ) * (temp_output_192_0_g585).a ) );
				float4 temp_output_57_0_g586 = _RotationPosScale;
				float2 temp_output_2_0_g586 = (temp_output_57_0_g586).zw;
				float2 temp_cast_1 = (1.0).xx;
				float2 temp_output_13_0_g586 = ( ( ( IN.texcoord.xy + (temp_output_57_0_g586).xy ) * temp_output_2_0_g586 ) + -( ( temp_output_2_0_g586 - temp_cast_1 ) * 0.5 ) );
				float TimeVar197_g586 = _Time.y;
				float cos17_g586 = cos( TimeVar197_g586 );
				float sin17_g586 = sin( TimeVar197_g586 );
				float2 rotator17_g586 = mul( temp_output_13_0_g586 - float2( 0.5,0.5 ) , float2x2( cos17_g586 , -sin17_g586 , sin17_g586 , cos17_g586 )) + float2( 0.5,0.5 );
				float4 tex2DNode97_g586 = tex2D( _Rotation, rotator17_g586 );
				float temp_output_115_0_g586 = step( ( (temp_output_13_0_g586).y + -0.5 ) , 0.0 );
				float lerpResult125_g586 = lerp( 1.0 , tex2D( _RotationMask, IN.texcoord.xy ).g , ( 1.0 - temp_output_115_0_g586 ));
				
				fixed4 c = ( temp_output_192_0_g586 + ( ( ( tex2DNode97_g586 * lerpResult125_g586 * tex2DNode97_g586.a ) * float4( 0, 0.3379312, 1, 1 ) ) * (temp_output_192_0_g586).a ) );
				c.rgb *= c.a;
				return c;
			}
		ENDCG
		}
	}
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
	
	Fallback Off
}
/*ASEBEGIN
Version=19910
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":534,"pos":[-6118.536,-986.7712],"params":["Inherit","False","849.0742","480.2428","Comment","4","529","476","528","477","Base Sprite","1,1,1,1","0","0"]}
{"type":"AmplifyShaderEditor.TemplateShaderPropertyNode, AmplifyShaderEditor","id":477,"pos":[-6091.057,-930.9922],"params":["Inherit","True","0","0","_MainTex","Shader","False","0","5","SAMPLER2D","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":109,"pos":[-4869.938,-992],"params":["Inherit","False","1023.074","537.6009","Comment","5","509","68","69","554","725","Layer 1 - Fire Distortion","1,1,1,1","0","0"]}
{"type":"AmplifyShaderEditor.TemplateShaderPropertyNode, AmplifyShaderEditor","id":476,"pos":[-5723.057,-706.9918],"params":["Inherit","False","0","0","_Color","Shader","False","0","5","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":528,"pos":[-5835.057,-930.9922],"params":["Inherit","True","Property","_TextureSample4","Texture Sample 4","26","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":773,"pos":[-2208,-976],"params":["Inherit","False","1125.491","577.4147","Comment","6","753","741","731","774","770","730","Layer 3 - Energy Field","1,1,1,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":110,"pos":[-3593.306,-984.7995],"params":["Inherit","False","1151.387","530.2474","Comment","5","74","72","73","768","775","Layer 2 - Flow","1,1,1,1","0","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":529,"pos":[-5466.464,-931.1265],"params":["Inherit","False","2","2","0","COLOR","0,0,0,0","False","1","COLOR","0,0,0,0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":725,"pos":[-4255.756,-674.6586],"params":["Float","True","Property","_BlendFireMask","Blend Fire Mask","8","1","[NoScaleOffset]","Create","True","0","0","0","False","0","False","","None","fbda8092d7b84f87be3259ec87d72dd1","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":509,"pos":[-4805.938,-864],"params":["Float","True","Property","_Fire","Fire","7","0","Create","True","0","0","0","False","0","False","","None","cd37cd05e6714e409187f7beed787a38","False","black","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":68,"pos":[-4805.938,-672],"params":["Float","True","Property","_DistortionNormalMap","Distortion Normal Map","9","2","[NoScaleOffset]","[Normal]","Create","True","0","0","0","False","0","False","","None","e901190044a54e7186ca567492f42131","True","bump","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.Vector2Node, AmplifyShaderEditor","id":554,"pos":[-4565.938,-800],"params":["Float","False","Constant","_Vector0","Vector 0","27","0","Create","True","0","0","0","False","0","False","Object","-1","","0,-0.1","0,0","0","3","FLOAT2","0","FLOAT","1","FLOAT","2"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":69,"pos":[-4581.938,-592],"params":["Float","False","Property","_DistortAmount","Distort Amount","10","0","Create","True","0","0","0","False","0","False","Object","-1","","0","0.15","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":73,"pos":[-3552,-672],"params":["Float","True","Property","_FlowDirection","Flow Direction","14","1","[NoScaleOffset]","Create","True","0","0","0","False","0","False","","None","90554b1a3d969c14786e293bc5de509c","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":72,"pos":[-3552,-864],"params":["Float","True","Property","_Flow","Flow","13","1","[NoScaleOffset]","Create","True","0","0","0","False","0","False","","None","23812407c8521394694a4b92bd2e6b27","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.SinTimeNode, AmplifyShaderEditor","id":775,"pos":[-3212.686,-646.0574],"params":["Inherit","False","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":74,"pos":[-2992,-688],"params":["Float","False","Constant","_FlowTint","Flow Tint","11","0","Create","True","0","0","0","False","0","False","Object","-1","","0,0.213793,1,1","0,0,0,0","False","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SinTimeNode, AmplifyShaderEditor","id":741,"pos":[-1856,-608],"params":["Inherit","False","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":767,"pos":[-4149.94,-928],"params":["Inherit","False","UI-Sprite Effect Layer","0","","582","789bf62641c5cfe4ab7126850acc22b8","18,74,0,204,0,191,0,225,0,242,0,237,0,249,0,186,0,177,1,182,0,229,1,92,1,98,1,234,0,126,0,129,0,130,0,31,2","18","192","COLOR","1,1,1,1","False","39","COLOR","1,1,1,1","False","37","SAMPLER2D","","False","218","FLOAT2","0,0","False","239","FLOAT2","0,0","False","181","FLOAT2","0,0","False","75","SAMPLER2D","","False","80","FLOAT","1","False","183","FLOAT2","0,0","False","188","SAMPLER2D","","False","33","SAMPLER2D","","False","248","FLOAT2","0,0","False","233","SAMPLER2D","","False","101","SAMPLER2D","","False","57","FLOAT4","0,0,0,0","False","40","FLOAT","0","False","231","FLOAT","1","False","30","FLOAT","1","False","2","COLOR","0","FLOAT2","172"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":105,"pos":[-736,-992],"params":["Inherit","False","1106.464","555.6915","Comment","5","59","60","56","81","769","Layer 4 - Rotation Effect","1,1,1,1","0","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":774,"pos":[-1872,-704],"params":["Inherit","False","1","0","COLOR","0,0,0,0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":731,"pos":[-2160,-624],"params":["Float","True","Property","_EnergyFlow","Energy Flow","12","1","[NoScaleOffset]","Create","True","0","0","0","False","0","False","","None","09864a545cba1364687e7d30cf867f68","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":768,"pos":[-2784,-928],"params":["Inherit","False","UI-Sprite Effect Layer","0","","583","789bf62641c5cfe4ab7126850acc22b8","18,74,1,204,1,191,1,225,0,242,0,237,0,249,0,186,0,177,0,182,0,229,0,92,1,98,1,234,0,126,0,129,0,130,0,31,1","18","192","COLOR","1,1,1,1","False","39","COLOR","1,1,1,1","False","37","SAMPLER2D","","False","218","FLOAT2","0,0","False","239","FLOAT2","0,0","False","181","FLOAT2","0,0","False","75","SAMPLER2D","","False","80","FLOAT","1","False","183","FLOAT2","0,0","False","188","SAMPLER2D","","False","33","SAMPLER2D","","False","248","FLOAT2","0,0","False","233","SAMPLER2D","","False","101","SAMPLER2D","","False","57","FLOAT4","0,0,0,0","False","40","FLOAT","0","False","231","FLOAT","1","False","30","FLOAT","1","False","2","COLOR","0","FLOAT2","172"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":753,"pos":[-1680,-608],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":730,"pos":[-2160,-864],"params":["Float","True","Property","_MainFX","Main FX","11","1","[NoScaleOffset]","Create","True","0","0","0","False","0","False","","None","5f18511402154bf18ca40b7406ed597e","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":56,"pos":[-672,-672],"params":["Float","True","Property","_Rotation","Rotation","15","1","[NoScaleOffset]","Create","True","0","0","0","False","0","False","","None","2d68d658f4789a241a173ed536f6340e","False","black","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":81,"pos":[-672,-848],"params":["Float","False","Constant","_RotationTint","Rotation Tint","11","0","Create","True","0","0","0","False","0","False","Object","-1","","0,0.3379312,1,1","0,0,0,0","False","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":59,"pos":[-192,-672],"params":["Float","False","Property","_RotationPosScale","Rotation Pos Scale","17","0","Create","True","0","0","0","False","0","False","Object","-1","","0,0,1,1","0,0,0.92,3.52","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":60,"pos":[-432,-672],"params":["Float","True","Property","_RotationMask","Rotation Mask","16","1","[NoScaleOffset]","Create","True","0","0","0","False","0","False","","None","fbda8092d7b84f87be3259ec87d72dd1","False","black","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":770,"pos":[-1392,-928],"params":["Inherit","False","UI-Sprite Effect Layer","0","","585","789bf62641c5cfe4ab7126850acc22b8","18,74,1,204,1,191,1,225,0,242,0,237,0,249,1,186,0,177,0,182,0,229,0,92,1,98,1,234,0,126,0,129,0,130,0,31,2","18","192","COLOR","1,1,1,1","False","39","COLOR","1,1,1,1","False","37","SAMPLER2D","","False","218","FLOAT2","0,0","False","239","FLOAT2","0,0","False","181","FLOAT2","0,0","False","75","SAMPLER2D","","False","80","FLOAT","1","False","183","FLOAT2","0,0","False","188","SAMPLER2D","","False","33","SAMPLER2D","","False","248","FLOAT2","0,0","False","233","SAMPLER2D","","False","101","SAMPLER2D","","False","57","FLOAT4","0,0,0,0","False","40","FLOAT","0","False","231","FLOAT","1","False","30","FLOAT","1","False","2","COLOR","0","FLOAT2","172"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":769,"pos":[96,-928],"params":["Inherit","False","UI-Sprite Effect Layer","0","","586","789bf62641c5cfe4ab7126850acc22b8","18,74,2,204,2,191,1,225,0,242,0,237,0,249,0,186,0,177,0,182,0,229,0,92,1,98,1,234,0,126,0,129,1,130,1,31,2","18","192","COLOR","1,1,1,1","False","39","COLOR","1,1,1,1","False","37","SAMPLER2D","","False","218","FLOAT2","0,0","False","239","FLOAT2","0,0","False","181","FLOAT2","0,0","False","75","SAMPLER2D","","False","80","FLOAT","1","False","183","FLOAT2","0,0","False","188","SAMPLER2D","","False","33","SAMPLER2D","","False","248","FLOAT2","0,0","False","233","SAMPLER2D","","False","101","SAMPLER2D","","False","57","FLOAT4","0,0,0,0","False","40","FLOAT","0","False","231","FLOAT","1","False","30","FLOAT","1","False","2","COLOR","0","FLOAT2","172"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":728,"pos":[720,-928],"params":["Float","False","True","-1","2","AmplifyShaderEditor.MaterialInspector","0","1","AmplifyShaderPack/UI SpriteFX 3","0f8ba0101102bb14ebf021ddadce9b49","True","SubShader 0 Pass 0","0","0","","2","False","True","3","1","False","","10","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","2","False","","False","False","False","False","False","False","False","False","False","False","False","True","2","False","","False","False","False","True","5","Queue=Transparent=Queue=0","IgnoreProjector=True","RenderType=Transparent=RenderType","PreviewType=Plane","CanUseSpriteAtlas=True","False","False","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","3","False","0","","0","0","Standard","0","0","1","True","False","","False","0"]}
{"wire":[528,0,477,0]}
{"wire":[529,0,528,0]}
{"wire":[529,1,476,0]}
{"wire":[767,192,529,0]}
{"wire":[767,37,509,0]}
{"wire":[767,181,554,0]}
{"wire":[767,75,68,0]}
{"wire":[767,80,69,0]}
{"wire":[767,233,725,0]}
{"wire":[774,0,74,0]}
{"wire":[768,192,767,0]}
{"wire":[768,39,74,0]}
{"wire":[768,37,72,0]}
{"wire":[768,33,73,0]}
{"wire":[768,40,775,4]}
{"wire":[753,0,741,2]}
{"wire":[753,1,741,1]}
{"wire":[770,192,768,0]}
{"wire":[770,39,774,0]}
{"wire":[770,37,730,0]}
{"wire":[770,33,731,0]}
{"wire":[770,248,753,0]}
{"wire":[769,192,770,0]}
{"wire":[769,39,81,0]}
{"wire":[769,37,56,0]}
{"wire":[769,101,60,0]}
{"wire":[769,57,59,0]}
{"wire":[728,0,769,0]}
ASEEND*/
//CHKSM=197F05A15AB8177D6C98E816CBACE905734EE079