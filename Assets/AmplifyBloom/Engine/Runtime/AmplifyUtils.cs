// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Rendering;

namespace AmplifyBloom
{
	public enum LogType
	{
		Normal,
		Warning,
		Error
	}

	public class Utils
	{
		public static int MaskTextureId;
		public static int BlurRadiusId;
		public static string HighPrecisionKeyword = "AMPLIFY_BLOOM_HIGH_PRECISION";
		public static string SoftKneeKeyword = "AMPLIFY_BLOOM_SOFT_KNEE";
		public static string DebugStr = "[AmplifyBloom] ";
		public static int UpscaleContributionId;
		public static int SourceContributionId;
		public static int LensStarburstRTId;
		public static int LensDirtRTId;
		public static int LensFlareRTId;
		public static int LensGlareRTId;
		public static int[] MipResultsRTS;
		public static int[] AnamorphicRTS;
		public static int[] AnamorphicGlareWeightsMatStr;
		public static int[] AnamorphicGlareOffsetsMatStr;
		public static int[] AnamorphicGlareWeightsStr;
		public static int[] UpscaleWeightsStr;
		public static int[] LensDirtWeightsStr;
		public static int[] LensStarburstWeightsStr;
		public static int BloomRangeId;
		public static int LensDirtStrengthId;
		public static int BloomParamsId;
		public static int UpscaleMixId;
		public static int TempFilterValueId;
		public static int LensFlareStarMatrixId;
		public static int LensFlareStarburstStrengthId;
		public static int LensFlareGhostsParamsId;
		public static int LensFlareLUTId;
		public static int LensFlareHaloParamsId;
		public static int LensFlareGhostChrDistortionId;
		public static int LensFlareHaloChrDistortionId;
		public static int BokehParamsId = -1;
		public static RenderTextureFormat CurrentRTFormat = RenderTextureFormat.DefaultHDR;
		public static FilterMode CurrentFilterMode = FilterMode.Bilinear;
		public static TextureWrapMode CurrentWrapMode = TextureWrapMode.Clamp;
		public static RenderTextureReadWrite CurrentReadWriteMode = RenderTextureReadWrite.sRGB;
		public static bool IsInitialized = false;

		private static List<int> s_allocatedRT = new List<int>();
		private static List<int> s_tempRTIds = new List<int>();
		private static int s_tempRTCounter = 0;

