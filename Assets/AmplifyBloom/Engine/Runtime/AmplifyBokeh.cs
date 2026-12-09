// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Rendering;

namespace AmplifyBloom
{
	public enum ApertureShape
	{
		Square,
		Hexagon,
		Octagon,
	}

	[Serializable]
	public class AmplifyBokehData
	{
		internal int BokehRenderTexture = -1;
		internal Vector4[] Offsets;

		public AmplifyBokehData( Vector4[] offsets )
		{
			Offsets = offsets;
		}

		public void Destroy()
		{
			BokehRenderTexture = -1;

			Offsets = null;
		}
	}

	[Serializable]
	public sealed class AmplifyBokehSettings
	{
		[SerializeField] private bool m_apply = false;
		[SerializeField] private bool m_applyOnBloomSource = false;
		[SerializeField] private ApertureShape m_apertureShape = ApertureShape.Hexagon;

		// Advanced
		[SerializeField] private float m_offsetRotation = 0f;
		[SerializeField] private float m_sampleRadius = 0.5f;
		[SerializeField] private float m_aperture = 0.05f;
		[SerializeField] private float m_focalLength = 0.018f;
		[SerializeField] private float m_focalDistance = 1.34f;
		[SerializeField] private float m_maxCoCDiameter = 0.18f;

		// @diogo: Raised whenever something the sample offsets are baked from changes.
		public Action OnOffsetsChanged;

		public ApertureShape ApertureShape
		{
			get => m_apertureShape;
			set
			{
				if ( m_apertureShape != value )
				{
					m_apertureShape = value;
					OnOffsetsChanged?.Invoke();
				}
			}
		}

		public bool Apply
		{
			get => m_apply;
			set => m_apply = value;
		}

		public bool ApplyOnBloomSource
		{
			get => m_applyOnBloomSource;
			set => m_applyOnBloomSource = value;
		}

		public float SampleRadius
		{
			get => m_sampleRadius;
			set
			{
				if ( m_sampleRadius != value )
				{
					m_sampleRadius = value;
					OnOffsetsChanged?.Invoke();
				}
			}
		}

		public float OffsetRotation
		{
			get => m_offsetRotation;
			set
			{
				if ( m_offsetRotation != value )
				{
					m_offsetRotation = value;
					OnOffsetsChanged?.Invoke();
				}
			}
		}

		public Vector4 CameraProperties
		{
			get => new Vector4( Aperture, FocalLength, FocalDistance, MaxCoCDiameter );
			set
			{
				Aperture = value.x;
				FocalLength = value.y;
				FocalDistance = value.z;
				MaxCoCDiameter = value.w;
			}
		}

		public float Aperture
		{
			get => m_aperture;
			set => m_aperture = value;
		}

		public float FocalLength
		{
			get => m_focalLength;
			set => m_focalLength = value;
		}

		public float FocalDistance
		{
			get => m_focalDistance;
			set => m_focalDistance = value;
		}

		public float MaxCoCDiameter
		{
			get => m_maxCoCDiameter;
			set => m_maxCoCDiameter = value;
		}
	}

	[Serializable]
	public sealed class AmplifyBokeh : IAmplifyItem
	{
		private const int PerPassSampleCount = 8;

		[SerializeField] private AmplifyBokehSettings m_settings;
		public AmplifyBokehSettings Settings => m_settings;

		private List<AmplifyBokehData> m_bokehOffsets;

		// @diogo: The aspect the offsets were last baked for, taken off the target they filter so
		// each camera keeps a round bokeh at its own size.
		private float m_aspectRatio = 1f;

		public AmplifyBokeh( AmplifyBokehSettings settings )
		{
			m_settings = settings;
			m_settings.OnOffsetsChanged -= CreateBokehOffsets;
			m_settings.OnOffsetsChanged += CreateBokehOffsets;

			CreateBokehOffsets();
		}


		public void Cleanup()
		{
			if ( m_bokehOffsets != null )
			{
				for ( int i = 0; i < m_bokehOffsets.Count; i++ )
				{
					m_bokehOffsets[ i ].Destroy();
				}
				m_bokehOffsets = null;
			}
		}

		void CreateBokehOffsets()
		{
			Utils.DebugModeLog( "AmplifyBokeh.CreateBokehOffsets()" );

			CreateBokehOffsets( m_settings.ApertureShape );
		}

