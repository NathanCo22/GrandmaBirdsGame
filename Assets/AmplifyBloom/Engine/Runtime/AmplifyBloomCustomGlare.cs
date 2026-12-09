// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using System;
using UnityEngine;

namespace AmplifyBloom
{
	// @diogo: Custom Lens Glare definition, shared by every instance pointing at it. The star
	// lines are built on load and on edit so that nothing is allocated while rendering.
	[CreateAssetMenu( fileName = "New Custom Lens Glare", menuName = "Amplify Bloom/Custom Lens Glare" )]
	public class AmplifyBloomCustomGlare : ScriptableObject
	{
		[SerializeField] private float m_starInclination = 0f;
		[SerializeField] private float m_chromaticAberration = 0.5f;
		[SerializeField] private int m_starlinesCount = 2;
		[SerializeField] private int m_passCount = AmplifyGlare.MaxPasses;
		[SerializeField] private float m_sampleLength = 1f;
		[SerializeField] private float m_attenuation = 0.85f;
		[SerializeField] private float m_cameraRotInfluence = 0.5f;
		[SerializeField] private float m_customIncrement = 90f;
		[SerializeField] private float m_longAttenuation = 0f;

		[NonSerialized] private GlareDefData m_glareDef;
		[NonSerialized] private int m_revision;

		// @diogo: Star angle initial offset, in degrees.
		public float StarInclination
		{
			get => m_starInclination;
			set
			{
				m_starInclination = value;
				Build();
			}
		}

		public float ChromaticAberration
		{
			get => m_chromaticAberration;
			set
			{
				m_chromaticAberration = Mathf.Clamp01( value );
				Build();
			}
		}

		public int StarlinesCount
		{
			get => m_starlinesCount;
			set
			{
				m_starlinesCount = Mathf.Clamp( value, 1, AmplifyGlare.MaxStarLines );
				Build();
			}
		}

		public int PassCount
		{
			get => m_passCount;
			set
			{
				m_passCount = Mathf.Clamp( value, 1, AmplifyGlare.MaxPasses );
				Build();
			}
		}

		public float SampleLength
		{
			get => m_sampleLength;
			set
			{
				m_sampleLength = Mathf.Max( 0f, value );
				Build();
			}
		}

		public float Attenuation
		{
			get => m_attenuation;
			set
			{
				m_attenuation = Mathf.Clamp01( value );
				Build();
			}
		}

		public float CameraRotInfluence
		{
			get => m_cameraRotInfluence;
			set
			{
				m_cameraRotInfluence = Mathf.Clamp01( value );
				Build();
			}
		}

		// @diogo: Angle between rays, in degrees. Zero or less spreads them evenly over 180 degrees.
		public float CustomIncrement
		{
			get => m_customIncrement;
			set
			{
				m_customIncrement = value;
				Build();
			}
		}

		// @diogo: Second attenuation, applied to every other ray. Zero leaves every ray on Attenuation.
		public float LongAttenuation
		{
			get => m_longAttenuation;
			set
			{
				m_longAttenuation = Mathf.Clamp01( value );
				Build();
			}
		}

		public GlareDefData GlareDef
		{
			get
			{
				if ( m_glareDef == null )
				{
					Build();
				}
				return m_glareDef;
			}
		}

		// @diogo: Bumped on every rebuild. AmplifyGlare watches it to know when to drop its cache,
		// since the definition is rebuilt in place and a reference check would miss it.
		public int Revision => m_revision;

		private void OnEnable()
		{
			Build();
		}

		private void OnValidate()
		{
			Build();
		}

		private void Build()
		{
			// @diogo: Both counts index fixed size caches in AmplifyGlare, going over the limit
			// would walk off the end of them.
			m_starlinesCount = Mathf.Clamp( m_starlinesCount, 1, AmplifyGlare.MaxStarLines );
			m_passCount = Mathf.Clamp( m_passCount, 1, AmplifyGlare.MaxPasses );
			m_chromaticAberration = Mathf.Clamp01( m_chromaticAberration );
			m_sampleLength = Mathf.Max( 0f, m_sampleLength );
			m_attenuation = Mathf.Clamp01( m_attenuation );
			m_cameraRotInfluence = Mathf.Clamp01( m_cameraRotInfluence );
			m_longAttenuation = Mathf.Clamp01( m_longAttenuation );

			m_glareDef = new GlareDefData( StarLibType.Cross, m_starInclination * Mathf.Deg2Rad, m_chromaticAberration );

			// @diogo: The constructor lays the star lines out in one go, the property setters would
			// rebuild the array once per assignment.
			m_glareDef.CustomStarData = new StarDefData(
				StarLibType.Cross,
				name,
				m_starlinesCount,
				m_passCount,
				m_sampleLength,
				m_attenuation,
				0f,
				m_cameraRotInfluence,
				m_longAttenuation,
				m_customIncrement );

			m_revision++;
		}
	}
}