		public static void InitializeIds()
		{
			IsInitialized = true;
			MaskTextureId = Shader.PropertyToID( "_MaskTex" );

			MipResultsRTS = new int []
			{
				Shader.PropertyToID( "_MipResultsRTS0" ),
				Shader.PropertyToID( "_MipResultsRTS1" ),
				Shader.PropertyToID( "_MipResultsRTS2" ),
				Shader.PropertyToID( "_MipResultsRTS3" ),
				Shader.PropertyToID( "_MipResultsRTS4" ),
				Shader.PropertyToID( "_MipResultsRTS5" )
			};

			AnamorphicRTS = new int []
			{
				Shader.PropertyToID( "_AnamorphicRTS0" ),
				Shader.PropertyToID( "_AnamorphicRTS1" ),
				Shader.PropertyToID( "_AnamorphicRTS2" ),
				Shader.PropertyToID( "_AnamorphicRTS3" ),
				Shader.PropertyToID( "_AnamorphicRTS4" ),
				Shader.PropertyToID( "_AnamorphicRTS5" ),
				Shader.PropertyToID( "_AnamorphicRTS6" ),
				Shader.PropertyToID( "_AnamorphicRTS7" )
			};

			AnamorphicGlareWeightsMatStr = new int[]
			{
				Shader.PropertyToID( "_AnamorphicGlareWeightsMat0" ),
				Shader.PropertyToID( "_AnamorphicGlareWeightsMat1" ),
				Shader.PropertyToID( "_AnamorphicGlareWeightsMat2" ),
				Shader.PropertyToID( "_AnamorphicGlareWeightsMat3" )
			};


			AnamorphicGlareOffsetsMatStr = new int[]
			{
				Shader.PropertyToID( "_AnamorphicGlareOffsetsMat0" ),
				Shader.PropertyToID( "_AnamorphicGlareOffsetsMat1" ),
				Shader.PropertyToID( "_AnamorphicGlareOffsetsMat2" ),
				Shader.PropertyToID( "_AnamorphicGlareOffsetsMat3" )
			};

			AnamorphicGlareWeightsStr = new int[]
			{
				Shader.PropertyToID( "_AnamorphicGlareWeights0" ),
				Shader.PropertyToID( "_AnamorphicGlareWeights1" ),
				Shader.PropertyToID( "_AnamorphicGlareWeights2" ),
				Shader.PropertyToID( "_AnamorphicGlareWeights3" ),
				Shader.PropertyToID( "_AnamorphicGlareWeights4" ),
				Shader.PropertyToID( "_AnamorphicGlareWeights5" ),
				Shader.PropertyToID( "_AnamorphicGlareWeights6" ),
				Shader.PropertyToID( "_AnamorphicGlareWeights7" ),
				Shader.PropertyToID( "_AnamorphicGlareWeights8" ),
				Shader.PropertyToID( "_AnamorphicGlareWeights9" ),
				Shader.PropertyToID( "_AnamorphicGlareWeights10" ),
				Shader.PropertyToID( "_AnamorphicGlareWeights11" ),
				Shader.PropertyToID( "_AnamorphicGlareWeights12" ),
				Shader.PropertyToID( "_AnamorphicGlareWeights13" ),
				Shader.PropertyToID( "_AnamorphicGlareWeights14" ),
				Shader.PropertyToID( "_AnamorphicGlareWeights15" )
			};

			UpscaleWeightsStr = new int[]
			{
				Shader.PropertyToID( "_UpscaleWeights0" ),
				Shader.PropertyToID( "_UpscaleWeights1" ),
				Shader.PropertyToID( "_UpscaleWeights2" ),
				Shader.PropertyToID( "_UpscaleWeights3" ),
				Shader.PropertyToID( "_UpscaleWeights4" ),
				Shader.PropertyToID( "_UpscaleWeights5" ),
				Shader.PropertyToID( "_UpscaleWeights6" ),
				Shader.PropertyToID( "_UpscaleWeights7" )
			};

			LensDirtWeightsStr = new int[]
			{
				Shader.PropertyToID( "_LensDirtWeights0" ),
				Shader.PropertyToID( "_LensDirtWeights1" ),
				Shader.PropertyToID( "_LensDirtWeights2" ),
				Shader.PropertyToID( "_LensDirtWeights3" ),
				Shader.PropertyToID( "_LensDirtWeights4" ),
				Shader.PropertyToID( "_LensDirtWeights5" ),
				Shader.PropertyToID( "_LensDirtWeights6" ),
				Shader.PropertyToID( "_LensDirtWeights7" )
			};

			LensStarburstWeightsStr= new int[]
			{
				Shader.PropertyToID( "_LensStarburstWeights0" ),
				Shader.PropertyToID( "_LensStarburstWeights1" ),
				Shader.PropertyToID( "_LensStarburstWeights2" ),
				Shader.PropertyToID( "_LensStarburstWeights3" ),
				Shader.PropertyToID( "_LensStarburstWeights4" ),
				Shader.PropertyToID( "_LensStarburstWeights5" ),
				Shader.PropertyToID( "_LensStarburstWeights6" ),
				Shader.PropertyToID( "_LensStarburstWeights7" )
			};

			BloomRangeId = Shader.PropertyToID( "_BloomRange" );
			LensDirtStrengthId = Shader.PropertyToID( "_LensDirtStrength" );
			BloomParamsId = Shader.PropertyToID( "_BloomParams" );
			UpscaleMixId = Shader.PropertyToID( "_UpscaleMix" );
			TempFilterValueId = Shader.PropertyToID( "_TempFilterValue" );
			LensFlareStarMatrixId = Shader.PropertyToID( "_LensFlareStarMatrix" );
			LensFlareStarburstStrengthId = Shader.PropertyToID( "_LensFlareStarburstStrength" );
			LensFlareGhostsParamsId = Shader.PropertyToID( "_LensFlareGhostsParams" );
			LensFlareLUTId = Shader.PropertyToID( "_LensFlareLUT" );
			LensFlareHaloParamsId = Shader.PropertyToID( "_LensFlareHaloParams" );
			LensFlareGhostChrDistortionId = Shader.PropertyToID( "_LensFlareGhostChrDistortion" );
			LensFlareHaloChrDistortionId = Shader.PropertyToID( "_LensFlareHaloChrDistortion" );
			BokehParamsId = Shader.PropertyToID( "_BokehParams" );
			BlurRadiusId = Shader.PropertyToID( "_BlurRadius" );
			LensStarburstRTId = Shader.PropertyToID( "_LensStarburst" );
			LensDirtRTId = Shader.PropertyToID( "_LensDirt" );
			LensFlareRTId = Shader.PropertyToID( "_LensFlare" );
			LensGlareRTId = Shader.PropertyToID( "_LensGlare" );
			SourceContributionId = Shader.PropertyToID( "_SourceContribution" );
			UpscaleContributionId = Shader.PropertyToID( "_UpscaleContribution" );
		}

