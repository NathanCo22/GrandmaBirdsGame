// Made with Amplify Shader Editor v1.9.9.10
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader  "AmplifyShaderPack/Decal Parallax Occlusion Mapping"
{
	Properties
    {
        _DecalOpacity( "Global Opacity", Range( 0, 1 ) ) = 0
        [Enum(Base Color Map Alpha,0,Mask Map Blue Channel,1)] _NormalOpacityChannel( "Normal Opacity Channel", Float ) = 0
        [Enum(Base Color Map Alpha,0,Mask Map Blue Channel,1)] _MaskOpacityChannel( "Mask Opacity Channel", Float ) = 0
        _DecalMaskMapBlueScale1( "Scale Mask Map Blue Channel", Range( 0, 1 ) ) = 0
        [Space(25)] _BaseColor( "MainColor", Color ) = ( 1, 1, 1, 0 )
        [SingleLineTexture] _BaseColorMap( "Base Color Map", 2D ) = "white" {}
        _Rotation( "Rotation", Float ) = 0
        _BaseColorMap_ST( "Main UVs", Vector ) = ( 1, 1, 0, 0 )
        _FlipbookID( "Flipbook ID", Float ) = 0
        _FlipbookSpeed( "Flipbook Speed", Float ) = 0
        _FlipbookColumns( "Flipbook Columns", Float ) = 1
        _FlipbookRows( "Flipbook Rows", Float ) = 1
        [Normal][SingleLineTexture][Space(15)] _NormalMap( "Normal Map", 2D ) = "bump" {}
        _NormalScale( "Normal Strength", Range( 0, 1 ) ) = 1
        [SingleLineTexture][Space(10)] _MaskMap( "Mask Map MAOS", 2D ) = "white" {}
        _MaskmapMetal( "Metallic", Range( 0, 1 ) ) = 0
        _MaskmapAO( "Ambient Occlusion", Range( 0, 1 ) ) = 0
        _MaskmapSmoothness( "Smoothness", Range( 0, 1 ) ) = 0
        [SingleLineTexture][Space(15)] _ParallaxMap( "Height Map", 2D ) = "white" {}
        [Toggle] _EnableHeight( "Enable Height", Float ) = 0
        _HeightScale( "Height Scale", Float ) = 0
        _HeightOffset( "Height Offset", Float ) = 0
        [Toggle][Space(15)] _EnableParallax( "Enable Parallax", Float ) = 0
        _ParallaxAmplitude( "Parallax Amplitude", Float ) = 1
        [Toggle][Space(15)] _AffectEmission( "Affect Emission", Float ) = 0
        [SingleLineTexture] _EmissiveColorMap( "Emissive Color Map", 2D ) = "white" {}
        [HDR] _EmissiveColor( "Emissive Color", Color ) = ( 0, 0, 0 )
        [Toggle] _AlbedoAffectEmissive( "Albedo Affect Emissive", Float ) = 0
        _EmissiveIntensity( "Emissive Intensity", Float ) = 1


        [HideInInspector] _DrawOrder("Draw Order", Range(-50, 50)) = 0
        [HideInInspector][Enum(Depth Bias, 0, View Bias, 1)] _DecalMeshBiasType("DecalMesh BiasType", Float) = 0

        [HideInInspector] _DecalMeshDepthBias("DecalMesh DepthBias", Float) = 0
        [HideInInspector] _DecalMeshViewBias("DecalMesh ViewBias", Float) = 0

        [HideInInspector][NoScaleOffset] unity_Lightmaps("unity_Lightmaps", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset] unity_LightmapsInd("unity_LightmapsInd", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset] unity_ShadowMasks("unity_ShadowMasks", 2DArray) = "" {}

        [HideInInspector] _DecalAngleFadeSupported("Decal Angle Fade Supported", Float) = 1
    }

    SubShader
    {
		PackageRequirements
		{
			"com.unity.render-pipelines.universal": "[17.0,18.0]"
		}

		

		

		Tags { "RenderPipeline"="UniversalPipeline" "PreviewType"="Plane" "DisableBatching"="LODFading" "ShaderGraphShader"="true" "ShaderGraphTargetId"="UniversalDecalSubTarget" }

	LOD 0

		HLSLINCLUDE
		#pragma target 3.5
		#pragma prefer_hlslcc gles
		// ensure rendering platforms toggle list is visible

		#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Common.hlsl"
		#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Filtering.hlsl"
		ENDHLSL

		
        Pass
        {
			
            Name "DBufferProjector"
            Tags { "LightMode"="DBufferProjector" }

			Cull Front
			Blend 0 SrcAlpha OneMinusSrcAlpha, Zero OneMinusSrcAlpha
			Blend 1 SrcAlpha OneMinusSrcAlpha, Zero OneMinusSrcAlpha
			Blend 2 SrcAlpha OneMinusSrcAlpha, Zero OneMinusSrcAlpha
			ZTest Greater
			ZWrite Off
			ColorMask RGBA
			ColorMask RGBA 1
			ColorMask RGBA 2

            HLSLPROGRAM

			#define _MATERIAL_AFFECTS_ALBEDO 1
			#define _MATERIAL_AFFECTS_NORMAL 1
			#define _MATERIAL_AFFECTS_NORMAL_BLEND 1
			#define DECAL_ANGLE_FADE 1
			#define  _MATERIAL_AFFECTS_MAOS 1
			#define _MATERIAL_AFFECTS_EMISSION 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex Vert
			#pragma fragment Frag

		    #pragma exclude_renderers glcore gles gles3 switch2 webgpu 
			#pragma multi_compile_instancing
			#pragma editor_sync_compilation

			#pragma multi_compile_fragment _ _DBUFFER_MRT1 _DBUFFER_MRT2 _DBUFFER_MRT3
			#pragma multi_compile _ _DECAL_LAYERS

            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Common.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            #define HAVE_MESH_MODIFICATION
            #define SHADERPASS SHADERPASS_DBUFFER_PROJECTOR

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#if ( UNITY_VERSION >= 60010000 )
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Fog.hlsl"
			#endif
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ProbeVolumeVariants.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DecalInput.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderVariablesDecal.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DBuffer.hlsl"

			#if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#if _RENDER_PASS_ENABLED
			#define GBUFFER3 0
			#define GBUFFER4 1
			#if ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 )
			FRAMEBUFFER_INPUT_X_FLOAT(GBUFFER3);
			#else
			FRAMEBUFFER_INPUT_X_HALF(GBUFFER3);
			#endif
			#if ( UNITY_VERSION >= 60020000 )
			FRAMEBUFFER_INPUT_X_UINT(GBUFFER4);
			#else
			FRAMEBUFFER_INPUT_X_HALF(GBUFFER4);
			#endif
			#endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_TANGENT
			#define ASE_NEEDS_FRAG_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_BITANGENT
			#define ASE_NEEDS_FRAG_OBJECT_POSITION


			struct SurfaceDescription
			{
				float3 BaseColor;
				float Alpha;
				float3 NormalTS;
				float NormalAlpha;
				float Metallic;
				float Occlusion;
				float Smoothness;
				float MAOSAlpha;
			};

			struct Attributes
			{
				float3 positionOS : POSITION;
				float3 normalOS : NORMAL;
				float4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				float4 positionCS : SV_POSITION;
				float4 ase_texcoord : TEXCOORD0;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

            CBUFFER_START(UnityPerMaterial)
			float4 _BaseColorMap_ST;
			float4 _ParallaxMap_ST;
			float4 _BaseColor;
			float3 _EmissiveColor;
			float _Rotation;
			half _EmissiveIntensity;
			float _MaskOpacityChannel;
			half _MaskmapSmoothness;
			half _MaskmapAO;
			half _MaskmapMetal;
			float _DecalMaskMapBlueScale1;
			float _NormalOpacityChannel;
			float _NormalScale;
			float _HeightOffset;
			float _AlbedoAffectEmissive;
			float _HeightScale;
			half _DecalOpacity;
			float _EnableParallax;
			float _ParallaxAmplitude;
			half _FlipbookID;
			half _FlipbookSpeed;
			half _FlipbookRows;
			half _FlipbookColumns;
			float _EnableHeight;
			float _AffectEmission;
			float _DrawOrder;
			float _DecalMeshBiasType;
			float _DecalMeshDepthBias;
			float _DecalMeshViewBias;
			#if defined(DECAL_ANGLE_FADE)
			float _DecalAngleFadeSupported;
			#endif
			UNITY_TEXTURE_STREAMING_DEBUG_VARS;
			CBUFFER_END

            #ifdef SCENEPICKINGPASS
				float4 _SelectionID;
            #endif

            #ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
            #endif

			TEXTURE2D(_BaseColorMap);
			TEXTURE2D(_ParallaxMap);
			SAMPLER(sampler_ParallaxMap);
			SAMPLER(sampler_BaseColorMap);
			TEXTURE2D(_NormalMap);
			SAMPLER(sampler_NormalMap);
			TEXTURE2D(_MaskMap);


			inline float3 POM( TEXTURE2D(heightMap), SAMPLER(samplerheightMap), float2 uvs, float2 dx, float2 dy, float3 normalWorld, float3 viewWorld, float3 viewDirTan, int minSamples, int maxSamples, int sidewallSteps, float parallax, float refPlane, float2 tilling, float2 curv, int index )
			{
				float3 result = 0;
				float stepIndex = 0;
				float numSteps = floor( lerp( (float)maxSamples, (float)minSamples, saturate( dot( normalWorld, viewWorld ) ) ) );
				float layerHeight = 1.0 / numSteps;
				float2 plane = parallax * ( viewDirTan.xy / viewDirTan.z );
				uvs.xy += refPlane * plane;
				float2 deltaTex = -plane * layerHeight;
				float2 prevTexOffset = 0;
				float prevRayZ = 1.0f;
				float prevHeight = 0.0f;
				float2 currTexOffset = deltaTex;
				float currRayZ = 1.0f - layerHeight;
				float currHeight = 0.0f;
				float intersection = 0;
				float2 finalTexOffset = 0;
				while ( stepIndex < numSteps + 1 )
				{
				 	currHeight = SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + currTexOffset, dx, dy ).r;
				 	if ( stepIndex == 0 ) prevHeight = currHeight;
				 	if ( currHeight > currRayZ )
				 	{
				 	 	stepIndex = numSteps + 1;
				 	}
				 	else
				 	{
				 	 	stepIndex++;
				 	 	prevTexOffset = currTexOffset;
				 	 	prevRayZ = currRayZ;
				 	 	prevHeight = currHeight;
				 	 	currTexOffset += deltaTex;
				 	 	currRayZ -= layerHeight;
				 	}
				}
				float sectionSteps = sidewallSteps;
				float sectionIndex = 0;
				float newZ = 0;
				float newHeight = 0;
				while ( sectionIndex < sectionSteps )
				{
				 	intersection = ( prevHeight - prevRayZ ) / ( prevHeight - currHeight + currRayZ - prevRayZ );
				 	finalTexOffset = prevTexOffset + intersection * deltaTex;
				 	newZ = prevRayZ - intersection * layerHeight;
				 	newHeight = SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + finalTexOffset, dx, dy ).r;
				 	if ( newHeight > newZ )
				 	{
				 	 	currTexOffset = finalTexOffset;
				 	 	currHeight = newHeight;
				 	 	currRayZ = newZ;
				 	 	deltaTex = intersection * deltaTex;
				 	 	layerHeight = intersection * layerHeight;
				 	}
				 	else
				 	{
				 	 	prevTexOffset = finalTexOffset;
				 	 	prevHeight = newHeight;
				 	 	prevRayZ = newZ;
				 	 	deltaTex = ( 1 - intersection ) * deltaTex;
				 	 	layerHeight = ( 1 - intersection ) * layerHeight;
				 	}
				 	sectionIndex++;
				}
				float pomAfterH = currHeight - currRayZ;
				float pomBeforeH = prevHeight - prevRayZ;
				float pomCrossZ = currRayZ + ( pomAfterH / max( pomAfterH - pomBeforeH, 1e-5 ) ) * ( prevRayZ - currRayZ );
				float pomDepth = saturate( 1.0 - pomCrossZ );
				return float3( uvs.xy + finalTexOffset, pomDepth );
			}
			
			float _SwitchNormalOpacity( float m_switch, float m_BaseColorMapAlpha, float m_MaskMapBlue )
			{
				if(m_switch ==0)
					return m_BaseColorMapAlpha;
				else if(m_switch ==1)
					return m_MaskMapBlue;
				else
				return float(0);
			}
			
			float _SwitchMaskOpacity( float m_switch, float m_BaseColorMapAlpha, float m_MaskMapBlue )
			{
				if(m_switch ==0)
					return m_BaseColorMapAlpha;
				else if(m_switch ==1)
					return m_MaskMapBlue;
				else
				return float(0);
			}
			

            void GetSurfaceData(SurfaceDescription surfaceDescription, float angleFadeFactor, out DecalSurfaceData surfaceData)
            {
                half4x4 normalToWorld = UNITY_ACCESS_INSTANCED_PROP(Decal, _NormalToWorld);
                half fadeFactor = clamp(normalToWorld[0][3], 0.0f, 1.0f) * angleFadeFactor;
                float2 scale = float2(normalToWorld[3][0], normalToWorld[3][1]);
                float2 offset = float2(normalToWorld[3][2], normalToWorld[3][3]);

                ZERO_INITIALIZE(DecalSurfaceData, surfaceData);
                surfaceData.occlusion = half(1.0);
                surfaceData.smoothness = half(0);

                #ifdef _MATERIAL_AFFECTS_NORMAL
                    surfaceData.normalWS.w = half(1.0);
                #else
                    surfaceData.normalWS.w = half(0.0);
                #endif

                surfaceData.baseColor.xyz = half3(surfaceDescription.BaseColor);
                surfaceData.baseColor.w = half(surfaceDescription.Alpha * fadeFactor);

                #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR)
                    #if defined(_MATERIAL_AFFECTS_NORMAL)
						surfaceData.normalWS.xyz = normalize(mul((half3x3)normalToWorld, surfaceDescription.NormalTS.xyz));
                    #else
						surfaceData.normalWS.xyz = normalize(normalToWorld[2].xyz);
                    #endif
                #elif (SHADERPASS == SHADERPASS_DBUFFER_MESH) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
                    #if defined(_MATERIAL_AFFECTS_NORMAL)
                        float sgn = input.tangentWS.w;
                        float3 bitangent = sgn * cross(input.normalWS.xyz, input.tangentWS.xyz);
                        half3x3 tangentToWorld = half3x3(input.tangentWS.xyz, bitangent.xyz, input.normalWS.xyz);
                        surfaceData.normalWS.xyz = normalize(TransformTangentToWorld(surfaceDescription.NormalTS, tangentToWorld));
                    #else
						surfaceData.normalWS.xyz = normalize(half3(input.normalWS));
                    #endif
                #endif

                surfaceData.normalWS.w = surfaceDescription.NormalAlpha * fadeFactor;

				#if defined( _MATERIAL_AFFECTS_MAOS )
					surfaceData.metallic = half(surfaceDescription.Metallic);
					surfaceData.occlusion = half(surfaceDescription.Occlusion);
					surfaceData.smoothness = half(surfaceDescription.Smoothness);
					surfaceData.MAOSAlpha = half(surfaceDescription.MAOSAlpha * fadeFactor);
				#endif
            }

            #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR)
            #define DECAL_PROJECTOR
            #endif

            #if (SHADERPASS == SHADERPASS_DBUFFER_MESH) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_MESH) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
            #define DECAL_MESH
            #endif

            #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DBUFFER_MESH)
            #define DECAL_DBUFFER
            #endif

            #if (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH)
            #define DECAL_SCREEN_SPACE
            #endif

            #if (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
            #define DECAL_GBUFFER
            #endif

            #if (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_PROJECTOR) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_MESH)
            #define DECAL_FORWARD_EMISSIVE
            #endif

            #if ((!defined(_MATERIAL_AFFECTS_NORMAL) && defined(_MATERIAL_AFFECTS_ALBEDO)) || (defined(_MATERIAL_AFFECTS_NORMAL) && defined(_MATERIAL_AFFECTS_NORMAL_BLEND))) && (defined(DECAL_SCREEN_SPACE) || defined(DECAL_GBUFFER))
            #define DECAL_RECONSTRUCT_NORMAL
            #elif defined(DECAL_ANGLE_FADE)
            #define DECAL_LOAD_NORMAL
            #endif

            #ifdef _DECAL_LAYERS
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareRenderingLayerTexture.hlsl"
            #endif

            #if defined(DECAL_LOAD_NORMAL)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareNormalsTexture.hlsl"
            #endif

            #if defined(DECAL_PROJECTOR) || defined(DECAL_RECONSTRUCT_NORMAL)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"
            #endif

            #ifdef DECAL_MESH
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/DecalMeshBiasTypeEnum.cs.hlsl"
            #endif

            #ifdef DECAL_RECONSTRUCT_NORMAL
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/NormalReconstruction.hlsl"
            #endif

			PackedVaryings Vert(Attributes inputMesh  )
			{
				PackedVaryings packedOutput;
				ZERO_INITIALIZE(PackedVaryings, packedOutput);

				UNITY_SETUP_INSTANCE_ID(inputMesh);
				UNITY_TRANSFER_INSTANCE_ID(inputMesh, packedOutput);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(packedOutput);

				inputMesh.tangentOS = float4( 1, 0, 0, -1 );
				inputMesh.normalOS = float3( 0, 1, 0 );

				packedOutput.ase_texcoord.xy = inputMesh.ase_texcoord.xy;
				
				//setting value to unused interpolator channels and avoid initialization warnings
				packedOutput.ase_texcoord.zw = 0;

				VertexPositionInputs vertexInput = GetVertexPositionInputs(inputMesh.positionOS.xyz);

				float3 positionWS = TransformObjectToWorld(inputMesh.positionOS);
				packedOutput.positionCS = TransformWorldToHClip(positionWS);

				return packedOutput;
			}

			void Frag(PackedVaryings packedInput,
				OUTPUT_DBUFFER(outDBuffer)
				
			)
			{
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(packedInput);
				UNITY_SETUP_INSTANCE_ID(packedInput);

				half angleFadeFactor = 1.0;

            // Only screen space needs flip logic, other passes do not setup needed properties so we skip here
            #if defined(DECAL_SCREEN_SPACE)
				TransformScreenUV(packedInput.positionCS, _ScreenSize.y);
            #endif

            #ifdef _DECAL_LAYERS
            #ifdef _RENDER_PASS_ENABLED
				#if ( UNITY_VERSION >= 60020000 )
				uint surfaceRenderingLayer = LOAD_FRAMEBUFFER_X_INPUT(GBUFFER4, packedInput.positionCS.xy).r;
				#else
				uint surfaceRenderingLayer = DecodeMeshRenderingLayer(LOAD_FRAMEBUFFER_X_INPUT(GBUFFER4, packedInput.positionCS.xy).r);
				#endif
            #else
				uint surfaceRenderingLayer = LoadSceneRenderingLayer(packedInput.positionCS.xy);
            #endif
				#if ( UNITY_VERSION >= 60030000 )
				uint projectorRenderingLayer = asuint(UNITY_ACCESS_INSTANCED_PROP(Decal, _DecalLayerMaskFromDecal));
				#else
				uint projectorRenderingLayer = uint(UNITY_ACCESS_INSTANCED_PROP(Decal, _DecalLayerMaskFromDecal));
				#endif
				clip((surfaceRenderingLayer & projectorRenderingLayer) - 0.1);
            #endif

			#if defined(DECAL_PROJECTOR)
			#if UNITY_REVERSED_Z
			#if _RENDER_PASS_ENABLED
				float depth = LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy).x;
			#else
				float depth = LoadSceneDepth(packedInput.positionCS.xy);
			#endif
			#else
			#if _RENDER_PASS_ENABLED
				float depth = lerp(UNITY_NEAR_CLIP_VALUE, 1, LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy));
			#else
			    // Adjust z to match NDC for OpenGL
				float depth = lerp(UNITY_NEAR_CLIP_VALUE, 1, LoadSceneDepth(packedInput.positionCS.xy));
			#endif
			#endif
			#endif

			#if defined(DECAL_RECONSTRUCT_NORMAL)
				#if defined(_RENDER_PASS_ENABLED) && ( ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 ) )
					half3 normalWS = half3(ReconstructNormalDerivative(packedInput.positionCS.xy, LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy).x));
				#elif defined(_DECAL_NORMAL_BLEND_HIGH)
					half3 normalWS = half3(ReconstructNormalTap9(packedInput.positionCS.xy));
				#elif defined(_DECAL_NORMAL_BLEND_MEDIUM)
					half3 normalWS = half3(ReconstructNormalTap5(packedInput.positionCS.xy));
				#else
					half3 normalWS = half3(ReconstructNormalDerivative(packedInput.positionCS.xy));
				#endif
			#elif defined(DECAL_LOAD_NORMAL)
				#if defined(_RENDER_PASS_ENABLED) && ( ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 ) )
					half3 normalWS = normalize(LOAD_FRAMEBUFFER_X_INPUT(GBUFFER2, packedInput.positionCS.xy).rgb);
				#else
					half3 normalWS = half3(LoadSceneNormals(packedInput.positionCS.xy));
				#endif
			#endif

				float2 positionSS = FoveatedRemapNonUniformToLinearCS(packedInput.positionCS.xy) * _ScreenSize.zw;

				float4 positionCS = ComputeClipSpacePosition( positionSS, depth );
				float4 hpositionVS = mul( UNITY_MATRIX_I_P, positionCS );

				float4 ScreenPosNorm = float4( positionSS, positionCS.zw );
				float4 ClipPos = positionCS * packedInput.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );
				float3 PositionRWS = mul( ( float3x3 )UNITY_MATRIX_I_V, hpositionVS.xyz / hpositionVS.w );
				float3 PositionWS = PositionRWS + _WorldSpaceCameraPos;
				float3 PositionOS = TransformWorldToObject( PositionWS );
				float3 PositionVS = TransformWorldToView( PositionWS );

				float3 positionDS = TransformWorldToObject(PositionWS);
				positionDS = positionDS * float3(1.0, -1.0, 1.0);

				float clipValue = 0.5 - Max3(abs(positionDS).x, abs(positionDS).y, abs(positionDS).z);
				clip(clipValue);

				float2 texCoord = positionDS.xz + float2(0.5, 0.5);

				float4x4 normalToWorld = UNITY_ACCESS_INSTANCED_PROP(Decal, _NormalToWorld);
				float2 scale = float2(normalToWorld[3][0], normalToWorld[3][1]);
				float2 offset = float2(normalToWorld[3][2], normalToWorld[3][3]);
				texCoord.xy = texCoord.xy * scale + offset;

				float2 texCoord0 = texCoord;
				float2 texCoord1 = texCoord;
				float2 texCoord2 = texCoord;
				float2 texCoord3 = texCoord;

				float3 worldTangent = TransformObjectToWorldDir(float3(1, 0, 0));
				float3 worldNormal = TransformObjectToWorldDir(float3(0, 1, 0));
				float3 worldBitangent = TransformObjectToWorldDir(float3(0, 0, 1));

			#ifdef DECAL_ANGLE_FADE
				half2 angleFade = half2(normalToWorld[1][3], normalToWorld[2][3]);
				if (angleFade.y < 0.0f)
				{
					half3 decalNormal = half3(normalToWorld[0].z, normalToWorld[1].z, normalToWorld[2].z);
					half dotAngle = dot(normalWS, decalNormal);
					angleFadeFactor = saturate(angleFade.x + angleFade.y * (dotAngle * (dotAngle - 2.0)));
				}
			#endif

				half3 viewDirectionWS = half3(1.0, 1.0, 1.0);
				DecalSurfaceData surfaceData;

				SurfaceDescription surfaceDescription = (SurfaceDescription)0;

				float temp_output_1307_0 = radians( _Rotation );
				float temp_output_1301_0 = cos( temp_output_1307_0 );
				float2 break1305 = ( texCoord0 - float2( 0.5,0.5 ) );
				float temp_output_1300_0 = sin( temp_output_1307_0 );
				float2 appendResult1295 = (float2(( ( temp_output_1301_0 * break1305.x ) + ( temp_output_1300_0 * break1305.y ) ) , ( ( temp_output_1301_0 * break1305.y ) - ( temp_output_1300_0 * break1305.x ) )));
				float2 temp_output_1353_0 = (_BaseColorMap_ST).xy;
				float2 _Vector0 = float2(0.5,0.5);
				// *** BEGIN Flipbook UV Animation vars ***
				// Total tiles of Flipbook Texture
				float fbtotaltiles1358 = min( _FlipbookColumns * _FlipbookRows, 9.0 + 1 );
				// Offsets for cols and rows of Flipbook Texture
				float fbcolsoffset1358 = 1.0f / _FlipbookColumns;
				float fbrowsoffset1358 = 1.0f / _FlipbookRows;
				// Speed of animation
				float fbspeed1358 = _Time[ 1 ] * _FlipbookSpeed;
				// UV Tiling (col and row offset)
				float2 fbtiling1358 = float2(fbcolsoffset1358, fbrowsoffset1358);
				// UV Offset - calculate current tile linear index, and convert it to (X * coloffset, Y * rowoffset)
				// Calculate current tile linear index
				float fbcurrenttileindex1358 = floor( fmod( fbspeed1358 + _FlipbookID, fbtotaltiles1358) );
				fbcurrenttileindex1358 += ( fbcurrenttileindex1358 < 0) ? fbtotaltiles1358 : 0;
				// Obtain Offset X coordinate from current tile linear index
				float fblinearindextox1358 = round ( fmod ( fbcurrenttileindex1358, _FlipbookColumns ) );
				// Reverse X animation if speed is negative
				fblinearindextox1358 = (_FlipbookSpeed > 0 ? fblinearindextox1358 : (int)_FlipbookColumns - fblinearindextox1358);
				// Multiply Offset X by coloffset
				float fboffsetx1358 = fblinearindextox1358 * fbcolsoffset1358;
				// Obtain Offset Y coordinate from current tile linear index
				float fblinearindextoy1358 = round( fmod( ( fbcurrenttileindex1358 - fblinearindextox1358 ) / _FlipbookColumns, _FlipbookRows ) );
				// Reverse Y to get tiles from Top to Bottom and Reverse Y animation if speed is negative
				fblinearindextoy1358 = (_FlipbookSpeed <  0 ? fblinearindextoy1358 : (int)_FlipbookRows - fblinearindextoy1358);
				// Multiply Offset Y by rowoffset
				float fboffsety1358 = fblinearindextoy1358 * fbrowsoffset1358;
				// UV Offset
				float2 fboffset1358 = float2(fboffsetx1358, fboffsety1358);
				// Flipbook UV
				float2 fbuv1358 = ( ( ( ( appendResult1295 * temp_output_1353_0 ) + float2( 0.5,0.5 ) ) + (_BaseColorMap_ST).zw ) - ( ( ( temp_output_1353_0 / 1.0 ) * _Vector0 ) - _Vector0 ) ) * fbtiling1358 + fboffset1358;
				// *** END Flipbook UV Animation vars ***
				int flipbookFrame1358 = ( ( int )fbcurrenttileindex1358);
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirWS = normalize( ase_viewVectorWS );
				float3 tanToWorld0 = float3( worldTangent.x, worldBitangent.x, worldNormal.x );
				float3 tanToWorld1 = float3( worldTangent.y, worldBitangent.y, worldNormal.y );
				float3 tanToWorld2 = float3( worldTangent.z, worldBitangent.z, worldNormal.z );
				float3 ase_viewVectorTS =  tanToWorld0 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).x + tanToWorld1 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).y  + tanToWorld2 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).z;
				float3 ase_viewDirTS = normalize( ase_viewVectorTS );
				float3 OffsetPOM382 = POM( _ParallaxMap, sampler_ParallaxMap, fbuv1358, ddx( fbuv1358 ), ddy( fbuv1358 ), worldNormal, ase_viewDirWS, ase_viewDirTS, 8, 24, 4, ( _ParallaxAmplitude * 0.01 ), 0, _ParallaxMap_ST.xy, float2( 0, 0 ), 0 );
				float2 lerpResult1376 = lerp( fbuv1358 , OffsetPOM382.xy , _EnableParallax);
				float2 UV1050 = lerpResult1376;
				float2 UV_DDX1265 = ddx( fbuv1358 );
				float2 UV_DDY1266 = ddy( fbuv1358 );
				float4 tex2DNode445 = SAMPLE_TEXTURE2D_GRAD( _BaseColorMap, sampler_BaseColorMap, UV1050, UV_DDX1265, UV_DDY1266 );
				float3 BaseColor554 = ( (tex2DNode445).rgb * (_BaseColor).rgb );
				
				float BaseColorMap_Alpha631 = tex2DNode445.a;
				float temp_output_523_0 = ( BaseColorMap_Alpha631 * ( 1.0 - _DecalOpacity ) );
				float3 temp_output_702_0 = ( PositionOS + float3( 0.5,0.5,0.5 ) );
				float temp_output_698_0 = saturate( ( ( _HeightScale * ( temp_output_702_0 * ( 1.0 - temp_output_702_0 ) ).y ) + _HeightOffset ) );
				float smoothstepResult705 = smoothstep( temp_output_698_0 , ( temp_output_698_0 + 0.001 ) , ( SAMPLE_TEXTURE2D_GRAD( _ParallaxMap, sampler_ParallaxMap, UV1050, UV_DDX1265, UV_DDY1266 ).r * SAMPLE_TEXTURE2D_GRAD( _ParallaxMap, sampler_ParallaxMap, UV1050, UV_DDX1265, UV_DDY1266 ).r ));
				float Height746 = smoothstepResult705;
				float lerpResult1383 = lerp( temp_output_523_0 , ( temp_output_523_0 * Height746 ) , _EnableHeight);
				float Alpha635 = lerpResult1383;
				
				float3 unpack444 = UnpackNormalScale( SAMPLE_TEXTURE2D_GRAD( _NormalMap, sampler_NormalMap, UV1050, UV_DDX1265, UV_DDY1266 ), _NormalScale );
				unpack444.z = lerp( 1, unpack444.z, saturate(_NormalScale) );
				float3 Normal556 = unpack444;
				
				float m_switch857 = _NormalOpacityChannel;
				float m_BaseColorMapAlpha857 = temp_output_523_0;
				float4 tex2DNode607 = SAMPLE_TEXTURE2D_GRAD( _MaskMap, sampler_BaseColorMap, UV1050, UV_DDX1265, UV_DDY1266 );
				float Opacity_Mask632 = tex2DNode607.b;
				float m_MaskMapBlue857 = ( _DecalMaskMapBlueScale1 * Opacity_Mask632 );
				float local_SwitchNormalOpacity857 = _SwitchNormalOpacity( m_switch857 , m_BaseColorMapAlpha857 , m_MaskMapBlue857 );
				float lerpResult1382 = lerp( local_SwitchNormalOpacity857 , ( local_SwitchNormalOpacity857 * Height746 ) , _EnableHeight);
				float Alpha_Normal636 = lerpResult1382;
				
				float Metallic624 = ( _MaskmapMetal * tex2DNode607.r );
				
				float Occlusion626 = saturate( ( ( 1.0 - _MaskmapAO ) * tex2DNode607.g ) );
				
				float Smoothness625 = ( _MaskmapSmoothness * tex2DNode607.a );
				
				float m_switch858 = _MaskOpacityChannel;
				float m_BaseColorMapAlpha858 = temp_output_523_0;
				float m_MaskMapBlue858 = ( _DecalMaskMapBlueScale1 * Opacity_Mask632 );
				float local_SwitchMaskOpacity858 = _SwitchMaskOpacity( m_switch858 , m_BaseColorMapAlpha858 , m_MaskMapBlue858 );
				float lerpResult1381 = lerp( local_SwitchMaskOpacity858 , ( local_SwitchMaskOpacity858 * Height746 ) , _EnableHeight);
				float Alpha_MSO637 = lerpResult1381;
				

				surfaceDescription.BaseColor = BaseColor554;
				surfaceDescription.Alpha = Alpha635;
				surfaceDescription.NormalTS = Normal556;
				surfaceDescription.NormalAlpha = Alpha_Normal636;

			#if defined( _MATERIAL_AFFECTS_MAOS )
				surfaceDescription.Metallic = Metallic624;
				surfaceDescription.Occlusion = Occlusion626;
				surfaceDescription.Smoothness =Smoothness625;
				surfaceDescription.MAOSAlpha = Alpha_MSO637;
			#endif

				GetSurfaceData(surfaceDescription, angleFadeFactor, surfaceData);
				ENCODE_INTO_DBUFFER(surfaceData, outDBuffer);

			}
            ENDHLSL
        }

		
        Pass
        {
			
            Name "DecalProjectorForwardEmissive"
            Tags { "LightMode"="DecalProjectorForwardEmissive" }

			Cull Front
			Blend 0 SrcAlpha One
			ZTest Greater
			ZWrite Off

			HLSLPROGRAM

			#define _MATERIAL_AFFECTS_ALBEDO 1
			#define _MATERIAL_AFFECTS_NORMAL 1
			#define _MATERIAL_AFFECTS_NORMAL_BLEND 1
			#define DECAL_ANGLE_FADE 1
			#define  _MATERIAL_AFFECTS_MAOS 1
			#define _MATERIAL_AFFECTS_EMISSION 1
			#define USE_UNITY_CROSSFADE 1
			#pragma multi_compile_fragment _ LOD_FADE_CROSSFADE
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex Vert
			#pragma fragment Frag
			#pragma multi_compile_instancing
			#pragma editor_sync_compilation

			#pragma multi_compile _ _DECAL_LAYERS

            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Common.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            #define HAVE_MESH_MODIFICATION

            #define SHADERPASS SHADERPASS_FORWARD_EMISSIVE_PROJECTOR

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#if ( UNITY_VERSION >= 60010000 )
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Fog.hlsl"
			#endif
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ProbeVolumeVariants.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DecalInput.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderVariablesDecal.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DBuffer.hlsl"

		    #if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#if _RENDER_PASS_ENABLED
			#define GBUFFER3 0
			#define GBUFFER4 1
			#if ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 )
			FRAMEBUFFER_INPUT_X_FLOAT(GBUFFER3);
			#else
			FRAMEBUFFER_INPUT_X_HALF(GBUFFER3);
			#endif
			#if ( UNITY_VERSION >= 60020000 )
			FRAMEBUFFER_INPUT_X_UINT(GBUFFER4);
			#else
			FRAMEBUFFER_INPUT_X_HALF(GBUFFER4);
			#endif
			#endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_TANGENT
			#define ASE_NEEDS_FRAG_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_BITANGENT
			#define ASE_NEEDS_FRAG_OBJECT_POSITION


			struct SurfaceDescription
			{
				float Alpha;
				float3 Emission;
			};

			struct Attributes
			{
				float3 positionOS : POSITION;
				float3 normalOS : NORMAL;
				float4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				float4 positionCS : SV_POSITION;
				float4 ase_texcoord : TEXCOORD0;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

            CBUFFER_START(UnityPerMaterial)
			float4 _BaseColorMap_ST;
			float4 _ParallaxMap_ST;
			float4 _BaseColor;
			float3 _EmissiveColor;
			float _Rotation;
			half _EmissiveIntensity;
			float _MaskOpacityChannel;
			half _MaskmapSmoothness;
			half _MaskmapAO;
			half _MaskmapMetal;
			float _DecalMaskMapBlueScale1;
			float _NormalOpacityChannel;
			float _NormalScale;
			float _HeightOffset;
			float _AlbedoAffectEmissive;
			float _HeightScale;
			half _DecalOpacity;
			float _EnableParallax;
			float _ParallaxAmplitude;
			half _FlipbookID;
			half _FlipbookSpeed;
			half _FlipbookRows;
			half _FlipbookColumns;
			float _EnableHeight;
			float _AffectEmission;
			float _DrawOrder;
			float _DecalMeshBiasType;
			float _DecalMeshDepthBias;
			float _DecalMeshViewBias;
			#if defined(DECAL_ANGLE_FADE)
			float _DecalAngleFadeSupported;
			#endif
			UNITY_TEXTURE_STREAMING_DEBUG_VARS;
			CBUFFER_END

            #ifdef SCENEPICKINGPASS
				float4 _SelectionID;
            #endif

            #ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
			#endif

			TEXTURE2D(_BaseColorMap);
			TEXTURE2D(_ParallaxMap);
			SAMPLER(sampler_ParallaxMap);
			SAMPLER(sampler_BaseColorMap);
			TEXTURE2D(_EmissiveColorMap);
			SAMPLER(sampler_EmissiveColorMap);


			inline float3 POM( TEXTURE2D(heightMap), SAMPLER(samplerheightMap), float2 uvs, float2 dx, float2 dy, float3 normalWorld, float3 viewWorld, float3 viewDirTan, int minSamples, int maxSamples, int sidewallSteps, float parallax, float refPlane, float2 tilling, float2 curv, int index )
			{
				float3 result = 0;
				float stepIndex = 0;
				float numSteps = floor( lerp( (float)maxSamples, (float)minSamples, saturate( dot( normalWorld, viewWorld ) ) ) );
				float layerHeight = 1.0 / numSteps;
				float2 plane = parallax * ( viewDirTan.xy / viewDirTan.z );
				uvs.xy += refPlane * plane;
				float2 deltaTex = -plane * layerHeight;
				float2 prevTexOffset = 0;
				float prevRayZ = 1.0f;
				float prevHeight = 0.0f;
				float2 currTexOffset = deltaTex;
				float currRayZ = 1.0f - layerHeight;
				float currHeight = 0.0f;
				float intersection = 0;
				float2 finalTexOffset = 0;
				while ( stepIndex < numSteps + 1 )
				{
				 	currHeight = SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + currTexOffset, dx, dy ).r;
				 	if ( stepIndex == 0 ) prevHeight = currHeight;
				 	if ( currHeight > currRayZ )
				 	{
				 	 	stepIndex = numSteps + 1;
				 	}
				 	else
				 	{
				 	 	stepIndex++;
				 	 	prevTexOffset = currTexOffset;
				 	 	prevRayZ = currRayZ;
				 	 	prevHeight = currHeight;
				 	 	currTexOffset += deltaTex;
				 	 	currRayZ -= layerHeight;
				 	}
				}
				float sectionSteps = sidewallSteps;
				float sectionIndex = 0;
				float newZ = 0;
				float newHeight = 0;
				while ( sectionIndex < sectionSteps )
				{
				 	intersection = ( prevHeight - prevRayZ ) / ( prevHeight - currHeight + currRayZ - prevRayZ );
				 	finalTexOffset = prevTexOffset + intersection * deltaTex;
				 	newZ = prevRayZ - intersection * layerHeight;
				 	newHeight = SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + finalTexOffset, dx, dy ).r;
				 	if ( newHeight > newZ )
				 	{
				 	 	currTexOffset = finalTexOffset;
				 	 	currHeight = newHeight;
				 	 	currRayZ = newZ;
				 	 	deltaTex = intersection * deltaTex;
				 	 	layerHeight = intersection * layerHeight;
				 	}
				 	else
				 	{
				 	 	prevTexOffset = finalTexOffset;
				 	 	prevHeight = newHeight;
				 	 	prevRayZ = newZ;
				 	 	deltaTex = ( 1 - intersection ) * deltaTex;
				 	 	layerHeight = ( 1 - intersection ) * layerHeight;
				 	}
				 	sectionIndex++;
				}
				float pomAfterH = currHeight - currRayZ;
				float pomBeforeH = prevHeight - prevRayZ;
				float pomCrossZ = currRayZ + ( pomAfterH / max( pomAfterH - pomBeforeH, 1e-5 ) ) * ( prevRayZ - currRayZ );
				float pomDepth = saturate( 1.0 - pomCrossZ );
				return float3( uvs.xy + finalTexOffset, pomDepth );
			}
			

            void GetSurfaceData(SurfaceDescription surfaceDescription, float angleFadeFactor, out DecalSurfaceData surfaceData)
            {
                half4x4 normalToWorld = UNITY_ACCESS_INSTANCED_PROP(Decal, _NormalToWorld);
                half fadeFactor = clamp(normalToWorld[0][3], 0.0f, 1.0f) * angleFadeFactor;
                float2 scale = float2(normalToWorld[3][0], normalToWorld[3][1]);
                float2 offset = float2(normalToWorld[3][2], normalToWorld[3][3]);

                ZERO_INITIALIZE(DecalSurfaceData, surfaceData);
                surfaceData.occlusion = half(1.0);
                surfaceData.smoothness = half(0);

                #ifdef _MATERIAL_AFFECTS_NORMAL
                    surfaceData.normalWS.w = half(1.0);
                #else
                    surfaceData.normalWS.w = half(0.0);
                #endif

				#if defined( _MATERIAL_AFFECTS_EMISSION )
                	surfaceData.emissive.rgb = half3(surfaceDescription.Emission.rgb * fadeFactor);
				#endif

                surfaceData.baseColor.w = half(surfaceDescription.Alpha * fadeFactor);
            }

            #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR)
            #define DECAL_PROJECTOR
            #endif

            #if (SHADERPASS == SHADERPASS_DBUFFER_MESH) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_MESH) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
            #define DECAL_MESH
            #endif

            #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DBUFFER_MESH)
            #define DECAL_DBUFFER
            #endif

            #if (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH)
            #define DECAL_SCREEN_SPACE
            #endif

            #if (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
            #define DECAL_GBUFFER
            #endif

            #if (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_PROJECTOR) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_MESH)
            #define DECAL_FORWARD_EMISSIVE
            #endif

            #if ((!defined(_MATERIAL_AFFECTS_NORMAL) && defined(_MATERIAL_AFFECTS_ALBEDO)) || (defined(_MATERIAL_AFFECTS_NORMAL) && defined(_MATERIAL_AFFECTS_NORMAL_BLEND))) && (defined(DECAL_SCREEN_SPACE) || defined(DECAL_GBUFFER))
            #define DECAL_RECONSTRUCT_NORMAL
            #elif defined(DECAL_ANGLE_FADE)
            #define DECAL_LOAD_NORMAL
            #endif

            #ifdef _DECAL_LAYERS
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareRenderingLayerTexture.hlsl"
            #endif

            #if defined(DECAL_LOAD_NORMAL)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareNormalsTexture.hlsl"
            #endif

            #if defined(DECAL_PROJECTOR) || defined(DECAL_RECONSTRUCT_NORMAL)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"
            #endif

            #ifdef DECAL_MESH
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/DecalMeshBiasTypeEnum.cs.hlsl"
            #endif

            #ifdef DECAL_RECONSTRUCT_NORMAL
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/NormalReconstruction.hlsl"
            #endif

			PackedVaryings Vert(Attributes inputMesh  )
			{
				PackedVaryings packedOutput;
				ZERO_INITIALIZE(PackedVaryings, packedOutput);

				UNITY_SETUP_INSTANCE_ID(inputMesh);
				UNITY_TRANSFER_INSTANCE_ID(inputMesh, packedOutput);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(packedOutput);

				inputMesh.tangentOS = float4( 1, 0, 0, -1 );
				inputMesh.normalOS = float3( 0, 1, 0 );

				packedOutput.ase_texcoord.xy = inputMesh.ase_texcoord.xy;
				
				//setting value to unused interpolator channels and avoid initialization warnings
				packedOutput.ase_texcoord.zw = 0;

				VertexPositionInputs vertexInput = GetVertexPositionInputs(inputMesh.positionOS.xyz);
				float3 positionWS = TransformObjectToWorld(inputMesh.positionOS);
				packedOutput.positionCS = TransformWorldToHClip(positionWS);

				return packedOutput;
			}

			void Frag(PackedVaryings packedInput,
				out half4 outEmissive : SV_Target0
				
			)
			{
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(packedInput);
				UNITY_SETUP_INSTANCE_ID(packedInput);

				half angleFadeFactor = 1.0;

            // Only screen space needs flip logic, other passes do not setup needed properties so we skip here
            #if defined(DECAL_SCREEN_SPACE)
				TransformScreenUV(packedInput.positionCS, _ScreenSize.y);
            #endif

            #ifdef _DECAL_LAYERS
            #ifdef _RENDER_PASS_ENABLED
				#if ( UNITY_VERSION >= 60020000 )
				uint surfaceRenderingLayer = LOAD_FRAMEBUFFER_X_INPUT(GBUFFER4, packedInput.positionCS.xy).r;
				#else
				uint surfaceRenderingLayer = DecodeMeshRenderingLayer(LOAD_FRAMEBUFFER_X_INPUT(GBUFFER4, packedInput.positionCS.xy).r);
				#endif
            #else
				uint surfaceRenderingLayer = LoadSceneRenderingLayer(packedInput.positionCS.xy);
            #endif
				#if ( UNITY_VERSION >= 60030000 )
				uint projectorRenderingLayer = asuint(UNITY_ACCESS_INSTANCED_PROP(Decal, _DecalLayerMaskFromDecal));
				#else
				uint projectorRenderingLayer = uint(UNITY_ACCESS_INSTANCED_PROP(Decal, _DecalLayerMaskFromDecal));
				#endif
				clip((surfaceRenderingLayer & projectorRenderingLayer) - 0.1);
            #endif

			#if defined(DECAL_PROJECTOR)
			#if UNITY_REVERSED_Z
			#if _RENDER_PASS_ENABLED
				float depth = LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy).x;
			#else
				float depth = LoadSceneDepth(packedInput.positionCS.xy);
			#endif
			#else
			#if _RENDER_PASS_ENABLED
				float depth = lerp(UNITY_NEAR_CLIP_VALUE, 1, LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy));
			#else
			    // Adjust z to match NDC for OpenGL
				float depth = lerp(UNITY_NEAR_CLIP_VALUE, 1, LoadSceneDepth(packedInput.positionCS.xy));
			#endif
			#endif
			#endif

			#if defined(DECAL_RECONSTRUCT_NORMAL)
				#if defined(_RENDER_PASS_ENABLED) && ( ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 ) )
					half3 normalWS = half3(ReconstructNormalDerivative(packedInput.positionCS.xy, LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy).x));
				#elif defined(_DECAL_NORMAL_BLEND_HIGH)
					half3 normalWS = half3(ReconstructNormalTap9(packedInput.positionCS.xy));
				#elif defined(_DECAL_NORMAL_BLEND_MEDIUM)
					half3 normalWS = half3(ReconstructNormalTap5(packedInput.positionCS.xy));
				#else
					half3 normalWS = half3(ReconstructNormalDerivative(packedInput.positionCS.xy));
				#endif
			#elif defined(DECAL_LOAD_NORMAL)
				#if defined(_RENDER_PASS_ENABLED) && ( ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 ) )
					half3 normalWS = normalize(LOAD_FRAMEBUFFER_X_INPUT(GBUFFER2, packedInput.positionCS.xy).rgb);
				#else
					half3 normalWS = half3(LoadSceneNormals(packedInput.positionCS.xy));
				#endif
			#endif

				float2 positionSS = FoveatedRemapNonUniformToLinearCS(packedInput.positionCS.xy) * _ScreenSize.zw;

				float4 positionCS = ComputeClipSpacePosition( positionSS, depth );
				float4 hpositionVS = mul( UNITY_MATRIX_I_P, positionCS );

				float4 ScreenPosNorm = float4( positionSS, positionCS.zw );
				float4 ClipPos = positionCS * packedInput.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );
				float3 PositionRWS = mul( ( float3x3 )UNITY_MATRIX_I_V, hpositionVS.xyz / hpositionVS.w );
				float3 PositionWS = PositionRWS + _WorldSpaceCameraPos;
				float3 PositionOS = TransformWorldToObject( PositionWS );
				float3 PositionVS = TransformWorldToView( PositionWS );

				float3 positionDS = TransformWorldToObject(PositionWS);
				positionDS = positionDS * float3(1.0, -1.0, 1.0);

				float clipValue = 0.5 - Max3(abs(positionDS).x, abs(positionDS).y, abs(positionDS).z);
				clip(clipValue);

				float2 texCoord = positionDS.xz + float2(0.5, 0.5);

				float4x4 normalToWorld = UNITY_ACCESS_INSTANCED_PROP(Decal, _NormalToWorld);
				float2 scale = float2(normalToWorld[3][0], normalToWorld[3][1]);
				float2 offset = float2(normalToWorld[3][2], normalToWorld[3][3]);
				texCoord.xy = texCoord.xy * scale + offset;

			#ifdef DECAL_ANGLE_FADE
				half2 angleFade = half2(normalToWorld[1][3], normalToWorld[2][3]);
				if (angleFade.y < 0.0f)
				{
					half3 decalNormal = half3(normalToWorld[0].z, normalToWorld[1].z, normalToWorld[2].z);
					half dotAngle = dot(normalWS, decalNormal);
					angleFadeFactor = saturate(angleFade.x + angleFade.y * (dotAngle * (dotAngle - 2.0)));
				}
			#endif

				half3 viewDirectionWS = half3(1.0, 1.0, 1.0);
				DecalSurfaceData surfaceData;

				SurfaceDescription surfaceDescription = (SurfaceDescription)0;

				float2 texCoord0 = texCoord;
				float2 texCoord1 = texCoord;
				float2 texCoord2 = texCoord;
				float2 texCoord3 = texCoord;

				float3 worldTangent = TransformObjectToWorldDir(float3(1, 0, 0));
				float3 worldNormal = TransformObjectToWorldDir(float3(0, 1, 0));
				float3 worldBitangent = TransformObjectToWorldDir(float3(0, 0, 1));

				float temp_output_1307_0 = radians( _Rotation );
				float temp_output_1301_0 = cos( temp_output_1307_0 );
				float2 break1305 = ( texCoord0 - float2( 0.5,0.5 ) );
				float temp_output_1300_0 = sin( temp_output_1307_0 );
				float2 appendResult1295 = (float2(( ( temp_output_1301_0 * break1305.x ) + ( temp_output_1300_0 * break1305.y ) ) , ( ( temp_output_1301_0 * break1305.y ) - ( temp_output_1300_0 * break1305.x ) )));
				float2 temp_output_1353_0 = (_BaseColorMap_ST).xy;
				float2 _Vector0 = float2(0.5,0.5);
				// *** BEGIN Flipbook UV Animation vars ***
				// Total tiles of Flipbook Texture
				float fbtotaltiles1358 = min( _FlipbookColumns * _FlipbookRows, 9.0 + 1 );
				// Offsets for cols and rows of Flipbook Texture
				float fbcolsoffset1358 = 1.0f / _FlipbookColumns;
				float fbrowsoffset1358 = 1.0f / _FlipbookRows;
				// Speed of animation
				float fbspeed1358 = _Time[ 1 ] * _FlipbookSpeed;
				// UV Tiling (col and row offset)
				float2 fbtiling1358 = float2(fbcolsoffset1358, fbrowsoffset1358);
				// UV Offset - calculate current tile linear index, and convert it to (X * coloffset, Y * rowoffset)
				// Calculate current tile linear index
				float fbcurrenttileindex1358 = floor( fmod( fbspeed1358 + _FlipbookID, fbtotaltiles1358) );
				fbcurrenttileindex1358 += ( fbcurrenttileindex1358 < 0) ? fbtotaltiles1358 : 0;
				// Obtain Offset X coordinate from current tile linear index
				float fblinearindextox1358 = round ( fmod ( fbcurrenttileindex1358, _FlipbookColumns ) );
				// Reverse X animation if speed is negative
				fblinearindextox1358 = (_FlipbookSpeed > 0 ? fblinearindextox1358 : (int)_FlipbookColumns - fblinearindextox1358);
				// Multiply Offset X by coloffset
				float fboffsetx1358 = fblinearindextox1358 * fbcolsoffset1358;
				// Obtain Offset Y coordinate from current tile linear index
				float fblinearindextoy1358 = round( fmod( ( fbcurrenttileindex1358 - fblinearindextox1358 ) / _FlipbookColumns, _FlipbookRows ) );
				// Reverse Y to get tiles from Top to Bottom and Reverse Y animation if speed is negative
				fblinearindextoy1358 = (_FlipbookSpeed <  0 ? fblinearindextoy1358 : (int)_FlipbookRows - fblinearindextoy1358);
				// Multiply Offset Y by rowoffset
				float fboffsety1358 = fblinearindextoy1358 * fbrowsoffset1358;
				// UV Offset
				float2 fboffset1358 = float2(fboffsetx1358, fboffsety1358);
				// Flipbook UV
				float2 fbuv1358 = ( ( ( ( appendResult1295 * temp_output_1353_0 ) + float2( 0.5,0.5 ) ) + (_BaseColorMap_ST).zw ) - ( ( ( temp_output_1353_0 / 1.0 ) * _Vector0 ) - _Vector0 ) ) * fbtiling1358 + fboffset1358;
				// *** END Flipbook UV Animation vars ***
				int flipbookFrame1358 = ( ( int )fbcurrenttileindex1358);
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirWS = normalize( ase_viewVectorWS );
				float3 tanToWorld0 = float3( worldTangent.x, worldBitangent.x, worldNormal.x );
				float3 tanToWorld1 = float3( worldTangent.y, worldBitangent.y, worldNormal.y );
				float3 tanToWorld2 = float3( worldTangent.z, worldBitangent.z, worldNormal.z );
				float3 ase_viewVectorTS =  tanToWorld0 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).x + tanToWorld1 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).y  + tanToWorld2 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).z;
				float3 ase_viewDirTS = normalize( ase_viewVectorTS );
				float3 OffsetPOM382 = POM( _ParallaxMap, sampler_ParallaxMap, fbuv1358, ddx( fbuv1358 ), ddy( fbuv1358 ), worldNormal, ase_viewDirWS, ase_viewDirTS, 8, 24, 4, ( _ParallaxAmplitude * 0.01 ), 0, _ParallaxMap_ST.xy, float2( 0, 0 ), 0 );
				float2 lerpResult1376 = lerp( fbuv1358 , OffsetPOM382.xy , _EnableParallax);
				float2 UV1050 = lerpResult1376;
				float2 UV_DDX1265 = ddx( fbuv1358 );
				float2 UV_DDY1266 = ddy( fbuv1358 );
				float4 tex2DNode445 = SAMPLE_TEXTURE2D_GRAD( _BaseColorMap, sampler_BaseColorMap, UV1050, UV_DDX1265, UV_DDY1266 );
				float BaseColorMap_Alpha631 = tex2DNode445.a;
				float temp_output_523_0 = ( BaseColorMap_Alpha631 * ( 1.0 - _DecalOpacity ) );
				float3 temp_output_702_0 = ( PositionOS + float3( 0.5,0.5,0.5 ) );
				float temp_output_698_0 = saturate( ( ( _HeightScale * ( temp_output_702_0 * ( 1.0 - temp_output_702_0 ) ).y ) + _HeightOffset ) );
				float smoothstepResult705 = smoothstep( temp_output_698_0 , ( temp_output_698_0 + 0.001 ) , ( SAMPLE_TEXTURE2D_GRAD( _ParallaxMap, sampler_ParallaxMap, UV1050, UV_DDX1265, UV_DDY1266 ).r * SAMPLE_TEXTURE2D_GRAD( _ParallaxMap, sampler_ParallaxMap, UV1050, UV_DDX1265, UV_DDY1266 ).r ));
				float Height746 = smoothstepResult705;
				float lerpResult1383 = lerp( temp_output_523_0 , ( temp_output_523_0 * Height746 ) , _EnableHeight);
				float Alpha635 = lerpResult1383;
				
				float3 color1480 = IsGammaSpace() ? float3( 0, 0, 0 ) : float3( 0, 0, 0 );
				float2 UV_Parallax_Off1456 = fbuv1358;
				float3 BaseColor554 = ( (tex2DNode445).rgb * (_BaseColor).rgb );
				float temp_output_2_0_g61768 = _AlbedoAffectEmissive;
				float temp_output_3_0_g61768 = ( 1.0 - temp_output_2_0_g61768 );
				float3 appendResult7_g61768 = (float3(temp_output_3_0_g61768 , temp_output_3_0_g61768 , temp_output_3_0_g61768));
				float3 lerpResult1479 = lerp( color1480 , ( (SAMPLE_TEXTURE2D_GRAD( _EmissiveColorMap, sampler_EmissiveColorMap, UV_Parallax_Off1456, UV_DDX1265, UV_DDY1266 )).rgb * ( ( _EmissiveColor * _EmissiveIntensity ) * ( ( BaseColor554 * temp_output_2_0_g61768 ) + appendResult7_g61768 ) ) ) , _AffectEmission);
				float3 Emissive558 = lerpResult1479;
				

				surfaceDescription.Alpha = Alpha635;

			#if defined( _MATERIAL_AFFECTS_EMISSION )
				surfaceDescription.Emission = Emissive558;
			#endif

				GetSurfaceData( surfaceDescription, angleFadeFactor, surfaceData);

				outEmissive.rgb = surfaceData.emissive * GetCurrentExposureMultiplier();
				outEmissive.a = surfaceData.baseColor.a;

			}
            ENDHLSL
        }

		
        Pass
        {
			
            Name "DecalScreenSpaceProjector"
            Tags { "LightMode"="DecalScreenSpaceProjector" }

			Cull Front
			Blend SrcAlpha OneMinusSrcAlpha
			ZTest Greater
			ZWrite Off

			HLSLPROGRAM

			#define _MATERIAL_AFFECTS_ALBEDO 1
			#define _MATERIAL_AFFECTS_NORMAL 1
			#define _MATERIAL_AFFECTS_NORMAL_BLEND 1
			#define DECAL_ANGLE_FADE 1
			#define  _MATERIAL_AFFECTS_MAOS 1
			#define _MATERIAL_AFFECTS_EMISSION 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex Vert
			#pragma fragment Frag
			#pragma multi_compile_instancing
			#if ( UNITY_VERSION < 60010000 )
			#pragma multi_compile_fog
			#endif
			#pragma editor_sync_compilation

			#pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
			#if ( UNITY_VERSION >= 60030000 )
			#pragma multi_compile_fragment _ _SCREEN_SPACE_IRRADIANCE
			#endif
			#pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
			#pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
            #pragma multi_compile_fragment _ _SHADOWS_SOFT _SHADOWS_SOFT_LOW _SHADOWS_SOFT_MEDIUM _SHADOWS_SOFT_HIGH
			#if ( UNITY_VERSION >= 60010000 )
			#pragma multi_compile _ _CLUSTER_LIGHT_LOOP
			#else
			#pragma multi_compile _ _FORWARD_PLUS
			#endif
			#pragma multi_compile_fragment _ _LIGHT_COOKIES
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#pragma multi_compile _DECAL_NORMAL_BLEND_LOW _DECAL_NORMAL_BLEND_MEDIUM _DECAL_NORMAL_BLEND_HIGH
			#pragma multi_compile _ _DECAL_LAYERS

            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Common.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            #define ATTRIBUTES_NEED_NORMAL
			#define ATTRIBUTES_NEED_TEXCOORD0
            #define VARYINGS_NEED_NORMAL_WS
			#define VARYINGS_NEED_TEXCOORD0
            #define VARYINGS_NEED_VIEWDIRECTION_WS
            #define VARYINGS_NEED_FOG_AND_VERTEX_LIGHT
            #define VARYINGS_NEED_SH
            #define VARYINGS_NEED_STATIC_LIGHTMAP_UV
            #define VARYINGS_NEED_DYNAMIC_LIGHTMAP_UV

            #define HAVE_MESH_MODIFICATION

            #define SHADERPASS SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#if ( UNITY_VERSION >= 60010000 )
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Fog.hlsl"
			#endif
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ProbeVolumeVariants.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DecalInput.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderVariablesDecal.hlsl"

		    #if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#if _RENDER_PASS_ENABLED
			#define GBUFFER3 0
			#define GBUFFER4 1
			#if ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 )
			FRAMEBUFFER_INPUT_X_FLOAT(GBUFFER3);
			#else
			FRAMEBUFFER_INPUT_X_HALF(GBUFFER3);
			#endif
			#if ( UNITY_VERSION >= 60020000 )
			FRAMEBUFFER_INPUT_X_UINT(GBUFFER4);
			#else
			FRAMEBUFFER_INPUT_X_HALF(GBUFFER4);
			#endif
			#endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_WORLD_VIEW_DIR
			#define ASE_NEEDS_FRAG_WORLD_VIEW_DIR
			#define ASE_NEEDS_FRAG_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_TANGENT
			#define ASE_NEEDS_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_BITANGENT
			#define ASE_NEEDS_FRAG_OBJECT_POSITION


			struct SurfaceDescription
			{
				float3 BaseColor;
				float Alpha;
				float3 NormalTS;
				float NormalAlpha;
				float Metallic;
				float Occlusion;
				float Smoothness;
				float MAOSAlpha;
				float3 Emission;
			};

			struct Attributes
			{
				float3 positionOS : POSITION;
				float3 normalOS : NORMAL;
				float4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				float4 positionCS : SV_POSITION;
				float3 normalWS : TEXCOORD0;
				float3 viewDirectionWS : TEXCOORD1;
				float4 lightmapUVs : TEXCOORD2; // @diogo: packs both static (xy) and dynamic (zw)
				float3 sh : TEXCOORD3;
				float4 fogFactorAndVertexLight : TEXCOORD4;
				#ifdef USE_APV_PROBE_OCCLUSION
					float4 probeOcclusion : TEXCOORD5;
				#endif
				float4 ase_texcoord6 : TEXCOORD6;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

            CBUFFER_START(UnityPerMaterial)
			float4 _BaseColorMap_ST;
			float4 _ParallaxMap_ST;
			float4 _BaseColor;
			float3 _EmissiveColor;
			float _Rotation;
			half _EmissiveIntensity;
			float _MaskOpacityChannel;
			half _MaskmapSmoothness;
			half _MaskmapAO;
			half _MaskmapMetal;
			float _DecalMaskMapBlueScale1;
			float _NormalOpacityChannel;
			float _NormalScale;
			float _HeightOffset;
			float _AlbedoAffectEmissive;
			float _HeightScale;
			half _DecalOpacity;
			float _EnableParallax;
			float _ParallaxAmplitude;
			half _FlipbookID;
			half _FlipbookSpeed;
			half _FlipbookRows;
			half _FlipbookColumns;
			float _EnableHeight;
			float _AffectEmission;
			float _DrawOrder;
			float _DecalMeshBiasType;
			float _DecalMeshDepthBias;
			float _DecalMeshViewBias;
			#if defined(DECAL_ANGLE_FADE)
			float _DecalAngleFadeSupported;
			#endif
			UNITY_TEXTURE_STREAMING_DEBUG_VARS;
			CBUFFER_END

            #ifdef SCENEPICKINGPASS
				float4 _SelectionID;
            #endif

            #ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
            #endif

			TEXTURE2D(_BaseColorMap);
			TEXTURE2D(_ParallaxMap);
			SAMPLER(sampler_ParallaxMap);
			SAMPLER(sampler_BaseColorMap);
			TEXTURE2D(_NormalMap);
			SAMPLER(sampler_NormalMap);
			TEXTURE2D(_MaskMap);
			TEXTURE2D(_EmissiveColorMap);
			SAMPLER(sampler_EmissiveColorMap);


			inline float3 POM( TEXTURE2D(heightMap), SAMPLER(samplerheightMap), float2 uvs, float2 dx, float2 dy, float3 normalWorld, float3 viewWorld, float3 viewDirTan, int minSamples, int maxSamples, int sidewallSteps, float parallax, float refPlane, float2 tilling, float2 curv, int index )
			{
				float3 result = 0;
				float stepIndex = 0;
				float numSteps = floor( lerp( (float)maxSamples, (float)minSamples, saturate( dot( normalWorld, viewWorld ) ) ) );
				float layerHeight = 1.0 / numSteps;
				float2 plane = parallax * ( viewDirTan.xy / viewDirTan.z );
				uvs.xy += refPlane * plane;
				float2 deltaTex = -plane * layerHeight;
				float2 prevTexOffset = 0;
				float prevRayZ = 1.0f;
				float prevHeight = 0.0f;
				float2 currTexOffset = deltaTex;
				float currRayZ = 1.0f - layerHeight;
				float currHeight = 0.0f;
				float intersection = 0;
				float2 finalTexOffset = 0;
				while ( stepIndex < numSteps + 1 )
				{
				 	currHeight = SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + currTexOffset, dx, dy ).r;
				 	if ( stepIndex == 0 ) prevHeight = currHeight;
				 	if ( currHeight > currRayZ )
				 	{
				 	 	stepIndex = numSteps + 1;
				 	}
				 	else
				 	{
				 	 	stepIndex++;
				 	 	prevTexOffset = currTexOffset;
				 	 	prevRayZ = currRayZ;
				 	 	prevHeight = currHeight;
				 	 	currTexOffset += deltaTex;
				 	 	currRayZ -= layerHeight;
				 	}
				}
				float sectionSteps = sidewallSteps;
				float sectionIndex = 0;
				float newZ = 0;
				float newHeight = 0;
				while ( sectionIndex < sectionSteps )
				{
				 	intersection = ( prevHeight - prevRayZ ) / ( prevHeight - currHeight + currRayZ - prevRayZ );
				 	finalTexOffset = prevTexOffset + intersection * deltaTex;
				 	newZ = prevRayZ - intersection * layerHeight;
				 	newHeight = SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + finalTexOffset, dx, dy ).r;
				 	if ( newHeight > newZ )
				 	{
				 	 	currTexOffset = finalTexOffset;
				 	 	currHeight = newHeight;
				 	 	currRayZ = newZ;
				 	 	deltaTex = intersection * deltaTex;
				 	 	layerHeight = intersection * layerHeight;
				 	}
				 	else
				 	{
				 	 	prevTexOffset = finalTexOffset;
				 	 	prevHeight = newHeight;
				 	 	prevRayZ = newZ;
				 	 	deltaTex = ( 1 - intersection ) * deltaTex;
				 	 	layerHeight = ( 1 - intersection ) * layerHeight;
				 	}
				 	sectionIndex++;
				}
				float pomAfterH = currHeight - currRayZ;
				float pomBeforeH = prevHeight - prevRayZ;
				float pomCrossZ = currRayZ + ( pomAfterH / max( pomAfterH - pomBeforeH, 1e-5 ) ) * ( prevRayZ - currRayZ );
				float pomDepth = saturate( 1.0 - pomCrossZ );
				return float3( uvs.xy + finalTexOffset, pomDepth );
			}
			
			float _SwitchNormalOpacity( float m_switch, float m_BaseColorMapAlpha, float m_MaskMapBlue )
			{
				if(m_switch ==0)
					return m_BaseColorMapAlpha;
				else if(m_switch ==1)
					return m_MaskMapBlue;
				else
				return float(0);
			}
			
			float _SwitchMaskOpacity( float m_switch, float m_BaseColorMapAlpha, float m_MaskMapBlue )
			{
				if(m_switch ==0)
					return m_BaseColorMapAlpha;
				else if(m_switch ==1)
					return m_MaskMapBlue;
				else
				return float(0);
			}
			

            void GetSurfaceData(SurfaceDescription surfaceDescription, float angleFadeFactor, out DecalSurfaceData surfaceData)
            {
                half4x4 normalToWorld = UNITY_ACCESS_INSTANCED_PROP(Decal, _NormalToWorld);
                half fadeFactor = clamp(normalToWorld[0][3], 0.0f, 1.0f) * angleFadeFactor;
                float2 scale = float2(normalToWorld[3][0], normalToWorld[3][1]);
                float2 offset = float2(normalToWorld[3][2], normalToWorld[3][3]);

                ZERO_INITIALIZE(DecalSurfaceData, surfaceData);
                surfaceData.occlusion = half(1.0);
                surfaceData.smoothness = half(0);

                #ifdef _MATERIAL_AFFECTS_NORMAL
                    surfaceData.normalWS.w = half(1.0);
                #else
                    surfaceData.normalWS.w = half(0.0);
                #endif

				#if defined( _MATERIAL_AFFECTS_EMISSION )
                	surfaceData.emissive.rgb = half3(surfaceDescription.Emission.rgb * fadeFactor);
				#endif

                surfaceData.baseColor.xyz = half3(surfaceDescription.BaseColor);
                surfaceData.baseColor.w = half(surfaceDescription.Alpha * fadeFactor);

                #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR)
                    #if defined(_MATERIAL_AFFECTS_NORMAL)
						surfaceData.normalWS.xyz = normalize(mul((half3x3)normalToWorld, surfaceDescription.NormalTS.xyz));
                    #else
						surfaceData.normalWS.xyz = normalize(normalToWorld[2].xyz);
                    #endif
                #elif (SHADERPASS == SHADERPASS_DBUFFER_MESH) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
                    #if defined(_MATERIAL_AFFECTS_NORMAL)
                        float sgn = input.tangentWS.w;
                        float3 bitangent = sgn * cross(input.normalWS.xyz, input.tangentWS.xyz);
                        half3x3 tangentToWorld = half3x3(input.tangentWS.xyz, bitangent.xyz, input.normalWS.xyz);
                        surfaceData.normalWS.xyz = normalize(TransformTangentToWorld(surfaceDescription.NormalTS, tangentToWorld));
                    #else
						surfaceData.normalWS.xyz = normalize(half3(input.normalWS));
                    #endif
                #endif

                surfaceData.normalWS.w = surfaceDescription.NormalAlpha * fadeFactor;

				#if defined( _MATERIAL_AFFECTS_MAOS )
					surfaceData.metallic = half(surfaceDescription.Metallic);
					surfaceData.occlusion = half(surfaceDescription.Occlusion);
					surfaceData.smoothness = half(surfaceDescription.Smoothness);
					surfaceData.MAOSAlpha = half(surfaceDescription.MAOSAlpha * fadeFactor);
				#endif
            }

            #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR)
            #define DECAL_PROJECTOR
            #endif

            #if (SHADERPASS == SHADERPASS_DBUFFER_MESH) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_MESH) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
            #define DECAL_MESH
            #endif

            #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DBUFFER_MESH)
            #define DECAL_DBUFFER
            #endif

            #if (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH)
            #define DECAL_SCREEN_SPACE
            #endif

            #if (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
            #define DECAL_GBUFFER
            #endif

            #if (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_PROJECTOR) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_MESH)
            #define DECAL_FORWARD_EMISSIVE
            #endif

            #if ((!defined(_MATERIAL_AFFECTS_NORMAL) && defined(_MATERIAL_AFFECTS_ALBEDO)) || (defined(_MATERIAL_AFFECTS_NORMAL) && defined(_MATERIAL_AFFECTS_NORMAL_BLEND))) && (defined(DECAL_SCREEN_SPACE) || defined(DECAL_GBUFFER))
            #define DECAL_RECONSTRUCT_NORMAL
            #elif defined(DECAL_ANGLE_FADE)
            #define DECAL_LOAD_NORMAL
            #endif

            #ifdef _DECAL_LAYERS
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareRenderingLayerTexture.hlsl"
            #endif

            #if defined(DECAL_LOAD_NORMAL)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareNormalsTexture.hlsl"
            #endif

            #if defined(DECAL_PROJECTOR) || defined(DECAL_RECONSTRUCT_NORMAL)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"
            #endif

            #ifdef DECAL_MESH
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/DecalMeshBiasTypeEnum.cs.hlsl"
            #endif

            #ifdef DECAL_RECONSTRUCT_NORMAL
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/NormalReconstruction.hlsl"
            #endif

			void InitializeInputData(PackedVaryings input, float3 positionWS, half3 normalWS, half3 viewDirectionWS, out InputData inputData)
			{
				inputData = (InputData)0;

				inputData.positionWS = positionWS;
				inputData.normalWS = normalWS;
				inputData.viewDirectionWS = viewDirectionWS;
				inputData.shadowCoord = float4(0, 0, 0, 0);

				#ifdef VARYINGS_NEED_FOG_AND_VERTEX_LIGHT
					inputData.fogCoord = InitializeInputDataFog(float4(positionWS, 1.0), input.fogFactorAndVertexLight.x);
					inputData.vertexLighting = input.fogFactorAndVertexLight.yzw;
				#endif

				#if defined(_SCREEN_SPACE_IRRADIANCE) && ( UNITY_VERSION >= 60030000 )
					inputData.bakedGI = SAMPLE_GI(_ScreenSpaceIrradiance, input.positionCS.xy);
				#elif defined(VARYINGS_NEED_DYNAMIC_LIGHTMAP_UV) && defined(DYNAMICLIGHTMAP_ON)
					inputData.bakedGI = SAMPLE_GI(input.lightmapUVs.xy, input.lightmapUVs.zw, half3(input.sh), normalWS);
					#if defined(VARYINGS_NEED_STATIC_LIGHTMAP_UV)
					inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUVs.xy);
					#endif
				#elif defined(VARYINGS_NEED_STATIC_LIGHTMAP_UV)
				#if !defined(LIGHTMAP_ON) && (defined(PROBE_VOLUMES_L1) || defined(PROBE_VOLUMES_L2))
    				inputData.bakedGI = SAMPLE_GI(input.sh,
					GetAbsolutePositionWS(inputData.positionWS),
					inputData.normalWS,
					inputData.viewDirectionWS,
					input.positionCS.xy,
					input.probeOcclusion,
					inputData.shadowMask);
				#else
					inputData.bakedGI = SAMPLE_GI(input.lightmapUVs.xy, half3(input.sh), normalWS);
					#if defined(VARYINGS_NEED_STATIC_LIGHTMAP_UV)
					inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUVs.xy);
					#endif
				#endif
				#endif

				#if defined(DEBUG_DISPLAY)
					#if defined(VARYINGS_NEED_DYNAMIC_LIGHTMAP_UV) && defined(DYNAMICLIGHTMAP_ON)
						inputData.dynamicLightmapUV = input.lightmapUVs.zw;
					#endif
					#if defined(VARYINGS_NEED_STATIC_LIGHTMAP_UV) && defined(LIGHTMAP_ON)
						inputData.staticLightmapUV = input.lightmapUVs.xy;
					#elif defined(VARYINGS_NEED_SH)
						inputData.vertexSH = input.sh;
					#endif
					#if defined(USE_APV_PROBE_OCCLUSION)
						inputData.probeOcclusion = input.probeOcclusion;
					#endif
				#endif

				inputData.normalizedScreenSpaceUV = GetNormalizedScreenSpaceUV(input.positionCS);
			}

			void GetSurface(DecalSurfaceData decalSurfaceData, inout SurfaceData surfaceData)
			{
				surfaceData.albedo = decalSurfaceData.baseColor.rgb;
				surfaceData.metallic = saturate(decalSurfaceData.metallic);
				surfaceData.specular = 0;
				surfaceData.smoothness = saturate(decalSurfaceData.smoothness);
				surfaceData.occlusion = decalSurfaceData.occlusion;
				surfaceData.emission = decalSurfaceData.emissive;
				surfaceData.alpha = saturate(decalSurfaceData.baseColor.w);
				surfaceData.clearCoatMask = 0;
				surfaceData.clearCoatSmoothness = 1;
			}

			PackedVaryings Vert(Attributes inputMesh  )
			{
				PackedVaryings packedOutput;
				ZERO_INITIALIZE(PackedVaryings, packedOutput);

				UNITY_SETUP_INSTANCE_ID(inputMesh);
				UNITY_TRANSFER_INSTANCE_ID(inputMesh, packedOutput);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(packedOutput);

				inputMesh.tangentOS = float4( 1, 0, 0, -1 );
				inputMesh.normalOS = float3( 0, 1, 0 );

				packedOutput.ase_texcoord6.xy = inputMesh.ase_texcoord.xy;
				
				//setting value to unused interpolator channels and avoid initialization warnings
				packedOutput.ase_texcoord6.zw = 0;

				VertexPositionInputs vertexInput = GetVertexPositionInputs(inputMesh.positionOS.xyz);
				float3 positionWS = TransformObjectToWorld(inputMesh.positionOS);

				float3 normalWS = TransformObjectToWorldNormal(inputMesh.normalOS);

				packedOutput.positionCS = TransformWorldToHClip(positionWS);

				half fogFactor = 0;
				#if !defined(_FOG_FRAGMENT)
					fogFactor = ComputeFogFactor(packedOutput.positionCS.z);
				#endif
				half3 vertexLight = VertexLighting(positionWS, normalWS);
				packedOutput.fogFactorAndVertexLight = half4(fogFactor, vertexLight);

				packedOutput.normalWS.xyz =  normalWS;
				packedOutput.viewDirectionWS.xyz =  GetWorldSpaceViewDir(positionWS);

				#if defined(LIGHTMAP_ON)
					OUTPUT_LIGHTMAP_UV(inputMesh.uv1, unity_LightmapST, packedOutput.lightmapUVs.xy);
				#endif

				#if defined(DYNAMICLIGHTMAP_ON)
					packedOutput.lightmapUVs.zw = inputMesh.uv2.xy * unity_DynamicLightmapST.xy + unity_DynamicLightmapST.zw;
				#endif

				#if !defined(LIGHTMAP_ON)
					packedOutput.sh.xyz =  float3(SampleSHVertex(half3(normalWS)));
				#endif

				return packedOutput;
			}

			void Frag(PackedVaryings packedInput,
				out half4 outColor : SV_Target0
				
			)
			{
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(packedInput);
				UNITY_SETUP_INSTANCE_ID(packedInput);

				half angleFadeFactor = 1.0;

            // Only screen space needs flip logic, other passes do not setup needed properties so we skip here
			// to-do check DecalScreenSpaceProjector pass
            //#if defined(DECAL_SCREEN_SPACE)
				//TransformScreenUV(packedInput.positionCS, _ScreenSize.y);
            //#endif

            #ifdef _DECAL_LAYERS
            #ifdef _RENDER_PASS_ENABLED
				#if ( UNITY_VERSION >= 60020000 )
				uint surfaceRenderingLayer = LOAD_FRAMEBUFFER_X_INPUT(GBUFFER4, packedInput.positionCS.xy).r;
				#else
				uint surfaceRenderingLayer = DecodeMeshRenderingLayer(LOAD_FRAMEBUFFER_X_INPUT(GBUFFER4, packedInput.positionCS.xy).r);
				#endif
            #else
				uint surfaceRenderingLayer = LoadSceneRenderingLayer(packedInput.positionCS.xy);
            #endif
				#if ( UNITY_VERSION >= 60030000 )
				uint projectorRenderingLayer = asuint(UNITY_ACCESS_INSTANCED_PROP(Decal, _DecalLayerMaskFromDecal));
				#else
				uint projectorRenderingLayer = uint(UNITY_ACCESS_INSTANCED_PROP(Decal, _DecalLayerMaskFromDecal));
				#endif
				clip((surfaceRenderingLayer & projectorRenderingLayer) - 0.1);
            #endif

			#if defined(DECAL_PROJECTOR)
			#if UNITY_REVERSED_Z
			#if _RENDER_PASS_ENABLED
				float depth = LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy).x;
			#else
				float depth = LoadSceneDepth(packedInput.positionCS.xy);
			#endif
			#else
			#if _RENDER_PASS_ENABLED
				float depth = lerp(UNITY_NEAR_CLIP_VALUE, 1, LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy));
			#else
			    // Adjust z to match NDC for OpenGL
				float depth = lerp(UNITY_NEAR_CLIP_VALUE, 1, LoadSceneDepth(packedInput.positionCS.xy));
			#endif
			#endif
			#endif

			#if defined(DECAL_RECONSTRUCT_NORMAL)
				#if defined(_RENDER_PASS_ENABLED) && ( ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 ) )
					half3 normalWS = half3(ReconstructNormalDerivative(packedInput.positionCS.xy, LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy).x));
				#elif defined(_DECAL_NORMAL_BLEND_HIGH)
					half3 normalWS = half3(ReconstructNormalTap9(packedInput.positionCS.xy));
				#elif defined(_DECAL_NORMAL_BLEND_MEDIUM)
					half3 normalWS = half3(ReconstructNormalTap5(packedInput.positionCS.xy));
				#else
					half3 normalWS = half3(ReconstructNormalDerivative(packedInput.positionCS.xy));
				#endif
			#elif defined(DECAL_LOAD_NORMAL)
				#if defined(_RENDER_PASS_ENABLED) && ( ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 ) )
					half3 normalWS = normalize(LOAD_FRAMEBUFFER_X_INPUT(GBUFFER2, packedInput.positionCS.xy).rgb);
				#else
					half3 normalWS = half3(LoadSceneNormals(packedInput.positionCS.xy));
				#endif
			#endif

				float2 positionSS = FoveatedRemapNonUniformToLinearCS(packedInput.positionCS.xy) * _ScreenSize.zw;

				float4 positionCS = ComputeClipSpacePosition( positionSS, depth );
				float4 hpositionVS = mul( UNITY_MATRIX_I_P, positionCS );

				float4 ScreenPosNorm = float4( positionSS, positionCS.zw );
				float4 ClipPos = positionCS * packedInput.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );
				float3 PositionRWS = mul( ( float3x3 )UNITY_MATRIX_I_V, hpositionVS.xyz / hpositionVS.w );
				float3 PositionWS = PositionRWS + _WorldSpaceCameraPos;
				float3 PositionOS = TransformWorldToObject( PositionWS );
				float3 PositionVS = TransformWorldToView( PositionWS );

				float3 positionDS = TransformWorldToObject(PositionWS);
				positionDS = positionDS * float3(1.0, -1.0, 1.0);

				float clipValue = 0.5 - Max3(abs(positionDS).x, abs(positionDS).y, abs(positionDS).z);
				clip(clipValue);

				float2 texCoord = positionDS.xz + float2(0.5, 0.5);

				float4x4 normalToWorld = UNITY_ACCESS_INSTANCED_PROP(Decal, _NormalToWorld);
				float2 scale = float2(normalToWorld[3][0], normalToWorld[3][1]);
				float2 offset = float2(normalToWorld[3][2], normalToWorld[3][3]);
				texCoord.xy = texCoord.xy * scale + offset;

				float2 texCoord0 = texCoord;
				float2 texCoord1 = texCoord;
				float2 texCoord2 = texCoord;
				float2 texCoord3 = texCoord;

				float3 worldTangent = TransformObjectToWorldDir(float3(1, 0, 0));
				float3 worldNormal = TransformObjectToWorldDir(float3(0, 1, 0));
				float3 worldBitangent = TransformObjectToWorldDir(float3(0, 0, 1));

			#ifdef DECAL_ANGLE_FADE
				half2 angleFade = half2(normalToWorld[1][3], normalToWorld[2][3]);
				if (angleFade.y < 0.0f)
				{
					half3 decalNormal = half3(normalToWorld[0].z, normalToWorld[1].z, normalToWorld[2].z);
					half dotAngle = dot(normalWS, decalNormal);
					angleFadeFactor = saturate(angleFade.x + angleFade.y * (dotAngle * (dotAngle - 2.0)));
				}
			#endif

				half3 viewDirectionWS = half3(packedInput.viewDirectionWS);

				DecalSurfaceData surfaceData;

				float temp_output_1307_0 = radians( _Rotation );
				float temp_output_1301_0 = cos( temp_output_1307_0 );
				float2 break1305 = ( texCoord0 - float2( 0.5,0.5 ) );
				float temp_output_1300_0 = sin( temp_output_1307_0 );
				float2 appendResult1295 = (float2(( ( temp_output_1301_0 * break1305.x ) + ( temp_output_1300_0 * break1305.y ) ) , ( ( temp_output_1301_0 * break1305.y ) - ( temp_output_1300_0 * break1305.x ) )));
				float2 temp_output_1353_0 = (_BaseColorMap_ST).xy;
				float2 _Vector0 = float2(0.5,0.5);
				// *** BEGIN Flipbook UV Animation vars ***
				// Total tiles of Flipbook Texture
				float fbtotaltiles1358 = min( _FlipbookColumns * _FlipbookRows, 9.0 + 1 );
				// Offsets for cols and rows of Flipbook Texture
				float fbcolsoffset1358 = 1.0f / _FlipbookColumns;
				float fbrowsoffset1358 = 1.0f / _FlipbookRows;
				// Speed of animation
				float fbspeed1358 = _Time[ 1 ] * _FlipbookSpeed;
				// UV Tiling (col and row offset)
				float2 fbtiling1358 = float2(fbcolsoffset1358, fbrowsoffset1358);
				// UV Offset - calculate current tile linear index, and convert it to (X * coloffset, Y * rowoffset)
				// Calculate current tile linear index
				float fbcurrenttileindex1358 = floor( fmod( fbspeed1358 + _FlipbookID, fbtotaltiles1358) );
				fbcurrenttileindex1358 += ( fbcurrenttileindex1358 < 0) ? fbtotaltiles1358 : 0;
				// Obtain Offset X coordinate from current tile linear index
				float fblinearindextox1358 = round ( fmod ( fbcurrenttileindex1358, _FlipbookColumns ) );
				// Reverse X animation if speed is negative
				fblinearindextox1358 = (_FlipbookSpeed > 0 ? fblinearindextox1358 : (int)_FlipbookColumns - fblinearindextox1358);
				// Multiply Offset X by coloffset
				float fboffsetx1358 = fblinearindextox1358 * fbcolsoffset1358;
				// Obtain Offset Y coordinate from current tile linear index
				float fblinearindextoy1358 = round( fmod( ( fbcurrenttileindex1358 - fblinearindextox1358 ) / _FlipbookColumns, _FlipbookRows ) );
				// Reverse Y to get tiles from Top to Bottom and Reverse Y animation if speed is negative
				fblinearindextoy1358 = (_FlipbookSpeed <  0 ? fblinearindextoy1358 : (int)_FlipbookRows - fblinearindextoy1358);
				// Multiply Offset Y by rowoffset
				float fboffsety1358 = fblinearindextoy1358 * fbrowsoffset1358;
				// UV Offset
				float2 fboffset1358 = float2(fboffsetx1358, fboffsety1358);
				// Flipbook UV
				float2 fbuv1358 = ( ( ( ( appendResult1295 * temp_output_1353_0 ) + float2( 0.5,0.5 ) ) + (_BaseColorMap_ST).zw ) - ( ( ( temp_output_1353_0 / 1.0 ) * _Vector0 ) - _Vector0 ) ) * fbtiling1358 + fboffset1358;
				// *** END Flipbook UV Animation vars ***
				int flipbookFrame1358 = ( ( int )fbcurrenttileindex1358);
				float3 tanToWorld0 = float3( worldTangent.x, worldBitangent.x, worldNormal.x );
				float3 tanToWorld1 = float3( worldTangent.y, worldBitangent.y, worldNormal.y );
				float3 tanToWorld2 = float3( worldTangent.z, worldBitangent.z, worldNormal.z );
				float3 ase_viewVectorTS =  tanToWorld0 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).x + tanToWorld1 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).y  + tanToWorld2 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).z;
				float3 ase_viewDirTS = normalize( ase_viewVectorTS );
				float3 OffsetPOM382 = POM( _ParallaxMap, sampler_ParallaxMap, fbuv1358, ddx( fbuv1358 ), ddy( fbuv1358 ), worldNormal, packedInput.viewDirectionWS, ase_viewDirTS, 8, 24, 4, ( _ParallaxAmplitude * 0.01 ), 0, _ParallaxMap_ST.xy, float2( 0, 0 ), 0 );
				float2 lerpResult1376 = lerp( fbuv1358 , OffsetPOM382.xy , _EnableParallax);
				float2 UV1050 = lerpResult1376;
				float2 UV_DDX1265 = ddx( fbuv1358 );
				float2 UV_DDY1266 = ddy( fbuv1358 );
				float4 tex2DNode445 = SAMPLE_TEXTURE2D_GRAD( _BaseColorMap, sampler_BaseColorMap, UV1050, UV_DDX1265, UV_DDY1266 );
				float3 BaseColor554 = ( (tex2DNode445).rgb * (_BaseColor).rgb );
				
				float BaseColorMap_Alpha631 = tex2DNode445.a;
				float temp_output_523_0 = ( BaseColorMap_Alpha631 * ( 1.0 - _DecalOpacity ) );
				float3 temp_output_702_0 = ( PositionOS + float3( 0.5,0.5,0.5 ) );
				float temp_output_698_0 = saturate( ( ( _HeightScale * ( temp_output_702_0 * ( 1.0 - temp_output_702_0 ) ).y ) + _HeightOffset ) );
				float smoothstepResult705 = smoothstep( temp_output_698_0 , ( temp_output_698_0 + 0.001 ) , ( SAMPLE_TEXTURE2D_GRAD( _ParallaxMap, sampler_ParallaxMap, UV1050, UV_DDX1265, UV_DDY1266 ).r * SAMPLE_TEXTURE2D_GRAD( _ParallaxMap, sampler_ParallaxMap, UV1050, UV_DDX1265, UV_DDY1266 ).r ));
				float Height746 = smoothstepResult705;
				float lerpResult1383 = lerp( temp_output_523_0 , ( temp_output_523_0 * Height746 ) , _EnableHeight);
				float Alpha635 = lerpResult1383;
				
				float3 unpack444 = UnpackNormalScale( SAMPLE_TEXTURE2D_GRAD( _NormalMap, sampler_NormalMap, UV1050, UV_DDX1265, UV_DDY1266 ), _NormalScale );
				unpack444.z = lerp( 1, unpack444.z, saturate(_NormalScale) );
				float3 Normal556 = unpack444;
				
				float m_switch857 = _NormalOpacityChannel;
				float m_BaseColorMapAlpha857 = temp_output_523_0;
				float4 tex2DNode607 = SAMPLE_TEXTURE2D_GRAD( _MaskMap, sampler_BaseColorMap, UV1050, UV_DDX1265, UV_DDY1266 );
				float Opacity_Mask632 = tex2DNode607.b;
				float m_MaskMapBlue857 = ( _DecalMaskMapBlueScale1 * Opacity_Mask632 );
				float local_SwitchNormalOpacity857 = _SwitchNormalOpacity( m_switch857 , m_BaseColorMapAlpha857 , m_MaskMapBlue857 );
				float lerpResult1382 = lerp( local_SwitchNormalOpacity857 , ( local_SwitchNormalOpacity857 * Height746 ) , _EnableHeight);
				float Alpha_Normal636 = lerpResult1382;
				
				float Metallic624 = ( _MaskmapMetal * tex2DNode607.r );
				
				float Occlusion626 = saturate( ( ( 1.0 - _MaskmapAO ) * tex2DNode607.g ) );
				
				float Smoothness625 = ( _MaskmapSmoothness * tex2DNode607.a );
				
				float m_switch858 = _MaskOpacityChannel;
				float m_BaseColorMapAlpha858 = temp_output_523_0;
				float m_MaskMapBlue858 = ( _DecalMaskMapBlueScale1 * Opacity_Mask632 );
				float local_SwitchMaskOpacity858 = _SwitchMaskOpacity( m_switch858 , m_BaseColorMapAlpha858 , m_MaskMapBlue858 );
				float lerpResult1381 = lerp( local_SwitchMaskOpacity858 , ( local_SwitchMaskOpacity858 * Height746 ) , _EnableHeight);
				float Alpha_MSO637 = lerpResult1381;
				
				float3 color1480 = IsGammaSpace() ? float3( 0, 0, 0 ) : float3( 0, 0, 0 );
				float2 UV_Parallax_Off1456 = fbuv1358;
				float temp_output_2_0_g61768 = _AlbedoAffectEmissive;
				float temp_output_3_0_g61768 = ( 1.0 - temp_output_2_0_g61768 );
				float3 appendResult7_g61768 = (float3(temp_output_3_0_g61768 , temp_output_3_0_g61768 , temp_output_3_0_g61768));
				float3 lerpResult1479 = lerp( color1480 , ( (SAMPLE_TEXTURE2D_GRAD( _EmissiveColorMap, sampler_EmissiveColorMap, UV_Parallax_Off1456, UV_DDX1265, UV_DDY1266 )).rgb * ( ( _EmissiveColor * _EmissiveIntensity ) * ( ( BaseColor554 * temp_output_2_0_g61768 ) + appendResult7_g61768 ) ) ) , _AffectEmission);
				float3 Emissive558 = lerpResult1479;
				

				SurfaceDescription surfaceDescription = (SurfaceDescription)0;

				surfaceDescription.BaseColor = BaseColor554;
				surfaceDescription.Alpha = Alpha635;
				surfaceDescription.NormalTS = Normal556;
				surfaceDescription.NormalAlpha = Alpha_Normal636;
			#if defined( _MATERIAL_AFFECTS_MAOS )
				surfaceDescription.Metallic = Metallic624;
				surfaceDescription.Occlusion = Occlusion626;
				surfaceDescription.Smoothness = Smoothness625;
				surfaceDescription.MAOSAlpha = Alpha_MSO637;
			#endif

			#if defined( _MATERIAL_AFFECTS_EMISSION )
				surfaceDescription.Emission = Emissive558;
			#endif

				GetSurfaceData( surfaceDescription, angleFadeFactor, surfaceData);

				half3 normalToPack = surfaceData.normalWS.xyz;
			#ifdef DECAL_RECONSTRUCT_NORMAL
				surfaceData.normalWS.xyz = normalize(lerp(normalWS.xyz, surfaceData.normalWS.xyz, surfaceData.normalWS.w));
			#endif

				InputData inputData;
				InitializeInputData( packedInput, PositionWS, surfaceData.normalWS.xyz, viewDirectionWS, inputData);

				SurfaceData surface = (SurfaceData)0;
				GetSurface(surfaceData, surface);

				half4 color = UniversalFragmentPBR(inputData, surface);
				color.rgb = MixFog(color.rgb, inputData.fogCoord);
				outColor = color;

			}
			ENDHLSL
        }

		
        Pass
        {
            
			Name "DecalGBufferProjector"
            Tags { "LightMode"="DecalGBufferProjector" }

			Cull Front
			Blend 0 SrcAlpha OneMinusSrcAlpha
			Blend 1 SrcAlpha OneMinusSrcAlpha
			Blend 2 SrcAlpha OneMinusSrcAlpha
			Blend 3 SrcAlpha OneMinusSrcAlpha
			ZTest Greater
			ZWrite Off
			ColorMask RGB
			ColorMask 0 1
			ColorMask RGB 2
			ColorMask RGB 3

			HLSLPROGRAM

			#define _MATERIAL_AFFECTS_ALBEDO 1
			#define _MATERIAL_AFFECTS_NORMAL 1
			#define _MATERIAL_AFFECTS_NORMAL_BLEND 1
			#define DECAL_ANGLE_FADE 1
			#define  _MATERIAL_AFFECTS_MAOS 1
			#define _MATERIAL_AFFECTS_EMISSION 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex Vert
			#pragma fragment Frag
			#pragma multi_compile_instancing
			#if ( UNITY_VERSION < 60010000 )
			#pragma multi_compile_fog
			#endif
			#pragma editor_sync_compilation

			#pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
            #pragma multi_compile_fragment _ _SHADOWS_SOFT _SHADOWS_SOFT_LOW _SHADOWS_SOFT_MEDIUM _SHADOWS_SOFT_HIGH
			#pragma multi_compile _DECAL_NORMAL_BLEND_LOW _DECAL_NORMAL_BLEND_MEDIUM _DECAL_NORMAL_BLEND_HIGH
			#pragma multi_compile _ _DECAL_LAYERS
			#pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
			#pragma multi_compile_fragment _ _RENDER_PASS_ENABLED

			//fix for SRP Additional Lighting in Deferred+
			#pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
			#pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
			#if ( UNITY_VERSION >= 60010000 )
			#pragma multi_compile _ _CLUSTER_LIGHT_LOOP
			#else
			#pragma multi_compile _ _FORWARD_PLUS
			#endif

            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Common.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            #define ATTRIBUTES_NEED_NORMAL
			#define ATTRIBUTES_NEED_TEXCOORD0
			#define VARYINGS_NEED_NORMAL_WS
			#define VARYINGS_NEED_TEXCOORD0
            #define VARYINGS_NEED_VIEWDIRECTION_WS
            #define VARYINGS_NEED_SH
            #define VARYINGS_NEED_STATIC_LIGHTMAP_UV
            #define VARYINGS_NEED_DYNAMIC_LIGHTMAP_UV

            #define HAVE_MESH_MODIFICATION

            #define SHADERPASS SHADERPASS_DECAL_GBUFFER_PROJECTOR

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#if ( UNITY_VERSION >= 60010000 )
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Fog.hlsl"
			#endif
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ProbeVolumeVariants.hlsl"
			#if ( UNITY_VERSION >= 60010000 )
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/GBufferOutput.hlsl"
			#else
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/UnityGBuffer.hlsl"
			#endif
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DecalInput.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderVariablesDecal.hlsl"

		    #if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#if _RENDER_PASS_ENABLED
			#define GBUFFER3 0
			#define GBUFFER4 1
			#if ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 )
			FRAMEBUFFER_INPUT_X_FLOAT(GBUFFER3);
			#else
			FRAMEBUFFER_INPUT_X_HALF(GBUFFER3);
			#endif
			#if ( UNITY_VERSION >= 60020000 )
			FRAMEBUFFER_INPUT_X_UINT(GBUFFER4);
			#else
			FRAMEBUFFER_INPUT_X_HALF(GBUFFER4);
			#endif
			#endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_WORLD_VIEW_DIR
			#define ASE_NEEDS_FRAG_WORLD_VIEW_DIR
			#define ASE_NEEDS_FRAG_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_TANGENT
			#define ASE_NEEDS_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_BITANGENT
			#define ASE_NEEDS_FRAG_OBJECT_POSITION


			struct SurfaceDescription
			{
				float3 BaseColor;
				float Alpha;
				float3 NormalTS;
				float NormalAlpha;
				float Metallic;
				float Occlusion;
				float Smoothness;
				float MAOSAlpha;
				float3 Emission;
			};

			struct Attributes
			{
				float3 positionOS : POSITION;
				float3 normalOS : NORMAL;
				float4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				float4 positionCS : SV_POSITION;
				float3 normalWS : TEXCOORD0;
				float3 viewDirectionWS : TEXCOORD1;
				float4 lightmapUVs : TEXCOORD2; // @diogo: packs both static (xy) and dynamic (zw)
				float3 sh : TEXCOORD3;
				#ifdef USE_APV_PROBE_OCCLUSION
					float4 probeOcclusion : TEXCOORD4;
				#endif
				float4 ase_texcoord5 : TEXCOORD5;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

            CBUFFER_START(UnityPerMaterial)
			float4 _BaseColorMap_ST;
			float4 _ParallaxMap_ST;
			float4 _BaseColor;
			float3 _EmissiveColor;
			float _Rotation;
			half _EmissiveIntensity;
			float _MaskOpacityChannel;
			half _MaskmapSmoothness;
			half _MaskmapAO;
			half _MaskmapMetal;
			float _DecalMaskMapBlueScale1;
			float _NormalOpacityChannel;
			float _NormalScale;
			float _HeightOffset;
			float _AlbedoAffectEmissive;
			float _HeightScale;
			half _DecalOpacity;
			float _EnableParallax;
			float _ParallaxAmplitude;
			half _FlipbookID;
			half _FlipbookSpeed;
			half _FlipbookRows;
			half _FlipbookColumns;
			float _EnableHeight;
			float _AffectEmission;
			float _DrawOrder;
			float _DecalMeshBiasType;
			float _DecalMeshDepthBias;
			float _DecalMeshViewBias;
			#if defined(DECAL_ANGLE_FADE)
			float _DecalAngleFadeSupported;
			#endif
			UNITY_TEXTURE_STREAMING_DEBUG_VARS;
			CBUFFER_END

            #ifdef SCENEPICKINGPASS
				float4 _SelectionID;
            #endif

            #ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
            #endif

			TEXTURE2D(_BaseColorMap);
			TEXTURE2D(_ParallaxMap);
			SAMPLER(sampler_ParallaxMap);
			SAMPLER(sampler_BaseColorMap);
			TEXTURE2D(_NormalMap);
			SAMPLER(sampler_NormalMap);
			TEXTURE2D(_MaskMap);
			TEXTURE2D(_EmissiveColorMap);
			SAMPLER(sampler_EmissiveColorMap);


			inline float3 POM( TEXTURE2D(heightMap), SAMPLER(samplerheightMap), float2 uvs, float2 dx, float2 dy, float3 normalWorld, float3 viewWorld, float3 viewDirTan, int minSamples, int maxSamples, int sidewallSteps, float parallax, float refPlane, float2 tilling, float2 curv, int index )
			{
				float3 result = 0;
				float stepIndex = 0;
				float numSteps = floor( lerp( (float)maxSamples, (float)minSamples, saturate( dot( normalWorld, viewWorld ) ) ) );
				float layerHeight = 1.0 / numSteps;
				float2 plane = parallax * ( viewDirTan.xy / viewDirTan.z );
				uvs.xy += refPlane * plane;
				float2 deltaTex = -plane * layerHeight;
				float2 prevTexOffset = 0;
				float prevRayZ = 1.0f;
				float prevHeight = 0.0f;
				float2 currTexOffset = deltaTex;
				float currRayZ = 1.0f - layerHeight;
				float currHeight = 0.0f;
				float intersection = 0;
				float2 finalTexOffset = 0;
				while ( stepIndex < numSteps + 1 )
				{
				 	currHeight = SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + currTexOffset, dx, dy ).r;
				 	if ( stepIndex == 0 ) prevHeight = currHeight;
				 	if ( currHeight > currRayZ )
				 	{
				 	 	stepIndex = numSteps + 1;
				 	}
				 	else
				 	{
				 	 	stepIndex++;
				 	 	prevTexOffset = currTexOffset;
				 	 	prevRayZ = currRayZ;
				 	 	prevHeight = currHeight;
				 	 	currTexOffset += deltaTex;
				 	 	currRayZ -= layerHeight;
				 	}
				}
				float sectionSteps = sidewallSteps;
				float sectionIndex = 0;
				float newZ = 0;
				float newHeight = 0;
				while ( sectionIndex < sectionSteps )
				{
				 	intersection = ( prevHeight - prevRayZ ) / ( prevHeight - currHeight + currRayZ - prevRayZ );
				 	finalTexOffset = prevTexOffset + intersection * deltaTex;
				 	newZ = prevRayZ - intersection * layerHeight;
				 	newHeight = SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + finalTexOffset, dx, dy ).r;
				 	if ( newHeight > newZ )
				 	{
				 	 	currTexOffset = finalTexOffset;
				 	 	currHeight = newHeight;
				 	 	currRayZ = newZ;
				 	 	deltaTex = intersection * deltaTex;
				 	 	layerHeight = intersection * layerHeight;
				 	}
				 	else
				 	{
				 	 	prevTexOffset = finalTexOffset;
				 	 	prevHeight = newHeight;
				 	 	prevRayZ = newZ;
				 	 	deltaTex = ( 1 - intersection ) * deltaTex;
				 	 	layerHeight = ( 1 - intersection ) * layerHeight;
				 	}
				 	sectionIndex++;
				}
				float pomAfterH = currHeight - currRayZ;
				float pomBeforeH = prevHeight - prevRayZ;
				float pomCrossZ = currRayZ + ( pomAfterH / max( pomAfterH - pomBeforeH, 1e-5 ) ) * ( prevRayZ - currRayZ );
				float pomDepth = saturate( 1.0 - pomCrossZ );
				return float3( uvs.xy + finalTexOffset, pomDepth );
			}
			
			float _SwitchNormalOpacity( float m_switch, float m_BaseColorMapAlpha, float m_MaskMapBlue )
			{
				if(m_switch ==0)
					return m_BaseColorMapAlpha;
				else if(m_switch ==1)
					return m_MaskMapBlue;
				else
				return float(0);
			}
			
			float _SwitchMaskOpacity( float m_switch, float m_BaseColorMapAlpha, float m_MaskMapBlue )
			{
				if(m_switch ==0)
					return m_BaseColorMapAlpha;
				else if(m_switch ==1)
					return m_MaskMapBlue;
				else
				return float(0);
			}
			

            void GetSurfaceData(SurfaceDescription surfaceDescription, float angleFadeFactor, out DecalSurfaceData surfaceData)
            {
                half4x4 normalToWorld = UNITY_ACCESS_INSTANCED_PROP(Decal, _NormalToWorld);
                half fadeFactor = clamp(normalToWorld[0][3], 0.0f, 1.0f) * angleFadeFactor;
                float2 scale = float2(normalToWorld[3][0], normalToWorld[3][1]);
                float2 offset = float2(normalToWorld[3][2], normalToWorld[3][3]);

                ZERO_INITIALIZE(DecalSurfaceData, surfaceData);
                surfaceData.occlusion = half(1.0);
                surfaceData.smoothness = half(0);

                #ifdef _MATERIAL_AFFECTS_NORMAL
                    surfaceData.normalWS.w = half(1.0);
                #else
                    surfaceData.normalWS.w = half(0.0);
                #endif

				#if defined( _MATERIAL_AFFECTS_EMISSION )
					surfaceData.emissive.rgb = half3(surfaceDescription.Emission.rgb * fadeFactor);
				#endif

                surfaceData.baseColor.xyz = half3(surfaceDescription.BaseColor);
                surfaceData.baseColor.w = half(surfaceDescription.Alpha * fadeFactor);

                #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR)
                    #if defined(_MATERIAL_AFFECTS_NORMAL)
						surfaceData.normalWS.xyz = normalize(mul((half3x3)normalToWorld, surfaceDescription.NormalTS.xyz));
                    #else
						surfaceData.normalWS.xyz = normalize(normalToWorld[2].xyz);
                    #endif
                #elif (SHADERPASS == SHADERPASS_DBUFFER_MESH) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
                    #if defined(_MATERIAL_AFFECTS_NORMAL)
                        float sgn = input.tangentWS.w;
                        float3 bitangent = sgn * cross(input.normalWS.xyz, input.tangentWS.xyz);
                        half3x3 tangentToWorld = half3x3(input.tangentWS.xyz, bitangent.xyz, input.normalWS.xyz);
                        surfaceData.normalWS.xyz = normalize(TransformTangentToWorld(surfaceDescription.NormalTS, tangentToWorld));
                    #else
						surfaceData.normalWS.xyz = normalize(half3(input.normalWS));
                    #endif
                #endif

                surfaceData.normalWS.w = surfaceDescription.NormalAlpha * fadeFactor;

				#if defined( _MATERIAL_AFFECTS_MAOS )
					surfaceData.metallic = half(surfaceDescription.Metallic);
					surfaceData.occlusion = half(surfaceDescription.Occlusion);
					surfaceData.smoothness = half(surfaceDescription.Smoothness);
					surfaceData.MAOSAlpha = half(surfaceDescription.MAOSAlpha * fadeFactor);
				#endif
            }

            #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR)
            #define DECAL_PROJECTOR
            #endif

            #if (SHADERPASS == SHADERPASS_DBUFFER_MESH) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_MESH) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
            #define DECAL_MESH
            #endif

            #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DBUFFER_MESH)
            #define DECAL_DBUFFER
            #endif

            #if (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH)
            #define DECAL_SCREEN_SPACE
            #endif

            #if (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
            #define DECAL_GBUFFER
            #endif

            #if (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_PROJECTOR) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_MESH)
            #define DECAL_FORWARD_EMISSIVE
            #endif

            #if ((!defined(_MATERIAL_AFFECTS_NORMAL) && defined(_MATERIAL_AFFECTS_ALBEDO)) || (defined(_MATERIAL_AFFECTS_NORMAL) && defined(_MATERIAL_AFFECTS_NORMAL_BLEND))) && (defined(DECAL_SCREEN_SPACE) || defined(DECAL_GBUFFER))
            #define DECAL_RECONSTRUCT_NORMAL
            #elif defined(DECAL_ANGLE_FADE)
            #define DECAL_LOAD_NORMAL
            #endif

            #ifdef _DECAL_LAYERS
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareRenderingLayerTexture.hlsl"
            #endif

            #if defined(DECAL_LOAD_NORMAL)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareNormalsTexture.hlsl"
            #endif

            #if defined(DECAL_PROJECTOR) || defined(DECAL_RECONSTRUCT_NORMAL)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"
            #endif

            #ifdef DECAL_MESH
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/DecalMeshBiasTypeEnum.cs.hlsl"
            #endif

            #ifdef DECAL_RECONSTRUCT_NORMAL
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/NormalReconstruction.hlsl"
            #endif

			void InitializeInputData(PackedVaryings input, float3 positionWS, half3 normalWS, half3 viewDirectionWS, out InputData inputData)
			{
				inputData = (InputData)0;

				inputData.positionWS = positionWS;
				inputData.normalWS = normalWS;
				inputData.viewDirectionWS = viewDirectionWS;
				inputData.shadowCoord = float4(0, 0, 0, 0);

				#ifdef VARYINGS_NEED_FOG_AND_VERTEX_LIGHT
					inputData.fogCoord = InitializeInputDataFog(float4(positionWS, 1.0), input.fogFactorAndVertexLight.x);
					inputData.vertexLighting = input.fogFactorAndVertexLight.yzw;
				#endif

				#if defined(_SCREEN_SPACE_IRRADIANCE) && ( UNITY_VERSION >= 60030000 )
					inputData.bakedGI = SAMPLE_GI(_ScreenSpaceIrradiance, input.positionCS.xy);
				#elif defined(VARYINGS_NEED_DYNAMIC_LIGHTMAP_UV) && defined(DYNAMICLIGHTMAP_ON)
					inputData.bakedGI = SAMPLE_GI(input.lightmapUVs.xy, input.lightmapUVs.zw, half3(input.sh), normalWS);
					#if defined(VARYINGS_NEED_STATIC_LIGHTMAP_UV)
					inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUVs.xy);
					#endif
				#elif defined(VARYINGS_NEED_STATIC_LIGHTMAP_UV)
				#if !defined(LIGHTMAP_ON) && (defined(PROBE_VOLUMES_L1) || defined(PROBE_VOLUMES_L2))
    				inputData.bakedGI = SAMPLE_GI(input.sh,
					GetAbsolutePositionWS(inputData.positionWS),
					inputData.normalWS,
					inputData.viewDirectionWS,
					input.positionCS.xy,
					input.probeOcclusion,
					inputData.shadowMask);
				#else
					inputData.bakedGI = SAMPLE_GI(input.lightmapUVs.xy, half3(input.sh), normalWS);
					#if defined(VARYINGS_NEED_STATIC_LIGHTMAP_UV)
					inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUVs.xy);
					#endif
				#endif
				#endif

				#if defined(DEBUG_DISPLAY)
					#if defined(VARYINGS_NEED_DYNAMIC_LIGHTMAP_UV) && defined(DYNAMICLIGHTMAP_ON)
						inputData.dynamicLightmapUV = input.lightmapUVs.zw;
					#endif
					#if defined(VARYINGS_NEED_STATIC_LIGHTMAP_UV) && defined(LIGHTMAP_ON)
						inputData.staticLightmapUV = input.lightmapUVs.xy;
					#elif defined(VARYINGS_NEED_SH)
						inputData.vertexSH = input.sh;
					#endif
					#if defined(USE_APV_PROBE_OCCLUSION)
						inputData.probeOcclusion = input.probeOcclusion;
					#endif
				#endif

				inputData.normalizedScreenSpaceUV = GetNormalizedScreenSpaceUV(input.positionCS);
			}

			void GetSurface(DecalSurfaceData decalSurfaceData, inout SurfaceData surfaceData)
			{
				surfaceData.albedo = decalSurfaceData.baseColor.rgb;
				surfaceData.metallic = saturate(decalSurfaceData.metallic);
				surfaceData.specular = 0;
				surfaceData.smoothness = saturate(decalSurfaceData.smoothness);
				surfaceData.occlusion = decalSurfaceData.occlusion;
				surfaceData.emission = decalSurfaceData.emissive;
				surfaceData.alpha = saturate(decalSurfaceData.baseColor.w);
				surfaceData.clearCoatMask = 0;
				surfaceData.clearCoatSmoothness = 1;
			}

			PackedVaryings Vert(Attributes inputMesh  )
			{
				PackedVaryings packedOutput;
				ZERO_INITIALIZE(PackedVaryings, packedOutput);

				UNITY_SETUP_INSTANCE_ID(inputMesh);
				UNITY_TRANSFER_INSTANCE_ID(inputMesh, packedOutput);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(packedOutput);

				inputMesh.tangentOS = float4( 1, 0, 0, -1 );
				inputMesh.normalOS = float3( 0, 1, 0 );

				packedOutput.ase_texcoord5.xy = inputMesh.ase_texcoord.xy;
				
				//setting value to unused interpolator channels and avoid initialization warnings
				packedOutput.ase_texcoord5.zw = 0;

				float3 positionWS = TransformObjectToWorld(inputMesh.positionOS);
				float3 normalWS = TransformObjectToWorldNormal(inputMesh.normalOS);

				packedOutput.positionCS = TransformWorldToHClip(positionWS);
				packedOutput.normalWS.xyz =  normalWS;
				packedOutput.viewDirectionWS.xyz =  GetWorldSpaceViewDir(positionWS);

				#if defined(LIGHTMAP_ON)
					OUTPUT_LIGHTMAP_UV(inputMesh.uv1, unity_LightmapST, packedOutput.lightmapUVs.xy);
				#endif

				#if defined(DYNAMICLIGHTMAP_ON)
					packedOutput.lightmapUVs.zw = inputMesh.uv2.xy * unity_DynamicLightmapST.xy + unity_DynamicLightmapST.zw;
				#endif

				#if !defined(LIGHTMAP_ON)
					packedOutput.sh = float3(SampleSHVertex(half3(normalWS)));
				#endif

				return packedOutput;
			}

			void Frag(PackedVaryings packedInput,
				#if ( UNITY_VERSION >= 60010000 )
				out GBufferFragOutput fragmentOutput
				#else
				out FragmentOutput fragmentOutput
				#endif
				 )
			{
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(packedInput);
				UNITY_SETUP_INSTANCE_ID(packedInput);

				half angleFadeFactor = 1.0;

            // Only screen space needs flip logic, other passes do not setup needed properties so we skip here
            #if defined(DECAL_SCREEN_SPACE)
				TransformScreenUV(packedInput.positionCS, _ScreenSize.y);
            #endif

            #ifdef _DECAL_LAYERS
            #ifdef _RENDER_PASS_ENABLED
				#if ( UNITY_VERSION >= 60020000 )
				uint surfaceRenderingLayer = LOAD_FRAMEBUFFER_X_INPUT(GBUFFER4, packedInput.positionCS.xy).r;
				#else
				uint surfaceRenderingLayer = DecodeMeshRenderingLayer(LOAD_FRAMEBUFFER_X_INPUT(GBUFFER4, packedInput.positionCS.xy).r);
				#endif
            #else
				uint surfaceRenderingLayer = LoadSceneRenderingLayer(packedInput.positionCS.xy);
            #endif
				#if ( UNITY_VERSION >= 60030000 )
				uint projectorRenderingLayer = asuint(UNITY_ACCESS_INSTANCED_PROP(Decal, _DecalLayerMaskFromDecal));
				#else
				uint projectorRenderingLayer = uint(UNITY_ACCESS_INSTANCED_PROP(Decal, _DecalLayerMaskFromDecal));
				#endif
				clip((surfaceRenderingLayer & projectorRenderingLayer) - 0.1);
            #endif

			#if defined(DECAL_PROJECTOR)
			#if UNITY_REVERSED_Z
			#if _RENDER_PASS_ENABLED
				float depth = LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy).x;
			#else
				float depth = LoadSceneDepth(packedInput.positionCS.xy);
			#endif
			#else
			#if _RENDER_PASS_ENABLED
				float depth = lerp(UNITY_NEAR_CLIP_VALUE, 1, LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy));
			#else
			    // Adjust z to match NDC for OpenGL
				float depth = lerp(UNITY_NEAR_CLIP_VALUE, 1, LoadSceneDepth(packedInput.positionCS.xy));
			#endif
			#endif
			#endif

			#if defined(DECAL_RECONSTRUCT_NORMAL)
				#if defined(_RENDER_PASS_ENABLED) && ( ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 ) )
					half3 normalWS = half3(ReconstructNormalDerivative(packedInput.positionCS.xy, LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy).x));
				#elif defined(_DECAL_NORMAL_BLEND_HIGH)
					half3 normalWS = half3(ReconstructNormalTap9(packedInput.positionCS.xy));
				#elif defined(_DECAL_NORMAL_BLEND_MEDIUM)
					half3 normalWS = half3(ReconstructNormalTap5(packedInput.positionCS.xy));
				#else
					half3 normalWS = half3(ReconstructNormalDerivative(packedInput.positionCS.xy));
				#endif
			#elif defined(DECAL_LOAD_NORMAL)
				#if defined(_RENDER_PASS_ENABLED) && ( ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 ) )
					half3 normalWS = normalize(LOAD_FRAMEBUFFER_X_INPUT(GBUFFER2, packedInput.positionCS.xy).rgb);
				#else
					half3 normalWS = half3(LoadSceneNormals(packedInput.positionCS.xy));
				#endif
			#endif

				float2 positionSS = FoveatedRemapNonUniformToLinearCS(packedInput.positionCS.xy) * _ScreenSize.zw;

				float4 positionCS = ComputeClipSpacePosition( positionSS, depth );
				float4 hpositionVS = mul( UNITY_MATRIX_I_P, positionCS );

				float4 ScreenPosNorm = float4( positionSS, positionCS.zw );
				float4 ClipPos = positionCS * packedInput.positionCS.w;
				float4 ScreenPos = ComputeScreenPos( ClipPos );
				float3 PositionRWS = mul( ( float3x3 )UNITY_MATRIX_I_V, hpositionVS.xyz / hpositionVS.w );
				float3 PositionWS = PositionRWS + _WorldSpaceCameraPos;
				float3 PositionOS = TransformWorldToObject( PositionWS );
				float3 PositionVS = TransformWorldToView( PositionWS );

				float3 positionDS = TransformWorldToObject(PositionWS);
				positionDS = positionDS * float3(1.0, -1.0, 1.0);

				float clipValue = 0.5 - Max3(abs(positionDS).x, abs(positionDS).y, abs(positionDS).z);
				clip(clipValue);

				float2 texCoord = positionDS.xz + float2(0.5, 0.5);

				float4x4 normalToWorld = UNITY_ACCESS_INSTANCED_PROP(Decal, _NormalToWorld);
				float2 scale = float2(normalToWorld[3][0], normalToWorld[3][1]);
				float2 offset = float2(normalToWorld[3][2], normalToWorld[3][3]);
				texCoord.xy = texCoord.xy * scale + offset;

				float2 texCoord0 = texCoord;
				float2 texCoord1 = texCoord;
				float2 texCoord2 = texCoord;
				float2 texCoord3 = texCoord;

				float3 worldTangent = TransformObjectToWorldDir(float3(1, 0, 0));
				float3 worldNormal = TransformObjectToWorldDir(float3(0, 1, 0));
				float3 worldBitangent = TransformObjectToWorldDir(float3(0, 0, 1));

			#ifdef DECAL_ANGLE_FADE
				half2 angleFade = half2(normalToWorld[1][3], normalToWorld[2][3]);
				if (angleFade.y < 0.0f)
				{
					half3 decalNormal = half3(normalToWorld[0].z, normalToWorld[1].z, normalToWorld[2].z);
					half dotAngle = dot(normalWS, decalNormal);
					angleFadeFactor = saturate(angleFade.x + angleFade.y * (dotAngle * (dotAngle - 2.0)));
				}
			#endif

				half3 viewDirectionWS = half3(packedInput.viewDirectionWS);
				DecalSurfaceData surfaceData;

				SurfaceDescription surfaceDescription = (SurfaceDescription)0;

				float temp_output_1307_0 = radians( _Rotation );
				float temp_output_1301_0 = cos( temp_output_1307_0 );
				float2 break1305 = ( texCoord0 - float2( 0.5,0.5 ) );
				float temp_output_1300_0 = sin( temp_output_1307_0 );
				float2 appendResult1295 = (float2(( ( temp_output_1301_0 * break1305.x ) + ( temp_output_1300_0 * break1305.y ) ) , ( ( temp_output_1301_0 * break1305.y ) - ( temp_output_1300_0 * break1305.x ) )));
				float2 temp_output_1353_0 = (_BaseColorMap_ST).xy;
				float2 _Vector0 = float2(0.5,0.5);
				// *** BEGIN Flipbook UV Animation vars ***
				// Total tiles of Flipbook Texture
				float fbtotaltiles1358 = min( _FlipbookColumns * _FlipbookRows, 9.0 + 1 );
				// Offsets for cols and rows of Flipbook Texture
				float fbcolsoffset1358 = 1.0f / _FlipbookColumns;
				float fbrowsoffset1358 = 1.0f / _FlipbookRows;
				// Speed of animation
				float fbspeed1358 = _Time[ 1 ] * _FlipbookSpeed;
				// UV Tiling (col and row offset)
				float2 fbtiling1358 = float2(fbcolsoffset1358, fbrowsoffset1358);
				// UV Offset - calculate current tile linear index, and convert it to (X * coloffset, Y * rowoffset)
				// Calculate current tile linear index
				float fbcurrenttileindex1358 = floor( fmod( fbspeed1358 + _FlipbookID, fbtotaltiles1358) );
				fbcurrenttileindex1358 += ( fbcurrenttileindex1358 < 0) ? fbtotaltiles1358 : 0;
				// Obtain Offset X coordinate from current tile linear index
				float fblinearindextox1358 = round ( fmod ( fbcurrenttileindex1358, _FlipbookColumns ) );
				// Reverse X animation if speed is negative
				fblinearindextox1358 = (_FlipbookSpeed > 0 ? fblinearindextox1358 : (int)_FlipbookColumns - fblinearindextox1358);
				// Multiply Offset X by coloffset
				float fboffsetx1358 = fblinearindextox1358 * fbcolsoffset1358;
				// Obtain Offset Y coordinate from current tile linear index
				float fblinearindextoy1358 = round( fmod( ( fbcurrenttileindex1358 - fblinearindextox1358 ) / _FlipbookColumns, _FlipbookRows ) );
				// Reverse Y to get tiles from Top to Bottom and Reverse Y animation if speed is negative
				fblinearindextoy1358 = (_FlipbookSpeed <  0 ? fblinearindextoy1358 : (int)_FlipbookRows - fblinearindextoy1358);
				// Multiply Offset Y by rowoffset
				float fboffsety1358 = fblinearindextoy1358 * fbrowsoffset1358;
				// UV Offset
				float2 fboffset1358 = float2(fboffsetx1358, fboffsety1358);
				// Flipbook UV
				float2 fbuv1358 = ( ( ( ( appendResult1295 * temp_output_1353_0 ) + float2( 0.5,0.5 ) ) + (_BaseColorMap_ST).zw ) - ( ( ( temp_output_1353_0 / 1.0 ) * _Vector0 ) - _Vector0 ) ) * fbtiling1358 + fboffset1358;
				// *** END Flipbook UV Animation vars ***
				int flipbookFrame1358 = ( ( int )fbcurrenttileindex1358);
				float3 tanToWorld0 = float3( worldTangent.x, worldBitangent.x, worldNormal.x );
				float3 tanToWorld1 = float3( worldTangent.y, worldBitangent.y, worldNormal.y );
				float3 tanToWorld2 = float3( worldTangent.z, worldBitangent.z, worldNormal.z );
				float3 ase_viewVectorTS =  tanToWorld0 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).x + tanToWorld1 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).y  + tanToWorld2 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - PositionWS : UNITY_MATRIX_V[ 2 ].xyz ).z;
				float3 ase_viewDirTS = normalize( ase_viewVectorTS );
				float3 OffsetPOM382 = POM( _ParallaxMap, sampler_ParallaxMap, fbuv1358, ddx( fbuv1358 ), ddy( fbuv1358 ), worldNormal, packedInput.viewDirectionWS, ase_viewDirTS, 8, 24, 4, ( _ParallaxAmplitude * 0.01 ), 0, _ParallaxMap_ST.xy, float2( 0, 0 ), 0 );
				float2 lerpResult1376 = lerp( fbuv1358 , OffsetPOM382.xy , _EnableParallax);
				float2 UV1050 = lerpResult1376;
				float2 UV_DDX1265 = ddx( fbuv1358 );
				float2 UV_DDY1266 = ddy( fbuv1358 );
				float4 tex2DNode445 = SAMPLE_TEXTURE2D_GRAD( _BaseColorMap, sampler_BaseColorMap, UV1050, UV_DDX1265, UV_DDY1266 );
				float3 BaseColor554 = ( (tex2DNode445).rgb * (_BaseColor).rgb );
				
				float BaseColorMap_Alpha631 = tex2DNode445.a;
				float temp_output_523_0 = ( BaseColorMap_Alpha631 * ( 1.0 - _DecalOpacity ) );
				float3 temp_output_702_0 = ( PositionOS + float3( 0.5,0.5,0.5 ) );
				float temp_output_698_0 = saturate( ( ( _HeightScale * ( temp_output_702_0 * ( 1.0 - temp_output_702_0 ) ).y ) + _HeightOffset ) );
				float smoothstepResult705 = smoothstep( temp_output_698_0 , ( temp_output_698_0 + 0.001 ) , ( SAMPLE_TEXTURE2D_GRAD( _ParallaxMap, sampler_ParallaxMap, UV1050, UV_DDX1265, UV_DDY1266 ).r * SAMPLE_TEXTURE2D_GRAD( _ParallaxMap, sampler_ParallaxMap, UV1050, UV_DDX1265, UV_DDY1266 ).r ));
				float Height746 = smoothstepResult705;
				float lerpResult1383 = lerp( temp_output_523_0 , ( temp_output_523_0 * Height746 ) , _EnableHeight);
				float Alpha635 = lerpResult1383;
				
				float3 unpack444 = UnpackNormalScale( SAMPLE_TEXTURE2D_GRAD( _NormalMap, sampler_NormalMap, UV1050, UV_DDX1265, UV_DDY1266 ), _NormalScale );
				unpack444.z = lerp( 1, unpack444.z, saturate(_NormalScale) );
				float3 Normal556 = unpack444;
				
				float m_switch857 = _NormalOpacityChannel;
				float m_BaseColorMapAlpha857 = temp_output_523_0;
				float4 tex2DNode607 = SAMPLE_TEXTURE2D_GRAD( _MaskMap, sampler_BaseColorMap, UV1050, UV_DDX1265, UV_DDY1266 );
				float Opacity_Mask632 = tex2DNode607.b;
				float m_MaskMapBlue857 = ( _DecalMaskMapBlueScale1 * Opacity_Mask632 );
				float local_SwitchNormalOpacity857 = _SwitchNormalOpacity( m_switch857 , m_BaseColorMapAlpha857 , m_MaskMapBlue857 );
				float lerpResult1382 = lerp( local_SwitchNormalOpacity857 , ( local_SwitchNormalOpacity857 * Height746 ) , _EnableHeight);
				float Alpha_Normal636 = lerpResult1382;
				
				float Metallic624 = ( _MaskmapMetal * tex2DNode607.r );
				
				float Occlusion626 = saturate( ( ( 1.0 - _MaskmapAO ) * tex2DNode607.g ) );
				
				float Smoothness625 = ( _MaskmapSmoothness * tex2DNode607.a );
				
				float m_switch858 = _MaskOpacityChannel;
				float m_BaseColorMapAlpha858 = temp_output_523_0;
				float m_MaskMapBlue858 = ( _DecalMaskMapBlueScale1 * Opacity_Mask632 );
				float local_SwitchMaskOpacity858 = _SwitchMaskOpacity( m_switch858 , m_BaseColorMapAlpha858 , m_MaskMapBlue858 );
				float lerpResult1381 = lerp( local_SwitchMaskOpacity858 , ( local_SwitchMaskOpacity858 * Height746 ) , _EnableHeight);
				float Alpha_MSO637 = lerpResult1381;
				
				float3 color1480 = IsGammaSpace() ? float3( 0, 0, 0 ) : float3( 0, 0, 0 );
				float2 UV_Parallax_Off1456 = fbuv1358;
				float temp_output_2_0_g61768 = _AlbedoAffectEmissive;
				float temp_output_3_0_g61768 = ( 1.0 - temp_output_2_0_g61768 );
				float3 appendResult7_g61768 = (float3(temp_output_3_0_g61768 , temp_output_3_0_g61768 , temp_output_3_0_g61768));
				float3 lerpResult1479 = lerp( color1480 , ( (SAMPLE_TEXTURE2D_GRAD( _EmissiveColorMap, sampler_EmissiveColorMap, UV_Parallax_Off1456, UV_DDX1265, UV_DDY1266 )).rgb * ( ( _EmissiveColor * _EmissiveIntensity ) * ( ( BaseColor554 * temp_output_2_0_g61768 ) + appendResult7_g61768 ) ) ) , _AffectEmission);
				float3 Emissive558 = lerpResult1479;
				

				surfaceDescription.BaseColor = BaseColor554;
				surfaceDescription.Alpha = Alpha635;
				surfaceDescription.NormalTS = Normal556;
				surfaceDescription.NormalAlpha = Alpha_Normal636;

			#if defined( _MATERIAL_AFFECTS_MAOS )
				surfaceDescription.Metallic = Metallic624;
				surfaceDescription.Occlusion =Occlusion626;
				surfaceDescription.Smoothness = Smoothness625;
				surfaceDescription.MAOSAlpha = Alpha_MSO637;
			#endif

			#if defined( _MATERIAL_AFFECTS_EMISSION )
				surfaceDescription.Emission = Emissive558;
			#endif

				GetSurfaceData(surfaceDescription, angleFadeFactor, surfaceData);

				// Need to reconstruct normal here for inputData.bakedGI, but also save off surfaceData.normalWS for correct GBuffer blending
				half3 normalToPack = surfaceData.normalWS.xyz;

			#ifdef DECAL_RECONSTRUCT_NORMAL
				surfaceData.normalWS.xyz = normalize(lerp(normalWS.xyz, surfaceData.normalWS.xyz, surfaceData.normalWS.w));
			#endif

				InputData inputData;
				InitializeInputData(packedInput, PositionWS, surfaceData.normalWS.xyz, viewDirectionWS, inputData);

				SurfaceData surface = (SurfaceData)0;
				GetSurface(surfaceData, surface);

				BRDFData brdfData;
				InitializeBRDFData(surface.albedo, surface.metallic, 0, surface.smoothness, surface.alpha, brdfData);

            // Skip GI if there is no abledo
			#ifdef _MATERIAL_AFFECTS_ALBEDO
				Light mainLight = GetMainLight(inputData.shadowCoord, inputData.positionWS, inputData.shadowMask);
				MixRealtimeAndBakedGI(mainLight, surfaceData.normalWS.xyz, inputData.bakedGI, inputData.shadowMask);
				half3 color = GlobalIllumination(brdfData, inputData.bakedGI, surface.occlusion, surfaceData.normalWS.xyz, inputData.viewDirectionWS);
			#else
				half3 color = 0;
			#endif

				// ShaderPassDecal.hlsl
				// We can not use usual GBuffer functions (etc. BRDFDataToGbuffer) as we use alpha for blending
				#pragma warning (disable : 3578) // The output value isn't completely initialized.
			#if ( UNITY_VERSION >= 60010000 )
				half3 packedNormalWS = PackGBufferNormal(surfaceData.normalWS.xyz);
				fragmentOutput = (GBufferFragOutput)0;
				fragmentOutput.gBuffer0 = half4(surfaceData.baseColor.rgb, surfaceData.baseColor.a);
				fragmentOutput.gBuffer1 = 0;
				fragmentOutput.gBuffer2 = half4(packedNormalWS, surfaceData.normalWS.a);
				fragmentOutput.color = half4(surfaceData.emissive + color, surfaceData.baseColor.a);
				#if defined(GBUFFER_FEATURE_SHADOWMASK)
					fragmentOutput.shadowMask = inputData.shadowMask; // will have unity_ProbesOcclusion value if subtractive lighting is used (baked)
				#endif
			#else
				half3 packedNormalWS = PackNormal(surfaceData.normalWS.xyz);
				fragmentOutput.GBuffer0 = half4(surfaceData.baseColor.rgb, surfaceData.baseColor.a);
				fragmentOutput.GBuffer1 = 0;
				fragmentOutput.GBuffer2 = half4(packedNormalWS, surfaceData.normalWS.a);
				fragmentOutput.GBuffer3 = half4(surfaceData.emissive + color, surfaceData.baseColor.a);

				#if OUTPUT_SHADOWMASK
					fragmentOutput.GBuffer4 = inputData.shadowMask; // will have unity_ProbesOcclusion value if subtractive lighting is used (baked)
				#endif
			#endif

			#pragma warning (default : 3578) // Restore output value isn't completely initialized.

			#if defined(DECAL_FORWARD_EMISSIVE)
				// Emissive need to be pre-exposed
				outEmissive.rgb = surfaceData.emissive * GetCurrentExposureMultiplier();
				outEmissive.a = surfaceData.baseColor.a;
			#endif
			}
            ENDHLSL
        }

		
        Pass
        {
            
			Name "DBufferMesh"
            Tags { "LightMode"="DBufferMesh" }

			Blend 0 SrcAlpha OneMinusSrcAlpha, Zero OneMinusSrcAlpha
			Blend 1 SrcAlpha OneMinusSrcAlpha, Zero OneMinusSrcAlpha
			Blend 2 SrcAlpha OneMinusSrcAlpha, Zero OneMinusSrcAlpha
			ZTest LEqual
			ZWrite Off
			ColorMask RGBA
			ColorMask RGBA 1
			ColorMask RGBA 2

			HLSLPROGRAM

			#define _MATERIAL_AFFECTS_ALBEDO 1
			#define _MATERIAL_AFFECTS_NORMAL 1
			#define _MATERIAL_AFFECTS_NORMAL_BLEND 1
			#define  _MATERIAL_AFFECTS_MAOS 1
			#define _MATERIAL_AFFECTS_EMISSION 1
			#pragma multi_compile_fragment _ LOD_FADE_CROSSFADE
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex Vert
			#pragma fragment Frag
			#pragma multi_compile_instancing
			#pragma editor_sync_compilation

			#pragma multi_compile_fragment _ _DBUFFER_MRT1 _DBUFFER_MRT2 _DBUFFER_MRT3
			#pragma multi_compile _ _DECAL_LAYERS

            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Common.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            #define ATTRIBUTES_NEED_NORMAL
            #define ATTRIBUTES_NEED_TANGENT
            #define ATTRIBUTES_NEED_TEXCOORD0
            #define ATTRIBUTES_NEED_TEXCOORD1
            #define ATTRIBUTES_NEED_TEXCOORD2
            #define VARYINGS_NEED_POSITION_WS
            #define VARYINGS_NEED_NORMAL_WS
            #define VARYINGS_NEED_TANGENT_WS
            #define VARYINGS_NEED_TEXCOORD0

            #define HAVE_MESH_MODIFICATION

            #define SHADERPASS SHADERPASS_DBUFFER_MESH

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#if ( UNITY_VERSION >= 60010000 )
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Fog.hlsl"
			#endif
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ProbeVolumeVariants.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DecalInput.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderVariablesDecal.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DBuffer.hlsl"

			#if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#if _RENDER_PASS_ENABLED
			#define GBUFFER3 0
			#define GBUFFER4 1
			#if ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 )
			FRAMEBUFFER_INPUT_X_FLOAT(GBUFFER3);
			#else
			FRAMEBUFFER_INPUT_X_HALF(GBUFFER3);
			#endif
			#if ( UNITY_VERSION >= 60020000 )
			FRAMEBUFFER_INPUT_X_UINT(GBUFFER4);
			#else
			FRAMEBUFFER_INPUT_X_HALF(GBUFFER4);
			#endif
			#endif

            #define ASE_NEEDS_TEXTURE_COORDINATES0
            #define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
            #define ASE_NEEDS_WORLD_POSITION
            #define ASE_NEEDS_FRAG_WORLD_POSITION
            #define ASE_NEEDS_WORLD_TANGENT
            #define ASE_NEEDS_FRAG_WORLD_TANGENT
            #define ASE_NEEDS_WORLD_NORMAL
            #define ASE_NEEDS_FRAG_WORLD_NORMAL
            #define ASE_NEEDS_VERT_NORMAL
            #define ASE_NEEDS_VERT_TANGENT


			struct SurfaceDescription
			{
				float3 BaseColor;
				float Alpha;
				float3 NormalTS;
				float NormalAlpha;
				float Metallic;
				float Occlusion;
				float Smoothness;
				float MAOSAlpha;
			};

			struct Attributes
			{
				float3 positionOS : POSITION;
				float3 normalOS : NORMAL;
				float4 tangentOS : TANGENT;
				float4 uv0 : TEXCOORD0;
				float4 uv1 : TEXCOORD1;
				float4 uv2 : TEXCOORD2;
				
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				float3 normalWS : TEXCOORD1;
				float4 tangentWS : TEXCOORD2;
				float4 texCoord0 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_texcoord5 : TEXCOORD5;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

            CBUFFER_START(UnityPerMaterial)
			float4 _BaseColorMap_ST;
			float4 _ParallaxMap_ST;
			float4 _BaseColor;
			float3 _EmissiveColor;
			float _Rotation;
			half _EmissiveIntensity;
			float _MaskOpacityChannel;
			half _MaskmapSmoothness;
			half _MaskmapAO;
			half _MaskmapMetal;
			float _DecalMaskMapBlueScale1;
			float _NormalOpacityChannel;
			float _NormalScale;
			float _HeightOffset;
			float _AlbedoAffectEmissive;
			float _HeightScale;
			half _DecalOpacity;
			float _EnableParallax;
			float _ParallaxAmplitude;
			half _FlipbookID;
			half _FlipbookSpeed;
			half _FlipbookRows;
			half _FlipbookColumns;
			float _EnableHeight;
			float _AffectEmission;
			float _DrawOrder;
			float _DecalMeshBiasType;
			float _DecalMeshDepthBias;
			float _DecalMeshViewBias;
			#if defined(DECAL_ANGLE_FADE)
			float _DecalAngleFadeSupported;
			#endif
			UNITY_TEXTURE_STREAMING_DEBUG_VARS;
			CBUFFER_END

            #ifdef SCENEPICKINGPASS
				float4 _SelectionID;
            #endif

            #ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
            #endif

			TEXTURE2D(_BaseColorMap);
			TEXTURE2D(_ParallaxMap);
			SAMPLER(sampler_ParallaxMap);
			SAMPLER(sampler_BaseColorMap);
			TEXTURE2D(_NormalMap);
			SAMPLER(sampler_NormalMap);
			TEXTURE2D(_MaskMap);


			inline float3 POM( TEXTURE2D(heightMap), SAMPLER(samplerheightMap), float2 uvs, float2 dx, float2 dy, float3 normalWorld, float3 viewWorld, float3 viewDirTan, int minSamples, int maxSamples, int sidewallSteps, float parallax, float refPlane, float2 tilling, float2 curv, int index )
			{
				float3 result = 0;
				float stepIndex = 0;
				float numSteps = floor( lerp( (float)maxSamples, (float)minSamples, saturate( dot( normalWorld, viewWorld ) ) ) );
				float layerHeight = 1.0 / numSteps;
				float2 plane = parallax * ( viewDirTan.xy / viewDirTan.z );
				uvs.xy += refPlane * plane;
				float2 deltaTex = -plane * layerHeight;
				float2 prevTexOffset = 0;
				float prevRayZ = 1.0f;
				float prevHeight = 0.0f;
				float2 currTexOffset = deltaTex;
				float currRayZ = 1.0f - layerHeight;
				float currHeight = 0.0f;
				float intersection = 0;
				float2 finalTexOffset = 0;
				while ( stepIndex < numSteps + 1 )
				{
				 	currHeight = SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + currTexOffset, dx, dy ).r;
				 	if ( stepIndex == 0 ) prevHeight = currHeight;
				 	if ( currHeight > currRayZ )
				 	{
				 	 	stepIndex = numSteps + 1;
				 	}
				 	else
				 	{
				 	 	stepIndex++;
				 	 	prevTexOffset = currTexOffset;
				 	 	prevRayZ = currRayZ;
				 	 	prevHeight = currHeight;
				 	 	currTexOffset += deltaTex;
				 	 	currRayZ -= layerHeight;
				 	}
				}
				float sectionSteps = sidewallSteps;
				float sectionIndex = 0;
				float newZ = 0;
				float newHeight = 0;
				while ( sectionIndex < sectionSteps )
				{
				 	intersection = ( prevHeight - prevRayZ ) / ( prevHeight - currHeight + currRayZ - prevRayZ );
				 	finalTexOffset = prevTexOffset + intersection * deltaTex;
				 	newZ = prevRayZ - intersection * layerHeight;
				 	newHeight = SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + finalTexOffset, dx, dy ).r;
				 	if ( newHeight > newZ )
				 	{
				 	 	currTexOffset = finalTexOffset;
				 	 	currHeight = newHeight;
				 	 	currRayZ = newZ;
				 	 	deltaTex = intersection * deltaTex;
				 	 	layerHeight = intersection * layerHeight;
				 	}
				 	else
				 	{
				 	 	prevTexOffset = finalTexOffset;
				 	 	prevHeight = newHeight;
				 	 	prevRayZ = newZ;
				 	 	deltaTex = ( 1 - intersection ) * deltaTex;
				 	 	layerHeight = ( 1 - intersection ) * layerHeight;
				 	}
				 	sectionIndex++;
				}
				float pomAfterH = currHeight - currRayZ;
				float pomBeforeH = prevHeight - prevRayZ;
				float pomCrossZ = currRayZ + ( pomAfterH / max( pomAfterH - pomBeforeH, 1e-5 ) ) * ( prevRayZ - currRayZ );
				float pomDepth = saturate( 1.0 - pomCrossZ );
				return float3( uvs.xy + finalTexOffset, pomDepth );
			}
			
			float _SwitchNormalOpacity( float m_switch, float m_BaseColorMapAlpha, float m_MaskMapBlue )
			{
				if(m_switch ==0)
					return m_BaseColorMapAlpha;
				else if(m_switch ==1)
					return m_MaskMapBlue;
				else
				return float(0);
			}
			
			float _SwitchMaskOpacity( float m_switch, float m_BaseColorMapAlpha, float m_MaskMapBlue )
			{
				if(m_switch ==0)
					return m_BaseColorMapAlpha;
				else if(m_switch ==1)
					return m_MaskMapBlue;
				else
				return float(0);
			}
			

            void GetSurfaceData(PackedVaryings input, SurfaceDescription surfaceDescription, out DecalSurfaceData surfaceData)
            {
                #if defined(LOD_FADE_CROSSFADE)
					LODFadeCrossFade( input.positionCS );
                #endif

                half fadeFactor = half(1.0);

                ZERO_INITIALIZE(DecalSurfaceData, surfaceData);
                surfaceData.occlusion = half(1.0);
                surfaceData.smoothness = half(0);

                #ifdef _MATERIAL_AFFECTS_NORMAL
                    surfaceData.normalWS.w = half(1.0);
                #else
                    surfaceData.normalWS.w = half(0.0);
                #endif

                surfaceData.baseColor.xyz = half3(surfaceDescription.BaseColor);
                surfaceData.baseColor.w = half(surfaceDescription.Alpha * fadeFactor);

                #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR)
                    #if defined(_MATERIAL_AFFECTS_NORMAL)
						surfaceData.normalWS.xyz = normalize(mul((half3x3)normalToWorld, surfaceDescription.NormalTS.xyz));
                    #else
						surfaceData.normalWS.xyz = normalize(normalToWorld[2].xyz);
                    #endif
                #elif (SHADERPASS == SHADERPASS_DBUFFER_MESH) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
                    #if defined(_MATERIAL_AFFECTS_NORMAL)
                        float sgn = input.tangentWS.w;
                        float3 bitangent = sgn * cross(input.normalWS.xyz, input.tangentWS.xyz);
                        half3x3 tangentToWorld = half3x3(input.tangentWS.xyz, bitangent.xyz, input.normalWS.xyz);
                        surfaceData.normalWS.xyz = normalize(TransformTangentToWorld(surfaceDescription.NormalTS, tangentToWorld));
                    #else
						surfaceData.normalWS.xyz = normalize(half3(input.normalWS));
                    #endif
                #endif

                surfaceData.normalWS.w = surfaceDescription.NormalAlpha * fadeFactor;

				#if defined( _MATERIAL_AFFECTS_MAOS )
					surfaceData.metallic = half(surfaceDescription.Metallic);
					surfaceData.occlusion = half(surfaceDescription.Occlusion);
					surfaceData.smoothness = half(surfaceDescription.Smoothness);
					surfaceData.MAOSAlpha = half(surfaceDescription.MAOSAlpha * fadeFactor);
				#endif
            }

            #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR)
            #define DECAL_PROJECTOR
            #endif

            #if (SHADERPASS == SHADERPASS_DBUFFER_MESH) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_MESH) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
            #define DECAL_MESH
            #endif

            #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DBUFFER_MESH)
            #define DECAL_DBUFFER
            #endif

            #if (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH)
            #define DECAL_SCREEN_SPACE
            #endif

            #if (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
            #define DECAL_GBUFFER
            #endif

            #if (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_PROJECTOR) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_MESH)
            #define DECAL_FORWARD_EMISSIVE
            #endif

            #if ((!defined(_MATERIAL_AFFECTS_NORMAL) && defined(_MATERIAL_AFFECTS_ALBEDO)) || (defined(_MATERIAL_AFFECTS_NORMAL) && defined(_MATERIAL_AFFECTS_NORMAL_BLEND))) && (defined(DECAL_SCREEN_SPACE) || defined(DECAL_GBUFFER))
            #define DECAL_RECONSTRUCT_NORMAL
            #elif defined(DECAL_ANGLE_FADE)
            #define DECAL_LOAD_NORMAL
            #endif

            #ifdef _DECAL_LAYERS
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareRenderingLayerTexture.hlsl"
            #endif

            #if defined(DECAL_LOAD_NORMAL)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareNormalsTexture.hlsl"
            #endif

            #if defined(DECAL_PROJECTOR) || defined(DECAL_RECONSTRUCT_NORMAL)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"
            #endif

            #ifdef DECAL_MESH
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/DecalMeshBiasTypeEnum.cs.hlsl"
            #endif

            #ifdef DECAL_RECONSTRUCT_NORMAL
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/NormalReconstruction.hlsl"
            #endif

			void MeshDecalsPositionZBias(inout PackedVaryings input)
			{
            #if UNITY_REVERSED_Z
				input.positionCS.z -= _DecalMeshDepthBias;
            #else
				input.positionCS.z += _DecalMeshDepthBias;
            #endif
			}

			PackedVaryings Vert(Attributes inputMesh  )
			{
				if (_DecalMeshBiasType == DECALMESHDEPTHBIASTYPE_VIEW_BIAS)
				{
					float3 viewDirectionOS = GetObjectSpaceNormalizeViewDir(inputMesh.positionOS);
					inputMesh.positionOS += viewDirectionOS * (_DecalMeshViewBias);
				}

				PackedVaryings packedOutput;
				ZERO_INITIALIZE(PackedVaryings, packedOutput);

				UNITY_SETUP_INSTANCE_ID(inputMesh);
				UNITY_TRANSFER_INSTANCE_ID(inputMesh, packedOutput);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(packedOutput);

				float3 ase_normalWS = TransformObjectToWorldNormal( inputMesh.normalOS );
				float3 ase_tangentWS = TransformObjectToWorldDir( inputMesh.tangentOS.xyz );
				float ase_tangentSign = inputMesh.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				packedOutput.ase_texcoord4.xyz = ase_bitangentWS;
				
				packedOutput.ase_texcoord5 = float4(inputMesh.positionOS,1);
				
				//setting value to unused interpolator channels and avoid initialization warnings
				packedOutput.ase_texcoord4.w = 0;

				VertexPositionInputs vertexInput = GetVertexPositionInputs(inputMesh.positionOS.xyz);

				float3 positionWS = TransformObjectToWorld(inputMesh.positionOS);

				float3 normalWS = TransformObjectToWorldNormal(inputMesh.normalOS);
				float4 tangentWS = float4(TransformObjectToWorldDir(inputMesh.tangentOS.xyz), inputMesh.tangentOS.w);

				packedOutput.positionWS.xyz =  positionWS;
				packedOutput.normalWS.xyz =  normalWS;
				packedOutput.tangentWS.xyzw =  tangentWS;
				packedOutput.texCoord0.xyzw =  inputMesh.uv0;
				packedOutput.positionCS = TransformWorldToHClip(positionWS);

				if (_DecalMeshBiasType == DECALMESHDEPTHBIASTYPE_DEPTH_BIAS)
				{
					MeshDecalsPositionZBias(packedOutput);
				}

				return packedOutput;
			}

			void Frag(PackedVaryings packedInput,
				OUTPUT_DBUFFER(outDBuffer)
				
			)
			{
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(packedInput);
				UNITY_SETUP_INSTANCE_ID(packedInput);

				half angleFadeFactor = 1.0;

            // Only screen space needs flip logic, other passes do not setup needed properties so we skip here
            #if defined(DECAL_SCREEN_SPACE)
				TransformScreenUV(packedInput.positionCS, _ScreenSize.y);
            #endif

            #ifdef _DECAL_LAYERS
            #ifdef _RENDER_PASS_ENABLED
				#if ( UNITY_VERSION >= 60020000 )
				uint surfaceRenderingLayer = LOAD_FRAMEBUFFER_X_INPUT(GBUFFER4, packedInput.positionCS.xy).r;
				#else
				uint surfaceRenderingLayer = DecodeMeshRenderingLayer(LOAD_FRAMEBUFFER_X_INPUT(GBUFFER4, packedInput.positionCS.xy).r);
				#endif
            #else
				uint surfaceRenderingLayer = LoadSceneRenderingLayer(packedInput.positionCS.xy);
            #endif
				#if ( UNITY_VERSION >= 60030000 )
				uint projectorRenderingLayer = asuint(UNITY_ACCESS_INSTANCED_PROP(Decal, _DecalLayerMaskFromDecal));
				#else
				uint projectorRenderingLayer = uint(UNITY_ACCESS_INSTANCED_PROP(Decal, _DecalLayerMaskFromDecal));
				#endif
				clip((surfaceRenderingLayer & projectorRenderingLayer) - 0.1);
            #endif

			#if defined(DECAL_PROJECTOR)
			#if UNITY_REVERSED_Z
			#if _RENDER_PASS_ENABLED
				float depth = LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy).x;
			#else
				float depth = LoadSceneDepth(packedInput.positionCS.xy);
			#endif
			#else
			#if _RENDER_PASS_ENABLED
				float depth = lerp(UNITY_NEAR_CLIP_VALUE, 1, LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy));
			#else
			    // Adjust z to match NDC for OpenGL
				float depth = lerp(UNITY_NEAR_CLIP_VALUE, 1, LoadSceneDepth(packedInput.positionCS.xy));
			#endif
			#endif
			#endif

			#if defined(DECAL_RECONSTRUCT_NORMAL)
				#if defined(_RENDER_PASS_ENABLED) && ( ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 ) )
					half3 normalWS = half3(ReconstructNormalDerivative(packedInput.positionCS.xy, LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy).x));
				#elif defined(_DECAL_NORMAL_BLEND_HIGH)
					half3 normalWS = half3(ReconstructNormalTap9(packedInput.positionCS.xy));
				#elif defined(_DECAL_NORMAL_BLEND_MEDIUM)
					half3 normalWS = half3(ReconstructNormalTap5(packedInput.positionCS.xy));
				#else
					half3 normalWS = half3(ReconstructNormalDerivative(packedInput.positionCS.xy));
				#endif
			#elif defined(DECAL_LOAD_NORMAL)
				#if defined(_RENDER_PASS_ENABLED) && ( ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 ) )
					half3 normalWS = normalize(LOAD_FRAMEBUFFER_X_INPUT(GBUFFER2, packedInput.positionCS.xy).rgb);
				#else
					half3 normalWS = half3(LoadSceneNormals(packedInput.positionCS.xy));
				#endif
			#endif

				float2 positionSS = FoveatedRemapNonUniformToLinearCS(packedInput.positionCS.xy) * _ScreenSize.zw;

				float3 positionWS = packedInput.positionWS.xyz;
				half3 viewDirectionWS = half3(1.0, 1.0, 1.0);

				DecalSurfaceData surfaceData;
				SurfaceDescription surfaceDescription;

				float temp_output_1307_0 = radians( _Rotation );
				float temp_output_1301_0 = cos( temp_output_1307_0 );
				float2 break1305 = ( packedInput.texCoord0.xy - float2( 0.5,0.5 ) );
				float temp_output_1300_0 = sin( temp_output_1307_0 );
				float2 appendResult1295 = (float2(( ( temp_output_1301_0 * break1305.x ) + ( temp_output_1300_0 * break1305.y ) ) , ( ( temp_output_1301_0 * break1305.y ) - ( temp_output_1300_0 * break1305.x ) )));
				float2 temp_output_1353_0 = (_BaseColorMap_ST).xy;
				float2 _Vector0 = float2(0.5,0.5);
				// *** BEGIN Flipbook UV Animation vars ***
				// Total tiles of Flipbook Texture
				float fbtotaltiles1358 = min( _FlipbookColumns * _FlipbookRows, 9.0 + 1 );
				// Offsets for cols and rows of Flipbook Texture
				float fbcolsoffset1358 = 1.0f / _FlipbookColumns;
				float fbrowsoffset1358 = 1.0f / _FlipbookRows;
				// Speed of animation
				float fbspeed1358 = _Time[ 1 ] * _FlipbookSpeed;
				// UV Tiling (col and row offset)
				float2 fbtiling1358 = float2(fbcolsoffset1358, fbrowsoffset1358);
				// UV Offset - calculate current tile linear index, and convert it to (X * coloffset, Y * rowoffset)
				// Calculate current tile linear index
				float fbcurrenttileindex1358 = floor( fmod( fbspeed1358 + _FlipbookID, fbtotaltiles1358) );
				fbcurrenttileindex1358 += ( fbcurrenttileindex1358 < 0) ? fbtotaltiles1358 : 0;
				// Obtain Offset X coordinate from current tile linear index
				float fblinearindextox1358 = round ( fmod ( fbcurrenttileindex1358, _FlipbookColumns ) );
				// Reverse X animation if speed is negative
				fblinearindextox1358 = (_FlipbookSpeed > 0 ? fblinearindextox1358 : (int)_FlipbookColumns - fblinearindextox1358);
				// Multiply Offset X by coloffset
				float fboffsetx1358 = fblinearindextox1358 * fbcolsoffset1358;
				// Obtain Offset Y coordinate from current tile linear index
				float fblinearindextoy1358 = round( fmod( ( fbcurrenttileindex1358 - fblinearindextox1358 ) / _FlipbookColumns, _FlipbookRows ) );
				// Reverse Y to get tiles from Top to Bottom and Reverse Y animation if speed is negative
				fblinearindextoy1358 = (_FlipbookSpeed <  0 ? fblinearindextoy1358 : (int)_FlipbookRows - fblinearindextoy1358);
				// Multiply Offset Y by rowoffset
				float fboffsety1358 = fblinearindextoy1358 * fbrowsoffset1358;
				// UV Offset
				float2 fboffset1358 = float2(fboffsetx1358, fboffsety1358);
				// Flipbook UV
				float2 fbuv1358 = ( ( ( ( appendResult1295 * temp_output_1353_0 ) + float2( 0.5,0.5 ) ) + (_BaseColorMap_ST).zw ) - ( ( ( temp_output_1353_0 / 1.0 ) * _Vector0 ) - _Vector0 ) ) * fbtiling1358 + fboffset1358;
				// *** END Flipbook UV Animation vars ***
				int flipbookFrame1358 = ( ( int )fbcurrenttileindex1358);
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - packedInput.positionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirWS = normalize( ase_viewVectorWS );
				float3 ase_bitangentWS = packedInput.ase_texcoord4.xyz;
				float3 tanToWorld0 = float3( packedInput.tangentWS.xyz.x, ase_bitangentWS.x, packedInput.normalWS.x );
				float3 tanToWorld1 = float3( packedInput.tangentWS.xyz.y, ase_bitangentWS.y, packedInput.normalWS.y );
				float3 tanToWorld2 = float3( packedInput.tangentWS.xyz.z, ase_bitangentWS.z, packedInput.normalWS.z );
				float3 ase_viewVectorTS =  tanToWorld0 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - packedInput.positionWS : UNITY_MATRIX_V[ 2 ].xyz ).x + tanToWorld1 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - packedInput.positionWS : UNITY_MATRIX_V[ 2 ].xyz ).y  + tanToWorld2 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - packedInput.positionWS : UNITY_MATRIX_V[ 2 ].xyz ).z;
				float3 ase_viewDirTS = normalize( ase_viewVectorTS );
				float3 OffsetPOM382 = POM( _ParallaxMap, sampler_ParallaxMap, fbuv1358, ddx( fbuv1358 ), ddy( fbuv1358 ), packedInput.normalWS, ase_viewDirWS, ase_viewDirTS, 8, 24, 4, ( _ParallaxAmplitude * 0.01 ), 0, _ParallaxMap_ST.xy, float2( 0, 0 ), 0 );
				float2 lerpResult1376 = lerp( fbuv1358 , OffsetPOM382.xy , _EnableParallax);
				float2 UV1050 = lerpResult1376;
				float2 UV_DDX1265 = ddx( fbuv1358 );
				float2 UV_DDY1266 = ddy( fbuv1358 );
				float4 tex2DNode445 = SAMPLE_TEXTURE2D_GRAD( _BaseColorMap, sampler_BaseColorMap, UV1050, UV_DDX1265, UV_DDY1266 );
				float3 BaseColor554 = ( (tex2DNode445).rgb * (_BaseColor).rgb );
				
				float BaseColorMap_Alpha631 = tex2DNode445.a;
				float temp_output_523_0 = ( BaseColorMap_Alpha631 * ( 1.0 - _DecalOpacity ) );
				float3 temp_output_702_0 = ( packedInput.ase_texcoord5.xyz + float3( 0.5,0.5,0.5 ) );
				float temp_output_698_0 = saturate( ( ( _HeightScale * ( temp_output_702_0 * ( 1.0 - temp_output_702_0 ) ).y ) + _HeightOffset ) );
				float smoothstepResult705 = smoothstep( temp_output_698_0 , ( temp_output_698_0 + 0.001 ) , ( SAMPLE_TEXTURE2D_GRAD( _ParallaxMap, sampler_ParallaxMap, UV1050, UV_DDX1265, UV_DDY1266 ).r * SAMPLE_TEXTURE2D_GRAD( _ParallaxMap, sampler_ParallaxMap, UV1050, UV_DDX1265, UV_DDY1266 ).r ));
				float Height746 = smoothstepResult705;
				float lerpResult1383 = lerp( temp_output_523_0 , ( temp_output_523_0 * Height746 ) , _EnableHeight);
				float Alpha635 = lerpResult1383;
				
				float3 unpack444 = UnpackNormalScale( SAMPLE_TEXTURE2D_GRAD( _NormalMap, sampler_NormalMap, UV1050, UV_DDX1265, UV_DDY1266 ), _NormalScale );
				unpack444.z = lerp( 1, unpack444.z, saturate(_NormalScale) );
				float3 Normal556 = unpack444;
				
				float m_switch857 = _NormalOpacityChannel;
				float m_BaseColorMapAlpha857 = temp_output_523_0;
				float4 tex2DNode607 = SAMPLE_TEXTURE2D_GRAD( _MaskMap, sampler_BaseColorMap, UV1050, UV_DDX1265, UV_DDY1266 );
				float Opacity_Mask632 = tex2DNode607.b;
				float m_MaskMapBlue857 = ( _DecalMaskMapBlueScale1 * Opacity_Mask632 );
				float local_SwitchNormalOpacity857 = _SwitchNormalOpacity( m_switch857 , m_BaseColorMapAlpha857 , m_MaskMapBlue857 );
				float lerpResult1382 = lerp( local_SwitchNormalOpacity857 , ( local_SwitchNormalOpacity857 * Height746 ) , _EnableHeight);
				float Alpha_Normal636 = lerpResult1382;
				
				float Metallic624 = ( _MaskmapMetal * tex2DNode607.r );
				
				float Occlusion626 = saturate( ( ( 1.0 - _MaskmapAO ) * tex2DNode607.g ) );
				
				float Smoothness625 = ( _MaskmapSmoothness * tex2DNode607.a );
				
				float m_switch858 = _MaskOpacityChannel;
				float m_BaseColorMapAlpha858 = temp_output_523_0;
				float m_MaskMapBlue858 = ( _DecalMaskMapBlueScale1 * Opacity_Mask632 );
				float local_SwitchMaskOpacity858 = _SwitchMaskOpacity( m_switch858 , m_BaseColorMapAlpha858 , m_MaskMapBlue858 );
				float lerpResult1381 = lerp( local_SwitchMaskOpacity858 , ( local_SwitchMaskOpacity858 * Height746 ) , _EnableHeight);
				float Alpha_MSO637 = lerpResult1381;
				

				surfaceDescription.BaseColor = BaseColor554;
				surfaceDescription.Alpha = Alpha635;
				surfaceDescription.NormalTS = Normal556;
				surfaceDescription.NormalAlpha = Alpha_Normal636;

			#if defined( _MATERIAL_AFFECTS_MAOS )
				surfaceDescription.Metallic = Metallic624;
				surfaceDescription.Occlusion = Occlusion626;
				surfaceDescription.Smoothness = Smoothness625;
				surfaceDescription.MAOSAlpha = Alpha_MSO637;
			#endif

				GetSurfaceData(packedInput, surfaceDescription, surfaceData);
				ENCODE_INTO_DBUFFER(surfaceData, outDBuffer);

			}

            ENDHLSL
        }

		
        Pass
        {
            
			Name "DecalMeshForwardEmissive"
            Tags { "LightMode"="DecalMeshForwardEmissive" }

			Blend 0 SrcAlpha One
			ZTest LEqual
			ZWrite Off

			HLSLPROGRAM

			#define _MATERIAL_AFFECTS_ALBEDO 1
			#define _MATERIAL_AFFECTS_NORMAL 1
			#define _MATERIAL_AFFECTS_NORMAL_BLEND 1
			#define  _MATERIAL_AFFECTS_MAOS 1
			#define _MATERIAL_AFFECTS_EMISSION 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex Vert
			#pragma fragment Frag
			#pragma multi_compile_instancing
			#pragma editor_sync_compilation

			#pragma multi_compile _ _DECAL_LAYERS

            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Common.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            #define ATTRIBUTES_NEED_NORMAL
            #define ATTRIBUTES_NEED_TANGENT
            #define ATTRIBUTES_NEED_TEXCOORD0
            #define ATTRIBUTES_NEED_TEXCOORD1
            #define ATTRIBUTES_NEED_TEXCOORD2
            #define VARYINGS_NEED_POSITION_WS
            #define VARYINGS_NEED_NORMAL_WS
            #define VARYINGS_NEED_TANGENT_WS
            #define VARYINGS_NEED_TEXCOORD0

            #define HAVE_MESH_MODIFICATION

            #define SHADERPASS SHADERPASS_FORWARD_EMISSIVE_MESH

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#if ( UNITY_VERSION >= 60010000 )
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Fog.hlsl"
			#endif
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ProbeVolumeVariants.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DecalInput.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderVariablesDecal.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DBuffer.hlsl"

			#if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#if _RENDER_PASS_ENABLED
			#define GBUFFER3 0
			#define GBUFFER4 1
			#if ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 )
			FRAMEBUFFER_INPUT_X_FLOAT(GBUFFER3);
			#else
			FRAMEBUFFER_INPUT_X_HALF(GBUFFER3);
			#endif
			#if ( UNITY_VERSION >= 60020000 )
			FRAMEBUFFER_INPUT_X_UINT(GBUFFER4);
			#else
			FRAMEBUFFER_INPUT_X_HALF(GBUFFER4);
			#endif
			#endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_POSITION
			#define ASE_NEEDS_WORLD_TANGENT
			#define ASE_NEEDS_FRAG_WORLD_TANGENT
			#define ASE_NEEDS_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_NORMAL
			#define ASE_NEEDS_VERT_NORMAL
			#define ASE_NEEDS_VERT_TANGENT


			struct SurfaceDescription
			{
				float3 BaseColor;
				float Alpha;
				float3 NormalTS;
				float NormalAlpha;
				float Metallic;
				float Occlusion;
				float Smoothness;
				float MAOSAlpha;
				float3 Emission;
			};

            struct Attributes
			{
				float3 positionOS : POSITION;
				float3 normalOS : NORMAL;
				float4 tangentOS : TANGENT;
				float4 uv0 : TEXCOORD0;
				float4 uv1 : TEXCOORD1;
				float4 uv2 : TEXCOORD2;
				
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				float3 normalWS : TEXCOORD1;
				float4 tangentWS : TEXCOORD2;
				float4 texCoord0 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_texcoord5 : TEXCOORD5;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

            CBUFFER_START(UnityPerMaterial)
			float4 _BaseColorMap_ST;
			float4 _ParallaxMap_ST;
			float4 _BaseColor;
			float3 _EmissiveColor;
			float _Rotation;
			half _EmissiveIntensity;
			float _MaskOpacityChannel;
			half _MaskmapSmoothness;
			half _MaskmapAO;
			half _MaskmapMetal;
			float _DecalMaskMapBlueScale1;
			float _NormalOpacityChannel;
			float _NormalScale;
			float _HeightOffset;
			float _AlbedoAffectEmissive;
			float _HeightScale;
			half _DecalOpacity;
			float _EnableParallax;
			float _ParallaxAmplitude;
			half _FlipbookID;
			half _FlipbookSpeed;
			half _FlipbookRows;
			half _FlipbookColumns;
			float _EnableHeight;
			float _AffectEmission;
			float _DrawOrder;
			float _DecalMeshBiasType;
			float _DecalMeshDepthBias;
			float _DecalMeshViewBias;
			#if defined(DECAL_ANGLE_FADE)
			float _DecalAngleFadeSupported;
			#endif
			UNITY_TEXTURE_STREAMING_DEBUG_VARS;
			CBUFFER_END

            #ifdef SCENEPICKINGPASS
				float4 _SelectionID;
            #endif

            #ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
            #endif

			TEXTURE2D(_BaseColorMap);
			TEXTURE2D(_ParallaxMap);
			SAMPLER(sampler_ParallaxMap);
			SAMPLER(sampler_BaseColorMap);
			TEXTURE2D(_NormalMap);
			SAMPLER(sampler_NormalMap);
			TEXTURE2D(_MaskMap);
			TEXTURE2D(_EmissiveColorMap);
			SAMPLER(sampler_EmissiveColorMap);


			inline float3 POM( TEXTURE2D(heightMap), SAMPLER(samplerheightMap), float2 uvs, float2 dx, float2 dy, float3 normalWorld, float3 viewWorld, float3 viewDirTan, int minSamples, int maxSamples, int sidewallSteps, float parallax, float refPlane, float2 tilling, float2 curv, int index )
			{
				float3 result = 0;
				float stepIndex = 0;
				float numSteps = floor( lerp( (float)maxSamples, (float)minSamples, saturate( dot( normalWorld, viewWorld ) ) ) );
				float layerHeight = 1.0 / numSteps;
				float2 plane = parallax * ( viewDirTan.xy / viewDirTan.z );
				uvs.xy += refPlane * plane;
				float2 deltaTex = -plane * layerHeight;
				float2 prevTexOffset = 0;
				float prevRayZ = 1.0f;
				float prevHeight = 0.0f;
				float2 currTexOffset = deltaTex;
				float currRayZ = 1.0f - layerHeight;
				float currHeight = 0.0f;
				float intersection = 0;
				float2 finalTexOffset = 0;
				while ( stepIndex < numSteps + 1 )
				{
				 	currHeight = SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + currTexOffset, dx, dy ).r;
				 	if ( stepIndex == 0 ) prevHeight = currHeight;
				 	if ( currHeight > currRayZ )
				 	{
				 	 	stepIndex = numSteps + 1;
				 	}
				 	else
				 	{
				 	 	stepIndex++;
				 	 	prevTexOffset = currTexOffset;
				 	 	prevRayZ = currRayZ;
				 	 	prevHeight = currHeight;
				 	 	currTexOffset += deltaTex;
				 	 	currRayZ -= layerHeight;
				 	}
				}
				float sectionSteps = sidewallSteps;
				float sectionIndex = 0;
				float newZ = 0;
				float newHeight = 0;
				while ( sectionIndex < sectionSteps )
				{
				 	intersection = ( prevHeight - prevRayZ ) / ( prevHeight - currHeight + currRayZ - prevRayZ );
				 	finalTexOffset = prevTexOffset + intersection * deltaTex;
				 	newZ = prevRayZ - intersection * layerHeight;
				 	newHeight = SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + finalTexOffset, dx, dy ).r;
				 	if ( newHeight > newZ )
				 	{
				 	 	currTexOffset = finalTexOffset;
				 	 	currHeight = newHeight;
				 	 	currRayZ = newZ;
				 	 	deltaTex = intersection * deltaTex;
				 	 	layerHeight = intersection * layerHeight;
				 	}
				 	else
				 	{
				 	 	prevTexOffset = finalTexOffset;
				 	 	prevHeight = newHeight;
				 	 	prevRayZ = newZ;
				 	 	deltaTex = ( 1 - intersection ) * deltaTex;
				 	 	layerHeight = ( 1 - intersection ) * layerHeight;
				 	}
				 	sectionIndex++;
				}
				float pomAfterH = currHeight - currRayZ;
				float pomBeforeH = prevHeight - prevRayZ;
				float pomCrossZ = currRayZ + ( pomAfterH / max( pomAfterH - pomBeforeH, 1e-5 ) ) * ( prevRayZ - currRayZ );
				float pomDepth = saturate( 1.0 - pomCrossZ );
				return float3( uvs.xy + finalTexOffset, pomDepth );
			}
			
			float _SwitchNormalOpacity( float m_switch, float m_BaseColorMapAlpha, float m_MaskMapBlue )
			{
				if(m_switch ==0)
					return m_BaseColorMapAlpha;
				else if(m_switch ==1)
					return m_MaskMapBlue;
				else
				return float(0);
			}
			
			float _SwitchMaskOpacity( float m_switch, float m_BaseColorMapAlpha, float m_MaskMapBlue )
			{
				if(m_switch ==0)
					return m_BaseColorMapAlpha;
				else if(m_switch ==1)
					return m_MaskMapBlue;
				else
				return float(0);
			}
			

            void GetSurfaceData(SurfaceDescription surfaceDescription, float4 positionCS, out DecalSurfaceData surfaceData)
            {
                #if defined(LOD_FADE_CROSSFADE)
					LODFadeCrossFade( positionCS );
                #endif

                half fadeFactor = half(1.0);

                ZERO_INITIALIZE(DecalSurfaceData, surfaceData);
                surfaceData.occlusion = half(1.0);
                surfaceData.smoothness = half(0);

                #ifdef _MATERIAL_AFFECTS_NORMAL
                    surfaceData.normalWS.w = half(1.0);
                #else
                    surfaceData.normalWS.w = half(0.0);
                #endif

				#if defined( _MATERIAL_AFFECTS_EMISSION )
					surfaceData.emissive.rgb = half3(surfaceDescription.Emission.rgb * fadeFactor);
				#endif

                surfaceData.baseColor.xyz = half3(surfaceDescription.BaseColor);
                surfaceData.baseColor.w = half(surfaceDescription.Alpha * fadeFactor);

                surfaceData.normalWS.w = surfaceDescription.NormalAlpha * fadeFactor;

				#if defined( _MATERIAL_AFFECTS_MAOS )
					surfaceData.metallic = half(surfaceDescription.Metallic);
					surfaceData.occlusion = half(surfaceDescription.Occlusion);
					surfaceData.smoothness = half(surfaceDescription.Smoothness);
					surfaceData.MAOSAlpha = half(surfaceDescription.MAOSAlpha * fadeFactor);
				#endif
            }

            #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR)
            #define DECAL_PROJECTOR
            #endif

            #if (SHADERPASS == SHADERPASS_DBUFFER_MESH) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_MESH) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
            #define DECAL_MESH
            #endif

            #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DBUFFER_MESH)
            #define DECAL_DBUFFER
            #endif

            #if (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH)
            #define DECAL_SCREEN_SPACE
            #endif

            #if (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
            #define DECAL_GBUFFER
            #endif

            #if (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_PROJECTOR) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_MESH)
            #define DECAL_FORWARD_EMISSIVE
            #endif

            #if ((!defined(_MATERIAL_AFFECTS_NORMAL) && defined(_MATERIAL_AFFECTS_ALBEDO)) || (defined(_MATERIAL_AFFECTS_NORMAL) && defined(_MATERIAL_AFFECTS_NORMAL_BLEND))) && (defined(DECAL_SCREEN_SPACE) || defined(DECAL_GBUFFER))
            #define DECAL_RECONSTRUCT_NORMAL
            #elif defined(DECAL_ANGLE_FADE)
            #define DECAL_LOAD_NORMAL
            #endif

            #ifdef _DECAL_LAYERS
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareRenderingLayerTexture.hlsl"
            #endif

            #if defined(DECAL_LOAD_NORMAL)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareNormalsTexture.hlsl"
            #endif

            #if defined(DECAL_PROJECTOR) || defined(DECAL_RECONSTRUCT_NORMAL)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"
            #endif

            #ifdef DECAL_MESH
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/DecalMeshBiasTypeEnum.cs.hlsl"
            #endif

            #ifdef DECAL_RECONSTRUCT_NORMAL
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/NormalReconstruction.hlsl"
            #endif

			void MeshDecalsPositionZBias(inout PackedVaryings input)
			{
			#if UNITY_REVERSED_Z
				input.positionCS.z -= _DecalMeshDepthBias;
			#else
				input.positionCS.z += _DecalMeshDepthBias;
			#endif
			}

			PackedVaryings Vert(Attributes inputMesh  )
			{
				if (_DecalMeshBiasType == DECALMESHDEPTHBIASTYPE_VIEW_BIAS)
				{
					float3 viewDirectionOS = GetObjectSpaceNormalizeViewDir(inputMesh.positionOS);
					inputMesh.positionOS += viewDirectionOS * (_DecalMeshViewBias);
				}

				PackedVaryings packedOutput;
				ZERO_INITIALIZE(PackedVaryings, packedOutput);

				UNITY_SETUP_INSTANCE_ID(inputMesh);
				UNITY_TRANSFER_INSTANCE_ID(inputMesh, packedOutput);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(packedOutput);

				float3 ase_normalWS = TransformObjectToWorldNormal( inputMesh.normalOS );
				float3 ase_tangentWS = TransformObjectToWorldDir( inputMesh.tangentOS.xyz );
				float ase_tangentSign = inputMesh.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				packedOutput.ase_texcoord4.xyz = ase_bitangentWS;
				
				packedOutput.ase_texcoord5 = float4(inputMesh.positionOS,1);
				
				//setting value to unused interpolator channels and avoid initialization warnings
				packedOutput.ase_texcoord4.w = 0;

				VertexPositionInputs vertexInput = GetVertexPositionInputs(inputMesh.positionOS.xyz);

				float3 positionWS = TransformObjectToWorld(inputMesh.positionOS);
				float3 normalWS = TransformObjectToWorldNormal(inputMesh.normalOS);
				float4 tangentWS = float4(TransformObjectToWorldDir(inputMesh.tangentOS.xyz), inputMesh.tangentOS.w);

				packedOutput.positionCS = TransformWorldToHClip(positionWS);

				if (_DecalMeshBiasType == DECALMESHDEPTHBIASTYPE_DEPTH_BIAS)
				{
					MeshDecalsPositionZBias(packedOutput);
				}

				packedOutput.positionWS.xyz = positionWS;
				packedOutput.normalWS.xyz =  normalWS;
				packedOutput.tangentWS.xyzw =  tangentWS;
				packedOutput.texCoord0.xyzw =  inputMesh.uv0;

				return packedOutput;
			}

			void Frag(PackedVaryings packedInput,
				out half4 outEmissive : SV_Target0
				
			)
			{
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(packedInput);
				UNITY_SETUP_INSTANCE_ID(packedInput);

				half angleFadeFactor = 1.0;

            // Only screen space needs flip logic, other passes do not setup needed properties so we skip here
            #if defined(DECAL_SCREEN_SPACE)
				TransformScreenUV(packedInput.positionCS, _ScreenSize.y);
            #endif

            #ifdef _DECAL_LAYERS
            #ifdef _RENDER_PASS_ENABLED
				#if ( UNITY_VERSION >= 60020000 )
				uint surfaceRenderingLayer = LOAD_FRAMEBUFFER_X_INPUT(GBUFFER4, packedInput.positionCS.xy).r;
				#else
				uint surfaceRenderingLayer = DecodeMeshRenderingLayer(LOAD_FRAMEBUFFER_X_INPUT(GBUFFER4, packedInput.positionCS.xy).r);
				#endif
            #else
				uint surfaceRenderingLayer = LoadSceneRenderingLayer(packedInput.positionCS.xy);
            #endif
				#if ( UNITY_VERSION >= 60030000 )
				uint projectorRenderingLayer = asuint(UNITY_ACCESS_INSTANCED_PROP(Decal, _DecalLayerMaskFromDecal));
				#else
				uint projectorRenderingLayer = uint(UNITY_ACCESS_INSTANCED_PROP(Decal, _DecalLayerMaskFromDecal));
				#endif
				clip((surfaceRenderingLayer & projectorRenderingLayer) - 0.1);
            #endif

			#if defined(DECAL_PROJECTOR)
			#if UNITY_REVERSED_Z
			#if _RENDER_PASS_ENABLED
				float depth = LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy).x;
			#else
				float depth = LoadSceneDepth(packedInput.positionCS.xy);
			#endif
			#else
			#if _RENDER_PASS_ENABLED
				float depth = lerp(UNITY_NEAR_CLIP_VALUE, 1, LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy));
			#else
			    // Adjust z to match NDC for OpenGL
				float depth = lerp(UNITY_NEAR_CLIP_VALUE, 1, LoadSceneDepth(packedInput.positionCS.xy));
			#endif
			#endif
			#endif

			#if defined(DECAL_RECONSTRUCT_NORMAL)
				#if defined(_RENDER_PASS_ENABLED) && ( ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 ) )
					half3 normalWS = half3(ReconstructNormalDerivative(packedInput.positionCS.xy, LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy).x));
				#elif defined(_DECAL_NORMAL_BLEND_HIGH)
					half3 normalWS = half3(ReconstructNormalTap9(packedInput.positionCS.xy));
				#elif defined(_DECAL_NORMAL_BLEND_MEDIUM)
					half3 normalWS = half3(ReconstructNormalTap5(packedInput.positionCS.xy));
				#else
					half3 normalWS = half3(ReconstructNormalDerivative(packedInput.positionCS.xy));
				#endif
			#elif defined(DECAL_LOAD_NORMAL)
				#if defined(_RENDER_PASS_ENABLED) && ( ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 ) )
					half3 normalWS = normalize(LOAD_FRAMEBUFFER_X_INPUT(GBUFFER2, packedInput.positionCS.xy).rgb);
				#else
					half3 normalWS = half3(LoadSceneNormals(packedInput.positionCS.xy));
				#endif
			#endif

				float2 positionSS = FoveatedRemapNonUniformToLinearCS(packedInput.positionCS.xy) * _ScreenSize.zw;

				float3 positionWS = packedInput.positionWS.xyz;
				half3 viewDirectionWS = half3(1.0, 1.0, 1.0);

				DecalSurfaceData surfaceData;
				SurfaceDescription surfaceDescription = (SurfaceDescription)0;

				float temp_output_1307_0 = radians( _Rotation );
				float temp_output_1301_0 = cos( temp_output_1307_0 );
				float2 break1305 = ( packedInput.texCoord0.xy - float2( 0.5,0.5 ) );
				float temp_output_1300_0 = sin( temp_output_1307_0 );
				float2 appendResult1295 = (float2(( ( temp_output_1301_0 * break1305.x ) + ( temp_output_1300_0 * break1305.y ) ) , ( ( temp_output_1301_0 * break1305.y ) - ( temp_output_1300_0 * break1305.x ) )));
				float2 temp_output_1353_0 = (_BaseColorMap_ST).xy;
				float2 _Vector0 = float2(0.5,0.5);
				// *** BEGIN Flipbook UV Animation vars ***
				// Total tiles of Flipbook Texture
				float fbtotaltiles1358 = min( _FlipbookColumns * _FlipbookRows, 9.0 + 1 );
				// Offsets for cols and rows of Flipbook Texture
				float fbcolsoffset1358 = 1.0f / _FlipbookColumns;
				float fbrowsoffset1358 = 1.0f / _FlipbookRows;
				// Speed of animation
				float fbspeed1358 = _Time[ 1 ] * _FlipbookSpeed;
				// UV Tiling (col and row offset)
				float2 fbtiling1358 = float2(fbcolsoffset1358, fbrowsoffset1358);
				// UV Offset - calculate current tile linear index, and convert it to (X * coloffset, Y * rowoffset)
				// Calculate current tile linear index
				float fbcurrenttileindex1358 = floor( fmod( fbspeed1358 + _FlipbookID, fbtotaltiles1358) );
				fbcurrenttileindex1358 += ( fbcurrenttileindex1358 < 0) ? fbtotaltiles1358 : 0;
				// Obtain Offset X coordinate from current tile linear index
				float fblinearindextox1358 = round ( fmod ( fbcurrenttileindex1358, _FlipbookColumns ) );
				// Reverse X animation if speed is negative
				fblinearindextox1358 = (_FlipbookSpeed > 0 ? fblinearindextox1358 : (int)_FlipbookColumns - fblinearindextox1358);
				// Multiply Offset X by coloffset
				float fboffsetx1358 = fblinearindextox1358 * fbcolsoffset1358;
				// Obtain Offset Y coordinate from current tile linear index
				float fblinearindextoy1358 = round( fmod( ( fbcurrenttileindex1358 - fblinearindextox1358 ) / _FlipbookColumns, _FlipbookRows ) );
				// Reverse Y to get tiles from Top to Bottom and Reverse Y animation if speed is negative
				fblinearindextoy1358 = (_FlipbookSpeed <  0 ? fblinearindextoy1358 : (int)_FlipbookRows - fblinearindextoy1358);
				// Multiply Offset Y by rowoffset
				float fboffsety1358 = fblinearindextoy1358 * fbrowsoffset1358;
				// UV Offset
				float2 fboffset1358 = float2(fboffsetx1358, fboffsety1358);
				// Flipbook UV
				float2 fbuv1358 = ( ( ( ( appendResult1295 * temp_output_1353_0 ) + float2( 0.5,0.5 ) ) + (_BaseColorMap_ST).zw ) - ( ( ( temp_output_1353_0 / 1.0 ) * _Vector0 ) - _Vector0 ) ) * fbtiling1358 + fboffset1358;
				// *** END Flipbook UV Animation vars ***
				int flipbookFrame1358 = ( ( int )fbcurrenttileindex1358);
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - packedInput.positionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirWS = normalize( ase_viewVectorWS );
				float3 ase_bitangentWS = packedInput.ase_texcoord4.xyz;
				float3 tanToWorld0 = float3( packedInput.tangentWS.xyz.x, ase_bitangentWS.x, packedInput.normalWS.x );
				float3 tanToWorld1 = float3( packedInput.tangentWS.xyz.y, ase_bitangentWS.y, packedInput.normalWS.y );
				float3 tanToWorld2 = float3( packedInput.tangentWS.xyz.z, ase_bitangentWS.z, packedInput.normalWS.z );
				float3 ase_viewVectorTS =  tanToWorld0 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - packedInput.positionWS : UNITY_MATRIX_V[ 2 ].xyz ).x + tanToWorld1 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - packedInput.positionWS : UNITY_MATRIX_V[ 2 ].xyz ).y  + tanToWorld2 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - packedInput.positionWS : UNITY_MATRIX_V[ 2 ].xyz ).z;
				float3 ase_viewDirTS = normalize( ase_viewVectorTS );
				float3 OffsetPOM382 = POM( _ParallaxMap, sampler_ParallaxMap, fbuv1358, ddx( fbuv1358 ), ddy( fbuv1358 ), packedInput.normalWS, ase_viewDirWS, ase_viewDirTS, 8, 24, 4, ( _ParallaxAmplitude * 0.01 ), 0, _ParallaxMap_ST.xy, float2( 0, 0 ), 0 );
				float2 lerpResult1376 = lerp( fbuv1358 , OffsetPOM382.xy , _EnableParallax);
				float2 UV1050 = lerpResult1376;
				float2 UV_DDX1265 = ddx( fbuv1358 );
				float2 UV_DDY1266 = ddy( fbuv1358 );
				float4 tex2DNode445 = SAMPLE_TEXTURE2D_GRAD( _BaseColorMap, sampler_BaseColorMap, UV1050, UV_DDX1265, UV_DDY1266 );
				float3 BaseColor554 = ( (tex2DNode445).rgb * (_BaseColor).rgb );
				
				float BaseColorMap_Alpha631 = tex2DNode445.a;
				float temp_output_523_0 = ( BaseColorMap_Alpha631 * ( 1.0 - _DecalOpacity ) );
				float3 temp_output_702_0 = ( packedInput.ase_texcoord5.xyz + float3( 0.5,0.5,0.5 ) );
				float temp_output_698_0 = saturate( ( ( _HeightScale * ( temp_output_702_0 * ( 1.0 - temp_output_702_0 ) ).y ) + _HeightOffset ) );
				float smoothstepResult705 = smoothstep( temp_output_698_0 , ( temp_output_698_0 + 0.001 ) , ( SAMPLE_TEXTURE2D_GRAD( _ParallaxMap, sampler_ParallaxMap, UV1050, UV_DDX1265, UV_DDY1266 ).r * SAMPLE_TEXTURE2D_GRAD( _ParallaxMap, sampler_ParallaxMap, UV1050, UV_DDX1265, UV_DDY1266 ).r ));
				float Height746 = smoothstepResult705;
				float lerpResult1383 = lerp( temp_output_523_0 , ( temp_output_523_0 * Height746 ) , _EnableHeight);
				float Alpha635 = lerpResult1383;
				
				float3 unpack444 = UnpackNormalScale( SAMPLE_TEXTURE2D_GRAD( _NormalMap, sampler_NormalMap, UV1050, UV_DDX1265, UV_DDY1266 ), _NormalScale );
				unpack444.z = lerp( 1, unpack444.z, saturate(_NormalScale) );
				float3 Normal556 = unpack444;
				
				float m_switch857 = _NormalOpacityChannel;
				float m_BaseColorMapAlpha857 = temp_output_523_0;
				float4 tex2DNode607 = SAMPLE_TEXTURE2D_GRAD( _MaskMap, sampler_BaseColorMap, UV1050, UV_DDX1265, UV_DDY1266 );
				float Opacity_Mask632 = tex2DNode607.b;
				float m_MaskMapBlue857 = ( _DecalMaskMapBlueScale1 * Opacity_Mask632 );
				float local_SwitchNormalOpacity857 = _SwitchNormalOpacity( m_switch857 , m_BaseColorMapAlpha857 , m_MaskMapBlue857 );
				float lerpResult1382 = lerp( local_SwitchNormalOpacity857 , ( local_SwitchNormalOpacity857 * Height746 ) , _EnableHeight);
				float Alpha_Normal636 = lerpResult1382;
				
				float Metallic624 = ( _MaskmapMetal * tex2DNode607.r );
				
				float Occlusion626 = saturate( ( ( 1.0 - _MaskmapAO ) * tex2DNode607.g ) );
				
				float Smoothness625 = ( _MaskmapSmoothness * tex2DNode607.a );
				
				float m_switch858 = _MaskOpacityChannel;
				float m_BaseColorMapAlpha858 = temp_output_523_0;
				float m_MaskMapBlue858 = ( _DecalMaskMapBlueScale1 * Opacity_Mask632 );
				float local_SwitchMaskOpacity858 = _SwitchMaskOpacity( m_switch858 , m_BaseColorMapAlpha858 , m_MaskMapBlue858 );
				float lerpResult1381 = lerp( local_SwitchMaskOpacity858 , ( local_SwitchMaskOpacity858 * Height746 ) , _EnableHeight);
				float Alpha_MSO637 = lerpResult1381;
				
				float3 color1480 = IsGammaSpace() ? float3( 0, 0, 0 ) : float3( 0, 0, 0 );
				float2 UV_Parallax_Off1456 = fbuv1358;
				float temp_output_2_0_g61768 = _AlbedoAffectEmissive;
				float temp_output_3_0_g61768 = ( 1.0 - temp_output_2_0_g61768 );
				float3 appendResult7_g61768 = (float3(temp_output_3_0_g61768 , temp_output_3_0_g61768 , temp_output_3_0_g61768));
				float3 lerpResult1479 = lerp( color1480 , ( (SAMPLE_TEXTURE2D_GRAD( _EmissiveColorMap, sampler_EmissiveColorMap, UV_Parallax_Off1456, UV_DDX1265, UV_DDY1266 )).rgb * ( ( _EmissiveColor * _EmissiveIntensity ) * ( ( BaseColor554 * temp_output_2_0_g61768 ) + appendResult7_g61768 ) ) ) , _AffectEmission);
				float3 Emissive558 = lerpResult1479;
				

				surfaceDescription.BaseColor = BaseColor554;
				surfaceDescription.Alpha = Alpha635;
				surfaceDescription.NormalTS = Normal556;
				surfaceDescription.NormalAlpha = Alpha_Normal636;

			#if defined( _MATERIAL_AFFECTS_MAOS )
				surfaceDescription.Metallic = Metallic624;
				surfaceDescription.Occlusion = Occlusion626;
				surfaceDescription.Smoothness = Smoothness625;
				surfaceDescription.MAOSAlpha = Alpha_MSO637;
			#endif

			#if defined( _MATERIAL_AFFECTS_EMISSION )
				surfaceDescription.Emission = Emissive558;
			#endif

				GetSurfaceData(surfaceDescription, packedInput.positionCS, surfaceData);

				outEmissive.rgb = surfaceData.emissive * GetCurrentExposureMultiplier();
				outEmissive.a = surfaceData.baseColor.a;

			}
            ENDHLSL
        }

		
        Pass
        {
            
			Name "DecalScreenSpaceMesh"
            Tags { "LightMode"="DecalScreenSpaceMesh" }

			Blend SrcAlpha OneMinusSrcAlpha
			ZTest LEqual
			ZWrite Off

			HLSLPROGRAM

			#define _MATERIAL_AFFECTS_ALBEDO 1
			#define _MATERIAL_AFFECTS_NORMAL 1
			#define _MATERIAL_AFFECTS_NORMAL_BLEND 1
			#define  _MATERIAL_AFFECTS_MAOS 1
			#define _MATERIAL_AFFECTS_EMISSION 1
			#define USE_UNITY_CROSSFADE 1
			#pragma multi_compile_fragment _ LOD_FADE_CROSSFADE
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex Vert
			#pragma fragment Frag
			#pragma multi_compile_instancing
			#if ( UNITY_VERSION < 60010000 )
			#pragma multi_compile_fog
			#endif
			#pragma editor_sync_compilation

			#pragma multi_compile _ LIGHTMAP_ON
			#pragma multi_compile _ DYNAMICLIGHTMAP_ON
			#pragma multi_compile _ DIRLIGHTMAP_COMBINED
			#pragma multi_compile _ USE_LEGACY_LIGHTMAPS
			#if ( UNITY_VERSION >= 60010000 )
			#pragma multi_compile _ LIGHTMAP_BICUBIC_SAMPLING
			#endif
			#pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
			#pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
			#pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
            #pragma multi_compile_fragment _ _SHADOWS_SOFT _SHADOWS_SOFT_LOW _SHADOWS_SOFT_MEDIUM _SHADOWS_SOFT_HIGH
			#pragma multi_compile _ LIGHTMAP_SHADOW_MIXING
			#pragma multi_compile _ SHADOWS_SHADOWMASK
			#if ( UNITY_VERSION >= 60010000 )
			#pragma multi_compile _ _CLUSTER_LIGHT_LOOP
			#else
			#pragma multi_compile _ _FORWARD_PLUS
			#endif
			#pragma multi_compile _DECAL_NORMAL_BLEND_LOW _DECAL_NORMAL_BLEND_MEDIUM _DECAL_NORMAL_BLEND_HIGH
			#pragma multi_compile_fragment _ DEBUG_DISPLAY
			#pragma multi_compile _ _DECAL_LAYERS

            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Common.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            #define ATTRIBUTES_NEED_NORMAL
            #define ATTRIBUTES_NEED_TANGENT
            #define ATTRIBUTES_NEED_TEXCOORD0
            #define ATTRIBUTES_NEED_TEXCOORD1
            #define ATTRIBUTES_NEED_TEXCOORD2
            #define VARYINGS_NEED_POSITION_WS
            #define VARYINGS_NEED_NORMAL_WS
            #define VARYINGS_NEED_VIEWDIRECTION_WS
            #define VARYINGS_NEED_TANGENT_WS
            #define VARYINGS_NEED_TEXCOORD0
            #define VARYINGS_NEED_FOG_AND_VERTEX_LIGHT
            #define VARYINGS_NEED_SH
            #define VARYINGS_NEED_STATIC_LIGHTMAP_UV
            #define VARYINGS_NEED_DYNAMIC_LIGHTMAP_UV

            #define HAVE_MESH_MODIFICATION

            #define SHADERPASS SHADERPASS_DECAL_SCREEN_SPACE_MESH

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#if ( UNITY_VERSION >= 60010000 )
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Fog.hlsl"
			#endif
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ProbeVolumeVariants.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DecalInput.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderVariablesDecal.hlsl"

			#if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#if _RENDER_PASS_ENABLED
			#define GBUFFER3 0
			#define GBUFFER4 1
			#if ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 )
			FRAMEBUFFER_INPUT_X_FLOAT(GBUFFER3);
			#else
			FRAMEBUFFER_INPUT_X_HALF(GBUFFER3);
			#endif
			#if ( UNITY_VERSION >= 60020000 )
			FRAMEBUFFER_INPUT_X_UINT(GBUFFER4);
			#else
			FRAMEBUFFER_INPUT_X_HALF(GBUFFER4);
			#endif
			#endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_WORLD_VIEW_DIR
			#define ASE_NEEDS_FRAG_WORLD_VIEW_DIR
			#define ASE_NEEDS_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_POSITION
			#define ASE_NEEDS_WORLD_TANGENT
			#define ASE_NEEDS_FRAG_WORLD_TANGENT
			#define ASE_NEEDS_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_NORMAL
			#define ASE_NEEDS_VERT_NORMAL
			#define ASE_NEEDS_VERT_TANGENT


            struct SurfaceDescription
			{
				float3 BaseColor;
				float Alpha;
				float3 NormalTS;
				float NormalAlpha;
				float Metallic;
				float Occlusion;
				float Smoothness;
				float MAOSAlpha;
				float3 Emission;
			};

            struct Attributes
			{
				float3 positionOS : POSITION;
				float3 normalOS : NORMAL;
				float4 tangentOS : TANGENT;
				float4 uv0 : TEXCOORD0;
				float4 uv1 : TEXCOORD1;
				float4 uv2 : TEXCOORD2;
				
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				float3 normalWS : TEXCOORD1;
				float4 tangentWS : TEXCOORD2;
				float4 texCoord0 : TEXCOORD3;
				float3 viewDirectionWS : TEXCOORD4;
				float4 lightmapUVs : TEXCOORD5; // @diogo: packs both static (xy) and dynamic (zw)
				float3 sh : TEXCOORD6;
				float4 fogFactorAndVertexLight : TEXCOORD7;
				#ifdef USE_APV_PROBE_OCCLUSION
					float4 probeOcclusion : TEXCOORD8;
				#endif
				float4 ase_texcoord9 : TEXCOORD9;
				float4 ase_texcoord10 : TEXCOORD10;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

            CBUFFER_START(UnityPerMaterial)
			float4 _BaseColorMap_ST;
			float4 _ParallaxMap_ST;
			float4 _BaseColor;
			float3 _EmissiveColor;
			float _Rotation;
			half _EmissiveIntensity;
			float _MaskOpacityChannel;
			half _MaskmapSmoothness;
			half _MaskmapAO;
			half _MaskmapMetal;
			float _DecalMaskMapBlueScale1;
			float _NormalOpacityChannel;
			float _NormalScale;
			float _HeightOffset;
			float _AlbedoAffectEmissive;
			float _HeightScale;
			half _DecalOpacity;
			float _EnableParallax;
			float _ParallaxAmplitude;
			half _FlipbookID;
			half _FlipbookSpeed;
			half _FlipbookRows;
			half _FlipbookColumns;
			float _EnableHeight;
			float _AffectEmission;
			float _DrawOrder;
			float _DecalMeshBiasType;
			float _DecalMeshDepthBias;
			float _DecalMeshViewBias;
			#if defined(DECAL_ANGLE_FADE)
			float _DecalAngleFadeSupported;
			#endif
			UNITY_TEXTURE_STREAMING_DEBUG_VARS;
			CBUFFER_END

            #ifdef SCENEPICKINGPASS
				float4 _SelectionID;
            #endif

            #ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
            #endif

			TEXTURE2D(_BaseColorMap);
			TEXTURE2D(_ParallaxMap);
			SAMPLER(sampler_ParallaxMap);
			SAMPLER(sampler_BaseColorMap);
			TEXTURE2D(_NormalMap);
			SAMPLER(sampler_NormalMap);
			TEXTURE2D(_MaskMap);
			TEXTURE2D(_EmissiveColorMap);
			SAMPLER(sampler_EmissiveColorMap);


			inline float3 POM( TEXTURE2D(heightMap), SAMPLER(samplerheightMap), float2 uvs, float2 dx, float2 dy, float3 normalWorld, float3 viewWorld, float3 viewDirTan, int minSamples, int maxSamples, int sidewallSteps, float parallax, float refPlane, float2 tilling, float2 curv, int index )
			{
				float3 result = 0;
				float stepIndex = 0;
				float numSteps = floor( lerp( (float)maxSamples, (float)minSamples, saturate( dot( normalWorld, viewWorld ) ) ) );
				float layerHeight = 1.0 / numSteps;
				float2 plane = parallax * ( viewDirTan.xy / viewDirTan.z );
				uvs.xy += refPlane * plane;
				float2 deltaTex = -plane * layerHeight;
				float2 prevTexOffset = 0;
				float prevRayZ = 1.0f;
				float prevHeight = 0.0f;
				float2 currTexOffset = deltaTex;
				float currRayZ = 1.0f - layerHeight;
				float currHeight = 0.0f;
				float intersection = 0;
				float2 finalTexOffset = 0;
				while ( stepIndex < numSteps + 1 )
				{
				 	currHeight = SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + currTexOffset, dx, dy ).r;
				 	if ( stepIndex == 0 ) prevHeight = currHeight;
				 	if ( currHeight > currRayZ )
				 	{
				 	 	stepIndex = numSteps + 1;
				 	}
				 	else
				 	{
				 	 	stepIndex++;
				 	 	prevTexOffset = currTexOffset;
				 	 	prevRayZ = currRayZ;
				 	 	prevHeight = currHeight;
				 	 	currTexOffset += deltaTex;
				 	 	currRayZ -= layerHeight;
				 	}
				}
				float sectionSteps = sidewallSteps;
				float sectionIndex = 0;
				float newZ = 0;
				float newHeight = 0;
				while ( sectionIndex < sectionSteps )
				{
				 	intersection = ( prevHeight - prevRayZ ) / ( prevHeight - currHeight + currRayZ - prevRayZ );
				 	finalTexOffset = prevTexOffset + intersection * deltaTex;
				 	newZ = prevRayZ - intersection * layerHeight;
				 	newHeight = SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + finalTexOffset, dx, dy ).r;
				 	if ( newHeight > newZ )
				 	{
				 	 	currTexOffset = finalTexOffset;
				 	 	currHeight = newHeight;
				 	 	currRayZ = newZ;
				 	 	deltaTex = intersection * deltaTex;
				 	 	layerHeight = intersection * layerHeight;
				 	}
				 	else
				 	{
				 	 	prevTexOffset = finalTexOffset;
				 	 	prevHeight = newHeight;
				 	 	prevRayZ = newZ;
				 	 	deltaTex = ( 1 - intersection ) * deltaTex;
				 	 	layerHeight = ( 1 - intersection ) * layerHeight;
				 	}
				 	sectionIndex++;
				}
				float pomAfterH = currHeight - currRayZ;
				float pomBeforeH = prevHeight - prevRayZ;
				float pomCrossZ = currRayZ + ( pomAfterH / max( pomAfterH - pomBeforeH, 1e-5 ) ) * ( prevRayZ - currRayZ );
				float pomDepth = saturate( 1.0 - pomCrossZ );
				return float3( uvs.xy + finalTexOffset, pomDepth );
			}
			
			float _SwitchNormalOpacity( float m_switch, float m_BaseColorMapAlpha, float m_MaskMapBlue )
			{
				if(m_switch ==0)
					return m_BaseColorMapAlpha;
				else if(m_switch ==1)
					return m_MaskMapBlue;
				else
				return float(0);
			}
			
			float _SwitchMaskOpacity( float m_switch, float m_BaseColorMapAlpha, float m_MaskMapBlue )
			{
				if(m_switch ==0)
					return m_BaseColorMapAlpha;
				else if(m_switch ==1)
					return m_MaskMapBlue;
				else
				return float(0);
			}
			

            void GetSurfaceData(PackedVaryings input, SurfaceDescription surfaceDescription, out DecalSurfaceData surfaceData)
            {
                #if defined(LOD_FADE_CROSSFADE)
					LODFadeCrossFade( input.positionCS );
                #endif

                half fadeFactor = half(1.0);

                ZERO_INITIALIZE(DecalSurfaceData, surfaceData);
                surfaceData.occlusion = half(1.0);
                surfaceData.smoothness = half(0);

                #ifdef _MATERIAL_AFFECTS_NORMAL
                    surfaceData.normalWS.w = half(1.0);
                #else
                    surfaceData.normalWS.w = half(0.0);
                #endif

				#if defined( _MATERIAL_AFFECTS_EMISSION )
					surfaceData.emissive.rgb = half3(surfaceDescription.Emission.rgb * fadeFactor);
				#endif

                surfaceData.baseColor.xyz = half3(surfaceDescription.BaseColor);
                surfaceData.baseColor.w = half(surfaceDescription.Alpha * fadeFactor);

                #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR)
                    #if defined(_MATERIAL_AFFECTS_NORMAL)
						surfaceData.normalWS.xyz = normalize(mul((half3x3)normalToWorld, surfaceDescription.NormalTS.xyz));
                    #else
						surfaceData.normalWS.xyz = normalize(normalToWorld[2].xyz);
                    #endif
                #elif (SHADERPASS == SHADERPASS_DBUFFER_MESH) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
                    #if defined(_MATERIAL_AFFECTS_NORMAL)
                        float sgn = input.tangentWS.w;
                        float3 bitangent = sgn * cross(input.normalWS.xyz, input.tangentWS.xyz);
                        half3x3 tangentToWorld = half3x3(input.tangentWS.xyz, bitangent.xyz, input.normalWS.xyz);
                        surfaceData.normalWS.xyz = normalize(TransformTangentToWorld(surfaceDescription.NormalTS, tangentToWorld));
                    #else
						surfaceData.normalWS.xyz = normalize(half3(input.normalWS));
                    #endif
                #endif

                surfaceData.normalWS.w = surfaceDescription.NormalAlpha * fadeFactor;

				#if defined( _MATERIAL_AFFECTS_MAOS )
					surfaceData.metallic = half(surfaceDescription.Metallic);
					surfaceData.occlusion = half(surfaceDescription.Occlusion);
					surfaceData.smoothness = half(surfaceDescription.Smoothness);
					surfaceData.MAOSAlpha = half(surfaceDescription.MAOSAlpha * fadeFactor);
				#endif
            }


            #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR)
            #define DECAL_PROJECTOR
            #endif

            #if (SHADERPASS == SHADERPASS_DBUFFER_MESH) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_MESH) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
            #define DECAL_MESH
            #endif

            #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DBUFFER_MESH)
            #define DECAL_DBUFFER
            #endif

            #if (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH)
            #define DECAL_SCREEN_SPACE
            #endif

            #if (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
            #define DECAL_GBUFFER
            #endif

            #if (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_PROJECTOR) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_MESH)
            #define DECAL_FORWARD_EMISSIVE
            #endif

            #if ((!defined(_MATERIAL_AFFECTS_NORMAL) && defined(_MATERIAL_AFFECTS_ALBEDO)) || (defined(_MATERIAL_AFFECTS_NORMAL) && defined(_MATERIAL_AFFECTS_NORMAL_BLEND))) && (defined(DECAL_SCREEN_SPACE) || defined(DECAL_GBUFFER))
            #define DECAL_RECONSTRUCT_NORMAL
            #elif defined(DECAL_ANGLE_FADE)
            #define DECAL_LOAD_NORMAL
            #endif

            #ifdef _DECAL_LAYERS
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareRenderingLayerTexture.hlsl"
            #endif

            #if defined(DECAL_LOAD_NORMAL)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareNormalsTexture.hlsl"
            #endif

            #if defined(DECAL_PROJECTOR) || defined(DECAL_RECONSTRUCT_NORMAL)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"
            #endif

            #ifdef DECAL_MESH
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/DecalMeshBiasTypeEnum.cs.hlsl"
            #endif

            #ifdef DECAL_RECONSTRUCT_NORMAL
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/NormalReconstruction.hlsl"
            #endif

			void MeshDecalsPositionZBias(inout PackedVaryings input)
			{
			#if UNITY_REVERSED_Z
				input.positionCS.z -= _DecalMeshDepthBias;
			#else
				input.positionCS.z += _DecalMeshDepthBias;
			#endif
			}

			void InitializeInputData(PackedVaryings input, float3 positionWS, half3 normalWS, half3 viewDirectionWS, out InputData inputData)
			{
				inputData = (InputData)0;

				inputData.positionWS = positionWS;
				inputData.normalWS = normalWS;
				inputData.viewDirectionWS = viewDirectionWS;
				inputData.shadowCoord = float4(0, 0, 0, 0);

				#ifdef VARYINGS_NEED_FOG_AND_VERTEX_LIGHT
					inputData.fogCoord = InitializeInputDataFog(float4(positionWS, 1.0), input.fogFactorAndVertexLight.x);
					inputData.vertexLighting = input.fogFactorAndVertexLight.yzw;
				#endif

				#if defined(_SCREEN_SPACE_IRRADIANCE) && ( UNITY_VERSION >= 60030000 )
					inputData.bakedGI = SAMPLE_GI(_ScreenSpaceIrradiance, input.positionCS.xy);
				#elif defined(VARYINGS_NEED_DYNAMIC_LIGHTMAP_UV) && defined(DYNAMICLIGHTMAP_ON)
					inputData.bakedGI = SAMPLE_GI(input.lightmapUVs.xy, input.lightmapUVs.zw, half3(input.sh), normalWS);
					#if defined(VARYINGS_NEED_STATIC_LIGHTMAP_UV)
					inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUVs.xy);
					#endif
				#elif defined(VARYINGS_NEED_STATIC_LIGHTMAP_UV)
				#if !defined(LIGHTMAP_ON) && (defined(PROBE_VOLUMES_L1) || defined(PROBE_VOLUMES_L2))
    				inputData.bakedGI = SAMPLE_GI(input.sh,
					GetAbsolutePositionWS(inputData.positionWS),
					inputData.normalWS,
					inputData.viewDirectionWS,
					input.positionCS.xy,
					input.probeOcclusion,
					inputData.shadowMask);
				#else
					inputData.bakedGI = SAMPLE_GI(input.lightmapUVs.xy, half3(input.sh), normalWS);
					#if defined(VARYINGS_NEED_STATIC_LIGHTMAP_UV)
					inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUVs.xy);
					#endif
				#endif
				#endif

				#if defined(DEBUG_DISPLAY)
					#if defined(VARYINGS_NEED_DYNAMIC_LIGHTMAP_UV) && defined(DYNAMICLIGHTMAP_ON)
						inputData.dynamicLightmapUV = input.lightmapUVs.zw;
					#endif
					#if defined(VARYINGS_NEED_STATIC_LIGHTMAP_UV) && defined(LIGHTMAP_ON)
						inputData.staticLightmapUV = input.lightmapUVs.xy;
					#elif defined(VARYINGS_NEED_SH)
						inputData.vertexSH = input.sh;
					#endif
					#if defined(USE_APV_PROBE_OCCLUSION)
						inputData.probeOcclusion = input.probeOcclusion;
					#endif
				#endif

				inputData.normalizedScreenSpaceUV = GetNormalizedScreenSpaceUV(input.positionCS);
			}

			void GetSurface(DecalSurfaceData decalSurfaceData, inout SurfaceData surfaceData)
			{
				surfaceData.albedo = decalSurfaceData.baseColor.rgb;
				surfaceData.metallic = saturate(decalSurfaceData.metallic);
				surfaceData.specular = 0;
				surfaceData.smoothness = saturate(decalSurfaceData.smoothness);
				surfaceData.occlusion = decalSurfaceData.occlusion;
				surfaceData.emission = decalSurfaceData.emissive;
				surfaceData.alpha = saturate(decalSurfaceData.baseColor.w);
				surfaceData.clearCoatMask = 0;
				surfaceData.clearCoatSmoothness = 1;
			}

			PackedVaryings Vert(Attributes inputMesh  )
			{
				if (_DecalMeshBiasType == DECALMESHDEPTHBIASTYPE_VIEW_BIAS)
				{
					float3 viewDirectionOS = GetObjectSpaceNormalizeViewDir(inputMesh.positionOS);
					inputMesh.positionOS += viewDirectionOS * (_DecalMeshViewBias);
				}

				PackedVaryings packedOutput;
				ZERO_INITIALIZE(PackedVaryings, packedOutput);

				UNITY_SETUP_INSTANCE_ID(inputMesh);
				UNITY_TRANSFER_INSTANCE_ID(inputMesh, packedOutput);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(packedOutput);

				float3 ase_normalWS = TransformObjectToWorldNormal( inputMesh.normalOS );
				float3 ase_tangentWS = TransformObjectToWorldDir( inputMesh.tangentOS.xyz );
				float ase_tangentSign = inputMesh.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				packedOutput.ase_texcoord9.xyz = ase_bitangentWS;
				
				packedOutput.ase_texcoord10 = float4(inputMesh.positionOS,1);
				
				//setting value to unused interpolator channels and avoid initialization warnings
				packedOutput.ase_texcoord9.w = 0;

				VertexPositionInputs vertexInput = GetVertexPositionInputs(inputMesh.positionOS.xyz);
				float3 positionWS = TransformObjectToWorld(inputMesh.positionOS);
				float3 normalWS = TransformObjectToWorldNormal(inputMesh.normalOS);
				float4 tangentWS = float4(TransformObjectToWorldDir(inputMesh.tangentOS.xyz), inputMesh.tangentOS.w);

				packedOutput.positionCS = TransformWorldToHClip(positionWS);

				half fogFactor = 0;
				#if !defined(_FOG_FRAGMENT)
					fogFactor = ComputeFogFactor(packedOutput.positionCS.z);
				#endif

				half3 vertexLight = VertexLighting(positionWS, normalWS);
				packedOutput.fogFactorAndVertexLight = half4(fogFactor, vertexLight);

				if (_DecalMeshBiasType == DECALMESHDEPTHBIASTYPE_DEPTH_BIAS)
				{
					MeshDecalsPositionZBias(packedOutput);
				}

				packedOutput.positionWS.xyz = positionWS;
				packedOutput.normalWS.xyz =  normalWS;
				packedOutput.tangentWS.xyzw =  tangentWS;
				packedOutput.texCoord0.xyzw =  inputMesh.uv0;
				packedOutput.viewDirectionWS.xyz =  GetWorldSpaceViewDir(positionWS);

				#if defined(LIGHTMAP_ON)
					OUTPUT_LIGHTMAP_UV(inputMesh.uv1, unity_LightmapST, packedOutput.lightmapUVs.xy);
				#endif

				#if defined(DYNAMICLIGHTMAP_ON)
					packedOutput.lightmapUVs.zw = inputMesh.uv2.xy * unity_DynamicLightmapST.xy + unity_DynamicLightmapST.zw;
				#endif

				#if !defined(LIGHTMAP_ON)
					packedOutput.sh = float3(SampleSHVertex(half3(normalWS)));
				#endif

				return packedOutput;
			}

			void Frag(PackedVaryings packedInput,
						out half4 outColor : SV_Target0
						
					)
			{
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(packedInput);
				UNITY_SETUP_INSTANCE_ID(packedInput);

				half angleFadeFactor = 1.0;

            // Only screen space needs flip logic, other passes do not setup needed properties so we skip here
			// To-Do check DecalScreenSpaceMesh pass
            //#if defined(DECAL_SCREEN_SPACE)
				//TransformScreenUV(packedInput.positionCS, _ScreenSize.y);
            //#endif

            #ifdef _DECAL_LAYERS
            #ifdef _RENDER_PASS_ENABLED
				#if ( UNITY_VERSION >= 60020000 )
				uint surfaceRenderingLayer = LOAD_FRAMEBUFFER_X_INPUT(GBUFFER4, packedInput.positionCS.xy).r;
				#else
				uint surfaceRenderingLayer = DecodeMeshRenderingLayer(LOAD_FRAMEBUFFER_X_INPUT(GBUFFER4, packedInput.positionCS.xy).r);
				#endif
            #else
				uint surfaceRenderingLayer = LoadSceneRenderingLayer(packedInput.positionCS.xy);
            #endif
				#if ( UNITY_VERSION >= 60030000 )
				uint projectorRenderingLayer = asuint(UNITY_ACCESS_INSTANCED_PROP(Decal, _DecalLayerMaskFromDecal));
				#else
				uint projectorRenderingLayer = uint(UNITY_ACCESS_INSTANCED_PROP(Decal, _DecalLayerMaskFromDecal));
				#endif
				clip((surfaceRenderingLayer & projectorRenderingLayer) - 0.1);
            #endif

			#if defined(DECAL_PROJECTOR)
			#if UNITY_REVERSED_Z
			#if _RENDER_PASS_ENABLED
				float depth = LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy).x;
			#else
				float depth = LoadSceneDepth(packedInput.positionCS.xy);
			#endif
			#else
			#if _RENDER_PASS_ENABLED
				float depth = lerp(UNITY_NEAR_CLIP_VALUE, 1, LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy));
			#else
			    // Adjust z to match NDC for OpenGL
				float depth = lerp(UNITY_NEAR_CLIP_VALUE, 1, LoadSceneDepth(packedInput.positionCS.xy));
			#endif
			#endif
			#endif

			#if defined(DECAL_RECONSTRUCT_NORMAL)
				#if defined(_RENDER_PASS_ENABLED) && ( ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 ) )
					half3 normalWS = half3(ReconstructNormalDerivative(packedInput.positionCS.xy, LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy).x));
				#elif defined(_DECAL_NORMAL_BLEND_HIGH)
					half3 normalWS = half3(ReconstructNormalTap9(packedInput.positionCS.xy));
				#elif defined(_DECAL_NORMAL_BLEND_MEDIUM)
					half3 normalWS = half3(ReconstructNormalTap5(packedInput.positionCS.xy));
				#else
					half3 normalWS = half3(ReconstructNormalDerivative(packedInput.positionCS.xy));
				#endif
			#elif defined(DECAL_LOAD_NORMAL)
				#if defined(_RENDER_PASS_ENABLED) && ( ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 ) )
					half3 normalWS = normalize(LOAD_FRAMEBUFFER_X_INPUT(GBUFFER2, packedInput.positionCS.xy).rgb);
				#else
					half3 normalWS = half3(LoadSceneNormals(packedInput.positionCS.xy));
				#endif
			#endif

				float2 positionSS = FoveatedRemapNonUniformToLinearCS(packedInput.positionCS.xy) * _ScreenSize.zw;

				float3 positionWS = packedInput.positionWS.xyz;
				half3 viewDirectionWS = half3(packedInput.viewDirectionWS);

				DecalSurfaceData surfaceData;
				SurfaceDescription surfaceDescription = (SurfaceDescription)0;

				float temp_output_1307_0 = radians( _Rotation );
				float temp_output_1301_0 = cos( temp_output_1307_0 );
				float2 break1305 = ( packedInput.texCoord0.xy - float2( 0.5,0.5 ) );
				float temp_output_1300_0 = sin( temp_output_1307_0 );
				float2 appendResult1295 = (float2(( ( temp_output_1301_0 * break1305.x ) + ( temp_output_1300_0 * break1305.y ) ) , ( ( temp_output_1301_0 * break1305.y ) - ( temp_output_1300_0 * break1305.x ) )));
				float2 temp_output_1353_0 = (_BaseColorMap_ST).xy;
				float2 _Vector0 = float2(0.5,0.5);
				// *** BEGIN Flipbook UV Animation vars ***
				// Total tiles of Flipbook Texture
				float fbtotaltiles1358 = min( _FlipbookColumns * _FlipbookRows, 9.0 + 1 );
				// Offsets for cols and rows of Flipbook Texture
				float fbcolsoffset1358 = 1.0f / _FlipbookColumns;
				float fbrowsoffset1358 = 1.0f / _FlipbookRows;
				// Speed of animation
				float fbspeed1358 = _Time[ 1 ] * _FlipbookSpeed;
				// UV Tiling (col and row offset)
				float2 fbtiling1358 = float2(fbcolsoffset1358, fbrowsoffset1358);
				// UV Offset - calculate current tile linear index, and convert it to (X * coloffset, Y * rowoffset)
				// Calculate current tile linear index
				float fbcurrenttileindex1358 = floor( fmod( fbspeed1358 + _FlipbookID, fbtotaltiles1358) );
				fbcurrenttileindex1358 += ( fbcurrenttileindex1358 < 0) ? fbtotaltiles1358 : 0;
				// Obtain Offset X coordinate from current tile linear index
				float fblinearindextox1358 = round ( fmod ( fbcurrenttileindex1358, _FlipbookColumns ) );
				// Reverse X animation if speed is negative
				fblinearindextox1358 = (_FlipbookSpeed > 0 ? fblinearindextox1358 : (int)_FlipbookColumns - fblinearindextox1358);
				// Multiply Offset X by coloffset
				float fboffsetx1358 = fblinearindextox1358 * fbcolsoffset1358;
				// Obtain Offset Y coordinate from current tile linear index
				float fblinearindextoy1358 = round( fmod( ( fbcurrenttileindex1358 - fblinearindextox1358 ) / _FlipbookColumns, _FlipbookRows ) );
				// Reverse Y to get tiles from Top to Bottom and Reverse Y animation if speed is negative
				fblinearindextoy1358 = (_FlipbookSpeed <  0 ? fblinearindextoy1358 : (int)_FlipbookRows - fblinearindextoy1358);
				// Multiply Offset Y by rowoffset
				float fboffsety1358 = fblinearindextoy1358 * fbrowsoffset1358;
				// UV Offset
				float2 fboffset1358 = float2(fboffsetx1358, fboffsety1358);
				// Flipbook UV
				float2 fbuv1358 = ( ( ( ( appendResult1295 * temp_output_1353_0 ) + float2( 0.5,0.5 ) ) + (_BaseColorMap_ST).zw ) - ( ( ( temp_output_1353_0 / 1.0 ) * _Vector0 ) - _Vector0 ) ) * fbtiling1358 + fboffset1358;
				// *** END Flipbook UV Animation vars ***
				int flipbookFrame1358 = ( ( int )fbcurrenttileindex1358);
				float3 ase_bitangentWS = packedInput.ase_texcoord9.xyz;
				float3 tanToWorld0 = float3( packedInput.tangentWS.xyz.x, ase_bitangentWS.x, packedInput.normalWS.x );
				float3 tanToWorld1 = float3( packedInput.tangentWS.xyz.y, ase_bitangentWS.y, packedInput.normalWS.y );
				float3 tanToWorld2 = float3( packedInput.tangentWS.xyz.z, ase_bitangentWS.z, packedInput.normalWS.z );
				float3 ase_viewVectorTS =  tanToWorld0 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - packedInput.positionWS : UNITY_MATRIX_V[ 2 ].xyz ).x + tanToWorld1 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - packedInput.positionWS : UNITY_MATRIX_V[ 2 ].xyz ).y  + tanToWorld2 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - packedInput.positionWS : UNITY_MATRIX_V[ 2 ].xyz ).z;
				float3 ase_viewDirTS = normalize( ase_viewVectorTS );
				float3 OffsetPOM382 = POM( _ParallaxMap, sampler_ParallaxMap, fbuv1358, ddx( fbuv1358 ), ddy( fbuv1358 ), packedInput.normalWS, packedInput.viewDirectionWS, ase_viewDirTS, 8, 24, 4, ( _ParallaxAmplitude * 0.01 ), 0, _ParallaxMap_ST.xy, float2( 0, 0 ), 0 );
				float2 lerpResult1376 = lerp( fbuv1358 , OffsetPOM382.xy , _EnableParallax);
				float2 UV1050 = lerpResult1376;
				float2 UV_DDX1265 = ddx( fbuv1358 );
				float2 UV_DDY1266 = ddy( fbuv1358 );
				float4 tex2DNode445 = SAMPLE_TEXTURE2D_GRAD( _BaseColorMap, sampler_BaseColorMap, UV1050, UV_DDX1265, UV_DDY1266 );
				float3 BaseColor554 = ( (tex2DNode445).rgb * (_BaseColor).rgb );
				
				float BaseColorMap_Alpha631 = tex2DNode445.a;
				float temp_output_523_0 = ( BaseColorMap_Alpha631 * ( 1.0 - _DecalOpacity ) );
				float3 temp_output_702_0 = ( packedInput.ase_texcoord10.xyz + float3( 0.5,0.5,0.5 ) );
				float temp_output_698_0 = saturate( ( ( _HeightScale * ( temp_output_702_0 * ( 1.0 - temp_output_702_0 ) ).y ) + _HeightOffset ) );
				float smoothstepResult705 = smoothstep( temp_output_698_0 , ( temp_output_698_0 + 0.001 ) , ( SAMPLE_TEXTURE2D_GRAD( _ParallaxMap, sampler_ParallaxMap, UV1050, UV_DDX1265, UV_DDY1266 ).r * SAMPLE_TEXTURE2D_GRAD( _ParallaxMap, sampler_ParallaxMap, UV1050, UV_DDX1265, UV_DDY1266 ).r ));
				float Height746 = smoothstepResult705;
				float lerpResult1383 = lerp( temp_output_523_0 , ( temp_output_523_0 * Height746 ) , _EnableHeight);
				float Alpha635 = lerpResult1383;
				
				float3 unpack444 = UnpackNormalScale( SAMPLE_TEXTURE2D_GRAD( _NormalMap, sampler_NormalMap, UV1050, UV_DDX1265, UV_DDY1266 ), _NormalScale );
				unpack444.z = lerp( 1, unpack444.z, saturate(_NormalScale) );
				float3 Normal556 = unpack444;
				
				float m_switch857 = _NormalOpacityChannel;
				float m_BaseColorMapAlpha857 = temp_output_523_0;
				float4 tex2DNode607 = SAMPLE_TEXTURE2D_GRAD( _MaskMap, sampler_BaseColorMap, UV1050, UV_DDX1265, UV_DDY1266 );
				float Opacity_Mask632 = tex2DNode607.b;
				float m_MaskMapBlue857 = ( _DecalMaskMapBlueScale1 * Opacity_Mask632 );
				float local_SwitchNormalOpacity857 = _SwitchNormalOpacity( m_switch857 , m_BaseColorMapAlpha857 , m_MaskMapBlue857 );
				float lerpResult1382 = lerp( local_SwitchNormalOpacity857 , ( local_SwitchNormalOpacity857 * Height746 ) , _EnableHeight);
				float Alpha_Normal636 = lerpResult1382;
				
				float Metallic624 = ( _MaskmapMetal * tex2DNode607.r );
				
				float Occlusion626 = saturate( ( ( 1.0 - _MaskmapAO ) * tex2DNode607.g ) );
				
				float Smoothness625 = ( _MaskmapSmoothness * tex2DNode607.a );
				
				float m_switch858 = _MaskOpacityChannel;
				float m_BaseColorMapAlpha858 = temp_output_523_0;
				float m_MaskMapBlue858 = ( _DecalMaskMapBlueScale1 * Opacity_Mask632 );
				float local_SwitchMaskOpacity858 = _SwitchMaskOpacity( m_switch858 , m_BaseColorMapAlpha858 , m_MaskMapBlue858 );
				float lerpResult1381 = lerp( local_SwitchMaskOpacity858 , ( local_SwitchMaskOpacity858 * Height746 ) , _EnableHeight);
				float Alpha_MSO637 = lerpResult1381;
				
				float3 color1480 = IsGammaSpace() ? float3( 0, 0, 0 ) : float3( 0, 0, 0 );
				float2 UV_Parallax_Off1456 = fbuv1358;
				float temp_output_2_0_g61768 = _AlbedoAffectEmissive;
				float temp_output_3_0_g61768 = ( 1.0 - temp_output_2_0_g61768 );
				float3 appendResult7_g61768 = (float3(temp_output_3_0_g61768 , temp_output_3_0_g61768 , temp_output_3_0_g61768));
				float3 lerpResult1479 = lerp( color1480 , ( (SAMPLE_TEXTURE2D_GRAD( _EmissiveColorMap, sampler_EmissiveColorMap, UV_Parallax_Off1456, UV_DDX1265, UV_DDY1266 )).rgb * ( ( _EmissiveColor * _EmissiveIntensity ) * ( ( BaseColor554 * temp_output_2_0_g61768 ) + appendResult7_g61768 ) ) ) , _AffectEmission);
				float3 Emissive558 = lerpResult1479;
				

				surfaceDescription.BaseColor = BaseColor554;
				surfaceDescription.Alpha = Alpha635;
				surfaceDescription.NormalTS = Normal556;
				surfaceDescription.NormalAlpha = Alpha_Normal636;

			#if defined( _MATERIAL_AFFECTS_MAOS )
				surfaceDescription.Metallic = Metallic624;
				surfaceDescription.Occlusion = Occlusion626;
				surfaceDescription.Smoothness = Smoothness625;
				surfaceDescription.MAOSAlpha = Alpha_MSO637;
			#endif

			#if defined( _MATERIAL_AFFECTS_EMISSION )
				surfaceDescription.Emission = Emissive558;
			#endif

				GetSurfaceData(packedInput, surfaceDescription, surfaceData);

				half3 normalToPack = surfaceData.normalWS.xyz;
			#ifdef DECAL_RECONSTRUCT_NORMAL
				surfaceData.normalWS.xyz = normalize(lerp(normalWS.xyz, surfaceData.normalWS.xyz, surfaceData.normalWS.w));
			#endif

				InputData inputData;
				InitializeInputData(packedInput, positionWS, surfaceData.normalWS.xyz, viewDirectionWS, inputData);

				SurfaceData surface = (SurfaceData)0;
				GetSurface(surfaceData, surface);

				half4 color = UniversalFragmentPBR(inputData, surface);
				color.rgb = MixFog(color.rgb, inputData.fogCoord);
				outColor = color;

			}
            ENDHLSL
        }

		
        Pass
        {
            
			Name "DecalGBufferMesh"
            Tags { "LightMode"="DecalGBufferMesh" }

			Blend 0 SrcAlpha OneMinusSrcAlpha
			Blend 1 SrcAlpha OneMinusSrcAlpha
			Blend 2 SrcAlpha OneMinusSrcAlpha
			Blend 3 SrcAlpha OneMinusSrcAlpha
			ZWrite Off
			ColorMask RGB
			ColorMask 0 1
			ColorMask RGB 2
			ColorMask RGB 3

			HLSLPROGRAM

			#define _MATERIAL_AFFECTS_ALBEDO 1
			#define _MATERIAL_AFFECTS_NORMAL 1
			#define _MATERIAL_AFFECTS_NORMAL_BLEND 1
			#define  _MATERIAL_AFFECTS_MAOS 1
			#define _MATERIAL_AFFECTS_EMISSION 1
			#define USE_UNITY_CROSSFADE 1
			#pragma multi_compile_fragment _ LOD_FADE_CROSSFADE
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex Vert
			#pragma fragment Frag
			#pragma multi_compile_instancing
			#if ( UNITY_VERSION < 60010000 )
			#pragma multi_compile_fog
			#endif
			#pragma editor_sync_compilation

			#pragma multi_compile _ LIGHTMAP_ON
			#pragma multi_compile _ DYNAMICLIGHTMAP_ON
			#pragma multi_compile _ DIRLIGHTMAP_COMBINED
			#pragma multi_compile _ USE_LEGACY_LIGHTMAPS
			#if ( UNITY_VERSION >= 60010000 )
			#pragma multi_compile _ LIGHTMAP_BICUBIC_SAMPLING
			#endif
			#pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
            #pragma multi_compile_fragment _ _SHADOWS_SOFT _SHADOWS_SOFT_LOW _SHADOWS_SOFT_MEDIUM _SHADOWS_SOFT_HIGH
			#pragma multi_compile _ LIGHTMAP_SHADOW_MIXING
			#pragma multi_compile _ _MIXED_LIGHTING_SUBTRACTIVE
			#pragma multi_compile _DECAL_NORMAL_BLEND_LOW _DECAL_NORMAL_BLEND_MEDIUM _DECAL_NORMAL_BLEND_HIGH
			#pragma multi_compile _ _DECAL_LAYERS
			#pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
			#pragma multi_compile_fragment _ _RENDER_PASS_ENABLED

            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Common.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            #define ATTRIBUTES_NEED_NORMAL
            #define ATTRIBUTES_NEED_TANGENT
            #define ATTRIBUTES_NEED_TEXCOORD0
            #define ATTRIBUTES_NEED_TEXCOORD1
            #define ATTRIBUTES_NEED_TEXCOORD2
            #define VARYINGS_NEED_POSITION_WS
            #define VARYINGS_NEED_NORMAL_WS
            #define VARYINGS_NEED_VIEWDIRECTION_WS
            #define VARYINGS_NEED_TANGENT_WS
            #define VARYINGS_NEED_TEXCOORD0
            #define VARYINGS_NEED_FOG_AND_VERTEX_LIGHT
            #define VARYINGS_NEED_SH
            #define VARYINGS_NEED_STATIC_LIGHTMAP_UV
            #define VARYINGS_NEED_DYNAMIC_LIGHTMAP_UV

            #define HAVE_MESH_MODIFICATION

            #define SHADERPASS SHADERPASS_DECAL_GBUFFER_MESH

			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
			#if ( UNITY_VERSION >= 60010000 )
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Fog.hlsl"
			#endif
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ProbeVolumeVariants.hlsl"
			#if ( UNITY_VERSION >= 60010000 )
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/GBufferOutput.hlsl"
			#else
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/UnityGBuffer.hlsl"
			#endif
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DecalInput.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderVariablesDecal.hlsl"

			#if defined(LOD_FADE_CROSSFADE)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LODCrossFade.hlsl"
            #endif

			#if _RENDER_PASS_ENABLED
			#define GBUFFER3 0
			#define GBUFFER4 1
			#if ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 )
			FRAMEBUFFER_INPUT_X_FLOAT(GBUFFER3);
			#else
			FRAMEBUFFER_INPUT_X_HALF(GBUFFER3);
			#endif
			#if ( UNITY_VERSION >= 60020000 )
			FRAMEBUFFER_INPUT_X_UINT(GBUFFER4);
			#else
			FRAMEBUFFER_INPUT_X_HALF(GBUFFER4);
			#endif
			#endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_WORLD_VIEW_DIR
			#define ASE_NEEDS_FRAG_WORLD_VIEW_DIR
			#define ASE_NEEDS_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_POSITION
			#define ASE_NEEDS_WORLD_TANGENT
			#define ASE_NEEDS_FRAG_WORLD_TANGENT
			#define ASE_NEEDS_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_NORMAL
			#define ASE_NEEDS_VERT_NORMAL
			#define ASE_NEEDS_VERT_TANGENT


			struct SurfaceDescription
			{
				float3 BaseColor;
				float Alpha;
				float3 NormalTS;
				float NormalAlpha;
				float Metallic;
				float Occlusion;
				float Smoothness;
				float MAOSAlpha;
				float3 Emission;
			};

            struct Attributes
			{
				float3 positionOS : POSITION;
				float3 normalOS : NORMAL;
				float4 tangentOS : TANGENT;
				float4 uv0 : TEXCOORD0;
				float4 uv1 : TEXCOORD1;
				float4 uv2 : TEXCOORD2;
				
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				float4 positionCS : SV_POSITION;
				float3 positionWS : TEXCOORD0;
				float3 normalWS : TEXCOORD1;
				float4 tangentWS : TEXCOORD2;
				float4 texCoord0 : TEXCOORD3;
				float3 viewDirectionWS : TEXCOORD4;
				float4 lightmapUVs : TEXCOORD5; // @diogo: packs both static (xy) and dynamic (zw)
				float3 sh : TEXCOORD6;
				float4 fogFactorAndVertexLight : TEXCOORD7;
				#ifdef USE_APV_PROBE_OCCLUSION
					float4 probeOcclusion : TEXCOORD10;
				#endif
				float4 ase_texcoord9 : TEXCOORD9;
				float4 probeOcclusion : TEXCOORD10;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

            CBUFFER_START(UnityPerMaterial)
			float4 _BaseColorMap_ST;
			float4 _ParallaxMap_ST;
			float4 _BaseColor;
			float3 _EmissiveColor;
			float _Rotation;
			half _EmissiveIntensity;
			float _MaskOpacityChannel;
			half _MaskmapSmoothness;
			half _MaskmapAO;
			half _MaskmapMetal;
			float _DecalMaskMapBlueScale1;
			float _NormalOpacityChannel;
			float _NormalScale;
			float _HeightOffset;
			float _AlbedoAffectEmissive;
			float _HeightScale;
			half _DecalOpacity;
			float _EnableParallax;
			float _ParallaxAmplitude;
			half _FlipbookID;
			half _FlipbookSpeed;
			half _FlipbookRows;
			half _FlipbookColumns;
			float _EnableHeight;
			float _AffectEmission;
			float _DrawOrder;
			float _DecalMeshBiasType;
			float _DecalMeshDepthBias;
			float _DecalMeshViewBias;
			#if defined(DECAL_ANGLE_FADE)
			float _DecalAngleFadeSupported;
			#endif
			UNITY_TEXTURE_STREAMING_DEBUG_VARS;
			CBUFFER_END

            #ifdef SCENEPICKINGPASS
				float4 _SelectionID;
            #endif

            #ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
            #endif

			TEXTURE2D(_BaseColorMap);
			TEXTURE2D(_ParallaxMap);
			SAMPLER(sampler_ParallaxMap);
			SAMPLER(sampler_BaseColorMap);
			TEXTURE2D(_NormalMap);
			SAMPLER(sampler_NormalMap);
			TEXTURE2D(_MaskMap);
			TEXTURE2D(_EmissiveColorMap);
			SAMPLER(sampler_EmissiveColorMap);


			inline float3 POM( TEXTURE2D(heightMap), SAMPLER(samplerheightMap), float2 uvs, float2 dx, float2 dy, float3 normalWorld, float3 viewWorld, float3 viewDirTan, int minSamples, int maxSamples, int sidewallSteps, float parallax, float refPlane, float2 tilling, float2 curv, int index )
			{
				float3 result = 0;
				float stepIndex = 0;
				float numSteps = floor( lerp( (float)maxSamples, (float)minSamples, saturate( dot( normalWorld, viewWorld ) ) ) );
				float layerHeight = 1.0 / numSteps;
				float2 plane = parallax * ( viewDirTan.xy / viewDirTan.z );
				uvs.xy += refPlane * plane;
				float2 deltaTex = -plane * layerHeight;
				float2 prevTexOffset = 0;
				float prevRayZ = 1.0f;
				float prevHeight = 0.0f;
				float2 currTexOffset = deltaTex;
				float currRayZ = 1.0f - layerHeight;
				float currHeight = 0.0f;
				float intersection = 0;
				float2 finalTexOffset = 0;
				while ( stepIndex < numSteps + 1 )
				{
				 	currHeight = SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + currTexOffset, dx, dy ).r;
				 	if ( stepIndex == 0 ) prevHeight = currHeight;
				 	if ( currHeight > currRayZ )
				 	{
				 	 	stepIndex = numSteps + 1;
				 	}
				 	else
				 	{
				 	 	stepIndex++;
				 	 	prevTexOffset = currTexOffset;
				 	 	prevRayZ = currRayZ;
				 	 	prevHeight = currHeight;
				 	 	currTexOffset += deltaTex;
				 	 	currRayZ -= layerHeight;
				 	}
				}
				float sectionSteps = sidewallSteps;
				float sectionIndex = 0;
				float newZ = 0;
				float newHeight = 0;
				while ( sectionIndex < sectionSteps )
				{
				 	intersection = ( prevHeight - prevRayZ ) / ( prevHeight - currHeight + currRayZ - prevRayZ );
				 	finalTexOffset = prevTexOffset + intersection * deltaTex;
				 	newZ = prevRayZ - intersection * layerHeight;
				 	newHeight = SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + finalTexOffset, dx, dy ).r;
				 	if ( newHeight > newZ )
				 	{
				 	 	currTexOffset = finalTexOffset;
				 	 	currHeight = newHeight;
				 	 	currRayZ = newZ;
				 	 	deltaTex = intersection * deltaTex;
				 	 	layerHeight = intersection * layerHeight;
				 	}
				 	else
				 	{
				 	 	prevTexOffset = finalTexOffset;
				 	 	prevHeight = newHeight;
				 	 	prevRayZ = newZ;
				 	 	deltaTex = ( 1 - intersection ) * deltaTex;
				 	 	layerHeight = ( 1 - intersection ) * layerHeight;
				 	}
				 	sectionIndex++;
				}
				float pomAfterH = currHeight - currRayZ;
				float pomBeforeH = prevHeight - prevRayZ;
				float pomCrossZ = currRayZ + ( pomAfterH / max( pomAfterH - pomBeforeH, 1e-5 ) ) * ( prevRayZ - currRayZ );
				float pomDepth = saturate( 1.0 - pomCrossZ );
				return float3( uvs.xy + finalTexOffset, pomDepth );
			}
			
			float _SwitchNormalOpacity( float m_switch, float m_BaseColorMapAlpha, float m_MaskMapBlue )
			{
				if(m_switch ==0)
					return m_BaseColorMapAlpha;
				else if(m_switch ==1)
					return m_MaskMapBlue;
				else
				return float(0);
			}
			

            void GetSurfaceData(PackedVaryings input, SurfaceDescription surfaceDescription, out DecalSurfaceData surfaceData)
            {
                #if defined(LOD_FADE_CROSSFADE)
					LODFadeCrossFade( input.positionCS );
                #endif

                half fadeFactor = half(1.0);

                ZERO_INITIALIZE(DecalSurfaceData, surfaceData);
                surfaceData.occlusion = half(1.0);
                surfaceData.smoothness = half(0);

                #ifdef _MATERIAL_AFFECTS_NORMAL
                    surfaceData.normalWS.w = half(1.0);
                #else
                    surfaceData.normalWS.w = half(0.0);
                #endif

				#if defined( _MATERIAL_AFFECTS_EMISSION )
					surfaceData.emissive.rgb = half3(surfaceDescription.Emission.rgb * fadeFactor);
				#endif

                surfaceData.baseColor.xyz = half3(surfaceDescription.BaseColor);
                surfaceData.baseColor.w = half(surfaceDescription.Alpha * fadeFactor);

                #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR)
                    #if defined(_MATERIAL_AFFECTS_NORMAL)
						surfaceData.normalWS.xyz = normalize(mul((half3x3)normalToWorld, surfaceDescription.NormalTS.xyz));
                    #else
						surfaceData.normalWS.xyz = normalize(normalToWorld[2].xyz);
                    #endif
                #elif (SHADERPASS == SHADERPASS_DBUFFER_MESH) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
                    #if defined(_MATERIAL_AFFECTS_NORMAL)
                        float sgn = input.tangentWS.w;
                        float3 bitangent = sgn * cross(input.normalWS.xyz, input.tangentWS.xyz);
                        half3x3 tangentToWorld = half3x3(input.tangentWS.xyz, bitangent.xyz, input.normalWS.xyz);
                        surfaceData.normalWS.xyz = normalize(TransformTangentToWorld(surfaceDescription.NormalTS, tangentToWorld));
                    #else
						surfaceData.normalWS.xyz = normalize(half3(input.normalWS));
                    #endif
                #endif

                surfaceData.normalWS.w = surfaceDescription.NormalAlpha * fadeFactor;

				#if defined( _MATERIAL_AFFECTS_MAOS )
					surfaceData.metallic = half(surfaceDescription.Metallic);
					surfaceData.occlusion = half(surfaceDescription.Occlusion);
					surfaceData.smoothness = half(surfaceDescription.Smoothness);
					surfaceData.MAOSAlpha = half(surfaceDescription.MAOSAlpha * fadeFactor);
				#endif
            }

            #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR)
            #define DECAL_PROJECTOR
            #endif

            #if (SHADERPASS == SHADERPASS_DBUFFER_MESH) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_MESH) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
            #define DECAL_MESH
            #endif

            #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DBUFFER_MESH)
            #define DECAL_DBUFFER
            #endif

            #if (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH)
            #define DECAL_SCREEN_SPACE
            #endif

            #if (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
            #define DECAL_GBUFFER
            #endif

            #if (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_PROJECTOR) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_MESH)
            #define DECAL_FORWARD_EMISSIVE
            #endif

            #if ((!defined(_MATERIAL_AFFECTS_NORMAL) && defined(_MATERIAL_AFFECTS_ALBEDO)) || (defined(_MATERIAL_AFFECTS_NORMAL) && defined(_MATERIAL_AFFECTS_NORMAL_BLEND))) && (defined(DECAL_SCREEN_SPACE) || defined(DECAL_GBUFFER))
            #define DECAL_RECONSTRUCT_NORMAL
            #elif defined(DECAL_ANGLE_FADE)
            #define DECAL_LOAD_NORMAL
            #endif

            #ifdef _DECAL_LAYERS
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareRenderingLayerTexture.hlsl"
            #endif

            #if defined(DECAL_LOAD_NORMAL)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareNormalsTexture.hlsl"
            #endif

            #if defined(DECAL_PROJECTOR) || defined(DECAL_RECONSTRUCT_NORMAL)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"
            #endif

            #ifdef DECAL_MESH
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/DecalMeshBiasTypeEnum.cs.hlsl"
            #endif

            #ifdef DECAL_RECONSTRUCT_NORMAL
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/NormalReconstruction.hlsl"
            #endif

			void MeshDecalsPositionZBias(inout PackedVaryings input)
			{
			#if UNITY_REVERSED_Z
				input.positionCS.z -= _DecalMeshDepthBias;
			#else
				input.positionCS.z += _DecalMeshDepthBias;
			#endif
			}

			void InitializeInputData(PackedVaryings input, float3 positionWS, half3 normalWS, half3 viewDirectionWS, out InputData inputData)
			{
				inputData = (InputData)0;

				inputData.positionWS = positionWS;
				inputData.normalWS = normalWS;
				inputData.viewDirectionWS = viewDirectionWS;
				inputData.shadowCoord = float4(0, 0, 0, 0);

				#ifdef VARYINGS_NEED_FOG_AND_VERTEX_LIGHT
					inputData.fogCoord = InitializeInputDataFog(float4(positionWS, 1.0), input.fogFactorAndVertexLight.x);
					inputData.vertexLighting = input.fogFactorAndVertexLight.yzw;
				#endif

				#if defined(_SCREEN_SPACE_IRRADIANCE) && ( UNITY_VERSION >= 60030000 )
					inputData.bakedGI = SAMPLE_GI(_ScreenSpaceIrradiance, input.positionCS.xy);
				#elif defined(VARYINGS_NEED_DYNAMIC_LIGHTMAP_UV) && defined(DYNAMICLIGHTMAP_ON)
					inputData.bakedGI = SAMPLE_GI(input.lightmapUVs.xy, input.lightmapUVs.zw, half3(input.sh), normalWS);
					#if defined(VARYINGS_NEED_STATIC_LIGHTMAP_UV)
					inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUVs.xy);
					#endif
				#elif defined(VARYINGS_NEED_STATIC_LIGHTMAP_UV)
				#if !defined(LIGHTMAP_ON) && (defined(PROBE_VOLUMES_L1) || defined(PROBE_VOLUMES_L2))
    				inputData.bakedGI = SAMPLE_GI(input.sh,
					GetAbsolutePositionWS(inputData.positionWS),
					inputData.normalWS,
					inputData.viewDirectionWS,
					input.positionCS.xy,
					input.probeOcclusion,
					inputData.shadowMask);
				#else
					inputData.bakedGI = SAMPLE_GI(input.lightmapUVs.xy, half3(input.sh), normalWS);
					#if defined(VARYINGS_NEED_STATIC_LIGHTMAP_UV)
					inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUVs.xy);
					#endif
				#endif
				#endif

				#if defined(DEBUG_DISPLAY)
					#if defined(VARYINGS_NEED_DYNAMIC_LIGHTMAP_UV) && defined(DYNAMICLIGHTMAP_ON)
						inputData.dynamicLightmapUV = input.lightmapUVs.zw;
					#endif
					#if defined(VARYINGS_NEED_STATIC_LIGHTMAP_UV) && defined(LIGHTMAP_ON)
						inputData.staticLightmapUV = input.lightmapUVs.xy;
					#elif defined(VARYINGS_NEED_SH)
						inputData.vertexSH = input.sh;
					#endif
					#if defined(USE_APV_PROBE_OCCLUSION)
						inputData.probeOcclusion = input.probeOcclusion;
					#endif
				#endif

				inputData.normalizedScreenSpaceUV = GetNormalizedScreenSpaceUV(input.positionCS);
			}

			void GetSurface(DecalSurfaceData decalSurfaceData, inout SurfaceData surfaceData)
			{
				surfaceData.albedo = decalSurfaceData.baseColor.rgb;
				surfaceData.metallic = saturate(decalSurfaceData.metallic);
				surfaceData.specular = 0;
				surfaceData.smoothness = saturate(decalSurfaceData.smoothness);
				surfaceData.occlusion = decalSurfaceData.occlusion;
				surfaceData.emission = decalSurfaceData.emissive;
				surfaceData.alpha = saturate(decalSurfaceData.baseColor.w);
				surfaceData.clearCoatMask = 0;
				surfaceData.clearCoatSmoothness = 1;
			}

			PackedVaryings Vert(Attributes inputMesh  )
			{
				if (_DecalMeshBiasType == DECALMESHDEPTHBIASTYPE_VIEW_BIAS)
				{
					float3 viewDirectionOS = GetObjectSpaceNormalizeViewDir(inputMesh.positionOS);
					inputMesh.positionOS += viewDirectionOS * (_DecalMeshViewBias);
				}

				PackedVaryings packedOutput;
				ZERO_INITIALIZE(PackedVaryings, packedOutput);

				UNITY_SETUP_INSTANCE_ID(inputMesh);
				UNITY_TRANSFER_INSTANCE_ID(inputMesh, packedOutput);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(packedOutput);

				float3 ase_normalWS = TransformObjectToWorldNormal( inputMesh.normalOS );
				float3 ase_tangentWS = TransformObjectToWorldDir( inputMesh.tangentOS.xyz );
				float ase_tangentSign = inputMesh.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				packedOutput.ase_texcoord9.xyz = ase_bitangentWS;
				
				packedOutput.probeOcclusion = float4(inputMesh.positionOS,1);
				
				//setting value to unused interpolator channels and avoid initialization warnings
				packedOutput.ase_texcoord9.w = 0;

				VertexPositionInputs vertexInput = GetVertexPositionInputs(inputMesh.positionOS.xyz);

				float3 positionWS = TransformObjectToWorld(inputMesh.positionOS);
				float3 normalWS = TransformObjectToWorldNormal(inputMesh.normalOS);
				float4 tangentWS = float4(TransformObjectToWorldDir(inputMesh.tangentOS.xyz), inputMesh.tangentOS.w);

				packedOutput.positionCS = TransformWorldToHClip(positionWS);

				if (_DecalMeshBiasType == DECALMESHDEPTHBIASTYPE_DEPTH_BIAS)
				{
					MeshDecalsPositionZBias(packedOutput);
				}

				packedOutput.positionWS.xyz = positionWS;
				packedOutput.normalWS.xyz =  normalWS;
				packedOutput.tangentWS.xyzw =  tangentWS;
				packedOutput.texCoord0.xyzw =  inputMesh.uv0;
				packedOutput.viewDirectionWS.xyz =  GetWorldSpaceViewDir(positionWS);

				#if defined(LIGHTMAP_ON)
					OUTPUT_LIGHTMAP_UV(inputMesh.uv1, unity_LightmapST, packedOutput.lightmapUVs.xy);
				#endif

				#if defined(DYNAMICLIGHTMAP_ON)
					packedOutput.lightmapUVs.zw = inputMesh.uv2.xy * unity_DynamicLightmapST.xy + unity_DynamicLightmapST.zw;
				#endif

				#if !defined(LIGHTMAP_ON)
					packedOutput.sh.xyz =  float3(SampleSHVertex(half3(normalWS)));
				#endif

				half fogFactor = 0;
				#if !defined(_FOG_FRAGMENT)
						fogFactor = ComputeFogFactor(packedOutput.positionCS.z);
				#endif

				half3 vertexLight = VertexLighting(positionWS, normalWS);
				packedOutput.fogFactorAndVertexLight = half4(fogFactor, vertexLight);

				return packedOutput;
			}

			void Frag(PackedVaryings packedInput,
				#if ( UNITY_VERSION >= 60010000 )
				out GBufferFragOutput fragmentOutput
				#else
				out FragmentOutput fragmentOutput
				#endif
				 )
			{
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(packedInput);
				UNITY_SETUP_INSTANCE_ID(packedInput);

				half angleFadeFactor = 1.0;

            // Only screen space needs flip logic, other passes do not setup needed properties so we skip here
            #if defined(DECAL_SCREEN_SPACE)
				TransformScreenUV(packedInput.positionCS, _ScreenSize.y);
            #endif

            #ifdef _DECAL_LAYERS
            #ifdef _RENDER_PASS_ENABLED
				#if ( UNITY_VERSION >= 60020000 )
				uint surfaceRenderingLayer = LOAD_FRAMEBUFFER_X_INPUT(GBUFFER4, packedInput.positionCS.xy).r;
				#else
				uint surfaceRenderingLayer = DecodeMeshRenderingLayer(LOAD_FRAMEBUFFER_X_INPUT(GBUFFER4, packedInput.positionCS.xy).r);
				#endif
            #else
				uint surfaceRenderingLayer = LoadSceneRenderingLayer(packedInput.positionCS.xy);
            #endif
				#if ( UNITY_VERSION >= 60030000 )
				uint projectorRenderingLayer = asuint(UNITY_ACCESS_INSTANCED_PROP(Decal, _DecalLayerMaskFromDecal));
				#else
				uint projectorRenderingLayer = uint(UNITY_ACCESS_INSTANCED_PROP(Decal, _DecalLayerMaskFromDecal));
				#endif
				clip((surfaceRenderingLayer & projectorRenderingLayer) - 0.1);
            #endif

			#if defined(DECAL_PROJECTOR)
			#if UNITY_REVERSED_Z
			#if _RENDER_PASS_ENABLED
				float depth = LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy).x;
			#else
				float depth = LoadSceneDepth(packedInput.positionCS.xy);
			#endif
			#else
			#if _RENDER_PASS_ENABLED
				float depth = lerp(UNITY_NEAR_CLIP_VALUE, 1, LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy));
			#else
			    // Adjust z to match NDC for OpenGL
				float depth = lerp(UNITY_NEAR_CLIP_VALUE, 1, LoadSceneDepth(packedInput.positionCS.xy));
			#endif
			#endif
			#endif

			#if defined(DECAL_RECONSTRUCT_NORMAL)
				#if defined(_RENDER_PASS_ENABLED) && ( ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 ) )
					half3 normalWS = half3(ReconstructNormalDerivative(packedInput.positionCS.xy, LOAD_FRAMEBUFFER_X_INPUT(GBUFFER3, packedInput.positionCS.xy).x));
				#elif defined(_DECAL_NORMAL_BLEND_HIGH)
					half3 normalWS = half3(ReconstructNormalTap9(packedInput.positionCS.xy));
				#elif defined(_DECAL_NORMAL_BLEND_MEDIUM)
					half3 normalWS = half3(ReconstructNormalTap5(packedInput.positionCS.xy));
				#else
					half3 normalWS = half3(ReconstructNormalDerivative(packedInput.positionCS.xy));
				#endif
			#elif defined(DECAL_LOAD_NORMAL)
				#if defined(_RENDER_PASS_ENABLED) && ( ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 ) )
					half3 normalWS = normalize(LOAD_FRAMEBUFFER_X_INPUT(GBUFFER2, packedInput.positionCS.xy).rgb);
				#else
					half3 normalWS = half3(LoadSceneNormals(packedInput.positionCS.xy));
				#endif
			#endif

				float2 positionSS = FoveatedRemapNonUniformToLinearCS(packedInput.positionCS.xy) * _ScreenSize.zw;

				float3 positionWS = packedInput.positionWS.xyz;
				half3 viewDirectionWS = half3(packedInput.viewDirectionWS);

				DecalSurfaceData surfaceData;
				SurfaceDescription surfaceDescription = (SurfaceDescription)0;

				float temp_output_1307_0 = radians( _Rotation );
				float temp_output_1301_0 = cos( temp_output_1307_0 );
				float2 break1305 = ( packedInput.texCoord0.xy - float2( 0.5,0.5 ) );
				float temp_output_1300_0 = sin( temp_output_1307_0 );
				float2 appendResult1295 = (float2(( ( temp_output_1301_0 * break1305.x ) + ( temp_output_1300_0 * break1305.y ) ) , ( ( temp_output_1301_0 * break1305.y ) - ( temp_output_1300_0 * break1305.x ) )));
				float2 temp_output_1353_0 = (_BaseColorMap_ST).xy;
				float2 _Vector0 = float2(0.5,0.5);
				// *** BEGIN Flipbook UV Animation vars ***
				// Total tiles of Flipbook Texture
				float fbtotaltiles1358 = min( _FlipbookColumns * _FlipbookRows, 9.0 + 1 );
				// Offsets for cols and rows of Flipbook Texture
				float fbcolsoffset1358 = 1.0f / _FlipbookColumns;
				float fbrowsoffset1358 = 1.0f / _FlipbookRows;
				// Speed of animation
				float fbspeed1358 = _Time[ 1 ] * _FlipbookSpeed;
				// UV Tiling (col and row offset)
				float2 fbtiling1358 = float2(fbcolsoffset1358, fbrowsoffset1358);
				// UV Offset - calculate current tile linear index, and convert it to (X * coloffset, Y * rowoffset)
				// Calculate current tile linear index
				float fbcurrenttileindex1358 = floor( fmod( fbspeed1358 + _FlipbookID, fbtotaltiles1358) );
				fbcurrenttileindex1358 += ( fbcurrenttileindex1358 < 0) ? fbtotaltiles1358 : 0;
				// Obtain Offset X coordinate from current tile linear index
				float fblinearindextox1358 = round ( fmod ( fbcurrenttileindex1358, _FlipbookColumns ) );
				// Reverse X animation if speed is negative
				fblinearindextox1358 = (_FlipbookSpeed > 0 ? fblinearindextox1358 : (int)_FlipbookColumns - fblinearindextox1358);
				// Multiply Offset X by coloffset
				float fboffsetx1358 = fblinearindextox1358 * fbcolsoffset1358;
				// Obtain Offset Y coordinate from current tile linear index
				float fblinearindextoy1358 = round( fmod( ( fbcurrenttileindex1358 - fblinearindextox1358 ) / _FlipbookColumns, _FlipbookRows ) );
				// Reverse Y to get tiles from Top to Bottom and Reverse Y animation if speed is negative
				fblinearindextoy1358 = (_FlipbookSpeed <  0 ? fblinearindextoy1358 : (int)_FlipbookRows - fblinearindextoy1358);
				// Multiply Offset Y by rowoffset
				float fboffsety1358 = fblinearindextoy1358 * fbrowsoffset1358;
				// UV Offset
				float2 fboffset1358 = float2(fboffsetx1358, fboffsety1358);
				// Flipbook UV
				float2 fbuv1358 = ( ( ( ( appendResult1295 * temp_output_1353_0 ) + float2( 0.5,0.5 ) ) + (_BaseColorMap_ST).zw ) - ( ( ( temp_output_1353_0 / 1.0 ) * _Vector0 ) - _Vector0 ) ) * fbtiling1358 + fboffset1358;
				// *** END Flipbook UV Animation vars ***
				int flipbookFrame1358 = ( ( int )fbcurrenttileindex1358);
				float3 ase_bitangentWS = packedInput.ase_texcoord9.xyz;
				float3 tanToWorld0 = float3( packedInput.tangentWS.xyz.x, ase_bitangentWS.x, packedInput.normalWS.x );
				float3 tanToWorld1 = float3( packedInput.tangentWS.xyz.y, ase_bitangentWS.y, packedInput.normalWS.y );
				float3 tanToWorld2 = float3( packedInput.tangentWS.xyz.z, ase_bitangentWS.z, packedInput.normalWS.z );
				float3 ase_viewVectorTS =  tanToWorld0 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - packedInput.positionWS : UNITY_MATRIX_V[ 2 ].xyz ).x + tanToWorld1 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - packedInput.positionWS : UNITY_MATRIX_V[ 2 ].xyz ).y  + tanToWorld2 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - packedInput.positionWS : UNITY_MATRIX_V[ 2 ].xyz ).z;
				float3 ase_viewDirTS = normalize( ase_viewVectorTS );
				float3 OffsetPOM382 = POM( _ParallaxMap, sampler_ParallaxMap, fbuv1358, ddx( fbuv1358 ), ddy( fbuv1358 ), packedInput.normalWS, packedInput.viewDirectionWS, ase_viewDirTS, 8, 24, 4, ( _ParallaxAmplitude * 0.01 ), 0, _ParallaxMap_ST.xy, float2( 0, 0 ), 0 );
				float2 lerpResult1376 = lerp( fbuv1358 , OffsetPOM382.xy , _EnableParallax);
				float2 UV1050 = lerpResult1376;
				float2 UV_DDX1265 = ddx( fbuv1358 );
				float2 UV_DDY1266 = ddy( fbuv1358 );
				float4 tex2DNode445 = SAMPLE_TEXTURE2D_GRAD( _BaseColorMap, sampler_BaseColorMap, UV1050, UV_DDX1265, UV_DDY1266 );
				float3 BaseColor554 = ( (tex2DNode445).rgb * (_BaseColor).rgb );
				
				float BaseColorMap_Alpha631 = tex2DNode445.a;
				float temp_output_523_0 = ( BaseColorMap_Alpha631 * ( 1.0 - _DecalOpacity ) );
				float3 temp_output_702_0 = ( packedInput.probeOcclusion.xyz + float3( 0.5,0.5,0.5 ) );
				float temp_output_698_0 = saturate( ( ( _HeightScale * ( temp_output_702_0 * ( 1.0 - temp_output_702_0 ) ).y ) + _HeightOffset ) );
				float smoothstepResult705 = smoothstep( temp_output_698_0 , ( temp_output_698_0 + 0.001 ) , ( SAMPLE_TEXTURE2D_GRAD( _ParallaxMap, sampler_ParallaxMap, UV1050, UV_DDX1265, UV_DDY1266 ).r * SAMPLE_TEXTURE2D_GRAD( _ParallaxMap, sampler_ParallaxMap, UV1050, UV_DDX1265, UV_DDY1266 ).r ));
				float Height746 = smoothstepResult705;
				float lerpResult1383 = lerp( temp_output_523_0 , ( temp_output_523_0 * Height746 ) , _EnableHeight);
				float Alpha635 = lerpResult1383;
				
				float3 unpack444 = UnpackNormalScale( SAMPLE_TEXTURE2D_GRAD( _NormalMap, sampler_NormalMap, UV1050, UV_DDX1265, UV_DDY1266 ), _NormalScale );
				unpack444.z = lerp( 1, unpack444.z, saturate(_NormalScale) );
				float3 Normal556 = unpack444;
				
				float m_switch857 = _NormalOpacityChannel;
				float m_BaseColorMapAlpha857 = temp_output_523_0;
				float4 tex2DNode607 = SAMPLE_TEXTURE2D_GRAD( _MaskMap, sampler_BaseColorMap, UV1050, UV_DDX1265, UV_DDY1266 );
				float Opacity_Mask632 = tex2DNode607.b;
				float m_MaskMapBlue857 = ( _DecalMaskMapBlueScale1 * Opacity_Mask632 );
				float local_SwitchNormalOpacity857 = _SwitchNormalOpacity( m_switch857 , m_BaseColorMapAlpha857 , m_MaskMapBlue857 );
				float lerpResult1382 = lerp( local_SwitchNormalOpacity857 , ( local_SwitchNormalOpacity857 * Height746 ) , _EnableHeight);
				float Alpha_Normal636 = lerpResult1382;
				
				float Metallic624 = ( _MaskmapMetal * tex2DNode607.r );
				
				float Occlusion626 = saturate( ( ( 1.0 - _MaskmapAO ) * tex2DNode607.g ) );
				
				float Smoothness625 = ( _MaskmapSmoothness * tex2DNode607.a );
				
				float3 color1480 = IsGammaSpace() ? float3( 0, 0, 0 ) : float3( 0, 0, 0 );
				float2 UV_Parallax_Off1456 = fbuv1358;
				float temp_output_2_0_g61768 = _AlbedoAffectEmissive;
				float temp_output_3_0_g61768 = ( 1.0 - temp_output_2_0_g61768 );
				float3 appendResult7_g61768 = (float3(temp_output_3_0_g61768 , temp_output_3_0_g61768 , temp_output_3_0_g61768));
				float3 lerpResult1479 = lerp( color1480 , ( (SAMPLE_TEXTURE2D_GRAD( _EmissiveColorMap, sampler_EmissiveColorMap, UV_Parallax_Off1456, UV_DDX1265, UV_DDY1266 )).rgb * ( ( _EmissiveColor * _EmissiveIntensity ) * ( ( BaseColor554 * temp_output_2_0_g61768 ) + appendResult7_g61768 ) ) ) , _AffectEmission);
				float3 Emissive558 = lerpResult1479;
				

				surfaceDescription.BaseColor = BaseColor554;
				surfaceDescription.Alpha = Alpha635;
				surfaceDescription.NormalTS = Normal556;
				surfaceDescription.NormalAlpha = Alpha_Normal636;

			#if defined( _MATERIAL_AFFECTS_MAOS )
				surfaceDescription.Metallic = Metallic624;
				surfaceDescription.Occlusion = Occlusion626;
				surfaceDescription.Smoothness = Smoothness625;
				surfaceDescription.MAOSAlpha = 1;
			#endif

			#if defined( _MATERIAL_AFFECTS_EMISSION )
				surfaceDescription.Emission = Emissive558;
			#endif

				GetSurfaceData(packedInput, surfaceDescription, surfaceData);

				half3 normalToPack = surfaceData.normalWS.xyz;
			#ifdef DECAL_RECONSTRUCT_NORMAL
				surfaceData.normalWS.xyz = normalize(lerp(normalWS.xyz, surfaceData.normalWS.xyz, surfaceData.normalWS.w));
			#endif

				InputData inputData;
				InitializeInputData(packedInput, positionWS, surfaceData.normalWS.xyz, viewDirectionWS, inputData);

				SurfaceData surface = (SurfaceData)0;
				GetSurface(surfaceData, surface);

				BRDFData brdfData;
				InitializeBRDFData(surface.albedo, surface.metallic, 0, surface.smoothness, surface.alpha, brdfData);

			#ifdef _MATERIAL_AFFECTS_ALBEDO
				Light mainLight = GetMainLight(inputData.shadowCoord, inputData.positionWS, inputData.shadowMask);
				MixRealtimeAndBakedGI(mainLight, surfaceData.normalWS.xyz, inputData.bakedGI, inputData.shadowMask);
				half3 color = GlobalIllumination(brdfData, inputData.bakedGI, surface.occlusion, surfaceData.normalWS.xyz, inputData.viewDirectionWS);
			#else
				half3 color = 0;
			#endif

				// ShaderPassDecal.hlsl
				// We can not use usual GBuffer functions (etc. BRDFDataToGbuffer) as we use alpha for blending
				#pragma warning (disable : 3578) // The output value isn't completely initialized.

			#if ( UNITY_VERSION >= 60010000 )
				half3 packedNormalWS = PackGBufferNormal(normalToPack);
				fragmentOutput.gBuffer0 = half4(surfaceData.baseColor.rgb, surfaceData.baseColor.a);
				fragmentOutput.gBuffer1 = 0;
				fragmentOutput.gBuffer2 = half4(packedNormalWS, surfaceData.normalWS.a);
				fragmentOutput.color = half4(surfaceData.emissive + color, surfaceData.baseColor.a);
				#if defined(GBUFFER_FEATURE_SHADOWMASK)
					fragmentOutput.shadowMask = inputData.shadowMask;
				#endif
			#else
				half3 packedNormalWS = PackNormal(normalToPack);
				fragmentOutput.GBuffer0 = half4(surfaceData.baseColor.rgb, surfaceData.baseColor.a);
				fragmentOutput.GBuffer1 = 0;
				fragmentOutput.GBuffer2 = half4(packedNormalWS, surfaceData.normalWS.a);
				fragmentOutput.GBuffer3 = half4(surfaceData.emissive + color, surfaceData.baseColor.a);
				#if OUTPUT_SHADOWMASK
					fragmentOutput.GBuffer4 = inputData.shadowMask; // will have unity_ProbesOcclusion value if subtractive lighting is used (baked)
				#endif
			#endif

			#pragma warning (default : 3578) // Restore output value isn't completely initialized.

			#if defined(DECAL_FORWARD_EMISSIVE)
				// Emissive need to be pre-exposed
				outEmissive.rgb = surfaceData.emissive * GetCurrentExposureMultiplier();
				outEmissive.a = surfaceData.baseColor.a;
			#endif

			}

            ENDHLSL
        }

		
        Pass
        {
            
			Name "ScenePickingPass"
            Tags { "LightMode"="Picking" }

            Cull Back

			HLSLPROGRAM

			#define _MATERIAL_AFFECTS_ALBEDO 1
			#define _MATERIAL_AFFECTS_NORMAL 1
			#define _MATERIAL_AFFECTS_NORMAL_BLEND 1
			#define  _MATERIAL_AFFECTS_MAOS 1
			#define _MATERIAL_AFFECTS_EMISSION 1
			#define ASE_VERSION 19910
			#define ASE_SRP_VERSION 170004
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma multi_compile_instancing
			#pragma editor_sync_compilation
			#pragma vertex Vert
			#pragma fragment Frag

            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Common.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            #define HAVE_MESH_MODIFICATION

            #define SHADERPASS SHADERPASS_DEPTHONLY
			#define SCENEPICKINGPASS 1

            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DecalInput.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderVariablesDecal.hlsl"

			#if _RENDER_PASS_ENABLED
			#define GBUFFER3 0
			#define GBUFFER4 1
			#if ( UNITY_VERSION >= 60000067 && UNITY_VERSION < 60010000 ) || ( UNITY_VERSION >= 60030004 )
			FRAMEBUFFER_INPUT_X_FLOAT(GBUFFER3);
			#else
			FRAMEBUFFER_INPUT_X_HALF(GBUFFER3);
			#endif
			#if ( UNITY_VERSION >= 60020000 )
			FRAMEBUFFER_INPUT_X_UINT(GBUFFER4);
			#else
			FRAMEBUFFER_INPUT_X_HALF(GBUFFER4);
			#endif
			#endif

			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0
			#define ASE_NEEDS_VERT_TANGENT
			#define ASE_NEEDS_VERT_NORMAL


			struct Attributes
			{
				float3 positionOS : POSITION;
				float3 normalOS : NORMAL;
				float4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				float4 positionCS : SV_POSITION;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

            CBUFFER_START(UnityPerMaterial)
			float4 _BaseColorMap_ST;
			float4 _ParallaxMap_ST;
			float4 _BaseColor;
			float3 _EmissiveColor;
			float _Rotation;
			half _EmissiveIntensity;
			float _MaskOpacityChannel;
			half _MaskmapSmoothness;
			half _MaskmapAO;
			half _MaskmapMetal;
			float _DecalMaskMapBlueScale1;
			float _NormalOpacityChannel;
			float _NormalScale;
			float _HeightOffset;
			float _AlbedoAffectEmissive;
			float _HeightScale;
			half _DecalOpacity;
			float _EnableParallax;
			float _ParallaxAmplitude;
			half _FlipbookID;
			half _FlipbookSpeed;
			half _FlipbookRows;
			half _FlipbookColumns;
			float _EnableHeight;
			float _AffectEmission;
			float _DrawOrder;
			float _DecalMeshBiasType;
			float _DecalMeshDepthBias;
			float _DecalMeshViewBias;
			#if defined(DECAL_ANGLE_FADE)
			float _DecalAngleFadeSupported;
			#endif
			UNITY_TEXTURE_STREAMING_DEBUG_VARS;
			CBUFFER_END

            #ifdef SCENEPICKINGPASS
				float4 _SelectionID;
            #endif

            #ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
            #endif

			TEXTURE2D(_BaseColorMap);
			TEXTURE2D(_ParallaxMap);
			SAMPLER(sampler_ParallaxMap);
			SAMPLER(sampler_BaseColorMap);


			inline float3 POM( TEXTURE2D(heightMap), SAMPLER(samplerheightMap), float2 uvs, float2 dx, float2 dy, float3 normalWorld, float3 viewWorld, float3 viewDirTan, int minSamples, int maxSamples, int sidewallSteps, float parallax, float refPlane, float2 tilling, float2 curv, int index )
			{
				float3 result = 0;
				float stepIndex = 0;
				float numSteps = floor( lerp( (float)maxSamples, (float)minSamples, saturate( dot( normalWorld, viewWorld ) ) ) );
				float layerHeight = 1.0 / numSteps;
				float2 plane = parallax * ( viewDirTan.xy / viewDirTan.z );
				uvs.xy += refPlane * plane;
				float2 deltaTex = -plane * layerHeight;
				float2 prevTexOffset = 0;
				float prevRayZ = 1.0f;
				float prevHeight = 0.0f;
				float2 currTexOffset = deltaTex;
				float currRayZ = 1.0f - layerHeight;
				float currHeight = 0.0f;
				float intersection = 0;
				float2 finalTexOffset = 0;
				while ( stepIndex < numSteps + 1 )
				{
				 	currHeight = SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + currTexOffset, dx, dy ).r;
				 	if ( stepIndex == 0 ) prevHeight = currHeight;
				 	if ( currHeight > currRayZ )
				 	{
				 	 	stepIndex = numSteps + 1;
				 	}
				 	else
				 	{
				 	 	stepIndex++;
				 	 	prevTexOffset = currTexOffset;
				 	 	prevRayZ = currRayZ;
				 	 	prevHeight = currHeight;
				 	 	currTexOffset += deltaTex;
				 	 	currRayZ -= layerHeight;
				 	}
				}
				float sectionSteps = sidewallSteps;
				float sectionIndex = 0;
				float newZ = 0;
				float newHeight = 0;
				while ( sectionIndex < sectionSteps )
				{
				 	intersection = ( prevHeight - prevRayZ ) / ( prevHeight - currHeight + currRayZ - prevRayZ );
				 	finalTexOffset = prevTexOffset + intersection * deltaTex;
				 	newZ = prevRayZ - intersection * layerHeight;
				 	newHeight = SAMPLE_TEXTURE2D_GRAD( heightMap, samplerheightMap, uvs + finalTexOffset, dx, dy ).r;
				 	if ( newHeight > newZ )
				 	{
				 	 	currTexOffset = finalTexOffset;
				 	 	currHeight = newHeight;
				 	 	currRayZ = newZ;
				 	 	deltaTex = intersection * deltaTex;
				 	 	layerHeight = intersection * layerHeight;
				 	}
				 	else
				 	{
				 	 	prevTexOffset = finalTexOffset;
				 	 	prevHeight = newHeight;
				 	 	prevRayZ = newZ;
				 	 	deltaTex = ( 1 - intersection ) * deltaTex;
				 	 	layerHeight = ( 1 - intersection ) * layerHeight;
				 	}
				 	sectionIndex++;
				}
				float pomAfterH = currHeight - currRayZ;
				float pomBeforeH = prevHeight - prevRayZ;
				float pomCrossZ = currRayZ + ( pomAfterH / max( pomAfterH - pomBeforeH, 1e-5 ) ) * ( prevRayZ - currRayZ );
				float pomDepth = saturate( 1.0 - pomCrossZ );
				return float3( uvs.xy + finalTexOffset, pomDepth );
			}
			

            #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR)
            #define DECAL_PROJECTOR
            #endif

            #if (SHADERPASS == SHADERPASS_DBUFFER_MESH) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_MESH) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
            #define DECAL_MESH
            #endif

            #if (SHADERPASS == SHADERPASS_DBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DBUFFER_MESH)
            #define DECAL_DBUFFER
            #endif

            #if (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_SCREEN_SPACE_MESH)
            #define DECAL_SCREEN_SPACE
            #endif

            #if (SHADERPASS == SHADERPASS_DECAL_GBUFFER_PROJECTOR) || (SHADERPASS == SHADERPASS_DECAL_GBUFFER_MESH)
            #define DECAL_GBUFFER
            #endif

            #if (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_PROJECTOR) || (SHADERPASS == SHADERPASS_FORWARD_EMISSIVE_MESH)
            #define DECAL_FORWARD_EMISSIVE
            #endif

            #if ((!defined(_MATERIAL_AFFECTS_NORMAL) && defined(_MATERIAL_AFFECTS_ALBEDO)) || (defined(_MATERIAL_AFFECTS_NORMAL) && defined(_MATERIAL_AFFECTS_NORMAL_BLEND))) && (defined(DECAL_SCREEN_SPACE) || defined(DECAL_GBUFFER))
            #define DECAL_RECONSTRUCT_NORMAL
            #elif defined(DECAL_ANGLE_FADE)
            #define DECAL_LOAD_NORMAL
            #endif

            #ifdef _DECAL_LAYERS
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareRenderingLayerTexture.hlsl"
            #endif

            #if defined(DECAL_LOAD_NORMAL)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareNormalsTexture.hlsl"
            #endif

            #if defined(DECAL_PROJECTOR) || defined(DECAL_RECONSTRUCT_NORMAL)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"
            #endif

            #ifdef DECAL_MESH
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/DecalMeshBiasTypeEnum.cs.hlsl"
            #endif

            #ifdef DECAL_RECONSTRUCT_NORMAL
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/NormalReconstruction.hlsl"
            #endif

			PackedVaryings Vert(Attributes inputMesh  )
			{
				PackedVaryings packedOutput;
				ZERO_INITIALIZE(PackedVaryings, packedOutput);

				UNITY_SETUP_INSTANCE_ID(inputMesh);
				UNITY_TRANSFER_INSTANCE_ID(inputMesh, packedOutput);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(packedOutput);

				inputMesh.tangentOS = float4( 1, 0, 0, -1 );
				inputMesh.normalOS = float3( 0, 1, 0 );

				float3 ase_positionWS = TransformObjectToWorld( ( inputMesh.positionOS ).xyz );
				packedOutput.ase_texcoord1.xyz = ase_positionWS;
				float3 ase_tangentWS = TransformObjectToWorldDir( inputMesh.tangentOS.xyz );
				packedOutput.ase_texcoord2.xyz = ase_tangentWS;
				float3 ase_normalWS = TransformObjectToWorldNormal( inputMesh.normalOS );
				packedOutput.ase_texcoord3.xyz = ase_normalWS;
				float ase_tangentSign = inputMesh.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				packedOutput.ase_texcoord4.xyz = ase_bitangentWS;
				
				packedOutput.ase_texcoord.xy = inputMesh.ase_texcoord.xy;
				
				//setting value to unused interpolator channels and avoid initialization warnings
				packedOutput.ase_texcoord.zw = 0;
				packedOutput.ase_texcoord1.w = 0;
				packedOutput.ase_texcoord2.w = 0;
				packedOutput.ase_texcoord3.w = 0;
				packedOutput.ase_texcoord4.w = 0;

				float3 positionWS = TransformObjectToWorld(inputMesh.positionOS);
				packedOutput.positionCS = TransformWorldToHClip(positionWS);

				return packedOutput;
			}

			void Frag(PackedVaryings packedInput,
				out float4 outColor : SV_Target0
				
			)
			{
				float temp_output_1307_0 = radians( _Rotation );
				float temp_output_1301_0 = cos( temp_output_1307_0 );
				float2 break1305 = ( packedInput.ase_texcoord.xy - float2( 0.5,0.5 ) );
				float temp_output_1300_0 = sin( temp_output_1307_0 );
				float2 appendResult1295 = (float2(( ( temp_output_1301_0 * break1305.x ) + ( temp_output_1300_0 * break1305.y ) ) , ( ( temp_output_1301_0 * break1305.y ) - ( temp_output_1300_0 * break1305.x ) )));
				float2 temp_output_1353_0 = (_BaseColorMap_ST).xy;
				float2 _Vector0 = float2(0.5,0.5);
				// *** BEGIN Flipbook UV Animation vars ***
				// Total tiles of Flipbook Texture
				float fbtotaltiles1358 = min( _FlipbookColumns * _FlipbookRows, 9.0 + 1 );
				// Offsets for cols and rows of Flipbook Texture
				float fbcolsoffset1358 = 1.0f / _FlipbookColumns;
				float fbrowsoffset1358 = 1.0f / _FlipbookRows;
				// Speed of animation
				float fbspeed1358 = _Time[ 1 ] * _FlipbookSpeed;
				// UV Tiling (col and row offset)
				float2 fbtiling1358 = float2(fbcolsoffset1358, fbrowsoffset1358);
				// UV Offset - calculate current tile linear index, and convert it to (X * coloffset, Y * rowoffset)
				// Calculate current tile linear index
				float fbcurrenttileindex1358 = floor( fmod( fbspeed1358 + _FlipbookID, fbtotaltiles1358) );
				fbcurrenttileindex1358 += ( fbcurrenttileindex1358 < 0) ? fbtotaltiles1358 : 0;
				// Obtain Offset X coordinate from current tile linear index
				float fblinearindextox1358 = round ( fmod ( fbcurrenttileindex1358, _FlipbookColumns ) );
				// Reverse X animation if speed is negative
				fblinearindextox1358 = (_FlipbookSpeed > 0 ? fblinearindextox1358 : (int)_FlipbookColumns - fblinearindextox1358);
				// Multiply Offset X by coloffset
				float fboffsetx1358 = fblinearindextox1358 * fbcolsoffset1358;
				// Obtain Offset Y coordinate from current tile linear index
				float fblinearindextoy1358 = round( fmod( ( fbcurrenttileindex1358 - fblinearindextox1358 ) / _FlipbookColumns, _FlipbookRows ) );
				// Reverse Y to get tiles from Top to Bottom and Reverse Y animation if speed is negative
				fblinearindextoy1358 = (_FlipbookSpeed <  0 ? fblinearindextoy1358 : (int)_FlipbookRows - fblinearindextoy1358);
				// Multiply Offset Y by rowoffset
				float fboffsety1358 = fblinearindextoy1358 * fbrowsoffset1358;
				// UV Offset
				float2 fboffset1358 = float2(fboffsetx1358, fboffsety1358);
				// Flipbook UV
				float2 fbuv1358 = ( ( ( ( appendResult1295 * temp_output_1353_0 ) + float2( 0.5,0.5 ) ) + (_BaseColorMap_ST).zw ) - ( ( ( temp_output_1353_0 / 1.0 ) * _Vector0 ) - _Vector0 ) ) * fbtiling1358 + fboffset1358;
				// *** END Flipbook UV Animation vars ***
				int flipbookFrame1358 = ( ( int )fbcurrenttileindex1358);
				float3 ase_positionWS = packedInput.ase_texcoord1.xyz;
				float3 ase_viewVectorWS = ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz );
				float3 ase_viewDirWS = normalize( ase_viewVectorWS );
				float3 ase_tangentWS = packedInput.ase_texcoord2.xyz;
				float3 ase_normalWS = packedInput.ase_texcoord3.xyz;
				float3 ase_bitangentWS = packedInput.ase_texcoord4.xyz;
				float3 tanToWorld0 = float3( ase_tangentWS.x, ase_bitangentWS.x, ase_normalWS.x );
				float3 tanToWorld1 = float3( ase_tangentWS.y, ase_bitangentWS.y, ase_normalWS.y );
				float3 tanToWorld2 = float3( ase_tangentWS.z, ase_bitangentWS.z, ase_normalWS.z );
				float3 ase_viewVectorTS =  tanToWorld0 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz ).x + tanToWorld1 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz ).y  + tanToWorld2 * ( ( unity_OrthoParams.w == 0 ) ? _WorldSpaceCameraPos - ase_positionWS : UNITY_MATRIX_V[ 2 ].xyz ).z;
				float3 ase_viewDirTS = normalize( ase_viewVectorTS );
				float3 OffsetPOM382 = POM( _ParallaxMap, sampler_ParallaxMap, fbuv1358, ddx( fbuv1358 ), ddy( fbuv1358 ), ase_normalWS, ase_viewDirWS, ase_viewDirTS, 8, 24, 4, ( _ParallaxAmplitude * 0.01 ), 0, _ParallaxMap_ST.xy, float2( 0, 0 ), 0 );
				float2 lerpResult1376 = lerp( fbuv1358 , OffsetPOM382.xy , _EnableParallax);
				float2 UV1050 = lerpResult1376;
				float2 UV_DDX1265 = ddx( fbuv1358 );
				float2 UV_DDY1266 = ddy( fbuv1358 );
				float4 tex2DNode445 = SAMPLE_TEXTURE2D_GRAD( _BaseColorMap, sampler_BaseColorMap, UV1050, UV_DDX1265, UV_DDY1266 );
				float3 BaseColor554 = ( (tex2DNode445).rgb * (_BaseColor).rgb );
				

				float3 BaseColor = BaseColor554;

				outColor = unity_SelectionID;
			}
			ENDHLSL
        }
    }
	

	

	CustomEditor "UnityEditor.Rendering.Universal.DecalShaderGraphGUI"
    FallBack "Hidden/Shader Graph/FallbackError"
	
	Fallback Off
}
/*ASEBEGIN
Version=19910
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":983,"pos":[-5600,960],"params":["Inherit","False","3260.041","1470.518","UV","46","1358","1364","1361","1363","1362","921","1355","1334","1089","1313","1352","1342","1351","1292","1345","1291","981","1340","1356","1295","1338","1357","1349","1303","1302","1350","1353","1299","1298","1297","1296","436","1305","1300","1301","1304","1307","1324","1323","1330","1328","1326","1369","1435","1436","1327","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":1326,"pos":[-5312,1728],"params":["Inherit","False","122.5","139","UV","1","1325","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":1328,"pos":[-5312,1536],"params":["Inherit","False","122.5","139","Rotation","1","1329","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":1330,"pos":[-5312,1888],"params":["Inherit","False","122.5","139","Anchor","1","1331","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":1323,"pos":[-5504,1600],"params":["Inherit","False","Property","_Rotation","Rotation","6","0","Create","True","0","0","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.Vector2Node, AmplifyShaderEditor","id":1324,"pos":[-5568,1952],"params":["Inherit","False","Constant","_RotationAnchor","Rotation Anchor","9","0","Create","True","0","0","0","False","0","False","Object","-1","","0.5,0.5","0.5,0.5","0","3","FLOAT2","0","FLOAT","1","FLOAT","2"]}
{"type":"AmplifyShaderEditor.TexCoordVertexDataNode, AmplifyShaderEditor","id":1327,"pos":[-5568,1792],"params":["Inherit","False","0","2","0","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":1329,"pos":[-5296,1600],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":1325,"pos":[-5296,1792],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":1331,"pos":[-5296,1952],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":1369,"pos":[-4688,2016],"params":["Inherit","False","128.741","147.8699","Tiling Offset","1","1368","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.RadiansOpNode, AmplifyShaderEditor","id":1307,"pos":[-5136,1600],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":1304,"pos":[-5136,1792],"params":["Inherit","False","2","0","FLOAT2","0,0","False","1","FLOAT2","0.5,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.Vector4Node, AmplifyShaderEditor","id":436,"pos":[-4896,2048],"params":["Inherit","False","Property","_BaseColorMap_ST","Main UVs","7","0","Create","False","0","0","0","False","0","False","Object","-1","","1,1,0,0","8,8.58,0,0","0","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.CosOpNode, AmplifyShaderEditor","id":1301,"pos":[-4960,1600],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SinOpNode, AmplifyShaderEditor","id":1300,"pos":[-4960,1696],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.BreakToComponentsNode, AmplifyShaderEditor","id":1305,"pos":[-4960,1792],"params":["Inherit","False","FLOAT2","1","0","FLOAT2","0,0","False","16","FLOAT","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT","5","FLOAT","6","FLOAT","7","FLOAT","8","FLOAT","9","FLOAT","10","FLOAT","11","FLOAT","12","FLOAT","13","FLOAT","14","FLOAT","15"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":1368,"pos":[-4672,2048],"params":["Inherit","False","1","0","FLOAT4","0,0,0,0","False","1","FLOAT4","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":1296,"pos":[-4800,1600],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":1297,"pos":[-4800,1696],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":1298,"pos":[-4800,1792],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":1299,"pos":[-4800,1888],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":1353,"pos":[-4496,2144],"params":["Inherit","False","FLOAT2","0","1","2","3","1","0","FLOAT4","0,0,0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":1302,"pos":[-4624,1632],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":1303,"pos":[-4624,1760],"params":["Inherit","False","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":1357,"pos":[-4336,2144],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":1295,"pos":[-4480,1728],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":1356,"pos":[-4336,1824],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":1350,"pos":[-4480,2208],"params":["Inherit","False","Constant","_Float3","Float 1","0","0","Create","True","0","0","0","False","0","False","Object","-1","","1","1","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":1291,"pos":[-4288,1728],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.Vector2Node, AmplifyShaderEditor","id":1338,"pos":[-4272,2240],"params":["Inherit","False","Constant","_Vector0","Vector 0","1","0","Create","True","0","0","0","False","0","False","Object","-1","","0.5,0.5","0.5,0.5","0","3","FLOAT2","0","FLOAT","1","FLOAT","2"]}
{"type":"AmplifyShaderEditor.SimpleDivideOpNode, AmplifyShaderEditor","id":1349,"pos":[-4272,2144],"params":["Inherit","False","2","0","FLOAT2","0,0","False","1","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":994,"pos":[-2048,1536],"params":["Inherit","False","130.4539","134.5774","Amplitude","1","993","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":1340,"pos":[-4064,2144],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":1435,"pos":[-4144,1824],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":411,"pos":[-2272,1568],"params":["Inherit","False","Property","_ParallaxAmplitude","Parallax Amplitude","23","0","Create","True","0","0","0","False","0","False","Object","-1","","1","0.15","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":1345,"pos":[-3888,2240],"params":["Inherit","False","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":1436,"pos":[-4144,1920],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":993,"pos":[-2032,1568],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":1351,"pos":[-3744,2240],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":1342,"pos":[-4064,2048],"params":["Inherit","False","FLOAT2","2","3","2","3","1","0","FLOAT4","0,0,0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":1292,"pos":[-4096,1920],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":410,"pos":[-1888,1568],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0.01","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":1352,"pos":[-3744,2016],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":1313,"pos":[-3888,1920],"params":["Inherit","False","2","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":1464,"pos":[-1760,1888],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":1466,"pos":[-1744,1568],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":1089,"pos":[-3424,1856],"params":["Inherit","False","130.7438","132.9371","Raw UV","1","1042","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":1334,"pos":[-3680,1920],"params":["Inherit","False","2","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":481,"pos":[-1984,1024],"params":["Inherit","True","Property","_ParallaxMap","Height Map","18","1","[SingleLineTexture]","Create","False","0","0","0","False","1","Space(15)","False","","None","9058b7ce77d448f9a967080425fab9d4","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":1463,"pos":[-1760,1344],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":1465,"pos":[-1744,1392],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":1362,"pos":[-2896,1984],"params":["Half","False","Property","_FlipbookColumns","Flipbook Columns","10","0","Create","True","0","0","0","False","0","False","Object","-1","","1","1","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":1363,"pos":[-2864,2080],"params":["Half","False","Property","_FlipbookRows","Flipbook Rows","11","0","Create","True","0","0","0","False","0","False","Object","-1","","1","1","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":1361,"pos":[-2864,2144],"params":["Half","False","Property","_FlipbookID","Flipbook ID","8","0","Create","True","0","0","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":1364,"pos":[-2864,2240],"params":["Half","False","Property","_FlipbookSpeed","Flipbook Speed","9","0","Create","True","0","0","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":1042,"pos":[-3408,1920],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.ParallaxOcclusionMappingNode, AmplifyShaderEditor","id":382,"pos":[-1696,1248],"params":["Inherit","False","0","8","False","","24","False","","4","0.02","0","False","1,1","False","0,0","10","0","FLOAT2","0,0","False","1","SAMPLER2D","","False","7","SAMPLERSTATE","","False","2","FLOAT","0.02","False","8","INT","0","False","9","INT","0","False","10","INT","0","False","4","FLOAT","0","False","5","FLOAT2","0,0","False","6","FLOAT","0","False","2","FLOAT2","0","FLOAT","1"]}
{"type":"AmplifyShaderEditor.TFHCFlipBookUVAnimation, AmplifyShaderEditor","id":1358,"pos":[-2640,1920],"params":["Inherit","True","0","1","7","0","FLOAT2","0,0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","4","FLOAT","0","False","5","FLOAT","1","False","6","FLOAT","9","False","4","FLOAT2","0","FLOAT","1","FLOAT","2","INT","3"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":1378,"pos":[-1456,1312],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":1462,"pos":[-1872,1920],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":1379,"pos":[-1440,1920],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":1377,"pos":[-1600,2000],"params":["Inherit","False","Property","_EnableParallax","Enable Parallax","22","1","[Toggle]","Create","True","0","0","0","False","1","Space(15)","False","Object","-1","","0","1","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":1376,"pos":[-1392,1920],"params":["Inherit","False","3","0","FLOAT2","0,0","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DdxOpNode, AmplifyShaderEditor","id":1267,"pos":[-2272,2080],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.DdyOpNode, AmplifyShaderEditor","id":1268,"pos":[-2272,2176],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":878,"pos":[-928,-1936],"params":["Inherit","False","Property","_BaseColor","MainColor","4","0","Create","False","0","0","0","False","1","Space(25)","False","Object","-1","","1,1,1,0","0.8113207,0.8113207,0.8113207,0","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":1050,"pos":[-1232,1920],"params":["Inherit","False","UV","-1","True","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":1265,"pos":[-2144,2080],"params":["Inherit","False","UV DDX","-1","True","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":1266,"pos":[-2144,2176],"params":["Inherit","False","UV DDY","-1","True","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":886,"pos":[-704,-1936],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":438,"pos":[-1472,-1648],"params":["Inherit","True","Property","_BaseColorMap","Base Color Map","5","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","9058b7ce77d448f9a967080425fab9d4","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":1049,"pos":[-1440,-1856],"params":["Inherit","False","1050","UV","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":1048,"pos":[-1440,-1792],"params":["Inherit","False","1265","UV DDX","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":1047,"pos":[-1440,-1728],"params":["Inherit","False","1266","UV DDY","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":445,"pos":[-1152,-1648],"params":["Inherit","True","Property","_TextureSample8","Texture Sample 0","22","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Derivative","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":887,"pos":[-560,-1872],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":446,"pos":[-832,-1648],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":888,"pos":[-560,-1648],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":630,"pos":[-1788.667,-2944],"params":["Inherit","False","2049.698","808.241","Alpha","19","635","636","637","865","866","863","897","857","858","523","566","634","552","553","565","860","561","1387","1389","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":885,"pos":[-512,-1648],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":1458,"pos":[-1920,1280],"params":["Inherit","False","128","128","View Dir","1","1460","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":651,"pos":[-480,544],"params":["Inherit","False","138.4912","129.7859","BaseColor","1","650","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":687,"pos":[16,1024],"params":["Inherit","False","162.5","173.5","Squared","1","730","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":688,"pos":[-288,1472],"params":["Inherit","False","137.3674","140.4977","Height Offset","1","708","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":690,"pos":[-896,1312],"params":["Inherit","False","452","196.6667","Decal Dimensions - Zero to One","3","704","703","702","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":691,"pos":[-448,1152],"params":["Inherit","False","126.5","128","Height Scale","1","712","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":981,"pos":[-3616,1056],"params":["Inherit","False","1229.554","697.0858","Decal View Vector World Space","16","982","977","947","1081","1080","930","1282","1109","1077","932","1078","1108","970","968","972","1354","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":1387,"pos":[-622,-2880],"params":["Inherit","False","620.757","708.6213","height blending","11","1370","1383","1382","1381","1380","1373","1371","1372","1384","1386","1385","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.CommentaryNode, AmplifyShaderEditor","id":561,"pos":[-1312,-2880],"params":["Inherit","False","131.0771","128.3045","Alpha BaseColor","1","560","","0,0,0,1","0","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":554,"pos":[-256,-1648],"params":["Inherit","False","BaseColor","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":854,"pos":[-1664,-560],"params":["Inherit","False","374.644","132.024","Mask Map MAOS","","0,0,0,1","• Red: Stores the metallic map.\n• Green: Stores the ambient occlusion map.\n• Blue: Stores the opacity mask map.\n• Alpha: Stores the smoothness map","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":877,"pos":[-1728,-1648],"params":["Inherit","False","194.5","100","Base Color Map","","0,0,0,1","_BaseColorMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":879,"pos":[-1152,-1936],"params":["Inherit","False","194.5","100","MainColor","","0,0,0,1","_BaseColor","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":880,"pos":[-1728,-1200],"params":["Inherit","False","194.5","100","Normal Map","","0,0,0,1","_NormalMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":881,"pos":[-1728,-752],"params":["Inherit","False","194.5","100","Mask Map MAOS","","0,0,0,1","_MaskMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":882,"pos":[-2144,2240],"params":["Inherit","False","194.5","100","Emissive Color Map","","0,0,0,1","_EmissiveColorMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":883,"pos":[-1984,928],"params":["Inherit","False","194.5","100","Height Map","","0,0,0,1","_ParallaxMap","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":884,"pos":[-848,240],"params":["Inherit","False","167.4515","100","Emissive Color","","0,0,0,1","_EmissiveColor","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":890,"pos":[-1136,-112],"params":["Inherit","False","222.2261","100","Smoothness","","0,0,0,1","_Smoothness\n_MaskmapSmoothness","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":891,"pos":[-1136,-304],"params":["Inherit","False","223.0974","100","Ambient Occlusion","","0,0,0,1","_AO\n_MaskmapAO","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":892,"pos":[-1136,-496],"params":["Inherit","False","223.9687","100","Metallic","","0,0,0,1","_Metallic\n_MaskmapMetal","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":995,"pos":[-656,-1024],"params":["Inherit","False","165.5","100","Normal Strength","","0,0,0,1","_NormalScale","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":1116,"pos":[-2270.667,1680],"params":["Inherit","False","342.7938","153.4526","","","0,0,0,1","Amplitude controls the maximum height range of the effect. Values that are too high tend to pull the effect apart and break the illusion.  Values that are too low aren't visible, so finding the right balance is important.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":860,"pos":[-1744,-2656],"params":["Inherit","False","501.685","115.5942","Scale Mask Map Blue Channel","","0,0,0,1","Use the slider to set the opacity value to use for Mettalic, Ambient Occlusion and Smoothness if Mask Opacity channel is setup to Mask Opacity. A value of 0 means no effect and a value of 1 means full effect.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":921,"pos":[-5104,2048],"params":["Inherit","False","173.5332","100","Main UVs","","0,0,0,1","_BaseColorMap_ST","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":1389,"pos":[-1456,-2352],"params":["Inherit","False","495.4366","162.8521","Mask Opacity Channel","","0,0,0,1"," **Base Color Map Alpha**\nUses the alpha channel of the Base Map to control the opacity\n\n**Mask Map Blue Channel**\nUses the blue channel of the Mask Map to control opacity.\n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":947,"pos":[-3232,1568],"params":["Inherit","False","411.8994","136.728"," Normal Face WS","","0,0,0,1","For regular meshes, we would use a Vertex Normal node here, but decals don't have a Vertex Normal, so we use the Normal Face node to derive the approximate world space normal of the surfaces that the decal intersects.","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":977,"pos":[-3568,1280],"params":["Inherit","False","272.8044","132.4425","","","0,0,0,1","You can create the same vector as the View Vector node by subtracting the Position in World Space from the Camera Position. \n","0","0"]}
{"type":"AmplifyShaderEditor.StickyNoteNode, AmplifyShaderEditor","id":982,"pos":[-2736,1312],"params":["Inherit","False","327.797","165.3965","World Space to Tangent  Transformation","","0,0,0,1","we would normally use vertex normals for this operation however in decal we use the Normal Face node to derive the approximate world space normal of the surfaces that the decal intersects\n","0","0"]}
{"type":"AmplifyShaderEditor.ViewVectorNode, AmplifyShaderEditor","id":1459,"pos":[-2112,1344],"params":["Inherit","False","Tangent","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":1460,"pos":[-1904,1344],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":972,"pos":[-3232,1504],"params":["Inherit","False","Normal Face","-1","","61767","f4725843c667a994e8a7e4987db394b2","2,88,0,86,1","0","1","FLOAT3","30"]}
{"type":"AmplifyShaderEditor.AbsOpNode, AmplifyShaderEditor","id":968,"pos":[-3056,1504],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RoundOpNode, AmplifyShaderEditor","id":970,"pos":[-2944,1504],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":1355,"pos":[-3280,1888],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":1108,"pos":[-2800,1472],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.BitangentVertexDataNode, AmplifyShaderEditor","id":1078,"pos":[-3040,1344],"params":["Inherit","False","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.WorldSpaceCameraPos, AmplifyShaderEditor","id":932,"pos":[-3552,1120],"params":["Inherit","False","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":1354,"pos":[-3280,1216],"params":["Inherit","False","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.TangentVertexDataNode, AmplifyShaderEditor","id":1077,"pos":[-3008,1184],"params":["Inherit","False","0","0","5","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":1109,"pos":[-2800,1312],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":1282,"pos":[-2832,1312],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleSubtractOpNode, AmplifyShaderEditor","id":930,"pos":[-3232,1120],"params":["Inherit","True","2","0","FLOAT3","0,0,0","False","1","FLOAT2","0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.MatrixFromVectors, AmplifyShaderEditor","id":1080,"pos":[-2736,1184],"params":["Inherit","False","FLOAT3x3","1","4","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT3","0,0,0","False","3","FLOAT3","0,0,0","False","1","FLOAT3x3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":1081,"pos":[-2544,1120],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3x3","1,0,0,0,1,0,0,0,1","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":667,"pos":[-1248,-1536],"params":["Inherit","False","1","0","SAMPLERSTATE","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":555,"pos":[384,-1904],"params":["Inherit","False","554","BaseColor","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":638,"pos":[384,-1824],"params":["Inherit","False","635","Alpha","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":557,"pos":[384,-1744],"params":["Inherit","False","556","Normal","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":639,"pos":[352,-1664],"params":["Inherit","False","636","Alpha Normal","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":627,"pos":[384,-1584],"params":["Inherit","False","624","Metallic","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":628,"pos":[384,-1504],"params":["Inherit","False","626","Occlusion","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":640,"pos":[384,-1344],"params":["Inherit","False","637","Alpha MSO","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":629,"pos":[384,-1424],"params":["Inherit","False","625","Smoothness","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":440,"pos":[-1168,-1200],"params":["Inherit","True","Property","_TextureSample10","Texture Sample 1","21","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Derivative","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":441,"pos":[-656,-1104],"params":["Float","False","Property","_NormalScale","Normal Strength","13","0","Create","False","0","0","0","False","0","False","Object","-1","","1","0.498","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":1053,"pos":[-1440,-1408],"params":["Inherit","False","1050","UV","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":607,"pos":[-1168,-752],"params":["Inherit","True","Property","_TextureSample6","Texture Sample 2","10","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Derivative","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":602,"pos":[-816,-384],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":894,"pos":[-864,-384],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":893,"pos":[-864,-624],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":593,"pos":[-832,-192],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":895,"pos":[-672,-192],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":623,"pos":[-672,-608],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":620,"pos":[-688,-640],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":604,"pos":[-816,0],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":896,"pos":[-880,0],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":855,"pos":[-880,-544],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":597,"pos":[-624,-192],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SaturateNode, AmplifyShaderEditor","id":598,"pos":[-464,-192],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":594,"pos":[-1168,-192],"params":["Half","False","Property","_MaskmapAO","Ambient Occlusion","16","0","Create","False","0","0","0","False","0","False","Object","-1","","0","0.858","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":603,"pos":[-1168,0],"params":["Half","False","Property","_MaskmapSmoothness","Smoothness","17","0","Create","False","0","0","0","False","0","False","Object","-1","","0","0.246","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":599,"pos":[-1168,-384],"params":["Half","False","Property","_MaskmapMetal","Metallic","15","0","Create","False","0","0","0","False","0","False","Object","-1","","0","0.924","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":624,"pos":[-144,-384],"params":["Inherit","False","Metallic","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":626,"pos":[-144,-192],"params":["Inherit","False","Occlusion","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":625,"pos":[-144,0],"params":["Inherit","False","Smoothness","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":668,"pos":[-1248,-704],"params":["Inherit","False","1","0","SAMPLERSTATE","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":1056,"pos":[-1440,-960],"params":["Inherit","False","1050","UV","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":612,"pos":[-1488,-752],"params":["Inherit","True","Property","_MaskMap","Mask Map MAOS","14","1","[SingleLineTexture]","Create","False","0","0","0","False","1","Space(10)","False","","None","860dd950cbaa4f16b9554bf71f25ae4f","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":1055,"pos":[-1440,-896],"params":["Inherit","False","1265","UV DDX","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":1054,"pos":[-1440,-832],"params":["Inherit","False","1266","UV DDY","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":1052,"pos":[-1440,-1344],"params":["Inherit","False","1265","UV DDX","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":1051,"pos":[-1440,-1280],"params":["Inherit","False","1266","UV DDY","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":439,"pos":[-1488,-1200],"params":["Inherit","True","Property","_NormalMap","Normal Map","12","2","[Normal]","[SingleLineTexture]","Create","False","0","0","0","False","1","Space(15)","False","","None","f59394e2460c4b4e97cf6f678b4a6532","True","bump","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":560,"pos":[-1296,-2832],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":553,"pos":[-1616,-2736],"params":["Half","False","Property","_DecalOpacity","Global Opacity","0","0","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":552,"pos":[-1312,-2736],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":634,"pos":[-1584,-2832],"params":["Inherit","False","631","BaseColorMap Alpha","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":523,"pos":[-1104,-2832],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":897,"pos":[-1296,-2528],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":865,"pos":[-1072,-2528],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":1372,"pos":[-368,-2368],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":1371,"pos":[-368,-2592],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":1373,"pos":[-368,-2768],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":1381,"pos":[-176,-2432],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":1382,"pos":[-176,-2656],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":1383,"pos":[-176,-2832],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":637,"pos":[32,-2432],"params":["Inherit","False","Alpha MSO","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":636,"pos":[32,-2656],"params":["Inherit","False","Alpha Normal","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":635,"pos":[32,-2832],"params":["Inherit","False","Alpha","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":1386,"pos":[-544,-2832],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":1384,"pos":[-544,-2656],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":1385,"pos":[-544,-2432],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":1370,"pos":[-592,-2336],"params":["Inherit","False","746","Height","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":1380,"pos":[-400,-2256],"params":["Inherit","False","Property","_EnableHeight","Enable Height","19","1","[Toggle]","Create","True","0","0","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":556,"pos":[-96,-1200],"params":["Inherit","False","Normal","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.UnpackScaleNormalNode, AmplifyShaderEditor","id":444,"pos":[-352,-1200],"params":["Inherit","False","Tangent","2","0","FLOAT4","0,0,0,0","False","1","FLOAT","1","False","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":631,"pos":[-832,-1504],"params":["Inherit","False","BaseColorMap Alpha","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":632,"pos":[-848,-736],"params":["Inherit","False","Opacity Mask","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CustomExpressionNode, AmplifyShaderEditor","id":857,"pos":[-912,-2656],"params":["Inherit","False","if(m_switch ==0)\n\treturn m_BaseColorMapAlpha;\nelse if(m_switch ==1)\n\treturn m_MaskMapBlue;\nelse\nreturn float(0);","1","Create","3","True","m_switch","FLOAT","0","In","","Inherit","False","True","m_BaseColorMapAlpha","FLOAT","0","In","","Inherit","False","True","m_MaskMapBlue","FLOAT","0","In","","Inherit","False","_SwitchNormalOpacity","False","False","0","","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.CustomExpressionNode, AmplifyShaderEditor","id":858,"pos":[-912,-2432],"params":["Inherit","False","if(m_switch ==0)\n\treturn m_BaseColorMapAlpha;\nelse if(m_switch ==1)\n\treturn m_MaskMapBlue;\nelse\nreturn float(0);","1","Create","3","True","m_switch","FLOAT","0","In","","Inherit","False","True","m_BaseColorMapAlpha","FLOAT","0","In","","Inherit","False","True","m_MaskMapBlue","FLOAT","0","In","","Inherit","False","_SwitchMaskOpacity","False","False","0","","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":566,"pos":[-1200,-2432],"params":["Inherit","False","Property","_MaskOpacityChannel","Mask Opacity Channel","2","1","[Enum]","Create","True","0","2","Base Color Map Alpha","0","Mask Map Blue Channel","1","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":565,"pos":[-1200,-2656],"params":["Inherit","False","Property","_NormalOpacityChannel","Normal Opacity Channel","1","1","[Enum]","Create","True","0","2","Base Color Map Alpha","0","Mask Map Blue Channel","1","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":863,"pos":[-1616,-2528],"params":["Inherit","False","Property","_DecalMaskMapBlueScale1","Scale Mask Map Blue Channel","3","0","Create","False","0","0","0","False","0","False","Object","-1","","0","0","0","1","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":866,"pos":[-1552,-2448],"params":["Inherit","False","632","Opacity Mask","1","0","OBJECT","","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":656,"pos":[-112,368],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":654,"pos":[-48,240],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":657,"pos":[-112,560],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":648,"pos":[-656,384],"params":["Half","False","Property","_EmissiveIntensity","Emissive Intensity","28","0","Create","False","1","","0","0","False","0","False","Object","-1","","1","1","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":650,"pos":[-464,592],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":653,"pos":[-304,592],"params":["Inherit","False","Lerp White To","-1","","61768","047d7c189c36a62438973bad9d37b1c2","0","2","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":652,"pos":[-560,688],"params":["Float","False","Property","_AlbedoAffectEmissive","Albedo Affect Emissive","27","1","[Toggle]","Create","False","0","0","0","False","0","False","Object","-1","","0","1","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":646,"pos":[-656,240],"params":["Float","False","Property","_EmissiveColor","Emissive Color","26","1","[HDR]","Create","False","0","0","0","False","0","False","Object","-1","","0,0,0,0","0,0,0,0","True","False","0","6","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":658,"pos":[-672,592],"params":["Inherit","False","554","BaseColor","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":512,"pos":[-1152,128],"params":["Inherit","True","Property","_TextureSample15","Texture Sample 5","24","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Derivative","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":655,"pos":[128,128],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SwizzleNode, AmplifyShaderEditor","id":514,"pos":[-768,128],"params":["Inherit","False","FLOAT3","0","1","2","3","1","0","COLOR","0,0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":1454,"pos":[-1408,400],"params":["Inherit","False","1265","UV DDX","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":1453,"pos":[-1408,480],"params":["Inherit","False","1266","UV DDY","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":1457,"pos":[-1440,320],"params":["Inherit","False","1456","UV Parallax Off","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":1456,"pos":[-2272,1984],"params":["Inherit","False","UV Parallax Off","-1","True","1","0","FLOAT2","0,0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":702,"pos":[-880,1344],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0.5,0.5,0.5","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":712,"pos":[-432,1216],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":704,"pos":[-576,1344],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.OneMinusNode, AmplifyShaderEditor","id":703,"pos":[-736,1408],"params":["Inherit","False","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":730,"pos":[32,1088],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":986,"pos":[-112,1088],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SaturateNode, AmplifyShaderEditor","id":698,"pos":[32,1216],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SmoothstepOpNode, AmplifyShaderEditor","id":705,"pos":[368,1088],"params":["Inherit","False","3","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":990,"pos":[208,1184],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":699,"pos":[-96,1216],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":700,"pos":[-272,1216],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.BreakToComponentsNode, AmplifyShaderEditor","id":701,"pos":[-416,1344],"params":["Inherit","False","FLOAT3","1","0","FLOAT3","0,0,0","False","16","FLOAT","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT","5","FLOAT","6","FLOAT","7","FLOAT","8","FLOAT","9","FLOAT","10","FLOAT","11","FLOAT","12","FLOAT","13","FLOAT","14","FLOAT","15"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":992,"pos":[-128,1312],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RelayNode, AmplifyShaderEditor","id":708,"pos":[-256,1536],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":991,"pos":[-128,1504],"params":["Inherit","False","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.WireNode, AmplifyShaderEditor","id":1090,"pos":[-1264,1088],"params":["Inherit","False","1","0","SAMPLERSTATE","","False","1","SAMPLERSTATE","0"]}
{"type":"AmplifyShaderEditor.SimpleAddOpNode, AmplifyShaderEditor","id":706,"pos":[240,1216],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0.1","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":738,"pos":[-480,1536],"params":["Inherit","False","Property","_HeightOffset","Height Offset","21","0","Create","True","0","0","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":737,"pos":[-640,1216],"params":["Inherit","False","Property","_HeightScale","Height Scale","20","0","Create","True","0","0","0","False","0","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.PositionNode, AmplifyShaderEditor","id":809,"pos":[-1120,1344],"params":["Inherit","False","0","0","4","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":1375,"pos":[32,1280],"params":["Inherit","False","Constant","_Float0","Float 0","21","0","Create","True","0","0","0","False","0","False","Object","-1","","0.001","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":746,"pos":[560,1088],"params":["Inherit","False","Height","-1","True","1","0","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":1061,"pos":[-1440,992],"params":["Inherit","False","1266","UV DDY","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":1062,"pos":[-1440,896],"params":["Inherit","False","1265","UV DDX","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":1063,"pos":[-1440,832],"params":["Inherit","False","1050","UV","1","0","OBJECT","","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.SamplerNode, AmplifyShaderEditor","id":736,"pos":[-1152,1024],"params":["Inherit","True","Property","_TextureSample0","Texture Sample 0","23","0","Create","True","0","0","0","False","0","False","","-1","None","None","True","0","False","white","Auto","False","Object","-1","Derivative","Texture2D","False","8","0","SAMPLER2D","","False","1","FLOAT2","0,0","False","2","FLOAT","0","False","3","FLOAT2","0,0","False","4","FLOAT2","0,0","False","5","FLOAT","1","False","6","FLOAT","0","False","7","SAMPLERSTATE","","False","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.GetLocalVarNode, AmplifyShaderEditor","id":559,"pos":[384,-1264],"params":["Inherit","False","558","Emissive","1","0","OBJECT","","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":1477,"pos":[-384,240],"params":["Inherit","False","2","2","0","FLOAT3","0,0,0","False","1","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":1478,"pos":[144,272],"params":["Inherit","False","Property","_AffectEmission","Affect Emission","24","1","[Toggle]","Create","True","0","0","0","False","1","Space(15)","False","Object","-1","","0","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":1479,"pos":[368,112],"params":["Inherit","False","3","0","FLOAT3","0,0,0","False","1","FLOAT3","0,0,0","False","2","FLOAT","0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":1480,"pos":[128,-48],"params":["Inherit","False","Constant","_Color0","Color 0","30","0","Create","True","0","0","0","False","0","False","Object","-1","","0,0,0,0","0,0,0,0","True","False","0","6","FLOAT3","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.RegisterLocalVarNode, AmplifyShaderEditor","id":558,"pos":[544,112],"params":["Inherit","False","Emissive","-1","True","1","0","FLOAT3","0,0,0","False","1","FLOAT3","0"]}
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":513,"pos":[-1440,128],"params":["Inherit","True","Property","_EmissiveColorMap","Emissive Color Map","25","1","[SingleLineTexture]","Create","False","0","0","0","False","0","False","","None","1566835bc2024388b365b715bfd7e1aa","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":1468,"pos":[672,-1904],"params":["Float","False","False","-1","3","UnityEditor.Rendering.Universal.DecalShaderGraphGUI","0","1","New Amplify Shader","c2a467ab6d5391a4ea692226d82ffefd","True","DBufferProjector","0","0","DBufferProjector","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","5","RenderPipeline=UniversalPipeline","PreviewType=Plane","DisableBatching=LODFading=DisableBatching","ShaderGraphShader=true","ShaderGraphTargetId=UniversalDecalSubTarget","True","3","True","14","all","0","False","True","2","5","False","","10","False","","1","0","False","","10","False","","False","False","True","2","5","False","","10","False","","1","0","False","","10","False","","False","False","True","2","5","False","","10","False","","1","0","False","","10","False","","False","False","False","False","False","False","True","1","False","","False","False","False","True","True","True","True","True","0","False","","False","True","True","True","True","True","0","False","","False","False","False","False","False","True","2","False","","True","2","False","","False","False","True","1","LightMode=DBufferProjector","False","True","9","d3d11","metal","vulkan","xboxone","xboxseries","playstation","ps4","ps5","switch","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":1469,"pos":[672,-1904],"params":["Float","False","False","-1","3","UnityEditor.Rendering.Universal.DecalShaderGraphGUI","0","1","New Amplify Shader","c2a467ab6d5391a4ea692226d82ffefd","True","DecalProjectorForwardEmissive","0","1","DecalProjectorForwardEmissive","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","5","RenderPipeline=UniversalPipeline","PreviewType=Plane","DisableBatching=LODFading=DisableBatching","ShaderGraphShader=true","ShaderGraphTargetId=UniversalDecalSubTarget","True","3","True","14","all","0","False","True","8","5","False","","1","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","1","False","","False","False","False","False","False","False","False","False","False","False","False","True","2","False","","True","2","False","","False","False","True","1","LightMode=DecalProjectorForwardEmissive","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":1470,"pos":[672,-1904],"params":["Float","False","True","-1","3","UnityEditor.Rendering.Universal.DecalShaderGraphGUI","0","19","AmplifyShaderPack/Decal Parallax Occlusion Mapping","c2a467ab6d5391a4ea692226d82ffefd","True","DecalScreenSpaceProjector","0","2","DecalScreenSpaceProjector","9","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","5","RenderPipeline=UniversalPipeline","PreviewType=Plane","DisableBatching=LODFading=DisableBatching","ShaderGraphShader=true","ShaderGraphTargetId=UniversalDecalSubTarget","True","3","True","14","all","0","False","True","2","5","False","","10","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","True","1","False","","False","False","False","False","False","False","False","False","False","False","False","True","2","False","","True","2","False","","False","False","True","1","LightMode=DecalScreenSpaceProjector","False","False","0","","0","0","Standard","7","Affect BaseColor","1","0","Affect Normal","1","0","  Blend","1","0","Affect MAOS","1","638984221658310341","Affect Emission","1","638984221666424505","Support LOD CrossFade","1","638984221673141415","Angle Fade","1","0","0","9","True","True","True","True","True","True","True","True","True","False","","True","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":1471,"pos":[672,-1904],"params":["Float","False","False","-1","3","UnityEditor.Rendering.Universal.DecalShaderGraphGUI","0","1","New Amplify Shader","c2a467ab6d5391a4ea692226d82ffefd","True","DecalGBufferProjector","0","3","DecalGBufferProjector","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","5","RenderPipeline=UniversalPipeline","PreviewType=Plane","DisableBatching=LODFading=DisableBatching","ShaderGraphShader=true","ShaderGraphTargetId=UniversalDecalSubTarget","True","3","True","14","all","0","False","True","2","5","False","","10","False","","0","1","False","","0","False","","False","False","True","2","5","False","","10","False","","0","1","False","","0","False","","False","False","True","2","5","False","","10","False","","0","1","False","","0","False","","False","False","True","2","5","False","","10","False","","0","1","False","","0","False","","False","False","False","True","1","False","","False","False","False","True","False","False","False","False","0","False","","False","True","True","True","True","False","0","False","","False","True","True","True","True","False","0","False","","False","False","False","True","2","False","","True","2","False","","False","False","True","1","LightMode=DecalGBufferProjector","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":1472,"pos":[672,-1904],"params":["Float","False","False","-1","3","UnityEditor.Rendering.Universal.DecalShaderGraphGUI","0","1","New Amplify Shader","c2a467ab6d5391a4ea692226d82ffefd","True","DBufferMesh","0","4","DBufferMesh","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","5","RenderPipeline=UniversalPipeline","PreviewType=Plane","DisableBatching=LODFading=DisableBatching","ShaderGraphShader=true","ShaderGraphTargetId=UniversalDecalSubTarget","True","3","True","14","all","0","False","True","2","5","False","","10","False","","1","0","False","","10","False","","False","False","True","2","5","False","","10","False","","1","0","False","","10","False","","False","False","True","2","5","False","","10","False","","1","0","False","","10","False","","False","False","False","False","False","False","False","False","False","False","True","True","True","True","True","0","False","","False","True","True","True","True","True","0","False","","False","False","False","False","False","True","2","False","","True","3","False","","False","False","True","1","LightMode=DBufferMesh","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":1473,"pos":[672,-1904],"params":["Float","False","False","-1","3","UnityEditor.Rendering.Universal.DecalShaderGraphGUI","0","1","New Amplify Shader","c2a467ab6d5391a4ea692226d82ffefd","True","DecalMeshForwardEmissive","0","5","DecalMeshForwardEmissive","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","5","RenderPipeline=UniversalPipeline","PreviewType=Plane","DisableBatching=LODFading=DisableBatching","ShaderGraphShader=true","ShaderGraphTargetId=UniversalDecalSubTarget","True","3","True","14","all","0","False","True","8","5","False","","1","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","2","False","","True","3","False","","False","False","True","1","LightMode=DecalMeshForwardEmissive","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":1474,"pos":[672,-1904],"params":["Float","False","False","-1","3","UnityEditor.Rendering.Universal.DecalShaderGraphGUI","0","1","New Amplify Shader","c2a467ab6d5391a4ea692226d82ffefd","True","DecalScreenSpaceMesh","0","6","DecalScreenSpaceMesh","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","5","RenderPipeline=UniversalPipeline","PreviewType=Plane","DisableBatching=LODFading=DisableBatching","ShaderGraphShader=true","ShaderGraphTargetId=UniversalDecalSubTarget","True","3","True","14","all","0","False","True","2","5","False","","10","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","2","False","","True","3","False","","False","False","True","1","LightMode=DecalScreenSpaceMesh","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":1475,"pos":[672,-1904],"params":["Float","False","False","-1","3","UnityEditor.Rendering.Universal.DecalShaderGraphGUI","0","1","New Amplify Shader","c2a467ab6d5391a4ea692226d82ffefd","True","DecalGBufferMesh","0","7","DecalGBufferMesh","1","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","5","RenderPipeline=UniversalPipeline","PreviewType=Plane","DisableBatching=LODFading=DisableBatching","ShaderGraphShader=true","ShaderGraphTargetId=UniversalDecalSubTarget","True","3","True","14","all","0","False","True","2","5","False","","10","False","","0","1","False","","0","False","","False","False","True","2","5","False","","10","False","","0","1","False","","0","False","","False","False","True","2","5","False","","10","False","","0","1","False","","0","False","","False","False","True","2","5","False","","10","False","","0","1","False","","0","False","","False","False","False","False","False","False","False","True","False","False","False","False","0","False","","False","True","True","True","True","False","0","False","","False","True","True","True","True","False","0","False","","False","False","False","True","2","False","","False","False","False","True","1","LightMode=DecalGBufferMesh","False","False","0","","0","0","Standard","0","False","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":1476,"pos":[672,-1904],"params":["Float","False","False","-1","3","UnityEditor.Rendering.Universal.DecalShaderGraphGUI","0","1","New Amplify Shader","c2a467ab6d5391a4ea692226d82ffefd","True","ScenePickingPass","0","8","ScenePickingPass","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","5","RenderPipeline=UniversalPipeline","PreviewType=Plane","DisableBatching=LODFading=DisableBatching","ShaderGraphShader=true","ShaderGraphTargetId=UniversalDecalSubTarget","True","3","True","14","all","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","0","False","","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=Picking","False","False","0","","0","0","Standard","0","False","0"]}
{"wire":[1329,0,1323,0]}
{"wire":[1325,0,1327,0]}
{"wire":[1331,0,1324,0]}
{"wire":[1307,0,1329,0]}
{"wire":[1304,0,1325,0]}
{"wire":[1304,1,1331,0]}
{"wire":[1301,0,1307,0]}
{"wire":[1300,0,1307,0]}
{"wire":[1305,0,1304,0]}
{"wire":[1368,0,436,0]}
{"wire":[1296,0,1301,0]}
{"wire":[1296,1,1305,0]}
{"wire":[1297,0,1300,0]}
{"wire":[1297,1,1305,1]}
{"wire":[1298,0,1301,0]}
{"wire":[1298,1,1305,1]}
{"wire":[1299,0,1300,0]}
{"wire":[1299,1,1305,0]}
{"wire":[1353,0,1368,0]}
{"wire":[1302,0,1296,0]}
{"wire":[1302,1,1297,0]}
{"wire":[1303,0,1298,0]}
{"wire":[1303,1,1299,0]}
{"wire":[1357,0,1353,0]}
{"wire":[1295,0,1302,0]}
{"wire":[1295,1,1303,0]}
{"wire":[1356,0,1357,0]}
{"wire":[1291,0,1295,0]}
{"wire":[1291,1,1356,0]}
{"wire":[1349,0,1353,0]}
{"wire":[1349,1,1350,0]}
{"wire":[1340,0,1349,0]}
{"wire":[1340,1,1338,0]}
{"wire":[1435,0,1291,0]}
{"wire":[1345,0,1340,0]}
{"wire":[1345,1,1338,0]}
{"wire":[1436,0,1435,0]}
{"wire":[993,0,411,0]}
{"wire":[1351,0,1345,0]}
{"wire":[1342,0,1368,0]}
{"wire":[1292,0,1436,0]}
{"wire":[1292,1,1331,0]}
{"wire":[410,0,993,0]}
{"wire":[1352,0,1351,0]}
{"wire":[1313,0,1292,0]}
{"wire":[1313,1,1342,0]}
{"wire":[1464,0,1462,0]}
{"wire":[1466,0,410,0]}
{"wire":[1334,0,1313,0]}
{"wire":[1334,1,1352,0]}
{"wire":[1463,0,1464,0]}
{"wire":[1465,0,1466,0]}
{"wire":[1042,0,1334,0]}
{"wire":[382,0,1463,0]}
{"wire":[382,1,481,0]}
{"wire":[382,7,481,1]}
{"wire":[382,2,1465,0]}
{"wire":[1358,0,1042,0]}
{"wire":[1358,1,1362,0]}
{"wire":[1358,2,1363,0]}
{"wire":[1358,3,1364,0]}
{"wire":[1358,4,1361,0]}
{"wire":[1378,0,382,0]}
{"wire":[1462,0,1358,0]}
{"wire":[1379,0,1378,0]}
{"wire":[1376,0,1462,0]}
{"wire":[1376,1,1379,0]}
{"wire":[1376,2,1377,0]}
{"wire":[1267,0,1358,0]}
{"wire":[1268,0,1358,0]}
{"wire":[1050,0,1376,0]}
{"wire":[1265,0,1267,0]}
{"wire":[1266,0,1268,0]}
{"wire":[886,0,878,0]}
{"wire":[445,0,438,0]}
{"wire":[445,1,1049,0]}
{"wire":[445,3,1048,0]}
{"wire":[445,4,1047,0]}
{"wire":[445,7,438,1]}
{"wire":[887,0,886,0]}
{"wire":[446,0,445,0]}
{"wire":[888,0,887,0]}
{"wire":[885,0,446,0]}
{"wire":[885,1,888,0]}
{"wire":[554,0,885,0]}
{"wire":[1460,0,1459,0]}
{"wire":[968,0,972,30]}
{"wire":[970,0,968,0]}
{"wire":[1355,0,1042,0]}
{"wire":[1108,0,970,0]}
{"wire":[1354,0,1355,0]}
{"wire":[1109,0,1108,0]}
{"wire":[1282,0,1078,0]}
{"wire":[930,0,932,0]}
{"wire":[930,1,1354,0]}
{"wire":[1080,0,1077,0]}
{"wire":[1080,1,1282,0]}
{"wire":[1080,2,1109,0]}
{"wire":[1081,0,930,0]}
{"wire":[1081,1,1080,0]}
{"wire":[667,0,438,1]}
{"wire":[440,0,439,0]}
{"wire":[440,1,1053,0]}
{"wire":[440,3,1052,0]}
{"wire":[440,4,1051,0]}
{"wire":[440,7,439,1]}
{"wire":[607,0,612,0]}
{"wire":[607,1,1056,0]}
{"wire":[607,3,1055,0]}
{"wire":[607,4,1054,0]}
{"wire":[607,7,668,0]}
{"wire":[602,0,599,0]}
{"wire":[602,1,894,0]}
{"wire":[894,0,893,0]}
{"wire":[893,0,607,1]}
{"wire":[593,0,594,0]}
{"wire":[895,0,623,0]}
{"wire":[623,0,620,0]}
{"wire":[620,0,607,2]}
{"wire":[604,0,603,0]}
{"wire":[604,1,896,0]}
{"wire":[896,0,855,0]}
{"wire":[855,0,607,4]}
{"wire":[597,0,593,0]}
{"wire":[597,1,895,0]}
{"wire":[598,0,597,0]}
{"wire":[624,0,602,0]}
{"wire":[626,0,598,0]}
{"wire":[625,0,604,0]}
{"wire":[668,0,667,0]}
{"wire":[560,0,634,0]}
{"wire":[552,0,553,0]}
{"wire":[523,0,560,0]}
{"wire":[523,1,552,0]}
{"wire":[897,0,863,0]}
{"wire":[897,1,866,0]}
{"wire":[865,0,897,0]}
{"wire":[1372,0,1385,0]}
{"wire":[1372,1,1370,0]}
{"wire":[1371,0,1384,0]}
{"wire":[1371,1,1370,0]}
{"wire":[1373,0,1386,0]}
{"wire":[1373,1,1370,0]}
{"wire":[1381,0,1385,0]}
{"wire":[1381,1,1372,0]}
{"wire":[1381,2,1380,0]}
{"wire":[1382,0,1384,0]}
{"wire":[1382,1,1371,0]}
{"wire":[1382,2,1380,0]}
{"wire":[1383,0,1386,0]}
{"wire":[1383,1,1373,0]}
{"wire":[1383,2,1380,0]}
{"wire":[637,0,1381,0]}
{"wire":[636,0,1382,0]}
{"wire":[635,0,1383,0]}
{"wire":[1386,0,523,0]}
{"wire":[1384,0,857,0]}
{"wire":[1385,0,858,0]}
{"wire":[556,0,444,0]}
{"wire":[444,0,440,0]}
{"wire":[444,1,441,0]}
{"wire":[631,0,445,4]}
{"wire":[632,0,607,3]}
{"wire":[857,0,565,0]}
{"wire":[857,1,523,0]}
{"wire":[857,2,865,0]}
{"wire":[858,0,566,0]}
{"wire":[858,1,523,0]}
{"wire":[858,2,865,0]}
{"wire":[656,0,657,0]}
{"wire":[654,0,1477,0]}
{"wire":[654,1,656,0]}
{"wire":[657,0,653,0]}
{"wire":[650,0,658,0]}
{"wire":[653,1,650,0]}
{"wire":[653,2,652,0]}
{"wire":[512,0,513,0]}
{"wire":[512,1,1457,0]}
{"wire":[512,3,1454,0]}
{"wire":[512,4,1453,0]}
{"wire":[512,7,513,1]}
{"wire":[655,0,514,0]}
{"wire":[655,1,654,0]}
{"wire":[514,0,512,0]}
{"wire":[1456,0,1358,0]}
{"wire":[702,0,809,0]}
{"wire":[712,0,737,0]}
{"wire":[704,0,702,0]}
{"wire":[704,1,703,0]}
{"wire":[703,0,702,0]}
{"wire":[730,0,986,0]}
{"wire":[730,1,986,0]}
{"wire":[986,0,736,1]}
{"wire":[698,0,699,0]}
{"wire":[705,0,730,0]}
{"wire":[705,1,990,0]}
{"wire":[705,2,706,0]}
{"wire":[990,0,698,0]}
{"wire":[699,0,700,0]}
{"wire":[699,1,992,0]}
{"wire":[700,0,712,0]}
{"wire":[700,1,701,1]}
{"wire":[701,0,704,0]}
{"wire":[992,0,991,0]}
{"wire":[708,0,738,0]}
{"wire":[991,0,708,0]}
{"wire":[1090,0,481,1]}
{"wire":[706,0,698,0]}
{"wire":[706,1,1375,0]}
{"wire":[746,0,705,0]}
{"wire":[736,0,481,0]}
{"wire":[736,1,1063,0]}
{"wire":[736,3,1062,0]}
{"wire":[736,4,1061,0]}
{"wire":[736,7,1090,0]}
{"wire":[1477,0,646,0]}
{"wire":[1477,1,648,0]}
{"wire":[1479,0,1480,0]}
{"wire":[1479,1,655,0]}
{"wire":[1479,2,1478,0]}
{"wire":[558,0,1479,0]}
{"wire":[1470,0,555,0]}
{"wire":[1470,1,638,0]}
{"wire":[1470,2,557,0]}
{"wire":[1470,3,639,0]}
{"wire":[1470,4,627,0]}
{"wire":[1470,5,628,0]}
{"wire":[1470,6,629,0]}
{"wire":[1470,7,640,0]}
{"wire":[1470,8,559,0]}
ASEEND*/
//CHKSM=A77619235A0625C21F8D9C929A91D02E11F004A2