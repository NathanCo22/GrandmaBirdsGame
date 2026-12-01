// Made with Amplify Shader Editor v1.9.9.10
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "AmplifyShaderPack/Vector Displacement Simple"
{
	Properties
	{
		[HideInInspector][Enum(Front,2,Back,1,Both,0)] _Cull( "Render Face", Int ) = 2
		[HideInInspector][Toggle][Space(10)] _AlphaClip( "Alpha Clipping", Float ) = 0
		[HideInInspector] _Cutoff( "Threshold", Range( 0, 1 ) ) = 0.5
		_AlphaRemapMin( "Alpha Remap Min", Range( 0, 1 ) ) = 0
		_AlphaRemapMax( "Alpha Remap Max", Range( 0, 1 ) ) = 1
		[Toggle] _UseShadowThreshold( "Use Shadow Threshold", Float ) = 0
		_AlphaCutoffShadow( "Shadow Threshold", Range( 0.01, 1 ) ) = 0.01
		[Toggle] _EnableClipGlancingAngle( "Enable Clip Glancing Angle", Float ) = 0
		[MainColor][Space(15)] _BaseColor( "Base Color", Color ) = ( 1, 1, 1, 1 )
		_Brightness( "Brightness", Range( 0, 2 ) ) = 1
		[SingleLineTexture][MainTexture][Space(15)] _BaseMap( "Base Map", 2D ) = "white" {}
		[Enum(UV0,0,UV1,1,UV2,2,UV3,3)] _UVBase( "UV Set", Float ) = 0
		_BaseMap_ST( "Main UVs", Vector ) = ( 1, 1, 0, 0 )
		[SingleLineTexture] _MetallicGlossMap( "Metallic Map", 2D ) = "white" {}
		_Metallic( "Metallic", Range( 0, 1 ) ) = 0
		[Enum(SpecularAlpha,0,AlbedoAlpha,1)][Space(10)] _Smoothnesstexturechannel( "Smoothness texture channel", Float ) = 0
		_Glossiness( "Smoothness", Range( 0, 1 ) ) = 0.75
		[SingleLineTexture][Space(10)] _OcclusionMap( "Occlusion Map", 2D ) = "white" {}
		_OcclusionStrength( "Occlusion Strength", Range( 0, 1 ) ) = 0
		[Space(10)] _SpecColor( "Specular Color", Color ) = ( 0.2, 0.2, 0.2, 0 )
		[SingleLineTexture] _SpecGlossMap( "Specular Map", 2D ) = "white" {}
		_SpecularStrength( "Specular Strength", Range( 0, 5 ) ) = 0.5
		[Enum(Flip,0,Mirror,1,None,2)][Space(10)] _DoubleSidedNormalMode( "Normal Mode", Float ) = 0
		[Normal][SingleLineTexture] _BumpMap( "Normal Map", 2D ) = "bump" {}
		_BumpScale( "Normal Scale", Float ) = 1
		[Toggle][Space(10)] _DETAIL_MULX2( "ENABLE DETAIL", Float ) = 0
		[SingleLineTexture] _DetailAlbedoMap( "Base Map", 2D ) = "linearGrey" {}
		[SingleLineTexture] _DetailMask( "Mask", 2D ) = "white" {}
		[Enum(UV0,0,UV1,1,UV2,2,UV3,3)] _UVDetail( "UV Set", Float ) = 0
		_DetailAlbedoMap_ST( "Detail UVs", Vector ) = ( 1, 1, 0, 0 )
		_DetailAlbedoMapScale( "Detail Scale", Range( 0, 2 ) ) = 0.25
		[Normal][SingleLineTexture] _DetailNormalMap( "Normal Map", 2D ) = "bump" {}
		_DetailNormalMapScale( "Normal Scale", Range( 0, 2 ) ) = 1
		[Header(VECTOR DISPLACEMENT)][SingleLineTexture] _VDMMap( "VDM Map", 2D ) = "white" {}
		_ExtrudeAmount( "Extrude Amount", Range( 0, 1 ) ) = 0.1
		_BaseColorVDM( "Base Color", Color ) = ( 0.9245283, 0.9245283, 0.9245283, 0 )
		[SingleLineTexture] _MainTexVDM( "Base Map", 2D ) = "white" {}
		_VDMUVs( "VDM UVs", Vector ) = ( 1, 1, 0, 0 )
		[Normal][SingleLineTexture] _BumpMapVDM( "Normal Map", 2D ) = "bump" {}
		_NormalStrengthVDM( "Normal Strength", Float ) = 0.95


		//_TransmissionShadow( "Transmission Shadow", Range( 0, 1 ) ) = 0.5
		//_TransStrength( "Trans Strength", Range( 0, 50 ) ) = 1
		//_TransNormal( "Trans Normal Distortion", Range( 0, 1 ) ) = 0.5
		//_TransScattering( "Trans Scattering", Range( 1, 50 ) ) = 2
		//_TransDirect( "Trans Direct", Range( 0, 1 ) ) = 0.9
		//_TransAmbient( "Trans Ambient", Range( 0, 1 ) ) = 0.1
		//_TransShadow( "Trans Shadow", Range( 0, 1 ) ) = 0.5

		//_TessPhongStrength( "Tess Phong Strength", Range( 0, 1 ) ) = 0.5
		_TessValue( "Max Tessellation", Range( 1, 32 ) ) = 16
		//_TessMin( "Tess Min Distance", Float ) = 10
		//_TessMax( "Tess Max Distance", Float ) = 25
		//_TessEdgeLength ( "Tess Edge length", Range( 2, 50 ) ) = 16
		//_TessMaxDisp( "Tess Max Displacement", Float ) = 25

		//_InstancedTerrainNormals("Instanced Terrain Normals", Float) = 1.0

		[ToggleOff(_SPECULARHIGHLIGHTS_OFF)] _SpecularHighlights("Specular Highlights", Float) = 1.0
		[ToggleOff] _EnvironmentReflections("Environment Reflections", Float) = 1.0
		[ToggleOff] _ScreenSpaceReflections("Screen Space Reflections", Float) = 1.0
		[ToggleOff] _ScreenSpaceReflectionsContributeTransparent("Screen Space Reflections Contribute Transparent", Float) = 1.0
		[HideInInspector][ToggleUI] _ReceiveShadows("Receive Shadows", Float) = 1.0

		[HideInInspector] _QueueOffset("_QueueOffset", Float) = 0
        [HideInInspector] _QueueControl("_QueueControl", Float) = -1

        [HideInInspector][NoScaleOffset] unity_Lightmaps("unity_Lightmaps", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset] unity_LightmapsInd("unity_LightmapsInd", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset] unity_ShadowMasks("unity_ShadowMasks", 2DArray) = "" {}

		[HideInInspector][ToggleUI] _AddPrecomputedVelocity("Add Precomputed Velocity", Float) = 1
		[HideInInspector] _XRMotionVectorsPass("_XRMotionVectorsPass", Float) = 1

		//[HideInInspector] _AlphaClip("__clip", Float) = 1.0
	}

	SubShader
	{
		PackageRequirements
		{
			"com.unity.render-pipelines.universal": "[17.0,18.0]"
		}

		

		

		Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="TransparentCutout" "Queue"="AlphaTest" "UniversalMaterialType"="Lit" }

	LOD 0

		Cull Back
		ZWrite On
		ZTest LEqual
		Offset 0 , 0
		AlphaToMask Off

		

		HLSLINCLUDE
		#pragma target 4.5
		#pragma prefer_hlslcc gles
		// ensure rendering platforms toggle list is visible

		#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Common.hlsl"
		#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Filtering.hlsl"

		#define ASE_ADJUST_CLIP_POSITION( x ) x

		#ifndef ASE_TESS_FUNCS
		#define ASE_TESS_FUNCS
		float4 FixedTess( float tessValue )
		{
			return tessValue;
		}

		float CalcDistanceTessFactor (float4 vertex, float minDist, float maxDist, float tess, float4x4 o2w, float3 cameraPos )
		{
			float3 wpos = mul(o2w,vertex).xyz;
			float dist = distance (wpos, cameraPos);
			float f = clamp(1.0 - (dist - minDist) / (maxDist - minDist), 0.01, 1.0) * tess;
			return f;
		}

		float4 CalcTriEdgeTessFactors (float3 triVertexFactors)
		{
			float4 tess;
			tess.x = 0.5 * (triVertexFactors.y + triVertexFactors.z);
			tess.y = 0.5 * (triVertexFactors.x + triVertexFactors.z);
			tess.z = 0.5 * (triVertexFactors.x + triVertexFactors.y);
			tess.w = (triVertexFactors.x + triVertexFactors.y + triVertexFactors.z) / 3.0f;
			return tess;
		}

		float CalcEdgeTessFactor (float3 wpos0, float3 wpos1, float edgeLen, float3 cameraPos, float4 scParams )
		{
			float dist = distance (0.5 * (wpos0+wpos1), cameraPos);
			float len = distance(wpos0, wpos1);
			float f = max(len * scParams.y / (edgeLen * dist), 1.0);
			return f;
		}

		float DistanceFromPlane (float3 pos, float4 plane)
		{
			float d = dot (float4(pos,1.0f), plane);
			return d;
		}

		bool WorldViewFrustumCull (float3 wpos0, float3 wpos1, float3 wpos2, float cullEps, float4 planes[6] )
		{
			float4 planeTest;
			planeTest.x = (( DistanceFromPlane(wpos0, planes[0]) > -cullEps) ? 1.0f : 0.0f ) +
							(( DistanceFromPlane(wpos1, planes[0]) > -cullEps) ? 1.0f : 0.0f ) +
							(( DistanceFromPlane(wpos2, planes[0]) > -cullEps) ? 1.0f : 0.0f );
			planeTest.y = (( DistanceFromPlane(wpos0, planes[1]) > -cullEps) ? 1.0f : 0.0f ) +
							(( DistanceFromPlane(wpos1, planes[1]) > -cullEps) ? 1.0f : 0.0f ) +
							(( DistanceFromPlane(wpos2, planes[1]) > -cullEps) ? 1.0f : 0.0f );
			planeTest.z = (( DistanceFromPlane(wpos0, planes[2]) > -cullEps) ? 1.0f : 0.0f ) +
							(( DistanceFromPlane(wpos1, planes[2]) > -cullEps) ? 1.0f : 0.0f ) +
							(( DistanceFromPlane(wpos2, planes[2]) > -cullEps) ? 1.0f : 0.0f );
			planeTest.w = (( DistanceFromPlane(wpos0, planes[3]) > -cullEps) ? 1.0f : 0.0f ) +
							(( DistanceFromPlane(wpos1, planes[3]) > -cullEps) ? 1.0f : 0.0f ) +
							(( DistanceFromPlane(wpos2, planes[3]) > -cullEps) ? 1.0f : 0.0f );
			return !all (planeTest);
		}

		float4 DistanceBasedTess( float4 v0, float4 v1, float4 v2, float tess, float minDist, float maxDist, float4x4 o2w, float3 cameraPos )
		{
			float3 f;
			f.x = CalcDistanceTessFactor (v0,minDist,maxDist,tess,o2w,cameraPos);
			f.y = CalcDistanceTessFactor (v1,minDist,maxDist,tess,o2w,cameraPos);
			f.z = CalcDistanceTessFactor (v2,minDist,maxDist,tess,o2w,cameraPos);

			return CalcTriEdgeTessFactors (f);
		}

		float4 EdgeLengthBasedTess( float4 v0, float4 v1, float4 v2, float edgeLength, float4x4 o2w, float3 cameraPos, float4 scParams )
		{
			float3 pos0 = mul(o2w,v0).xyz;
			float3 pos1 = mul(o2w,v1).xyz;
			float3 pos2 = mul(o2w,v2).xyz;
			float4 tess;
			tess.x = CalcEdgeTessFactor (pos1, pos2, edgeLength, cameraPos, scParams);
			tess.y = CalcEdgeTessFactor (pos2, pos0, edgeLength, cameraPos, scParams);
			tess.z = CalcEdgeTessFactor (pos0, pos1, edgeLength, cameraPos, scParams);
			tess.w = (tess.x + tess.y + tess.z) / 3.0f;
			return tess;
		}

		float4 EdgeLengthBasedTessCull( float4 v0, float4 v1, float4 v2, float edgeLength, float maxDisplacement, float4x4 o2w, float3 cameraPos, float4 scParams, float4 planes[6] )
		{
			float3 pos0 = mul(o2w,v0).xyz;
			float3 pos1 = mul(o2w,v1).xyz;
			float3 pos2 = mul(o2w,v2).xyz;
			float4 tess;

			if (WorldViewFrustumCull(pos0, pos1, pos2, maxDisplacement, planes))
			{
				tess = 0.0f;
			}
			else
			{
				tess.x = CalcEdgeTessFactor (pos1, pos2, edgeLength, cameraPos, scParams);
				tess.y = CalcEdgeTessFactor (pos2, pos0, edgeLength, cameraPos, scParams);
				tess.z = CalcEdgeTessFactor (pos0, pos1, edgeLength, cameraPos, scParams);
				tess.w = (tess.x + tess.y + tess.z) / 3.0f;
			}
			return tess;
		}
		#endif //ASE_TESS_FUNCS
		ENDHLSL

		
		Pass
		{
			
			Name "Forward"
			Tags { "LightMode"="UniversalForward" }

			Blend One Zero
			ZWrite On
			ZTest LEqual
			Offset 0 , 0
			ColorMask RGBA

			

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#pragma shader_feature_local_fragment _RECEIVE_SHADOWS_OFF
			#pragma shader_feature_local_fragment _SPECULARHIGHLIGHTS_OFF
			#pragma shader_feature_local_fragment _ENVIRONMENTREFLECTIONS_OFF
			#pragma multi_compile_fragment _ _SCREEN_SPACE_OCCLUSION
			#pragma multi_compile_instancing
			#pragma instancing_options renderinglayer
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define ASE_FIXED_TESSELLATION
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define _SPECULAR_SETUP 1
			#define ASE_TESSELLATION 1
			#pragma require tessellation tessHW
			#pragma hull HullFunction
			#pragma domain DomainFunction
			#define _ALPHATEST_SHADOW_ON 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#ifdef UNITY_COLORSPACE_GAMMA//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(2.0, 2.0, 2.0, 2.0)//ASE Color Space Def
			#else // Linear values//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(4.59479380, 4.59479380, 4.59479380, 2.0)//ASE Color Space Def
			#endif//ASE Color Space Def


			#pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
			#pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
            #pragma multi_compile _ EVALUATE_SH_MIXED EVALUATE_SH_VERTEX
			#pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
			#pragma multi_compile_fragment _ _REFLECTION_PROBE_BLENDING
			#pragma multi_compile_fragment _ _REFLECTION_PROBE_BOX_PROJECTION
			#if ( UNITY_VERSION >= 60010000 )
			#pragma multi_compile_fragment _ _REFLECTION_PROBE_ATLAS
			#endif

			#if defined(UNITY_PLATFORM_META_QUEST) && ( UNITY_VERSION >= 60050000 )
            #pragma multi_compile _ META_QUEST_LIGHTUNROLL
            #endif

			#pragma multi_compile_fragment _ _SHADOWS_SOFT _SHADOWS_SOFT_LOW _SHADOWS_SOFT_MEDIUM _SHADOWS_SOFT_HIGH
			#if ( UNITY_VERSION >= 60030000 )
			#pragma multi_compile_fragment _ _SCREEN_SPACE_IRRADIANCE
			#endif
			#pragma multi_compile_fragment _ _DBUFFER_MRT1 _DBUFFER_MRT2 _DBUFFER_MRT3
			#pragma multi_compile _ _LIGHT_LAYERS
			#pragma multi_compile_fragment _ _LIGHT_COOKIES
			#if ( UNITY_VERSION >= 60010000 )
			#pragma multi_compile _ _CLUSTER_LIGHT_LOOP
			#else
			#pragma multi_compile _ _FORWARD_PLUS
			#endif

            #if defined(UNITY_PLATFORM_META_QUEST) && ( UNITY_VERSION >= 60050000 )
            #pragma multi_compile _ META_QUEST_ORTHO_PROJ
            #pragma multi_compile _ META_QUEST_NO_SPOTLIGHTS_LIGHT_LOOP
            #endif

			#pragma multi_compile _ LIGHTMAP_SHADOW_MIXING
			#pragma multi_compile _ SHADOWS_SHADOWMASK
			#pragma multi_compile _ DIRLIGHTMAP_COMBINED
			#pragma multi_compile _ LIGHTMAP_ON
			#if ( UNITY_VERSION >= 60010000 )
			#pragma multi_compile _ LIGHTMAP_BICUBIC_SAMPLING
			#endif
			#if ( UNITY_VERSION >= 60030000 )
			#pragma multi_compile_fragment _ REFLECTION_PROBE_ROTATION
			#endif
			#pragma multi_compile _ DYNAMICLIGHTMAP_ON
			#pragma multi_compile _ USE_LEGACY_LIGHTMAPS

			#pragma vertex vert
			#pragma fragment frag

			#if defined( _SPECULAR_SETUP ) && defined( ASE_LIGHTING_SIMPLE )
				#if defined( _SPECULARHIGHLIGHTS_OFF )
					#undef _SPECULAR_COLOR
				#else
					#define _SPECULAR_COLOR
				#endif
			#endif

			#define SHADERPASS SHADERPASS_FORWARD

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/RenderingLayers.hlsl"
			#if ( UNITY_VERSION >= 60010000 )
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Fog.hlsl"
			#else
			#pragma multi_compile_fog
			#endif
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ProbeVolumeVariants.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Shadows.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DBuffer.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#if defined( UNITY_INSTANCING_ENABLED ) && defined( ASE_INSTANCED_TERRAIN ) && ( defined(_TERRAIN_INSTANCED_PERPIXEL_NORMAL) || defined(_INSTANCEDTERRAINNORMALS_PIXEL) )
				#define ENABLE_TERRAIN_PERPIXEL_NORMAL
			#endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TANGENT
			#define ASE_NEEDS_VERT_NORMAL
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_FRAG_WORLD_VIEW_DIR


			#if defined(ASE_WRITE_DEPTH_CONSERVATIVE) && (SHADER_TARGET >= 45)
				#define ASE_SV_DEPTH SV_DepthLessEqual
				#define ASE_SV_POSITION_QUALIFIERS linear noperspective centroid
			#else
				#define ASE_SV_DEPTH SV_Depth
				#define ASE_SV_POSITION_QUALIFIERS
			#endif

			#if ( UNITY_VERSION < 60010000 )
				#define USE_CLUSTER_LIGHT_LOOP USE_FORWARD_PLUS
				#define CLUSTER_LIGHT_LOOP_SUBTRACTIVE_LIGHT_CHECK FORWARD_PLUS_SUBTRACTIVE_LIGHT_CHECK
			#endif

			struct Attributes
			{
				float4 positionOS : POSITION;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 texcoord : TEXCOORD0;
				#if defined(LIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES1)
					float4 texcoord1 : TEXCOORD1;
				#endif
				#if defined(DYNAMICLIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES2)
					float4 texcoord2 : TEXCOORD2;
				#endif
				float4 ase_texcoord3 : TEXCOORD3;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				half3 normalWS : TEXCOORD1;
				float4 tangentWS : TEXCOORD2; // holds terrainUV ifdef ENABLE_TERRAIN_PERPIXEL_NORMAL
				float4 lightmapUVOrVertexSH : TEXCOORD3;
				#if defined(ASE_FOG) || defined(_ADDITIONAL_LIGHTS_VERTEX)
					half4 fogFactorAndVertexLight : TEXCOORD4;
				#endif
				#if defined(DYNAMICLIGHTMAP_ON)
					float2 dynamicLightmapUV : TEXCOORD5;
				#endif
				#if defined(USE_APV_PROBE_OCCLUSION)
					float4 probeOcclusion : TEXCOORD6;
				#endif
				float4 ase_texcoord7 : TEXCOORD7;
				float4 ase_texcoord8 : TEXCOORD8;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _VDMUVs;
			float4 _BaseMap_ST;
			float4 _BaseColor;
			float4 _DetailAlbedoMap_ST;
			half4 _BaseColorVDM;
			float4 _SpecColor;
			int _Cull;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _SpecularStrength;
			half _NormalStrengthVDM;
			float _BumpScale;
			float _DetailNormalMapScale;
			float _AlphaCutoffShadow;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _ExtrudeAmount;
			float _DoubleSidedNormalMode;
			float _UseShadowThreshold;
			float _AlphaClip;
			float _Cutoff;
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
			#endif
			#ifdef ASE_TESSELLATION
				float _TessPhongStrength;
				float _TessValue;
				float _TessMin;
				float _TessMax;
				float _TessEdgeLength;
				float _TessMaxDisp;
			#endif
			CBUFFER_END

			#ifdef SCENEPICKINGPASS
				float4 _SelectionID;
			#endif

			#ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
			#endif

			sampler2D _VDMMap;
			sampler2D _BaseMap;
			sampler2D _MetallicGlossMap;
			sampler2D _DetailAlbedoMap;
			sampler2D _DetailMask;
			sampler2D _MainTexVDM;
			sampler2D _BumpMap;
			sampler2D _DetailNormalMap;
			sampler2D _BumpMapVDM;
			sampler2D _SpecGlossMap;
			sampler2D _OcclusionMap;


			float2 float2switchUVMode459( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
			{
				switch (m_switch) {
				default:
				case 0:
				return m_UV0;
				case 1:
				return m_UV1;
				case 2:
				return m_UV2;
				case 3:
				return m_UV3;
				}
			}
			
			float2 float2switchUVMode727( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
			{
				switch (m_switch) {
				default:
				case 0:
				return m_UV0;
				case 1:
				return m_UV1;
				case 2:
				return m_UV2;
				case 3:
				return m_UV3;
				}
			}
			
			float3 _NormalModefloat3switch( float m_switch, float3 m_Flip, float3 m_Mirror, float3 m_None )
			{
				switch (m_switch) {
					case 0:
						return m_Flip;
					case 1:
						return m_Mirror;
					default:
					case 2:
						return m_None;
				}
			}
			

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				float2 temp_output_334_0 = ( ( input.texcoord.xy * (_VDMUVs).xy ) + (_VDMUVs).zw );
				float4 tex2DNode347 = tex2Dlod( _VDMMap, float4( temp_output_334_0, 0, 0.0) );
				float3 appendResult354 = (float3(tex2DNode347.r , tex2DNode347.b , tex2DNode347.g));
				float3 ase_tangentWS = TransformObjectToWorldDir( input.tangentOS.xyz );
				float3 ase_normalWS = TransformObjectToWorldNormal( input.normalOS );
				float ase_tangentSign = input.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				float3x3 ase_tangentToWorldFast = float3x3( ase_tangentWS.x, ase_bitangentWS.x, ase_normalWS.x, ase_tangentWS.y, ase_bitangentWS.y, ase_normalWS.y, ase_tangentWS.z, ase_bitangentWS.z, ase_normalWS.z );
				float3 tangentTobjectDir364 = mul( GetWorldToObjectMatrix(), float4( mul( ase_tangentToWorldFast, appendResult354 ), 0.0 ) ).xyz;
				float temp_output_368_0 =  (0.0 + ( _ExtrudeAmount - 0.0 ) * ( 5.0 - 0.0 ) / ( 100.0 - 0.0 ) );
				float3 VDMVertexOffset378 = ( tangentTobjectDir364 * temp_output_368_0 );
				
				output.ase_texcoord7.xy = input.texcoord.xy;
				output.ase_texcoord7.zw = input.texcoord1.xy;
				output.ase_texcoord8.xy = input.texcoord2.xy;
				output.ase_texcoord8.zw = input.ase_texcoord3.xy;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = VDMVertexOffset378;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif
				input.normalOS = input.normalOS;
				input.tangentOS = input.tangentOS;

				#ifdef ASE_CUSTOM_MOTION_VECTOR
					// Declared so the Motion Vector output port surfaces on the master node; only consumed by the motion vector passes.
					float3 aseCustomMotionVector = float3(0, 0, 0);
				#endif

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );
				VertexNormalInputs normalInput = GetVertexNormalInputs( input.normalOS, input.tangentOS );

				OUTPUT_LIGHTMAP_UV(input.texcoord1, unity_LightmapST, output.lightmapUVOrVertexSH.xy);
				#if defined(DYNAMICLIGHTMAP_ON)
					output.dynamicLightmapUV.xy = input.texcoord2.xy * unity_DynamicLightmapST.xy + unity_DynamicLightmapST.zw;
				#endif
				OUTPUT_SH4(vertexInput.positionWS, normalInput.normalWS.xyz, GetWorldSpaceNormalizeViewDir(vertexInput.positionWS), output.lightmapUVOrVertexSH.xyz, output.probeOcclusion);

				#if defined(ASE_FOG) || defined(_ADDITIONAL_LIGHTS_VERTEX)
					output.fogFactorAndVertexLight = 0;
					#if defined(ASE_FOG) && !defined(_FOG_FRAGMENT)
						output.fogFactorAndVertexLight.x = ComputeFogFactor(vertexInput.positionCS.z);
					#endif
					#ifdef _ADDITIONAL_LIGHTS_VERTEX
						half3 vertexLight = VertexLighting( vertexInput.positionWS, normalInput.normalWS );
						output.fogFactorAndVertexLight.yzw = vertexLight;
					#endif
				#endif

				output.positionCS = ASE_ADJUST_CLIP_POSITION( vertexInput.positionCS );
				output.positionWS = vertexInput.positionWS;
				output.normalWS = normalInput.normalWS;
				output.tangentWS = float4( normalInput.tangentWS, ( input.tangentOS.w > 0.0 ? 1.0 : -1.0 ) * GetOddNegativeScale() );

				#if defined( ENABLE_TERRAIN_PERPIXEL_NORMAL )
					output.tangentWS.zw = input.texcoord.xy;
					output.tangentWS.xy = input.texcoord.xy * unity_LightmapST.xy + unity_LightmapST.zw;
				#endif
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 texcoord : TEXCOORD0;
				#if defined(LIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES1)
					float4 texcoord1 : TEXCOORD1;
				#endif
				#if defined(DYNAMICLIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES2)
					float4 texcoord2 : TEXCOORD2;
				#endif
				float4 ase_texcoord3 : TEXCOORD3;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.tangentOS = input.tangentOS;
				output.texcoord = input.texcoord;
				#if defined(LIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES1)
					output.texcoord1 = input.texcoord1;
				#endif
				#if defined(DYNAMICLIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES2)
					output.texcoord2 = input.texcoord2;
				#endif
				output.texcoord = input.texcoord;
				output.ase_texcoord3 = input.ase_texcoord3;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				float tessValue = _TessValue; float tessMin = _TessMin; float tessMax = _TessMax;
				float edgeLength = _TessEdgeLength; float tessMaxDisp = _TessMaxDisp;
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
			}

			[domain("tri")]
			[partitioning("fractional_odd")]
			[outputtopology("triangle_cw")]
			[patchconstantfunc("TessellationFunction")]
			[outputcontrolpoints(3)]
			VertexControl HullFunction(InputPatch<VertexControl, 3> patch, uint id : SV_OutputControlPointID)
			{
				return patch[id];
			}

			[domain("tri")]
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.tangentOS = patch[0].tangentOS * bary.x + patch[1].tangentOS * bary.y + patch[2].tangentOS * bary.z;
				output.texcoord = patch[0].texcoord * bary.x + patch[1].texcoord * bary.y + patch[2].texcoord * bary.z;
				#if defined(LIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES1)
					output.texcoord1 = patch[0].texcoord1 * bary.x + patch[1].texcoord1 * bary.y + patch[2].texcoord1 * bary.z;
				#endif
				#if defined(DYNAMICLIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES2)
					output.texcoord2 = patch[0].texcoord2 * bary.x + patch[1].texcoord2 * bary.y + patch[2].texcoord2 * bary.z;
				#endif
				output.texcoord = patch[0].texcoord * bary.x + patch[1].texcoord * bary.y + patch[2].texcoord * bary.z;
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			half4 frag ( PackedVaryings input
						#if defined( ASE_WRITE_DEPTH )
						,out float outputDepth : ASE_SV_DEPTH
						#endif
						#ifdef _WRITE_RENDERING_LAYERS
						#if ( UNITY_VERSION >= 60020000 )
						, out uint outRenderingLayers : SV_Target1
						#else
						, out float4 outRenderingLayers : SV_Target1
						#endif
						#endif
						, uint ase_vface : SV_IsFrontFace ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);

				#if defined( _SURFACE_TYPE_TRANSPARENT )
					const bool isTransparent = true;
				#else
					const bool isTransparent = false;
				#endif

				#if defined(LOD_FADE_CROSSFADE)
					LODFadeCrossFade( input.positionCS );
				#endif

				#if defined(MAIN_LIGHT_CALCULATE_SHADOWS)
					float4 shadowCoord = TransformWorldToShadowCoord( input.positionWS );
				#else
					float4 shadowCoord = float4(0, 0, 0, 0);
				#endif

				// @diogo: mikktspace compliant
				float renormFactor = 1.0 / max( FLT_MIN, length( input.normalWS ) );

				float3 PositionWS = input.positionWS;
				float3 PositionRWS = GetCameraRelativePositionWS( PositionWS );
				float3 ViewDirWS = GetWorldSpaceNormalizeViewDir( PositionWS );
				float4 ShadowCoord = shadowCoord;
				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );
				float3 TangentWS = input.tangentWS.xyz * renormFactor;
				float3 BitangentWS = cross( input.normalWS, input.tangentWS.xyz ) * input.tangentWS.w * renormFactor;
				float3 NormalWS = input.normalWS * renormFactor;

				#if defined( ENABLE_TERRAIN_PERPIXEL_NORMAL )
					float2 sampleCoords = (input.tangentWS.zw / _TerrainHeightmapRecipSize.zw + 0.5f) * _TerrainHeightmapRecipSize.xy;
					NormalWS = TransformObjectToWorldNormal(normalize(SAMPLE_TEXTURE2D(_TerrainNormalmapTexture, sampler_TerrainNormalmapTexture, sampleCoords).rgb * 2 - 1));
					TangentWS = -cross(GetObjectToWorldMatrix()._13_23_33, NormalWS);
					BitangentWS = cross(NormalWS, -TangentWS);
				#endif

				float m_switch459 = _UVBase;
				float2 m_UV0459 = input.ase_texcoord7.xy;
				float2 m_UV1459 = input.ase_texcoord7.zw;
				float2 m_UV2459 = input.ase_texcoord8.xy;
				float2 m_UV3459 = input.ase_texcoord8.zw;
				float2 localfloat2switchUVMode459 = float2switchUVMode459( m_switch459 , m_UV0459 , m_UV1459 , m_UV2459 , m_UV3459 );
				float2 appendResult460 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult463 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST470 = ( ( localfloat2switchUVMode459 * appendResult460 ) + appendResult463 );
				float4 temp_output_2_0_g72710 = tex2D( _BaseMap, UV__BaseMap_ST470 );
				#ifdef UNITY_COLORSPACE_GAMMA
				float4 staticSwitch650 = float4( 0.2209163, 0.2209163, 0.2209163, 0.7790837 );
				#else
				float4 staticSwitch650 = float4( 0.04, 0.04, 0.04, 0.96 );
				#endif
				float temp_output_645_0 = (staticSwitch650).w;
				float3 temp_cast_0 = (temp_output_645_0).xxx;
				float4 temp_output_2_0_g72712 = tex2D( _MetallicGlossMap, UV__BaseMap_ST470 );
				float3 Output_Metallic706 = ( _Metallic * (temp_output_2_0_g72712).rgb );
				float m_switch727 = _UVDetail;
				float2 m_UV0727 = input.ase_texcoord7.xy;
				float2 m_UV1727 = input.ase_texcoord7.zw;
				float2 m_UV2727 = input.ase_texcoord8.xy;
				float2 m_UV3727 = input.ase_texcoord8.zw;
				float2 localfloat2switchUVMode727 = float2switchUVMode727( m_switch727 , m_UV0727 , m_UV1727 , m_UV2727 , m_UV3727 );
				float2 appendResult744 = (float2(_DetailAlbedoMap_ST.x , _DetailAlbedoMap_ST.y));
				float2 appendResult745 = (float2(_DetailAlbedoMap_ST.z , _DetailAlbedoMap_ST.w));
				float2 UV__DetailAlbedoMap_ST746 = ( ( localfloat2switchUVMode727 * appendResult744 ) + appendResult745 );
				float3 DetailMap781 = (tex2D( _DetailAlbedoMap, UV__DetailAlbedoMap_ST746 )).rgb;
				float3 lerpResult653 = lerp( DetailMap781 , ( DetailMap781 * (unity_ColorSpaceDouble).rgb ) , _DetailAlbedoMapScale);
				float DetailMask_A773 = tex2D( _DetailMask, UV__DetailAlbedoMap_ST746 ).a;
				float temp_output_2_0_g72711 = DetailMask_A773;
				float temp_output_3_0_g72711 = ( 1.0 - temp_output_2_0_g72711 );
				float3 appendResult7_g72711 = (float3(temp_output_3_0_g72711 , temp_output_3_0_g72711 , temp_output_3_0_g72711));
				float3 lerpResult678 = lerp( ( ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) * ( temp_cast_0 - ( temp_output_645_0 * Output_Metallic706 ) ) ) , ( ( ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) * ( temp_cast_0 - ( temp_output_645_0 * Output_Metallic706 ) ) ) * ( ( lerpResult653 * temp_output_2_0_g72711 ) + appendResult7_g72711 ) ) , _DETAIL_MULX2);
				float3 Output_Base_Color709 = lerpResult678;
				float2 temp_output_334_0 = ( ( input.ase_texcoord7.xy * (_VDMUVs).xy ) + (_VDMUVs).zw );
				float4 tex2DNode336 = tex2D( _MainTexVDM, temp_output_334_0 );
				float3 lerpResult339 = lerp( Output_Base_Color709 , ( (_BaseColorVDM).rgb * (tex2DNode336).rgb ) , tex2DNode336.a);
				float temp_output_368_0 =  (0.0 + ( _ExtrudeAmount - 0.0 ) * ( 5.0 - 0.0 ) / ( 100.0 - 0.0 ) );
				float VDMMask413 = ( 0.0 == temp_output_368_0 ? 0.0 : 1.0 );
				float3 lerpResult324 = lerp( Output_Base_Color709 , lerpResult339 , VDMMask413);
				float3 VDMBaseColor394 = lerpResult324;
				
				float3 unpack663 = UnpackNormalScale( tex2D( _BumpMap, UV__BaseMap_ST470 ), _BumpScale );
				unpack663.z = lerp( 1, unpack663.z, saturate(_BumpScale) );
				float3 unpack672 = UnpackNormalScale( tex2D( _DetailNormalMap, UV__DetailAlbedoMap_ST746 ), _DetailNormalMapScale );
				unpack672.z = lerp( 1, unpack672.z, saturate(_DetailNormalMapScale) );
				float2 weightedBlendVar686 = float2( 0.5,0.5 );
				float3 weightedBlend686 = ( weightedBlendVar686.x*unpack663 + weightedBlendVar686.y*unpack672 );
				float3 lerpResult684 = lerp( unpack663 , weightedBlend686 , DetailMask_A773);
				float ENABLE_DETAIL661 = _DETAIL_MULX2;
				float3 lerpResult692 = lerp( unpack663 , lerpResult684 , ENABLE_DETAIL661);
				float m_switch835 = _DoubleSidedNormalMode;
				float3 m_Flip835 = float3( -1, -1, -1 );
				float3 m_Mirror835 = float3( 1, 1, -1 );
				float3 m_None835 = float3( 1, 1, 1 );
				float3 local_NormalModefloat3switch835 = _NormalModefloat3switch( m_switch835 , m_Flip835 , m_Mirror835 , m_None835 );
				float3 switchResult696 = (((ase_vface>0)?(lerpResult692):(( lerpResult692 * local_NormalModefloat3switch835 ))));
				float3 Output_Normal707 = switchResult696;
				float3 unpack360 = UnpackNormalScale( tex2D( _BumpMapVDM, temp_output_334_0 ), _NormalStrengthVDM );
				unpack360.z = lerp( 1, unpack360.z, saturate(_NormalStrengthVDM) );
				float BaseMap_Alpha365 = tex2DNode336.a;
				float3 lerpResult357 = lerp( Output_Normal707 , (unpack360).yxz , BaseMap_Alpha365);
				float3 normalizeResult358 = normalize( lerpResult357 );
				float3 break356 = normalizeResult358;
				float3 appendResult346 = (float3(break356.x , break356.y , ( break356.z + 0.001 )));
				float3 lerpResult361 = lerp( Output_Normal707 , appendResult346 , VDMMask413);
				float3 VDMNormal379 = lerpResult361;
				
				float4 temp_output_2_0_g72715 = tex2D( _SpecGlossMap, UV__BaseMap_ST470 );
				float3 lerpResult646 = lerp( (staticSwitch650).xyz , ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) , Output_Metallic706);
				float3 Specular_Color_from_Metallic648 = lerpResult646;
				float3 Output_Specular776 = saturate( ( ( ( (_SpecColor).rgb * (temp_output_2_0_g72715).rgb ) * _SpecularStrength ) + Specular_Color_from_Metallic648 ) );
				
				float Alpha_SpecGlossMap767 = (temp_output_2_0_g72715).a;
				float temp_output_476_6 = (temp_output_2_0_g72710).a;
				float Alpha_BaseColor675 = temp_output_476_6;
				float lerpResult701 = lerp( Alpha_SpecGlossMap767 , Alpha_BaseColor675 , _Smoothnesstexturechannel);
				float Output_Smoothness705 = saturate( ( lerpResult701 * _Glossiness ) );
				
				float3 Output_Occlusion759 = saturate( ((tex2D( _OcclusionMap, UV__BaseMap_ST470 )).rgb*_OcclusionStrength + ( 1.0 - _OcclusionStrength )) );
				
				float3 temp_output_102_0_g72709 = ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x );
				float3 normalizeResult79_g72709 = normalize( temp_output_102_0_g72709 );
				float dotResult472 = dot( normalizeResult79_g72709 , ViewDirWS );
				float temp_output_477_0 = ( 1.0 - abs( dotResult472 ) );
				#ifdef UNITY_PASS_SHADOWCASTER
				float staticSwitch486 = 1.0;
				#else
				float staticSwitch486 = ( 1.0 - ( temp_output_477_0 * temp_output_477_0 ) );
				#endif
				float lerpResult492 = lerp( 1.0 , staticSwitch486 , _EnableClipGlancingAngle);
				float lerpResult511 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_476_6 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_476_6 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult492 ) , _AlphaClip);
				float Output_Alpha546 = lerpResult511;
				
				float Output_Alpha_Clip_Threshold545 = _Cutoff;
				
				float lerpResult680 = lerp( 0.01 , _AlphaCutoffShadow , _UseShadowThreshold);
				float Output_Alpha_Clip_Threshold_Shadow708 = lerpResult680;
				

				float3 BaseColor = VDMBaseColor394;
				float3 Normal = VDMNormal379;
				float3 Specular = Output_Specular776;
				float Metallic = 0;
				float Smoothness = Output_Smoothness705;
				float Occlusion = Output_Occlusion759.x;
				float3 Emission = 0;
				float Alpha = Output_Alpha546;
				#if defined( _ALPHATEST_ON )
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold545;
					float AlphaClipThresholdShadow = Output_Alpha_Clip_Threshold_Shadow708;
				#endif
				float3 BakedGI = 0;
				float3 RefractionColor = 1;
				float RefractionIndex = 1;
				float3 Transmission = 1;
				float3 Translucency = 1;

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = input.positionCS.z;
				#endif

				#ifdef _CLEARCOAT
					float CoatMask = 0;
					float CoatSmoothness = 0;
				#endif

				#if defined( _ALPHATEST_ON )
					AlphaDiscard( Alpha, AlphaClipThreshold );
				#endif

				#if defined(MAIN_LIGHT_CALCULATE_SHADOWS) && defined(ASE_CHANGES_WORLD_POS)
					ShadowCoord = TransformWorldToShadowCoord( PositionWS );
				#endif

				InputData inputData = (InputData)0;
				inputData.positionWS = PositionWS;
				inputData.positionCS = input.positionCS;
				inputData.normalizedScreenSpaceUV = ScreenPosNorm.xy;
				inputData.viewDirectionWS = ViewDirWS;
				inputData.shadowCoord = ShadowCoord;

				#ifdef _NORMALMAP
						#if _NORMAL_DROPOFF_TS
							inputData.normalWS = TransformTangentToWorld(Normal, half3x3(TangentWS, BitangentWS, NormalWS));
						#elif _NORMAL_DROPOFF_OS
							inputData.normalWS = TransformObjectToWorldNormal(Normal);
						#elif _NORMAL_DROPOFF_WS
							inputData.normalWS = Normal;
						#endif
					inputData.normalWS = NormalizeNormalPerPixel(inputData.normalWS);
				#else
					inputData.normalWS = NormalWS;
				#endif

				#ifdef ASE_FOG
					inputData.fogCoord = InitializeInputDataFog(float4(inputData.positionWS, 1.0), input.fogFactorAndVertexLight.x);
				#endif
				#ifdef _ADDITIONAL_LIGHTS_VERTEX
					inputData.vertexLighting = input.fogFactorAndVertexLight.yzw;
				#endif

				#if defined( ENABLE_TERRAIN_PERPIXEL_NORMAL )
					float3 SH = SampleSH(inputData.normalWS.xyz);
				#else
					float3 SH = input.lightmapUVOrVertexSH.xyz;
				#endif

				#if defined(_SCREEN_SPACE_IRRADIANCE) && ( UNITY_VERSION >= 60030000 )
					#if ( UNITY_VERSION >= 60060000 )
						inputData.bakedGI = SAMPLE_GI(_ScreenSpaceIrradiance, input.positionCS.xy, inputData.normalWS));
					#else
						inputData.bakedGI = SAMPLE_GI(_ScreenSpaceIrradiance, input.positionCS.xy);
					#endif
				#elif defined(DYNAMICLIGHTMAP_ON)
					inputData.bakedGI = SAMPLE_GI(input.lightmapUVOrVertexSH.xy, input.dynamicLightmapUV.xy, SH, inputData.normalWS);
					inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUVOrVertexSH.xy);
				#elif !defined(LIGHTMAP_ON) && (defined(PROBE_VOLUMES_L1) || defined(PROBE_VOLUMES_L2))
					inputData.bakedGI = SAMPLE_GI( SH, GetAbsolutePositionWS(inputData.positionWS),
						inputData.normalWS,
						inputData.viewDirectionWS,
						input.positionCS.xy,
						input.probeOcclusion,
						inputData.shadowMask );
				#else
					inputData.bakedGI = SAMPLE_GI(input.lightmapUVOrVertexSH.xy, SH, inputData.normalWS);
					inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUVOrVertexSH.xy);
				#endif

				#ifdef ASE_BAKEDGI
					inputData.bakedGI = BakedGI;
				#endif

				#if defined(DEBUG_DISPLAY)
					#if defined(DYNAMICLIGHTMAP_ON)
						inputData.dynamicLightmapUV = input.dynamicLightmapUV.xy;
					#endif
					#if defined(LIGHTMAP_ON)
						inputData.staticLightmapUV = input.lightmapUVOrVertexSH.xy;
					#else
						inputData.vertexSH = SH;
					#endif
					#if defined(USE_APV_PROBE_OCCLUSION)
						inputData.probeOcclusion = input.probeOcclusion;
					#endif
				#endif

				SurfaceData surfaceData;
				surfaceData.albedo              = BaseColor;
				surfaceData.metallic            = saturate(Metallic);
				surfaceData.specular            = Specular;
				surfaceData.smoothness          = saturate(Smoothness),
				surfaceData.occlusion           = Occlusion,
				surfaceData.emission            = Emission,
				surfaceData.alpha               = saturate(Alpha);
				surfaceData.normalTS            = Normal;
				surfaceData.clearCoatMask       = 0;
				surfaceData.clearCoatSmoothness = 1;

				#ifdef _CLEARCOAT
					surfaceData.clearCoatMask       = saturate(CoatMask);
					surfaceData.clearCoatSmoothness = saturate(CoatSmoothness);
				#endif

				#if defined(_DBUFFER)
					ApplyDecalToSurfaceData(input.positionCS, surfaceData, inputData);
				#endif

				#ifdef ASE_LIGHTING_SIMPLE
					half4 color = UniversalFragmentBlinnPhong( inputData, surfaceData);
				#else
					half4 color = UniversalFragmentPBR( inputData, surfaceData);
				#endif

				#ifdef ASE_TRANSMISSION
				{
					float shadow = _TransmissionShadow;

					#define SUM_LIGHT_TRANSMISSION(Light)\
						float3 atten = Light.color * Light.distanceAttenuation;\
						atten = lerp( atten, atten * Light.shadowAttenuation, shadow );\
						half3 transmission = max( 0, -dot( inputData.normalWS, Light.direction ) ) * atten * Transmission;\
						color.rgb += BaseColor * transmission;

					SUM_LIGHT_TRANSMISSION( GetMainLight( inputData.shadowCoord ) );

					#if defined(_ADDITIONAL_LIGHTS)
						uint meshRenderingLayers = GetMeshRenderingLayer();
						uint pixelLightCount = GetAdditionalLightsCount();
						#if USE_CLUSTER_LIGHT_LOOP
							[loop] for (uint lightIndex = 0; lightIndex < min(URP_FP_DIRECTIONAL_LIGHTS_COUNT, MAX_VISIBLE_LIGHTS); lightIndex++)
							{
								CLUSTER_LIGHT_LOOP_SUBTRACTIVE_LIGHT_CHECK

								Light light = GetAdditionalLight(lightIndex, inputData.positionWS, inputData.shadowMask);
								#ifdef _LIGHT_LAYERS
								if (IsMatchingLightLayer(light.layerMask, meshRenderingLayers))
								#endif
								{
									SUM_LIGHT_TRANSMISSION( light );
								}
							}
						#endif
						LIGHT_LOOP_BEGIN( pixelLightCount )
							Light light = GetAdditionalLight(lightIndex, inputData.positionWS, inputData.shadowMask);
							#ifdef _LIGHT_LAYERS
							if (IsMatchingLightLayer(light.layerMask, meshRenderingLayers))
							#endif
							{
								SUM_LIGHT_TRANSMISSION( light );
							}
						LIGHT_LOOP_END
					#endif
				}
				#endif

				#ifdef ASE_TRANSLUCENCY
				{
					float shadow = _TransShadow;
					float normal = _TransNormal;
					float scattering = _TransScattering;
					float direct = _TransDirect;
					float ambient = _TransAmbient;
					float strength = _TransStrength;

					#define SUM_LIGHT_TRANSLUCENCY(Light)\
						float3 atten = Light.color * Light.distanceAttenuation;\
						atten = lerp( atten, atten * Light.shadowAttenuation, shadow );\
						half3 lightDir = Light.direction + inputData.normalWS * normal;\
						half VdotL = pow( saturate( dot( inputData.viewDirectionWS, -lightDir ) ), scattering );\
						half3 translucency = atten * ( VdotL * direct + inputData.bakedGI * ambient ) * Translucency;\
						color.rgb += BaseColor * translucency * strength;

					SUM_LIGHT_TRANSLUCENCY( GetMainLight( inputData.shadowCoord ) );

					#if defined(_ADDITIONAL_LIGHTS)
						uint meshRenderingLayers = GetMeshRenderingLayer();
						uint pixelLightCount = GetAdditionalLightsCount();
						#if USE_CLUSTER_LIGHT_LOOP
							[loop] for (uint lightIndex = 0; lightIndex < min(URP_FP_DIRECTIONAL_LIGHTS_COUNT, MAX_VISIBLE_LIGHTS); lightIndex++)
							{
								CLUSTER_LIGHT_LOOP_SUBTRACTIVE_LIGHT_CHECK

								Light light = GetAdditionalLight(lightIndex, inputData.positionWS, inputData.shadowMask);
								#ifdef _LIGHT_LAYERS
								if (IsMatchingLightLayer(light.layerMask, meshRenderingLayers))
								#endif
								{
									SUM_LIGHT_TRANSLUCENCY( light );
								}
							}
						#endif
						LIGHT_LOOP_BEGIN( pixelLightCount )
							Light light = GetAdditionalLight(lightIndex, inputData.positionWS, inputData.shadowMask);
							#ifdef _LIGHT_LAYERS
							if (IsMatchingLightLayer(light.layerMask, meshRenderingLayers))
							#endif
							{
								SUM_LIGHT_TRANSLUCENCY( light );
							}
						LIGHT_LOOP_END
					#endif
				}
				#endif

				#ifdef ASE_REFRACTION
					float4 projScreenPos = ScreenPos / ScreenPos.w;
					float3 refractionOffset = ( RefractionIndex - 1.0 ) * mul( UNITY_MATRIX_V, float4( NormalWS,0 ) ).xyz * ( 1.0 - dot( NormalWS, ViewDirWS ) );
					projScreenPos.xy += refractionOffset.xy;
					float3 refraction = SHADERGRAPH_SAMPLE_SCENE_COLOR( projScreenPos.xy ) * RefractionColor;
					color.rgb = lerp( refraction, color.rgb, color.a );
					color.a = 1;
				#endif

				#ifdef ASE_FINAL_COLOR_ALPHA_MULTIPLY
					color.rgb *= color.a;
				#endif

				#ifdef ASE_FOG
					#ifdef TERRAIN_SPLAT_ADDPASS
						color.rgb = MixFogColor(color.rgb, half3(0,0,0), inputData.fogCoord);
					#else
						color.rgb = MixFog(color.rgb, inputData.fogCoord);
					#endif
				#endif

				#if defined( ASE_WRITE_DEPTH )
					outputDepth = input.positionCS.z;
				#endif

				#ifdef _WRITE_RENDERING_LAYERS
					#if ( UNITY_VERSION >= 60020000 )
					outRenderingLayers = EncodeMeshRenderingLayer();
					#else
					uint renderingLayers = GetMeshRenderingLayer();
					outRenderingLayers = float4( EncodeMeshRenderingLayer( renderingLayers ), 0, 0, 0 );
					#endif
				#endif

				#if defined( ASE_OPAQUE_KEEP_ALPHA )
					return half4( color.rgb, color.a );
				#else
					return half4( color.rgb, OutputAlpha( color.a, isTransparent ) );
				#endif
			}
			ENDHLSL
		}

		
		Pass
		{
			
			Name "ShadowCaster"
			Tags { "LightMode"="ShadowCaster" }

			ZWrite On
			ZTest LEqual
			AlphaToMask Off
			ColorMask 0

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#pragma multi_compile_instancing
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define ASE_FIXED_TESSELLATION
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define _SPECULAR_SETUP 1
			#define ASE_TESSELLATION 1
			#pragma require tessellation tessHW
			#pragma hull HullFunction
			#pragma domain DomainFunction
			#define _ALPHATEST_SHADOW_ON 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004


			#pragma multi_compile _ _CASTING_PUNCTUAL_LIGHT_SHADOW // @diogo: removed _vertex for POM node

			#pragma vertex vert
			#pragma fragment frag

			#if defined( _SPECULAR_SETUP ) && defined( ASE_LIGHTING_SIMPLE )
				#if defined( _SPECULARHIGHLIGHTS_OFF )
					#undef _SPECULAR_COLOR
				#else
					#define _SPECULAR_COLOR
				#endif
			#endif

			#define SHADERPASS SHADERPASS_SHADOWCASTER

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TANGENT
			#define ASE_NEEDS_VERT_NORMAL
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_POSITION


			#if defined(ASE_WRITE_DEPTH_CONSERVATIVE) && (SHADER_TARGET >= 45)
				#define ASE_SV_DEPTH SV_DepthLessEqual
				#define ASE_SV_POSITION_QUALIFIERS linear noperspective centroid
			#else
				#define ASE_SV_DEPTH SV_Depth
				#define ASE_SV_POSITION_QUALIFIERS
			#endif

			struct Attributes
			{
				float4 positionOS : POSITION;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _VDMUVs;
			float4 _BaseMap_ST;
			float4 _BaseColor;
			float4 _DetailAlbedoMap_ST;
			half4 _BaseColorVDM;
			float4 _SpecColor;
			int _Cull;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _SpecularStrength;
			half _NormalStrengthVDM;
			float _BumpScale;
			float _DetailNormalMapScale;
			float _AlphaCutoffShadow;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _ExtrudeAmount;
			float _DoubleSidedNormalMode;
			float _UseShadowThreshold;
			float _AlphaClip;
			float _Cutoff;
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
			#endif
			#ifdef ASE_TESSELLATION
				float _TessPhongStrength;
				float _TessValue;
				float _TessMin;
				float _TessMax;
				float _TessEdgeLength;
				float _TessMaxDisp;
			#endif
			CBUFFER_END

			#ifdef SCENEPICKINGPASS
				float4 _SelectionID;
			#endif

			#ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
			#endif

			sampler2D _VDMMap;
			sampler2D _BaseMap;


			float3 _LightDirection;
			float3 _LightPosition;

			float2 float2switchUVMode459( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
			{
				switch (m_switch) {
				default:
				case 0:
				return m_UV0;
				case 1:
				return m_UV1;
				case 2:
				return m_UV2;
				case 3:
				return m_UV3;
				}
			}
			

			PackedVaryings VertexFunction( Attributes input )
			{
				PackedVaryings output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO( output );

				float2 temp_output_334_0 = ( ( input.ase_texcoord.xy * (_VDMUVs).xy ) + (_VDMUVs).zw );
				float4 tex2DNode347 = tex2Dlod( _VDMMap, float4( temp_output_334_0, 0, 0.0) );
				float3 appendResult354 = (float3(tex2DNode347.r , tex2DNode347.b , tex2DNode347.g));
				float3 ase_tangentWS = TransformObjectToWorldDir( input.tangentOS.xyz );
				float3 ase_normalWS = TransformObjectToWorldNormal( input.normalOS );
				float ase_tangentSign = input.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				float3x3 ase_tangentToWorldFast = float3x3( ase_tangentWS.x, ase_bitangentWS.x, ase_normalWS.x, ase_tangentWS.y, ase_bitangentWS.y, ase_normalWS.y, ase_tangentWS.z, ase_bitangentWS.z, ase_normalWS.z );
				float3 tangentTobjectDir364 = mul( GetWorldToObjectMatrix(), float4( mul( ase_tangentToWorldFast, appendResult354 ), 0.0 ) ).xyz;
				float temp_output_368_0 =  (0.0 + ( _ExtrudeAmount - 0.0 ) * ( 5.0 - 0.0 ) / ( 100.0 - 0.0 ) );
				float3 VDMVertexOffset378 = ( tangentTobjectDir364 * temp_output_368_0 );
				
				output.ase_texcoord1.xy = input.ase_texcoord.xy;
				output.ase_texcoord1.zw = input.ase_texcoord1.xy;
				output.ase_texcoord2.xy = input.ase_texcoord2.xy;
				output.ase_texcoord2.zw = input.ase_texcoord3.xy;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = VDMVertexOffset378;
				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				input.normalOS = input.normalOS;
				input.tangentOS = input.tangentOS;

				float3 positionWS = TransformObjectToWorld( input.positionOS.xyz );
				float3 normalWS = TransformObjectToWorldDir(input.normalOS);

				#if _CASTING_PUNCTUAL_LIGHT_SHADOW
					float3 lightDirectionWS = normalize(_LightPosition - positionWS);
				#else
					float3 lightDirectionWS = _LightDirection;
				#endif

				float4 positionCS = ASE_ADJUST_CLIP_POSITION( TransformWorldToHClip(ApplyShadowBias(positionWS, normalWS, lightDirectionWS)) );

				//code for UNITY_REVERSED_Z is moved into Shadows.hlsl from 6000.0.22 and or higher
				positionCS = ApplyShadowClamping(positionCS);

				output.positionCS = positionCS;
				output.positionWS = positionWS;
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.tangentOS = input.tangentOS;
				output.ase_texcoord = input.ase_texcoord;
				output.ase_texcoord1 = input.ase_texcoord1;
				output.ase_texcoord2 = input.ase_texcoord2;
				output.ase_texcoord3 = input.ase_texcoord3;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				float tessValue = _TessValue; float tessMin = _TessMin; float tessMax = _TessMax;
				float edgeLength = _TessEdgeLength; float tessMaxDisp = _TessMaxDisp;
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
			}

			[domain("tri")]
			[partitioning("fractional_odd")]
			[outputtopology("triangle_cw")]
			[patchconstantfunc("TessellationFunction")]
			[outputcontrolpoints(3)]
			VertexControl HullFunction(InputPatch<VertexControl, 3> patch, uint id : SV_OutputControlPointID)
			{
				return patch[id];
			}

			[domain("tri")]
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.tangentOS = patch[0].tangentOS * bary.x + patch[1].tangentOS * bary.y + patch[2].tangentOS * bary.z;
				output.ase_texcoord = patch[0].ase_texcoord * bary.x + patch[1].ase_texcoord * bary.y + patch[2].ase_texcoord * bary.z;
				output.ase_texcoord1 = patch[0].ase_texcoord1 * bary.x + patch[1].ase_texcoord1 * bary.y + patch[2].ase_texcoord1 * bary.z;
				output.ase_texcoord2 = patch[0].ase_texcoord2 * bary.x + patch[1].ase_texcoord2 * bary.y + patch[2].ase_texcoord2 * bary.z;
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			half4 frag(	PackedVaryings input
						#if defined( ASE_WRITE_DEPTH )
						,out float outputDepth : ASE_SV_DEPTH
						#endif
						 ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID( input );
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( input );

				#if defined(MAIN_LIGHT_CALCULATE_SHADOWS) && defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					float4 shadowCoord = TransformWorldToShadowCoord(input.positionWS);
				#else
					float4 shadowCoord = float4(0, 0, 0, 0);
				#endif

				float3 PositionWS = input.positionWS;
				float3 PositionRWS = GetCameraRelativePositionWS( input.positionWS );
				float4 ShadowCoord = shadowCoord;
				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );

				float m_switch459 = _UVBase;
				float2 m_UV0459 = input.ase_texcoord1.xy;
				float2 m_UV1459 = input.ase_texcoord1.zw;
				float2 m_UV2459 = input.ase_texcoord2.xy;
				float2 m_UV3459 = input.ase_texcoord2.zw;
				float2 localfloat2switchUVMode459 = float2switchUVMode459( m_switch459 , m_UV0459 , m_UV1459 , m_UV2459 , m_UV3459 );
				float2 appendResult460 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult463 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST470 = ( ( localfloat2switchUVMode459 * appendResult460 ) + appendResult463 );
				float4 temp_output_2_0_g72710 = tex2D( _BaseMap, UV__BaseMap_ST470 );
				float temp_output_476_6 = (temp_output_2_0_g72710).a;
				float3 temp_output_102_0_g72709 = ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x );
				float3 normalizeResult79_g72709 = normalize( temp_output_102_0_g72709 );
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float dotResult472 = dot( normalizeResult79_g72709 , ase_viewDirSafeWS );
				float temp_output_477_0 = ( 1.0 - abs( dotResult472 ) );
				#ifdef UNITY_PASS_SHADOWCASTER
				float staticSwitch486 = 1.0;
				#else
				float staticSwitch486 = ( 1.0 - ( temp_output_477_0 * temp_output_477_0 ) );
				#endif
				float lerpResult492 = lerp( 1.0 , staticSwitch486 , _EnableClipGlancingAngle);
				float lerpResult511 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_476_6 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_476_6 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult492 ) , _AlphaClip);
				float Output_Alpha546 = lerpResult511;
				
				float Output_Alpha_Clip_Threshold545 = _Cutoff;
				
				float lerpResult680 = lerp( 0.01 , _AlphaCutoffShadow , _UseShadowThreshold);
				float Output_Alpha_Clip_Threshold_Shadow708 = lerpResult680;
				

				float Alpha = Output_Alpha546;
				#if defined( _ALPHATEST_ON )
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold545;
					float AlphaClipThresholdShadow = Output_Alpha_Clip_Threshold_Shadow708;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = input.positionCS.z;
				#endif

				#if defined( _ALPHATEST_ON )
					#if defined( _ALPHATEST_SHADOW_ON )
						AlphaDiscard( Alpha, AlphaClipThresholdShadow );
					#else
						AlphaDiscard( Alpha, AlphaClipThreshold );
					#endif
				#endif

				#if defined(LOD_FADE_CROSSFADE)
					LODFadeCrossFade( input.positionCS );
				#endif

				#if defined( ASE_WRITE_DEPTH )
					outputDepth = input.positionCS.z;
				#endif

				return 0;
			}
			ENDHLSL
		}

		
		Pass
		{
			
			Name "DepthOnly"
			Tags { "LightMode"="DepthOnly" }

			ZWrite On
			ColorMask R
			AlphaToMask Off

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#pragma multi_compile_instancing
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define ASE_FIXED_TESSELLATION
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define _SPECULAR_SETUP 1
			#define ASE_TESSELLATION 1
			#pragma require tessellation tessHW
			#pragma hull HullFunction
			#pragma domain DomainFunction
			#define _ALPHATEST_SHADOW_ON 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004


			#pragma vertex vert
			#pragma fragment frag

			#if defined( _SPECULAR_SETUP ) && defined( ASE_LIGHTING_SIMPLE )
				#if defined( _SPECULARHIGHLIGHTS_OFF )
					#undef _SPECULAR_COLOR
				#else
					#define _SPECULAR_COLOR
				#endif
			#endif

			#define SHADERPASS SHADERPASS_DEPTHONLY

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TANGENT
			#define ASE_NEEDS_VERT_NORMAL
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_POSITION


			#if defined(ASE_WRITE_DEPTH_CONSERVATIVE) && (SHADER_TARGET >= 45)
				#define ASE_SV_DEPTH SV_DepthLessEqual
				#define ASE_SV_POSITION_QUALIFIERS linear noperspective centroid
			#else
				#define ASE_SV_DEPTH SV_Depth
				#define ASE_SV_POSITION_QUALIFIERS
			#endif

			struct Attributes
			{
				float4 positionOS : POSITION;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _VDMUVs;
			float4 _BaseMap_ST;
			float4 _BaseColor;
			float4 _DetailAlbedoMap_ST;
			half4 _BaseColorVDM;
			float4 _SpecColor;
			int _Cull;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _SpecularStrength;
			half _NormalStrengthVDM;
			float _BumpScale;
			float _DetailNormalMapScale;
			float _AlphaCutoffShadow;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _ExtrudeAmount;
			float _DoubleSidedNormalMode;
			float _UseShadowThreshold;
			float _AlphaClip;
			float _Cutoff;
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
			#endif
			#ifdef ASE_TESSELLATION
				float _TessPhongStrength;
				float _TessValue;
				float _TessMin;
				float _TessMax;
				float _TessEdgeLength;
				float _TessMaxDisp;
			#endif
			CBUFFER_END

			#ifdef SCENEPICKINGPASS
				float4 _SelectionID;
			#endif

			#ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
			#endif

			sampler2D _VDMMap;
			sampler2D _BaseMap;


			float2 float2switchUVMode459( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
			{
				switch (m_switch) {
				default:
				case 0:
				return m_UV0;
				case 1:
				return m_UV1;
				case 2:
				return m_UV2;
				case 3:
				return m_UV3;
				}
			}
			

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				float2 temp_output_334_0 = ( ( input.ase_texcoord.xy * (_VDMUVs).xy ) + (_VDMUVs).zw );
				float4 tex2DNode347 = tex2Dlod( _VDMMap, float4( temp_output_334_0, 0, 0.0) );
				float3 appendResult354 = (float3(tex2DNode347.r , tex2DNode347.b , tex2DNode347.g));
				float3 ase_tangentWS = TransformObjectToWorldDir( input.tangentOS.xyz );
				float3 ase_normalWS = TransformObjectToWorldNormal( input.normalOS );
				float ase_tangentSign = input.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				float3x3 ase_tangentToWorldFast = float3x3( ase_tangentWS.x, ase_bitangentWS.x, ase_normalWS.x, ase_tangentWS.y, ase_bitangentWS.y, ase_normalWS.y, ase_tangentWS.z, ase_bitangentWS.z, ase_normalWS.z );
				float3 tangentTobjectDir364 = mul( GetWorldToObjectMatrix(), float4( mul( ase_tangentToWorldFast, appendResult354 ), 0.0 ) ).xyz;
				float temp_output_368_0 =  (0.0 + ( _ExtrudeAmount - 0.0 ) * ( 5.0 - 0.0 ) / ( 100.0 - 0.0 ) );
				float3 VDMVertexOffset378 = ( tangentTobjectDir364 * temp_output_368_0 );
				
				output.ase_texcoord1.xy = input.ase_texcoord.xy;
				output.ase_texcoord1.zw = input.ase_texcoord1.xy;
				output.ase_texcoord2.xy = input.ase_texcoord2.xy;
				output.ase_texcoord2.zw = input.ase_texcoord3.xy;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = VDMVertexOffset378;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				input.normalOS = input.normalOS;
				input.tangentOS = input.tangentOS;

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );

				output.positionCS = ASE_ADJUST_CLIP_POSITION( vertexInput.positionCS );
				output.positionWS = vertexInput.positionWS;
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.tangentOS = input.tangentOS;
				output.ase_texcoord = input.ase_texcoord;
				output.ase_texcoord1 = input.ase_texcoord1;
				output.ase_texcoord2 = input.ase_texcoord2;
				output.ase_texcoord3 = input.ase_texcoord3;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				float tessValue = _TessValue; float tessMin = _TessMin; float tessMax = _TessMax;
				float edgeLength = _TessEdgeLength; float tessMaxDisp = _TessMaxDisp;
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
			}

			[domain("tri")]
			[partitioning("fractional_odd")]
			[outputtopology("triangle_cw")]
			[patchconstantfunc("TessellationFunction")]
			[outputcontrolpoints(3)]
			VertexControl HullFunction(InputPatch<VertexControl, 3> patch, uint id : SV_OutputControlPointID)
			{
				return patch[id];
			}

			[domain("tri")]
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.tangentOS = patch[0].tangentOS * bary.x + patch[1].tangentOS * bary.y + patch[2].tangentOS * bary.z;
				output.ase_texcoord = patch[0].ase_texcoord * bary.x + patch[1].ase_texcoord * bary.y + patch[2].ase_texcoord * bary.z;
				output.ase_texcoord1 = patch[0].ase_texcoord1 * bary.x + patch[1].ase_texcoord1 * bary.y + patch[2].ase_texcoord1 * bary.z;
				output.ase_texcoord2 = patch[0].ase_texcoord2 * bary.x + patch[1].ase_texcoord2 * bary.y + patch[2].ase_texcoord2 * bary.z;
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			half4 frag(	PackedVaryings input
						#if defined( ASE_WRITE_DEPTH )
						,out float outputDepth : ASE_SV_DEPTH
						#endif
						 ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( input );

				#if defined(MAIN_LIGHT_CALCULATE_SHADOWS) && defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					float4 shadowCoord = TransformWorldToShadowCoord(input.positionWS);
				#else
					float4 shadowCoord = float4(0, 0, 0, 0);
				#endif

				float3 PositionWS = input.positionWS;
				float3 PositionRWS = GetCameraRelativePositionWS( input.positionWS );
				float4 ShadowCoord = shadowCoord;
				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );

				float m_switch459 = _UVBase;
				float2 m_UV0459 = input.ase_texcoord1.xy;
				float2 m_UV1459 = input.ase_texcoord1.zw;
				float2 m_UV2459 = input.ase_texcoord2.xy;
				float2 m_UV3459 = input.ase_texcoord2.zw;
				float2 localfloat2switchUVMode459 = float2switchUVMode459( m_switch459 , m_UV0459 , m_UV1459 , m_UV2459 , m_UV3459 );
				float2 appendResult460 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult463 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST470 = ( ( localfloat2switchUVMode459 * appendResult460 ) + appendResult463 );
				float4 temp_output_2_0_g72710 = tex2D( _BaseMap, UV__BaseMap_ST470 );
				float temp_output_476_6 = (temp_output_2_0_g72710).a;
				float3 temp_output_102_0_g72709 = ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x );
				float3 normalizeResult79_g72709 = normalize( temp_output_102_0_g72709 );
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float dotResult472 = dot( normalizeResult79_g72709 , ase_viewDirSafeWS );
				float temp_output_477_0 = ( 1.0 - abs( dotResult472 ) );
				#ifdef UNITY_PASS_SHADOWCASTER
				float staticSwitch486 = 1.0;
				#else
				float staticSwitch486 = ( 1.0 - ( temp_output_477_0 * temp_output_477_0 ) );
				#endif
				float lerpResult492 = lerp( 1.0 , staticSwitch486 , _EnableClipGlancingAngle);
				float lerpResult511 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_476_6 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_476_6 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult492 ) , _AlphaClip);
				float Output_Alpha546 = lerpResult511;
				
				float Output_Alpha_Clip_Threshold545 = _Cutoff;
				

				float Alpha = Output_Alpha546;
				#if defined( _ALPHATEST_ON )
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold545;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = input.positionCS.z;
				#endif

				#if defined( _ALPHATEST_ON )
					AlphaDiscard( Alpha, AlphaClipThreshold );
				#endif

				#if defined(LOD_FADE_CROSSFADE)
					LODFadeCrossFade( input.positionCS );
				#endif

				#if defined( ASE_WRITE_DEPTH )
					outputDepth = input.positionCS.z;
				#endif

				return 0;
			}
			ENDHLSL
		}

		
		Pass
		{
			
			Name "Meta"
			Tags { "LightMode"="Meta" }

			Cull Off

			HLSLPROGRAM
			#define ASE_GEOMETRY
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_FOG 1
			#define ASE_FIXED_TESSELLATION
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define _SPECULAR_SETUP 1
			#define ASE_TESSELLATION 1
			#pragma require tessellation tessHW
			#pragma hull HullFunction
			#pragma domain DomainFunction
			#define _ALPHATEST_SHADOW_ON 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#ifdef UNITY_COLORSPACE_GAMMA//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(2.0, 2.0, 2.0, 2.0)//ASE Color Space Def
			#else // Linear values//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(4.59479380, 4.59479380, 4.59479380, 2.0)//ASE Color Space Def
			#endif//ASE Color Space Def

			#pragma shader_feature EDITOR_VISUALIZATION

			#pragma vertex vert
			#pragma fragment frag

			#if defined( _SPECULAR_SETUP ) && defined( ASE_LIGHTING_SIMPLE )
				#if defined( _SPECULARHIGHLIGHTS_OFF )
					#undef _SPECULAR_COLOR
				#else
					#define _SPECULAR_COLOR
				#endif
			#endif

			#define SHADERPASS SHADERPASS_META

			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/MetaInput.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TANGENT
			#define ASE_NEEDS_VERT_NORMAL
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_POSITION


			struct Attributes
			{
				float4 positionOS : POSITION;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 texcoord : TEXCOORD0;
				float4 texcoord1 : TEXCOORD1;
				float4 texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				#ifdef EDITOR_VISUALIZATION
					float4 VizUV : TEXCOORD1;
					float4 LightCoord : TEXCOORD2;
				#endif
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _VDMUVs;
			float4 _BaseMap_ST;
			float4 _BaseColor;
			float4 _DetailAlbedoMap_ST;
			half4 _BaseColorVDM;
			float4 _SpecColor;
			int _Cull;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _SpecularStrength;
			half _NormalStrengthVDM;
			float _BumpScale;
			float _DetailNormalMapScale;
			float _AlphaCutoffShadow;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _ExtrudeAmount;
			float _DoubleSidedNormalMode;
			float _UseShadowThreshold;
			float _AlphaClip;
			float _Cutoff;
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
			#endif
			#ifdef ASE_TESSELLATION
				float _TessPhongStrength;
				float _TessValue;
				float _TessMin;
				float _TessMax;
				float _TessEdgeLength;
				float _TessMaxDisp;
			#endif
			CBUFFER_END

			#ifdef SCENEPICKINGPASS
				float4 _SelectionID;
			#endif

			#ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
			#endif

			sampler2D _VDMMap;
			sampler2D _BaseMap;
			sampler2D _MetallicGlossMap;
			sampler2D _DetailAlbedoMap;
			sampler2D _DetailMask;
			sampler2D _MainTexVDM;


			float2 float2switchUVMode459( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
			{
				switch (m_switch) {
				default:
				case 0:
				return m_UV0;
				case 1:
				return m_UV1;
				case 2:
				return m_UV2;
				case 3:
				return m_UV3;
				}
			}
			
			float2 float2switchUVMode727( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
			{
				switch (m_switch) {
				default:
				case 0:
				return m_UV0;
				case 1:
				return m_UV1;
				case 2:
				return m_UV2;
				case 3:
				return m_UV3;
				}
			}
			

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				float2 temp_output_334_0 = ( ( input.texcoord.xy * (_VDMUVs).xy ) + (_VDMUVs).zw );
				float4 tex2DNode347 = tex2Dlod( _VDMMap, float4( temp_output_334_0, 0, 0.0) );
				float3 appendResult354 = (float3(tex2DNode347.r , tex2DNode347.b , tex2DNode347.g));
				float3 ase_tangentWS = TransformObjectToWorldDir( input.tangentOS.xyz );
				float3 ase_normalWS = TransformObjectToWorldNormal( input.normalOS );
				float ase_tangentSign = input.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				float3x3 ase_tangentToWorldFast = float3x3( ase_tangentWS.x, ase_bitangentWS.x, ase_normalWS.x, ase_tangentWS.y, ase_bitangentWS.y, ase_normalWS.y, ase_tangentWS.z, ase_bitangentWS.z, ase_normalWS.z );
				float3 tangentTobjectDir364 = mul( GetWorldToObjectMatrix(), float4( mul( ase_tangentToWorldFast, appendResult354 ), 0.0 ) ).xyz;
				float temp_output_368_0 =  (0.0 + ( _ExtrudeAmount - 0.0 ) * ( 5.0 - 0.0 ) / ( 100.0 - 0.0 ) );
				float3 VDMVertexOffset378 = ( tangentTobjectDir364 * temp_output_368_0 );
				
				output.ase_texcoord3.xy = input.texcoord.xy;
				output.ase_texcoord3.zw = input.texcoord1.xy;
				output.ase_texcoord4.xy = input.texcoord2.xy;
				output.ase_texcoord4.zw = input.ase_texcoord3.xy;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = VDMVertexOffset378;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				input.normalOS = input.normalOS;
				input.tangentOS = input.tangentOS;

				#ifdef EDITOR_VISUALIZATION
					float2 VizUV = 0;
					float4 LightCoord = 0;
					UnityEditorVizData(input.positionOS.xyz, input.texcoord.xy, input.texcoord1.xy, input.texcoord2.xy, VizUV, LightCoord);
					output.VizUV = float4(VizUV, 0, 0);
					output.LightCoord = LightCoord;
				#endif

				output.positionCS = MetaVertexPosition( input.positionOS, input.texcoord1.xy, input.texcoord1.xy, unity_LightmapST, unity_DynamicLightmapST );
				output.positionWS = TransformObjectToWorld( input.positionOS.xyz );
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 texcoord : TEXCOORD0;
				float4 texcoord1 : TEXCOORD1;
				float4 texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.tangentOS = input.tangentOS;
				output.texcoord = input.texcoord;
				output.texcoord1 = input.texcoord1;
				output.texcoord2 = input.texcoord2;
				output.texcoord = input.texcoord;
				output.ase_texcoord3 = input.ase_texcoord3;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				float tessValue = _TessValue; float tessMin = _TessMin; float tessMax = _TessMax;
				float edgeLength = _TessEdgeLength; float tessMaxDisp = _TessMaxDisp;
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
			}

			[domain("tri")]
			[partitioning("fractional_odd")]
			[outputtopology("triangle_cw")]
			[patchconstantfunc("TessellationFunction")]
			[outputcontrolpoints(3)]
			VertexControl HullFunction(InputPatch<VertexControl, 3> patch, uint id : SV_OutputControlPointID)
			{
				return patch[id];
			}

			[domain("tri")]
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.tangentOS = patch[0].tangentOS * bary.x + patch[1].tangentOS * bary.y + patch[2].tangentOS * bary.z;
				output.texcoord = patch[0].texcoord * bary.x + patch[1].texcoord * bary.y + patch[2].texcoord * bary.z;
				output.texcoord1 = patch[0].texcoord1 * bary.x + patch[1].texcoord1 * bary.y + patch[2].texcoord1 * bary.z;
				output.texcoord2 = patch[0].texcoord2 * bary.x + patch[1].texcoord2 * bary.y + patch[2].texcoord2 * bary.z;
				output.texcoord = patch[0].texcoord * bary.x + patch[1].texcoord * bary.y + patch[2].texcoord * bary.z;
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			half4 frag(PackedVaryings input  ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( input );

				#if defined(MAIN_LIGHT_CALCULATE_SHADOWS) && defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					float4 shadowCoord = TransformWorldToShadowCoord(input.positionWS);
				#else
					float4 shadowCoord = float4(0, 0, 0, 0);
				#endif

				float3 PositionWS = input.positionWS;
				float3 PositionRWS = GetCameraRelativePositionWS( input.positionWS );
				float4 ShadowCoord = shadowCoord;

				float m_switch459 = _UVBase;
				float2 m_UV0459 = input.ase_texcoord3.xy;
				float2 m_UV1459 = input.ase_texcoord3.zw;
				float2 m_UV2459 = input.ase_texcoord4.xy;
				float2 m_UV3459 = input.ase_texcoord4.zw;
				float2 localfloat2switchUVMode459 = float2switchUVMode459( m_switch459 , m_UV0459 , m_UV1459 , m_UV2459 , m_UV3459 );
				float2 appendResult460 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult463 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST470 = ( ( localfloat2switchUVMode459 * appendResult460 ) + appendResult463 );
				float4 temp_output_2_0_g72710 = tex2D( _BaseMap, UV__BaseMap_ST470 );
				#ifdef UNITY_COLORSPACE_GAMMA
				float4 staticSwitch650 = float4( 0.2209163, 0.2209163, 0.2209163, 0.7790837 );
				#else
				float4 staticSwitch650 = float4( 0.04, 0.04, 0.04, 0.96 );
				#endif
				float temp_output_645_0 = (staticSwitch650).w;
				float3 temp_cast_0 = (temp_output_645_0).xxx;
				float4 temp_output_2_0_g72712 = tex2D( _MetallicGlossMap, UV__BaseMap_ST470 );
				float3 Output_Metallic706 = ( _Metallic * (temp_output_2_0_g72712).rgb );
				float m_switch727 = _UVDetail;
				float2 m_UV0727 = input.ase_texcoord3.xy;
				float2 m_UV1727 = input.ase_texcoord3.zw;
				float2 m_UV2727 = input.ase_texcoord4.xy;
				float2 m_UV3727 = input.ase_texcoord4.zw;
				float2 localfloat2switchUVMode727 = float2switchUVMode727( m_switch727 , m_UV0727 , m_UV1727 , m_UV2727 , m_UV3727 );
				float2 appendResult744 = (float2(_DetailAlbedoMap_ST.x , _DetailAlbedoMap_ST.y));
				float2 appendResult745 = (float2(_DetailAlbedoMap_ST.z , _DetailAlbedoMap_ST.w));
				float2 UV__DetailAlbedoMap_ST746 = ( ( localfloat2switchUVMode727 * appendResult744 ) + appendResult745 );
				float3 DetailMap781 = (tex2D( _DetailAlbedoMap, UV__DetailAlbedoMap_ST746 )).rgb;
				float3 lerpResult653 = lerp( DetailMap781 , ( DetailMap781 * (unity_ColorSpaceDouble).rgb ) , _DetailAlbedoMapScale);
				float DetailMask_A773 = tex2D( _DetailMask, UV__DetailAlbedoMap_ST746 ).a;
				float temp_output_2_0_g72711 = DetailMask_A773;
				float temp_output_3_0_g72711 = ( 1.0 - temp_output_2_0_g72711 );
				float3 appendResult7_g72711 = (float3(temp_output_3_0_g72711 , temp_output_3_0_g72711 , temp_output_3_0_g72711));
				float3 lerpResult678 = lerp( ( ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) * ( temp_cast_0 - ( temp_output_645_0 * Output_Metallic706 ) ) ) , ( ( ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) * ( temp_cast_0 - ( temp_output_645_0 * Output_Metallic706 ) ) ) * ( ( lerpResult653 * temp_output_2_0_g72711 ) + appendResult7_g72711 ) ) , _DETAIL_MULX2);
				float3 Output_Base_Color709 = lerpResult678;
				float2 temp_output_334_0 = ( ( input.ase_texcoord3.xy * (_VDMUVs).xy ) + (_VDMUVs).zw );
				float4 tex2DNode336 = tex2D( _MainTexVDM, temp_output_334_0 );
				float3 lerpResult339 = lerp( Output_Base_Color709 , ( (_BaseColorVDM).rgb * (tex2DNode336).rgb ) , tex2DNode336.a);
				float temp_output_368_0 =  (0.0 + ( _ExtrudeAmount - 0.0 ) * ( 5.0 - 0.0 ) / ( 100.0 - 0.0 ) );
				float VDMMask413 = ( 0.0 == temp_output_368_0 ? 0.0 : 1.0 );
				float3 lerpResult324 = lerp( Output_Base_Color709 , lerpResult339 , VDMMask413);
				float3 VDMBaseColor394 = lerpResult324;
				
				float temp_output_476_6 = (temp_output_2_0_g72710).a;
				float3 temp_output_102_0_g72709 = ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x );
				float3 normalizeResult79_g72709 = normalize( temp_output_102_0_g72709 );
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float dotResult472 = dot( normalizeResult79_g72709 , ase_viewDirSafeWS );
				float temp_output_477_0 = ( 1.0 - abs( dotResult472 ) );
				#ifdef UNITY_PASS_SHADOWCASTER
				float staticSwitch486 = 1.0;
				#else
				float staticSwitch486 = ( 1.0 - ( temp_output_477_0 * temp_output_477_0 ) );
				#endif
				float lerpResult492 = lerp( 1.0 , staticSwitch486 , _EnableClipGlancingAngle);
				float lerpResult511 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_476_6 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_476_6 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult492 ) , _AlphaClip);
				float Output_Alpha546 = lerpResult511;
				
				float Output_Alpha_Clip_Threshold545 = _Cutoff;
				

				float3 BaseColor = VDMBaseColor394;
				float3 Emission = 0;
				float Alpha = Output_Alpha546;
				#if defined( _ALPHATEST_ON )
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold545;
				#endif

				#if defined( _ALPHATEST_ON )
					AlphaDiscard( Alpha, AlphaClipThreshold );
				#endif

				MetaInput metaInput = (MetaInput)0;
				metaInput.Albedo = BaseColor;
				metaInput.Emission = Emission;
				#ifdef EDITOR_VISUALIZATION
					metaInput.VizUV = input.VizUV.xy;
					metaInput.LightCoord = input.LightCoord;
				#endif

				return UnityMetaFragment(metaInput);
			}
			ENDHLSL
		}

		
		Pass
		{
			
			Name "Universal2D"
			Tags { "LightMode"="Universal2D" }

			Blend One Zero
			ZWrite On
			ZTest LEqual
			Offset 0 , 0
			ColorMask RGBA

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_FOG 1
			#define ASE_FIXED_TESSELLATION
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define _SPECULAR_SETUP 1
			#define ASE_TESSELLATION 1
			#pragma require tessellation tessHW
			#pragma hull HullFunction
			#pragma domain DomainFunction
			#define _ALPHATEST_SHADOW_ON 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#ifdef UNITY_COLORSPACE_GAMMA//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(2.0, 2.0, 2.0, 2.0)//ASE Color Space Def
			#else // Linear values//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(4.59479380, 4.59479380, 4.59479380, 2.0)//ASE Color Space Def
			#endif//ASE Color Space Def


			#pragma vertex vert
			#pragma fragment frag

			#if defined( _SPECULAR_SETUP ) && defined( ASE_LIGHTING_SIMPLE )
				#if defined( _SPECULARHIGHLIGHTS_OFF )
					#undef _SPECULAR_COLOR
				#else
					#define _SPECULAR_COLOR
				#endif
			#endif

			#define SHADERPASS SHADERPASS_2D

			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TANGENT
			#define ASE_NEEDS_VERT_NORMAL
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_POSITION


			struct Attributes
			{
				float4 positionOS : POSITION;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _VDMUVs;
			float4 _BaseMap_ST;
			float4 _BaseColor;
			float4 _DetailAlbedoMap_ST;
			half4 _BaseColorVDM;
			float4 _SpecColor;
			int _Cull;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _SpecularStrength;
			half _NormalStrengthVDM;
			float _BumpScale;
			float _DetailNormalMapScale;
			float _AlphaCutoffShadow;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _ExtrudeAmount;
			float _DoubleSidedNormalMode;
			float _UseShadowThreshold;
			float _AlphaClip;
			float _Cutoff;
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
			#endif
			#ifdef ASE_TESSELLATION
				float _TessPhongStrength;
				float _TessValue;
				float _TessMin;
				float _TessMax;
				float _TessEdgeLength;
				float _TessMaxDisp;
			#endif
			CBUFFER_END

			#ifdef SCENEPICKINGPASS
				float4 _SelectionID;
			#endif

			#ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
			#endif

			sampler2D _VDMMap;
			sampler2D _BaseMap;
			sampler2D _MetallicGlossMap;
			sampler2D _DetailAlbedoMap;
			sampler2D _DetailMask;
			sampler2D _MainTexVDM;


			float2 float2switchUVMode459( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
			{
				switch (m_switch) {
				default:
				case 0:
				return m_UV0;
				case 1:
				return m_UV1;
				case 2:
				return m_UV2;
				case 3:
				return m_UV3;
				}
			}
			
			float2 float2switchUVMode727( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
			{
				switch (m_switch) {
				default:
				case 0:
				return m_UV0;
				case 1:
				return m_UV1;
				case 2:
				return m_UV2;
				case 3:
				return m_UV3;
				}
			}
			

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID( input );
				UNITY_TRANSFER_INSTANCE_ID( input, output );
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO( output );

				float2 temp_output_334_0 = ( ( input.ase_texcoord.xy * (_VDMUVs).xy ) + (_VDMUVs).zw );
				float4 tex2DNode347 = tex2Dlod( _VDMMap, float4( temp_output_334_0, 0, 0.0) );
				float3 appendResult354 = (float3(tex2DNode347.r , tex2DNode347.b , tex2DNode347.g));
				float3 ase_tangentWS = TransformObjectToWorldDir( input.tangentOS.xyz );
				float3 ase_normalWS = TransformObjectToWorldNormal( input.normalOS );
				float ase_tangentSign = input.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				float3x3 ase_tangentToWorldFast = float3x3( ase_tangentWS.x, ase_bitangentWS.x, ase_normalWS.x, ase_tangentWS.y, ase_bitangentWS.y, ase_normalWS.y, ase_tangentWS.z, ase_bitangentWS.z, ase_normalWS.z );
				float3 tangentTobjectDir364 = mul( GetWorldToObjectMatrix(), float4( mul( ase_tangentToWorldFast, appendResult354 ), 0.0 ) ).xyz;
				float temp_output_368_0 =  (0.0 + ( _ExtrudeAmount - 0.0 ) * ( 5.0 - 0.0 ) / ( 100.0 - 0.0 ) );
				float3 VDMVertexOffset378 = ( tangentTobjectDir364 * temp_output_368_0 );
				
				output.ase_texcoord1.xy = input.ase_texcoord.xy;
				output.ase_texcoord1.zw = input.ase_texcoord1.xy;
				output.ase_texcoord2.xy = input.ase_texcoord2.xy;
				output.ase_texcoord2.zw = input.ase_texcoord3.xy;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = VDMVertexOffset378;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				input.normalOS = input.normalOS;
				input.tangentOS = input.tangentOS;

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );

				output.positionCS = vertexInput.positionCS;
				output.positionWS = vertexInput.positionWS;
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.tangentOS = input.tangentOS;
				output.ase_texcoord = input.ase_texcoord;
				output.ase_texcoord1 = input.ase_texcoord1;
				output.ase_texcoord2 = input.ase_texcoord2;
				output.ase_texcoord3 = input.ase_texcoord3;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				float tessValue = _TessValue; float tessMin = _TessMin; float tessMax = _TessMax;
				float edgeLength = _TessEdgeLength; float tessMaxDisp = _TessMaxDisp;
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
			}

			[domain("tri")]
			[partitioning("fractional_odd")]
			[outputtopology("triangle_cw")]
			[patchconstantfunc("TessellationFunction")]
			[outputcontrolpoints(3)]
			VertexControl HullFunction(InputPatch<VertexControl, 3> patch, uint id : SV_OutputControlPointID)
			{
				return patch[id];
			}

			[domain("tri")]
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.tangentOS = patch[0].tangentOS * bary.x + patch[1].tangentOS * bary.y + patch[2].tangentOS * bary.z;
				output.ase_texcoord = patch[0].ase_texcoord * bary.x + patch[1].ase_texcoord * bary.y + patch[2].ase_texcoord * bary.z;
				output.ase_texcoord1 = patch[0].ase_texcoord1 * bary.x + patch[1].ase_texcoord1 * bary.y + patch[2].ase_texcoord1 * bary.z;
				output.ase_texcoord2 = patch[0].ase_texcoord2 * bary.x + patch[1].ase_texcoord2 * bary.y + patch[2].ase_texcoord2 * bary.z;
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			half4 frag(PackedVaryings input  ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID( input );
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( input );

				#if defined(MAIN_LIGHT_CALCULATE_SHADOWS) && defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					float4 shadowCoord = TransformWorldToShadowCoord(input.positionWS);
				#else
					float4 shadowCoord = float4(0, 0, 0, 0);
				#endif

				float3 PositionWS = input.positionWS;
				float3 PositionRWS = GetCameraRelativePositionWS( input.positionWS );
				float4 ShadowCoord = shadowCoord;

				float m_switch459 = _UVBase;
				float2 m_UV0459 = input.ase_texcoord1.xy;
				float2 m_UV1459 = input.ase_texcoord1.zw;
				float2 m_UV2459 = input.ase_texcoord2.xy;
				float2 m_UV3459 = input.ase_texcoord2.zw;
				float2 localfloat2switchUVMode459 = float2switchUVMode459( m_switch459 , m_UV0459 , m_UV1459 , m_UV2459 , m_UV3459 );
				float2 appendResult460 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult463 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST470 = ( ( localfloat2switchUVMode459 * appendResult460 ) + appendResult463 );
				float4 temp_output_2_0_g72710 = tex2D( _BaseMap, UV__BaseMap_ST470 );
				#ifdef UNITY_COLORSPACE_GAMMA
				float4 staticSwitch650 = float4( 0.2209163, 0.2209163, 0.2209163, 0.7790837 );
				#else
				float4 staticSwitch650 = float4( 0.04, 0.04, 0.04, 0.96 );
				#endif
				float temp_output_645_0 = (staticSwitch650).w;
				float3 temp_cast_0 = (temp_output_645_0).xxx;
				float4 temp_output_2_0_g72712 = tex2D( _MetallicGlossMap, UV__BaseMap_ST470 );
				float3 Output_Metallic706 = ( _Metallic * (temp_output_2_0_g72712).rgb );
				float m_switch727 = _UVDetail;
				float2 m_UV0727 = input.ase_texcoord1.xy;
				float2 m_UV1727 = input.ase_texcoord1.zw;
				float2 m_UV2727 = input.ase_texcoord2.xy;
				float2 m_UV3727 = input.ase_texcoord2.zw;
				float2 localfloat2switchUVMode727 = float2switchUVMode727( m_switch727 , m_UV0727 , m_UV1727 , m_UV2727 , m_UV3727 );
				float2 appendResult744 = (float2(_DetailAlbedoMap_ST.x , _DetailAlbedoMap_ST.y));
				float2 appendResult745 = (float2(_DetailAlbedoMap_ST.z , _DetailAlbedoMap_ST.w));
				float2 UV__DetailAlbedoMap_ST746 = ( ( localfloat2switchUVMode727 * appendResult744 ) + appendResult745 );
				float3 DetailMap781 = (tex2D( _DetailAlbedoMap, UV__DetailAlbedoMap_ST746 )).rgb;
				float3 lerpResult653 = lerp( DetailMap781 , ( DetailMap781 * (unity_ColorSpaceDouble).rgb ) , _DetailAlbedoMapScale);
				float DetailMask_A773 = tex2D( _DetailMask, UV__DetailAlbedoMap_ST746 ).a;
				float temp_output_2_0_g72711 = DetailMask_A773;
				float temp_output_3_0_g72711 = ( 1.0 - temp_output_2_0_g72711 );
				float3 appendResult7_g72711 = (float3(temp_output_3_0_g72711 , temp_output_3_0_g72711 , temp_output_3_0_g72711));
				float3 lerpResult678 = lerp( ( ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) * ( temp_cast_0 - ( temp_output_645_0 * Output_Metallic706 ) ) ) , ( ( ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) * ( temp_cast_0 - ( temp_output_645_0 * Output_Metallic706 ) ) ) * ( ( lerpResult653 * temp_output_2_0_g72711 ) + appendResult7_g72711 ) ) , _DETAIL_MULX2);
				float3 Output_Base_Color709 = lerpResult678;
				float2 temp_output_334_0 = ( ( input.ase_texcoord1.xy * (_VDMUVs).xy ) + (_VDMUVs).zw );
				float4 tex2DNode336 = tex2D( _MainTexVDM, temp_output_334_0 );
				float3 lerpResult339 = lerp( Output_Base_Color709 , ( (_BaseColorVDM).rgb * (tex2DNode336).rgb ) , tex2DNode336.a);
				float temp_output_368_0 =  (0.0 + ( _ExtrudeAmount - 0.0 ) * ( 5.0 - 0.0 ) / ( 100.0 - 0.0 ) );
				float VDMMask413 = ( 0.0 == temp_output_368_0 ? 0.0 : 1.0 );
				float3 lerpResult324 = lerp( Output_Base_Color709 , lerpResult339 , VDMMask413);
				float3 VDMBaseColor394 = lerpResult324;
				
				float temp_output_476_6 = (temp_output_2_0_g72710).a;
				float3 temp_output_102_0_g72709 = ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x );
				float3 normalizeResult79_g72709 = normalize( temp_output_102_0_g72709 );
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float dotResult472 = dot( normalizeResult79_g72709 , ase_viewDirSafeWS );
				float temp_output_477_0 = ( 1.0 - abs( dotResult472 ) );
				#ifdef UNITY_PASS_SHADOWCASTER
				float staticSwitch486 = 1.0;
				#else
				float staticSwitch486 = ( 1.0 - ( temp_output_477_0 * temp_output_477_0 ) );
				#endif
				float lerpResult492 = lerp( 1.0 , staticSwitch486 , _EnableClipGlancingAngle);
				float lerpResult511 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_476_6 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_476_6 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult492 ) , _AlphaClip);
				float Output_Alpha546 = lerpResult511;
				
				float Output_Alpha_Clip_Threshold545 = _Cutoff;
				

				float3 BaseColor = VDMBaseColor394;
				float Alpha = Output_Alpha546;
				#if defined( _ALPHATEST_ON )
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold545;
				#endif

				half4 color = half4(BaseColor, Alpha );

				#if defined( _ALPHATEST_ON )
					AlphaDiscard( Alpha, AlphaClipThreshold );
				#endif

				return color;
			}
			ENDHLSL
		}

		
		Pass
		{
			
			Name "DepthNormals"
			Tags { "LightMode"="DepthNormals" }

			ZWrite On
			Blend One Zero
			ZTest LEqual
			ZWrite On

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#pragma multi_compile_instancing
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define ASE_FIXED_TESSELLATION
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define _SPECULAR_SETUP 1
			#define ASE_TESSELLATION 1
			#pragma require tessellation tessHW
			#pragma hull HullFunction
			#pragma domain DomainFunction
			#define _ALPHATEST_SHADOW_ON 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004


			#pragma vertex vert
			#pragma fragment frag

			#if defined( _SPECULAR_SETUP ) && defined( ASE_LIGHTING_SIMPLE )
				#if defined( _SPECULARHIGHLIGHTS_OFF )
					#undef _SPECULAR_COLOR
				#else
					#define _SPECULAR_COLOR
				#endif
			#endif

			#define SHADERPASS SHADERPASS_DEPTHNORMALSONLY
			//#define SHADERPASS SHADERPASS_DEPTHNORMALS

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/RenderingLayers.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#if defined( UNITY_INSTANCING_ENABLED ) && defined( ASE_INSTANCED_TERRAIN ) && ( defined(_TERRAIN_INSTANCED_PERPIXEL_NORMAL) || defined(_INSTANCEDTERRAINNORMALS_PIXEL) )
				#define ENABLE_TERRAIN_PERPIXEL_NORMAL
			#endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TANGENT
			#define ASE_NEEDS_VERT_NORMAL
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_POSITION


			#if defined(ASE_WRITE_DEPTH_CONSERVATIVE) && (SHADER_TARGET >= 45)
				#define ASE_SV_DEPTH SV_DepthLessEqual
				#define ASE_SV_POSITION_QUALIFIERS linear noperspective centroid
			#else
				#define ASE_SV_DEPTH SV_Depth
				#define ASE_SV_POSITION_QUALIFIERS
			#endif

			struct Attributes
			{
				float4 positionOS : POSITION;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				half4 texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				half3 normalWS : TEXCOORD1;
				float4 tangentWS : TEXCOORD2; // holds terrainUV ifdef ENABLE_TERRAIN_PERPIXEL_NORMAL
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _VDMUVs;
			float4 _BaseMap_ST;
			float4 _BaseColor;
			float4 _DetailAlbedoMap_ST;
			half4 _BaseColorVDM;
			float4 _SpecColor;
			int _Cull;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _SpecularStrength;
			half _NormalStrengthVDM;
			float _BumpScale;
			float _DetailNormalMapScale;
			float _AlphaCutoffShadow;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _ExtrudeAmount;
			float _DoubleSidedNormalMode;
			float _UseShadowThreshold;
			float _AlphaClip;
			float _Cutoff;
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
			#endif
			#ifdef ASE_TESSELLATION
				float _TessPhongStrength;
				float _TessValue;
				float _TessMin;
				float _TessMax;
				float _TessEdgeLength;
				float _TessMaxDisp;
			#endif
			CBUFFER_END

			#ifdef SCENEPICKINGPASS
				float4 _SelectionID;
			#endif

			#ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
			#endif

			sampler2D _VDMMap;
			sampler2D _BumpMap;
			sampler2D _DetailNormalMap;
			sampler2D _DetailMask;
			sampler2D _BumpMapVDM;
			sampler2D _MainTexVDM;
			sampler2D _BaseMap;


			float2 float2switchUVMode459( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
			{
				switch (m_switch) {
				default:
				case 0:
				return m_UV0;
				case 1:
				return m_UV1;
				case 2:
				return m_UV2;
				case 3:
				return m_UV3;
				}
			}
			
			float2 float2switchUVMode727( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
			{
				switch (m_switch) {
				default:
				case 0:
				return m_UV0;
				case 1:
				return m_UV1;
				case 2:
				return m_UV2;
				case 3:
				return m_UV3;
				}
			}
			
			float3 _NormalModefloat3switch( float m_switch, float3 m_Flip, float3 m_Mirror, float3 m_None )
			{
				switch (m_switch) {
					case 0:
						return m_Flip;
					case 1:
						return m_Mirror;
					default:
					case 2:
						return m_None;
				}
			}
			

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				float2 temp_output_334_0 = ( ( input.texcoord.xy * (_VDMUVs).xy ) + (_VDMUVs).zw );
				float4 tex2DNode347 = tex2Dlod( _VDMMap, float4( temp_output_334_0, 0, 0.0) );
				float3 appendResult354 = (float3(tex2DNode347.r , tex2DNode347.b , tex2DNode347.g));
				float3 ase_tangentWS = TransformObjectToWorldDir( input.tangentOS.xyz );
				float3 ase_normalWS = TransformObjectToWorldNormal( input.normalOS );
				float ase_tangentSign = input.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				float3x3 ase_tangentToWorldFast = float3x3( ase_tangentWS.x, ase_bitangentWS.x, ase_normalWS.x, ase_tangentWS.y, ase_bitangentWS.y, ase_normalWS.y, ase_tangentWS.z, ase_bitangentWS.z, ase_normalWS.z );
				float3 tangentTobjectDir364 = mul( GetWorldToObjectMatrix(), float4( mul( ase_tangentToWorldFast, appendResult354 ), 0.0 ) ).xyz;
				float temp_output_368_0 =  (0.0 + ( _ExtrudeAmount - 0.0 ) * ( 5.0 - 0.0 ) / ( 100.0 - 0.0 ) );
				float3 VDMVertexOffset378 = ( tangentTobjectDir364 * temp_output_368_0 );
				
				output.ase_texcoord3.xy = input.texcoord.xy;
				output.ase_texcoord3.zw = input.ase_texcoord1.xy;
				output.ase_texcoord4.xy = input.ase_texcoord2.xy;
				output.ase_texcoord4.zw = input.ase_texcoord3.xy;
				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = VDMVertexOffset378;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				input.normalOS = input.normalOS;
				input.tangentOS = input.tangentOS;

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );
				VertexNormalInputs normalInput = GetVertexNormalInputs( input.normalOS, input.tangentOS );

				output.positionCS = ASE_ADJUST_CLIP_POSITION( vertexInput.positionCS );
				output.positionWS = vertexInput.positionWS;
				output.normalWS = normalInput.normalWS;
				output.tangentWS = float4( normalInput.tangentWS, ( input.tangentOS.w > 0.0 ? 1.0 : -1.0 ) * GetOddNegativeScale() );

				#if defined( ENABLE_TERRAIN_PERPIXEL_NORMAL )
					output.tangentWS.zw = input.texcoord.xy;
					output.tangentWS.xy = input.texcoord.xy * unity_LightmapST.xy + unity_LightmapST.zw;
				#endif
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.tangentOS = input.tangentOS;
				output.texcoord = input.texcoord;
				output.texcoord = input.texcoord;
				output.ase_texcoord1 = input.ase_texcoord1;
				output.ase_texcoord2 = input.ase_texcoord2;
				output.ase_texcoord3 = input.ase_texcoord3;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				float tessValue = _TessValue; float tessMin = _TessMin; float tessMax = _TessMax;
				float edgeLength = _TessEdgeLength; float tessMaxDisp = _TessMaxDisp;
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
			}

			[domain("tri")]
			[partitioning("fractional_odd")]
			[outputtopology("triangle_cw")]
			[patchconstantfunc("TessellationFunction")]
			[outputcontrolpoints(3)]
			VertexControl HullFunction(InputPatch<VertexControl, 3> patch, uint id : SV_OutputControlPointID)
			{
				return patch[id];
			}

			[domain("tri")]
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.tangentOS = patch[0].tangentOS * bary.x + patch[1].tangentOS * bary.y + patch[2].tangentOS * bary.z;
				output.texcoord = patch[0].texcoord * bary.x + patch[1].texcoord * bary.y + patch[2].texcoord * bary.z;
				output.texcoord = patch[0].texcoord * bary.x + patch[1].texcoord * bary.y + patch[2].texcoord * bary.z;
				output.ase_texcoord1 = patch[0].ase_texcoord1 * bary.x + patch[1].ase_texcoord1 * bary.y + patch[2].ase_texcoord1 * bary.z;
				output.ase_texcoord2 = patch[0].ase_texcoord2 * bary.x + patch[1].ase_texcoord2 * bary.y + patch[2].ase_texcoord2 * bary.z;
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			void frag(	PackedVaryings input
						, out half4 outNormalWS : SV_Target0
						#if defined( ASE_WRITE_DEPTH )
						,out float outputDepth : ASE_SV_DEPTH
						#endif
						#ifdef _WRITE_RENDERING_LAYERS
						#if ( UNITY_VERSION >= 60020000 )
						, out uint outRenderingLayers : SV_Target1
						#else
						, out float4 outRenderingLayers : SV_Target1
						#endif
						#endif
						, uint ase_vface : SV_IsFrontFace )
			{
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( input );

				#if defined(MAIN_LIGHT_CALCULATE_SHADOWS) && defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					float4 shadowCoord = TransformWorldToShadowCoord(input.positionWS);
				#else
					float4 shadowCoord = float4(0, 0, 0, 0);
				#endif

				// @diogo: mikktspace compliant
				float renormFactor = 1.0 / max( FLT_MIN, length( input.normalWS ) );

				float3 PositionWS = input.positionWS;
				float3 PositionRWS = GetCameraRelativePositionWS( input.positionWS );
				float4 ShadowCoord = shadowCoord;
				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );
				float3 TangentWS = input.tangentWS.xyz * renormFactor;
				float3 BitangentWS = cross( input.normalWS, input.tangentWS.xyz ) * input.tangentWS.w * renormFactor;
				float3 NormalWS = input.normalWS * renormFactor;

				#if defined( ENABLE_TERRAIN_PERPIXEL_NORMAL )
					float2 sampleCoords = (input.tangentWS.zw / _TerrainHeightmapRecipSize.zw + 0.5f) * _TerrainHeightmapRecipSize.xy;
					NormalWS = TransformObjectToWorldNormal(normalize(SAMPLE_TEXTURE2D(_TerrainNormalmapTexture, sampler_TerrainNormalmapTexture, sampleCoords).rgb * 2 - 1));
					TangentWS = -cross(GetObjectToWorldMatrix()._13_23_33, NormalWS);
					BitangentWS = cross(NormalWS, -TangentWS);
				#endif

				float m_switch459 = _UVBase;
				float2 m_UV0459 = input.ase_texcoord3.xy;
				float2 m_UV1459 = input.ase_texcoord3.zw;
				float2 m_UV2459 = input.ase_texcoord4.xy;
				float2 m_UV3459 = input.ase_texcoord4.zw;
				float2 localfloat2switchUVMode459 = float2switchUVMode459( m_switch459 , m_UV0459 , m_UV1459 , m_UV2459 , m_UV3459 );
				float2 appendResult460 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult463 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST470 = ( ( localfloat2switchUVMode459 * appendResult460 ) + appendResult463 );
				float3 unpack663 = UnpackNormalScale( tex2D( _BumpMap, UV__BaseMap_ST470 ), _BumpScale );
				unpack663.z = lerp( 1, unpack663.z, saturate(_BumpScale) );
				float m_switch727 = _UVDetail;
				float2 m_UV0727 = input.ase_texcoord3.xy;
				float2 m_UV1727 = input.ase_texcoord3.zw;
				float2 m_UV2727 = input.ase_texcoord4.xy;
				float2 m_UV3727 = input.ase_texcoord4.zw;
				float2 localfloat2switchUVMode727 = float2switchUVMode727( m_switch727 , m_UV0727 , m_UV1727 , m_UV2727 , m_UV3727 );
				float2 appendResult744 = (float2(_DetailAlbedoMap_ST.x , _DetailAlbedoMap_ST.y));
				float2 appendResult745 = (float2(_DetailAlbedoMap_ST.z , _DetailAlbedoMap_ST.w));
				float2 UV__DetailAlbedoMap_ST746 = ( ( localfloat2switchUVMode727 * appendResult744 ) + appendResult745 );
				float3 unpack672 = UnpackNormalScale( tex2D( _DetailNormalMap, UV__DetailAlbedoMap_ST746 ), _DetailNormalMapScale );
				unpack672.z = lerp( 1, unpack672.z, saturate(_DetailNormalMapScale) );
				float2 weightedBlendVar686 = float2( 0.5,0.5 );
				float3 weightedBlend686 = ( weightedBlendVar686.x*unpack663 + weightedBlendVar686.y*unpack672 );
				float DetailMask_A773 = tex2D( _DetailMask, UV__DetailAlbedoMap_ST746 ).a;
				float3 lerpResult684 = lerp( unpack663 , weightedBlend686 , DetailMask_A773);
				float ENABLE_DETAIL661 = _DETAIL_MULX2;
				float3 lerpResult692 = lerp( unpack663 , lerpResult684 , ENABLE_DETAIL661);
				float m_switch835 = _DoubleSidedNormalMode;
				float3 m_Flip835 = float3( -1, -1, -1 );
				float3 m_Mirror835 = float3( 1, 1, -1 );
				float3 m_None835 = float3( 1, 1, 1 );
				float3 local_NormalModefloat3switch835 = _NormalModefloat3switch( m_switch835 , m_Flip835 , m_Mirror835 , m_None835 );
				float3 switchResult696 = (((ase_vface>0)?(lerpResult692):(( lerpResult692 * local_NormalModefloat3switch835 ))));
				float3 Output_Normal707 = switchResult696;
				float2 temp_output_334_0 = ( ( input.ase_texcoord3.xy * (_VDMUVs).xy ) + (_VDMUVs).zw );
				float3 unpack360 = UnpackNormalScale( tex2D( _BumpMapVDM, temp_output_334_0 ), _NormalStrengthVDM );
				unpack360.z = lerp( 1, unpack360.z, saturate(_NormalStrengthVDM) );
				float4 tex2DNode336 = tex2D( _MainTexVDM, temp_output_334_0 );
				float BaseMap_Alpha365 = tex2DNode336.a;
				float3 lerpResult357 = lerp( Output_Normal707 , (unpack360).yxz , BaseMap_Alpha365);
				float3 normalizeResult358 = normalize( lerpResult357 );
				float3 break356 = normalizeResult358;
				float3 appendResult346 = (float3(break356.x , break356.y , ( break356.z + 0.001 )));
				float temp_output_368_0 =  (0.0 + ( _ExtrudeAmount - 0.0 ) * ( 5.0 - 0.0 ) / ( 100.0 - 0.0 ) );
				float VDMMask413 = ( 0.0 == temp_output_368_0 ? 0.0 : 1.0 );
				float3 lerpResult361 = lerp( Output_Normal707 , appendResult346 , VDMMask413);
				float3 VDMNormal379 = lerpResult361;
				
				float4 temp_output_2_0_g72710 = tex2D( _BaseMap, UV__BaseMap_ST470 );
				float temp_output_476_6 = (temp_output_2_0_g72710).a;
				float3 temp_output_102_0_g72709 = ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x );
				float3 normalizeResult79_g72709 = normalize( temp_output_102_0_g72709 );
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float dotResult472 = dot( normalizeResult79_g72709 , ase_viewDirSafeWS );
				float temp_output_477_0 = ( 1.0 - abs( dotResult472 ) );
				#ifdef UNITY_PASS_SHADOWCASTER
				float staticSwitch486 = 1.0;
				#else
				float staticSwitch486 = ( 1.0 - ( temp_output_477_0 * temp_output_477_0 ) );
				#endif
				float lerpResult492 = lerp( 1.0 , staticSwitch486 , _EnableClipGlancingAngle);
				float lerpResult511 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_476_6 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_476_6 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult492 ) , _AlphaClip);
				float Output_Alpha546 = lerpResult511;
				
				float Output_Alpha_Clip_Threshold545 = _Cutoff;
				

				float3 Normal = VDMNormal379;
				float Alpha = Output_Alpha546;
				#if defined( _ALPHATEST_ON )
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold545;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = input.positionCS.z;
				#endif

				#if defined( _ALPHATEST_ON )
					AlphaDiscard( Alpha, AlphaClipThreshold );
				#endif

				#if defined(LOD_FADE_CROSSFADE)
					LODFadeCrossFade( input.positionCS );
				#endif

				#if defined( ASE_WRITE_DEPTH )
					outputDepth = input.positionCS.z;
				#endif

				#if defined(_GBUFFER_NORMALS_OCT)
					float2 octNormalWS = PackNormalOctQuadEncode(NormalWS);
					float2 remappedOctNormalWS = saturate(octNormalWS * 0.5 + 0.5);
					half3 packedNormalWS = PackFloat2To888(remappedOctNormalWS);
					outNormalWS = half4(packedNormalWS, 0.0);
				#else
					#if defined(_NORMALMAP)
						#if _NORMAL_DROPOFF_TS
							float3 normalWS = TransformTangentToWorld(Normal, half3x3(TangentWS, BitangentWS, NormalWS));
						#elif _NORMAL_DROPOFF_OS
							float3 normalWS = TransformObjectToWorldNormal(Normal);
						#elif _NORMAL_DROPOFF_WS
							float3 normalWS = Normal;
						#endif
					#else
						float3 normalWS = NormalWS;
					#endif
					outNormalWS = half4(NormalizeNormalPerPixel(normalWS), 0.0);
				#endif

				#ifdef _WRITE_RENDERING_LAYERS
					#if ( UNITY_VERSION >= 60020000 )
					outRenderingLayers = EncodeMeshRenderingLayer();
					#else
					uint renderingLayers = GetMeshRenderingLayer();
					outRenderingLayers = float4( EncodeMeshRenderingLayer( renderingLayers ), 0, 0, 0 );
					#endif
				#endif
			}
			ENDHLSL
		}

		
		Pass
		{
			
			Name "GBuffer"
			Tags { "LightMode"="UniversalGBuffer" }

			Blend One Zero
			ZWrite On
			ZTest LEqual
			Offset 0 , 0
			ColorMask RGBA
			

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#pragma shader_feature_local_fragment _RECEIVE_SHADOWS_OFF
			#pragma shader_feature_local_fragment _SPECULARHIGHLIGHTS_OFF
			#pragma shader_feature_local_fragment _ENVIRONMENTREFLECTIONS_OFF
			#pragma multi_compile_instancing
			#pragma instancing_options renderinglayer
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#define ASE_FIXED_TESSELLATION
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define _SPECULAR_SETUP 1
			#define ASE_TESSELLATION 1
			#pragma require tessellation tessHW
			#pragma hull HullFunction
			#pragma domain DomainFunction
			#define _ALPHATEST_SHADOW_ON 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#ifdef UNITY_COLORSPACE_GAMMA//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(2.0, 2.0, 2.0, 2.0)//ASE Color Space Def
			#else // Linear values//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(4.59479380, 4.59479380, 4.59479380, 2.0)//ASE Color Space Def
			#endif//ASE Color Space Def


			// Deferred Rendering Path does not support the OpenGL-based graphics API:
			// Desktop OpenGL, OpenGL ES 3.0, WebGL 2.0.
			#pragma exclude_renderers glcore gles3 

			#pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
			#if ( UNITY_VERSION >= 60000058 )
			#pragma multi_compile _ EVALUATE_SH_MIXED EVALUATE_SH_VERTEX
			#endif
			#pragma multi_compile_fragment _ _REFLECTION_PROBE_BLENDING
			#pragma multi_compile_fragment _ _REFLECTION_PROBE_BOX_PROJECTION
			#pragma multi_compile_fragment _ _SHADOWS_SOFT _SHADOWS_SOFT_LOW _SHADOWS_SOFT_MEDIUM _SHADOWS_SOFT_HIGH
			#if ( UNITY_VERSION >= 60030000 )
			#pragma multi_compile_fragment _ _SCREEN_SPACE_IRRADIANCE
			#endif
			#pragma multi_compile_fragment _ _DBUFFER_MRT1 _DBUFFER_MRT2 _DBUFFER_MRT3
			#pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
			#pragma multi_compile_fragment _ _RENDER_PASS_ENABLED
			#if ( UNITY_VERSION >= 60010000 )
			#pragma multi_compile _ _CLUSTER_LIGHT_LOOP
			#endif

			#pragma multi_compile _ LIGHTMAP_SHADOW_MIXING
			#pragma multi_compile _ _MIXED_LIGHTING_SUBTRACTIVE
			#pragma multi_compile _ SHADOWS_SHADOWMASK
			#pragma multi_compile _ DIRLIGHTMAP_COMBINED
			#pragma multi_compile _ USE_LEGACY_LIGHTMAPS
			#pragma multi_compile _ LIGHTMAP_ON
			#if ( UNITY_VERSION >= 60010000 )
			#pragma multi_compile _ LIGHTMAP_BICUBIC_SAMPLING
			#endif
			#if ( UNITY_VERSION >= 60030000 )
			#pragma multi_compile_fragment _ REFLECTION_PROBE_ROTATION
			#endif
			#pragma multi_compile _ DYNAMICLIGHTMAP_ON

			#pragma vertex vert
			#pragma fragment frag

			#if defined( _SPECULAR_SETUP ) && defined( ASE_LIGHTING_SIMPLE )
				#if defined( _SPECULARHIGHLIGHTS_OFF )
					#undef _SPECULAR_COLOR
				#else
					#define _SPECULAR_COLOR
				#endif
			#endif

			#define SHADERPASS SHADERPASS_GBUFFER

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/RenderingLayers.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ProbeVolumeVariants.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Shadows.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DBuffer.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#if ( UNITY_VERSION >= 60030016 && UNITY_VERSION < 60040000 ) || ( UNITY_VERSION >= 60040010 )
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/GBufferOutputFormat.hlsl"
			#endif

			#if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#if defined( UNITY_INSTANCING_ENABLED ) && defined( ASE_INSTANCED_TERRAIN ) && ( defined(_TERRAIN_INSTANCED_PERPIXEL_NORMAL) || defined(_INSTANCEDTERRAINNORMALS_PIXEL) )
				#define ENABLE_TERRAIN_PERPIXEL_NORMAL
			#endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TANGENT
			#define ASE_NEEDS_VERT_NORMAL
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_FRAG_WORLD_VIEW_DIR


			#if defined(ASE_WRITE_DEPTH_CONSERVATIVE) && (SHADER_TARGET >= 45)
				#define ASE_SV_DEPTH SV_DepthLessEqual
				#define ASE_SV_POSITION_QUALIFIERS linear noperspective centroid
			#else
				#define ASE_SV_DEPTH SV_Depth
				#define ASE_SV_POSITION_QUALIFIERS
			#endif

			struct Attributes
			{
				float4 positionOS : POSITION;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 texcoord : TEXCOORD0;
				#if defined(LIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES1)
					float4 texcoord1 : TEXCOORD1;
				#endif
				#if defined(DYNAMICLIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES2)
					float4 texcoord2 : TEXCOORD2;
				#endif
				float4 ase_texcoord3 : TEXCOORD3;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				half3 normalWS : TEXCOORD1;
				float4 tangentWS : TEXCOORD2; // holds terrainUV ifdef ENABLE_TERRAIN_PERPIXEL_NORMAL
				float4 lightmapUVOrVertexSH : TEXCOORD3;
				#if defined(ASE_FOG) || defined(_ADDITIONAL_LIGHTS_VERTEX)
					half4 fogFactorAndVertexLight : TEXCOORD4;
				#endif
				#if defined(DYNAMICLIGHTMAP_ON)
					float2 dynamicLightmapUV : TEXCOORD5;
				#endif
				#if defined(USE_APV_PROBE_OCCLUSION)
					float4 probeOcclusion : TEXCOORD6;
				#endif
				float4 ase_texcoord7 : TEXCOORD7;
				float4 ase_texcoord8 : TEXCOORD8;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _VDMUVs;
			float4 _BaseMap_ST;
			float4 _BaseColor;
			float4 _DetailAlbedoMap_ST;
			half4 _BaseColorVDM;
			float4 _SpecColor;
			int _Cull;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _SpecularStrength;
			half _NormalStrengthVDM;
			float _BumpScale;
			float _DetailNormalMapScale;
			float _AlphaCutoffShadow;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _ExtrudeAmount;
			float _DoubleSidedNormalMode;
			float _UseShadowThreshold;
			float _AlphaClip;
			float _Cutoff;
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
			#endif
			#ifdef ASE_TESSELLATION
				float _TessPhongStrength;
				float _TessValue;
				float _TessMin;
				float _TessMax;
				float _TessEdgeLength;
				float _TessMaxDisp;
			#endif
			CBUFFER_END

			#ifdef SCENEPICKINGPASS
				float4 _SelectionID;
			#endif

			#ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
			#endif

			sampler2D _VDMMap;
			sampler2D _BaseMap;
			sampler2D _MetallicGlossMap;
			sampler2D _DetailAlbedoMap;
			sampler2D _DetailMask;
			sampler2D _MainTexVDM;
			sampler2D _BumpMap;
			sampler2D _DetailNormalMap;
			sampler2D _BumpMapVDM;
			sampler2D _SpecGlossMap;
			sampler2D _OcclusionMap;


			#if ( UNITY_VERSION >= 60010000 )
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/GBufferOutput.hlsl"
			#else
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/UnityGBuffer.hlsl"
			#endif

			float2 float2switchUVMode459( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
			{
				switch (m_switch) {
				default:
				case 0:
				return m_UV0;
				case 1:
				return m_UV1;
				case 2:
				return m_UV2;
				case 3:
				return m_UV3;
				}
			}
			
			float2 float2switchUVMode727( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
			{
				switch (m_switch) {
				default:
				case 0:
				return m_UV0;
				case 1:
				return m_UV1;
				case 2:
				return m_UV2;
				case 3:
				return m_UV3;
				}
			}
			
			float3 _NormalModefloat3switch( float m_switch, float3 m_Flip, float3 m_Mirror, float3 m_None )
			{
				switch (m_switch) {
					case 0:
						return m_Flip;
					case 1:
						return m_Mirror;
					default:
					case 2:
						return m_None;
				}
			}
			

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				float2 temp_output_334_0 = ( ( input.texcoord.xy * (_VDMUVs).xy ) + (_VDMUVs).zw );
				float4 tex2DNode347 = tex2Dlod( _VDMMap, float4( temp_output_334_0, 0, 0.0) );
				float3 appendResult354 = (float3(tex2DNode347.r , tex2DNode347.b , tex2DNode347.g));
				float3 ase_tangentWS = TransformObjectToWorldDir( input.tangentOS.xyz );
				float3 ase_normalWS = TransformObjectToWorldNormal( input.normalOS );
				float ase_tangentSign = input.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				float3x3 ase_tangentToWorldFast = float3x3( ase_tangentWS.x, ase_bitangentWS.x, ase_normalWS.x, ase_tangentWS.y, ase_bitangentWS.y, ase_normalWS.y, ase_tangentWS.z, ase_bitangentWS.z, ase_normalWS.z );
				float3 tangentTobjectDir364 = mul( GetWorldToObjectMatrix(), float4( mul( ase_tangentToWorldFast, appendResult354 ), 0.0 ) ).xyz;
				float temp_output_368_0 =  (0.0 + ( _ExtrudeAmount - 0.0 ) * ( 5.0 - 0.0 ) / ( 100.0 - 0.0 ) );
				float3 VDMVertexOffset378 = ( tangentTobjectDir364 * temp_output_368_0 );
				
				output.ase_texcoord7.xy = input.texcoord.xy;
				output.ase_texcoord7.zw = input.texcoord1.xy;
				output.ase_texcoord8.xy = input.texcoord2.xy;
				output.ase_texcoord8.zw = input.ase_texcoord3.xy;
				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = VDMVertexOffset378;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				input.normalOS = input.normalOS;
				input.tangentOS = input.tangentOS;

				#ifdef ASE_CUSTOM_MOTION_VECTOR
					// Declared so the Motion Vector output port surfaces on the master node; only consumed by the motion vector passes.
					float3 aseCustomMotionVector = float3(0, 0, 0);
				#endif

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );
				VertexNormalInputs normalInput = GetVertexNormalInputs( input.normalOS, input.tangentOS );

				OUTPUT_LIGHTMAP_UV(input.texcoord1, unity_LightmapST, output.lightmapUVOrVertexSH.xy);
				#if defined(DYNAMICLIGHTMAP_ON)
					output.dynamicLightmapUV.xy = input.texcoord2.xy * unity_DynamicLightmapST.xy + unity_DynamicLightmapST.zw;
				#endif
				OUTPUT_SH4(vertexInput.positionWS, normalInput.normalWS.xyz, GetWorldSpaceNormalizeViewDir(vertexInput.positionWS), output.lightmapUVOrVertexSH.xyz, output.probeOcclusion);

				#if defined(ASE_FOG) || defined(_ADDITIONAL_LIGHTS_VERTEX)
					output.fogFactorAndVertexLight = 0;
					#if defined(ASE_FOG) && !defined(_FOG_FRAGMENT)
						// @diogo: no fog applied in GBuffer
					#endif
					#ifdef _ADDITIONAL_LIGHTS_VERTEX
						half3 vertexLight = VertexLighting( vertexInput.positionWS, normalInput.normalWS );
						output.fogFactorAndVertexLight.yzw = vertexLight;
					#endif
				#endif

				output.positionCS = ASE_ADJUST_CLIP_POSITION( vertexInput.positionCS );
				output.positionWS = vertexInput.positionWS;
				output.normalWS = normalInput.normalWS;
				output.tangentWS = float4( normalInput.tangentWS, ( input.tangentOS.w > 0.0 ? 1.0 : -1.0 ) * GetOddNegativeScale() );

				#if defined( ENABLE_TERRAIN_PERPIXEL_NORMAL )
					output.tangentWS.zw = input.texcoord.xy;
					output.tangentWS.xy = input.texcoord.xy * unity_LightmapST.xy + unity_LightmapST.zw;
				#endif
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 texcoord : TEXCOORD0;
				#if defined(LIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES1)
					float4 texcoord1 : TEXCOORD1;
				#endif
				#if defined(DYNAMICLIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES2)
					float4 texcoord2 : TEXCOORD2;
				#endif
				float4 ase_texcoord3 : TEXCOORD3;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.tangentOS = input.tangentOS;
				output.texcoord = input.texcoord;
				#if defined(LIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES1)
					output.texcoord1 = input.texcoord1;
				#endif
				#if defined(DYNAMICLIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES2)
					output.texcoord2 = input.texcoord2;
				#endif
				output.texcoord = input.texcoord;
				output.ase_texcoord3 = input.ase_texcoord3;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				float tessValue = _TessValue; float tessMin = _TessMin; float tessMax = _TessMax;
				float edgeLength = _TessEdgeLength; float tessMaxDisp = _TessMaxDisp;
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
			}

			[domain("tri")]
			[partitioning("fractional_odd")]
			[outputtopology("triangle_cw")]
			[patchconstantfunc("TessellationFunction")]
			[outputcontrolpoints(3)]
			VertexControl HullFunction(InputPatch<VertexControl, 3> patch, uint id : SV_OutputControlPointID)
			{
				return patch[id];
			}

			[domain("tri")]
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.tangentOS = patch[0].tangentOS * bary.x + patch[1].tangentOS * bary.y + patch[2].tangentOS * bary.z;
				output.texcoord = patch[0].texcoord * bary.x + patch[1].texcoord * bary.y + patch[2].texcoord * bary.z;
				#if defined(LIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES1)
					output.texcoord1 = patch[0].texcoord1 * bary.x + patch[1].texcoord1 * bary.y + patch[2].texcoord1 * bary.z;
				#endif
				#if defined(DYNAMICLIGHTMAP_ON) || defined(ASE_NEEDS_TEXTURE_COORDINATES2)
					output.texcoord2 = patch[0].texcoord2 * bary.x + patch[1].texcoord2 * bary.y + patch[2].texcoord2 * bary.z;
				#endif
				output.texcoord = patch[0].texcoord * bary.x + patch[1].texcoord * bary.y + patch[2].texcoord * bary.z;
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

		#if ( UNITY_VERSION >= 60010000 )
			GBufferFragOutput frag ( PackedVaryings input
		#else
			FragmentOutput frag ( PackedVaryings input
		#endif
								#if defined( ASE_WRITE_DEPTH )
								,out float outputDepth : ASE_SV_DEPTH
								#endif
								, uint ase_vface : SV_IsFrontFace )
			{
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);

				#if defined(LOD_FADE_CROSSFADE)
					LODFadeCrossFade( input.positionCS );
				#endif

				#if defined(MAIN_LIGHT_CALCULATE_SHADOWS)
					float4 shadowCoord = TransformWorldToShadowCoord( input.positionWS );
				#else
					float4 shadowCoord = float4(0, 0, 0, 0);
				#endif

				// @diogo: mikktspace compliant
				float renormFactor = 1.0 / max( FLT_MIN, length( input.normalWS ) );

				float3 PositionWS = input.positionWS;
				float3 PositionRWS = GetCameraRelativePositionWS( PositionWS );
				float3 ViewDirWS = GetWorldSpaceNormalizeViewDir( PositionWS );
				float4 ShadowCoord = shadowCoord;
				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );
				float3 TangentWS = input.tangentWS.xyz * renormFactor;
				float3 BitangentWS = cross( input.normalWS, input.tangentWS.xyz ) * input.tangentWS.w * renormFactor;
				float3 NormalWS = input.normalWS * renormFactor;

				#if defined( ENABLE_TERRAIN_PERPIXEL_NORMAL )
					float2 sampleCoords = (input.tangentWS.zw / _TerrainHeightmapRecipSize.zw + 0.5f) * _TerrainHeightmapRecipSize.xy;
					NormalWS = TransformObjectToWorldNormal(normalize(SAMPLE_TEXTURE2D(_TerrainNormalmapTexture, sampler_TerrainNormalmapTexture, sampleCoords).rgb * 2 - 1));
					TangentWS = -cross(GetObjectToWorldMatrix()._13_23_33, NormalWS);
					BitangentWS = cross(NormalWS, -TangentWS);
				#endif

				float m_switch459 = _UVBase;
				float2 m_UV0459 = input.ase_texcoord7.xy;
				float2 m_UV1459 = input.ase_texcoord7.zw;
				float2 m_UV2459 = input.ase_texcoord8.xy;
				float2 m_UV3459 = input.ase_texcoord8.zw;
				float2 localfloat2switchUVMode459 = float2switchUVMode459( m_switch459 , m_UV0459 , m_UV1459 , m_UV2459 , m_UV3459 );
				float2 appendResult460 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult463 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST470 = ( ( localfloat2switchUVMode459 * appendResult460 ) + appendResult463 );
				float4 temp_output_2_0_g72710 = tex2D( _BaseMap, UV__BaseMap_ST470 );
				#ifdef UNITY_COLORSPACE_GAMMA
				float4 staticSwitch650 = float4( 0.2209163, 0.2209163, 0.2209163, 0.7790837 );
				#else
				float4 staticSwitch650 = float4( 0.04, 0.04, 0.04, 0.96 );
				#endif
				float temp_output_645_0 = (staticSwitch650).w;
				float3 temp_cast_0 = (temp_output_645_0).xxx;
				float4 temp_output_2_0_g72712 = tex2D( _MetallicGlossMap, UV__BaseMap_ST470 );
				float3 Output_Metallic706 = ( _Metallic * (temp_output_2_0_g72712).rgb );
				float m_switch727 = _UVDetail;
				float2 m_UV0727 = input.ase_texcoord7.xy;
				float2 m_UV1727 = input.ase_texcoord7.zw;
				float2 m_UV2727 = input.ase_texcoord8.xy;
				float2 m_UV3727 = input.ase_texcoord8.zw;
				float2 localfloat2switchUVMode727 = float2switchUVMode727( m_switch727 , m_UV0727 , m_UV1727 , m_UV2727 , m_UV3727 );
				float2 appendResult744 = (float2(_DetailAlbedoMap_ST.x , _DetailAlbedoMap_ST.y));
				float2 appendResult745 = (float2(_DetailAlbedoMap_ST.z , _DetailAlbedoMap_ST.w));
				float2 UV__DetailAlbedoMap_ST746 = ( ( localfloat2switchUVMode727 * appendResult744 ) + appendResult745 );
				float3 DetailMap781 = (tex2D( _DetailAlbedoMap, UV__DetailAlbedoMap_ST746 )).rgb;
				float3 lerpResult653 = lerp( DetailMap781 , ( DetailMap781 * (unity_ColorSpaceDouble).rgb ) , _DetailAlbedoMapScale);
				float DetailMask_A773 = tex2D( _DetailMask, UV__DetailAlbedoMap_ST746 ).a;
				float temp_output_2_0_g72711 = DetailMask_A773;
				float temp_output_3_0_g72711 = ( 1.0 - temp_output_2_0_g72711 );
				float3 appendResult7_g72711 = (float3(temp_output_3_0_g72711 , temp_output_3_0_g72711 , temp_output_3_0_g72711));
				float3 lerpResult678 = lerp( ( ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) * ( temp_cast_0 - ( temp_output_645_0 * Output_Metallic706 ) ) ) , ( ( ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) * ( temp_cast_0 - ( temp_output_645_0 * Output_Metallic706 ) ) ) * ( ( lerpResult653 * temp_output_2_0_g72711 ) + appendResult7_g72711 ) ) , _DETAIL_MULX2);
				float3 Output_Base_Color709 = lerpResult678;
				float2 temp_output_334_0 = ( ( input.ase_texcoord7.xy * (_VDMUVs).xy ) + (_VDMUVs).zw );
				float4 tex2DNode336 = tex2D( _MainTexVDM, temp_output_334_0 );
				float3 lerpResult339 = lerp( Output_Base_Color709 , ( (_BaseColorVDM).rgb * (tex2DNode336).rgb ) , tex2DNode336.a);
				float temp_output_368_0 =  (0.0 + ( _ExtrudeAmount - 0.0 ) * ( 5.0 - 0.0 ) / ( 100.0 - 0.0 ) );
				float VDMMask413 = ( 0.0 == temp_output_368_0 ? 0.0 : 1.0 );
				float3 lerpResult324 = lerp( Output_Base_Color709 , lerpResult339 , VDMMask413);
				float3 VDMBaseColor394 = lerpResult324;
				
				float3 unpack663 = UnpackNormalScale( tex2D( _BumpMap, UV__BaseMap_ST470 ), _BumpScale );
				unpack663.z = lerp( 1, unpack663.z, saturate(_BumpScale) );
				float3 unpack672 = UnpackNormalScale( tex2D( _DetailNormalMap, UV__DetailAlbedoMap_ST746 ), _DetailNormalMapScale );
				unpack672.z = lerp( 1, unpack672.z, saturate(_DetailNormalMapScale) );
				float2 weightedBlendVar686 = float2( 0.5,0.5 );
				float3 weightedBlend686 = ( weightedBlendVar686.x*unpack663 + weightedBlendVar686.y*unpack672 );
				float3 lerpResult684 = lerp( unpack663 , weightedBlend686 , DetailMask_A773);
				float ENABLE_DETAIL661 = _DETAIL_MULX2;
				float3 lerpResult692 = lerp( unpack663 , lerpResult684 , ENABLE_DETAIL661);
				float m_switch835 = _DoubleSidedNormalMode;
				float3 m_Flip835 = float3( -1, -1, -1 );
				float3 m_Mirror835 = float3( 1, 1, -1 );
				float3 m_None835 = float3( 1, 1, 1 );
				float3 local_NormalModefloat3switch835 = _NormalModefloat3switch( m_switch835 , m_Flip835 , m_Mirror835 , m_None835 );
				float3 switchResult696 = (((ase_vface>0)?(lerpResult692):(( lerpResult692 * local_NormalModefloat3switch835 ))));
				float3 Output_Normal707 = switchResult696;
				float3 unpack360 = UnpackNormalScale( tex2D( _BumpMapVDM, temp_output_334_0 ), _NormalStrengthVDM );
				unpack360.z = lerp( 1, unpack360.z, saturate(_NormalStrengthVDM) );
				float BaseMap_Alpha365 = tex2DNode336.a;
				float3 lerpResult357 = lerp( Output_Normal707 , (unpack360).yxz , BaseMap_Alpha365);
				float3 normalizeResult358 = normalize( lerpResult357 );
				float3 break356 = normalizeResult358;
				float3 appendResult346 = (float3(break356.x , break356.y , ( break356.z + 0.001 )));
				float3 lerpResult361 = lerp( Output_Normal707 , appendResult346 , VDMMask413);
				float3 VDMNormal379 = lerpResult361;
				
				float4 temp_output_2_0_g72715 = tex2D( _SpecGlossMap, UV__BaseMap_ST470 );
				float3 lerpResult646 = lerp( (staticSwitch650).xyz , ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) , Output_Metallic706);
				float3 Specular_Color_from_Metallic648 = lerpResult646;
				float3 Output_Specular776 = saturate( ( ( ( (_SpecColor).rgb * (temp_output_2_0_g72715).rgb ) * _SpecularStrength ) + Specular_Color_from_Metallic648 ) );
				
				float Alpha_SpecGlossMap767 = (temp_output_2_0_g72715).a;
				float temp_output_476_6 = (temp_output_2_0_g72710).a;
				float Alpha_BaseColor675 = temp_output_476_6;
				float lerpResult701 = lerp( Alpha_SpecGlossMap767 , Alpha_BaseColor675 , _Smoothnesstexturechannel);
				float Output_Smoothness705 = saturate( ( lerpResult701 * _Glossiness ) );
				
				float3 Output_Occlusion759 = saturate( ((tex2D( _OcclusionMap, UV__BaseMap_ST470 )).rgb*_OcclusionStrength + ( 1.0 - _OcclusionStrength )) );
				
				float3 temp_output_102_0_g72709 = ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x );
				float3 normalizeResult79_g72709 = normalize( temp_output_102_0_g72709 );
				float dotResult472 = dot( normalizeResult79_g72709 , ViewDirWS );
				float temp_output_477_0 = ( 1.0 - abs( dotResult472 ) );
				#ifdef UNITY_PASS_SHADOWCASTER
				float staticSwitch486 = 1.0;
				#else
				float staticSwitch486 = ( 1.0 - ( temp_output_477_0 * temp_output_477_0 ) );
				#endif
				float lerpResult492 = lerp( 1.0 , staticSwitch486 , _EnableClipGlancingAngle);
				float lerpResult511 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_476_6 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_476_6 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult492 ) , _AlphaClip);
				float Output_Alpha546 = lerpResult511;
				
				float Output_Alpha_Clip_Threshold545 = _Cutoff;
				
				float lerpResult680 = lerp( 0.01 , _AlphaCutoffShadow , _UseShadowThreshold);
				float Output_Alpha_Clip_Threshold_Shadow708 = lerpResult680;
				

				float3 BaseColor = VDMBaseColor394;
				float3 Normal = VDMNormal379;
				float3 Specular = Output_Specular776;
				float Metallic = 0;
				float Smoothness = Output_Smoothness705;
				float Occlusion = Output_Occlusion759.x;
				float3 Emission = 0;
				float Alpha = Output_Alpha546;
				#if defined( _ALPHATEST_ON )
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold545;
					float AlphaClipThresholdShadow = Output_Alpha_Clip_Threshold_Shadow708;
				#endif
				float3 BakedGI = 0;
				float3 RefractionColor = 1;
				float RefractionIndex = 1;
				float3 Transmission = 1;
				float3 Translucency = 1;

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = input.positionCS.z;
				#endif

				#if defined( _ALPHATEST_ON )
					AlphaDiscard( Alpha, AlphaClipThreshold );
				#endif

				#if defined(MAIN_LIGHT_CALCULATE_SHADOWS) && defined(ASE_CHANGES_WORLD_POS)
					ShadowCoord = TransformWorldToShadowCoord( PositionWS );
				#endif

				InputData inputData = (InputData)0;
				inputData.positionWS = PositionWS;
				inputData.positionCS = input.positionCS;
				inputData.normalizedScreenSpaceUV = ScreenPosNorm.xy;
				inputData.shadowCoord = ShadowCoord;

				#ifdef _NORMALMAP
					#if _NORMAL_DROPOFF_TS
						inputData.normalWS = TransformTangentToWorld(Normal, half3x3( TangentWS, BitangentWS, NormalWS ));
					#elif _NORMAL_DROPOFF_OS
						inputData.normalWS = TransformObjectToWorldNormal(Normal);
					#elif _NORMAL_DROPOFF_WS
						inputData.normalWS = Normal;
					#endif
				#else
					inputData.normalWS = NormalWS;
				#endif

				inputData.normalWS = NormalizeNormalPerPixel(inputData.normalWS);
				inputData.viewDirectionWS = SafeNormalize( ViewDirWS );

				#ifdef ASE_FOG
					// @diogo: no fog applied in GBuffer
				#endif
				#ifdef _ADDITIONAL_LIGHTS_VERTEX
					inputData.vertexLighting = input.fogFactorAndVertexLight.yzw;
				#endif

				#if defined( ENABLE_TERRAIN_PERPIXEL_NORMAL )
					float3 SH = SampleSH(inputData.normalWS.xyz);
				#else
					float3 SH = input.lightmapUVOrVertexSH.xyz;
				#endif

				#if defined(_SCREEN_SPACE_IRRADIANCE) && ( UNITY_VERSION >= 60030000 )
					#if ( UNITY_VERSION >= 60060000 )
						inputData.bakedGI = SAMPLE_GI(_ScreenSpaceIrradiance, input.positionCS.xy, inputData.normalWS));
					#else
						inputData.bakedGI = SAMPLE_GI(_ScreenSpaceIrradiance, input.positionCS.xy);
					#endif
				#elif defined(DYNAMICLIGHTMAP_ON)
					inputData.bakedGI = SAMPLE_GI(input.lightmapUVOrVertexSH.xy, input.dynamicLightmapUV.xy, SH, inputData.normalWS);
					inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUVOrVertexSH.xy);
				#elif !defined(LIGHTMAP_ON) && (defined(PROBE_VOLUMES_L1) || defined(PROBE_VOLUMES_L2))
					inputData.bakedGI = SAMPLE_GI(SH,
						GetAbsolutePositionWS(inputData.positionWS),
						inputData.normalWS,
						inputData.viewDirectionWS,
						input.positionCS.xy,
						input.probeOcclusion,
						inputData.shadowMask);
				#else
					inputData.bakedGI = SAMPLE_GI(input.lightmapUVOrVertexSH.xy, SH, inputData.normalWS);
					inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUVOrVertexSH.xy);
				#endif

				#ifdef ASE_BAKEDGI
					inputData.bakedGI = BakedGI;
				#endif

				#if defined(DEBUG_DISPLAY)
					#if defined(DYNAMICLIGHTMAP_ON)
						inputData.dynamicLightmapUV = input.dynamicLightmapUV.xy;
						#endif
					#if defined(LIGHTMAP_ON)
						inputData.staticLightmapUV = input.lightmapUVOrVertexSH.xy;
					#else
						inputData.vertexSH = SH;
					#endif
					#if defined(USE_APV_PROBE_OCCLUSION)
						inputData.probeOcclusion = input.probeOcclusion;
					#endif
				#endif

				#ifdef _DBUFFER
					ApplyDecal(input.positionCS,
						BaseColor,
						Specular,
						inputData.normalWS,
						Metallic,
						Occlusion,
						Smoothness);
				#endif

				BRDFData brdfData;
				InitializeBRDFData(BaseColor, Metallic, Specular, Smoothness, Alpha, brdfData);

				Light mainLight = GetMainLight(inputData.shadowCoord, inputData.positionWS, inputData.shadowMask);
				half4 color;
				MixRealtimeAndBakedGI(mainLight, inputData.normalWS, inputData.bakedGI, inputData.shadowMask);

			#if ( UNITY_VERSION >= 60010000 )
				color.rgb = GlobalIllumination(brdfData, (BRDFData)0, 0,
                              inputData.bakedGI, Occlusion, inputData.positionWS,
                              inputData.normalWS, inputData.viewDirectionWS, inputData.normalizedScreenSpaceUV);
			#else
				color.rgb = GlobalIllumination(brdfData, inputData.bakedGI, Occlusion, inputData.positionWS, inputData.normalWS, inputData.viewDirectionWS);
			#endif

				color.a = Alpha;

				#ifdef ASE_FINAL_COLOR_ALPHA_MULTIPLY
					color.rgb *= color.a;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					outputDepth = input.positionCS.z;
				#endif

			#if ( UNITY_VERSION >= 60010000 )
				return PackGBuffersBRDFData(brdfData, inputData, Smoothness, Emission + color.rgb, Occlusion);
			#else
				return BRDFDataToGbuffer(brdfData, inputData, Smoothness, Emission + color.rgb, Occlusion);
			#endif
			}

			ENDHLSL
		}

		
		Pass
		{
			
			Name "SceneSelectionPass"
			Tags { "LightMode"="SceneSelectionPass" }

			Cull Off
			AlphaToMask Off

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_FOG 1
			#define ASE_FIXED_TESSELLATION
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define _SPECULAR_SETUP 1
			#define ASE_TESSELLATION 1
			#pragma require tessellation tessHW
			#pragma hull HullFunction
			#pragma domain DomainFunction
			#define _ALPHATEST_SHADOW_ON 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004


			#pragma vertex vert
			#pragma fragment frag

			#if defined( _SPECULAR_SETUP ) && defined( ASE_LIGHTING_SIMPLE )
				#if defined( _SPECULARHIGHLIGHTS_OFF )
					#undef _SPECULAR_COLOR
				#else
					#define _SPECULAR_COLOR
				#endif
			#endif

			#define SCENESELECTIONPASS 1

			#define ATTRIBUTES_NEED_NORMAL
			#define ATTRIBUTES_NEED_TANGENT
			#define SHADERPASS SHADERPASS_DEPTHONLY

			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TANGENT
			#define ASE_NEEDS_VERT_NORMAL
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_POSITION


			#if defined(ASE_WRITE_DEPTH_CONSERVATIVE) && (SHADER_TARGET >= 45)
				#define ASE_SV_DEPTH SV_DepthLessEqual
				#define ASE_SV_POSITION_QUALIFIERS linear noperspective centroid
			#else
				#define ASE_SV_DEPTH SV_Depth
				#define ASE_SV_POSITION_QUALIFIERS
			#endif

			struct Attributes
			{
				float4 positionOS : POSITION;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _VDMUVs;
			float4 _BaseMap_ST;
			float4 _BaseColor;
			float4 _DetailAlbedoMap_ST;
			half4 _BaseColorVDM;
			float4 _SpecColor;
			int _Cull;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _SpecularStrength;
			half _NormalStrengthVDM;
			float _BumpScale;
			float _DetailNormalMapScale;
			float _AlphaCutoffShadow;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _ExtrudeAmount;
			float _DoubleSidedNormalMode;
			float _UseShadowThreshold;
			float _AlphaClip;
			float _Cutoff;
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
			#endif
			#ifdef ASE_TESSELLATION
				float _TessPhongStrength;
				float _TessValue;
				float _TessMin;
				float _TessMax;
				float _TessEdgeLength;
				float _TessMaxDisp;
			#endif
			CBUFFER_END

			#ifdef SCENEPICKINGPASS
				float4 _SelectionID;
			#endif

			#ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
			#endif

			sampler2D _VDMMap;
			sampler2D _BaseMap;


			float2 float2switchUVMode459( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
			{
				switch (m_switch) {
				default:
				case 0:
				return m_UV0;
				case 1:
				return m_UV1;
				case 2:
				return m_UV2;
				case 3:
				return m_UV3;
				}
			}
			

			struct SurfaceDescription
			{
				float Alpha;
				float AlphaClipThreshold;
			};

			PackedVaryings VertexFunction(Attributes input  )
			{
				PackedVaryings output;
				ZERO_INITIALIZE(PackedVaryings, output);

				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				float2 temp_output_334_0 = ( ( input.ase_texcoord.xy * (_VDMUVs).xy ) + (_VDMUVs).zw );
				float4 tex2DNode347 = tex2Dlod( _VDMMap, float4( temp_output_334_0, 0, 0.0) );
				float3 appendResult354 = (float3(tex2DNode347.r , tex2DNode347.b , tex2DNode347.g));
				float3 ase_tangentWS = TransformObjectToWorldDir( input.tangentOS.xyz );
				float3 ase_normalWS = TransformObjectToWorldNormal( input.normalOS );
				float ase_tangentSign = input.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				float3x3 ase_tangentToWorldFast = float3x3( ase_tangentWS.x, ase_bitangentWS.x, ase_normalWS.x, ase_tangentWS.y, ase_bitangentWS.y, ase_normalWS.y, ase_tangentWS.z, ase_bitangentWS.z, ase_normalWS.z );
				float3 tangentTobjectDir364 = mul( GetWorldToObjectMatrix(), float4( mul( ase_tangentToWorldFast, appendResult354 ), 0.0 ) ).xyz;
				float temp_output_368_0 =  (0.0 + ( _ExtrudeAmount - 0.0 ) * ( 5.0 - 0.0 ) / ( 100.0 - 0.0 ) );
				float3 VDMVertexOffset378 = ( tangentTobjectDir364 * temp_output_368_0 );
				
				output.ase_texcoord1.xy = input.ase_texcoord.xy;
				output.ase_texcoord1.zw = input.ase_texcoord1.xy;
				output.ase_texcoord2.xy = input.ase_texcoord2.xy;
				output.ase_texcoord2.zw = input.ase_texcoord3.xy;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = VDMVertexOffset378;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				input.normalOS = input.normalOS;

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );

				output.positionCS = ASE_ADJUST_CLIP_POSITION( vertexInput.positionCS );
				output.positionWS = vertexInput.positionWS;
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.tangentOS = input.tangentOS;
				output.ase_texcoord = input.ase_texcoord;
				output.ase_texcoord1 = input.ase_texcoord1;
				output.ase_texcoord2 = input.ase_texcoord2;
				output.ase_texcoord3 = input.ase_texcoord3;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				float tessValue = _TessValue; float tessMin = _TessMin; float tessMax = _TessMax;
				float edgeLength = _TessEdgeLength; float tessMaxDisp = _TessMaxDisp;
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
			}

			[domain("tri")]
			[partitioning("fractional_odd")]
			[outputtopology("triangle_cw")]
			[patchconstantfunc("TessellationFunction")]
			[outputcontrolpoints(3)]
			VertexControl HullFunction(InputPatch<VertexControl, 3> patch, uint id : SV_OutputControlPointID)
			{
				return patch[id];
			}

			[domain("tri")]
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.tangentOS = patch[0].tangentOS * bary.x + patch[1].tangentOS * bary.y + patch[2].tangentOS * bary.z;
				output.ase_texcoord = patch[0].ase_texcoord * bary.x + patch[1].ase_texcoord * bary.y + patch[2].ase_texcoord * bary.z;
				output.ase_texcoord1 = patch[0].ase_texcoord1 * bary.x + patch[1].ase_texcoord1 * bary.y + patch[2].ase_texcoord1 * bary.z;
				output.ase_texcoord2 = patch[0].ase_texcoord2 * bary.x + patch[1].ase_texcoord2 * bary.y + patch[2].ase_texcoord2 * bary.z;
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			half4 frag( PackedVaryings input
				#if defined( ASE_WRITE_DEPTH )
				,out float outputDepth : ASE_SV_DEPTH
				#endif
				 ) : SV_Target
			{
				SurfaceDescription surfaceDescription = (SurfaceDescription)0;

				float3 PositionWS = input.positionWS;
				float3 PositionRWS = GetCameraRelativePositionWS( PositionWS );
				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;

				float m_switch459 = _UVBase;
				float2 m_UV0459 = input.ase_texcoord1.xy;
				float2 m_UV1459 = input.ase_texcoord1.zw;
				float2 m_UV2459 = input.ase_texcoord2.xy;
				float2 m_UV3459 = input.ase_texcoord2.zw;
				float2 localfloat2switchUVMode459 = float2switchUVMode459( m_switch459 , m_UV0459 , m_UV1459 , m_UV2459 , m_UV3459 );
				float2 appendResult460 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult463 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST470 = ( ( localfloat2switchUVMode459 * appendResult460 ) + appendResult463 );
				float4 temp_output_2_0_g72710 = tex2D( _BaseMap, UV__BaseMap_ST470 );
				float temp_output_476_6 = (temp_output_2_0_g72710).a;
				float3 temp_output_102_0_g72709 = ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x );
				float3 normalizeResult79_g72709 = normalize( temp_output_102_0_g72709 );
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float dotResult472 = dot( normalizeResult79_g72709 , ase_viewDirSafeWS );
				float temp_output_477_0 = ( 1.0 - abs( dotResult472 ) );
				#ifdef UNITY_PASS_SHADOWCASTER
				float staticSwitch486 = 1.0;
				#else
				float staticSwitch486 = ( 1.0 - ( temp_output_477_0 * temp_output_477_0 ) );
				#endif
				float lerpResult492 = lerp( 1.0 , staticSwitch486 , _EnableClipGlancingAngle);
				float lerpResult511 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_476_6 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_476_6 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult492 ) , _AlphaClip);
				float Output_Alpha546 = lerpResult511;
				
				float Output_Alpha_Clip_Threshold545 = _Cutoff;
				

				surfaceDescription.Alpha = Output_Alpha546;
				#if defined( _ALPHATEST_ON )
					surfaceDescription.AlphaClipThreshold = Output_Alpha_Clip_Threshold545;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = input.positionCS.z;
				#endif

				#ifdef _ALPHATEST_ON
					clip(surfaceDescription.Alpha - surfaceDescription.AlphaClipThreshold);
				#endif

				#if defined( ASE_WRITE_DEPTH )
					outputDepth = input.positionCS.z;
				#endif

				return half4( _ObjectId, _PassValue, 1.0, 1.0 );
			}

			ENDHLSL
		}

		
		Pass
		{
			
			Name "ScenePickingPass"
			Tags { "LightMode"="Picking" }

			AlphaToMask Off

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_FOG 1
			#define ASE_FIXED_TESSELLATION
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define _SPECULAR_SETUP 1
			#define ASE_TESSELLATION 1
			#pragma require tessellation tessHW
			#pragma hull HullFunction
			#pragma domain DomainFunction
			#define _ALPHATEST_SHADOW_ON 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004


			#pragma vertex vert
			#pragma fragment frag

			#if defined( _SPECULAR_SETUP ) && defined( ASE_LIGHTING_SIMPLE )
				#if defined( _SPECULARHIGHLIGHTS_OFF )
					#undef _SPECULAR_COLOR
				#else
					#define _SPECULAR_COLOR
				#endif
			#endif

		    #define SCENEPICKINGPASS 1

			#define ATTRIBUTES_NEED_NORMAL
			#define ATTRIBUTES_NEED_TANGENT
			#define SHADERPASS SHADERPASS_DEPTHONLY

			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TANGENT
			#define ASE_NEEDS_VERT_NORMAL
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_POSITION


			#if defined(ASE_WRITE_DEPTH_CONSERVATIVE) && (SHADER_TARGET >= 45)
				#define ASE_SV_DEPTH SV_DepthLessEqual
				#define ASE_SV_POSITION_QUALIFIERS linear noperspective centroid
			#else
				#define ASE_SV_DEPTH SV_Depth
				#define ASE_SV_POSITION_QUALIFIERS
			#endif

			struct Attributes
			{
				float4 positionOS : POSITION;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _VDMUVs;
			float4 _BaseMap_ST;
			float4 _BaseColor;
			float4 _DetailAlbedoMap_ST;
			half4 _BaseColorVDM;
			float4 _SpecColor;
			int _Cull;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			float _SpecularStrength;
			half _NormalStrengthVDM;
			float _BumpScale;
			float _DetailNormalMapScale;
			float _AlphaCutoffShadow;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _ExtrudeAmount;
			float _DoubleSidedNormalMode;
			float _UseShadowThreshold;
			float _AlphaClip;
			float _Cutoff;
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
			#endif
			#ifdef ASE_TESSELLATION
				float _TessPhongStrength;
				float _TessValue;
				float _TessMin;
				float _TessMax;
				float _TessEdgeLength;
				float _TessMaxDisp;
			#endif
			CBUFFER_END

			#ifdef SCENEPICKINGPASS
				float4 _SelectionID;
			#endif

			#ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
			#endif

			sampler2D _VDMMap;
			sampler2D _BaseMap;


			float2 float2switchUVMode459( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
			{
				switch (m_switch) {
				default:
				case 0:
				return m_UV0;
				case 1:
				return m_UV1;
				case 2:
				return m_UV2;
				case 3:
				return m_UV3;
				}
			}
			

			struct SurfaceDescription
			{
				float Alpha;
				float AlphaClipThreshold;
			};

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output;
				ZERO_INITIALIZE(PackedVaryings, output);

				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				float2 temp_output_334_0 = ( ( input.ase_texcoord.xy * (_VDMUVs).xy ) + (_VDMUVs).zw );
				float4 tex2DNode347 = tex2Dlod( _VDMMap, float4( temp_output_334_0, 0, 0.0) );
				float3 appendResult354 = (float3(tex2DNode347.r , tex2DNode347.b , tex2DNode347.g));
				float3 ase_tangentWS = TransformObjectToWorldDir( input.tangentOS.xyz );
				float3 ase_normalWS = TransformObjectToWorldNormal( input.normalOS );
				float ase_tangentSign = input.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				float3x3 ase_tangentToWorldFast = float3x3( ase_tangentWS.x, ase_bitangentWS.x, ase_normalWS.x, ase_tangentWS.y, ase_bitangentWS.y, ase_normalWS.y, ase_tangentWS.z, ase_bitangentWS.z, ase_normalWS.z );
				float3 tangentTobjectDir364 = mul( GetWorldToObjectMatrix(), float4( mul( ase_tangentToWorldFast, appendResult354 ), 0.0 ) ).xyz;
				float temp_output_368_0 =  (0.0 + ( _ExtrudeAmount - 0.0 ) * ( 5.0 - 0.0 ) / ( 100.0 - 0.0 ) );
				float3 VDMVertexOffset378 = ( tangentTobjectDir364 * temp_output_368_0 );
				
				output.ase_texcoord1.xy = input.ase_texcoord.xy;
				output.ase_texcoord1.zw = input.ase_texcoord1.xy;
				output.ase_texcoord2.xy = input.ase_texcoord2.xy;
				output.ase_texcoord2.zw = input.ase_texcoord3.xy;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = VDMVertexOffset378;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				input.normalOS = input.normalOS;

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );

				output.positionCS = ASE_ADJUST_CLIP_POSITION( vertexInput.positionCS );
				output.positionWS = vertexInput.positionWS;
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				half3 normalOS : NORMAL;
				half4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.tangentOS = input.tangentOS;
				output.ase_texcoord = input.ase_texcoord;
				output.ase_texcoord1 = input.ase_texcoord1;
				output.ase_texcoord2 = input.ase_texcoord2;
				output.ase_texcoord3 = input.ase_texcoord3;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				float tessValue = _TessValue; float tessMin = _TessMin; float tessMax = _TessMax;
				float edgeLength = _TessEdgeLength; float tessMaxDisp = _TessMaxDisp;
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
			}

			[domain("tri")]
			[partitioning("fractional_odd")]
			[outputtopology("triangle_cw")]
			[patchconstantfunc("TessellationFunction")]
			[outputcontrolpoints(3)]
			VertexControl HullFunction(InputPatch<VertexControl, 3> patch, uint id : SV_OutputControlPointID)
			{
				return patch[id];
			}

			[domain("tri")]
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.tangentOS = patch[0].tangentOS * bary.x + patch[1].tangentOS * bary.y + patch[2].tangentOS * bary.z;
				output.ase_texcoord = patch[0].ase_texcoord * bary.x + patch[1].ase_texcoord * bary.y + patch[2].ase_texcoord * bary.z;
				output.ase_texcoord1 = patch[0].ase_texcoord1 * bary.x + patch[1].ase_texcoord1 * bary.y + patch[2].ase_texcoord1 * bary.z;
				output.ase_texcoord2 = patch[0].ase_texcoord2 * bary.x + patch[1].ase_texcoord2 * bary.y + patch[2].ase_texcoord2 * bary.z;
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			half4 frag( PackedVaryings input
				#if defined( ASE_WRITE_DEPTH )
				,out float outputDepth : ASE_SV_DEPTH
				#endif
				 ) : SV_Target
			{
				SurfaceDescription surfaceDescription = (SurfaceDescription)0;

				float3 PositionWS = input.positionWS;
				float3 PositionRWS = GetCameraRelativePositionWS( PositionWS );
				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;

				float m_switch459 = _UVBase;
				float2 m_UV0459 = input.ase_texcoord1.xy;
				float2 m_UV1459 = input.ase_texcoord1.zw;
				float2 m_UV2459 = input.ase_texcoord2.xy;
				float2 m_UV3459 = input.ase_texcoord2.zw;
				float2 localfloat2switchUVMode459 = float2switchUVMode459( m_switch459 , m_UV0459 , m_UV1459 , m_UV2459 , m_UV3459 );
				float2 appendResult460 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult463 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST470 = ( ( localfloat2switchUVMode459 * appendResult460 ) + appendResult463 );
				float4 temp_output_2_0_g72710 = tex2D( _BaseMap, UV__BaseMap_ST470 );
				float temp_output_476_6 = (temp_output_2_0_g72710).a;
				float3 temp_output_102_0_g72709 = ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x );
				float3 normalizeResult79_g72709 = normalize( temp_output_102_0_g72709 );
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float dotResult472 = dot( normalizeResult79_g72709 , ase_viewDirSafeWS );
				float temp_output_477_0 = ( 1.0 - abs( dotResult472 ) );
				#ifdef UNITY_PASS_SHADOWCASTER
				float staticSwitch486 = 1.0;
				#else
				float staticSwitch486 = ( 1.0 - ( temp_output_477_0 * temp_output_477_0 ) );
				#endif
				float lerpResult492 = lerp( 1.0 , staticSwitch486 , _EnableClipGlancingAngle);
				float lerpResult511 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_476_6 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_476_6 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult492 ) , _AlphaClip);
				float Output_Alpha546 = lerpResult511;
				
				float Output_Alpha_Clip_Threshold545 = _Cutoff;
				

				surfaceDescription.Alpha = Output_Alpha546;
				#if defined( _ALPHATEST_ON )
					surfaceDescription.AlphaClipThreshold = Output_Alpha_Clip_Threshold545;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = input.positionCS.z;
				#endif

				#ifdef _ALPHATEST_ON
					clip(surfaceDescription.Alpha - surfaceDescription.AlphaClipThreshold);
				#endif

				#if defined( ASE_WRITE_DEPTH )
					outputDepth = input.positionCS.z;
				#endif

				return unity_SelectionID;
			}
			ENDHLSL
		}

	
	}
	

	

	CustomEditor "UnityEditor.ShaderGraphLitGUI"
	FallBack "Hidden/Shader Graph/FallbackError"
	
	Fallback Off
}
/*ASEBEGIN
Version=19910
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":440,"pos":[-9136,-3840],"params":["Inherit","False","1805.543","2169.994","Texture Coordinates","77","885","884","883","882","881","880","838","751","750","749","748","747","746","745","744","743","742","741","740","739","738","737","736","735","734","733","732","731","730","729","728","727","726","725","724","723","722","721","720","719","718","717","716","715","714","713","712","711","710","627","626","572","571","570","557","556","555","470","467","463","462","460","459","456","455","454","453","452","451","449","448","447","446","444","443","442","441","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":441,"pos":[-9072,-3360],"params":["Inherit","False","1","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":442,"pos":[-9072,-3232],"params":["Inherit","False","2","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":443,"pos":[-9072,-3104],"params":["Inherit","False","3","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":444,"pos":[-9072,-3488],"params":["Inherit","False","0","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":445,"pos":[-5776,-3296],"params":["Inherit","False","4330.692","1468.478","Alpha","23","886","708","597","596","595","594","589","546","545","527","517","512","510","509","505","503","501","500","484","481","480","450","915","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":446,"pos":[-8848,-3424],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":447,"pos":[-8848,-3360],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":448,"pos":[-8848,-3232],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":449,"pos":[-8848,-3104],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":450,"pos":[-5408,-2640],"params":["Inherit","False","1890.717","584.2502","Clip Glancing Angle","22","593","592","591","590","586","492","489","488","487","486","483","482","479","477","475","472","469","466","465","464","458","457","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":451,"pos":[-8848,-3568],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":452,"pos":[-8848,-3600],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":453,"pos":[-8848,-3632],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":454,"pos":[-8848,-3648],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":455,"pos":[-8448,-3632],"params":["Inherit","False","Property","_BaseMap_ST","Main UVs","12","0","Create","False","0","0","0","False","0","False","Object","-1","","1,1,0,0","0,0,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":456,"pos":[-9024,-3728],"params":["Inherit","False","Property","_UVBase","UV Set","11","1","[Enum]","Create","False","0","4","UV0","0","UV1","1","UV2","2","UV3","3","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":457,"pos":[-5152,-2272],"params":["Inherit","False","126.5998","125.3591","View Direction","1","461","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.ViewDirInputsCoordNode, AmplifyShaderEditor","id":458,"pos":[-5360,-2224],"params":["Inherit","False","World","True","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.CustomExpressionNode, AmplifyShaderEditor","id":459,"pos":[-8800,-3728],"params":["Inherit","False","switch (m_switch) {\ndefault:\ncase 0:\nreturn m_UV0;\ncase 1:\nreturn m_UV1;\ncase 2:\nreturn m_UV2;\ncase 3:\nreturn m_UV3;\n}","2","Create","5","True","m_switch","FLOAT","0","In","","Inherit","False","True","m_UV0","FLOAT2","0,0","In","","Inherit","False","True","m_UV1","FLOAT2","0,0","In","","Inherit","False","True","m_UV2","FLOAT2","0,0","In","","Inherit","False","True","m_UV3","FLOAT2","0,0","In","","Inherit","False","float2 switch UV Mode","True","False","0","","False","5","0","FLOAT","0","False","1","FLOAT2","0,0","False","2","FLOAT2","0,0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":460,"pos":[-8160,-3648],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":461,"pos":[-5136,-2224],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":462,"pos":[-8000,-3728],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":463,"pos":[-8000,-3568],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":464,"pos":[-5152,-2480],"params":["Inherit","False","126.5998","125.3591","Normal Face","1","468","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":465,"pos":[-5008,-2240],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":466,"pos":[-5360,-2432],"params":["Inherit","False","Normal Face","-1","","72709","f4725843c667a994e8a7e4987db394b2","2,88,0,86,0","0","1","FLOAT3","30"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":467,"pos":[-7808,-3728],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":468,"pos":[-5136,-2432],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":469,"pos":[-5008,-2352],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":470,"pos":[-7680,-3728],"params":["Float","False","UV/_BaseMap_ST","-1","True","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":471,"pos":[-6576,-4016],"params":["Inherit","False","470","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DotProductOpNode, AmplifyShaderEditor","id":472,"pos":[-4944,-2432],"params":["Inherit","False","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":473,"pos":[-6880,-3936],"params":["Inherit","True","Property","_BaseMap","Base Map","10","2","[SingleLineTexture]","[MainTexture]","Create","False","0","0","0","False","1","Space(15)","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":474,"pos":[-6304,-3936],"params":["Inherit","True","Property","_TextureSample12","Texture Sample 0","22","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.AbsOpNode, AmplifyShaderEditor","id":475,"pos":[-4816,-2432],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":476,"pos":[-5952,-3936],"params":["Inherit","False","Alpha Split","-1","","72710","07dab7960105b86429ac8eebd729ed6d","0","1","2","COLOR","0,0,0,0","False","2","FLOAT3","0","FLOAT","6"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":477,"pos":[-4704,-2432],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":400,"pos":[-1392,-3312],"params":["Inherit","False","2936.729","2031.174","Vector Displacement  Mapping","56","365","348","379","413","378","418","416","349","360","376","346","356","355","361","358","357","353","362","327","369","368","375","347","364","354","367","414","363","344","343","342","333","334","394","374","388","384","324","339","326","336","380","335","340","325","417","423","426","424","421","419","422","420","425","854","845","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":478,"pos":[-5744,-3808],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":479,"pos":[-4560,-2432],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":480,"pos":[-5696,-3168],"params":["Inherit","False","123.2101","114.5652","Alpha","1","485","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":344,"pos":[-1312,-3104],"params":["Inherit","False","Property","_VDMUVs","VDM UVs","60","0","Create","False","0","0","0","False","0","False","Object","-1","","1,1,0,0","1,1,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":481,"pos":[-5744,-3184],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":482,"pos":[-4400,-2432],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":483,"pos":[-4400,-2352],"params":["Inherit","False","Constant","_Float15","Float 1","18","0","Create","True","0","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":484,"pos":[-5488,-3216],"params":["Inherit","False","675.3195","564.4232","Alpha Clip Remap","11","588","587","502","499","498","497","496","494","493","491","490","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":342,"pos":[-1104,-3104],"params":["Inherit","False","FLOAT2","0","1","2","3","1","0","FLOAT4","0,0,0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":363,"pos":[-1312,-3232],"params":["Inherit","False","0","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":485,"pos":[-5680,-3136],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.StaticSwitch, AmplifyShaderEditor","id":486,"pos":[-4208,-2432],"params":["Inherit","False","Property","_Keyword16","Keyword 0","16","0","Create","True","0","0","0","False","0","False","","0","0","0","False","UNITY_PASS_SHADOWCASTER","Toggle","2","Key0","Key1","Fetch","False","True","All","9","1","FLOAT","0","False","0","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","4","FLOAT","0","False","5","FLOAT","0","False","6","FLOAT","0","False","7","FLOAT","0","False","8","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":487,"pos":[-4016,-2544],"params":["Inherit","False","Constant","_Constant3","Constant","15","0","Create","True","1","","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":488,"pos":[-4176,-2320],"params":["Inherit","False","Property","_EnableClipGlancingAngle","Enable Clip Glancing Angle","7","1","[Toggle]","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":489,"pos":[-3680,-2592],"params":["Inherit","False","126.9434","132.6895","Glancing Angle","1","495","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":333,"pos":[-928,-3232],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":343,"pos":[-1104,-3024],"params":["Inherit","False","FLOAT2","2","3","2","3","1","0","FLOAT4","0,0,0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":490,"pos":[-5344,-3056],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":491,"pos":[-5456,-3136],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":492,"pos":[-3840,-2544],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":334,"pos":[-768,-3040],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":493,"pos":[-5328,-3136],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":494,"pos":[-5200,-3040],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":495,"pos":[-3664,-2544],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":496,"pos":[-5456,-3008],"params":["Inherit","False","Property","_AlphaRemapMin","Alpha Remap Min","3","0","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":497,"pos":[-5456,-2928],"params":["Inherit","False","Property","_AlphaRemapMax","Alpha Remap Max","4","0","Create","False","0","0","0","False","0","False","Object","-1","","1","1","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":420,"pos":[-656,-2992],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.TFHCRemapNode, AmplifyShaderEditor","id":498,"pos":[-5136,-3136],"params":["Inherit","False","5","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","3","FLOAT","0","False","4","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TFHCRemapNode, AmplifyShaderEditor","id":499,"pos":[-5136,-2960],"params":["Inherit","False","5","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","3","FLOAT","0","False","4","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":500,"pos":[-3504,-2544],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":501,"pos":[-3280,-3232],"params":["Inherit","False","457.3438","491.9505","URP Alpha Cutoff Enable","5","617","511","508","507","504","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":422,"pos":[-640,-2432],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":375,"pos":[-912,-2448],"params":["Inherit","True","Property","_VDMMap","VDM Map","56","2","[Header]","[SingleLineTexture]","Create","False","1","VECTOR DISPLACEMENT","0","0","False","0","False","","None","cfedd5f350467c44195a77151e768abd","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":502,"pos":[-4928,-3136],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":503,"pos":[-3504,-3040],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":504,"pos":[-3184,-3184],"params":["Inherit","False","133.5098","127.02","Alpha","1","506","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":347,"pos":[-592,-2448],"params":["Inherit","True","Property","_TextureSample1","Texture Sample 1","14","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":505,"pos":[-3456,-3136],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":369,"pos":[-432,-2608],"params":["Float","False","Property","_ExtrudeAmount","Extrude Amount","57","0","Create","True","1","","0","0","False","0","False","Object","-1","","0.1","0.212","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":354,"pos":[-272,-2416],"params":["Inherit","False","FLOAT3","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":506,"pos":[-3168,-3136],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":507,"pos":[-3184,-3040],"params":["Inherit","False","Constant","_Float16","Float 3","14","0","Create","True","0","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":508,"pos":[-3216,-2960],"params":["Inherit","False","Property","_AlphaClip","Alpha Clipping","1","2","[HideInInspector]","[Toggle]","Create","False","0","0","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":509,"pos":[-2288,-3088],"params":["Inherit","False","133","139","Alpha","1","518","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":510,"pos":[-2288,-2560],"params":["Inherit","False","128","133.5","Alpha Clip","1","519","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.TFHCRemapNode, AmplifyShaderEditor","id":368,"pos":[-96,-2592],"params":["Inherit","False","5","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","100","False","3","FLOAT","0","False","4","FLOAT","5","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TransformDirectionNode, AmplifyShaderEditor","id":364,"pos":[-112,-2416],"params":["Inherit","False","Tangent","Object","False","Fast","True","1","0","FLOAT3","0,0,0","False","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":511,"pos":[-2976,-3040],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":512,"pos":[-3152,-2512],"params":["Float","False","Property","_Cutoff","Threshold","2","1","[HideInInspector]","Create","False","0","0","0","False","0","False","Object","-1","","0.5","0.5","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":513,"pos":[-5088,-1472],"params":["Inherit","False","821.8861","800.4044","Detail Map","12","892","857","692","691","689","688","687","686","685","684","525","524","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":514,"pos":[-4688,-6560],"params":["Inherit","False","2984.542","1198.971","Translucency","31","868","867","866","865","864","843","842","841","833","832","831","830","829","828","826","822","821","820","819","609","608","606","605","601","600","599","598","531","530","529","528","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":515,"pos":[-4688,-5312],"params":["Inherit","False","2991.272","847.1467","Transmission","27","874","873","872","871","870","869","840","839","818","817","816","813","812","811","810","809","807","611","610","607","604","603","602","535","534","533","532","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":516,"pos":[-4784,-4032],"params":["Inherit","False","1553.581","713.8082","Specular Color from Metallic","20","875","844","677","650","648","647","646","645","644","643","642","640","639","638","636","635","634","538","537","536","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":517,"pos":[-2832,-2368],"params":["Inherit","False","453.3634","492.8309","Use Shadow Threshold","5","887","682","680","618","541","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":367,"pos":[128,-2416],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":518,"pos":[-2272,-3040],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":519,"pos":[-2272,-2512],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":520,"pos":[896,-4288],"params":["Inherit","False","234.6637","136.078","[HideInInspector]","1","856","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":521,"pos":[-7168,-992],"params":["Inherit","False","2000.022","510.2532","Detail","8","890","889","673","672","671","577","561","560","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":522,"pos":[-7200,1648],"params":["Inherit","False","1640.25","701.5707","Detail","15","905","904","781","780","779","778","777","773","772","771","565","564","563","551","550","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":523,"pos":[-3184,-3984],"params":["Inherit","False","1487.807","572.7291","Detail Map","15","877","876","678","674","661","659","658","657","656","655","654","653","652","579","569","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":526,"pos":[-4224,-1504],"params":["Inherit","False","1411.286","825.0394","Normal Mode Flip","13","896","895","894","893","835","696","694","693","585","584","583","582","581","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":539,"pos":[-6432,256],"params":["Inherit","False","1445.97","364.6885","Smoothness (Specular Workflow)","9","900","899","834","704","703","702","701","614","613","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":540,"pos":[-4304,1360],"params":["Inherit","False","476.7998","232.2001","Specular Color from Metallic","2","774","770","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":542,"pos":[-4016,-7488],"params":["Inherit","False","2312.876","911.3281","Clear Coat URP","22","863","862","861","860","803","802","799","798","797","796","795","794","793","792","628","625","624","623","622","621","620","619","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":543,"pos":[-2992,-8528],"params":["Inherit","False","1282.057","1017.977","Refraction","9","859","858","805","804","801","800","631","630","629","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":544,"pos":[-9136,-4112],"params":["Inherit","False","563.2039","242.336","Main Litght","2","837","836","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":417,"pos":[208,-1776],"params":["Inherit","False","982.4349","347.2087","Example VDM Mask","6","415","366","387","395","337","396","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":524,"pos":[-5056,-1312],"params":["Inherit","False","130.2314","137.3408","Normal A","1","683","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":525,"pos":[-5056,-848],"params":["Inherit","False","130.2314","137.3408","Normal B","1","690","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":527,"pos":[-2288,-2224],"params":["Inherit","False","130.563","124.6169","Alpha Clip Shadow","1","679","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":528,"pos":[-2800,-6336],"params":["Inherit","False","128.7934","124.2392","MainLightColor","1","825","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":529,"pos":[-2800,-6208],"params":["Inherit","False","127.8384","126.966","BaseColor","1","824","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":530,"pos":[-2800,-6064],"params":["Inherit","False","133.7052","125.7826","Thickness Map","1","823","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":531,"pos":[-3200,-5680],"params":["Inherit","False","163.5051","131.1326","Translucency Color","1","827","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":532,"pos":[-3184,-4832],"params":["Inherit","False","154.2383","128.3659","Transmission Color","1","806","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":533,"pos":[-3024,-4992],"params":["Inherit","False","155.8384","126.966","Transmission Map","1","808","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":534,"pos":[-2832,-5248],"params":["Inherit","False","128.7934","124.2392","MainLightColor","1","814","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":535,"pos":[-2832,-5120],"params":["Inherit","False","127.8384","126.966","BaseColor","1","815","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":536,"pos":[-4080,-3840],"params":["Inherit","False","122","126.45","Metallic","1","641","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":537,"pos":[-4080,-3984],"params":["Inherit","False","122","126.45","BaseColor","1","649","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":538,"pos":[-3680,-3536],"params":["Inherit","False","122","126.45","Specular Color","1","637","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":541,"pos":[-2704,-2320],"params":["Inherit","False","133.5098","127.02","Shadow Threshold","1","681","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":378,"pos":[288,-2416],"params":["Inherit","False","VDMVertexOffset","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":546,"pos":[-2112,-3040],"params":["Inherit","False","Output/Alpha","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":545,"pos":[-2112,-2512],"params":["Inherit","False","Output/Alpha Clip Threshold","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":547,"pos":[-7120,-1264],"params":["Inherit","False","228.5497","100","Normal Map","","0,0,0,1","_BumpMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":548,"pos":[-7152,1424],"params":["Inherit","False","245.6435","100","Specular Map","","0,0,0,1","_SpecGlossMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":549,"pos":[-5712,1232],"params":["Inherit","False","210.1299","100","Specular Color","","0,0,0,1","_SpecColor","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":552,"pos":[-5312,-272],"params":["Inherit","False","199.876","100","Metallic","","0,0,0,1","_Metallic","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":553,"pos":[-7136,2896],"params":["Inherit","False","224.9755","100","Emissive Color Map","","0,0,0,1","_EmissionMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":554,"pos":[-6400,2576],"params":["Inherit","False","221.4641","100","Emissive Color","","0,0,0,1","_EmissionColor","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":558,"pos":[-7120,-96],"params":["Inherit","False","229.7402","100","Metallic Map","","0,0,0,1","_MetallicGlossMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":559,"pos":[-7168,864],"params":["Inherit","False","222.5732","100","Occlusion Map","","0,0,0,1","_OcclusionMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":562,"pos":[-4816,944],"params":["Inherit","False","178.6","100","","","0,0,0,1","Saturate Occclusion to Prevent Nan in Unity","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":566,"pos":[-5776,-1104],"params":["Inherit","False","259.2456","100","Normal Scale","","0,0,0,1","_BumpScale","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":567,"pos":[-5696,-4128],"params":["Inherit","False","204.1271","100.606","[MainColor] Base Color","","0,0,0,1","_BaseColor","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":568,"pos":[-7120,-3936],"params":["Inherit","False","222.1816","100","[MainTexture] Base Map","","0,0,0,1","_BaseMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":573,"pos":[-1632,-4080],"params":["Inherit","False","287.8184","127.5884","Base Color","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":574,"pos":[-4640,2704],"params":["Inherit","False","286.918","140.7383","Emisssion","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":575,"pos":[-3632,1264],"params":["Inherit","False","264.3614","129.7891","Specular","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":576,"pos":[-4608,736],"params":["Inherit","False","258.418","116.7383","Occlusion","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":578,"pos":[-4800,-256],"params":["Inherit","False","259.418","128.2383","Metallic","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":580,"pos":[-5824,2736],"params":["Inherit","False","226.633","100.6667","Emissive Intensity","","0,0,0,1","_EmissiveIntensity","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":612,"pos":[-4912,176],"params":["Inherit","False","227.418","128.2383","Smoothness","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":615,"pos":[-4832,1600],"params":["Inherit","False","352.4026","175.9038","Specular Strength","","0,0,0,1","_SpecularStrength\n\nThe vast majority of non-metallic materials have a reflectance of 4 percent - which can be acheived by setting the range slider to 0.5. Setting the slider to 1 gives you a 4.8 percent reflectance and setting the slider to 0.01 gives you a reflectance of 3.4 percent.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":616,"pos":[-5520,1008],"params":["Inherit","False","252.7636","100","Occlusion Strength","","0,0,0,1","_OcclusionStrength","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":914,"pos":[896,-4448],"params":["Inherit","False","258.4","128","Specular Workflow","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":325,"pos":[-80,-2256],"params":["Inherit","False","194.7","100","Swizzle","","0,0,0,1","Swizzled normal map axis X and Y","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":418,"pos":[272,-2704],"params":["Inherit","False","212.5168","176.4097","","","0,0,0,1","Mask","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":425,"pos":[528,-2032],"params":["Inherit","False","247.1831","141.1","to avoid nan after normalizing","","0,0,0,1","mixedNormal.z += 1e-5f;","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":550,"pos":[-7136,1840],"params":["Inherit","False","233.498","100","Detail Mask","","0,0,0,1","_DetailMask","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":551,"pos":[-7136,2128],"params":["Inherit","False","226.9365","100","Base Map","","0,0,0,1","_DetailAlbedoMap\n  (linearGrey)","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":555,"pos":[-8448,-2704],"params":["Inherit","False","204.5583","104.4932","Detail UVs","","0,0,0,1","_DetailAlbedoMap_ST","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":556,"pos":[-8448,-2208],"params":["Inherit","False","195.2663","105.6001","Detail UVs","","0,0,0,1","_EmissionMap_ST","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":557,"pos":[-9024,-2384],"params":["Inherit","False","161.1286","107.771","UV Set","","0,0,0,1","_UVEmissive","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":560,"pos":[-7120,-800],"params":["Inherit","False","221.9141","107.2385","Normal Map","","0,0,0,1","_DetailNormalMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":561,"pos":[-5776,-640],"params":["Inherit","False","253.6792","105.8333","Detail Normal Scale","","0,0,0,1","_DetailNormalMapScale","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":563,"pos":[-5984,1856],"params":["Inherit","False","225.3013","114.2447","_DetailMask","","0,0,0,1","The mask use the alpha channel of the selected texture. ","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":564,"pos":[-6304,1696],"params":["Inherit","False","230.7813","126.7198","UV _DetailMask","","0,0,0,1","The Tiling and Offset settings have no effect on the mask. Use this setting to scale the Base Map","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":565,"pos":[-5984,2208],"params":["Inherit","False","225.854","115.1665","_DetailAlbedoMap","","0,0,0,1","Unity blends this map with the Surface Base Map using the overlay mode","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":569,"pos":[-2880,-3536],"params":["Inherit","False","255","100","Detail Scale","","0,0,0,1","_DetailAlbedoMapScale","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":570,"pos":[-8448,-3456],"params":["Inherit","False","221.1643","103.8476","Main UVs","","0,0,0,1","_BaseMap_ST","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":571,"pos":[-9056,-2880],"params":["Inherit","False","161.9284","106.1709","UV Set","","0,0,0,1","_UVDetail","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":572,"pos":[-9040,-3648],"params":["Inherit","False","158.7292","106.1709","UV Set","","0,0,0,1","_UVBase","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":577,"pos":[-6304,-944],"params":["Inherit","False","256.5811","126.8863","UV _DetailNormalMap","","0,0,0,1","The Tiling and Offset settings have no effect on the mask. Use this setting to scale the Base Map","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":579,"pos":[-2144,-3632],"params":["Inherit","False","355.8364","122.1206","ENABLE DETAIL","","0,0,0,1","_DETAIL_MULX2\n\n#pragma shader_feature_local _ _DETAIL_MULX2\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":581,"pos":[-4144,-1184],"params":["Inherit","False","330.7527","175.3431","","","0,0,0,1","Float(Flip, 0, Mirror, 1, None, 2)]\n_DoubleSidedConstantsFlip\n*Flip      = (-1, -1, -1)\n_DoubleSidedConstantsMirror\n*Mirror  = (1, 1, -1)\n_DoubleSidedConstantsNone\n*None   = (1, 1, 1) \n\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":582,"pos":[-3680,-1456],"params":["Inherit","False","367.2838","147.6663","Normal Mode","","0,0,0,1","_DoubleSidedNormalMode\nEnum(Flip _Mirror _None)\n\nFor the 'Flip' mode, we should not modify the tangent and the bitangent which correspond to the surface derivatives","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":583,"pos":[-3120,-1072],"params":["Inherit","False","262.3634","144.2666","Switch by Face Node","","0,0,0,1","The Switch by Face outputs relays one of its inputs according to if the rendered surface is facing the camera ( Front ) or facing away from the camera ( Back ).","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":584,"pos":[-3456,-1024],"params":["Inherit","False","307.5","237","_NormalMode float3 switch ","","0,0,0,1","switch (m_switch) {\n\tcase 0:\n\t\treturn m_Flip;\n\tcase 1:\n\t\treturn m_Mirror;\n\tdefault:\n\tcase 2:\n\t\treturn m_None;\n}","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":585,"pos":[-3936,-1344],"params":["Inherit","False","234.5","100","Normal Mode","","0,0,0,1","_DoubleSidedNormalMode","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":589,"pos":[-2288,-2688],"params":["Inherit","False","267.918","112.5717","Alpha Clip Threshold","","0,0,0,1","Fragments with an alpha below this value are discarded. Expected range 0 - 1.\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":594,"pos":[-3152,-2624],"params":["Inherit","False","355.7114","100","[HideInInspector]  Threshold","","1,0.682353,0,1","_Cutoff(\"Alpha Cutoff\", Range(0.0, 1.0)) = 0.5\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":595,"pos":[-2288,-2928],"params":["Inherit","False","261.5388","123.116","Alpha","","0,0,0,1","Defines material's alpha value. Used for transparency and/or alpha clip. Expected range 0 - 1.\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":596,"pos":[-3152,-2192],"params":["Inherit","False","263.8592","154.4252","Shadow Threshold","","0,0,0,1","_AlphaCutoffShadow","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":597,"pos":[-2288,-2384],"params":["Inherit","False","295.0291","136.9895","Alpha Clip Threshold Shadow","","0,0,0,1","this property will show in the \"Surface Options\" of template works with Opaue also when a texture has alpha channel","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":598,"pos":[-3168,-5504],"params":["Inherit","False","254.0856","100","Translucency Ambient","","0,0,0,1","_TranslucencyAmbient","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":599,"pos":[-2928,-5840],"params":["Inherit","False","248.2048","100","Translucency Strength","","0,0,0,1","_TranslucencyStrength","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":600,"pos":[-4400,-6288],"params":["Inherit","False","734.628","146.8739","","","0,0,0,1","Features brought from the BIRP version of the ASE's Standard Model.\n\nboth defintions from the ASE's Wiki site Manual for these features.\n\nLink:https://wiki.amplify.pt/index.php?title=Unity_Products:Amplify_Shader_Editor/Manual","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":601,"pos":[-2160,-6480],"params":["Inherit","False","384.24","162.0362","Translucency","","0,0,0,1","The Translucency input allows you to approximate SSS (Sub-Surface Scattering) effects in a simple and optimized manner by controlling the light-normal angle falloff offset. It is usually used for skin effects but flexible enough for other uses.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":602,"pos":[-2320,-5072],"params":["Inherit","False","378.4587","162.0362","Transmission","","0,0,0,1","The Transmission is a highly optimized way of approximating light scattering. In other words, it defines how much light passes through a surface when lit from behind, which is ideal for less detailed assets such as leaves, cloth, or even wax objects.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":603,"pos":[-4368,-5232],"params":["Inherit","False","734.5953","154.7303","","","0,0,0,1","Features brought from the BIRP version of the ASE's Standard Model.\n\nboth defintions from the ASE's Wiki site Manual for these features.\n\nLink:https://wiki.amplify.pt/index.php?title=Unity_Products:Amplify_Shader_Editor/Manual","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":604,"pos":[-4624,-4944],"params":["Inherit","False","190.9335","104.6667","Transmission Map","","0,0,0,1","_TransmissionMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":605,"pos":[-4624,-6016],"params":["Inherit","False","197.2666","100.7334","Translucency Map","","0,0,0,1","_TranslucencyMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":606,"pos":[-3504,-5856],"params":["Inherit","False","208.5335","100","Translucency Feather","","0,0,0,1","_TranslucencyFeather","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":607,"pos":[-3728,-4768],"params":["Inherit","False","257.3333","100","Transmission Feather","","0,0,0,1","_TransmissionFeather","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":608,"pos":[-3696,-5632],"params":["Inherit","False","228.6667","106.6667","Translucency Color","","0,0,0,1","_TranslucencyColor","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":609,"pos":[-2416,-6128],"params":["Inherit","False","230","100","ENABLE TRANSLUCENCY","","0,0,0,1","_TranslucencyMapEnable","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":610,"pos":[-2624,-4928],"params":["Inherit","False","230","100","ENABLE TRANSMISSION","","0,0,0,1","_TransmissionMapEnable","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":611,"pos":[-2912,-4688],"params":["Inherit","False","226","100","Transmission Strength","","0,0,0,1","_TransmissionStrength","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":613,"pos":[-6384,336],"params":["Inherit","False","257.6035","211.2","Smoothness texture channel","","0,0,0,1","_Smoothnesstexturechannel\n\nSpecular Alpha,0,Albedo Alpha,1\n\nAlpha_SpecGlossMap\nAlpha_BaseColor","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":614,"pos":[-5616,480],"params":["Inherit","False","150","100","Smoothness","","0,0,0,1","_Glossiness","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":619,"pos":[-2944,-6800],"params":["Inherit","False","513.9992","164.428","","","0,0,0,1","Adds an extra Material layer which simulates a transparent and thin coating on top of the base Material.\n\nPerformance impact: \nRendering Clear Coat has roughly twice the cost of rendering a base material, because the lighting is evaluated once per layer.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":620,"pos":[-2128,-7376],"params":["Inherit","False","287.7215","128.7265","Coat Mask","","0.05660379,0.05660379,0.05660379,1","This property defines the intensity of the effect: 0 - no effect, 1 - maximum effect. Setting the Mask value to 0 does not disable the feature.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":621,"pos":[-2112,-7088],"params":["Inherit","False","283.4784","128.5125","Coat Smoothness (URP Only)","","0,0,0,1","This property defines the spread of highlights on the surface. 0 gives wide, rough highlights. 1 gives sharp, glasslike highlights.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":622,"pos":[-3392,-6848],"params":["Inherit","False","227.7289","100","Clear Coat Smoothness","","0,0,0,1","_ClearCoatSmoothness","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":623,"pos":[-2848,-7056],"params":["Inherit","False","206.9745","100","Clear Coat Mask","","0,0,0,1","_ClearCoatMask\n\n\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":624,"pos":[-2816,-7344],"params":["Inherit","False","200.9919","100","ENABLE COAT MASK","","0,0,0,1","_ClearCoat\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":625,"pos":[-2336,-7104],"params":["Inherit","False","158.8581","122.2543","","","0,0,0,1","Ensure that surfaceData.coatMask is 0 if the feature is not enabled","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":626,"pos":[-9024,-2000],"params":["Inherit","False","157.9132","100","UV Mode","","0,0,0,1","_UVClearCoat","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":627,"pos":[-8448,-1808],"params":["Inherit","False","195.8166","100.8008","Clear Coat UVs","","0,0,0,1","_ClearCoatMap_ST","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":628,"pos":[-3984,-7264],"params":["Inherit","False","259.0678","149.1019","Clear Coat Map","","0,0,0,1","_ClearCoatMap\n\nReturns clear coat parameters\n.x/.r == mask\n.y/.g == smoothness\n\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":629,"pos":[-2848,-7840],"params":["Inherit","False","213.0498","131.5","Transmittance Color","","0,0,0,1","_TransmittanceColor\n\nRefractive Materials can colorize light that passes through them","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":630,"pos":[-2848,-8464],"params":["Inherit","False","462.4864","290.6404","Index of Refraction","","0.06603771,0.06603771,0.06603771,1","_Ior\n\nSet the index of refraction for this Material. Different real-world materials have different indices of refraction. For example, water has an index of refraction of 1.33.\n\n1.00 = Air\n1.33 = Water \n1.31  = Ice\n1.52  = Glass\n1.49 = Plastic Plexiglass\n1.59 = Plastic Polystyrene\n2.41 = Diamond\n1.77 = Sapphire","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":631,"pos":[-2144,-7968],"params":["Inherit","False","287.2014","102.7213","Refracted Color","","0,0,0,1","_RefractionTransmittanceColor\n\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":915,"pos":[-2800,-2912],"params":["Inherit","False","462.1143","191.4494","ASE v1.9.9.10 and higher UnityEditor.ShaderGraphUnlitGUI","","1,0,0,1","Properties used in templates so we set Variable Mode = Create \n\n_AlphaClip\n_Cutoff\n\n_UseShadowThreshold\n_AlphaCutoffShadow\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":396,"pos":[544,-1648],"params":["Inherit","False","197.9399","100","Emission","","0,0,0,1","Emission Map can be added based on users need\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":586,"pos":[-4176,-2240],"params":["Inherit","False","236.0348","100","Enable Clip Glancing Angle","","0,0,0,1","_EnableClipGlancingAngle\n\nToggle","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":587,"pos":[-5456,-2848],"params":["Inherit","False","201.3819","121.4258","Alpha Remap","","0,0,0,1","_AlphaRemapMin\n_AlphaRemapMax","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":588,"pos":[-5136,-2784],"params":["Inherit","False","224.734","100","","","0,0,0,1","Controls a remap for the alpha channel in base color","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":590,"pos":[-4944,-2336],"params":["Inherit","False","245.1846","142.9977","","","0,0,0,1","The result of this dot product is white when the faces are pointed toward the camera, and black when they're pointed away.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":591,"pos":[-5360,-2544],"params":["Inherit","False","166.6361","100","Normal Face","","0,0,0,1","World Space\nSafe Normalize = Off","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":592,"pos":[-5360,-2336],"params":["Inherit","False","158.0075","100","View Direction","","0,0,0,1","World Space","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":593,"pos":[-4336,-2544],"params":["Inherit","False","283.651","102.3999","UNITY_PASS_SHADOWCASTER","","0.009433985,0.009433985,0.009433985,1","Set to False so shadows do not get included in clip for glancing angles","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":617,"pos":[-3216,-2880],"params":["Inherit","False","346.0405","113.2595","[HideInInspector] [ToggleUI] Alpha Clipping","","1,0.682353,0,1","[ToggleUI] _AlphaClip(\"__clip\", Float) = 0.0","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":618,"pos":[-2800,-2016],"params":["Inherit","False","410.7847","119.7227","[ToggleUI] Use Shadow Threshold","","0,0,0,1","_UseShadowThreshold\n","0","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":419,"pos":[-656,-2992],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":423,"pos":[-656,-2992],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":424,"pos":[-640,-2112],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":376,"pos":[-896,-2144],"params":["Inherit","True","Property","_BumpMapVDM","Normal Map","61","2","[Normal]","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","876de209eecfa1d46b133f7f6abeda72","True","bump","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":374,"pos":[-896,-2912],"params":["Inherit","True","Property","_MainTexVDM","Base Map","59","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","897c9014cba411f47bd7278a4bc3d31e","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":336,"pos":[-576,-2912],"params":["Inherit","True","Property","_TextureSample0","Texture Sample 0","15","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":353,"pos":[-496,-1952],"params":["Half","False","Property","_NormalStrengthVDM","Normal Strength","62","0","Create","False","1","","0","0","False","0","False","Object","-1","","0.95","1.32","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":362,"pos":[-576,-2144],"params":["Inherit","True","Property","_TextureSample2","Texture Sample 2","15","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":349,"pos":[0,-2144],"params":["Inherit","False","FLOAT3","1","0","2","3","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":348,"pos":[128,-2048],"params":["Inherit","False","365","BaseMap_Alpha","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":357,"pos":[352,-2160],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.NormalizeNode, AmplifyShaderEditor","id":358,"pos":[512,-2160],"params":["Inherit","False","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.BreakToComponentsNode, AmplifyShaderEditor","id":356,"pos":[688,-2160],"params":["Inherit","False","FLOAT3","1","0","FLOAT3","0,0,0","False","16","FLOAT","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT","5","FLOAT","6","FLOAT","7","FLOAT","8","FLOAT","9","FLOAT","10","FLOAT","11","FLOAT","12","FLOAT","13","FLOAT","14","FLOAT","15"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":426,"pos":[592,-1984],"params":["Float","False","Constant","_Float8","Float 7","9","0","Create","True","0","0","0","False","0","False","Object","-1","","0.001","0.001","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":326,"pos":[-64,-2928],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":355,"pos":[816,-2064],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":413,"pos":[288,-2624],"params":["Inherit","False","VDMMask","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":346,"pos":[944,-2160],"params":["Inherit","False","FLOAT3","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":416,"pos":[944,-2032],"params":["Inherit","False","413","VDMMask","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":337,"pos":[784,-1728],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":387,"pos":[464,-1728],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":366,"pos":[256,-1728],"params":["Half","False","Constant","_UVMappingMaskEmissive","Mask Emissive","9","1","[HideInInspector]","Create","False","1","","0","0","False","0","False","Object","-1","","0.003921569,0,0,0","0,0,0,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":415,"pos":[592,-1536],"params":["Inherit","False","413","VDMMask","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":395,"pos":[960,-1728],"params":["Inherit","False","VDMEmission","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":394,"pos":[704,-3008],"params":["Inherit","False","VDMBaseColor","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":340,"pos":[-512,-3120],"params":["Half","False","Property","_BaseColorVDM","Base Color","58","0","Create","False","0","0","0","False","0","False","Object","-1","","0.9245283,0.9245283,0.9245283,0","0.9245283,0.9245283,0.9245283,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":335,"pos":[-256,-3120],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":380,"pos":[-256,-2912],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":324,"pos":[512,-3024],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":339,"pos":[336,-2960],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":414,"pos":[304,-2816],"params":["Inherit","False","413","VDMMask","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":365,"pos":[-256,-2720],"params":["Inherit","False","BaseMap_Alpha","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":388,"pos":[240,-2768],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":384,"pos":[256,-2800],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.Compare, AmplifyShaderEditor","id":327,"pos":[112,-2624],"params":["Inherit","False","0","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.UnpackScaleNormalNode, AmplifyShaderEditor","id":360,"pos":[-256,-2144],"params":["Inherit","False","Tangent","2","0","FLOAT4","0,0,0,0","False","1","FLOAT","1","False","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":421,"pos":[-656,-2896],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":633,"pos":[-6592,-3792],"params":["Inherit","False","SamplerState/MainTex","-1","True","1","0","SAMPLERSTATE","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":634,"pos":[-3936,-3584],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":635,"pos":[-3920,-3504],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":636,"pos":[-3936,-3456],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":637,"pos":[-3664,-3488],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":638,"pos":[-3936,-3728],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":639,"pos":[-3936,-3728],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":640,"pos":[-3920,-3856],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":641,"pos":[-4064,-3792],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":642,"pos":[-4096,-3488],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","FLOAT4","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":643,"pos":[-3872,-3584],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":644,"pos":[-3712,-3680],"params":["Inherit","False","2","0","FLOAT","0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":645,"pos":[-4096,-3680],"params":["Inherit","False","FLOAT","3","1","2","3","1","0","FLOAT4","0,0,0,0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":646,"pos":[-3872,-3488],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":647,"pos":[-4736,-3504],"params":["Inherit","False","Constant","_Vector10","Vector 0","0","0","Create","True","0","0","0","False","0","False","Object","-1","","0.2209163,0.2209163,0.2209163,0.7790837","0,0,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":648,"pos":[-3520,-3488],"params":["Inherit","False","Specular Color from Metallic","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":649,"pos":[-4064,-3936],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.StaticSwitch, AmplifyShaderEditor","id":650,"pos":[-4448,-3680],"params":["Float","False","Property","_UNITY_COLORSPACE_GAMMA1","UNITY_COLORSPACE_GAMMA","0","0","Create","True","0","0","0","False","0","False","","0","0","0","False","UNITY_COLORSPACE_GAMMA","Toggle","2","Key0","Key1","Fetch","False","True","All","9","1","FLOAT4","0,0,0,0","False","0","FLOAT4","0,0,0,0","False","2","FLOAT4","0,0,0,0","False","3","FLOAT4","0,0,0,0","False","4","FLOAT4","0,0,0,0","False","5","FLOAT4","0,0,0,0","False","6","FLOAT4","0,0,0,0","False","7","FLOAT4","0,0,0,0","False","8","FLOAT4","0,0,0,0","False","1","FLOAT4","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":652,"pos":[-2272,-3936],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":653,"pos":[-2560,-3792],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":654,"pos":[-2928,-3712],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":655,"pos":[-2752,-3728],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":656,"pos":[-2112,-3808],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":657,"pos":[-2336,-3792],"params":["Inherit","False","Lerp White To","-1","","72711","047d7c189c36a62438973bad9d37b1c2","0","2","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":658,"pos":[-2976,-3792],"params":["Inherit","False","781","DetailMap","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":661,"pos":[-1920,-3712],"params":["Inherit","False","ENABLE DETAIL","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":662,"pos":[-6304,-1264],"params":["Inherit","True","Property","_TextureSample10","Texture Sample 1","21","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.UnpackScaleNormalNode, AmplifyShaderEditor","id":663,"pos":[-5440,-1264],"params":["Inherit","False","Tangent","2","0","FLOAT4","0,0,0,0","False","1","FLOAT","1","False","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":664,"pos":[-6576,-1328],"params":["Inherit","False","470","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":665,"pos":[-5008,-112],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":666,"pos":[-6272,-96],"params":["Inherit","True","Property","_TextureSample13","Texture Sample 4","22","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":667,"pos":[-5952,-96],"params":["Inherit","False","Alpha Split","-1","","72712","07dab7960105b86429ac8eebd729ed6d","0","1","2","COLOR","0,0,0,0","False","2","FLOAT3","0","FLOAT","6"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":668,"pos":[-6528,-160],"params":["Inherit","False","470","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":669,"pos":[-6560,0],"params":["Inherit","False","633","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":670,"pos":[-6608,-1136],"params":["Inherit","False","SamplerState/BumpMap","-1","True","1","0","SAMPLERSTATE","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":671,"pos":[-6304,-800],"params":["Inherit","True","Property","_TextureSample14","Texture Sample 1","21","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.UnpackScaleNormalNode, AmplifyShaderEditor","id":672,"pos":[-5440,-800],"params":["Inherit","False","Tangent","2","0","FLOAT4","0,0,0,0","False","1","FLOAT","1","False","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":673,"pos":[-6624,-864],"params":["Inherit","False","746","UV/_DetailAlbedoMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.ColorSpaceDouble, AmplifyShaderEditor","id":674,"pos":[-3136,-3712],"params":["Inherit","False","0","5","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":675,"pos":[-5696,-3840],"params":["Inherit","False","Alpha_BaseColor","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":676,"pos":[-5728,-16],"params":["Inherit","False","Alpha_MetallicGlossMap","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":677,"pos":[-3520,-3936],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":678,"pos":[-1904,-3936],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":679,"pos":[-2272,-2176],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":680,"pos":[-2528,-2176],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":681,"pos":[-2688,-2272],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":682,"pos":[-2704,-2176],"params":["Inherit","False","Constant","_Float17","Float 3","14","0","Create","True","0","0","0","False","0","False","Object","-1","","0.01","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":683,"pos":[-5040,-1264],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":684,"pos":[-4624,-1184],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":685,"pos":[-4640,-1056],"params":["Inherit","False","661","ENABLE DETAIL","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SummedBlendNode, AmplifyShaderEditor","id":686,"pos":[-4848,-1184],"params":["Inherit","False","5","0","FLOAT2","0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT3","0,0,0","False","3","FLOAT","0","False","4","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":687,"pos":[-4576,-1264],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":688,"pos":[-4784,-1264],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":689,"pos":[-4912,-1072],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":690,"pos":[-5040,-800],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":691,"pos":[-4912,-800],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":692,"pos":[-4432,-1264],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":693,"pos":[-3344,-1264],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":694,"pos":[-3200,-1168],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwitchByFaceNode, AmplifyShaderEditor","id":696,"pos":[-3024,-1264],"params":["Inherit","False","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":697,"pos":[-5088,-4064],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":698,"pos":[-5248,-4128],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":699,"pos":[-5088,-3920],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":700,"pos":[-5024,-3936],"params":["Inherit","False","3","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":701,"pos":[-5792,320],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":702,"pos":[-6048,400],"params":["Inherit","False","675","Alpha_BaseColor","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":703,"pos":[-5328,320],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SaturateNode, AmplifyShaderEditor","id":704,"pos":[-5152,320],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":705,"pos":[-4928,320],"params":["Inherit","False","Output/Smoothness","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":706,"pos":[-4800,-112],"params":["Inherit","False","Output/Metallic","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":707,"pos":[-2784,-1264],"params":["Inherit","False","Output/Normal","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":708,"pos":[-2112,-2176],"params":["Inherit","False","Output/Alpha Clip Threshold Shadow","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":709,"pos":[-1632,-3936],"params":["Inherit","False","Output/Base Color","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":710,"pos":[-8848,-3440],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":711,"pos":[-8848,-3440],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":712,"pos":[-8848,-3312],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":713,"pos":[-8848,-3312],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":714,"pos":[-8848,-3184],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":715,"pos":[-8848,-3184],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":716,"pos":[-8848,-3056],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":717,"pos":[-8848,-3056],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":718,"pos":[-8848,-2848],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":719,"pos":[-8848,-2880],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":720,"pos":[-8848,-2896],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":721,"pos":[-8848,-2960],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":722,"pos":[-8848,-2368],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":723,"pos":[-8848,-2400],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":724,"pos":[-8848,-2432],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":725,"pos":[-8848,-2464],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":726,"pos":[-8800,-3488],"params":["Inherit","False","UV/Texcoord0","-1","True","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.CustomExpressionNode, AmplifyShaderEditor","id":727,"pos":[-8800,-2960],"params":["Inherit","False","switch (m_switch) {\ndefault:\ncase 0:\nreturn m_UV0;\ncase 1:\nreturn m_UV1;\ncase 2:\nreturn m_UV2;\ncase 3:\nreturn m_UV3;\n}","2","Create","5","True","m_switch","FLOAT","0","In","","Inherit","False","True","m_UV0","FLOAT2","0,0","In","","Inherit","False","True","m_UV1","FLOAT2","0,0","In","","Inherit","False","True","m_UV2","FLOAT2","0,0","In","","Inherit","False","True","m_UV3","FLOAT2","0,0","In","","Inherit","False","float2 switch UV Mode","True","False","0","","False","5","0","FLOAT","0","False","1","FLOAT2","0,0","False","2","FLOAT2","0,0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.CustomExpressionNode, AmplifyShaderEditor","id":728,"pos":[-8784,-2464],"params":["Inherit","False","switch (m_switch) {\ndefault:\ncase 0:\nreturn m_UV0;\ncase 1:\nreturn m_UV1;\ncase 2:\nreturn m_UV2;\ncase 3:\nreturn m_UV3;\n}","2","Create","5","True","m_switch","FLOAT","0","In","","Inherit","False","True","m_UV0","FLOAT2","0,0","In","","Inherit","False","True","m_UV1","FLOAT2","0,0","In","","Inherit","False","True","m_UV2","FLOAT2","0,0","In","","Inherit","False","True","m_UV3","FLOAT2","0,0","In","","Inherit","False","float2 switch UV Mode","True","False","0","","False","5","0","FLOAT","0","False","1","FLOAT2","0,0","False","2","FLOAT2","0,0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":729,"pos":[-8848,-3440],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":730,"pos":[-8848,-3312],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":731,"pos":[-8848,-3184],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":732,"pos":[-8848,-3056],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":733,"pos":[-8848,-2000],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":734,"pos":[-8848,-2016],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":735,"pos":[-8848,-2032],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":736,"pos":[-8848,-2048],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.CustomExpressionNode, AmplifyShaderEditor","id":737,"pos":[-8784,-2080],"params":["Inherit","False","switch (m_switch) {\ndefault:\ncase 0:\nreturn m_UV0;\ncase 1:\nreturn m_UV1;\ncase 2:\nreturn m_UV2;\ncase 3:\nreturn m_UV3;\n}","2","Create","5","True","m_switch","FLOAT","0","In","","Inherit","False","True","m_UV0","FLOAT2","0,0","In","","Inherit","False","True","m_UV1","FLOAT2","0,0","In","","Inherit","False","True","m_UV2","FLOAT2","0,0","In","","Inherit","False","True","m_UV3","FLOAT2","0,0","In","","Inherit","False","float2 switch UV Mode","True","False","0","","False","5","0","FLOAT","0","False","1","FLOAT2","0,0","False","2","FLOAT2","0,0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":738,"pos":[-8144,-2384],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":739,"pos":[-7984,-2464],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":740,"pos":[-7808,-2464],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":741,"pos":[-7984,-2320],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":742,"pos":[-7984,-2960],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":743,"pos":[-7808,-2960],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":744,"pos":[-8160,-2864],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":745,"pos":[-8000,-2816],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":746,"pos":[-7680,-2960],"params":["Float","False","UV/_DetailAlbedoMap_ST","-1","True","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":747,"pos":[-7984,-2080],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":748,"pos":[-8144,-2000],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":749,"pos":[-7984,-1920],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":750,"pos":[-7808,-2080],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":751,"pos":[-7680,-2464],"params":["Float","False","UV/_EmissionMap_ST","-1","True","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":752,"pos":[-6304,864],"params":["Inherit","True","Property","_TextureSample15","Texture Sample 4","22","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":753,"pos":[-5984,864],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":754,"pos":[-6560,768],"params":["Inherit","False","470","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":755,"pos":[-6576,960],"params":["Inherit","False","633","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.ScaleAndOffsetNode, AmplifyShaderEditor","id":756,"pos":[-5056,864],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT","1","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":757,"pos":[-5216,992],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SaturateNode, AmplifyShaderEditor","id":758,"pos":[-4768,864],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":759,"pos":[-4608,864],"params":["Inherit","False","Output/Occlusion","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":760,"pos":[-6304,1424],"params":["Inherit","True","Property","_TextureSample16","Texture Sample 2","21","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":761,"pos":[-5088,1392],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":762,"pos":[-5088,1296],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":763,"pos":[-5248,1232],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":764,"pos":[-6560,1328],"params":["Inherit","False","470","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":765,"pos":[-5984,1424],"params":["Inherit","False","Alpha Split","-1","","72715","07dab7960105b86429ac8eebd729ed6d","0","1","2","COLOR","0,0,0,0","False","2","FLOAT3","0","FLOAT","6"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":766,"pos":[-5024,1408],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":767,"pos":[-5760,1520],"params":["Inherit","False","Alpha_SpecGlossMap","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":768,"pos":[-4512,1408],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":769,"pos":[-6608,1536],"params":["Inherit","False","633","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":770,"pos":[-4256,1504],"params":["Inherit","False","648","Specular Color from Metallic","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":771,"pos":[-6304,1840],"params":["Inherit","True","Property","_TextureSample17","Texture Sample 3","21","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":772,"pos":[-6608,1792],"params":["Inherit","False","746","UV/_DetailAlbedoMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":773,"pos":[-5984,2000],"params":["Inherit","False","DetailMask_A","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":774,"pos":[-3952,1408],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SaturateNode, AmplifyShaderEditor","id":775,"pos":[-3792,1408],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":776,"pos":[-3632,1408],"params":["Inherit","False","Output/Specular","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":777,"pos":[-6304,2128],"params":["Inherit","True","Property","_TextureSample18","Texture Sample 4","22","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":778,"pos":[-6624,2064],"params":["Inherit","False","746","UV/_DetailAlbedoMap_ST","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":779,"pos":[-6592,2208],"params":["Inherit","False","633","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":780,"pos":[-5984,2128],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":781,"pos":[-5824,2128],"params":["Inherit","False","DetailMap","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":782,"pos":[-6304,2896],"params":["Inherit","True","Property","_TextureSample19","Texture Sample 5","24","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":783,"pos":[-6016,2896],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":784,"pos":[-5408,2880],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":785,"pos":[-5344,2896],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":786,"pos":[-4816,2880],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":787,"pos":[-6576,2832],"params":["Inherit","False","751","UV/_EmissionMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":788,"pos":[-5568,2576],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":789,"pos":[-5408,2656],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":790,"pos":[-5920,2576],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":791,"pos":[-4640,2880],"params":["Inherit","False","Output/Emisssion","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":792,"pos":[-3120,-6928],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":793,"pos":[-3072,-6912],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":794,"pos":[-3728,-7344],"params":["Inherit","False","838","UV/_ClearCoatMap_ST","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":795,"pos":[-2336,-7232],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":796,"pos":[-2336,-6944],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":797,"pos":[-2592,-7216],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":799,"pos":[-3120,-7120],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":800,"pos":[-2256,-8144],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":801,"pos":[-2304,-7840],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":802,"pos":[-2128,-6944],"params":["Inherit","False","Output/Coat Smoothness","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":803,"pos":[-2112,-7232],"params":["Inherit","False","Output/Coat Mask","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":804,"pos":[-2080,-7840],"params":["Inherit","False","Output/Refracted Color","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":805,"pos":[-2080,-8144],"params":["Inherit","False","Output/Refracion Index","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":806,"pos":[-3152,-4784],"params":["Inherit","False","1","0","COLOR","0,0,0,0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":807,"pos":[-2992,-4784],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":808,"pos":[-2992,-4944],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":809,"pos":[-2816,-4944],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleDivideOpNode, AmplifyShaderEditor","id":810,"pos":[-3408,-4944],"params":["Inherit","False","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":811,"pos":[-3744,-4944],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":812,"pos":[-2592,-5200],"params":["Inherit","False","4","4","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT3","0,0,0","False","3","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":813,"pos":[-2320,-5200],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":814,"pos":[-2816,-5200],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":815,"pos":[-2816,-5072],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":816,"pos":[-3056,-5200],"params":["Inherit","False","837","MainLight/Color","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":817,"pos":[-2144,-5200],"params":["Inherit","False","Output/Transmission","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleDivideOpNode, AmplifyShaderEditor","id":819,"pos":[-3248,-6016],"params":["Inherit","False","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":820,"pos":[-4080,-6016],"params":["Inherit","True","Property","_TextureSample23","Texture Sample 0","36","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":821,"pos":[-3696,-6016],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":822,"pos":[-4400,-6112],"params":["Inherit","False","470","UV/_BaseMap_ST","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":823,"pos":[-2784,-6016],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":824,"pos":[-2784,-6160],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":825,"pos":[-2784,-6288],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":826,"pos":[-2576,-6288],"params":["Inherit","False","5","5","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT3","0,0,0","False","3","FLOAT3","0,0,0","False","4","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":827,"pos":[-3168,-5632],"params":["Inherit","False","1","0","COLOR","0,0,0,0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":828,"pos":[-2624,-6128],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":829,"pos":[-2624,-5648],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":830,"pos":[-2784,-5632],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SaturateNode, AmplifyShaderEditor","id":831,"pos":[-2960,-5632],"params":["Inherit","False","1","0","COLOR","0,0,0,0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":832,"pos":[-2144,-6288],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":833,"pos":[-2000,-6288],"params":["Inherit","False","Output/Translucency","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":834,"pos":[-6080,320],"params":["Inherit","False","767","Alpha_SpecGlossMap","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CustomExpressionNode, AmplifyShaderEditor","id":835,"pos":[-3456,-1168],"params":["Inherit","False","switch (m_switch) {\n\tcase 0:\n\t\treturn m_Flip;\n\tcase 1:\n\t\treturn m_Mirror;\n\tdefault:\n\tcase 2:\n\t\treturn m_None;\n}","3","Create","4","True","m_switch","FLOAT","0","In","","Inherit","False","True","m_Flip","FLOAT3","0,0,0","In","","Inherit","False","True","m_Mirror","FLOAT3","0,0,0","In","","Inherit","False","True","m_None","FLOAT3","0,0,0","In","","Inherit","False","_NormalMode float3 switch ","False","False","0","","False","4","0","FLOAT","0","False","1","FLOAT3","0,0,0","False","2","FLOAT3","0,0,0","False","3","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.MainLight, AmplifyShaderEditor","id":836,"pos":[-9088,-4064],"params":["Inherit","False","0","5","FLOAT3","0","FLOAT3","1","FLOAT3","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":837,"pos":[-8832,-3984],"params":["Inherit","False","MainLight/Color","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":838,"pos":[-7680,-2080],"params":["Float","False","UV/_ClearCoatMap_ST","-1","True","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":839,"pos":[-4416,-4752],"params":["Inherit","False","633","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":840,"pos":[-4400,-5040],"params":["Inherit","False","470","UV/_BaseMap_ST","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":841,"pos":[-4432,-5824],"params":["Inherit","False","633","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":843,"pos":[-3056,-6288],"params":["Inherit","False","837","MainLight/Color","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":844,"pos":[-4304,-3792],"params":["Inherit","False","706","Output/Metallic","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":857,"pos":[-4880,-1056],"params":["Inherit","False","773","DetailMask_A","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":858,"pos":[-2608,-8144],"params":["Half","False","Property","_Ior","Index of Refraction","39","0","Create","False","0","0","0","False","0","False","Object","-1","","0.01","0","0","2.5","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":859,"pos":[-2592,-7840],"params":["Half","False","Property","_TransmittanceColor","Transmittance Color","38","1","[HDR]","Create","False","0","0","0","False","2","Space(15)","Header(REFRACTION)","False","Object","-1","","0.8235294,0.8235294,0.8235294,0","0,0,0,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":860,"pos":[-3712,-7264],"params":["Inherit","True","Property","_ClearCoatMap","Clear Coat Map","41","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":861,"pos":[-3392,-6928],"params":["Inherit","False","Property","_ClearCoatSmoothness","Clear Coat Smoothness","45","0","Create","False","0","0","0","False","0","False","Object","-1","","0.95","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":862,"pos":[-2896,-7136],"params":["Inherit","False","Property","_ClearCoatMask","Clear Coat Mask","44","0","Create","False","0","0","0","False","0","False","Object","-1","","0.75","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":863,"pos":[-2592,-7344],"params":["Float","False","Property","_ClearCoat","ENABLE COAT MASK","40","1","[Toggle]","Create","False","0","6","Default","0","Layer 2","1","Layer 3","2","Layer 4","3","Layer 5","4","Layer 6","5","0","False","2","Space(15)","Header(COAT MASK)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":864,"pos":[-2416,-6208],"params":["Inherit","False","Property","_TranslucencyMapEnable","ENABLE TRANSLUCENCY","51","1","[Toggle]","Create","False","0","0","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":865,"pos":[-2928,-5920],"params":["Inherit","False","Property","_TranslucencyStrength","Translucency Strength","54","0","Create","False","0","0","0","False","0","False","Object","-1","","0.5","0","0","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":866,"pos":[-3552,-5936],"params":["Inherit","False","Property","_TranslucencyFeather","Translucency Feather","55","0","Create","False","0","0","0","False","0","False","Object","-1","","0.75","0","0.25","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":867,"pos":[-4400,-6016],"params":["Inherit","True","Property","_TranslucencyMap","Translucency Map","52","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":868,"pos":[-3440,-5632],"params":["Inherit","False","Property","_TranslucencyColor","Translucency Color","53","1","[HDR]","Create","False","0","0","0","False","0","False","Object","-1","","0.35,0.35,0.35,1","0,0,0,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":869,"pos":[-4400,-4960],"params":["Inherit","True","Property","_TransmissionMap","Transmission Map","47","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":870,"pos":[-4080,-4944],"params":["Inherit","True","Property","_TextureSample24","Texture Sample 0","36","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":871,"pos":[-3728,-4848],"params":["Inherit","False","Property","_TransmissionFeather","Transmission Feather","50","0","Create","False","0","0","0","False","0","False","Object","-1","","0.5","0","0.25","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":872,"pos":[-3408,-4784],"params":["Inherit","False","Property","_TransmissionColor","Transmission Color","48","1","[HDR]","Create","False","0","0","0","False","0","False","Object","-1","","0.5,0.5,0.5,1","0,0,0,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":873,"pos":[-2912,-4576],"params":["Inherit","False","Property","_TransmissionStrength","Transmission Strength","49","0","Create","False","0","0","0","False","0","False","Object","-1","","0.15","1","0","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":874,"pos":[-2624,-5008],"params":["Inherit","False","Property","_TransmissionMapEnable","ENABLE TRANSMISSION","46","1","[Toggle]","Create","False","0","0","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":875,"pos":[-4736,-3680],"params":["Inherit","False","Constant","_dielectricF1","dielectricF0","0","0","Create","True","0","0","0","False","0","False","Object","-1","","0.04,0.04,0.04,0.96","0,0,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":876,"pos":[-2144,-3712],"params":["Inherit","False","Property","_DETAIL_MULX2","ENABLE DETAIL","25","1","[Toggle]","Create","False","0","0","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":877,"pos":[-2880,-3616],"params":["Float","False","Property","_DetailAlbedoMapScale","Detail Scale","30","0","Create","False","0","0","0","False","0","False","Object","-1","","0.25","0","0","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":878,"pos":[-5344,-3856],"params":["Half","False","Property","_Brightness","Brightness","9","0","Create","False","1","","0","0","False","0","False","Object","-1","","1","1.12","0","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":879,"pos":[-5472,-4128],"params":["Float","False","Property","_BaseColor","Base Color","8","1","[MainColor]","Create","False","0","0","0","False","1","Space(15)","False","Object","-1","","1,1,1,1","0,0,0,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":880,"pos":[-8448,-2880],"params":["Inherit","False","Property","_DetailAlbedoMap_ST","Detail UVs","29","0","Create","False","0","0","0","False","0","False","Object","-1","","1,1,0,0","0,0,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":881,"pos":[-9024,-2960],"params":["Inherit","False","Property","_UVDetail","UV Set","28","1","[Enum]","Create","False","0","4","UV0","0","UV1","1","UV2","2","UV3","3","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":882,"pos":[-8992,-2464],"params":["Inherit","False","Property","_UVEmissive","UV Set","35","1","[Enum]","Create","False","0","4","UV0","0","UV1","1","UV2","2","UV3","3","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":883,"pos":[-8448,-2384],"params":["Inherit","False","Property","_EmissionMap_ST","Emissive UVs","36","0","Create","False","0","0","0","False","0","False","Object","-1","","1,1,0,0","0,0,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":884,"pos":[-8992,-2080],"params":["Half","False","Property","_UVClearCoat","UV Set","42","1","[Enum]","Create","False","0","4","UV0","0","UV1","1","UV2","2","UV3","3","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":885,"pos":[-8448,-1984],"params":["Inherit","False","Property","_ClearCoatMap_ST","Clear Coat UVs","43","0","Create","False","0","0","0","False","1","LS_DrawerTextureScaleOffset","False","Object","-1","","1,1,0,0","0,0,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":886,"pos":[-3152,-2272],"params":["Inherit","False","Property","_AlphaCutoffShadow","Shadow Threshold","6","0","Create","False","0","0","0","False","0","False","Object","-1","","0.01","0.851","0.01","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":887,"pos":[-2800,-2096],"params":["Inherit","False","Property","_UseShadowThreshold","Use Shadow Threshold","5","1","[Toggle]","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":888,"pos":[-6864,-1264],"params":["Inherit","True","Property","_BumpMap","Normal Map","23","2","[Normal]","[SingleLineTexture]","Create","False","1","","0","0","False","0","False","","None","None","False","bump","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":889,"pos":[-6864,-800],"params":["Inherit","True","Property","_DetailNormalMap","Normal Map","31","2","[Normal]","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","bump","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":890,"pos":[-5776,-720],"params":["Float","False","Property","_DetailNormalMapScale","Normal Scale","32","0","Create","False","0","0","0","False","0","False","Object","-1","","1","0","0","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":891,"pos":[-5680,-1184],"params":["Float","False","Property","_BumpScale","Normal Scale","24","0","Create","False","0","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.Vector2Node, AmplifyShaderEditor","id":892,"pos":[-5056,-1424],"params":["Inherit","False","Constant","_Weight1","Weight","74","0","Create","True","0","0","0","False","0","False","Object","-1","","0.5,0.5","0,0","0","3","FLOAT2","0","FLOAT","1","FLOAT","2"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":893,"pos":[-3680,-1296],"params":["Float","False","Property","_DoubleSidedNormalMode","Normal Mode","22","1","[Enum]","Create","False","0","3","Flip","0","Mirror","1","None","2","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.Vector3Node, AmplifyShaderEditor","id":894,"pos":[-3792,-1184],"params":["Inherit","False","Constant","_DoubleSidedConstantsFlip3","_DoubleSidedConstantsFlip","4","0","Create","True","0","0","0","False","0","False","Object","-1","","-1,-1,-1","0,0,0","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.Vector3Node, AmplifyShaderEditor","id":895,"pos":[-3792,-1040],"params":["Inherit","False","Constant","_DoubleSidedConstantsMirror3","_DoubleSidedConstantsMirror","4","0","Create","True","0","0","0","False","0","False","Object","-1","","1,1,-1","0,0,0","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.Vector3Node, AmplifyShaderEditor","id":896,"pos":[-3792,-896],"params":["Inherit","False","Constant","_DoubleSidedConstantsNone3","_DoubleSidedConstantsNone","4","0","Create","True","0","0","0","False","0","False","Object","-1","","1,1,1","0,0,0","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":897,"pos":[-5312,-160],"params":["Float","False","Property","_Metallic","Metallic","14","0","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":898,"pos":[-6848,-96],"params":["Inherit","True","Property","_MetallicGlossMap","Metallic Map","13","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":899,"pos":[-6112,480],"params":["Inherit","False","Property","_Smoothnesstexturechannel","Smoothness texture channel","15","1","[Enum]","Create","False","0","2","SpecularAlpha","0","AlbedoAlpha","1","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":900,"pos":[-5616,400],"params":["Inherit","False","Property","_Glossiness","Smoothness","16","0","Create","False","0","0","0","False","0","False","Object","-1","","0.75","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":901,"pos":[-6880,864],"params":["Inherit","True","Property","_OcclusionMap","Occlusion Map","17","1","[SingleLineTexture]","Create","False","0","0","0","False","1","Space(10)","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":902,"pos":[-5520,928],"params":["Float","False","Property","_OcclusionStrength","Occlusion Strength","18","0","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":903,"pos":[-6880,1424],"params":["Inherit","True","Property","_SpecGlossMap","Specular Map","20","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":904,"pos":[-6880,1840],"params":["Inherit","True","Property","_DetailMask","Mask","27","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":905,"pos":[-6880,2128],"params":["Inherit","True","Property","_DetailAlbedoMap","Base Map","26","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","linearGrey","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":906,"pos":[-6144,2576],"params":["Float","False","Property","_EmissionColor","Emissive Color","33","1","[HDR]","Create","False","0","0","0","False","0","False","Object","-1","","0,0,0,0","0,0,0,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":907,"pos":[-5824,2656],"params":["Half","False","Property","_EmissiveIntensity","Emissive Intensity","37","0","Create","False","1","","0","0","False","0","False","Object","-1","","1","86.9","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":908,"pos":[-6880,2896],"params":["Inherit","True","Property","_EmissionMap","Emissive Color Map","34","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":909,"pos":[-5088,2768],"params":["Half","False","Constant","_UVMappingMaskEmissive2","Mask","9","1","[HideInInspector]","Create","False","1","","0","0","False","0","False","Object","-1","","0.003921569,0,0,0","0,0,0,0","True","False","0","6","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":910,"pos":[-4832,1520],"params":["Inherit","False","Property","_SpecularStrength","Specular Strength","21","0","Create","False","0","0","0","False","0","False","Object","-1","","0.5","0","0","5","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":911,"pos":[-5472,1232],"params":["Float","False","Property","_SpecColor","Specular Color","19","0","Create","False","0","0","0","False","1","Space(10)","False","Object","-1","","0.2,0.2,0.2,0","0.2,0.2,0.2,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":854,"pos":[112,-3024],"params":["Inherit","False","709","Output/Base Color","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":845,"pos":[128,-2224],"params":["Inherit","False","707","Output/Normal","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":361,"pos":[1120,-2224],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":379,"pos":[1280,-2224],"params":["Inherit","False","VDMNormal","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":847,"pos":[544,-3936],"params":["Inherit","False","705","Output/Smoothness","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":848,"pos":[576,-3872],"params":["Inherit","False","759","Output/Occlusion","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":398,"pos":[608,-4064],"params":["Inherit","False","379","VDMNormal","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":399,"pos":[576,-4128],"params":["Inherit","False","394","VDMBaseColor","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.IntNode, AmplifyShaderEditor","id":856,"pos":[928,-4240],"params":["Inherit","False","Property","_Cull","Render Face","0","2","[HideInInspector]","[Enum]","Create","False","1","","0","1","Front,2,Back,1,Both,0","True","0","False","Object","-1","","2","0","False","0","0","0","1","INT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":850,"pos":[576,-3808],"params":["Inherit","False","546","Output/Alpha","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":659,"pos":[-2560,-3632],"params":["Inherit","False","773","DetailMask_A","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":818,"pos":[-3056,-5072],"params":["Inherit","False","709","Output/Base Color","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":842,"pos":[-3056,-6160],"params":["Inherit","False","709","Output/Base Color","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":798,"pos":[-3424,-7264],"params":["Inherit","True","Property","_TextureSample21","Texture Sample 0","9","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":916,"pos":[512,-3744],"params":["Inherit","False","545","Output/Alpha Clip Threshold","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":917,"pos":[480,-3680],"params":["Inherit","False","708","Output/Alpha Clip Threshold Shadow","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":846,"pos":[576,-4000],"params":["Inherit","False","776","Output/Specular","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":397,"pos":[576,-3584],"params":["Inherit","False","378","VDMVertexOffset","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":981,"pos":[896,-4128],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","ExtraPrePass","0","0","ExtraPrePass","6","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","True","1","1","False","","0","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","0","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":982,"pos":[896,-4128],"params":["Float","False","True","-1","3","UnityEditor.ShaderGraphLitGUI","0","20","AmplifyShaderPack/Vector Displacement Simple","94348b07e5e8bab40bd6c8a1e3df54cd","True","Forward","0","1","Forward","22","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=TransparentCutout=RenderType","Queue=AlphaTest=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","True","1","1","False","","0","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","1","LightMode=UniversalForward","False","False","0","","0","0","Standard","52","Category","0","0","  Instanced Terrain Normals","1","0","Lighting Model","0","0","Workflow","0","639192254250334067","Surface","0","0","  Keep Alpha","0","0","  Refraction Model","0","0","  Blend","0","0","Two Sided","1","0","Alpha Clipping","1","639192254401702394","  Use Shadow Threshold","1","639192254421749394","Fragment Normal Space","0","0","Forward Only","0","0","Transmission","0","0","  Transmission Shadow","0.5,False,","0","Translucency","0","0","  Translucency Strength","1,False,","0","  Normal Distortion","0.5,False,","0","  Scattering","2,False,","0","  Direct","0.9,False,","0","  Ambient","0.1,False,","0","  Shadow","0.5,False,","0","Cast Shadows","1","0","Receive Shadows","2","0","Specular Highlights","2","0","Environment Reflections","2","0","Receive SSAO","1","0","Motion Vectors","0","0","  Additional Motion Vectors","1","0","  Alembic Motion Vectors","0","0","  XR Motion Vectors","0","0","GPU Instancing","1","0","LOD CrossFade","1","0","Built-in Fog","1","0","_FinalColorxAlpha","0","0","Meta Pass","1","0","Override Baked GI","0","0","Extra Pre Pass","0","0","Tessellation","1","639192254277641870","  Phong","0","0","  Strength","0.5,False,","0","  Type","0","0","  Tess","16,False,","0","  Min","10,False,","0","  Max","25,False,","0","  Edge Length","16,False,","0","  Max Displacement","25,False,","0","Write Depth","0","0","  Conservative","0","0","Vertex Position","1","0","Debug Display","1","0","Clear Coat","0","0","0","12","False","True","True","True","True","True","True","True","True","True","False","False","False","","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":983,"pos":[896,-4128],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","ShadowCaster","0","2","ShadowCaster","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","False","False","True","False","False","False","False","0","False","","False","False","False","False","False","False","False","False","False","True","1","False","","True","3","False","","False","False","True","1","LightMode=ShadowCaster","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":984,"pos":[896,-4128],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","DepthOnly","0","3","DepthOnly","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","False","False","True","True","False","False","False","0","False","","False","False","False","False","False","False","False","False","False","True","1","False","","False","False","False","True","1","LightMode=DepthOnly","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":985,"pos":[896,-4128],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","Meta","0","4","Meta","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","2","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=Meta","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":986,"pos":[896,-4128],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","Universal2D","0","5","Universal2D","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","True","1","1","False","","0","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","False","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","1","LightMode=Universal2D","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":987,"pos":[896,-4128],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","DepthNormals","0","6","DepthNormals","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","True","1","1","False","","0","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","False","","True","3","False","","False","False","True","1","LightMode=DepthNormals","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":988,"pos":[896,-4128],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","GBuffer","0","7","GBuffer","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","True","1","1","False","","0","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","1","LightMode=UniversalGBuffer","False","True","12","d3d11","gles","metal","vulkan","xboxone","xboxseries","playstation","ps4","ps5","switch","switch2","webgpu","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":989,"pos":[896,-4128],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","SceneSelectionPass","0","8","SceneSelectionPass","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","2","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=SceneSelectionPass","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":990,"pos":[896,-4128],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","ScenePickingPass","0","9","ScenePickingPass","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=Picking","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":991,"pos":[896,-4128],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","MotionVectors","0","10","MotionVectors","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","False","False","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=MotionVectors","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":992,"pos":[896,-4128],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","XRMotionVectors","0","11","XRMotionVectors","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","True","1","False","","255","False","","1","False","","7","False","","3","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","False","False","False","False","True","1","LightMode=XRMotionVectors","False","False","0","","0","0","Standard","0","False","0"]}
{"wire":[446,0,444,0]}
{"wire":[447,0,441,0]}
{"wire":[448,0,442,0]}
{"wire":[449,0,443,0]}
{"wire":[451,0,449,0]}
{"wire":[452,0,448,0]}
{"wire":[453,0,447,0]}
{"wire":[454,0,446,0]}
{"wire":[459,0,456,0]}
{"wire":[459,1,454,0]}
{"wire":[459,2,453,0]}
{"wire":[459,3,452,0]}
{"wire":[459,4,451,0]}
{"wire":[460,0,455,1]}
{"wire":[460,1,455,2]}
{"wire":[461,0,458,0]}
{"wire":[462,0,459,0]}
{"wire":[462,1,460,0]}
{"wire":[463,0,455,3]}
{"wire":[463,1,455,4]}
{"wire":[465,0,461,0]}
{"wire":[467,0,462,0]}
{"wire":[467,1,463,0]}
{"wire":[468,0,466,30]}
{"wire":[469,0,465,0]}
{"wire":[470,0,467,0]}
{"wire":[472,0,468,0]}
{"wire":[472,1,469,0]}
{"wire":[474,0,473,0]}
{"wire":[474,1,471,0]}
{"wire":[474,7,473,1]}
{"wire":[475,0,472,0]}
{"wire":[476,2,474,0]}
{"wire":[477,0,475,0]}
{"wire":[478,0,476,6]}
{"wire":[479,0,477,0]}
{"wire":[479,1,477,0]}
{"wire":[481,0,478,0]}
{"wire":[482,0,479,0]}
{"wire":[342,0,344,0]}
{"wire":[485,0,481,0]}
{"wire":[486,1,482,0]}
{"wire":[486,0,483,0]}
{"wire":[333,0,363,0]}
{"wire":[333,1,342,0]}
{"wire":[343,0,344,0]}
{"wire":[490,0,491,0]}
{"wire":[491,0,485,0]}
{"wire":[492,0,487,0]}
{"wire":[492,1,486,0]}
{"wire":[492,2,488,0]}
{"wire":[334,0,333,0]}
{"wire":[334,1,343,0]}
{"wire":[493,0,491,0]}
{"wire":[494,0,490,0]}
{"wire":[495,0,492,0]}
{"wire":[420,0,334,0]}
{"wire":[498,0,493,0]}
{"wire":[498,4,496,0]}
{"wire":[499,0,494,0]}
{"wire":[499,4,497,0]}
{"wire":[500,0,495,0]}
{"wire":[422,0,420,0]}
{"wire":[502,0,498,0]}
{"wire":[502,1,499,0]}
{"wire":[503,0,500,0]}
{"wire":[347,0,375,0]}
{"wire":[347,1,422,0]}
{"wire":[347,7,375,1]}
{"wire":[505,0,502,0]}
{"wire":[505,1,503,0]}
{"wire":[354,0,347,1]}
{"wire":[354,1,347,3]}
{"wire":[354,2,347,2]}
{"wire":[506,0,505,0]}
{"wire":[368,0,369,0]}
{"wire":[364,0,354,0]}
{"wire":[511,0,507,0]}
{"wire":[511,1,506,0]}
{"wire":[511,2,508,0]}
{"wire":[367,0,364,0]}
{"wire":[367,1,368,0]}
{"wire":[518,0,511,0]}
{"wire":[519,0,512,0]}
{"wire":[378,0,367,0]}
{"wire":[546,0,518,0]}
{"wire":[545,0,519,0]}
{"wire":[419,0,334,0]}
{"wire":[423,0,334,0]}
{"wire":[424,0,423,0]}
{"wire":[336,0,374,0]}
{"wire":[336,1,421,0]}
{"wire":[336,7,374,1]}
{"wire":[362,0,376,0]}
{"wire":[362,1,424,0]}
{"wire":[362,7,376,1]}
{"wire":[349,0,360,0]}
{"wire":[357,0,845,0]}
{"wire":[357,1,349,0]}
{"wire":[357,2,348,0]}
{"wire":[358,0,357,0]}
{"wire":[356,0,358,0]}
{"wire":[326,0,335,0]}
{"wire":[326,1,380,0]}
{"wire":[355,0,356,2]}
{"wire":[355,1,426,0]}
{"wire":[413,0,327,0]}
{"wire":[346,0,356,0]}
{"wire":[346,1,356,1]}
{"wire":[346,2,355,0]}
{"wire":[337,0,387,0]}
{"wire":[337,2,415,0]}
{"wire":[387,0,366,0]}
{"wire":[395,0,337,0]}
{"wire":[394,0,324,0]}
{"wire":[335,0,340,0]}
{"wire":[380,0,336,0]}
{"wire":[324,0,854,0]}
{"wire":[324,1,339,0]}
{"wire":[324,2,414,0]}
{"wire":[339,0,854,0]}
{"wire":[339,1,326,0]}
{"wire":[339,2,384,0]}
{"wire":[365,0,336,4]}
{"wire":[388,0,336,4]}
{"wire":[384,0,388,0]}
{"wire":[327,1,368,0]}
{"wire":[360,0,362,0]}
{"wire":[360,1,353,0]}
{"wire":[421,0,419,0]}
{"wire":[633,0,473,1]}
{"wire":[634,0,638,0]}
{"wire":[635,0,640,0]}
{"wire":[636,0,639,0]}
{"wire":[637,0,646,0]}
{"wire":[638,0,641,0]}
{"wire":[639,0,641,0]}
{"wire":[640,0,649,0]}
{"wire":[641,0,844,0]}
{"wire":[642,0,650,0]}
{"wire":[643,0,645,0]}
{"wire":[643,1,634,0]}
{"wire":[644,0,645,0]}
{"wire":[644,1,643,0]}
{"wire":[645,0,650,0]}
{"wire":[646,0,642,0]}
{"wire":[646,1,635,0]}
{"wire":[646,2,636,0]}
{"wire":[648,0,637,0]}
{"wire":[649,0,700,0]}
{"wire":[650,1,875,0]}
{"wire":[650,0,647,0]}
{"wire":[652,0,677,0]}
{"wire":[653,0,658,0]}
{"wire":[653,1,655,0]}
{"wire":[653,2,877,0]}
{"wire":[654,0,674,0]}
{"wire":[655,0,658,0]}
{"wire":[655,1,654,0]}
{"wire":[656,0,652,0]}
{"wire":[656,1,657,0]}
{"wire":[657,1,653,0]}
{"wire":[657,2,659,0]}
{"wire":[661,0,876,0]}
{"wire":[662,0,888,0]}
{"wire":[662,1,664,0]}
{"wire":[662,7,888,1]}
{"wire":[663,0,662,0]}
{"wire":[663,1,891,0]}
{"wire":[665,0,897,0]}
{"wire":[665,1,667,0]}
{"wire":[666,0,898,0]}
{"wire":[666,1,668,0]}
{"wire":[666,7,669,0]}
{"wire":[667,2,666,0]}
{"wire":[670,0,888,1]}
{"wire":[671,0,889,0]}
{"wire":[671,1,673,0]}
{"wire":[671,7,889,1]}
{"wire":[672,0,671,0]}
{"wire":[672,1,890,0]}
{"wire":[675,0,476,6]}
{"wire":[676,0,667,6]}
{"wire":[677,0,649,0]}
{"wire":[677,1,644,0]}
{"wire":[678,0,652,0]}
{"wire":[678,1,656,0]}
{"wire":[678,2,876,0]}
{"wire":[679,0,680,0]}
{"wire":[680,0,682,0]}
{"wire":[680,1,681,0]}
{"wire":[680,2,887,0]}
{"wire":[681,0,886,0]}
{"wire":[683,0,663,0]}
{"wire":[684,0,688,0]}
{"wire":[684,1,686,0]}
{"wire":[684,2,857,0]}
{"wire":[686,0,892,0]}
{"wire":[686,1,683,0]}
{"wire":[686,2,689,0]}
{"wire":[687,0,688,0]}
{"wire":[688,0,683,0]}
{"wire":[689,0,691,0]}
{"wire":[690,0,672,0]}
{"wire":[691,0,690,0]}
{"wire":[692,0,687,0]}
{"wire":[692,1,684,0]}
{"wire":[692,2,685,0]}
{"wire":[693,0,692,0]}
{"wire":[694,0,693,0]}
{"wire":[694,1,835,0]}
{"wire":[696,0,693,0]}
{"wire":[696,1,694,0]}
{"wire":[697,0,698,0]}
{"wire":[698,0,879,0]}
{"wire":[699,0,697,0]}
{"wire":[700,0,476,0]}
{"wire":[700,1,699,0]}
{"wire":[700,2,878,0]}
{"wire":[701,0,834,0]}
{"wire":[701,1,702,0]}
{"wire":[701,2,899,0]}
{"wire":[703,0,701,0]}
{"wire":[703,1,900,0]}
{"wire":[704,0,703,0]}
{"wire":[705,0,704,0]}
{"wire":[706,0,665,0]}
{"wire":[707,0,696,0]}
{"wire":[708,0,679,0]}
{"wire":[709,0,678,0]}
{"wire":[710,0,444,0]}
{"wire":[711,0,444,0]}
{"wire":[712,0,441,0]}
{"wire":[713,0,441,0]}
{"wire":[714,0,442,0]}
{"wire":[715,0,442,0]}
{"wire":[716,0,443,0]}
{"wire":[717,0,443,0]}
{"wire":[718,0,716,0]}
{"wire":[719,0,715,0]}
{"wire":[720,0,713,0]}
{"wire":[721,0,711,0]}
{"wire":[722,0,717,0]}
{"wire":[723,0,714,0]}
{"wire":[724,0,712,0]}
{"wire":[725,0,710,0]}
{"wire":[726,0,444,0]}
{"wire":[727,0,881,0]}
{"wire":[727,1,721,0]}
{"wire":[727,2,720,0]}
{"wire":[727,3,719,0]}
{"wire":[727,4,718,0]}
{"wire":[728,0,882,0]}
{"wire":[728,1,725,0]}
{"wire":[728,2,724,0]}
{"wire":[728,3,723,0]}
{"wire":[728,4,722,0]}
{"wire":[729,0,444,0]}
{"wire":[730,0,441,0]}
{"wire":[731,0,442,0]}
{"wire":[732,0,443,0]}
{"wire":[733,0,732,0]}
{"wire":[734,0,731,0]}
{"wire":[735,0,730,0]}
{"wire":[736,0,729,0]}
{"wire":[737,0,884,0]}
{"wire":[737,1,736,0]}
{"wire":[737,2,735,0]}
{"wire":[737,3,734,0]}
{"wire":[737,4,733,0]}
{"wire":[738,0,883,1]}
{"wire":[738,1,883,2]}
{"wire":[739,0,728,0]}
{"wire":[739,1,738,0]}
{"wire":[740,0,739,0]}
{"wire":[740,1,741,0]}
{"wire":[741,0,883,3]}
{"wire":[741,1,883,4]}
{"wire":[742,0,727,0]}
{"wire":[742,1,744,0]}
{"wire":[743,0,742,0]}
{"wire":[743,1,745,0]}
{"wire":[744,0,880,1]}
{"wire":[744,1,880,2]}
{"wire":[745,0,880,3]}
{"wire":[745,1,880,4]}
{"wire":[746,0,743,0]}
{"wire":[747,0,737,0]}
{"wire":[747,1,748,0]}
{"wire":[748,0,885,1]}
{"wire":[748,1,885,2]}
{"wire":[749,0,885,3]}
{"wire":[749,1,885,4]}
{"wire":[750,0,747,0]}
{"wire":[750,1,749,0]}
{"wire":[751,0,740,0]}
{"wire":[752,0,901,0]}
{"wire":[752,1,754,0]}
{"wire":[752,7,755,0]}
{"wire":[753,0,752,0]}
{"wire":[756,0,753,0]}
{"wire":[756,1,902,0]}
{"wire":[756,2,757,0]}
{"wire":[757,0,902,0]}
{"wire":[758,0,756,0]}
{"wire":[759,0,758,0]}
{"wire":[760,0,903,0]}
{"wire":[760,1,764,0]}
{"wire":[760,7,769,0]}
{"wire":[761,0,762,0]}
{"wire":[762,0,763,0]}
{"wire":[763,0,911,0]}
{"wire":[765,2,760,0]}
{"wire":[766,0,761,0]}
{"wire":[766,1,765,0]}
{"wire":[767,0,765,6]}
{"wire":[768,0,766,0]}
{"wire":[768,1,910,0]}
{"wire":[771,0,904,0]}
{"wire":[771,1,772,0]}
{"wire":[771,7,904,1]}
{"wire":[773,0,771,4]}
{"wire":[774,0,768,0]}
{"wire":[774,1,770,0]}
{"wire":[775,0,774,0]}
{"wire":[776,0,775,0]}
{"wire":[777,0,905,0]}
{"wire":[777,1,778,0]}
{"wire":[777,7,779,0]}
{"wire":[780,0,777,0]}
{"wire":[781,0,780,0]}
{"wire":[782,0,908,0]}
{"wire":[782,1,787,0]}
{"wire":[782,7,908,1]}
{"wire":[783,0,782,0]}
{"wire":[784,0,789,0]}
{"wire":[785,0,783,0]}
{"wire":[785,1,784,0]}
{"wire":[786,0,909,0]}
{"wire":[786,1,785,0]}
{"wire":[788,0,790,0]}
{"wire":[788,1,907,0]}
{"wire":[789,0,788,0]}
{"wire":[790,0,906,0]}
{"wire":[791,0,786,0]}
{"wire":[792,0,799,0]}
{"wire":[793,0,792,0]}
{"wire":[793,1,861,0]}
{"wire":[795,1,797,0]}
{"wire":[795,2,863,0]}
{"wire":[796,1,793,0]}
{"wire":[796,2,863,0]}
{"wire":[797,0,798,1]}
{"wire":[797,1,862,0]}
{"wire":[799,0,798,2]}
{"wire":[800,0,858,0]}
{"wire":[801,0,859,0]}
{"wire":[802,0,796,0]}
{"wire":[803,0,795,0]}
{"wire":[804,0,801,0]}
{"wire":[805,0,800,0]}
{"wire":[806,0,872,0]}
{"wire":[807,0,806,0]}
{"wire":[808,0,810,0]}
{"wire":[809,0,808,0]}
{"wire":[809,1,807,0]}
{"wire":[810,0,811,0]}
{"wire":[810,1,871,0]}
{"wire":[811,0,870,0]}
{"wire":[812,0,814,0]}
{"wire":[812,1,815,0]}
{"wire":[812,2,809,0]}
{"wire":[812,3,873,0]}
{"wire":[813,0,812,0]}
{"wire":[813,1,874,0]}
{"wire":[814,0,816,0]}
{"wire":[815,0,818,0]}
{"wire":[817,0,813,0]}
{"wire":[819,0,821,0]}
{"wire":[819,1,866,0]}
{"wire":[820,0,867,0]}
{"wire":[820,1,822,0]}
{"wire":[820,7,841,0]}
{"wire":[821,0,820,0]}
{"wire":[823,0,819,0]}
{"wire":[824,0,842,0]}
{"wire":[825,0,843,0]}
{"wire":[826,0,825,0]}
{"wire":[826,1,824,0]}
{"wire":[826,2,823,0]}
{"wire":[826,3,828,0]}
{"wire":[826,4,865,0]}
{"wire":[827,0,868,0]}
{"wire":[828,0,829,0]}
{"wire":[829,0,830,0]}
{"wire":[830,0,831,0]}
{"wire":[831,0,827,0]}
{"wire":[832,0,826,0]}
{"wire":[832,1,864,0]}
{"wire":[833,0,832,0]}
{"wire":[835,0,893,0]}
{"wire":[835,1,894,0]}
{"wire":[835,2,895,0]}
{"wire":[835,3,896,0]}
{"wire":[837,0,836,2]}
{"wire":[838,0,750,0]}
{"wire":[870,0,869,0]}
{"wire":[870,1,840,0]}
{"wire":[870,7,839,0]}
{"wire":[361,0,845,0]}
{"wire":[361,1,346,0]}
{"wire":[361,2,416,0]}
{"wire":[379,0,361,0]}
{"wire":[798,0,860,0]}
{"wire":[798,1,794,0]}
{"wire":[798,7,860,1]}
{"wire":[982,0,399,0]}
{"wire":[982,1,398,0]}
{"wire":[982,9,846,0]}
{"wire":[982,4,847,0]}
{"wire":[982,5,848,0]}
{"wire":[982,6,850,0]}
{"wire":[982,7,916,0]}
{"wire":[982,16,917,0]}
{"wire":[982,8,397,0]}
ASEEND*/
//CHKSM=A4FD448998C98AAAFA9D2CBF412122473E2251A9