		public static void Log( string value , LogType type )
		{
			switch ( type )
			{
				case LogType.Normal: Debug.Log( DebugStr + value ); break;
				case LogType.Warning: Debug.LogWarning( DebugStr + value ); break;
				case LogType.Error: Debug.LogError( DebugStr + value ); break;
			}
		}

		public const string DebugModeSymbol = "AMPLIFY_DEBUG_MODE";

		// @diogo: Development tracing. Calls are dropped by the compiler, arguments included, unless
		// AMPLIFY_DEBUG_MODE is in the project script symbols. Toggled by internal tooling only.
		[System.Diagnostics.Conditional( DebugModeSymbol )]
		public static void DebugModeLog( string value, LogType type = LogType.Normal )
		{
			Log( value, type );
		}

		// @diogo: ReleaseAllRT resets the counter every frame, so the same names come around again.
		// Building the ids once keeps the string concatenation off the render path.
		private static int NextTempRTId()
		{
			while ( s_tempRTIds.Count <= s_tempRTCounter )
			{
				s_tempRTIds.Add( Shader.PropertyToID( "_AmplifyBloomTempRT" + s_tempRTIds.Count ) );
			}
			return s_tempRTIds[ s_tempRTCounter++ ];
		}

		public static int GetTempRenderTarget( CommandBuffer cmd, int width, int height, RenderTextureFormat format )
		{
			int rtId = NextTempRTId();
			cmd.GetTemporaryRT( rtId, width, height, 0, CurrentFilterMode, format, CurrentReadWriteMode );
			s_allocatedRT.Add( rtId );
			return rtId;
		}

		public static int GetTempRenderTarget( CommandBuffer cmd, int width, int height )
		{
			return GetTempRenderTarget( cmd, width, height, CurrentRTFormat );
		}

		public static int GetTempRenderTarget( CommandBuffer cmd, RenderTextureDescriptor descriptor )
		{
			int rtId = NextTempRTId();
			cmd.GetTemporaryRT( rtId, descriptor );
			s_allocatedRT.Add( rtId );
			return rtId;
		}

		public static void ReleaseTempRenderTarget( CommandBuffer cmd, int renderTarget )
		{
			if ( s_allocatedRT.Remove( renderTarget ) )
			{
				cmd.ReleaseTemporaryRT( renderTarget );
			}
		}

		public static void ReleaseAllRT( CommandBuffer cmd )
		{
			for ( int i = 0; i < s_allocatedRT.Count; i++ )
			{
				cmd.ReleaseTemporaryRT( s_allocatedRT[ i ] );
			}
			s_allocatedRT.Clear();
			s_tempRTCounter = 0;
		}

