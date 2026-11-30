using UnityEngine;

namespace Yousset
{
	/// <summary>
	/// Handles all sound effects for the bird, including air flow and flap sounds.
	/// Automatically adjusts pitch and volume based on the bird’s speed,
	/// flying or gliding state, and underwater conditions.
	/// </summary>
	[RequireComponent(typeof(AudioSource))]
	public class SoundManager : MonoBehaviour
	{
		[Header("References")]
		[Tooltip("Reference to the BirdController controlling movement and flight states.")]
		public BirdController bird;

		[Header("Audio Clips")]
		[Tooltip("Looping air or wind sound played while flying or gliding.")]
		public AudioClip airLoopClip;

		[Tooltip("Looping flap sound played when flying (not gliding).")]
		public AudioClip flapClip;

		[Header("Air Sound Settings")]
		[Tooltip("Base volume for the air sound when flying starts.")]
		[Range(0f, 1f)] public float baseVolume = 0.2f;

		[Tooltip("Additional volume boost applied while gliding.")]
		[Range(0f, 1f)] public float glideVolumeBoost = 0.5f;

		[Tooltip("Maximum pitch allowed for the air sound based on speed.")]
		[Range(0.5f, 3f)] public float maxPitch = 1.8f;

		[Tooltip("Minimum pitch allowed for the air sound based on speed.")]
		[Range(0.1f, 2f)] public float minPitch = 0.7f;

		[Header("Speed Influence")]
		[Tooltip("Multiplier that increases air sound volume with speed.")]
		public float speedVolumeMultiplier = 0.02f;

		[Tooltip("Multiplier that increases air sound pitch with speed.")]
		public float speedPitchMultiplier = 0.03f;

		[Header("Flap Settings")]
		[Tooltip("Volume level for the flap sound.")]
		[Range(0f, 1f)] public float flapVolume = 0.8f;

		private AudioSource airSource;
		private AudioSource flapSource;

		/// <summary>
		/// Initializes audio sources and ensures a BirdController reference is available.
		/// </summary>
		void Start()
		{
			// --- Air source ---
			airSource = gameObject.AddComponent<AudioSource>();
			airSource.clip = airLoopClip;
			airSource.loop = true;
			airSource.playOnAwake = false;

			// --- Flap source ---
			flapSource = gameObject.AddComponent<AudioSource>();
			flapSource.clip = flapClip;
			flapSource.loop = true;
			flapSource.playOnAwake = false;
			flapSource.volume = flapVolume;

			if (bird == null)
				bird = FindObjectOfType<BirdController>();
		}

		/// <summary>
		/// Updates sound states every frame based on the bird’s current movement and environment.
		/// </summary>
		void Update()
		{
			if (bird == null) return;

			// Reduce sound underwater
			if (bird.isUnderwater)
			{
				airSource.volume = Mathf.Lerp(airSource.volume, 0.1f, Time.deltaTime * 2f);
				return; // Skip air sound logic
			}

			HandleAirSound();
			HandleFlapSound();
		}

		/// <summary>
		/// Controls the looping air sound volume and pitch based on flight speed and state.
		/// </summary>
		void HandleAirSound()
		{
			bool shouldPlay = bird.isFlying || bird.isGliding;

			if (shouldPlay && !airSource.isPlaying)
				airSource.Play();
			else if (!shouldPlay && airSource.isPlaying)
				airSource.Stop();

			if (shouldPlay)
			{
				float targetVolume = baseVolume + bird.CurrentSpeed * speedVolumeMultiplier;
				float targetPitch = minPitch + bird.CurrentSpeed * speedPitchMultiplier;

				if (bird.isGliding)
				{
					targetVolume += glideVolumeBoost;
					targetPitch += 0.3f;
				}

				airSource.volume = Mathf.Lerp(airSource.volume, targetVolume, Time.deltaTime * 3f);
				airSource.pitch = Mathf.Lerp(airSource.pitch, Mathf.Clamp(targetPitch, minPitch, maxPitch), Time.deltaTime * 3f);
			}
		}

		/// <summary>
		/// Controls the looping flap sound, playing it only during active flying (not gliding).
		/// </summary>
		void HandleFlapSound()
		{
			bool shouldFlap = bird.isFlying && !bird.isGliding;

			if (shouldFlap && !flapSource.isPlaying)
			{
				flapSource.Play();
			}
			else if (!shouldFlap && flapSource.isPlaying)
			{
				flapSource.Stop();
			}
		}
	}
}