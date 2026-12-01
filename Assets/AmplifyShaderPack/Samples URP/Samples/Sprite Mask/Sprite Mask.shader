// Made with Amplify Shader Editor v1.9.9.10
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "AmplifyShaderPack/Sprite Mask"
{
	Properties
	{
		[PerRendererData] _MainTex ("Sprite Texture", 2D) = "white" {}
		_Color ("Tint", Color) = (1,1,1,1)
		[MaterialToggle] PixelSnap ("Pixel snap", Float) = 0
		[PerRendererData] _AlphaTex ("External Alpha", 2D) = "white" {}
		_TextureSample2( "Texture Sample 2", 2D ) = "white" {}
		_Mask( "Mask", 2D ) = "white" {}
		_ScreenTiling( "ScreenTiling", Float ) = 0
		_CustomUVS( "CustomUVS", Vector ) = ( 0, 0, 0, 0 )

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
			#define ASE_NEEDS_VERT_POSITION
			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_COLOR
			#pragma multi_compile_local __ _KEYWORD0_ON


			struct appdata_t
			{
				float4 vertex   : POSITION;
				float4 color    : COLOR;
				float2 texcoord : TEXCOORD0;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				float3 ase_normal : NORMAL;
				float4 ase_tangent : TANGENT;
			};

			struct v2f
			{
				float4 vertex   : SV_POSITION;
				fixed4 color    : COLOR;
				float2 texcoord  : TEXCOORD0;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
				float4 ase_texcoord1 : TEXCOORD1;
			};

			uniform fixed4 _Color;
			uniform float _EnableExternalAlpha;
			uniform sampler2D _MainTex;
			uniform sampler2D _AlphaTex;
			uniform float4 _MainTex_ST;
			uniform sampler2D _TextureSample2;
			uniform float _ScreenTiling;
			uniform sampler2D _Mask;
			uniform float4 _CustomUVS;
			uniform float4 _AlphaTex_ST;


			v2f vert( appdata_t IN  )
			{
				v2f OUT;
				UNITY_SETUP_INSTANCE_ID(IN);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(OUT);
				UNITY_TRANSFER_INSTANCE_ID(IN, OUT);
				//Calculate new billboard vertex position and normal;
				float3 upCamVec = float3( 0, 1, 0 );
				float3 forwardCamVec = -normalize ( UNITY_MATRIX_V._m20_m21_m22 );
				float3 rightCamVec = normalize( UNITY_MATRIX_V._m00_m01_m02 );
				float4x4 rotationCamMatrix = float4x4( rightCamVec, 0, upCamVec, 0, forwardCamVec, 0, 0, 0, 0, 1 );
				IN.ase_normal = normalize( mul( float4( IN.ase_normal , 0 ), rotationCamMatrix )).xyz;
				IN.ase_tangent.xyz = normalize( mul( float4( IN.ase_tangent.xyz , 0 ), rotationCamMatrix )).xyz;
				//This unfortunately must be made to take non-uniform scaling into account;
				//Transform to world coords, apply rotation and transform back to local;
				IN.vertex = mul( IN.vertex , unity_ObjectToWorld );
				IN.vertex = mul( IN.vertex , rotationCamMatrix );
				IN.vertex = mul( IN.vertex , unity_WorldToObject );
				float4 ase_positionCS = UnityObjectToClipPos( IN.vertex );
				float4 screenPos = ComputeScreenPos( ase_positionCS );
				OUT.ase_texcoord1 = screenPos;
				

				IN.vertex.xyz += 0;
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

				float2 uv_MainTex = IN.texcoord.xy * _MainTex_ST.xy + _MainTex_ST.zw;
				float4 tex2DNode2 = tex2D( _MainTex, uv_MainTex );
				float4 screenPos = IN.ase_texcoord1;
				float4 ase_positionSSNorm = screenPos / screenPos.w;
				ase_positionSSNorm.z = ( UNITY_NEAR_CLIP_VALUE >= 0 ) ? ase_positionSSNorm.z : ase_positionSSNorm.z * 0.5 + 0.5;
				float2 texCoord48 = IN.texcoord.xy * float2( 1,1 ) + float2( 0,0 );
				float2 appendResult44 = (float2( (0.0 + ( texCoord48.x - _CustomUVS.x ) * ( 1.0 - 0.0 ) / ( _CustomUVS.z - _CustomUVS.x ) ) ,  (0.0 + ( texCoord48.y - _CustomUVS.y ) * ( 1.0 - 0.0 ) / ( _CustomUVS.w - _CustomUVS.y ) )));
				float4 lerpResult20 = lerp( tex2DNode2 , tex2D( _TextureSample2, ( (ase_positionSSNorm).xy * _ScreenTiling ) ) , tex2D( _Mask, appendResult44 ).r);
				float2 uv_AlphaTex = IN.texcoord.xy * _AlphaTex_ST.xy + _AlphaTex_ST.zw;
				#ifdef _KEYWORD0_ON
				float staticSwitch9 = tex2D( _AlphaTex, uv_AlphaTex ).a;
				#else
				float staticSwitch9 = tex2DNode2.a;
				#endif
				float4 appendResult6 = (float4((lerpResult20).rgb , staticSwitch9));
				float4 appendResult25 = (float4((( appendResult6 * IN.color * _Color )).xyz , tex2DNode2.a));
				
				fixed4 c = appendResult25;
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
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":51,"pos":[-1802.111,-1052.2],"params":["Inherit","False","1312.402","669.4019","","8","46","44","49","50","48","45","43","18","Remap UVs to match mask","1,1,1,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":52,"pos":[-1945.601,-207.0965],"params":["Inherit","False","917.006","381.7991","Comment","5","23","24","22","14","57","Fetch screen position","1,1,1,1","0","0"]}
{"type":"AmplifyShaderEditor.ScreenPosInputsNode, AmplifyShaderEditor","id":57,"pos":[-1920.197,-138.3137],"params":["Float","False","0","False","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":46,"pos":[-1676.612,-509.1988],"params":["Float","False","Constant","_Float2","Float 2","4","0","Create","True","0","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":43,"pos":[-1752.111,-833.0957],"params":["Float","False","Property","_CustomUVS","CustomUVS","3","0","Create","True","0","0","0","False","0","False","Object","-1","","0,0,0,0","0,0,0.5,1","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.TextureCoordinatesNode, AmplifyShaderEditor","id":48,"pos":[-1743.011,-994.7976],"params":["Inherit","False","0","-1","2","3","2","SAMPLER2D","","False","0","FLOAT2","1,1","False","1","FLOAT2","0,0","False","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":45,"pos":[-1677.01,-599.1984],"params":["Float","False","Constant","_Float1","Float 1","4","0","Create","True","0","0","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":55,"pos":[-913.1967,-138.2966],"params":["Inherit","False","974.797","704.4963","","7","1","3","2","4","20","9","5","Combine all textures","1,1,1,1","0","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":24,"pos":[-1886.606,59.7028],"params":["Float","False","Property","_ScreenTiling","ScreenTiling","2","0","Create","True","0","0","0","False","0","False","Object","-1","","0","10","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TFHCRemapNode, AmplifyShaderEditor","id":49,"pos":[-1382.61,-740.5983],"params":["Inherit","False","5","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","3","FLOAT","0","False","4","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TFHCRemapNode, AmplifyShaderEditor","id":50,"pos":[-1379.309,-1002.2],"params":["Inherit","False","5","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","3","FLOAT","0","False","4","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":22,"pos":[-1662,-121.097],"params":["Inherit","False","FLOAT2","0","1","2","3","1","0","FLOAT4","0,0,0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":44,"pos":[-1136.91,-801.4982],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":23,"pos":[-1503.903,-66.79694],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.TemplateShaderPropertyNode, AmplifyShaderEditor","id":1,"pos":[-863.1967,177.4005],"params":["Inherit","False","0","0","_MainTex","Shader","False","0","5","SAMPLER2D","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.TemplateShaderPropertyNode, AmplifyShaderEditor","id":3,"pos":[-832.8002,383.2996],"params":["Inherit","False","0","0","_AlphaTex","Shader","False","0","5","SAMPLER2D","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":18,"pos":[-924.6993,-700.197],"params":["Inherit","True","Property","_Mask","Mask","1","0","Create","True","0","0","0","False","0","False","","-1","None","cef710f3d13a49d89a56416bda8a9c61","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","1","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":14,"pos":[-1349.595,-56.79973],"params":["Inherit","True","Property","_TextureSample2","Texture Sample 2","0","0","Create","True","0","0","0","False","0","False","","-1","None","aab8de1052c54173b3d61e7f8b05aedf","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","1","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":2,"pos":[-670.201,96.29993],"params":["Inherit","True","Property","_TextureSample0","Texture Sample 0","0","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","1","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":20,"pos":[-308.7964,-88.29664],"params":["Inherit","False","3","0","COLOR","0,0,0,0","False","1","COLOR","0,0,0,0","False","2","FLOAT","0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":4,"pos":[-670.4998,336.1997],"params":["Inherit","True","Property","_TextureSample1","Texture Sample 1","0","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","1","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":54,"pos":[99.70008,-69.0003],"params":["Inherit","False","821.6934","608.0103","","7","12","6","13","26","25","53","56","Apply Tint","1,1,1,1","0","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":5,"pos":[-92.3997,-51.5002],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.StaticSwitch, AmplifyShaderEditor","id":9,"pos":[-181.0002,282.0994],"params":["Float","False","Property","_KEYWORD0_ON","Keyword 0","6","0","Create","False","0","0","0","False","0","False","","1","0","0","False","ETC1_EXTERNAL_ALPHA","Toggle","2","Key0","Key1","Create","True","True","All","9","1","FLOAT","0","False","0","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","4","FLOAT","0","False","5","FLOAT","0","False","6","FLOAT","0","False","7","FLOAT","0","False","8","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TemplateShaderPropertyNode, AmplifyShaderEditor","id":53,"pos":[154.463,297.8256],"params":["Inherit","False","0","0","_Color","Shader","False","0","5","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":6,"pos":[178.5,-19.0003],"params":["Inherit","False","FLOAT4","4","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT4","0"]}
{"type":"AmplifyShaderEditor.VertexColorNode, AmplifyShaderEditor","id":12,"pos":[128.6611,128.193],"params":["Inherit","False","0","5","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":13,"pos":[398.4996,6.999654],"params":["Inherit","False","3","3","0","FLOAT4","0,0,0,0","False","1","COLOR","0,0,0,0","False","2","COLOR","0,0,0,0","False","1","FLOAT4","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":26,"pos":[562.9934,10.30279],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","FLOAT4","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":25,"pos":[748.3942,40.50196],"params":["Inherit","False","FLOAT4","4","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT4","0"]}
{"type":"AmplifyShaderEditor.BillboardNode, AmplifyShaderEditor","id":56,"pos":[720,160],"params":["Inherit","False","Cylindrical","False","True","0","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":0,"pos":[960,48],"params":["Float","False","True","-1","2","AmplifyShaderEditor.MaterialInspector","0","1","AmplifyShaderPack/Sprite Mask","0f8ba0101102bb14ebf021ddadce9b49","True","SubShader 0 Pass 0","0","0","","2","False","True","3","1","False","","10","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","2","False","","False","False","False","False","False","False","False","False","False","False","False","True","2","False","","False","False","False","True","5","Queue=Transparent=Queue=0","IgnoreProjector=True","RenderType=Transparent=RenderType","PreviewType=Plane","CanUseSpriteAtlas=True","False","False","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","3","False","0","","0","0","Standard","0","0","1","True","False","","False","0"]}
{"wire":[49,0,48,1]}
{"wire":[49,1,43,1]}
{"wire":[49,2,43,3]}
{"wire":[49,3,45,0]}
{"wire":[49,4,46,0]}
{"wire":[50,0,48,2]}
{"wire":[50,1,43,2]}
{"wire":[50,2,43,4]}
{"wire":[50,3,45,0]}
{"wire":[50,4,46,0]}
{"wire":[22,0,57,0]}
{"wire":[44,0,49,0]}
{"wire":[44,1,50,0]}
{"wire":[23,0,22,0]}
{"wire":[23,1,24,0]}
{"wire":[18,1,44,0]}
{"wire":[14,1,23,0]}
{"wire":[2,0,1,0]}
{"wire":[20,0,2,0]}
{"wire":[20,1,14,0]}
{"wire":[20,2,18,1]}
{"wire":[4,0,3,0]}
{"wire":[5,0,20,0]}
{"wire":[9,1,2,4]}
{"wire":[9,0,4,4]}
{"wire":[6,0,5,0]}
{"wire":[6,3,9,0]}
{"wire":[13,0,6,0]}
{"wire":[13,1,12,0]}
{"wire":[13,2,53,0]}
{"wire":[26,0,13,0]}
{"wire":[25,0,26,0]}
{"wire":[25,3,2,4]}
{"wire":[0,0,25,0]}
{"wire":[0,1,56,0]}
ASEEND*/
//CHKSM=C805FE6E55E132E3B2BD8C9B3FDE74D4935546FC