		public static void EnsureKeywordEnabled( Material mat, string keyword, bool state )
		{
			if ( mat != null )
			{
				if ( state && !mat.IsKeywordEnabled( keyword ) )
				{
					mat.EnableKeyword( keyword );
				}
				else if ( !state && mat.IsKeywordEnabled( keyword ) )
				{
					mat.DisableKeyword( keyword );
				}
			}
		}

		public static void GradientCopy( Gradient source, Gradient target )
		{
			if ( source == null || target == null )
			{
				return;
			}

			target.mode = source.mode;
			target.SetKeys( source.colorKeys, source.alphaKeys );
		}

		public static bool GradientEquals( Gradient a, Gradient b, float epsilon = 0.0001f )
		{
			if ( ReferenceEquals( a, b ) )
			{
				return true;
			}

			if ( a == null || b == null || a.mode != b.mode )
			{
				return false;
			}

			var aColors = a.colorKeys;
			var bColors = b.colorKeys;
			var aAlphas = a.alphaKeys;
			var bAlphas = b.alphaKeys;

			if ( aColors.Length != bColors.Length || aAlphas.Length != bAlphas.Length )
			{
				return false;
			}

			// Compare color keys
			for ( int i = 0; i < aColors.Length; i++ )
			{
				if ( !Approximately( aColors[ i ].time, bColors[ i ].time, epsilon ) )
				{
					return false;
				}
				else if ( !ColorApproximately( aColors[ i ].color, bColors[ i ].color, epsilon ) )
				{
					return false;
				}
			}

			// Compare alpha keys
			for ( int i = 0; i < aAlphas.Length; i++ )
			{
				if ( !Approximately( aAlphas[ i ].time, bAlphas[ i ].time, epsilon ) )
				{
					return false;
				}
				else if ( !Approximately( aAlphas[ i ].alpha, bAlphas[ i ].alpha, epsilon ) )
				{
					return false;
				}
			}
			return true;
		}

		private static bool Approximately( float a, float b, float epsilon )
		{
			return Mathf.Abs( a - b ) <= epsilon;
		}

		private static bool ColorApproximately( Color a, Color b, float epsilon )
		{
			return Approximately( a.r, b.r, epsilon ) &&
				   Approximately( a.g, b.g, epsilon ) &&
				   Approximately( a.b, b.b, epsilon ) &&
				   Approximately( a.a, b.a, epsilon );
		}

		private static HashSet<string> UniqueLogs = new HashSet<string>();

		public static void LogOnce( string text, LogType type = LogType.Normal )
		{
			if ( !UniqueLogs.Contains( text ))
			{
				switch ( type )
				{
					case LogType.Normal: Debug.Log( text ); break;
					case LogType.Warning: Debug.LogWarning( text ); break;
					case LogType.Error: Debug.LogError( text ); break;
				}
				UniqueLogs.Add( text );
			}
		}
		public static void LogErrorOnce( string text )
		{
			LogOnce( text, LogType.Error );
		}

		// @diogo: Keyed on the objects themselves rather than their ids, since the calls that hand
		// those out are on their way out of the engine. Object hashes by identity anyway.
		private static Dictionary<string, HashSet<UnityEngine.Object>> s_uniqueContextLogs = new Dictionary<string, HashSet<UnityEngine.Object>>();

		// @diogo: For call sites on the render path. Composing the message and reading Object.name
		// both allocate, so they wait until a given object first trips the message.
		public static void LogErrorOnce( string message, UnityEngine.Object context )
		{
			if ( !s_uniqueContextLogs.TryGetValue( message, out HashSet<UnityEngine.Object> reported ) )
			{
				reported = new HashSet<UnityEngine.Object>();
				s_uniqueContextLogs.Add( message, reported );
			}

			if ( reported.Add( context ) )
			{
				Debug.LogError( message + context.name + "." );
			}
		}
	}
}