		void CreateBokehOffsets( ApertureShape shape )
		{
			m_bokehOffsets = ( m_bokehOffsets != null ) ? m_bokehOffsets : new List<AmplifyBokehData>();
			m_bokehOffsets.Clear();
			switch ( shape )
			{
				case ApertureShape.Square:
				{
					m_bokehOffsets.Add( new AmplifyBokehData( CalculateBokehSamples( PerPassSampleCount, m_settings.OffsetRotation ) ) );
					m_bokehOffsets.Add( new AmplifyBokehData( CalculateBokehSamples( PerPassSampleCount, m_settings.OffsetRotation + 90 ) ) );
				}
				break;
				case ApertureShape.Hexagon:
				{

					m_bokehOffsets.Add( new AmplifyBokehData( CalculateBokehSamples( PerPassSampleCount, m_settings.OffsetRotation ) ) );
					m_bokehOffsets.Add( new AmplifyBokehData( CalculateBokehSamples( PerPassSampleCount, m_settings.OffsetRotation - 75 ) ) );
					m_bokehOffsets.Add( new AmplifyBokehData( CalculateBokehSamples( PerPassSampleCount, m_settings.OffsetRotation + 75 ) ) );
				}
				break;
				case ApertureShape.Octagon:
				{
					m_bokehOffsets.Add( new AmplifyBokehData( CalculateBokehSamples( PerPassSampleCount, m_settings.OffsetRotation ) ) );
					m_bokehOffsets.Add( new AmplifyBokehData( CalculateBokehSamples( PerPassSampleCount, m_settings.OffsetRotation + 65 ) ) );
					m_bokehOffsets.Add( new AmplifyBokehData( CalculateBokehSamples( PerPassSampleCount, m_settings.OffsetRotation + 90 ) ) );
					m_bokehOffsets.Add( new AmplifyBokehData( CalculateBokehSamples( PerPassSampleCount, m_settings.OffsetRotation + 115 ) ) );

				}
				break;
			}
		}

		Vector4[] CalculateBokehSamples( int sampleCount, float angle )
		{
			Vector4[] bokehSamples = new Vector4[ sampleCount ];
			float angleRad = Mathf.Deg2Rad * angle;
			Vector4 samplePoint = new Vector4( m_settings.SampleRadius * Mathf.Cos( angleRad ), m_settings.SampleRadius * Mathf.Sin( angleRad ) );
			samplePoint.x /= m_aspectRatio;
			for ( int i = 0; i < sampleCount; i++ )
			{
				float sampleInterp = ( float ) i / ( ( float ) sampleCount - 1.0f );
				bokehSamples[ i ] = Vector4.Lerp( -samplePoint, samplePoint, sampleInterp );
			}
			return bokehSamples;
		}

		public void ApplyBokehFilter( CommandBuffer cmd, int source, int sourceWidth, int sourceHeight, Material material )
		{
			// @diogo: A resize leaves the offsets squashed for the old aspect until they are rebuilt.
			float aspectRatio = ( float )sourceWidth / ( float )sourceHeight;
			if ( aspectRatio != m_aspectRatio )
			{
				m_aspectRatio = aspectRatio;
				CreateBokehOffsets();
			}

			// ALLOCATE RENDER TEXTURES
			for ( int i = 0; i < m_bokehOffsets.Count; i++ )
			{
				m_bokehOffsets[ i ].BokehRenderTexture = Utils.GetTempRenderTarget( cmd, sourceWidth, sourceHeight );
			}

			// SET CAMERA PARAMS AND APPLY EACH ROTATIONAL WEIGHTS
			cmd.SetGlobalVector( Utils.BokehParamsId, m_settings.CameraProperties );

			for ( int bId = 0; bId < m_bokehOffsets.Count; bId++ )
			{
				for ( int i = 0; i < PerPassSampleCount; i++ )
				{
					cmd.SetGlobalVector( Utils.AnamorphicGlareWeightsStr[ i ], m_bokehOffsets[ bId ].Offsets[ i ] );
				}
				cmd.Blit( source, m_bokehOffsets[ bId ].BokehRenderTexture, material, ( int ) BloomPasses.BokehWeightedBlur );
			}

			for ( int bId = 0; bId < m_bokehOffsets.Count - 1; bId++ )
			{
				cmd.SetGlobalTexture( Utils.AnamorphicRTS[ bId ], m_bokehOffsets[ bId ].BokehRenderTexture );

			}

			// FINAL COMPOSITION
			cmd.Blit( m_bokehOffsets[ m_bokehOffsets.Count - 1 ].BokehRenderTexture, source, material, ( int ) BloomPasses.BokehComposition2S + ( m_bokehOffsets.Count - 2 ) );

			//RELEASE RENDER TEXTURES
			for ( int i = 0; i < m_bokehOffsets.Count; i++ )
			{
				Utils.ReleaseTempRenderTarget( cmd, m_bokehOffsets[ i ].BokehRenderTexture );
				m_bokehOffsets[ i ].BokehRenderTexture = -1;
			}
		}
	}
}
