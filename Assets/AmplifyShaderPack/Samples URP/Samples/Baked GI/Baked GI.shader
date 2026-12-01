// Made with Amplify Shader Editor v1.9.9.10
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "AmplifyShaderPack/Baked GI "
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
		[HDR] _EmissionColor( "Emissive Color", Color ) = ( 0, 0, 0, 0 )
		[SingleLineTexture] _EmissionMap( "Emissive Color Map", 2D ) = "white" {}
		[Enum(UV0,0,UV1,1,UV2,2,UV3,3)] _UVEmissive( "UV Set", Float ) = 0
		_EmissionMap_ST( "Emissive UVs", Vector ) = ( 1, 1, 0, 0 )
		_EmissiveIntensity( "Emissive Intensity", Float ) = 1


		//_TransmissionShadow( "Transmission Shadow", Range( 0, 1 ) ) = 0.5
		//_TransStrength( "Trans Strength", Range( 0, 50 ) ) = 1
		//_TransNormal( "Trans Normal Distortion", Range( 0, 1 ) ) = 0.5
		//_TransScattering( "Trans Scattering", Range( 1, 50 ) ) = 2
		//_TransDirect( "Trans Direct", Range( 0, 1 ) ) = 0.9
		//_TransAmbient( "Trans Ambient", Range( 0, 1 ) ) = 0.1
		//_TransShadow( "Trans Shadow", Range( 0, 1 ) ) = 0.5

		//_TessPhongStrength( "Tess Phong Strength", Range( 0, 1 ) ) = 0.5
		//_TessValue( "Tess Max Tessellation", Range( 1, 32 ) ) = 16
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

		//[HideInInspector][ToggleUI] _AddPrecomputedVelocity("Add Precomputed Velocity", Float) = 1
		//[HideInInspector] _XRMotionVectorsPass("_XRMotionVectorsPass", Float) = 1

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

		Cull [_Cull]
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

			Blend One Zero, One Zero
			ZWrite On
			ZTest LEqual
			Offset 0 , 0
			ColorMask RGBA

			

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#pragma multi_compile_fragment _ _SCREEN_SPACE_OCCLUSION
			#pragma multi_compile_instancing
			#pragma instancing_options renderinglayer
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define _SPECULAR_SETUP 1
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#pragma shader_feature_local_fragment _RECEIVE_SHADOWS_OFF
			#pragma shader_feature_local_fragment _SPECULARHIGHLIGHTS_OFF
			#pragma shader_feature_local_fragment _ENVIRONMENTREFLECTIONS_OFF
			#define _EMISSION
			#define ASE_BAKEDGI 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#ifdef UNITY_COLORSPACE_GAMMA//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(2.0, 2.0, 2.0, 2.0)//ASE Color Space Def
			#else // Linear values//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(4.59479380, 4.59479380, 4.59479380, 2.0)//ASE Color Space Def
			#endif//ASE Color Space Def
			#define ASE_USING_SAMPLING_MACROS 1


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
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_FRAG_WORLD_VIEW_DIR
			#define ASE_NEEDS_WORLD_TANGENT
			#define ASE_NEEDS_FRAG_WORLD_TANGENT
			#define ASE_NEEDS_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_BITANGENT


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
			float4 _SpecColor;
			float4 _BaseMap_ST;
			float4 _BaseColor;
			float4 _DetailAlbedoMap_ST;
			float4 _EmissionColor;
			float4 _EmissionMap_ST;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			half _EmissiveIntensity;
			float _UVEmissive;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			int _Cull;
			float _AlphaCutoffShadow;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _SpecularStrength;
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

			TEXTURE2D(_BaseMap);
			SAMPLER(sampler_BaseMap);
			TEXTURE2D(_MetallicGlossMap);
			TEXTURE2D(_DetailAlbedoMap);
			TEXTURE2D(_DetailMask);
			SAMPLER(sampler_DetailMask);
			TEXTURE2D(_BumpMap);
			SAMPLER(sampler_BumpMap);
			TEXTURE2D(_DetailNormalMap);
			SAMPLER(sampler_DetailNormalMap);
			TEXTURE2D(_SpecGlossMap);
			TEXTURE2D(_OcclusionMap);
			TEXTURE2D(_EmissionMap);
			SAMPLER(sampler_EmissionMap);


			float2 float2switchUVMode132( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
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
			
			float2 float2switchUVMode400( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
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
			
			float2 float2switchUVMode401( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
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
			
			float4 URPDecodeInstruction67(  )
			{
				return float4(LIGHTMAP_HDR_MULTIPLIER, LIGHTMAP_HDR_EXPONENT, 0, 0);
			}
			
			void SampleLightmapBicubic( float3 normalWS, float3 backNormalWS, float2 staticUV, float2 dynamicUV, out float3 bakeDiffuseLighting, out float3 backBakeDiffuseLighting, float4 decodeInstructions, float4 staticDir, float4 dynamicDir )
			{
				bakeDiffuseLighting = 0;
				backBakeDiffuseLighting = 0;
				#if defined( SHADER_STAGE_FRAGMENT ) || defined( SHADER_STAGE_RAY_TRACING )
				    int width, height;
				    float4 texSize;
				    float3 illuminance;
				    float halfLambert;
				    float backHalfLambert;
				    #if defined( LIGHTMAP_ON )
				        #if defined( UNITY_DOTS_INSTANCING_ENABLED )
				            #define LM_NAME unity_Lightmaps
				            #define LM_SAMPLER samplerunity_Lightmaps
				            #define LM_SLICE unity_LightmapIndex.x
				        #else
				            #define LM_NAME unity_Lightmap
				            #define LM_SAMPLER samplerunity_Lightmap
				            #define LM_SLICE 0
				        #endif
				        #ifdef UNITY_LIGHTMAP_FULL_HDR
				            bool encodedLightmap = false;
				        #else
				            bool encodedLightmap = true;
				        #endif
				        LIGHTMAP_NAME.GetDimensions( width, height );
				        texSize = float4( width, height, 1.0 / float2( width, height ) );
				        float4 encodedIlluminance = SampleTexture2DBicubic( LM_NAME, LM_SAMPLER, staticUV, texSize, float2( 1, 1 ), LM_SLICE ).rgba;
				        illuminance = encodedLightmap ? DecodeLightmap( encodedIlluminance, decodeInstructions ) : encodedIlluminance.rgb;
				        #if defined( DIRLIGHTMAP_COMBINED )
				            halfLambert = dot( normalWS, staticDir.xyz - 0.5 ) + 0.5;
				            bakeDiffuseLighting += illuminance * halfLambert / max( 1e-4, staticDir.w );
				            backHalfLambert = dot( backNormalWS, staticDir.xyz - 0.5 ) + 0.5;
				            backBakeDiffuseLighting += illuminance * backHalfLambert / max( 1e-4, staticDir.w );
				        #else
				            bakeDiffuseLighting += illuminance;
				            backBakeDiffuseLighting += illuminance;
				        #endif
				    #endif
				    #if defined( DYNAMICLIGHTMAP_ON )
				        unity_DynamicLightmap.GetDimensions( width, height );
				        texSize = float4( width, height, 1.0 / float2( width, height ) );
				        illuminance = SampleTexture2DBicubic( unity_DynamicLightmap, samplerunity_DynamicLightmap, dynamicUV, texSize, float2( 1, 1 ), 0 ).rgb;
				        #if defined( DIRLIGHTMAP_COMBINED )
				            halfLambert = dot( normalWS, dynamicDir.xyz - 0.5 ) + 0.5;
				            bakeDiffuseLighting += illuminance * halfLambert / max( 1e-4, dynamicDir.w );
				            backHalfLambert = dot( backNormalWS, dynamicDir.xyz - 0.5 ) + 0.5;
				            backBakeDiffuseLighting += illuminance * backHalfLambert / max( 1e-4, dynamicDir.w );
				        #else
				            bakeDiffuseLighting += illuminance;
				            backBakeDiffuseLighting += illuminance;
				        #endif
				    #endif
				#endif
				return;
			}
			

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				output.ase_texcoord7.xy = input.texcoord.xy;
				output.ase_texcoord7.zw = input.texcoord1.xy;
				output.ase_texcoord8.xy = input.texcoord2.xy;
				output.ase_texcoord8.zw = input.ase_texcoord3.xy;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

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

				float m_switch132 = _UVBase;
				float2 m_UV0132 = input.ase_texcoord7.xy;
				float2 m_UV1132 = input.ase_texcoord7.zw;
				float2 m_UV2132 = input.ase_texcoord8.xy;
				float2 m_UV3132 = input.ase_texcoord8.zw;
				float2 localfloat2switchUVMode132 = float2switchUVMode132( m_switch132 , m_UV0132 , m_UV1132 , m_UV2132 , m_UV3132 );
				float2 appendResult133 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult136 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST143 = ( ( localfloat2switchUVMode132 * appendResult133 ) + appendResult136 );
				float4 temp_output_2_0_g72710 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST143 );
				#ifdef UNITY_COLORSPACE_GAMMA
				float4 staticSwitch323 = float4( 0.2209163, 0.2209163, 0.2209163, 0.7790837 );
				#else
				float4 staticSwitch323 = float4( 0.04, 0.04, 0.04, 0.96 );
				#endif
				float temp_output_318_0 = (staticSwitch323).w;
				float3 temp_cast_0 = (temp_output_318_0).xxx;
				float4 temp_output_2_0_g72712 = SAMPLE_TEXTURE2D( _MetallicGlossMap, sampler_BaseMap, UV__BaseMap_ST143 );
				float3 Output_Metallic379 = ( _Metallic * (temp_output_2_0_g72712).rgb );
				float m_switch400 = _UVDetail;
				float2 m_UV0400 = input.ase_texcoord7.xy;
				float2 m_UV1400 = input.ase_texcoord7.zw;
				float2 m_UV2400 = input.ase_texcoord8.xy;
				float2 m_UV3400 = input.ase_texcoord8.zw;
				float2 localfloat2switchUVMode400 = float2switchUVMode400( m_switch400 , m_UV0400 , m_UV1400 , m_UV2400 , m_UV3400 );
				float2 appendResult417 = (float2(_DetailAlbedoMap_ST.x , _DetailAlbedoMap_ST.y));
				float2 appendResult418 = (float2(_DetailAlbedoMap_ST.z , _DetailAlbedoMap_ST.w));
				float2 UV__DetailAlbedoMap_ST419 = ( ( localfloat2switchUVMode400 * appendResult417 ) + appendResult418 );
				float3 DetailMap454 = (SAMPLE_TEXTURE2D( _DetailAlbedoMap, sampler_BaseMap, UV__DetailAlbedoMap_ST419 )).rgb;
				float3 lerpResult326 = lerp( DetailMap454 , ( DetailMap454 * (unity_ColorSpaceDouble).rgb ) , _DetailAlbedoMapScale);
				float DetailMask_A446 = SAMPLE_TEXTURE2D( _DetailMask, sampler_DetailMask, UV__DetailAlbedoMap_ST419 ).a;
				float temp_output_2_0_g72711 = DetailMask_A446;
				float temp_output_3_0_g72711 = ( 1.0 - temp_output_2_0_g72711 );
				float3 appendResult7_g72711 = (float3(temp_output_3_0_g72711 , temp_output_3_0_g72711 , temp_output_3_0_g72711));
				float3 lerpResult351 = lerp( ( ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) * ( temp_cast_0 - ( temp_output_318_0 * Output_Metallic379 ) ) ) , ( ( ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) * ( temp_cast_0 - ( temp_output_318_0 * Output_Metallic379 ) ) ) * ( ( lerpResult326 * temp_output_2_0_g72711 ) + appendResult7_g72711 ) ) , _DETAIL_MULX2);
				float3 Output_Base_Color382 = lerpResult351;
				
				float3 unpack336 = UnpackNormalScale( SAMPLE_TEXTURE2D( _BumpMap, sampler_BumpMap, UV__BaseMap_ST143 ), _BumpScale );
				unpack336.z = lerp( 1, unpack336.z, saturate(_BumpScale) );
				float3 unpack345 = UnpackNormalScale( SAMPLE_TEXTURE2D( _DetailNormalMap, sampler_DetailNormalMap, UV__DetailAlbedoMap_ST419 ), _DetailNormalMapScale );
				unpack345.z = lerp( 1, unpack345.z, saturate(_DetailNormalMapScale) );
				float2 weightedBlendVar359 = float2( 0.5,0.5 );
				float3 weightedBlend359 = ( weightedBlendVar359.x*unpack336 + weightedBlendVar359.y*unpack345 );
				float3 lerpResult357 = lerp( unpack336 , weightedBlend359 , DetailMask_A446);
				float ENABLE_DETAIL334 = _DETAIL_MULX2;
				float3 lerpResult365 = lerp( unpack336 , lerpResult357 , ENABLE_DETAIL334);
				float m_switch508 = _DoubleSidedNormalMode;
				float3 m_Flip508 = float3( -1, -1, -1 );
				float3 m_Mirror508 = float3( 1, 1, -1 );
				float3 m_None508 = float3( 1, 1, 1 );
				float3 local_NormalModefloat3switch508 = _NormalModefloat3switch( m_switch508 , m_Flip508 , m_Mirror508 , m_None508 );
				float3 switchResult369 = (((ase_vface>0)?(lerpResult365):(( lerpResult365 * local_NormalModefloat3switch508 ))));
				float3 Output_Normal380 = switchResult369;
				
				float4 temp_output_2_0_g72715 = SAMPLE_TEXTURE2D( _SpecGlossMap, sampler_BaseMap, UV__BaseMap_ST143 );
				float3 lerpResult319 = lerp( (staticSwitch323).xyz , ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) , Output_Metallic379);
				float3 Specular_Color_from_Metallic321 = lerpResult319;
				float3 Output_Specular449 = saturate( ( ( ( (_SpecColor).rgb * (temp_output_2_0_g72715).rgb ) * _SpecularStrength ) + Specular_Color_from_Metallic321 ) );
				
				float Alpha_SpecGlossMap440 = (temp_output_2_0_g72715).a;
				float temp_output_149_6 = (temp_output_2_0_g72710).a;
				float Alpha_BaseColor348 = temp_output_149_6;
				float lerpResult374 = lerp( Alpha_SpecGlossMap440 , Alpha_BaseColor348 , _Smoothnesstexturechannel);
				float Output_Smoothness378 = saturate( ( lerpResult374 * _Glossiness ) );
				
				float3 Output_Occlusion432 = saturate( ((SAMPLE_TEXTURE2D( _OcclusionMap, sampler_BaseMap, UV__BaseMap_ST143 )).rgb*_OcclusionStrength + ( 1.0 - _OcclusionStrength )) );
				
				half3 color582 = IsGammaSpace() ? half3( 0.003921569, 0, 0 ) : half3( 0.000303527, 0, 0 );
				float m_switch401 = _UVEmissive;
				float2 m_UV0401 = input.ase_texcoord7.xy;
				float2 m_UV1401 = input.ase_texcoord7.zw;
				float2 m_UV2401 = input.ase_texcoord8.xy;
				float2 m_UV3401 = input.ase_texcoord8.zw;
				float2 localfloat2switchUVMode401 = float2switchUVMode401( m_switch401 , m_UV0401 , m_UV1401 , m_UV2401 , m_UV3401 );
				float2 appendResult411 = (float2(_EmissionMap_ST.x , _EmissionMap_ST.y));
				float2 appendResult414 = (float2(_EmissionMap_ST.z , _EmissionMap_ST.w));
				float2 UV__EmissionMap_ST424 = ( ( localfloat2switchUVMode401 * appendResult411 ) + appendResult414 );
				float3 lerpResult459 = lerp( color582 , ( (SAMPLE_TEXTURE2D( _EmissionMap, sampler_EmissionMap, UV__EmissionMap_ST424 )).rgb * ( (_EmissionColor).rgb * _EmissiveIntensity ) ) , float3( 0,0,0 ));
				float3 Output_Emisssion464 = lerpResult459;
				
				float3 temp_output_102_0_g72709 = ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x );
				float3 normalizeResult79_g72709 = normalize( temp_output_102_0_g72709 );
				float dotResult145 = dot( normalizeResult79_g72709 , ViewDirWS );
				float temp_output_150_0 = ( 1.0 - abs( dotResult145 ) );
				#ifdef UNITY_PASS_SHADOWCASTER
				float staticSwitch159 = 1.0;
				#else
				float staticSwitch159 = ( 1.0 - ( temp_output_150_0 * temp_output_150_0 ) );
				#endif
				float lerpResult165 = lerp( 1.0 , staticSwitch159 , _EnableClipGlancingAngle);
				float lerpResult184 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_149_6 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_149_6 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult165 ) , _AlphaClip);
				float Output_Alpha219 = lerpResult184;
				
				float Output_Alpha_Clip_Threshold218 = _Cutoff;
				
				float lerpResult353 = lerp( 0.01 , _AlphaCutoffShadow , _UseShadowThreshold);
				float Output_Alpha_Clip_Threshold_Shadow381 = lerpResult353;
				
				float localSampleLightmapBicubic66 = ( 0.0 );
				float3 tanToWorld0 = float3( TangentWS.x, BitangentWS.x, NormalWS.x );
				float3 tanToWorld1 = float3( TangentWS.y, BitangentWS.y, NormalWS.y );
				float3 tanToWorld2 = float3( TangentWS.z, BitangentWS.z, NormalWS.z );
				float3 tanNormal105 = Output_Normal380;
				float3 worldNormal105 = float3( dot( tanToWorld0, tanNormal105 ), dot( tanToWorld1, tanNormal105 ), dot( tanToWorld2, tanNormal105 ) );
				float3 normalWS66 = worldNormal105;
				float3 backNormalWS66 = ( worldNormal105 * float3( -1,-1,-1 ) );
				float2 temp_output_96_0 = (input.ase_texcoord7.zw*(unity_LightmapST).xy + (unity_LightmapST).zw);
				float2 staticUV66 = temp_output_96_0;
				float2 temp_output_87_0 = (input.ase_texcoord8.xy*(unity_DynamicLightmapST).xy + (unity_DynamicLightmapST).zw);
				float2 dynamicUV66 = temp_output_87_0;
				float3 bakeDiffuseLighting66 = float3( 0,0,0 );
				float3 backBakeDiffuseLighting66 = float3( 0,0,0 );
				float4 localURPDecodeInstruction67 = URPDecodeInstruction67();
				float4 decodeInstructions66 = localURPDecodeInstruction67;
				float localSampleDirectionBicubic69 = ( 0.0 );
				float2 staticUV69 = temp_output_96_0;
				float2 dynamicUV69 = temp_output_87_0;
				float4 staticDir69 = float4( 0,0,0,0 );
				float4 dynamicDir69 = float4( 0,0,0,0 );
				{
				#if defined( DIRLIGHTMAP_COMBINED ) && ( defined( SHADER_STAGE_FRAGMENT ) || defined( SHADER_STAGE_RAY_TRACING ) )
				    int width, height;
				    float4 texSize;
				    #if defined( LIGHTMAP_ON )
				        #if defined( UNITY_DOTS_INSTANCING_ENABLED )
				            #define LM_IND_NAME unity_LightmapsInd
				            #define LM_SAMPLER samplerunity_Lightmaps
				            #define LM_SLICE unity_LightmapIndex.x
				        #else
				            #define LM_IND_NAME unity_LightmapInd
				            #define LM_SAMPLER samplerunity_Lightmap
				            #define LM_SLICE 0
				        #endif
				        LM_IND_NAME.GetDimensions( width, height );
				        texSize = float4( width, height, 1.0 / float2( width, height ) );
				        staticDir69 = SampleTexture2DBicubic( LM_IND_NAME, LM_SAMPLER, staticUV69, texSize, float2( 1, 1 ), LM_SLICE );
				    #endif
				    #if defined( DYNAMICLIGHTMAP_ON )
				        unity_DynamicDirectionality.GetDimensions( width, height );
				        texSize = float4( width, height, 1.0 / float2( width, height ) );
				        dynamicDir69 = SampleTexture2DBicubic( unity_DynamicDirectionality, samplerunity_DynamicLightmap, dynamicUV69, texSize, float2( 1, 1 ), 0 );
				    #endif
				#endif
				}
				float4 staticDir66 = staticDir69;
				float4 dynamicDir66 = dynamicDir69;
				SampleLightmapBicubic( normalWS66 , backNormalWS66 , staticUV66 , dynamicUV66 , bakeDiffuseLighting66 , backBakeDiffuseLighting66 , decodeInstructions66 , staticDir66 , dynamicDir66 );
				

				float3 BaseColor = Output_Base_Color382;
				float3 Normal = Output_Normal380;
				float3 Specular = Output_Specular449;
				float Metallic = 0;
				float Smoothness = Output_Smoothness378;
				float Occlusion = Output_Occlusion432.x;
				float3 Emission = Output_Emisssion464;
				float Alpha = Output_Alpha219;
				#if defined( _ALPHATEST_ON )
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold218;
					float AlphaClipThresholdShadow = Output_Alpha_Clip_Threshold_Shadow381;
				#endif
				float3 BakedGI = bakeDiffuseLighting66;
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
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define _SPECULAR_SETUP 1
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#define _EMISSION
			#define ASE_BAKEDGI 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#define ASE_USING_SAMPLING_MACROS 1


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
			float4 _SpecColor;
			float4 _BaseMap_ST;
			float4 _BaseColor;
			float4 _DetailAlbedoMap_ST;
			float4 _EmissionColor;
			float4 _EmissionMap_ST;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			half _EmissiveIntensity;
			float _UVEmissive;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			int _Cull;
			float _AlphaCutoffShadow;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _SpecularStrength;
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

			TEXTURE2D(_BaseMap);
			SAMPLER(sampler_BaseMap);


			float3 _LightDirection;
			float3 _LightPosition;

			float2 float2switchUVMode132( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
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

				output.ase_texcoord1.xy = input.ase_texcoord.xy;
				output.ase_texcoord1.zw = input.ase_texcoord1.xy;
				output.ase_texcoord2.xy = input.ase_texcoord2.xy;
				output.ase_texcoord2.zw = input.ase_texcoord3.xy;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;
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

				float m_switch132 = _UVBase;
				float2 m_UV0132 = input.ase_texcoord1.xy;
				float2 m_UV1132 = input.ase_texcoord1.zw;
				float2 m_UV2132 = input.ase_texcoord2.xy;
				float2 m_UV3132 = input.ase_texcoord2.zw;
				float2 localfloat2switchUVMode132 = float2switchUVMode132( m_switch132 , m_UV0132 , m_UV1132 , m_UV2132 , m_UV3132 );
				float2 appendResult133 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult136 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST143 = ( ( localfloat2switchUVMode132 * appendResult133 ) + appendResult136 );
				float4 temp_output_2_0_g72710 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST143 );
				float temp_output_149_6 = (temp_output_2_0_g72710).a;
				float3 temp_output_102_0_g72709 = ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x );
				float3 normalizeResult79_g72709 = normalize( temp_output_102_0_g72709 );
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float dotResult145 = dot( normalizeResult79_g72709 , ase_viewDirSafeWS );
				float temp_output_150_0 = ( 1.0 - abs( dotResult145 ) );
				#ifdef UNITY_PASS_SHADOWCASTER
				float staticSwitch159 = 1.0;
				#else
				float staticSwitch159 = ( 1.0 - ( temp_output_150_0 * temp_output_150_0 ) );
				#endif
				float lerpResult165 = lerp( 1.0 , staticSwitch159 , _EnableClipGlancingAngle);
				float lerpResult184 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_149_6 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_149_6 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult165 ) , _AlphaClip);
				float Output_Alpha219 = lerpResult184;
				
				float Output_Alpha_Clip_Threshold218 = _Cutoff;
				
				float lerpResult353 = lerp( 0.01 , _AlphaCutoffShadow , _UseShadowThreshold);
				float Output_Alpha_Clip_Threshold_Shadow381 = lerpResult353;
				

				float Alpha = Output_Alpha219;
				#if defined( _ALPHATEST_ON )
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold218;
					float AlphaClipThresholdShadow = Output_Alpha_Clip_Threshold_Shadow381;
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
			ColorMask 0
			AlphaToMask Off

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#pragma multi_compile_instancing
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define _SPECULAR_SETUP 1
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#define _EMISSION
			#define ASE_BAKEDGI 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#define ASE_USING_SAMPLING_MACROS 1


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
			float4 _SpecColor;
			float4 _BaseMap_ST;
			float4 _BaseColor;
			float4 _DetailAlbedoMap_ST;
			float4 _EmissionColor;
			float4 _EmissionMap_ST;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			half _EmissiveIntensity;
			float _UVEmissive;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			int _Cull;
			float _AlphaCutoffShadow;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _SpecularStrength;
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

			TEXTURE2D(_BaseMap);
			SAMPLER(sampler_BaseMap);


			float2 float2switchUVMode132( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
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

				output.ase_texcoord1.xy = input.ase_texcoord.xy;
				output.ase_texcoord1.zw = input.ase_texcoord1.xy;
				output.ase_texcoord2.xy = input.ase_texcoord2.xy;
				output.ase_texcoord2.zw = input.ase_texcoord3.xy;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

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

				float m_switch132 = _UVBase;
				float2 m_UV0132 = input.ase_texcoord1.xy;
				float2 m_UV1132 = input.ase_texcoord1.zw;
				float2 m_UV2132 = input.ase_texcoord2.xy;
				float2 m_UV3132 = input.ase_texcoord2.zw;
				float2 localfloat2switchUVMode132 = float2switchUVMode132( m_switch132 , m_UV0132 , m_UV1132 , m_UV2132 , m_UV3132 );
				float2 appendResult133 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult136 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST143 = ( ( localfloat2switchUVMode132 * appendResult133 ) + appendResult136 );
				float4 temp_output_2_0_g72710 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST143 );
				float temp_output_149_6 = (temp_output_2_0_g72710).a;
				float3 temp_output_102_0_g72709 = ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x );
				float3 normalizeResult79_g72709 = normalize( temp_output_102_0_g72709 );
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float dotResult145 = dot( normalizeResult79_g72709 , ase_viewDirSafeWS );
				float temp_output_150_0 = ( 1.0 - abs( dotResult145 ) );
				#ifdef UNITY_PASS_SHADOWCASTER
				float staticSwitch159 = 1.0;
				#else
				float staticSwitch159 = ( 1.0 - ( temp_output_150_0 * temp_output_150_0 ) );
				#endif
				float lerpResult165 = lerp( 1.0 , staticSwitch159 , _EnableClipGlancingAngle);
				float lerpResult184 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_149_6 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_149_6 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult165 ) , _AlphaClip);
				float Output_Alpha219 = lerpResult184;
				
				float Output_Alpha_Clip_Threshold218 = _Cutoff;
				

				float Alpha = Output_Alpha219;
				#if defined( _ALPHATEST_ON )
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold218;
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
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define _SPECULAR_SETUP 1
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#define _EMISSION
			#define ASE_BAKEDGI 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#ifdef UNITY_COLORSPACE_GAMMA//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(2.0, 2.0, 2.0, 2.0)//ASE Color Space Def
			#else // Linear values//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(4.59479380, 4.59479380, 4.59479380, 2.0)//ASE Color Space Def
			#endif//ASE Color Space Def
			#define ASE_USING_SAMPLING_MACROS 1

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
			float4 _SpecColor;
			float4 _BaseMap_ST;
			float4 _BaseColor;
			float4 _DetailAlbedoMap_ST;
			float4 _EmissionColor;
			float4 _EmissionMap_ST;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			half _EmissiveIntensity;
			float _UVEmissive;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			int _Cull;
			float _AlphaCutoffShadow;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _SpecularStrength;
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

			TEXTURE2D(_BaseMap);
			SAMPLER(sampler_BaseMap);
			TEXTURE2D(_MetallicGlossMap);
			TEXTURE2D(_DetailAlbedoMap);
			TEXTURE2D(_DetailMask);
			SAMPLER(sampler_DetailMask);
			TEXTURE2D(_EmissionMap);
			SAMPLER(sampler_EmissionMap);


			float2 float2switchUVMode132( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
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
			
			float2 float2switchUVMode400( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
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
			
			float2 float2switchUVMode401( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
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

				output.ase_texcoord3.xy = input.texcoord.xy;
				output.ase_texcoord3.zw = input.texcoord1.xy;
				output.ase_texcoord4.xy = input.texcoord2.xy;
				output.ase_texcoord4.zw = input.ase_texcoord3.xy;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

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

				float m_switch132 = _UVBase;
				float2 m_UV0132 = input.ase_texcoord3.xy;
				float2 m_UV1132 = input.ase_texcoord3.zw;
				float2 m_UV2132 = input.ase_texcoord4.xy;
				float2 m_UV3132 = input.ase_texcoord4.zw;
				float2 localfloat2switchUVMode132 = float2switchUVMode132( m_switch132 , m_UV0132 , m_UV1132 , m_UV2132 , m_UV3132 );
				float2 appendResult133 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult136 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST143 = ( ( localfloat2switchUVMode132 * appendResult133 ) + appendResult136 );
				float4 temp_output_2_0_g72710 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST143 );
				#ifdef UNITY_COLORSPACE_GAMMA
				float4 staticSwitch323 = float4( 0.2209163, 0.2209163, 0.2209163, 0.7790837 );
				#else
				float4 staticSwitch323 = float4( 0.04, 0.04, 0.04, 0.96 );
				#endif
				float temp_output_318_0 = (staticSwitch323).w;
				float3 temp_cast_0 = (temp_output_318_0).xxx;
				float4 temp_output_2_0_g72712 = SAMPLE_TEXTURE2D( _MetallicGlossMap, sampler_BaseMap, UV__BaseMap_ST143 );
				float3 Output_Metallic379 = ( _Metallic * (temp_output_2_0_g72712).rgb );
				float m_switch400 = _UVDetail;
				float2 m_UV0400 = input.ase_texcoord3.xy;
				float2 m_UV1400 = input.ase_texcoord3.zw;
				float2 m_UV2400 = input.ase_texcoord4.xy;
				float2 m_UV3400 = input.ase_texcoord4.zw;
				float2 localfloat2switchUVMode400 = float2switchUVMode400( m_switch400 , m_UV0400 , m_UV1400 , m_UV2400 , m_UV3400 );
				float2 appendResult417 = (float2(_DetailAlbedoMap_ST.x , _DetailAlbedoMap_ST.y));
				float2 appendResult418 = (float2(_DetailAlbedoMap_ST.z , _DetailAlbedoMap_ST.w));
				float2 UV__DetailAlbedoMap_ST419 = ( ( localfloat2switchUVMode400 * appendResult417 ) + appendResult418 );
				float3 DetailMap454 = (SAMPLE_TEXTURE2D( _DetailAlbedoMap, sampler_BaseMap, UV__DetailAlbedoMap_ST419 )).rgb;
				float3 lerpResult326 = lerp( DetailMap454 , ( DetailMap454 * (unity_ColorSpaceDouble).rgb ) , _DetailAlbedoMapScale);
				float DetailMask_A446 = SAMPLE_TEXTURE2D( _DetailMask, sampler_DetailMask, UV__DetailAlbedoMap_ST419 ).a;
				float temp_output_2_0_g72711 = DetailMask_A446;
				float temp_output_3_0_g72711 = ( 1.0 - temp_output_2_0_g72711 );
				float3 appendResult7_g72711 = (float3(temp_output_3_0_g72711 , temp_output_3_0_g72711 , temp_output_3_0_g72711));
				float3 lerpResult351 = lerp( ( ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) * ( temp_cast_0 - ( temp_output_318_0 * Output_Metallic379 ) ) ) , ( ( ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) * ( temp_cast_0 - ( temp_output_318_0 * Output_Metallic379 ) ) ) * ( ( lerpResult326 * temp_output_2_0_g72711 ) + appendResult7_g72711 ) ) , _DETAIL_MULX2);
				float3 Output_Base_Color382 = lerpResult351;
				
				half3 color582 = IsGammaSpace() ? half3( 0.003921569, 0, 0 ) : half3( 0.000303527, 0, 0 );
				float m_switch401 = _UVEmissive;
				float2 m_UV0401 = input.ase_texcoord3.xy;
				float2 m_UV1401 = input.ase_texcoord3.zw;
				float2 m_UV2401 = input.ase_texcoord4.xy;
				float2 m_UV3401 = input.ase_texcoord4.zw;
				float2 localfloat2switchUVMode401 = float2switchUVMode401( m_switch401 , m_UV0401 , m_UV1401 , m_UV2401 , m_UV3401 );
				float2 appendResult411 = (float2(_EmissionMap_ST.x , _EmissionMap_ST.y));
				float2 appendResult414 = (float2(_EmissionMap_ST.z , _EmissionMap_ST.w));
				float2 UV__EmissionMap_ST424 = ( ( localfloat2switchUVMode401 * appendResult411 ) + appendResult414 );
				float3 lerpResult459 = lerp( color582 , ( (SAMPLE_TEXTURE2D( _EmissionMap, sampler_EmissionMap, UV__EmissionMap_ST424 )).rgb * ( (_EmissionColor).rgb * _EmissiveIntensity ) ) , float3( 0,0,0 ));
				float3 Output_Emisssion464 = lerpResult459;
				
				float temp_output_149_6 = (temp_output_2_0_g72710).a;
				float3 temp_output_102_0_g72709 = ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x );
				float3 normalizeResult79_g72709 = normalize( temp_output_102_0_g72709 );
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float dotResult145 = dot( normalizeResult79_g72709 , ase_viewDirSafeWS );
				float temp_output_150_0 = ( 1.0 - abs( dotResult145 ) );
				#ifdef UNITY_PASS_SHADOWCASTER
				float staticSwitch159 = 1.0;
				#else
				float staticSwitch159 = ( 1.0 - ( temp_output_150_0 * temp_output_150_0 ) );
				#endif
				float lerpResult165 = lerp( 1.0 , staticSwitch159 , _EnableClipGlancingAngle);
				float lerpResult184 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_149_6 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_149_6 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult165 ) , _AlphaClip);
				float Output_Alpha219 = lerpResult184;
				
				float Output_Alpha_Clip_Threshold218 = _Cutoff;
				

				float3 BaseColor = Output_Base_Color382;
				float3 Emission = Output_Emisssion464;
				float Alpha = Output_Alpha219;
				#if defined( _ALPHATEST_ON )
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold218;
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

			Blend One Zero, One Zero
			ZWrite On
			ZTest LEqual
			Offset 0 , 0
			ColorMask RGBA

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_FOG 1
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define _SPECULAR_SETUP 1
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#define _EMISSION
			#define ASE_BAKEDGI 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#ifdef UNITY_COLORSPACE_GAMMA//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(2.0, 2.0, 2.0, 2.0)//ASE Color Space Def
			#else // Linear values//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(4.59479380, 4.59479380, 4.59479380, 2.0)//ASE Color Space Def
			#endif//ASE Color Space Def
			#define ASE_USING_SAMPLING_MACROS 1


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
			float4 _SpecColor;
			float4 _BaseMap_ST;
			float4 _BaseColor;
			float4 _DetailAlbedoMap_ST;
			float4 _EmissionColor;
			float4 _EmissionMap_ST;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			half _EmissiveIntensity;
			float _UVEmissive;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			int _Cull;
			float _AlphaCutoffShadow;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _SpecularStrength;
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

			TEXTURE2D(_BaseMap);
			SAMPLER(sampler_BaseMap);
			TEXTURE2D(_MetallicGlossMap);
			TEXTURE2D(_DetailAlbedoMap);
			TEXTURE2D(_DetailMask);
			SAMPLER(sampler_DetailMask);


			float2 float2switchUVMode132( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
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
			
			float2 float2switchUVMode400( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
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

				output.ase_texcoord1.xy = input.ase_texcoord.xy;
				output.ase_texcoord1.zw = input.ase_texcoord1.xy;
				output.ase_texcoord2.xy = input.ase_texcoord2.xy;
				output.ase_texcoord2.zw = input.ase_texcoord3.xy;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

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

				float m_switch132 = _UVBase;
				float2 m_UV0132 = input.ase_texcoord1.xy;
				float2 m_UV1132 = input.ase_texcoord1.zw;
				float2 m_UV2132 = input.ase_texcoord2.xy;
				float2 m_UV3132 = input.ase_texcoord2.zw;
				float2 localfloat2switchUVMode132 = float2switchUVMode132( m_switch132 , m_UV0132 , m_UV1132 , m_UV2132 , m_UV3132 );
				float2 appendResult133 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult136 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST143 = ( ( localfloat2switchUVMode132 * appendResult133 ) + appendResult136 );
				float4 temp_output_2_0_g72710 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST143 );
				#ifdef UNITY_COLORSPACE_GAMMA
				float4 staticSwitch323 = float4( 0.2209163, 0.2209163, 0.2209163, 0.7790837 );
				#else
				float4 staticSwitch323 = float4( 0.04, 0.04, 0.04, 0.96 );
				#endif
				float temp_output_318_0 = (staticSwitch323).w;
				float3 temp_cast_0 = (temp_output_318_0).xxx;
				float4 temp_output_2_0_g72712 = SAMPLE_TEXTURE2D( _MetallicGlossMap, sampler_BaseMap, UV__BaseMap_ST143 );
				float3 Output_Metallic379 = ( _Metallic * (temp_output_2_0_g72712).rgb );
				float m_switch400 = _UVDetail;
				float2 m_UV0400 = input.ase_texcoord1.xy;
				float2 m_UV1400 = input.ase_texcoord1.zw;
				float2 m_UV2400 = input.ase_texcoord2.xy;
				float2 m_UV3400 = input.ase_texcoord2.zw;
				float2 localfloat2switchUVMode400 = float2switchUVMode400( m_switch400 , m_UV0400 , m_UV1400 , m_UV2400 , m_UV3400 );
				float2 appendResult417 = (float2(_DetailAlbedoMap_ST.x , _DetailAlbedoMap_ST.y));
				float2 appendResult418 = (float2(_DetailAlbedoMap_ST.z , _DetailAlbedoMap_ST.w));
				float2 UV__DetailAlbedoMap_ST419 = ( ( localfloat2switchUVMode400 * appendResult417 ) + appendResult418 );
				float3 DetailMap454 = (SAMPLE_TEXTURE2D( _DetailAlbedoMap, sampler_BaseMap, UV__DetailAlbedoMap_ST419 )).rgb;
				float3 lerpResult326 = lerp( DetailMap454 , ( DetailMap454 * (unity_ColorSpaceDouble).rgb ) , _DetailAlbedoMapScale);
				float DetailMask_A446 = SAMPLE_TEXTURE2D( _DetailMask, sampler_DetailMask, UV__DetailAlbedoMap_ST419 ).a;
				float temp_output_2_0_g72711 = DetailMask_A446;
				float temp_output_3_0_g72711 = ( 1.0 - temp_output_2_0_g72711 );
				float3 appendResult7_g72711 = (float3(temp_output_3_0_g72711 , temp_output_3_0_g72711 , temp_output_3_0_g72711));
				float3 lerpResult351 = lerp( ( ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) * ( temp_cast_0 - ( temp_output_318_0 * Output_Metallic379 ) ) ) , ( ( ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) * ( temp_cast_0 - ( temp_output_318_0 * Output_Metallic379 ) ) ) * ( ( lerpResult326 * temp_output_2_0_g72711 ) + appendResult7_g72711 ) ) , _DETAIL_MULX2);
				float3 Output_Base_Color382 = lerpResult351;
				
				float temp_output_149_6 = (temp_output_2_0_g72710).a;
				float3 temp_output_102_0_g72709 = ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x );
				float3 normalizeResult79_g72709 = normalize( temp_output_102_0_g72709 );
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float dotResult145 = dot( normalizeResult79_g72709 , ase_viewDirSafeWS );
				float temp_output_150_0 = ( 1.0 - abs( dotResult145 ) );
				#ifdef UNITY_PASS_SHADOWCASTER
				float staticSwitch159 = 1.0;
				#else
				float staticSwitch159 = ( 1.0 - ( temp_output_150_0 * temp_output_150_0 ) );
				#endif
				float lerpResult165 = lerp( 1.0 , staticSwitch159 , _EnableClipGlancingAngle);
				float lerpResult184 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_149_6 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_149_6 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult165 ) , _AlphaClip);
				float Output_Alpha219 = lerpResult184;
				
				float Output_Alpha_Clip_Threshold218 = _Cutoff;
				

				float3 BaseColor = Output_Base_Color382;
				float Alpha = Output_Alpha219;
				#if defined( _ALPHATEST_ON )
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold218;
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
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define _SPECULAR_SETUP 1
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#define _EMISSION
			#define ASE_BAKEDGI 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#define ASE_USING_SAMPLING_MACROS 1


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
			float4 _SpecColor;
			float4 _BaseMap_ST;
			float4 _BaseColor;
			float4 _DetailAlbedoMap_ST;
			float4 _EmissionColor;
			float4 _EmissionMap_ST;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			half _EmissiveIntensity;
			float _UVEmissive;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			int _Cull;
			float _AlphaCutoffShadow;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _SpecularStrength;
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

			TEXTURE2D(_BumpMap);
			SAMPLER(sampler_BumpMap);
			TEXTURE2D(_DetailNormalMap);
			SAMPLER(sampler_DetailNormalMap);
			TEXTURE2D(_DetailMask);
			SAMPLER(sampler_DetailMask);
			TEXTURE2D(_BaseMap);
			SAMPLER(sampler_BaseMap);


			float2 float2switchUVMode132( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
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
			
			float2 float2switchUVMode400( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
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

				output.ase_texcoord3.xy = input.texcoord.xy;
				output.ase_texcoord3.zw = input.ase_texcoord1.xy;
				output.ase_texcoord4.xy = input.ase_texcoord2.xy;
				output.ase_texcoord4.zw = input.ase_texcoord3.xy;
				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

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

				float m_switch132 = _UVBase;
				float2 m_UV0132 = input.ase_texcoord3.xy;
				float2 m_UV1132 = input.ase_texcoord3.zw;
				float2 m_UV2132 = input.ase_texcoord4.xy;
				float2 m_UV3132 = input.ase_texcoord4.zw;
				float2 localfloat2switchUVMode132 = float2switchUVMode132( m_switch132 , m_UV0132 , m_UV1132 , m_UV2132 , m_UV3132 );
				float2 appendResult133 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult136 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST143 = ( ( localfloat2switchUVMode132 * appendResult133 ) + appendResult136 );
				float3 unpack336 = UnpackNormalScale( SAMPLE_TEXTURE2D( _BumpMap, sampler_BumpMap, UV__BaseMap_ST143 ), _BumpScale );
				unpack336.z = lerp( 1, unpack336.z, saturate(_BumpScale) );
				float m_switch400 = _UVDetail;
				float2 m_UV0400 = input.ase_texcoord3.xy;
				float2 m_UV1400 = input.ase_texcoord3.zw;
				float2 m_UV2400 = input.ase_texcoord4.xy;
				float2 m_UV3400 = input.ase_texcoord4.zw;
				float2 localfloat2switchUVMode400 = float2switchUVMode400( m_switch400 , m_UV0400 , m_UV1400 , m_UV2400 , m_UV3400 );
				float2 appendResult417 = (float2(_DetailAlbedoMap_ST.x , _DetailAlbedoMap_ST.y));
				float2 appendResult418 = (float2(_DetailAlbedoMap_ST.z , _DetailAlbedoMap_ST.w));
				float2 UV__DetailAlbedoMap_ST419 = ( ( localfloat2switchUVMode400 * appendResult417 ) + appendResult418 );
				float3 unpack345 = UnpackNormalScale( SAMPLE_TEXTURE2D( _DetailNormalMap, sampler_DetailNormalMap, UV__DetailAlbedoMap_ST419 ), _DetailNormalMapScale );
				unpack345.z = lerp( 1, unpack345.z, saturate(_DetailNormalMapScale) );
				float2 weightedBlendVar359 = float2( 0.5,0.5 );
				float3 weightedBlend359 = ( weightedBlendVar359.x*unpack336 + weightedBlendVar359.y*unpack345 );
				float DetailMask_A446 = SAMPLE_TEXTURE2D( _DetailMask, sampler_DetailMask, UV__DetailAlbedoMap_ST419 ).a;
				float3 lerpResult357 = lerp( unpack336 , weightedBlend359 , DetailMask_A446);
				float ENABLE_DETAIL334 = _DETAIL_MULX2;
				float3 lerpResult365 = lerp( unpack336 , lerpResult357 , ENABLE_DETAIL334);
				float m_switch508 = _DoubleSidedNormalMode;
				float3 m_Flip508 = float3( -1, -1, -1 );
				float3 m_Mirror508 = float3( 1, 1, -1 );
				float3 m_None508 = float3( 1, 1, 1 );
				float3 local_NormalModefloat3switch508 = _NormalModefloat3switch( m_switch508 , m_Flip508 , m_Mirror508 , m_None508 );
				float3 switchResult369 = (((ase_vface>0)?(lerpResult365):(( lerpResult365 * local_NormalModefloat3switch508 ))));
				float3 Output_Normal380 = switchResult369;
				
				float4 temp_output_2_0_g72710 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST143 );
				float temp_output_149_6 = (temp_output_2_0_g72710).a;
				float3 temp_output_102_0_g72709 = ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x );
				float3 normalizeResult79_g72709 = normalize( temp_output_102_0_g72709 );
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float dotResult145 = dot( normalizeResult79_g72709 , ase_viewDirSafeWS );
				float temp_output_150_0 = ( 1.0 - abs( dotResult145 ) );
				#ifdef UNITY_PASS_SHADOWCASTER
				float staticSwitch159 = 1.0;
				#else
				float staticSwitch159 = ( 1.0 - ( temp_output_150_0 * temp_output_150_0 ) );
				#endif
				float lerpResult165 = lerp( 1.0 , staticSwitch159 , _EnableClipGlancingAngle);
				float lerpResult184 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_149_6 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_149_6 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult165 ) , _AlphaClip);
				float Output_Alpha219 = lerpResult184;
				
				float Output_Alpha_Clip_Threshold218 = _Cutoff;
				

				float3 Normal = Output_Normal380;
				float Alpha = Output_Alpha219;
				#if defined( _ALPHATEST_ON )
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold218;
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

			Blend One Zero, One Zero
			ZWrite On
			ZTest LEqual
			Offset 0 , 0
			ColorMask RGBA
			

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#pragma multi_compile_instancing
			#pragma instancing_options renderinglayer
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define _SPECULAR_SETUP 1
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#pragma shader_feature_local_fragment _RECEIVE_SHADOWS_OFF
			#pragma shader_feature_local_fragment _SPECULARHIGHLIGHTS_OFF
			#pragma shader_feature_local_fragment _ENVIRONMENTREFLECTIONS_OFF
			#define _EMISSION
			#define ASE_BAKEDGI 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#ifdef UNITY_COLORSPACE_GAMMA//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(2.0, 2.0, 2.0, 2.0)//ASE Color Space Def
			#else // Linear values//ASE Color Space Def
			#define unity_ColorSpaceDouble half4(4.59479380, 4.59479380, 4.59479380, 2.0)//ASE Color Space Def
			#endif//ASE Color Space Def
			#define ASE_USING_SAMPLING_MACROS 1


			// Deferred Rendering Path does not support the OpenGL-based graphics API:
			// Desktop OpenGL, OpenGL ES 3.0, WebGL 2.0.
			#pragma exclude_renderers glcore gles3 switch2 webgpu 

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
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_FRAG_WORLD_VIEW_DIR
			#define ASE_NEEDS_WORLD_TANGENT
			#define ASE_NEEDS_FRAG_WORLD_TANGENT
			#define ASE_NEEDS_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_BITANGENT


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
			float4 _SpecColor;
			float4 _BaseMap_ST;
			float4 _BaseColor;
			float4 _DetailAlbedoMap_ST;
			float4 _EmissionColor;
			float4 _EmissionMap_ST;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			half _EmissiveIntensity;
			float _UVEmissive;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			int _Cull;
			float _AlphaCutoffShadow;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _SpecularStrength;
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

			TEXTURE2D(_BaseMap);
			SAMPLER(sampler_BaseMap);
			TEXTURE2D(_MetallicGlossMap);
			TEXTURE2D(_DetailAlbedoMap);
			TEXTURE2D(_DetailMask);
			SAMPLER(sampler_DetailMask);
			TEXTURE2D(_BumpMap);
			SAMPLER(sampler_BumpMap);
			TEXTURE2D(_DetailNormalMap);
			SAMPLER(sampler_DetailNormalMap);
			TEXTURE2D(_SpecGlossMap);
			TEXTURE2D(_OcclusionMap);
			TEXTURE2D(_EmissionMap);
			SAMPLER(sampler_EmissionMap);


			#if ( UNITY_VERSION >= 60010000 )
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/GBufferOutput.hlsl"
			#else
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/UnityGBuffer.hlsl"
			#endif

			float2 float2switchUVMode132( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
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
			
			float2 float2switchUVMode400( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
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
			
			float2 float2switchUVMode401( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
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
			
			float4 URPDecodeInstruction67(  )
			{
				return float4(LIGHTMAP_HDR_MULTIPLIER, LIGHTMAP_HDR_EXPONENT, 0, 0);
			}
			
			void SampleLightmapBicubic( float3 normalWS, float3 backNormalWS, float2 staticUV, float2 dynamicUV, out float3 bakeDiffuseLighting, out float3 backBakeDiffuseLighting, float4 decodeInstructions, float4 staticDir, float4 dynamicDir )
			{
				bakeDiffuseLighting = 0;
				backBakeDiffuseLighting = 0;
				#if defined( SHADER_STAGE_FRAGMENT ) || defined( SHADER_STAGE_RAY_TRACING )
				    int width, height;
				    float4 texSize;
				    float3 illuminance;
				    float halfLambert;
				    float backHalfLambert;
				    #if defined( LIGHTMAP_ON )
				        #if defined( UNITY_DOTS_INSTANCING_ENABLED )
				            #define LM_NAME unity_Lightmaps
				            #define LM_SAMPLER samplerunity_Lightmaps
				            #define LM_SLICE unity_LightmapIndex.x
				        #else
				            #define LM_NAME unity_Lightmap
				            #define LM_SAMPLER samplerunity_Lightmap
				            #define LM_SLICE 0
				        #endif
				        #ifdef UNITY_LIGHTMAP_FULL_HDR
				            bool encodedLightmap = false;
				        #else
				            bool encodedLightmap = true;
				        #endif
				        LIGHTMAP_NAME.GetDimensions( width, height );
				        texSize = float4( width, height, 1.0 / float2( width, height ) );
				        float4 encodedIlluminance = SampleTexture2DBicubic( LM_NAME, LM_SAMPLER, staticUV, texSize, float2( 1, 1 ), LM_SLICE ).rgba;
				        illuminance = encodedLightmap ? DecodeLightmap( encodedIlluminance, decodeInstructions ) : encodedIlluminance.rgb;
				        #if defined( DIRLIGHTMAP_COMBINED )
				            halfLambert = dot( normalWS, staticDir.xyz - 0.5 ) + 0.5;
				            bakeDiffuseLighting += illuminance * halfLambert / max( 1e-4, staticDir.w );
				            backHalfLambert = dot( backNormalWS, staticDir.xyz - 0.5 ) + 0.5;
				            backBakeDiffuseLighting += illuminance * backHalfLambert / max( 1e-4, staticDir.w );
				        #else
				            bakeDiffuseLighting += illuminance;
				            backBakeDiffuseLighting += illuminance;
				        #endif
				    #endif
				    #if defined( DYNAMICLIGHTMAP_ON )
				        unity_DynamicLightmap.GetDimensions( width, height );
				        texSize = float4( width, height, 1.0 / float2( width, height ) );
				        illuminance = SampleTexture2DBicubic( unity_DynamicLightmap, samplerunity_DynamicLightmap, dynamicUV, texSize, float2( 1, 1 ), 0 ).rgb;
				        #if defined( DIRLIGHTMAP_COMBINED )
				            halfLambert = dot( normalWS, dynamicDir.xyz - 0.5 ) + 0.5;
				            bakeDiffuseLighting += illuminance * halfLambert / max( 1e-4, dynamicDir.w );
				            backHalfLambert = dot( backNormalWS, dynamicDir.xyz - 0.5 ) + 0.5;
				            backBakeDiffuseLighting += illuminance * backHalfLambert / max( 1e-4, dynamicDir.w );
				        #else
				            bakeDiffuseLighting += illuminance;
				            backBakeDiffuseLighting += illuminance;
				        #endif
				    #endif
				#endif
				return;
			}
			

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				output.ase_texcoord7.xy = input.texcoord.xy;
				output.ase_texcoord7.zw = input.texcoord1.xy;
				output.ase_texcoord8.xy = input.texcoord2.xy;
				output.ase_texcoord8.zw = input.ase_texcoord3.xy;
				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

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

				float m_switch132 = _UVBase;
				float2 m_UV0132 = input.ase_texcoord7.xy;
				float2 m_UV1132 = input.ase_texcoord7.zw;
				float2 m_UV2132 = input.ase_texcoord8.xy;
				float2 m_UV3132 = input.ase_texcoord8.zw;
				float2 localfloat2switchUVMode132 = float2switchUVMode132( m_switch132 , m_UV0132 , m_UV1132 , m_UV2132 , m_UV3132 );
				float2 appendResult133 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult136 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST143 = ( ( localfloat2switchUVMode132 * appendResult133 ) + appendResult136 );
				float4 temp_output_2_0_g72710 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST143 );
				#ifdef UNITY_COLORSPACE_GAMMA
				float4 staticSwitch323 = float4( 0.2209163, 0.2209163, 0.2209163, 0.7790837 );
				#else
				float4 staticSwitch323 = float4( 0.04, 0.04, 0.04, 0.96 );
				#endif
				float temp_output_318_0 = (staticSwitch323).w;
				float3 temp_cast_0 = (temp_output_318_0).xxx;
				float4 temp_output_2_0_g72712 = SAMPLE_TEXTURE2D( _MetallicGlossMap, sampler_BaseMap, UV__BaseMap_ST143 );
				float3 Output_Metallic379 = ( _Metallic * (temp_output_2_0_g72712).rgb );
				float m_switch400 = _UVDetail;
				float2 m_UV0400 = input.ase_texcoord7.xy;
				float2 m_UV1400 = input.ase_texcoord7.zw;
				float2 m_UV2400 = input.ase_texcoord8.xy;
				float2 m_UV3400 = input.ase_texcoord8.zw;
				float2 localfloat2switchUVMode400 = float2switchUVMode400( m_switch400 , m_UV0400 , m_UV1400 , m_UV2400 , m_UV3400 );
				float2 appendResult417 = (float2(_DetailAlbedoMap_ST.x , _DetailAlbedoMap_ST.y));
				float2 appendResult418 = (float2(_DetailAlbedoMap_ST.z , _DetailAlbedoMap_ST.w));
				float2 UV__DetailAlbedoMap_ST419 = ( ( localfloat2switchUVMode400 * appendResult417 ) + appendResult418 );
				float3 DetailMap454 = (SAMPLE_TEXTURE2D( _DetailAlbedoMap, sampler_BaseMap, UV__DetailAlbedoMap_ST419 )).rgb;
				float3 lerpResult326 = lerp( DetailMap454 , ( DetailMap454 * (unity_ColorSpaceDouble).rgb ) , _DetailAlbedoMapScale);
				float DetailMask_A446 = SAMPLE_TEXTURE2D( _DetailMask, sampler_DetailMask, UV__DetailAlbedoMap_ST419 ).a;
				float temp_output_2_0_g72711 = DetailMask_A446;
				float temp_output_3_0_g72711 = ( 1.0 - temp_output_2_0_g72711 );
				float3 appendResult7_g72711 = (float3(temp_output_3_0_g72711 , temp_output_3_0_g72711 , temp_output_3_0_g72711));
				float3 lerpResult351 = lerp( ( ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) * ( temp_cast_0 - ( temp_output_318_0 * Output_Metallic379 ) ) ) , ( ( ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) * ( temp_cast_0 - ( temp_output_318_0 * Output_Metallic379 ) ) ) * ( ( lerpResult326 * temp_output_2_0_g72711 ) + appendResult7_g72711 ) ) , _DETAIL_MULX2);
				float3 Output_Base_Color382 = lerpResult351;
				
				float3 unpack336 = UnpackNormalScale( SAMPLE_TEXTURE2D( _BumpMap, sampler_BumpMap, UV__BaseMap_ST143 ), _BumpScale );
				unpack336.z = lerp( 1, unpack336.z, saturate(_BumpScale) );
				float3 unpack345 = UnpackNormalScale( SAMPLE_TEXTURE2D( _DetailNormalMap, sampler_DetailNormalMap, UV__DetailAlbedoMap_ST419 ), _DetailNormalMapScale );
				unpack345.z = lerp( 1, unpack345.z, saturate(_DetailNormalMapScale) );
				float2 weightedBlendVar359 = float2( 0.5,0.5 );
				float3 weightedBlend359 = ( weightedBlendVar359.x*unpack336 + weightedBlendVar359.y*unpack345 );
				float3 lerpResult357 = lerp( unpack336 , weightedBlend359 , DetailMask_A446);
				float ENABLE_DETAIL334 = _DETAIL_MULX2;
				float3 lerpResult365 = lerp( unpack336 , lerpResult357 , ENABLE_DETAIL334);
				float m_switch508 = _DoubleSidedNormalMode;
				float3 m_Flip508 = float3( -1, -1, -1 );
				float3 m_Mirror508 = float3( 1, 1, -1 );
				float3 m_None508 = float3( 1, 1, 1 );
				float3 local_NormalModefloat3switch508 = _NormalModefloat3switch( m_switch508 , m_Flip508 , m_Mirror508 , m_None508 );
				float3 switchResult369 = (((ase_vface>0)?(lerpResult365):(( lerpResult365 * local_NormalModefloat3switch508 ))));
				float3 Output_Normal380 = switchResult369;
				
				float4 temp_output_2_0_g72715 = SAMPLE_TEXTURE2D( _SpecGlossMap, sampler_BaseMap, UV__BaseMap_ST143 );
				float3 lerpResult319 = lerp( (staticSwitch323).xyz , ( (temp_output_2_0_g72710).rgb * (_BaseColor).rgb * _Brightness ) , Output_Metallic379);
				float3 Specular_Color_from_Metallic321 = lerpResult319;
				float3 Output_Specular449 = saturate( ( ( ( (_SpecColor).rgb * (temp_output_2_0_g72715).rgb ) * _SpecularStrength ) + Specular_Color_from_Metallic321 ) );
				
				float Alpha_SpecGlossMap440 = (temp_output_2_0_g72715).a;
				float temp_output_149_6 = (temp_output_2_0_g72710).a;
				float Alpha_BaseColor348 = temp_output_149_6;
				float lerpResult374 = lerp( Alpha_SpecGlossMap440 , Alpha_BaseColor348 , _Smoothnesstexturechannel);
				float Output_Smoothness378 = saturate( ( lerpResult374 * _Glossiness ) );
				
				float3 Output_Occlusion432 = saturate( ((SAMPLE_TEXTURE2D( _OcclusionMap, sampler_BaseMap, UV__BaseMap_ST143 )).rgb*_OcclusionStrength + ( 1.0 - _OcclusionStrength )) );
				
				half3 color582 = IsGammaSpace() ? half3( 0.003921569, 0, 0 ) : half3( 0.000303527, 0, 0 );
				float m_switch401 = _UVEmissive;
				float2 m_UV0401 = input.ase_texcoord7.xy;
				float2 m_UV1401 = input.ase_texcoord7.zw;
				float2 m_UV2401 = input.ase_texcoord8.xy;
				float2 m_UV3401 = input.ase_texcoord8.zw;
				float2 localfloat2switchUVMode401 = float2switchUVMode401( m_switch401 , m_UV0401 , m_UV1401 , m_UV2401 , m_UV3401 );
				float2 appendResult411 = (float2(_EmissionMap_ST.x , _EmissionMap_ST.y));
				float2 appendResult414 = (float2(_EmissionMap_ST.z , _EmissionMap_ST.w));
				float2 UV__EmissionMap_ST424 = ( ( localfloat2switchUVMode401 * appendResult411 ) + appendResult414 );
				float3 lerpResult459 = lerp( color582 , ( (SAMPLE_TEXTURE2D( _EmissionMap, sampler_EmissionMap, UV__EmissionMap_ST424 )).rgb * ( (_EmissionColor).rgb * _EmissiveIntensity ) ) , float3( 0,0,0 ));
				float3 Output_Emisssion464 = lerpResult459;
				
				float3 temp_output_102_0_g72709 = ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x );
				float3 normalizeResult79_g72709 = normalize( temp_output_102_0_g72709 );
				float dotResult145 = dot( normalizeResult79_g72709 , ViewDirWS );
				float temp_output_150_0 = ( 1.0 - abs( dotResult145 ) );
				#ifdef UNITY_PASS_SHADOWCASTER
				float staticSwitch159 = 1.0;
				#else
				float staticSwitch159 = ( 1.0 - ( temp_output_150_0 * temp_output_150_0 ) );
				#endif
				float lerpResult165 = lerp( 1.0 , staticSwitch159 , _EnableClipGlancingAngle);
				float lerpResult184 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_149_6 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_149_6 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult165 ) , _AlphaClip);
				float Output_Alpha219 = lerpResult184;
				
				float Output_Alpha_Clip_Threshold218 = _Cutoff;
				
				float lerpResult353 = lerp( 0.01 , _AlphaCutoffShadow , _UseShadowThreshold);
				float Output_Alpha_Clip_Threshold_Shadow381 = lerpResult353;
				
				float localSampleLightmapBicubic66 = ( 0.0 );
				float3 tanToWorld0 = float3( TangentWS.x, BitangentWS.x, NormalWS.x );
				float3 tanToWorld1 = float3( TangentWS.y, BitangentWS.y, NormalWS.y );
				float3 tanToWorld2 = float3( TangentWS.z, BitangentWS.z, NormalWS.z );
				float3 tanNormal105 = Output_Normal380;
				float3 worldNormal105 = float3( dot( tanToWorld0, tanNormal105 ), dot( tanToWorld1, tanNormal105 ), dot( tanToWorld2, tanNormal105 ) );
				float3 normalWS66 = worldNormal105;
				float3 backNormalWS66 = ( worldNormal105 * float3( -1,-1,-1 ) );
				float2 temp_output_96_0 = (input.ase_texcoord7.zw*(unity_LightmapST).xy + (unity_LightmapST).zw);
				float2 staticUV66 = temp_output_96_0;
				float2 temp_output_87_0 = (input.ase_texcoord8.xy*(unity_DynamicLightmapST).xy + (unity_DynamicLightmapST).zw);
				float2 dynamicUV66 = temp_output_87_0;
				float3 bakeDiffuseLighting66 = float3( 0,0,0 );
				float3 backBakeDiffuseLighting66 = float3( 0,0,0 );
				float4 localURPDecodeInstruction67 = URPDecodeInstruction67();
				float4 decodeInstructions66 = localURPDecodeInstruction67;
				float localSampleDirectionBicubic69 = ( 0.0 );
				float2 staticUV69 = temp_output_96_0;
				float2 dynamicUV69 = temp_output_87_0;
				float4 staticDir69 = float4( 0,0,0,0 );
				float4 dynamicDir69 = float4( 0,0,0,0 );
				{
				#if defined( DIRLIGHTMAP_COMBINED ) && ( defined( SHADER_STAGE_FRAGMENT ) || defined( SHADER_STAGE_RAY_TRACING ) )
				    int width, height;
				    float4 texSize;
				    #if defined( LIGHTMAP_ON )
				        #if defined( UNITY_DOTS_INSTANCING_ENABLED )
				            #define LM_IND_NAME unity_LightmapsInd
				            #define LM_SAMPLER samplerunity_Lightmaps
				            #define LM_SLICE unity_LightmapIndex.x
				        #else
				            #define LM_IND_NAME unity_LightmapInd
				            #define LM_SAMPLER samplerunity_Lightmap
				            #define LM_SLICE 0
				        #endif
				        LM_IND_NAME.GetDimensions( width, height );
				        texSize = float4( width, height, 1.0 / float2( width, height ) );
				        staticDir69 = SampleTexture2DBicubic( LM_IND_NAME, LM_SAMPLER, staticUV69, texSize, float2( 1, 1 ), LM_SLICE );
				    #endif
				    #if defined( DYNAMICLIGHTMAP_ON )
				        unity_DynamicDirectionality.GetDimensions( width, height );
				        texSize = float4( width, height, 1.0 / float2( width, height ) );
				        dynamicDir69 = SampleTexture2DBicubic( unity_DynamicDirectionality, samplerunity_DynamicLightmap, dynamicUV69, texSize, float2( 1, 1 ), 0 );
				    #endif
				#endif
				}
				float4 staticDir66 = staticDir69;
				float4 dynamicDir66 = dynamicDir69;
				SampleLightmapBicubic( normalWS66 , backNormalWS66 , staticUV66 , dynamicUV66 , bakeDiffuseLighting66 , backBakeDiffuseLighting66 , decodeInstructions66 , staticDir66 , dynamicDir66 );
				

				float3 BaseColor = Output_Base_Color382;
				float3 Normal = Output_Normal380;
				float3 Specular = Output_Specular449;
				float Metallic = 0;
				float Smoothness = Output_Smoothness378;
				float Occlusion = Output_Occlusion432.x;
				float3 Emission = Output_Emisssion464;
				float Alpha = Output_Alpha219;
				#if defined( _ALPHATEST_ON )
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold218;
					float AlphaClipThresholdShadow = Output_Alpha_Clip_Threshold_Shadow381;
				#endif
				float3 BakedGI = bakeDiffuseLighting66;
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
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define _SPECULAR_SETUP 1
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#define _EMISSION
			#define ASE_BAKEDGI 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#define ASE_USING_SAMPLING_MACROS 1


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
			float4 _SpecColor;
			float4 _BaseMap_ST;
			float4 _BaseColor;
			float4 _DetailAlbedoMap_ST;
			float4 _EmissionColor;
			float4 _EmissionMap_ST;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			half _EmissiveIntensity;
			float _UVEmissive;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			int _Cull;
			float _AlphaCutoffShadow;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _SpecularStrength;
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

			TEXTURE2D(_BaseMap);
			SAMPLER(sampler_BaseMap);


			float2 float2switchUVMode132( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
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

				output.ase_texcoord1.xy = input.ase_texcoord.xy;
				output.ase_texcoord1.zw = input.ase_texcoord1.xy;
				output.ase_texcoord2.xy = input.ase_texcoord2.xy;
				output.ase_texcoord2.zw = input.ase_texcoord3.xy;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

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

				float m_switch132 = _UVBase;
				float2 m_UV0132 = input.ase_texcoord1.xy;
				float2 m_UV1132 = input.ase_texcoord1.zw;
				float2 m_UV2132 = input.ase_texcoord2.xy;
				float2 m_UV3132 = input.ase_texcoord2.zw;
				float2 localfloat2switchUVMode132 = float2switchUVMode132( m_switch132 , m_UV0132 , m_UV1132 , m_UV2132 , m_UV3132 );
				float2 appendResult133 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult136 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST143 = ( ( localfloat2switchUVMode132 * appendResult133 ) + appendResult136 );
				float4 temp_output_2_0_g72710 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST143 );
				float temp_output_149_6 = (temp_output_2_0_g72710).a;
				float3 temp_output_102_0_g72709 = ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x );
				float3 normalizeResult79_g72709 = normalize( temp_output_102_0_g72709 );
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float dotResult145 = dot( normalizeResult79_g72709 , ase_viewDirSafeWS );
				float temp_output_150_0 = ( 1.0 - abs( dotResult145 ) );
				#ifdef UNITY_PASS_SHADOWCASTER
				float staticSwitch159 = 1.0;
				#else
				float staticSwitch159 = ( 1.0 - ( temp_output_150_0 * temp_output_150_0 ) );
				#endif
				float lerpResult165 = lerp( 1.0 , staticSwitch159 , _EnableClipGlancingAngle);
				float lerpResult184 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_149_6 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_149_6 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult165 ) , _AlphaClip);
				float Output_Alpha219 = lerpResult184;
				
				float Output_Alpha_Clip_Threshold218 = _Cutoff;
				

				surfaceDescription.Alpha = Output_Alpha219;
				#if defined( _ALPHATEST_ON )
					surfaceDescription.AlphaClipThreshold = Output_Alpha_Clip_Threshold218;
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
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define _SPECULAR_SETUP 1
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#define _EMISSION
			#define ASE_BAKEDGI 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#define ASE_USING_SAMPLING_MACROS 1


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
			float4 _SpecColor;
			float4 _BaseMap_ST;
			float4 _BaseColor;
			float4 _DetailAlbedoMap_ST;
			float4 _EmissionColor;
			float4 _EmissionMap_ST;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			half _EmissiveIntensity;
			float _UVEmissive;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			int _Cull;
			float _AlphaCutoffShadow;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _SpecularStrength;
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

			TEXTURE2D(_BaseMap);
			SAMPLER(sampler_BaseMap);


			float2 float2switchUVMode132( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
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

				output.ase_texcoord1.xy = input.ase_texcoord.xy;
				output.ase_texcoord1.zw = input.ase_texcoord1.xy;
				output.ase_texcoord2.xy = input.ase_texcoord2.xy;
				output.ase_texcoord2.zw = input.ase_texcoord3.xy;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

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

				float m_switch132 = _UVBase;
				float2 m_UV0132 = input.ase_texcoord1.xy;
				float2 m_UV1132 = input.ase_texcoord1.zw;
				float2 m_UV2132 = input.ase_texcoord2.xy;
				float2 m_UV3132 = input.ase_texcoord2.zw;
				float2 localfloat2switchUVMode132 = float2switchUVMode132( m_switch132 , m_UV0132 , m_UV1132 , m_UV2132 , m_UV3132 );
				float2 appendResult133 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult136 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST143 = ( ( localfloat2switchUVMode132 * appendResult133 ) + appendResult136 );
				float4 temp_output_2_0_g72710 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST143 );
				float temp_output_149_6 = (temp_output_2_0_g72710).a;
				float3 temp_output_102_0_g72709 = ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x );
				float3 normalizeResult79_g72709 = normalize( temp_output_102_0_g72709 );
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float dotResult145 = dot( normalizeResult79_g72709 , ase_viewDirSafeWS );
				float temp_output_150_0 = ( 1.0 - abs( dotResult145 ) );
				#ifdef UNITY_PASS_SHADOWCASTER
				float staticSwitch159 = 1.0;
				#else
				float staticSwitch159 = ( 1.0 - ( temp_output_150_0 * temp_output_150_0 ) );
				#endif
				float lerpResult165 = lerp( 1.0 , staticSwitch159 , _EnableClipGlancingAngle);
				float lerpResult184 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_149_6 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_149_6 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult165 ) , _AlphaClip);
				float Output_Alpha219 = lerpResult184;
				
				float Output_Alpha_Clip_Threshold218 = _Cutoff;
				

				surfaceDescription.Alpha = Output_Alpha219;
				#if defined( _ALPHATEST_ON )
					surfaceDescription.AlphaClipThreshold = Output_Alpha_Clip_Threshold218;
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

		
		Pass
		{
			
			Name "MotionVectors"
			Tags { "LightMode"="MotionVectors" }

			ColorMask RG

			HLSLPROGRAM

			#define ASE_GEOMETRY
			#define _ALPHATEST_ON
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_TIME_BASED_MOTION_VECTORS
			#pragma multi_compile _ LOD_FADE_CROSSFADE
			#define ASE_FOG 1
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#define _SPECULAR_SETUP 1
			#define ASE_OPAQUE_KEEP_ALPHA
			#define _ALPHATEST_SHADOW_ON 1
			#define _EMISSION
			#define ASE_BAKEDGI 1
			#define _NORMALMAP 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex vert
			#pragma fragment frag

			#if defined( _SPECULAR_SETUP ) && defined( ASE_LIGHTING_SIMPLE )
				#if defined( _SPECULARHIGHLIGHTS_OFF )
					#undef _SPECULAR_COLOR
				#else
					#define _SPECULAR_COLOR
				#endif
			#endif

            #define SHADERPASS SHADERPASS_MOTION_VECTORS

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

			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/MotionVectorsCommon.hlsl"

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES1
			#define ASE_NEEDS_TEXTURE_COORDINATES2
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES2
			#define ASE_NEEDS_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES3
			#define ASE_NEEDS_FRAG_RELATIVE_WORLD_POS
			#define ASE_NEEDS_FRAG_WORLD_POSITION


			#if defined(ASE_WRITE_DEPTH_CONSERVATIVE) && (SHADER_TARGET >= 45)
				#define ASE_SV_DEPTH SV_DepthLessEqual
				#define ASE_SV_POSITION_QUALIFIERS linear noperspective centroid
			#else
				#define ASE_SV_DEPTH SV_Depth
				#define ASE_SV_POSITION_QUALIFIERS
			#endif

			#if ( UNITY_VERSION < 60010000 )
				#define APPLICATION_SPACE_WARP_MOTION APLICATION_SPACE_WARP_MOTION
			#endif

			struct Attributes
			{
				float4 positionOS : POSITION;
				float3 positionOld : TEXCOORD4;
				#if _ADD_PRECOMPUTED_VELOCITY
					float3 alembicMotionVector : TEXCOORD5;
				#endif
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
				float4 positionCSNoJitter : TEXCOORD0;
				float4 previousPositionCSNoJitter : TEXCOORD1;
				float3 positionWS : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _SpecColor;
			float4 _BaseMap_ST;
			float4 _BaseColor;
			float4 _DetailAlbedoMap_ST;
			float4 _EmissionColor;
			float4 _EmissionMap_ST;
			float _EnableClipGlancingAngle;
			float _AlphaRemapMax;
			float _AlphaRemapMin;
			half _EmissiveIntensity;
			float _UVEmissive;
			float _OcclusionStrength;
			float _Glossiness;
			float _Smoothnesstexturechannel;
			int _Cull;
			float _AlphaCutoffShadow;
			float _DoubleSidedNormalMode;
			float _DetailNormalMapScale;
			float _BumpScale;
			float _DETAIL_MULX2;
			float _DetailAlbedoMapScale;
			float _UVDetail;
			float _Metallic;
			half _Brightness;
			float _UVBase;
			float _SpecularStrength;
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

			TEXTURE2D(_BaseMap);
			SAMPLER(sampler_BaseMap);


			float2 float2switchUVMode132( float m_switch, float2 m_UV0, float2 m_UV1, float2 m_UV2, float2 m_UV3 )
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
			

			// Applies the graph's vertex stage at a given time so the motion vector pass can
			// evaluate the current frame and re-evaluate the previous frame (procedural / time-based animation).
			Attributes ASEApplyVertexModification( Attributes input, float3 timeParameters, inout PackedVaryings output, out float3 customMotionVector  )
			{
				float3 currentTimeParameters = _TimeParameters.xyz;
				_TimeParameters.xyz = timeParameters;

				output.ase_texcoord3.xy = input.ase_texcoord.xy;
				output.ase_texcoord3.zw = input.ase_texcoord1.xy;
				output.ase_texcoord4.xy = input.ase_texcoord2.xy;
				output.ase_texcoord4.zw = input.ase_texcoord3.xy;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				customMotionVector = float3(0, 0, 0);

				_TimeParameters.xyz = currentTimeParameters;
				return input;
			}

			PackedVaryings VertexFunction( Attributes input )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				Attributes defaultInput = input;
				float3 currentMotionVector;
				input = ASEApplyVertexModification( input, _TimeParameters.xyz, output, currentMotionVector );

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );

				#if defined(APPLICATION_SPACE_WARP_MOTION)
					float4 positionCSNoJitter = mul(_NonJitteredViewProjMatrix, mul(UNITY_MATRIX_M, input.positionOS));
					float4 positionCS = positionCSNoJitter;
				#else
					float4 positionCS = vertexInput.positionCS;
					float4 positionCSNoJitter = mul(_NonJitteredViewProjMatrix, mul(UNITY_MATRIX_M, input.positionOS));
				#endif

				// Custom output and automatic time-based motion are mutually exclusive.
				#if defined(ASE_CUSTOM_MOTION_VECTOR)
					float3 prevPositionOS = ( unity_MotionVectorsParams.x == 1 ) ? input.positionOld : input.positionOS.xyz;
					prevPositionOS -= currentMotionVector;
				#else
					float3 prevPositionOS = ( unity_MotionVectorsParams.x == 1 ) ? input.positionOld : defaultInput.positionOS.xyz;
					#ifdef ASE_TIME_BASED_MOTION_VECTORS
						Attributes prevInput = defaultInput;
						prevInput.positionOS.xyz = prevPositionOS;
						PackedVaryings prevOutput = (PackedVaryings)0;
						float3 prevMotionVector;
						prevInput = ASEApplyVertexModification( prevInput, _LastTimeParameters.xyz, prevOutput, prevMotionVector );
						prevPositionOS = prevInput.positionOS.xyz;
					#endif
				#endif
				#if _ADD_PRECOMPUTED_VELOCITY
					prevPositionOS -= input.alembicMotionVector;
				#endif
				float4 previousPositionCSNoJitter = mul( _PrevViewProjMatrix, mul( UNITY_PREV_MATRIX_M, float4( prevPositionOS, 1 ) ) );

				output.positionCS = ASE_ADJUST_CLIP_POSITION( positionCS );
				output.positionCSNoJitter = ASE_ADJUST_CLIP_POSITION( positionCSNoJitter );
				output.previousPositionCSNoJitter = ASE_ADJUST_CLIP_POSITION( previousPositionCSNoJitter );
				output.positionWS = vertexInput.positionWS;

				return output;
			}

			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}

			half4 frag(	PackedVaryings input
				#if defined( ASE_WRITE_DEPTH )
				,out float outputDepth : ASE_SV_DEPTH
				#endif
				 ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( input );

				float3 PositionWS = input.positionWS;
				float3 PositionRWS = GetCameraRelativePositionWS( PositionWS );
				float4 ScreenPosNorm = float4( GetNormalizedScreenSpaceUV( input.positionCS ), input.positionCS.zw );
				float4 ClipPos = ComputeClipSpacePosition( ScreenPosNorm.xy, input.positionCS.z ) * input.positionCS.w;

				float m_switch132 = _UVBase;
				float2 m_UV0132 = input.ase_texcoord3.xy;
				float2 m_UV1132 = input.ase_texcoord3.zw;
				float2 m_UV2132 = input.ase_texcoord4.xy;
				float2 m_UV3132 = input.ase_texcoord4.zw;
				float2 localfloat2switchUVMode132 = float2switchUVMode132( m_switch132 , m_UV0132 , m_UV1132 , m_UV2132 , m_UV3132 );
				float2 appendResult133 = (float2(_BaseMap_ST.x , _BaseMap_ST.y));
				float2 appendResult136 = (float2(_BaseMap_ST.z , _BaseMap_ST.w));
				float2 UV__BaseMap_ST143 = ( ( localfloat2switchUVMode132 * appendResult133 ) + appendResult136 );
				float4 temp_output_2_0_g72710 = SAMPLE_TEXTURE2D( _BaseMap, sampler_BaseMap, UV__BaseMap_ST143 );
				float temp_output_149_6 = (temp_output_2_0_g72710).a;
				float3 temp_output_102_0_g72709 = ( cross( ddx( PositionRWS ) , ddy( PositionRWS ) ) * _ProjectionParams.x );
				float3 normalizeResult79_g72709 = normalize( temp_output_102_0_g72709 );
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirSafeWS = SafeNormalize( ase_viewVectorWS );
				float dotResult145 = dot( normalizeResult79_g72709 , ase_viewDirSafeWS );
				float temp_output_150_0 = ( 1.0 - abs( dotResult145 ) );
				#ifdef UNITY_PASS_SHADOWCASTER
				float staticSwitch159 = 1.0;
				#else
				float staticSwitch159 = ( 1.0 - ( temp_output_150_0 * temp_output_150_0 ) );
				#endif
				float lerpResult165 = lerp( 1.0 , staticSwitch159 , _EnableClipGlancingAngle);
				float lerpResult184 = lerp( 1.0 , ( (  (0.0 + ( ( 1.0 - temp_output_149_6 ) - 0.0 ) * ( _AlphaRemapMin - 0.0 ) / ( 1.0 - 0.0 ) ) +  (0.0 + ( temp_output_149_6 - 0.0 ) * ( _AlphaRemapMax - 0.0 ) / ( 1.0 - 0.0 ) ) ) * lerpResult165 ) , _AlphaClip);
				float Output_Alpha219 = lerpResult184;
				
				float Output_Alpha_Clip_Threshold218 = _Cutoff;
				

				float Alpha = Output_Alpha219;
				#if defined( _ALPHATEST_ON )
					float AlphaClipThreshold = Output_Alpha_Clip_Threshold218;
				#endif

				#if defined( ASE_WRITE_DEPTH )
					input.positionCS.z = input.positionCS.z;
				#endif

				#ifdef _ALPHATEST_ON
					clip(Alpha - AlphaClipThreshold);
				#endif

				#if defined(ASE_CHANGES_WORLD_POS)
					float3 positionOS = mul( GetWorldToObjectMatrix(),  float4( PositionWS, 1.0 ) ).xyz;
					float3 previousPositionWS = mul( GetPrevObjectToWorldMatrix(),  float4( positionOS, 1.0 ) ).xyz;
					input.positionCSNoJitter = mul( _NonJitteredViewProjMatrix, float4( PositionWS, 1.0 ) );
					input.previousPositionCSNoJitter = mul( _PrevViewProjMatrix, float4( previousPositionWS, 1.0 ) );
				#endif

				#if defined(LOD_FADE_CROSSFADE)
					LODFadeCrossFade( input.positionCS );
				#endif

				#if defined( ASE_WRITE_DEPTH )
					outputDepth = input.positionCS.z;
				#endif

				#if defined(APPLICATION_SPACE_WARP_MOTION)
					return float4( CalcAswNdcMotionVectorFromCsPositions( input.positionCSNoJitter, input.previousPositionCSNoJitter ), 1 );
				#else
					return float4( CalcNdcMotionVectorFromCsPositions( input.positionCSNoJitter, input.previousPositionCSNoJitter ), 0, 0 );
				#endif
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
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":113,"pos":[-9632,-288],"params":["Inherit","False","1805.543","2169.994","Texture Coordinates","77","558","557","556","555","554","553","511","424","423","422","421","420","419","418","417","416","415","414","413","412","411","410","409","408","407","406","405","404","403","402","401","400","399","398","397","396","395","394","393","392","391","390","389","388","387","386","385","384","383","300","299","245","244","243","230","229","228","143","140","136","135","133","132","129","128","127","126","125","124","122","121","120","119","117","116","115","114","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":114,"pos":[-9568,192],"params":["Inherit","False","1","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":115,"pos":[-9568,320],"params":["Inherit","False","2","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":116,"pos":[-9568,448],"params":["Inherit","False","3","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":117,"pos":[-9568,64],"params":["Inherit","False","0","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":118,"pos":[-6272,256],"params":["Inherit","False","4330.692","1468.478","Alpha","23","559","381","270","269","268","267","262","219","218","200","190","185","183","182","178","176","174","173","157","154","153","123","592","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":119,"pos":[-9344,128],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":120,"pos":[-9344,192],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":121,"pos":[-9344,320],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":122,"pos":[-9344,448],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":123,"pos":[-5904,912],"params":["Inherit","False","1890.717","584.2502","Clip Glancing Angle","22","266","265","264","263","259","165","162","161","160","159","156","155","152","150","148","145","142","139","138","137","131","130","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":124,"pos":[-9344,-16],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":125,"pos":[-9344,-48],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":126,"pos":[-9344,-80],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":127,"pos":[-9344,-96],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":128,"pos":[-8944,-80],"params":["Inherit","False","Property","_BaseMap_ST","Main UVs","12","0","Create","False","0","0","0","False","0","False","Object","-1","","1,1,0,0","0,0,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":129,"pos":[-9520,-176],"params":["Inherit","False","Property","_UVBase","UV Set","11","1","[Enum]","Create","False","0","4","UV0","0","UV1","1","UV2","2","UV3","3","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":130,"pos":[-5648,1280],"params":["Inherit","False","126.5998","125.3591","View Direction","1","134","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.ViewDirInputsCoordNode, AmplifyShaderEditor","id":131,"pos":[-5856,1328],"params":["Inherit","False","World","True","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.CustomExpressionNode, AmplifyShaderEditor","id":132,"pos":[-9296,-176],"params":["Inherit","False","switch (m_switch) {\ndefault:\ncase 0:\nreturn m_UV0;\ncase 1:\nreturn m_UV1;\ncase 2:\nreturn m_UV2;\ncase 3:\nreturn m_UV3;\n}","2","Create","5","True","m_switch","FLOAT","0","In","","Inherit","False","True","m_UV0","FLOAT2","0,0","In","","Inherit","False","True","m_UV1","FLOAT2","0,0","In","","Inherit","False","True","m_UV2","FLOAT2","0,0","In","","Inherit","False","True","m_UV3","FLOAT2","0,0","In","","Inherit","False","float2 switch UV Mode","True","False","0","","False","5","0","FLOAT","0","False","1","FLOAT2","0,0","False","2","FLOAT2","0,0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":133,"pos":[-8656,-96],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":134,"pos":[-5632,1328],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":135,"pos":[-8496,-176],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":136,"pos":[-8496,-16],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":137,"pos":[-5648,1072],"params":["Inherit","False","126.5998","125.3591","Normal Face","1","141","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":138,"pos":[-5504,1312],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":139,"pos":[-5856,1120],"params":["Inherit","False","Normal Face","-1","","72709","f4725843c667a994e8a7e4987db394b2","2,88,0,86,0","0","1","FLOAT3","30"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":140,"pos":[-8304,-176],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":141,"pos":[-5632,1120],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":142,"pos":[-5504,1200],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":143,"pos":[-8176,-176],"params":["Float","False","UV/_BaseMap_ST","-1","True","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":144,"pos":[-7072,-464],"params":["Inherit","False","143","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DotProductOpNode, AmplifyShaderEditor","id":145,"pos":[-5440,1120],"params":["Inherit","False","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":146,"pos":[-7376,-384],"params":["Inherit","True","Property","_BaseMap","Base Map","10","2","[SingleLineTexture]","[MainTexture]","Create","False","0","0","0","False","1","Space(15)","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":147,"pos":[-6800,-384],"params":["Inherit","True","Property","_TextureSample12","Texture Sample 0","22","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.AbsOpNode, AmplifyShaderEditor","id":148,"pos":[-5312,1120],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":149,"pos":[-6448,-384],"params":["Inherit","False","Alpha Split","-1","","72710","07dab7960105b86429ac8eebd729ed6d","0","1","2","COLOR","0,0,0,0","False","2","FLOAT3","0","FLOAT","6"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":150,"pos":[-5200,1120],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":151,"pos":[-6240,-256],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":152,"pos":[-5056,1120],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":153,"pos":[-6192,384],"params":["Inherit","False","123.2101","114.5652","Alpha","1","158","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":154,"pos":[-6240,368],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":155,"pos":[-4896,1120],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":156,"pos":[-4896,1200],"params":["Inherit","False","Constant","_Float15","Float 1","18","0","Create","True","0","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":157,"pos":[-5984,336],"params":["Inherit","False","675.3195","564.4232","Alpha Clip Remap","11","261","260","175","172","171","170","169","167","166","164","163","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":158,"pos":[-6176,416],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.StaticSwitch, AmplifyShaderEditor","id":159,"pos":[-4704,1120],"params":["Inherit","False","Property","_Keyword16","Keyword 0","16","0","Create","True","0","0","0","False","0","False","","0","0","0","False","UNITY_PASS_SHADOWCASTER","Toggle","2","Key0","Key1","Fetch","False","True","All","9","1","FLOAT","0","False","0","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","4","FLOAT","0","False","5","FLOAT","0","False","6","FLOAT","0","False","7","FLOAT","0","False","8","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":160,"pos":[-4512,1008],"params":["Inherit","False","Constant","_Constant3","Constant","15","0","Create","True","1","","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":161,"pos":[-4672,1232],"params":["Inherit","False","Property","_EnableClipGlancingAngle","Enable Clip Glancing Angle","7","1","[Toggle]","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":162,"pos":[-4176,960],"params":["Inherit","False","126.9434","132.6895","Glancing Angle","1","168","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":163,"pos":[-5840,496],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":164,"pos":[-5952,416],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":165,"pos":[-4336,1008],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":166,"pos":[-5824,416],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":167,"pos":[-5696,512],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":168,"pos":[-4160,1008],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":169,"pos":[-5952,544],"params":["Inherit","False","Property","_AlphaRemapMin","Alpha Remap Min","3","0","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":170,"pos":[-5952,624],"params":["Inherit","False","Property","_AlphaRemapMax","Alpha Remap Max","4","0","Create","False","0","0","0","False","0","False","Object","-1","","1","1","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TFHCRemapNode, AmplifyShaderEditor","id":171,"pos":[-5632,416],"params":["Inherit","False","5","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","3","FLOAT","0","False","4","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TFHCRemapNode, AmplifyShaderEditor","id":172,"pos":[-5632,592],"params":["Inherit","False","5","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","3","FLOAT","0","False","4","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":173,"pos":[-4000,1008],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":174,"pos":[-3776,320],"params":["Inherit","False","457.3438","491.9505","URP Alpha Cutoff Enable","5","290","184","181","180","177","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":175,"pos":[-5424,416],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":176,"pos":[-4000,512],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":177,"pos":[-3680,368],"params":["Inherit","False","133.5098","127.02","Alpha","1","179","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":178,"pos":[-3952,416],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":179,"pos":[-3664,416],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":180,"pos":[-3680,512],"params":["Inherit","False","Constant","_Float16","Float 3","14","0","Create","True","0","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":181,"pos":[-3680,592],"params":["Inherit","False","Property","_AlphaClip","Alpha Clipping","1","2","[HideInInspector]","[Toggle]","Create","False","0","0","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":182,"pos":[-2784,464],"params":["Inherit","False","133","139","Alpha","1","191","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":183,"pos":[-2784,992],"params":["Inherit","False","128","133.5","Alpha Clip","1","192","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":184,"pos":[-3472,512],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":185,"pos":[-3648,1040],"params":["Float","False","Property","_Cutoff","Threshold","2","1","[HideInInspector]","Create","False","0","0","0","False","0","False","Object","-1","","0.5","0.5","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":588,"pos":[-1136,240],"params":["Inherit","False","1641.283","1040.317","Baked GI","14","590","585","69","97","109","112","111","110","105","103","67","66","86","85","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":186,"pos":[-5584,2080],"params":["Inherit","False","821.8861","800.4044","Detail Map","11","565","530","365","364","362","361","359","358","357","198","197","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":187,"pos":[-5184,-3008],"params":["Inherit","False","2984.542","1198.971","Translucency","31","541","540","539","538","537","516","515","514","506","505","504","503","502","501","499","495","494","492","282","281","279","278","274","273","272","271","204","203","202","201","493","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":188,"pos":[-5184,-1760],"params":["Inherit","False","2991.272","847.1467","Transmission","27","547","546","545","544","543","542","513","512","491","490","489","486","485","484","483","482","480","284","283","280","277","276","275","208","207","206","205","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":189,"pos":[-5280,-480],"params":["Inherit","False","1553.581","713.8082","Specular Color from Metallic","20","548","517","350","323","321","320","319","318","317","316","315","313","312","311","309","308","307","211","210","209","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":190,"pos":[-3328,1184],"params":["Inherit","False","453.3634","492.8309","Use Shadow Threshold","5","560","355","353","291","214","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":191,"pos":[-2768,512],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":192,"pos":[-2768,1040],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":193,"pos":[512,-672],"params":["Inherit","False","234.6637","136.078","[HideInInspector]","1","529","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":194,"pos":[-7664,2560],"params":["Inherit","False","2000.022","510.2532","Detail","8","563","562","346","345","344","250","234","233","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":195,"pos":[-7696,5200],"params":["Inherit","False","1640.25","701.5707","Detail","15","578","577","454","453","452","451","450","446","445","444","238","237","236","224","223","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":196,"pos":[-3680,-432],"params":["Inherit","False","1487.807","572.7291","Detail Map","15","550","549","351","347","334","332","331","330","329","328","327","326","325","252","242","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":199,"pos":[-4720,2048],"params":["Inherit","False","1411.286","825.0394","Normal Mode Flip","13","569","568","567","566","508","369","367","366","258","257","256","255","254","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":212,"pos":[-6928,3808],"params":["Inherit","False","1445.97","364.6885","Smoothness (Specular Workflow)","9","573","572","507","377","376","375","374","287","286","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":213,"pos":[-4800,4912],"params":["Inherit","False","476.7998","232.2001","Specular Color from Metallic","2","447","443","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":215,"pos":[-4512,-3936],"params":["Inherit","False","2312.876","911.3281","Clear Coat URP","22","536","535","534","533","476","475","472","471","470","469","468","467","466","465","301","298","297","296","295","294","293","292","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":216,"pos":[-3488,-4976],"params":["Inherit","False","1282.057","1017.977","Refraction","9","532","531","478","477","474","473","304","303","302","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":217,"pos":[-9632,-560],"params":["Inherit","False","563.2039","242.336","Main Litght","2","510","509","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":85,"pos":[-1088,512],"params":["Inherit","False","703.506","350.7954","Static Lightmap (UV1) unity_LightmapST","5","96","94","93","92","89","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":86,"pos":[-1088,896],"params":["Inherit","False","704.4957","360.5587","Dynamic Lightmap (UV2) unity_DynamicLightmapST","5","95","91","90","88","87","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":197,"pos":[-5552,2240],"params":["Inherit","False","130.2314","137.3408","Normal A","1","356","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":198,"pos":[-5552,2704],"params":["Inherit","False","130.2314","137.3408","Normal B","1","363","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":200,"pos":[-2784,1328],"params":["Inherit","False","130.563","124.6169","Alpha Clip Shadow","1","352","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":201,"pos":[-3296,-2784],"params":["Inherit","False","128.7934","124.2392","MainLightColor","1","498","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":202,"pos":[-3296,-2656],"params":["Inherit","False","127.8384","126.966","BaseColor","1","497","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":203,"pos":[-3296,-2512],"params":["Inherit","False","133.7052","125.7826","Thickness Map","1","496","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":204,"pos":[-3696,-2128],"params":["Inherit","False","163.5051","131.1326","Translucency Color","1","500","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":205,"pos":[-3680,-1280],"params":["Inherit","False","154.2383","128.3659","Transmission Color","1","479","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":206,"pos":[-3520,-1440],"params":["Inherit","False","155.8384","126.966","Transmission Map","1","481","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":207,"pos":[-3328,-1696],"params":["Inherit","False","128.7934","124.2392","MainLightColor","1","487","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":208,"pos":[-3328,-1568],"params":["Inherit","False","127.8384","126.966","BaseColor","1","488","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":209,"pos":[-4576,-288],"params":["Inherit","False","122","126.45","Metallic","1","314","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":210,"pos":[-4576,-432],"params":["Inherit","False","122","126.45","BaseColor","1","322","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":211,"pos":[-4176,16],"params":["Inherit","False","122","126.45","Specular Color","1","310","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":214,"pos":[-3200,1232],"params":["Inherit","False","133.5098","127.02","Shadow Threshold","1","354","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":219,"pos":[-2608,512],"params":["Inherit","False","Output/Alpha","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":218,"pos":[-2608,1040],"params":["Inherit","False","Output/Alpha Clip Threshold","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":220,"pos":[-7616,2288],"params":["Inherit","False","228.5497","100","Normal Map","","0,0,0,1","_BumpMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":221,"pos":[-7648,4976],"params":["Inherit","False","245.6435","100","Specular Map","","0,0,0,1","_SpecGlossMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":222,"pos":[-6208,4784],"params":["Inherit","False","210.1299","100","Specular Color","","0,0,0,1","_SpecColor","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":225,"pos":[-5808,3280],"params":["Inherit","False","199.876","100","Metallic","","0,0,0,1","_Metallic","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":226,"pos":[-7632,6448],"params":["Inherit","False","224.9755","100","Emissive Color Map","","0,0,0,1","_EmissionMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":227,"pos":[-6896,6128],"params":["Inherit","False","221.4641","100","Emissive Color","","0,0,0,1","_EmissionColor","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":231,"pos":[-7616,3456],"params":["Inherit","False","229.7402","100","Metallic Map","","0,0,0,1","_MetallicGlossMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":232,"pos":[-7664,4416],"params":["Inherit","False","222.5732","100","Occlusion Map","","0,0,0,1","_OcclusionMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":235,"pos":[-5312,4496],"params":["Inherit","False","178.6","100","","","0,0,0,1","Saturate Occclusion to Prevent Nan in Unity","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":239,"pos":[-6272,2448],"params":["Inherit","False","259.2456","100","Normal Scale","","0,0,0,1","_BumpScale","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":240,"pos":[-6192,-576],"params":["Inherit","False","204.1271","100.606","[MainColor] Base Color","","0,0,0,1","_BaseColor","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":241,"pos":[-7616,-384],"params":["Inherit","False","222.1816","100","[MainTexture] Base Map","","0,0,0,1","_BaseMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":246,"pos":[-2128,-528],"params":["Inherit","False","287.8184","127.5884","Base Color","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":247,"pos":[-5136,6256],"params":["Inherit","False","286.918","140.7383","Emisssion","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":248,"pos":[-4128,4816],"params":["Inherit","False","264.3614","129.7891","Specular","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":249,"pos":[-5104,4288],"params":["Inherit","False","258.418","116.7383","Occlusion","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":251,"pos":[-5296,3296],"params":["Inherit","False","259.418","128.2383","Metallic","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":253,"pos":[-6320,6288],"params":["Inherit","False","226.633","100.6667","Emissive Intensity","","0,0,0,1","_EmissiveIntensity","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":285,"pos":[-5408,3728],"params":["Inherit","False","227.418","128.2383","Smoothness","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":288,"pos":[-5328,5152],"params":["Inherit","False","352.4026","175.9038","Specular Strength","","0,0,0,1","_SpecularStrength\n\nThe vast majority of non-metallic materials have a reflectance of 4 percent - which can be acheived by setting the range slider to 0.5. Setting the slider to 1 gives you a 4.8 percent reflectance and setting the slider to 0.01 gives you a reflectance of 3.4 percent.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":289,"pos":[-6016,4560],"params":["Inherit","False","252.7636","100","Occlusion Strength","","0,0,0,1","_OcclusionStrength","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":589,"pos":[512,-816],"params":["Inherit","False","258.4","128","Specular Workflow","","0,0,0,1","","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":223,"pos":[-7632,5392],"params":["Inherit","False","233.498","100","Detail Mask","","0,0,0,1","_DetailMask","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":224,"pos":[-7632,5680],"params":["Inherit","False","226.9365","100","Base Map","","0,0,0,1","_DetailAlbedoMap\n  (linearGrey)","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":228,"pos":[-8944,848],"params":["Inherit","False","204.5583","104.4932","Detail UVs","","0,0,0,1","_DetailAlbedoMap_ST","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":229,"pos":[-8944,1344],"params":["Inherit","False","195.2663","105.6001","Detail UVs","","0,0,0,1","_EmissionMap_ST","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":230,"pos":[-9520,1168],"params":["Inherit","False","161.1286","107.771","UV Set","","0,0,0,1","_UVEmissive","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":233,"pos":[-7616,2752],"params":["Inherit","False","221.9141","107.2385","Normal Map","","0,0,0,1","_DetailNormalMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":234,"pos":[-6272,2912],"params":["Inherit","False","253.6792","105.8333","Detail Normal Scale","","0,0,0,1","_DetailNormalMapScale","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":236,"pos":[-6480,5408],"params":["Inherit","False","225.3013","114.2447","_DetailMask","","0,0,0,1","The mask use the alpha channel of the selected texture. ","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":237,"pos":[-6800,5248],"params":["Inherit","False","230.7813","126.7198","UV _DetailMask","","0,0,0,1","The Tiling and Offset settings have no effect on the mask. Use this setting to scale the Base Map","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":238,"pos":[-6480,5760],"params":["Inherit","False","225.854","115.1665","_DetailAlbedoMap","","0,0,0,1","Unity blends this map with the Surface Base Map using the overlay mode","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":242,"pos":[-3376,16],"params":["Inherit","False","255","100","Detail Scale","","0,0,0,1","_DetailAlbedoMapScale","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":243,"pos":[-8944,96],"params":["Inherit","False","221.1643","103.8476","Main UVs","","0,0,0,1","_BaseMap_ST","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":244,"pos":[-9552,672],"params":["Inherit","False","161.9284","106.1709","UV Set","","0,0,0,1","_UVDetail","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":245,"pos":[-9536,-96],"params":["Inherit","False","158.7292","106.1709","UV Set","","0,0,0,1","_UVBase","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":250,"pos":[-6800,2608],"params":["Inherit","False","256.5811","126.8863","UV _DetailNormalMap","","0,0,0,1","The Tiling and Offset settings have no effect on the mask. Use this setting to scale the Base Map","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":252,"pos":[-2640,-80],"params":["Inherit","False","355.8364","122.1206","ENABLE DETAIL","","0,0,0,1","_DETAIL_MULX2\n\n#pragma shader_feature_local _ _DETAIL_MULX2\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":254,"pos":[-4640,2368],"params":["Inherit","False","330.7527","175.3431","","","0,0,0,1","Float(Flip, 0, Mirror, 1, None, 2)]\n_DoubleSidedConstantsFlip\n*Flip      = (-1, -1, -1)\n_DoubleSidedConstantsMirror\n*Mirror  = (1, 1, -1)\n_DoubleSidedConstantsNone\n*None   = (1, 1, 1) \n\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":255,"pos":[-4176,2096],"params":["Inherit","False","367.2838","147.6663","Normal Mode","","0,0,0,1","_DoubleSidedNormalMode\nEnum(Flip _Mirror _None)\n\nFor the 'Flip' mode, we should not modify the tangent and the bitangent which correspond to the surface derivatives","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":256,"pos":[-3616,2480],"params":["Inherit","False","262.3634","144.2666","Switch by Face Node","","0,0,0,1","The Switch by Face outputs relays one of its inputs according to if the rendered surface is facing the camera ( Front ) or facing away from the camera ( Back ).","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":257,"pos":[-3952,2528],"params":["Inherit","False","307.5","237","_NormalMode float3 switch ","","0,0,0,1","switch (m_switch) {\n\tcase 0:\n\t\treturn m_Flip;\n\tcase 1:\n\t\treturn m_Mirror;\n\tdefault:\n\tcase 2:\n\t\treturn m_None;\n}","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":258,"pos":[-4432,2208],"params":["Inherit","False","234.5","100","Normal Mode","","0,0,0,1","_DoubleSidedNormalMode","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":262,"pos":[-2784,864],"params":["Inherit","False","267.918","112.5717","Alpha Clip Threshold","","0,0,0,1","Fragments with an alpha below this value are discarded. Expected range 0 - 1.\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":267,"pos":[-3648,928],"params":["Inherit","False","355.7114","100","[HideInInspector]  Threshold","","1,0.682353,0,1","_Cutoff(\"Alpha Cutoff\", Range(0.0, 1.0)) = 0.5\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":268,"pos":[-2784,624],"params":["Inherit","False","261.5388","123.116","Alpha","","0,0,0,1","Defines material's alpha value. Used for transparency and/or alpha clip. Expected range 0 - 1.\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":269,"pos":[-3648,1360],"params":["Inherit","False","263.8592","154.4252","Shadow Threshold","","0,0,0,1","_AlphaCutoffShadow","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":270,"pos":[-2784,1168],"params":["Inherit","False","295.0291","136.9895","Alpha Clip Threshold Shadow","","0,0,0,1","this property will show in the \"Surface Options\" of template works with Opaue also when a texture has alpha channel","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":271,"pos":[-3664,-1952],"params":["Inherit","False","254.0856","100","Translucency Ambient","","0,0,0,1","_TranslucencyAmbient","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":272,"pos":[-3424,-2288],"params":["Inherit","False","248.2048","100","Translucency Strength","","0,0,0,1","_TranslucencyStrength","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":273,"pos":[-4896,-2736],"params":["Inherit","False","734.628","146.8739","","","0,0,0,1","Features brought from the BIRP version of the ASE's Standard Model.\n\nboth defintions from the ASE's Wiki site Manual for these features.\n\nLink:https://wiki.amplify.pt/index.php?title=Unity_Products:Amplify_Shader_Editor/Manual","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":274,"pos":[-2656,-2928],"params":["Inherit","False","384.24","162.0362","Translucency","","0,0,0,1","The Translucency input allows you to approximate SSS (Sub-Surface Scattering) effects in a simple and optimized manner by controlling the light-normal angle falloff offset. It is usually used for skin effects but flexible enough for other uses.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":275,"pos":[-2816,-1520],"params":["Inherit","False","378.4587","162.0362","Transmission","","0,0,0,1","The Transmission is a highly optimized way of approximating light scattering. In other words, it defines how much light passes through a surface when lit from behind, which is ideal for less detailed assets such as leaves, cloth, or even wax objects.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":276,"pos":[-4864,-1680],"params":["Inherit","False","734.5953","154.7303","","","0,0,0,1","Features brought from the BIRP version of the ASE's Standard Model.\n\nboth defintions from the ASE's Wiki site Manual for these features.\n\nLink:https://wiki.amplify.pt/index.php?title=Unity_Products:Amplify_Shader_Editor/Manual","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":277,"pos":[-5120,-1392],"params":["Inherit","False","190.9335","104.6667","Transmission Map","","0,0,0,1","_TransmissionMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":278,"pos":[-5120,-2464],"params":["Inherit","False","197.2666","100.7334","Translucency Map","","0,0,0,1","_TranslucencyMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":279,"pos":[-4000,-2304],"params":["Inherit","False","208.5335","100","Translucency Feather","","0,0,0,1","_TranslucencyFeather","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":280,"pos":[-4224,-1216],"params":["Inherit","False","257.3333","100","Transmission Feather","","0,0,0,1","_TransmissionFeather","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":281,"pos":[-4192,-2080],"params":["Inherit","False","228.6667","106.6667","Translucency Color","","0,0,0,1","_TranslucencyColor","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":282,"pos":[-2912,-2576],"params":["Inherit","False","230","100","ENABLE TRANSLUCENCY","","0,0,0,1","_TranslucencyMapEnable","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":283,"pos":[-3120,-1376],"params":["Inherit","False","230","100","ENABLE TRANSMISSION","","0,0,0,1","_TransmissionMapEnable","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":284,"pos":[-3408,-1136],"params":["Inherit","False","226","100","Transmission Strength","","0,0,0,1","_TransmissionStrength","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":286,"pos":[-6880,3888],"params":["Inherit","False","257.6035","211.2","Smoothness texture channel","","0,0,0,1","_Smoothnesstexturechannel\n\nSpecular Alpha,0,Albedo Alpha,1\n\nAlpha_SpecGlossMap\nAlpha_BaseColor","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":287,"pos":[-6112,4032],"params":["Inherit","False","150","100","Smoothness","","0,0,0,1","_Glossiness","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":292,"pos":[-3440,-3248],"params":["Inherit","False","513.9992","164.428","","","0,0,0,1","Adds an extra Material layer which simulates a transparent and thin coating on top of the base Material.\n\nPerformance impact: \nRendering Clear Coat has roughly twice the cost of rendering a base material, because the lighting is evaluated once per layer.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":293,"pos":[-2624,-3824],"params":["Inherit","False","287.7215","128.7265","Coat Mask","","0.05660379,0.05660379,0.05660379,1","This property defines the intensity of the effect: 0 - no effect, 1 - maximum effect. Setting the Mask value to 0 does not disable the feature.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":294,"pos":[-2608,-3536],"params":["Inherit","False","283.4784","128.5125","Coat Smoothness (URP Only)","","0,0,0,1","This property defines the spread of highlights on the surface. 0 gives wide, rough highlights. 1 gives sharp, glasslike highlights.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":295,"pos":[-3888,-3296],"params":["Inherit","False","227.7289","100","Clear Coat Smoothness","","0,0,0,1","_ClearCoatSmoothness","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":296,"pos":[-3344,-3504],"params":["Inherit","False","206.9745","100","Clear Coat Mask","","0,0,0,1","_ClearCoatMask\n\n\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":297,"pos":[-3312,-3792],"params":["Inherit","False","200.9919","100","ENABLE COAT MASK","","0,0,0,1","_ClearCoat\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":298,"pos":[-2832,-3552],"params":["Inherit","False","158.8581","122.2543","","","0,0,0,1","Ensure that surfaceData.coatMask is 0 if the feature is not enabled","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":299,"pos":[-9520,1552],"params":["Inherit","False","157.9132","100","UV Mode","","0,0,0,1","_UVClearCoat","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":300,"pos":[-8944,1744],"params":["Inherit","False","195.8166","100.8008","Clear Coat UVs","","0,0,0,1","_ClearCoatMap_ST","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":301,"pos":[-4480,-3712],"params":["Inherit","False","259.0678","149.1019","Clear Coat Map","","0,0,0,1","_ClearCoatMap\n\nReturns clear coat parameters\n.x/.r == mask\n.y/.g == smoothness\n\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":302,"pos":[-3344,-4288],"params":["Inherit","False","213.0498","131.5","Transmittance Color","","0,0,0,1","_TransmittanceColor\n\nRefractive Materials can colorize light that passes through them","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":303,"pos":[-3344,-4912],"params":["Inherit","False","462.4864","290.6404","Index of Refraction","","0.06603771,0.06603771,0.06603771,1","_Ior\n\nSet the index of refraction for this Material. Different real-world materials have different indices of refraction. For example, water has an index of refraction of 1.33.\n\n1.00 = Air\n1.33 = Water \n1.31  = Ice\n1.52  = Glass\n1.49 = Plastic Plexiglass\n1.59 = Plastic Polystyrene\n2.41 = Diamond\n1.77 = Sapphire","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":304,"pos":[-2640,-4416],"params":["Inherit","False","287.2014","102.7213","Refracted Color","","0,0,0,1","_RefractionTransmittanceColor\n\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":592,"pos":[-3280,624],"params":["Inherit","False","462.1143","191.4494","ASE v1.9.9.10 and higher UnityEditor.ShaderGraphUnlitGUI","","1,0,0,1","Properties used in templates so we set Variable Mode = Create \n\n_AlphaClip\n_Cutoff\n\n_UseShadowThreshold\n_AlphaCutoffShadow\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":259,"pos":[-4672,1312],"params":["Inherit","False","236.0348","100","Enable Clip Glancing Angle","","0,0,0,1","_EnableClipGlancingAngle\n\nToggle","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":260,"pos":[-5952,704],"params":["Inherit","False","201.3819","121.4258","Alpha Remap","","0,0,0,1","_AlphaRemapMin\n_AlphaRemapMax","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":261,"pos":[-5632,768],"params":["Inherit","False","224.734","100","","","0,0,0,1","Controls a remap for the alpha channel in base color","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":263,"pos":[-5440,1216],"params":["Inherit","False","245.1846","142.9977","","","0,0,0,1","The result of this dot product is white when the faces are pointed toward the camera, and black when they're pointed away.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":264,"pos":[-5856,1008],"params":["Inherit","False","166.6361","100","Normal Face","","0,0,0,1","World Space\nSafe Normalize = Off","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":265,"pos":[-5856,1216],"params":["Inherit","False","158.0075","100","View Direction","","0,0,0,1","World Space","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":266,"pos":[-4832,1008],"params":["Inherit","False","283.651","102.3999","UNITY_PASS_SHADOWCASTER","","0.009433985,0.009433985,0.009433985,1","Set to False so shadows do not get included in clip for glancing angles","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":290,"pos":[-3712,672],"params":["Inherit","False","346.0405","113.2595","[HideInInspector] [ToggleUI] Alpha Clipping","","1,0.682353,0,1","[ToggleUI] _AlphaClip(\"__clip\", Float) = 0.0","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":291,"pos":[-3296,1536],"params":["Inherit","False","410.7847","119.7227","[ToggleUI] Use Shadow Threshold","","0,0,0,1","_UseShadowThreshold\n","0","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":306,"pos":[-7088,-240],"params":["Inherit","False","SamplerState/MainTex","-1","True","1","0","SAMPLERSTATE","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":307,"pos":[-4432,-32],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":308,"pos":[-4416,48],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":309,"pos":[-4432,96],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":310,"pos":[-4160,64],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":311,"pos":[-4432,-176],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":312,"pos":[-4432,-176],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":313,"pos":[-4416,-304],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":314,"pos":[-4560,-240],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":315,"pos":[-4592,64],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","FLOAT4","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":316,"pos":[-4368,-32],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":317,"pos":[-4208,-128],"params":["Inherit","False","2","0","FLOAT","0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":318,"pos":[-4592,-128],"params":["Inherit","False","FLOAT","3","1","2","3","1","0","FLOAT4","0,0,0,0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":319,"pos":[-4368,64],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":320,"pos":[-5232,48],"params":["Inherit","False","Constant","_Vector10","Vector 0","0","0","Create","True","0","0","0","False","0","False","Object","-1","","0.2209163,0.2209163,0.2209163,0.7790837","0,0,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":321,"pos":[-4016,64],"params":["Inherit","False","Specular Color from Metallic","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":322,"pos":[-4560,-384],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.StaticSwitch, AmplifyShaderEditor","id":323,"pos":[-4944,-128],"params":["Float","False","Property","_UNITY_COLORSPACE_GAMMA1","UNITY_COLORSPACE_GAMMA","0","0","Create","True","0","0","0","False","0","False","","0","0","0","False","UNITY_COLORSPACE_GAMMA","Toggle","2","Key0","Key1","Fetch","False","True","All","9","1","FLOAT4","0,0,0,0","False","0","FLOAT4","0,0,0,0","False","2","FLOAT4","0,0,0,0","False","3","FLOAT4","0,0,0,0","False","4","FLOAT4","0,0,0,0","False","5","FLOAT4","0,0,0,0","False","6","FLOAT4","0,0,0,0","False","7","FLOAT4","0,0,0,0","False","8","FLOAT4","0,0,0,0","False","1","FLOAT4","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":325,"pos":[-2768,-384],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":326,"pos":[-3056,-240],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":327,"pos":[-3424,-160],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":328,"pos":[-3248,-176],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":329,"pos":[-2608,-256],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":330,"pos":[-2832,-240],"params":["Inherit","False","Lerp White To","-1","","72711","047d7c189c36a62438973bad9d37b1c2","0","2","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":331,"pos":[-3472,-240],"params":["Inherit","False","454","DetailMap","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":334,"pos":[-2416,-160],"params":["Inherit","False","ENABLE DETAIL","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":335,"pos":[-6800,2288],"params":["Inherit","True","Property","_TextureSample10","Texture Sample 1","21","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.UnpackScaleNormalNode, AmplifyShaderEditor","id":336,"pos":[-5936,2288],"params":["Inherit","False","Tangent","2","0","FLOAT4","0,0,0,0","False","1","FLOAT","1","False","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":337,"pos":[-7072,2224],"params":["Inherit","False","143","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":338,"pos":[-5504,3440],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":339,"pos":[-6768,3456],"params":["Inherit","True","Property","_TextureSample13","Texture Sample 4","22","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":340,"pos":[-6448,3456],"params":["Inherit","False","Alpha Split","-1","","72712","07dab7960105b86429ac8eebd729ed6d","0","1","2","COLOR","0,0,0,0","False","2","FLOAT3","0","FLOAT","6"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":341,"pos":[-7024,3392],"params":["Inherit","False","143","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":342,"pos":[-7056,3552],"params":["Inherit","False","306","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":343,"pos":[-7104,2416],"params":["Inherit","False","SamplerState/BumpMap","-1","True","1","0","SAMPLERSTATE","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":344,"pos":[-6800,2752],"params":["Inherit","True","Property","_TextureSample14","Texture Sample 1","21","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.UnpackScaleNormalNode, AmplifyShaderEditor","id":345,"pos":[-5936,2752],"params":["Inherit","False","Tangent","2","0","FLOAT4","0,0,0,0","False","1","FLOAT","1","False","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":346,"pos":[-7120,2688],"params":["Inherit","False","419","UV/_DetailAlbedoMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.ColorSpaceDouble, AmplifyShaderEditor","id":347,"pos":[-3632,-160],"params":["Inherit","False","0","5","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":348,"pos":[-6192,-288],"params":["Inherit","False","Alpha_BaseColor","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":349,"pos":[-6224,3536],"params":["Inherit","False","Alpha_MetallicGlossMap","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":350,"pos":[-4016,-384],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":351,"pos":[-2400,-384],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":352,"pos":[-2768,1376],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":353,"pos":[-3024,1376],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":354,"pos":[-3184,1280],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":355,"pos":[-3200,1376],"params":["Inherit","False","Constant","_Float17","Float 3","14","0","Create","True","0","0","0","False","0","False","Object","-1","","0.01","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":356,"pos":[-5536,2288],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":357,"pos":[-5120,2368],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SummedBlendNode, AmplifyShaderEditor","id":359,"pos":[-5344,2368],"params":["Inherit","False","5","0","FLOAT2","0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT3","0,0,0","False","3","FLOAT","0","False","4","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":361,"pos":[-5280,2288],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":362,"pos":[-5408,2480],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":363,"pos":[-5536,2752],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":364,"pos":[-5408,2752],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":365,"pos":[-4928,2288],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":366,"pos":[-3840,2288],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":367,"pos":[-3696,2384],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwitchByFaceNode, AmplifyShaderEditor","id":369,"pos":[-3520,2288],"params":["Inherit","False","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":370,"pos":[-5584,-512],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":371,"pos":[-5744,-576],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":372,"pos":[-5584,-368],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":373,"pos":[-5520,-384],"params":["Inherit","False","3","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":374,"pos":[-6288,3872],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":375,"pos":[-6544,3952],"params":["Inherit","False","348","Alpha_BaseColor","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":376,"pos":[-5824,3872],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SaturateNode, AmplifyShaderEditor","id":377,"pos":[-5648,3872],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":378,"pos":[-5424,3872],"params":["Inherit","False","Output/Smoothness","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":379,"pos":[-5296,3440],"params":["Inherit","False","Output/Metallic","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":380,"pos":[-3280,2288],"params":["Inherit","False","Output/Normal","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":381,"pos":[-2608,1376],"params":["Inherit","False","Output/Alpha Clip Threshold Shadow","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":382,"pos":[-2128,-384],"params":["Inherit","False","Output/Base Color","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":383,"pos":[-9344,112],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":384,"pos":[-9344,112],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":385,"pos":[-9344,240],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":386,"pos":[-9344,240],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":387,"pos":[-9344,368],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":388,"pos":[-9344,368],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":389,"pos":[-9344,496],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":390,"pos":[-9344,496],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":391,"pos":[-9344,704],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":392,"pos":[-9344,672],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":393,"pos":[-9344,656],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":394,"pos":[-9344,592],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":395,"pos":[-9344,1184],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":396,"pos":[-9344,1152],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":397,"pos":[-9344,1120],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":398,"pos":[-9344,1088],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":399,"pos":[-9296,64],"params":["Inherit","False","UV/Texcoord0","-1","True","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.CustomExpressionNode, AmplifyShaderEditor","id":400,"pos":[-9296,592],"params":["Inherit","False","switch (m_switch) {\ndefault:\ncase 0:\nreturn m_UV0;\ncase 1:\nreturn m_UV1;\ncase 2:\nreturn m_UV2;\ncase 3:\nreturn m_UV3;\n}","2","Create","5","True","m_switch","FLOAT","0","In","","Inherit","False","True","m_UV0","FLOAT2","0,0","In","","Inherit","False","True","m_UV1","FLOAT2","0,0","In","","Inherit","False","True","m_UV2","FLOAT2","0,0","In","","Inherit","False","True","m_UV3","FLOAT2","0,0","In","","Inherit","False","float2 switch UV Mode","True","False","0","","False","5","0","FLOAT","0","False","1","FLOAT2","0,0","False","2","FLOAT2","0,0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.CustomExpressionNode, AmplifyShaderEditor","id":401,"pos":[-9280,1088],"params":["Inherit","False","switch (m_switch) {\ndefault:\ncase 0:\nreturn m_UV0;\ncase 1:\nreturn m_UV1;\ncase 2:\nreturn m_UV2;\ncase 3:\nreturn m_UV3;\n}","2","Create","5","True","m_switch","FLOAT","0","In","","Inherit","False","True","m_UV0","FLOAT2","0,0","In","","Inherit","False","True","m_UV1","FLOAT2","0,0","In","","Inherit","False","True","m_UV2","FLOAT2","0,0","In","","Inherit","False","True","m_UV3","FLOAT2","0,0","In","","Inherit","False","float2 switch UV Mode","True","False","0","","False","5","0","FLOAT","0","False","1","FLOAT2","0,0","False","2","FLOAT2","0,0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":402,"pos":[-9344,112],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":403,"pos":[-9344,240],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":404,"pos":[-9344,368],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":405,"pos":[-9344,496],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":406,"pos":[-9344,1552],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":407,"pos":[-9344,1536],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":408,"pos":[-9344,1520],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":409,"pos":[-9344,1504],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.CustomExpressionNode, AmplifyShaderEditor","id":410,"pos":[-9280,1472],"params":["Inherit","False","switch (m_switch) {\ndefault:\ncase 0:\nreturn m_UV0;\ncase 1:\nreturn m_UV1;\ncase 2:\nreturn m_UV2;\ncase 3:\nreturn m_UV3;\n}","2","Create","5","True","m_switch","FLOAT","0","In","","Inherit","False","True","m_UV0","FLOAT2","0,0","In","","Inherit","False","True","m_UV1","FLOAT2","0,0","In","","Inherit","False","True","m_UV2","FLOAT2","0,0","In","","Inherit","False","True","m_UV3","FLOAT2","0,0","In","","Inherit","False","float2 switch UV Mode","True","False","0","","False","5","0","FLOAT","0","False","1","FLOAT2","0,0","False","2","FLOAT2","0,0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":411,"pos":[-8640,1168],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":412,"pos":[-8480,1088],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":413,"pos":[-8304,1088],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":414,"pos":[-8480,1232],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":415,"pos":[-8480,592],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":416,"pos":[-8304,592],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":417,"pos":[-8656,688],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":418,"pos":[-8496,736],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":419,"pos":[-8176,592],"params":["Float","False","UV/_DetailAlbedoMap_ST","-1","True","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":420,"pos":[-8480,1472],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":421,"pos":[-8640,1552],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":422,"pos":[-8480,1632],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":423,"pos":[-8304,1472],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":424,"pos":[-8176,1088],"params":["Float","False","UV/_EmissionMap_ST","-1","True","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":425,"pos":[-6800,4416],"params":["Inherit","True","Property","_TextureSample15","Texture Sample 4","22","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":426,"pos":[-6480,4416],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":427,"pos":[-7056,4320],"params":["Inherit","False","143","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":428,"pos":[-7072,4512],"params":["Inherit","False","306","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.ScaleAndOffsetNode, AmplifyShaderEditor","id":429,"pos":[-5552,4416],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT","1","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":430,"pos":[-5712,4544],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SaturateNode, AmplifyShaderEditor","id":431,"pos":[-5264,4416],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":432,"pos":[-5104,4416],"params":["Inherit","False","Output/Occlusion","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":433,"pos":[-6800,4976],"params":["Inherit","True","Property","_TextureSample16","Texture Sample 2","21","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":434,"pos":[-5584,4944],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":435,"pos":[-5584,4848],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":436,"pos":[-5744,4784],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":437,"pos":[-7056,4880],"params":["Inherit","False","143","UV/_BaseMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":438,"pos":[-6480,4976],"params":["Inherit","False","Alpha Split","-1","","72715","07dab7960105b86429ac8eebd729ed6d","0","1","2","COLOR","0,0,0,0","False","2","FLOAT3","0","FLOAT","6"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":439,"pos":[-5520,4960],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":440,"pos":[-6256,5072],"params":["Inherit","False","Alpha_SpecGlossMap","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":441,"pos":[-5008,4960],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":442,"pos":[-7104,5088],"params":["Inherit","False","306","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":443,"pos":[-4752,5056],"params":["Inherit","False","321","Specular Color from Metallic","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":444,"pos":[-6800,5392],"params":["Inherit","True","Property","_TextureSample17","Texture Sample 3","21","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":445,"pos":[-7104,5344],"params":["Inherit","False","419","UV/_DetailAlbedoMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":446,"pos":[-6480,5552],"params":["Inherit","False","DetailMask_A","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":447,"pos":[-4448,4960],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SaturateNode, AmplifyShaderEditor","id":448,"pos":[-4288,4960],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":449,"pos":[-4128,4960],"params":["Inherit","False","Output/Specular","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":450,"pos":[-6800,5680],"params":["Inherit","True","Property","_TextureSample18","Texture Sample 4","22","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":451,"pos":[-7120,5616],"params":["Inherit","False","419","UV/_DetailAlbedoMap_ST","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":452,"pos":[-7088,5760],"params":["Inherit","False","306","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":453,"pos":[-6480,5680],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":454,"pos":[-6320,5680],"params":["Inherit","False","DetailMap","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":455,"pos":[-6800,6448],"params":["Inherit","True","Property","_TextureSample19","Texture Sample 5","24","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":456,"pos":[-6512,6448],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":457,"pos":[-5904,6432],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":458,"pos":[-5840,6448],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":459,"pos":[-5312,6432],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":460,"pos":[-7072,6384],"params":["Inherit","False","424","UV/_EmissionMap_ST","1","0","OBJECT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":461,"pos":[-6064,6128],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":462,"pos":[-5904,6208],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":463,"pos":[-6416,6128],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":464,"pos":[-5136,6432],"params":["Inherit","False","Output/Emisssion","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":465,"pos":[-3616,-3376],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":466,"pos":[-3568,-3360],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":467,"pos":[-4224,-3792],"params":["Inherit","False","511","UV/_ClearCoatMap_ST","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":468,"pos":[-2832,-3680],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":469,"pos":[-2832,-3392],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":470,"pos":[-3088,-3664],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":471,"pos":[-3904,-3712],"params":["Inherit","True","Property","_TextureSample21","Texture Sample 0","9","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":472,"pos":[-3616,-3568],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":473,"pos":[-2752,-4592],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":474,"pos":[-2800,-4288],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":475,"pos":[-2624,-3392],"params":["Inherit","False","Output/Coat Smoothness","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":476,"pos":[-2608,-3680],"params":["Inherit","False","Output/Coat Mask","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":477,"pos":[-2576,-4288],"params":["Inherit","False","Output/Refracted Color","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":478,"pos":[-2576,-4592],"params":["Inherit","False","Output/Refracion Index","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":479,"pos":[-3648,-1232],"params":["Inherit","False","1","0","COLOR","0,0,0,0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":480,"pos":[-3488,-1232],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":481,"pos":[-3488,-1392],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":482,"pos":[-3312,-1392],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleDivideOpNode, AmplifyShaderEditor","id":483,"pos":[-3904,-1392],"params":["Inherit","False","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":484,"pos":[-4240,-1392],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":485,"pos":[-3088,-1648],"params":["Inherit","False","4","4","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT3","0,0,0","False","3","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":486,"pos":[-2816,-1648],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":487,"pos":[-3312,-1648],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":488,"pos":[-3312,-1520],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":489,"pos":[-3552,-1648],"params":["Inherit","False","510","MainLight/Color","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":490,"pos":[-2640,-1648],"params":["Inherit","False","Output/Transmission","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleDivideOpNode, AmplifyShaderEditor","id":492,"pos":[-3744,-2464],"params":["Inherit","False","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":494,"pos":[-4192,-2464],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":495,"pos":[-4896,-2560],"params":["Inherit","False","143","UV/_BaseMap_ST","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":496,"pos":[-3280,-2464],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":497,"pos":[-3280,-2608],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":498,"pos":[-3280,-2736],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":499,"pos":[-3072,-2736],"params":["Inherit","False","5","5","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT3","0,0,0","False","3","FLOAT3","0,0,0","False","4","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":500,"pos":[-3664,-2080],"params":["Inherit","False","1","0","COLOR","0,0,0,0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":501,"pos":[-3120,-2576],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":502,"pos":[-3120,-2096],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":503,"pos":[-3280,-2080],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SaturateNode, AmplifyShaderEditor","id":504,"pos":[-3456,-2080],"params":["Inherit","False","1","0","COLOR","0,0,0,0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":505,"pos":[-2640,-2736],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":506,"pos":[-2496,-2736],"params":["Inherit","False","Output/Translucency","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":507,"pos":[-6576,3872],"params":["Inherit","False","440","Alpha_SpecGlossMap","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CustomExpressionNode, AmplifyShaderEditor","id":508,"pos":[-3952,2384],"params":["Inherit","False","switch (m_switch) {\n\tcase 0:\n\t\treturn m_Flip;\n\tcase 1:\n\t\treturn m_Mirror;\n\tdefault:\n\tcase 2:\n\t\treturn m_None;\n}","3","Create","4","True","m_switch","FLOAT","0","In","","Inherit","False","True","m_Flip","FLOAT3","0,0,0","In","","Inherit","False","True","m_Mirror","FLOAT3","0,0,0","In","","Inherit","False","True","m_None","FLOAT3","0,0,0","In","","Inherit","False","_NormalMode float3 switch ","False","False","0","","False","4","0","FLOAT","0","False","1","FLOAT3","0,0,0","False","2","FLOAT3","0,0,0","False","3","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.MainLight, AmplifyShaderEditor","id":509,"pos":[-9584,-512],"params":["Inherit","False","0","5","FLOAT3","0","FLOAT3","1","FLOAT3","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":510,"pos":[-9328,-432],"params":["Inherit","False","MainLight/Color","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":511,"pos":[-8176,1472],"params":["Float","False","UV/_ClearCoatMap_ST","-1","True","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":512,"pos":[-4912,-1200],"params":["Inherit","False","306","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":513,"pos":[-4896,-1488],"params":["Inherit","False","143","UV/_BaseMap_ST","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":514,"pos":[-4928,-2272],"params":["Inherit","False","306","SamplerState/MainTex","1","0","OBJECT","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":516,"pos":[-3552,-2736],"params":["Inherit","False","510","MainLight/Color","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":517,"pos":[-4800,-240],"params":["Inherit","False","379","Output/Metallic","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":530,"pos":[-5376,2496],"params":["Inherit","False","446","DetailMask_A","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":531,"pos":[-3104,-4592],"params":["Half","False","Property","_Ior","Index of Refraction","39","0","Create","False","0","0","0","False","0","False","Object","-1","","0.01","0","0","2.5","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":532,"pos":[-3088,-4288],"params":["Half","False","Property","_TransmittanceColor","Transmittance Color","38","1","[HDR]","Create","False","0","0","0","False","2","Space(15)","Header(REFRACTION)","False","Object","-1","","0.8235294,0.8235294,0.8235294,0","0,0,0,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":533,"pos":[-4208,-3712],"params":["Inherit","True","Property","_ClearCoatMap","Clear Coat Map","41","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":534,"pos":[-3888,-3376],"params":["Inherit","False","Property","_ClearCoatSmoothness","Clear Coat Smoothness","45","0","Create","False","0","0","0","False","0","False","Object","-1","","0.95","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":535,"pos":[-3392,-3584],"params":["Inherit","False","Property","_ClearCoatMask","Clear Coat Mask","44","0","Create","False","0","0","0","False","0","False","Object","-1","","0.75","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":536,"pos":[-3088,-3792],"params":["Float","False","Property","_ClearCoat","ENABLE COAT MASK","40","1","[Toggle]","Create","False","0","6","Default","0","Layer 2","1","Layer 3","2","Layer 4","3","Layer 5","4","Layer 6","5","0","False","2","Space(15)","Header(COAT MASK)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":537,"pos":[-2912,-2656],"params":["Inherit","False","Property","_TranslucencyMapEnable","ENABLE TRANSLUCENCY","51","1","[Toggle]","Create","False","0","0","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":538,"pos":[-3424,-2368],"params":["Inherit","False","Property","_TranslucencyStrength","Translucency Strength","54","0","Create","False","0","0","0","False","0","False","Object","-1","","0.5","0","0","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":539,"pos":[-4048,-2384],"params":["Inherit","False","Property","_TranslucencyFeather","Translucency Feather","55","0","Create","False","0","0","0","False","0","False","Object","-1","","0.75","0","0.25","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":540,"pos":[-4896,-2464],"params":["Inherit","True","Property","_TranslucencyMap","Translucency Map","52","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":541,"pos":[-3936,-2080],"params":["Inherit","False","Property","_TranslucencyColor","Translucency Color","53","1","[HDR]","Create","False","0","0","0","False","0","False","Object","-1","","0.35,0.35,0.35,1","0,0,0,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":542,"pos":[-4896,-1408],"params":["Inherit","True","Property","_TransmissionMap","Transmission Map","47","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":543,"pos":[-4576,-1392],"params":["Inherit","True","Property","_TextureSample24","Texture Sample 0","36","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":544,"pos":[-4224,-1296],"params":["Inherit","False","Property","_TransmissionFeather","Transmission Feather","50","0","Create","False","0","0","0","False","0","False","Object","-1","","0.5","0","0.25","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":545,"pos":[-3904,-1232],"params":["Inherit","False","Property","_TransmissionColor","Transmission Color","48","1","[HDR]","Create","False","0","0","0","False","0","False","Object","-1","","0.5,0.5,0.5,1","0,0,0,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":546,"pos":[-3408,-1024],"params":["Inherit","False","Property","_TransmissionStrength","Transmission Strength","49","0","Create","False","0","0","0","False","0","False","Object","-1","","0.15","1","0","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":547,"pos":[-3120,-1456],"params":["Inherit","False","Property","_TransmissionMapEnable","ENABLE TRANSMISSION","46","1","[Toggle]","Create","False","0","0","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":548,"pos":[-5232,-128],"params":["Inherit","False","Constant","_dielectricF1","dielectricF0","0","0","Create","True","0","0","0","False","0","False","Object","-1","","0.04,0.04,0.04,0.96","0,0,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":549,"pos":[-2640,-160],"params":["Inherit","False","Property","_DETAIL_MULX2","ENABLE DETAIL","25","1","[Toggle]","Create","False","0","0","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":550,"pos":[-3376,-64],"params":["Float","False","Property","_DetailAlbedoMapScale","Detail Scale","30","0","Create","False","0","0","0","False","0","False","Object","-1","","0.25","0","0","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":551,"pos":[-5840,-304],"params":["Half","False","Property","_Brightness","Brightness","9","0","Create","False","1","","0","0","False","0","False","Object","-1","","1","1.12","0","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":552,"pos":[-5968,-576],"params":["Float","False","Property","_BaseColor","Base Color","8","1","[MainColor]","Create","False","0","0","0","False","1","Space(15)","False","Object","-1","","1,1,1,1","0,0,0,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":553,"pos":[-8944,672],"params":["Inherit","False","Property","_DetailAlbedoMap_ST","Detail UVs","29","0","Create","False","0","0","0","False","0","False","Object","-1","","1,1,0,0","0,0,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":554,"pos":[-9520,592],"params":["Inherit","False","Property","_UVDetail","UV Set","28","1","[Enum]","Create","False","0","4","UV0","0","UV1","1","UV2","2","UV3","3","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":555,"pos":[-9488,1088],"params":["Inherit","False","Property","_UVEmissive","UV Set","35","1","[Enum]","Create","False","0","4","UV0","0","UV1","1","UV2","2","UV3","3","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":556,"pos":[-8944,1168],"params":["Inherit","False","Property","_EmissionMap_ST","Emissive UVs","36","0","Create","False","0","0","0","False","0","False","Object","-1","","1,1,0,0","0,0,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":557,"pos":[-9488,1472],"params":["Half","False","Property","_UVClearCoat","UV Set","42","1","[Enum]","Create","False","0","4","UV0","0","UV1","1","UV2","2","UV3","3","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":558,"pos":[-8944,1568],"params":["Inherit","False","Property","_ClearCoatMap_ST","Clear Coat UVs","43","0","Create","False","0","0","0","False","1","LS_DrawerTextureScaleOffset","False","Object","-1","","1,1,0,0","0,0,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":559,"pos":[-3648,1280],"params":["Inherit","False","Property","_AlphaCutoffShadow","Shadow Threshold","6","0","Create","False","0","0","0","False","0","False","Object","-1","","0.01","0.851","0.01","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":560,"pos":[-3296,1456],"params":["Inherit","False","Property","_UseShadowThreshold","Use Shadow Threshold","5","1","[Toggle]","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":561,"pos":[-7360,2288],"params":["Inherit","True","Property","_BumpMap","Normal Map","23","2","[Normal]","[SingleLineTexture]","Create","False","1","","0","0","False","0","False","","None","None","False","bump","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":562,"pos":[-7360,2752],"params":["Inherit","True","Property","_DetailNormalMap","Normal Map","31","2","[Normal]","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","bump","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":563,"pos":[-6272,2832],"params":["Float","False","Property","_DetailNormalMapScale","Normal Scale","32","0","Create","False","0","0","0","False","0","False","Object","-1","","1","0","0","2","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":564,"pos":[-6176,2368],"params":["Float","False","Property","_BumpScale","Normal Scale","24","0","Create","False","0","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.Vector2Node, AmplifyShaderEditor","id":565,"pos":[-5552,2128],"params":["Inherit","False","Constant","_Weight1","Weight","74","0","Create","True","0","0","0","False","0","False","Object","-1","","0.5,0.5","0,0","0","3","FLOAT2","0","FLOAT","1","FLOAT","2"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":566,"pos":[-4176,2256],"params":["Float","False","Property","_DoubleSidedNormalMode","Normal Mode","22","1","[Enum]","Create","False","0","3","Flip","0","Mirror","1","None","2","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.Vector3Node, AmplifyShaderEditor","id":567,"pos":[-4288,2368],"params":["Inherit","False","Constant","_DoubleSidedConstantsFlip3","_DoubleSidedConstantsFlip","4","0","Create","True","0","0","0","False","0","False","Object","-1","","-1,-1,-1","0,0,0","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.Vector3Node, AmplifyShaderEditor","id":568,"pos":[-4288,2512],"params":["Inherit","False","Constant","_DoubleSidedConstantsMirror3","_DoubleSidedConstantsMirror","4","0","Create","True","0","0","0","False","0","False","Object","-1","","1,1,-1","0,0,0","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.Vector3Node, AmplifyShaderEditor","id":569,"pos":[-4288,2656],"params":["Inherit","False","Constant","_DoubleSidedConstantsNone3","_DoubleSidedConstantsNone","4","0","Create","True","0","0","0","False","0","False","Object","-1","","1,1,1","0,0,0","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":570,"pos":[-5808,3392],"params":["Float","False","Property","_Metallic","Metallic","14","0","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":571,"pos":[-7344,3456],"params":["Inherit","True","Property","_MetallicGlossMap","Metallic Map","13","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":572,"pos":[-6608,4032],"params":["Inherit","False","Property","_Smoothnesstexturechannel","Smoothness texture channel","15","1","[Enum]","Create","False","0","2","SpecularAlpha","0","AlbedoAlpha","1","0","False","1","Space(10)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":573,"pos":[-6112,3952],"params":["Inherit","False","Property","_Glossiness","Smoothness","16","0","Create","False","0","0","0","False","0","False","Object","-1","","0.75","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":574,"pos":[-7376,4416],"params":["Inherit","True","Property","_OcclusionMap","Occlusion Map","17","1","[SingleLineTexture]","Create","False","0","0","0","False","1","Space(10)","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":575,"pos":[-6016,4480],"params":["Float","False","Property","_OcclusionStrength","Occlusion Strength","18","0","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":576,"pos":[-7376,4976],"params":["Inherit","True","Property","_SpecGlossMap","Specular Map","20","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":577,"pos":[-7376,5392],"params":["Inherit","True","Property","_DetailMask","Mask","27","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":578,"pos":[-7376,5680],"params":["Inherit","True","Property","_DetailAlbedoMap","Base Map","26","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","linearGrey","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":579,"pos":[-6640,6128],"params":["Float","False","Property","_EmissionColor","Emissive Color","33","1","[HDR]","Create","False","0","0","0","False","0","False","Object","-1","","0,0,0,0","0,0,0,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":580,"pos":[-6320,6208],"params":["Half","False","Property","_EmissiveIntensity","Emissive Intensity","37","0","Create","False","1","","0","0","False","0","False","Object","-1","","1","86.9","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":581,"pos":[-7376,6448],"params":["Inherit","True","Property","_EmissionMap","Emissive Color Map","34","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":582,"pos":[-5584,6320],"params":["Half","False","Constant","_UVMappingMaskEmissive2","Mask","9","1","[HideInInspector]","Create","False","1","","0","0","False","0","False","Object","-1","","0.003921569,0,0,0","0,0,0,0","True","False","0","6","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":583,"pos":[-5328,5072],"params":["Inherit","False","Property","_SpecularStrength","Specular Strength","21","0","Create","False","0","0","0","False","0","False","Object","-1","","0.5","0","0","5","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":584,"pos":[-5968,4784],"params":["Float","False","Property","_SpecColor","Specular Color","19","0","Create","False","0","0","0","False","1","Space(10)","False","Object","-1","","0.2,0.2,0.2,0","0.2,0.2,0.2,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":493,"pos":[-4528,-2464],"params":["Inherit","True","Property","_TextureSample23","Texture Sample 0","36","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Auto","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":515,"pos":[-3552,-2608],"params":["Inherit","False","382","Output/Base Color","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":519,"pos":[192,-384],"params":["Inherit","False","449","Output/Specular","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":520,"pos":[160,-320],"params":["Inherit","False","378","Output/Smoothness","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":521,"pos":[192,-256],"params":["Inherit","False","432","Output/Occlusion","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":522,"pos":[192,-192],"params":["Inherit","False","464","Output/Emisssion","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":523,"pos":[192,-128],"params":["Inherit","False","219","Output/Alpha","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":524,"pos":[128,-64],"params":["Inherit","False","218","Output/Alpha Clip Threshold","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":525,"pos":[96,0],"params":["Inherit","False","381","Output/Alpha Clip Threshold Shadow","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":527,"pos":[192,-512],"params":["Inherit","False","382","Output/Base Color","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":518,"pos":[192,-448],"params":["Inherit","False","380","Output/Normal","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.ScaleAndOffsetNode, AmplifyShaderEditor","id":87,"pos":[-592,944],"params":["Inherit","False","3","0","FLOAT2","0,0","False","1","FLOAT2","1,0","False","2","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":90,"pos":[-752,1008],"params":["Inherit","False","FLOAT2","0","1","2","3","1","0","FLOAT4","0,0,0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":91,"pos":[-752,1088],"params":["Inherit","False","FLOAT2","2","3","2","3","1","0","FLOAT4","0,0,0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":92,"pos":[-784,704],"params":["Inherit","False","FLOAT2","2","3","2","3","1","0","FLOAT4","0,0,0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":93,"pos":[-784,624],"params":["Inherit","False","FLOAT2","0","1","2","3","1","0","FLOAT4","0,0,0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.ScaleAndOffsetNode, AmplifyShaderEditor","id":96,"pos":[-608,560],"params":["Inherit","False","3","0","FLOAT2","0,0","False","1","FLOAT2","1,0","False","2","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.CustomExpressionNode, AmplifyShaderEditor","id":66,"pos":[48,288],"params":["Inherit","False","bakeDiffuseLighting = 0;\nbackBakeDiffuseLighting = 0;\n#if defined( SHADER_STAGE_FRAGMENT ) || defined( SHADER_STAGE_RAY_TRACING )\n    int width, height;\n    float4 texSize;\n    float3 illuminance;\n    float halfLambert;\n    float backHalfLambert;\n\n    #if defined( LIGHTMAP_ON )\n        #if defined( UNITY_DOTS_INSTANCING_ENABLED )\n            #define LM_NAME unity_Lightmaps\n            #define LM_SAMPLER samplerunity_Lightmaps\n            #define LM_SLICE unity_LightmapIndex.x\n        #else\n            #define LM_NAME unity_Lightmap\n            #define LM_SAMPLER samplerunity_Lightmap\n            #define LM_SLICE 0\n        #endif\n\n        #ifdef UNITY_LIGHTMAP_FULL_HDR\n            bool encodedLightmap = false;\n        #else\n            bool encodedLightmap = true;\n        #endif\n\n        LIGHTMAP_NAME.GetDimensions( width, height );\n        texSize = float4( width, height, 1.0 / float2( width, height ) );\n\n        float4 encodedIlluminance = SampleTexture2DBicubic( LM_NAME, LM_SAMPLER, staticUV, texSize, float2( 1, 1 ), LM_SLICE ).rgba;\n        illuminance = encodedLightmap ? DecodeLightmap( encodedIlluminance, decodeInstructions ) : encodedIlluminance.rgb;\n\n        #if defined( DIRLIGHTMAP_COMBINED )\n            halfLambert = dot( normalWS, staticDir.xyz - 0.5 ) + 0.5;\n            bakeDiffuseLighting += illuminance * halfLambert / max( 1e-4, staticDir.w );\n\n            backHalfLambert = dot( backNormalWS, staticDir.xyz - 0.5 ) + 0.5;\n            backBakeDiffuseLighting += illuminance * backHalfLambert / max( 1e-4, staticDir.w );\n        #else\n            bakeDiffuseLighting += illuminance;\n            backBakeDiffuseLighting += illuminance;\n        #endif\n    #endif\n\n    #if defined( DYNAMICLIGHTMAP_ON )\n        unity_DynamicLightmap.GetDimensions( width, height );\n        texSize = float4( width, height, 1.0 / float2( width, height ) );\n\n        illuminance = SampleTexture2DBicubic( unity_DynamicLightmap, samplerunity_DynamicLightmap, dynamicUV, texSize, float2( 1, 1 ), 0 ).rgb;\n\n        #if defined( DIRLIGHTMAP_COMBINED )\n            halfLambert = dot( normalWS, dynamicDir.xyz - 0.5 ) + 0.5;\n            bakeDiffuseLighting += illuminance * halfLambert / max( 1e-4, dynamicDir.w );\n\n            backHalfLambert = dot( backNormalWS, dynamicDir.xyz - 0.5 ) + 0.5;\n            backBakeDiffuseLighting += illuminance * backHalfLambert / max( 1e-4, dynamicDir.w );\n        #else\n            bakeDiffuseLighting += illuminance;\n            backBakeDiffuseLighting += illuminance;\n        #endif\n    #endif\n\n#endif\nreturn;","8","Create","9","True","normalWS","FLOAT3","0,0,0","In","","Inherit","False","True","backNormalWS","FLOAT3","0,0,0","In","","Inherit","False","True","staticUV","FLOAT2","0,0","In","","Inherit","False","True","dynamicUV","FLOAT2","0,0","In","","Inherit","False","True","bakeDiffuseLighting","FLOAT3","0,0,0","Out","","Inherit","False","True","backBakeDiffuseLighting","FLOAT3","0,0,0","Out","","Inherit","False","True","decodeInstructions","FLOAT4","0,0,0,0","In","","Inherit","False","True","staticDir","FLOAT4","0,0,0,0","In","","Inherit","False","True","dynamicDir","FLOAT4","0,0,0,0","In","","Inherit","False","Sample Lightmap Bicubic","False","False","0","","False","10","0","FLOAT","0","False","1","FLOAT3","0,0,0","False","2","FLOAT3","0,0,0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT3","0,0,0","False","6","FLOAT3","0,0,0","False","7","FLOAT4","0,0,0,0","False","8","FLOAT4","0,0,0,0","False","9","FLOAT4","0,0,0,0","False","3","FLOAT","0","FLOAT3","6","FLOAT3","7"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":103,"pos":[-224,368],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","-1,-1,-1","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":110,"pos":[-16,448],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":111,"pos":[-368,928],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":112,"pos":[-368,768],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":109,"pos":[-48,976],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":97,"pos":[-16,960],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":94,"pos":[-1040,688],"params":["Float","False","Global","unity_LightmapST","unity_LightmapST","2","0","Fetch","True","0","0","0","False","0","False","Object","-1","","0,0,0,0","0,0,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":89,"pos":[-1040,560],"params":["Inherit","False","1","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":88,"pos":[-1008,944],"params":["Inherit","False","2","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":95,"pos":[-1056,1072],"params":["Float","False","Global","unity_DynamicLightmapST","unity_DynamicLightmapST","2","0","Fetch","True","0","0","0","False","0","False","Object","-1","","0,0,0,0","0,0,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.CustomExpressionNode, AmplifyShaderEditor","id":69,"pos":[-304,656],"params":["Inherit","False","#if defined( DIRLIGHTMAP_COMBINED ) && ( defined( SHADER_STAGE_FRAGMENT ) || defined( SHADER_STAGE_RAY_TRACING ) )\n    int width, height;\n    float4 texSize;\n\n    #if defined( LIGHTMAP_ON )\n        #if defined( UNITY_DOTS_INSTANCING_ENABLED )\n            #define LM_IND_NAME unity_LightmapsInd\n            #define LM_SAMPLER samplerunity_Lightmaps\n            #define LM_SLICE unity_LightmapIndex.x\n        #else\n            #define LM_IND_NAME unity_LightmapInd\n            #define LM_SAMPLER samplerunity_Lightmap\n            #define LM_SLICE 0\n        #endif\n\n        LM_IND_NAME.GetDimensions( width, height );\n        texSize = float4( width, height, 1.0 / float2( width, height ) );\n\n        staticDir = SampleTexture2DBicubic( LM_IND_NAME, LM_SAMPLER, staticUV, texSize, float2( 1, 1 ), LM_SLICE );\n    #endif\n\n    #if defined( DYNAMICLIGHTMAP_ON )\n        unity_DynamicDirectionality.GetDimensions( width, height );\n        texSize = float4( width, height, 1.0 / float2( width, height ) );\n\n        dynamicDir = SampleTexture2DBicubic( unity_DynamicDirectionality, samplerunity_DynamicLightmap, dynamicUV, texSize, float2( 1, 1 ), 0 );\n    #endif\n\n#endif","8","Create","4","True","staticUV","FLOAT2","0,0","In","","Inherit","False","True","dynamicUV","FLOAT2","0,0","In","","Inherit","False","True","staticDir","FLOAT4","0,0,0,0","Out","","Inherit","False","True","dynamicDir","FLOAT4","0,0,0,0","Out","","Inherit","False","Sample Direction Bicubic","False","False","0","","False","5","0","FLOAT","0","False","1","FLOAT2","0,0","False","2","FLOAT2","0,0","False","3","FLOAT4","0,0,0,0","False","4","FLOAT4","0,0,0,0","False","3","FLOAT","0","FLOAT4","4","FLOAT4","5"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":585,"pos":[-704,304],"params":["Inherit","False","380","Output/Normal","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.IntNode, AmplifyShaderEditor","id":529,"pos":[544,-624],"params":["Inherit","False","Property","_Cull","Render Face","0","2","[HideInInspector]","[Enum]","Create","False","1","","0","1","Front,2,Back,1,Both,0","True","0","False","Object","-1","","2","0","False","0","0","0","1","INT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":332,"pos":[-3056,-80],"params":["Inherit","False","446","DetailMask_A","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":491,"pos":[-3552,-1520],"params":["Inherit","False","382","Output/Base Color","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":358,"pos":[-5200,2592],"params":["Inherit","False","334","ENABLE DETAIL","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":591,"pos":[464,-192],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":590,"pos":[464,272],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WorldNormalVector, AmplifyShaderEditor","id":105,"pos":[-480,304],"params":["Inherit","False","False","1","0","FLOAT3","0,0,1","False","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.CustomExpressionNode, AmplifyShaderEditor","id":67,"pos":[-208,560],"params":["Inherit","False","return float4(LIGHTMAP_HDR_MULTIPLIER, LIGHTMAP_HDR_EXPONENT, 0, 0);","4","Create","0","URPDecodeInstruction","True","False","0","","False","0","1","FLOAT4","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":42,"pos":[506.9998,-512],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","ExtraPrePass","0","0","ExtraPrePass","6","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","True","1","1","False","","0","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","0","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":44,"pos":[506.9998,-25],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","ShadowCaster","0","2","ShadowCaster","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","False","False","True","False","False","False","False","0","False","","False","False","False","False","False","False","False","False","False","True","1","False","","True","3","False","","False","False","True","1","LightMode=ShadowCaster","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":45,"pos":[506.9998,-25],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","DepthOnly","0","3","DepthOnly","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","False","False","True","False","False","False","False","0","False","","False","False","False","False","False","False","False","False","False","True","1","False","","False","False","False","True","1","LightMode=DepthOnly","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":46,"pos":[506.9998,-25],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","Meta","0","4","Meta","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","2","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=Meta","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":47,"pos":[506.9998,-25],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","Universal2D","0","5","Universal2D","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","True","1","1","False","","0","False","","1","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","False","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","1","LightMode=Universal2D","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":48,"pos":[506.9998,-25],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","DepthNormals","0","6","DepthNormals","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","True","1","1","False","","0","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","False","","True","3","False","","False","False","True","1","LightMode=DepthNormals","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":49,"pos":[506.9998,-25],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","GBuffer","0","7","GBuffer","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","True","1","1","False","","0","False","","1","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","1","LightMode=UniversalGBuffer","False","True","10","d3d11","gles","metal","vulkan","xboxone","xboxseries","playstation","ps4","ps5","switch","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":51,"pos":[512,80],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","SceneSelectionPass","0","8","SceneSelectionPass","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","2","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=SceneSelectionPass","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":52,"pos":[512,80],"params":["Float","False","False","-1","2","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","ScenePickingPass","0","9","ScenePickingPass","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=Picking","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":53,"pos":[512,100],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","MotionVectors","0","10","MotionVectors","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","False","False","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=MotionVectors","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":54,"pos":[512,100],"params":["Float","False","False","-1","3","UnityEditor.ShaderGraphLitGUI","0","1","New Amplify Shader","94348b07e5e8bab40bd6c8a1e3df54cd","True","XRMotionVectors","0","11","XRMotionVectors","0","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","0","False","","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=Opaque=RenderType","Queue=Geometry=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","True","1","False","","255","False","","1","False","","7","False","","3","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","False","False","False","False","True","1","LightMode=XRMotionVectors","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":43,"pos":[512,-512],"params":["Float","False","True","-1","2","UnityEditor.ShaderGraphLitGUI","0","20","AmplifyShaderPack/Baked GI ","94348b07e5e8bab40bd6c8a1e3df54cd","True","Forward","0","1","Forward","22","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","True","True","0","True","_Cull","False","False","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","4","RenderPipeline=UniversalPipeline","RenderType=TransparentCutout=RenderType","Queue=AlphaTest=Queue=0","UniversalMaterialType=Lit","True","5","True","14","all","0","False","True","1","1","False","","0","False","","1","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","0","False","","255","False","","255","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","0","False","","False","True","1","False","","True","3","False","","True","True","0","False","","0","False","","False","True","1","LightMode=UniversalForward","False","False","0","","0","0","Standard","52","Category","0","0","  Instanced Terrain Normals","1","0","Lighting Model","0","0","Workflow","0","638163211359336651","Surface","0","0","  Keep Alpha","1","639038873917459986","  Refraction Model","0","0","  Blend","0","0","Two Sided","1","0","Alpha Clipping","1","639191680336693647","  Use Shadow Threshold","1","639038873932103126","Fragment Normal Space","0","0","Forward Only","0","0","Transmission","0","0","  Transmission Shadow","0.5,False,","0","Translucency","0","0","  Translucency Strength","1,False,","0","  Normal Distortion","0.5,False,","0","  Scattering","2,False,","0","  Direct","0.9,False,","0","  Ambient","0.1,False,","0","  Shadow","0.5,False,","0","Cast Shadows","1","0","Receive Shadows","2","639038879229359302","Specular Highlights","2","639038879245869920","Environment Reflections","2","639038879263727735","Receive SSAO","1","0","Motion Vectors","1","0","  Additional Motion Vectors","1","0","  Alembic Motion Vectors","0","0","  XR Motion Vectors","0","0","GPU Instancing","1","0","LOD CrossFade","1","0","Built-in Fog","1","0","_FinalColorxAlpha","0","0","Meta Pass","1","0","Override Baked GI","1","638163211292179814","Extra Pre Pass","0","0","Tessellation","0","0","  Phong","0","0","  Strength","0.5,False,","0","  Type","0","0","  Tess","16,False,","0","  Min","10,False,","0","  Max","25,False,","0","  Edge Length","16,False,","0","  Max Displacement","25,False,","0","Write Depth","0","0","  Conservative","0","0","Vertex Position","1","0","Debug Display","1","0","Clear Coat","0","0","0","12","False","True","True","True","True","True","True","True","True","True","True","False","False","","True","0"]}
{"wire":[119,0,117,0]}
{"wire":[120,0,114,0]}
{"wire":[121,0,115,0]}
{"wire":[122,0,116,0]}
{"wire":[124,0,122,0]}
{"wire":[125,0,121,0]}
{"wire":[126,0,120,0]}
{"wire":[127,0,119,0]}
{"wire":[132,0,129,0]}
{"wire":[132,1,127,0]}
{"wire":[132,2,126,0]}
{"wire":[132,3,125,0]}
{"wire":[132,4,124,0]}
{"wire":[133,0,128,1]}
{"wire":[133,1,128,2]}
{"wire":[134,0,131,0]}
{"wire":[135,0,132,0]}
{"wire":[135,1,133,0]}
{"wire":[136,0,128,3]}
{"wire":[136,1,128,4]}
{"wire":[138,0,134,0]}
{"wire":[140,0,135,0]}
{"wire":[140,1,136,0]}
{"wire":[141,0,139,30]}
{"wire":[142,0,138,0]}
{"wire":[143,0,140,0]}
{"wire":[145,0,141,0]}
{"wire":[145,1,142,0]}
{"wire":[147,0,146,0]}
{"wire":[147,1,144,0]}
{"wire":[147,7,146,1]}
{"wire":[148,0,145,0]}
{"wire":[149,2,147,0]}
{"wire":[150,0,148,0]}
{"wire":[151,0,149,6]}
{"wire":[152,0,150,0]}
{"wire":[152,1,150,0]}
{"wire":[154,0,151,0]}
{"wire":[155,0,152,0]}
{"wire":[158,0,154,0]}
{"wire":[159,1,155,0]}
{"wire":[159,0,156,0]}
{"wire":[163,0,164,0]}
{"wire":[164,0,158,0]}
{"wire":[165,0,160,0]}
{"wire":[165,1,159,0]}
{"wire":[165,2,161,0]}
{"wire":[166,0,164,0]}
{"wire":[167,0,163,0]}
{"wire":[168,0,165,0]}
{"wire":[171,0,166,0]}
{"wire":[171,4,169,0]}
{"wire":[172,0,167,0]}
{"wire":[172,4,170,0]}
{"wire":[173,0,168,0]}
{"wire":[175,0,171,0]}
{"wire":[175,1,172,0]}
{"wire":[176,0,173,0]}
{"wire":[178,0,175,0]}
{"wire":[178,1,176,0]}
{"wire":[179,0,178,0]}
{"wire":[184,0,180,0]}
{"wire":[184,1,179,0]}
{"wire":[184,2,181,0]}
{"wire":[191,0,184,0]}
{"wire":[192,0,185,0]}
{"wire":[219,0,191,0]}
{"wire":[218,0,192,0]}
{"wire":[306,0,146,1]}
{"wire":[307,0,311,0]}
{"wire":[308,0,313,0]}
{"wire":[309,0,312,0]}
{"wire":[310,0,319,0]}
{"wire":[311,0,314,0]}
{"wire":[312,0,314,0]}
{"wire":[313,0,322,0]}
{"wire":[314,0,517,0]}
{"wire":[315,0,323,0]}
{"wire":[316,0,318,0]}
{"wire":[316,1,307,0]}
{"wire":[317,0,318,0]}
{"wire":[317,1,316,0]}
{"wire":[318,0,323,0]}
{"wire":[319,0,315,0]}
{"wire":[319,1,308,0]}
{"wire":[319,2,309,0]}
{"wire":[321,0,310,0]}
{"wire":[322,0,373,0]}
{"wire":[323,1,548,0]}
{"wire":[323,0,320,0]}
{"wire":[325,0,350,0]}
{"wire":[326,0,331,0]}
{"wire":[326,1,328,0]}
{"wire":[326,2,550,0]}
{"wire":[327,0,347,0]}
{"wire":[328,0,331,0]}
{"wire":[328,1,327,0]}
{"wire":[329,0,325,0]}
{"wire":[329,1,330,0]}
{"wire":[330,1,326,0]}
{"wire":[330,2,332,0]}
{"wire":[334,0,549,0]}
{"wire":[335,0,561,0]}
{"wire":[335,1,337,0]}
{"wire":[335,7,561,1]}
{"wire":[336,0,335,0]}
{"wire":[336,1,564,0]}
{"wire":[338,0,570,0]}
{"wire":[338,1,340,0]}
{"wire":[339,0,571,0]}
{"wire":[339,1,341,0]}
{"wire":[339,7,342,0]}
{"wire":[340,2,339,0]}
{"wire":[343,0,561,1]}
{"wire":[344,0,562,0]}
{"wire":[344,1,346,0]}
{"wire":[344,7,562,1]}
{"wire":[345,0,344,0]}
{"wire":[345,1,563,0]}
{"wire":[348,0,149,6]}
{"wire":[349,0,340,6]}
{"wire":[350,0,322,0]}
{"wire":[350,1,317,0]}
{"wire":[351,0,325,0]}
{"wire":[351,1,329,0]}
{"wire":[351,2,549,0]}
{"wire":[352,0,353,0]}
{"wire":[353,0,355,0]}
{"wire":[353,1,354,0]}
{"wire":[353,2,560,0]}
{"wire":[354,0,559,0]}
{"wire":[356,0,336,0]}
{"wire":[357,0,361,0]}
{"wire":[357,1,359,0]}
{"wire":[357,2,530,0]}
{"wire":[359,0,565,0]}
{"wire":[359,1,356,0]}
{"wire":[359,2,362,0]}
{"wire":[361,0,356,0]}
{"wire":[362,0,364,0]}
{"wire":[363,0,345,0]}
{"wire":[364,0,363,0]}
{"wire":[365,0,361,0]}
{"wire":[365,1,357,0]}
{"wire":[365,2,358,0]}
{"wire":[366,0,365,0]}
{"wire":[367,0,366,0]}
{"wire":[367,1,508,0]}
{"wire":[369,0,366,0]}
{"wire":[369,1,367,0]}
{"wire":[370,0,371,0]}
{"wire":[371,0,552,0]}
{"wire":[372,0,370,0]}
{"wire":[373,0,149,0]}
{"wire":[373,1,372,0]}
{"wire":[373,2,551,0]}
{"wire":[374,0,507,0]}
{"wire":[374,1,375,0]}
{"wire":[374,2,572,0]}
{"wire":[376,0,374,0]}
{"wire":[376,1,573,0]}
{"wire":[377,0,376,0]}
{"wire":[378,0,377,0]}
{"wire":[379,0,338,0]}
{"wire":[380,0,369,0]}
{"wire":[381,0,352,0]}
{"wire":[382,0,351,0]}
{"wire":[383,0,117,0]}
{"wire":[384,0,117,0]}
{"wire":[385,0,114,0]}
{"wire":[386,0,114,0]}
{"wire":[387,0,115,0]}
{"wire":[388,0,115,0]}
{"wire":[389,0,116,0]}
{"wire":[390,0,116,0]}
{"wire":[391,0,389,0]}
{"wire":[392,0,388,0]}
{"wire":[393,0,386,0]}
{"wire":[394,0,384,0]}
{"wire":[395,0,390,0]}
{"wire":[396,0,387,0]}
{"wire":[397,0,385,0]}
{"wire":[398,0,383,0]}
{"wire":[399,0,117,0]}
{"wire":[400,0,554,0]}
{"wire":[400,1,394,0]}
{"wire":[400,2,393,0]}
{"wire":[400,3,392,0]}
{"wire":[400,4,391,0]}
{"wire":[401,0,555,0]}
{"wire":[401,1,398,0]}
{"wire":[401,2,397,0]}
{"wire":[401,3,396,0]}
{"wire":[401,4,395,0]}
{"wire":[402,0,117,0]}
{"wire":[403,0,114,0]}
{"wire":[404,0,115,0]}
{"wire":[405,0,116,0]}
{"wire":[406,0,405,0]}
{"wire":[407,0,404,0]}
{"wire":[408,0,403,0]}
{"wire":[409,0,402,0]}
{"wire":[410,0,557,0]}
{"wire":[410,1,409,0]}
{"wire":[410,2,408,0]}
{"wire":[410,3,407,0]}
{"wire":[410,4,406,0]}
{"wire":[411,0,556,1]}
{"wire":[411,1,556,2]}
{"wire":[412,0,401,0]}
{"wire":[412,1,411,0]}
{"wire":[413,0,412,0]}
{"wire":[413,1,414,0]}
{"wire":[414,0,556,3]}
{"wire":[414,1,556,4]}
{"wire":[415,0,400,0]}
{"wire":[415,1,417,0]}
{"wire":[416,0,415,0]}
{"wire":[416,1,418,0]}
{"wire":[417,0,553,1]}
{"wire":[417,1,553,2]}
{"wire":[418,0,553,3]}
{"wire":[418,1,553,4]}
{"wire":[419,0,416,0]}
{"wire":[420,0,410,0]}
{"wire":[420,1,421,0]}
{"wire":[421,0,558,1]}
{"wire":[421,1,558,2]}
{"wire":[422,0,558,3]}
{"wire":[422,1,558,4]}
{"wire":[423,0,420,0]}
{"wire":[423,1,422,0]}
{"wire":[424,0,413,0]}
{"wire":[425,0,574,0]}
{"wire":[425,1,427,0]}
{"wire":[425,7,428,0]}
{"wire":[426,0,425,0]}
{"wire":[429,0,426,0]}
{"wire":[429,1,575,0]}
{"wire":[429,2,430,0]}
{"wire":[430,0,575,0]}
{"wire":[431,0,429,0]}
{"wire":[432,0,431,0]}
{"wire":[433,0,576,0]}
{"wire":[433,1,437,0]}
{"wire":[433,7,442,0]}
{"wire":[434,0,435,0]}
{"wire":[435,0,436,0]}
{"wire":[436,0,584,0]}
{"wire":[438,2,433,0]}
{"wire":[439,0,434,0]}
{"wire":[439,1,438,0]}
{"wire":[440,0,438,6]}
{"wire":[441,0,439,0]}
{"wire":[441,1,583,0]}
{"wire":[444,0,577,0]}
{"wire":[444,1,445,0]}
{"wire":[444,7,577,1]}
{"wire":[446,0,444,4]}
{"wire":[447,0,441,0]}
{"wire":[447,1,443,0]}
{"wire":[448,0,447,0]}
{"wire":[449,0,448,0]}
{"wire":[450,0,578,0]}
{"wire":[450,1,451,0]}
{"wire":[450,7,452,0]}
{"wire":[453,0,450,0]}
{"wire":[454,0,453,0]}
{"wire":[455,0,581,0]}
{"wire":[455,1,460,0]}
{"wire":[455,7,581,1]}
{"wire":[456,0,455,0]}
{"wire":[457,0,462,0]}
{"wire":[458,0,456,0]}
{"wire":[458,1,457,0]}
{"wire":[459,0,582,0]}
{"wire":[459,1,458,0]}
{"wire":[461,0,463,0]}
{"wire":[461,1,580,0]}
{"wire":[462,0,461,0]}
{"wire":[463,0,579,0]}
{"wire":[464,0,459,0]}
{"wire":[465,0,472,0]}
{"wire":[466,0,465,0]}
{"wire":[466,1,534,0]}
{"wire":[468,1,470,0]}
{"wire":[468,2,536,0]}
{"wire":[469,1,466,0]}
{"wire":[469,2,536,0]}
{"wire":[470,0,471,1]}
{"wire":[470,1,535,0]}
{"wire":[471,0,533,0]}
{"wire":[471,1,467,0]}
{"wire":[471,7,533,1]}
{"wire":[472,0,471,2]}
{"wire":[473,0,531,0]}
{"wire":[474,0,532,0]}
{"wire":[475,0,469,0]}
{"wire":[476,0,468,0]}
{"wire":[477,0,474,0]}
{"wire":[478,0,473,0]}
{"wire":[479,0,545,0]}
{"wire":[480,0,479,0]}
{"wire":[481,0,483,0]}
{"wire":[482,0,481,0]}
{"wire":[482,1,480,0]}
{"wire":[483,0,484,0]}
{"wire":[483,1,544,0]}
{"wire":[484,0,543,0]}
{"wire":[485,0,487,0]}
{"wire":[485,1,488,0]}
{"wire":[485,2,482,0]}
{"wire":[485,3,546,0]}
{"wire":[486,0,485,0]}
{"wire":[486,1,547,0]}
{"wire":[487,0,489,0]}
{"wire":[488,0,491,0]}
{"wire":[490,0,486,0]}
{"wire":[492,0,494,0]}
{"wire":[492,1,539,0]}
{"wire":[494,0,493,0]}
{"wire":[496,0,492,0]}
{"wire":[497,0,515,0]}
{"wire":[498,0,516,0]}
{"wire":[499,0,498,0]}
{"wire":[499,1,497,0]}
{"wire":[499,2,496,0]}
{"wire":[499,3,501,0]}
{"wire":[499,4,538,0]}
{"wire":[500,0,541,0]}
{"wire":[501,0,502,0]}
{"wire":[502,0,503,0]}
{"wire":[503,0,504,0]}
{"wire":[504,0,500,0]}
{"wire":[505,0,499,0]}
{"wire":[505,1,537,0]}
{"wire":[506,0,505,0]}
{"wire":[508,0,566,0]}
{"wire":[508,1,567,0]}
{"wire":[508,2,568,0]}
{"wire":[508,3,569,0]}
{"wire":[510,0,509,2]}
{"wire":[511,0,423,0]}
{"wire":[543,0,542,0]}
{"wire":[543,1,513,0]}
{"wire":[543,7,512,0]}
{"wire":[493,0,540,0]}
{"wire":[493,1,495,0]}
{"wire":[493,7,514,0]}
{"wire":[87,0,88,0]}
{"wire":[87,1,90,0]}
{"wire":[87,2,91,0]}
{"wire":[90,0,95,0]}
{"wire":[91,0,95,0]}
{"wire":[92,0,94,0]}
{"wire":[93,0,94,0]}
{"wire":[96,0,89,0]}
{"wire":[96,1,93,0]}
{"wire":[96,2,92,0]}
{"wire":[66,1,105,0]}
{"wire":[66,2,103,0]}
{"wire":[66,3,96,0]}
{"wire":[66,4,110,0]}
{"wire":[66,7,67,0]}
{"wire":[66,8,69,4]}
{"wire":[66,9,69,5]}
{"wire":[103,0,105,0]}
{"wire":[110,0,97,0]}
{"wire":[111,0,87,0]}
{"wire":[112,0,111,0]}
{"wire":[109,0,87,0]}
{"wire":[97,0,109,0]}
{"wire":[69,1,96,0]}
{"wire":[69,2,112,0]}
{"wire":[591,0,590,0]}
{"wire":[590,0,66,6]}
{"wire":[105,0,585,0]}
{"wire":[43,0,527,0]}
{"wire":[43,1,518,0]}
{"wire":[43,9,519,0]}
{"wire":[43,4,520,0]}
{"wire":[43,5,521,0]}
{"wire":[43,2,522,0]}
{"wire":[43,6,523,0]}
{"wire":[43,7,524,0]}
{"wire":[43,16,525,0]}
{"wire":[43,11,591,0]}
ASEEND*/
//CHKSM=3CBFBE093A53FA85CDD0BC0675937000ACC40F5C