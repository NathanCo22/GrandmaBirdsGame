using UnityEngine;

namespace Yousset
{
	/// <summary>
	/// Handles all visual camera effects and dynamics that occur during bird flight,
	/// including smooth following, roll and pitch adjustments, FOV variation, and idle bobbing.
	/// </summary>
	public class BirdFlightEffects : MonoBehaviour
	{
		#region References

		[Header("References")]
		[Tooltip("The bird transform to follow (main body or controller).")]
		public Transform birdTarget;

		private Rigidbody birdRigidbody;

		#endregion

		#region Follow Settings

		[Header("Position Follow")]
		[Tooltip("Camera offset relative to the bird target.")]
		public Vector3 offset = new Vector3(0f, 2f, -6f);

		[Tooltip("How smoothly the camera follows the target position.")]
		public float followSmoothness = 5f;

		#endregion

		#region Roll Settings

		[Header("Camera Roll Effects")]
		[Tooltip("Maximum roll angle applied when turning.")]
		public float maxRollAngle = 20f;

		[Tooltip("How quickly the camera rolls to match direction changes.")]
		public float rollSmoothness = 3f;

		#endregion

		#region Pitch Settings

		[Header("Pitch Effects")]
		[Tooltip("Sensitivity of pitch tilt based on vertical velocity.")]
		public float pitchSensitivity = 0.15f;

		[Tooltip("How smoothly the pitch transitions.")]
		public float pitchSmoothness = 3f;

		#endregion

		#region FOV Settings

		[Header("FOV Effects")]
		[Tooltip("Default camera field of view.")]
		public float baseFOV = 60f;

		[Tooltip("FOV when flying fast.")]
		public float flyFOV = 85f;

		[Tooltip("Influence of velocity on FOV change.")]
		public float fovSpeedInfluence = 0.4f;

		[Tooltip("Smoothness of FOV transitions.")]
		public float fovSmoothness = 5f;

		[Tooltip("Maximum allowed field of view.")]
		public float maxFOV = 80f;

		#endregion

		#region Particles

		[Header("Particle Effects")]
		[Tooltip("Particle effect played while flying to simulate airflow.")]
		public ParticleSystem airFlow;

		#endregion

		#region Bobbing

		[Header("Flight Bobbing (Optional Idle Motion)")]
		[Tooltip("Frequency of the idle bob motion when stationary.")]
		public float bobFrequency = 1.5f;

		[Tooltip("Amplitude of the idle bob motion when stationary.")]
		public float bobAmplitude = 0.15f;

		#endregion

		public Camera cam;
		private float currentRoll;
		private float currentPitch;
		private float fovTarget;
		private Vector3 bobOffset;

		private BirdController birdController;

		private void Start()
		{
			if (cam == null)
			cam = Camera.main;

			if (birdTarget == null)
			{
				Debug.LogWarning("BirdFlightEffects: Bird target not assigned!");
				enabled = false;
				return;
			}

			birdRigidbody = birdTarget.GetComponent<Rigidbody>();
			birdController = birdTarget.GetComponent<BirdController>();

			fovTarget = baseFOV;
			cam.fieldOfView = baseFOV;
		}

		private void LateUpdate()
		{
			if (birdTarget == null || birdRigidbody == null) return;

			UpdateCameraFollow();
			ApplyRollEffect();
			ApplyPitchEffect();
			AdjustFOV();
			ApplyIdleBobbing();
			HandleAirFlowParticles();
			ApplyFinalRotation();
		}

		/// <summary>
		/// Smoothly follows the bird with offset and optional bobbing.
		/// </summary>
		private void UpdateCameraFollow()
		{
			Vector3 targetPos = birdTarget.position + birdTarget.TransformDirection(offset) + bobOffset;
			transform.position = Vector3.Lerp(transform.position, targetPos, Time.deltaTime * followSmoothness);
		}

		/// <summary>
		/// Applies smooth roll effect when the bird turns left or right.
		/// </summary>
		private void ApplyRollEffect()
		{
			float horizontalVel = Vector3.Dot(birdTarget.right, birdRigidbody.linearVelocity.normalized);
			float targetRoll = -horizontalVel * maxRollAngle;
			currentRoll = Mathf.Lerp(currentRoll, targetRoll, Time.deltaTime * rollSmoothness);
		}

		/// <summary>
		/// Applies smooth pitch tilt based on vertical velocity.
		/// </summary>
		private void ApplyPitchEffect()
		{
			float verticalVel = Vector3.Dot(Vector3.up, birdRigidbody.linearVelocity.normalized);
			float targetPitch = -verticalVel * pitchSensitivity * 100f;
			currentPitch = Mathf.Lerp(currentPitch, targetPitch, Time.deltaTime * pitchSmoothness);
		}

		/// <summary>
		/// Adjusts field of view dynamically based on flight speed.
		/// </summary>
		private void AdjustFOV()
		{
			float speed = birdRigidbody.linearVelocity.magnitude;
			if (birdController != null)
			{
				fovTarget = Mathf.Lerp(baseFOV,
					(birdController.isFlying ? flyFOV : baseFOV) * fovSpeedInfluence, 0.5f);
			}

			fovTarget = Mathf.Clamp(fovTarget, baseFOV, maxFOV);
			cam.fieldOfView = Mathf.Lerp(cam.fieldOfView, fovTarget, Time.deltaTime * fovSmoothness);
		}

		/// <summary>
		/// Adds subtle idle motion when the bird is nearly stationary.
		/// </summary>
		private void ApplyIdleBobbing()
		{
			float speed = birdRigidbody.linearVelocity.magnitude;
			if (speed < 2f)
				bobOffset = Vector3.up * Mathf.Sin(Time.time * bobFrequency) * bobAmplitude;
			else
				bobOffset = Vector3.Lerp(bobOffset, Vector3.zero, Time.deltaTime * 2f);
		}

		/// <summary>
		/// Manages airflow particle effects during flight.
		/// </summary>
		private void HandleAirFlowParticles()
		{
			if (birdController == null || airFlow == null) return;

			if (birdController.isFlying && birdController.MovementInput.magnitude > 0.01f)
			{
				if (!airFlow.isPlaying)
					airFlow.Play();
			}
			else if (airFlow.isPlaying)
			{
				airFlow.Stop();
			}
		}

		/// <summary>
		/// Combines roll, pitch, and yaw into a smooth final camera rotation.
		/// </summary>
		private void ApplyFinalRotation()
		{
			Quaternion targetRot = Quaternion.Euler(currentPitch, birdTarget.eulerAngles.y, currentRoll);
			transform.rotation = Quaternion.Slerp(transform.rotation, targetRot, Time.deltaTime * rollSmoothness);
		}
	}
}