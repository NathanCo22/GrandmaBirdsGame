using UnityEngine;

namespace Yousset
{
	[CreateAssetMenu(fileName = "DynamicFlightSettings", menuName = "Yousset Tools/Dynamic Flight Settings")]
	public class DynamicFlightSettings : ScriptableObject
	{
		[Header("Controller - Movement")]
		public float walkSpeed = 3f;
		public float flySpeed = 8f;
		public float maxFlySpeed = 20f;
		public float flyAccelerationRate = 1.5f;
		public float smoothAcceleration = 6f;
		public float smoothDeceleration = 5f;
		public float gravityMultiplier = 2f;
		public float turnSpeed = 4f;

		[Header("Controller - Jump")]
		public float jumpLiftForce = 6f;
		public float jumpHoldForce = 2f;
		public float jumpHoldTime = 0.35f;

		[Header("Controller - Detection")]
		public float groundCheckDistance = 0.7f;
		public float raySpread = 0.4f;
		// groundLayer cannot be stored as LayerMask easily for UI; user can set it on component.

		[Header("Controller - Hover")]
		public float hoverAmplitude = 0.25f;
		public float hoverFrequency = 0.7f;
		public float hoverSmoothness = 2f;

		[Header("Controller - Camera Tilt")]
		public float cameraTiltIntensity = 30f;
		public float cameraTiltSmoothness = 4f;
		public float maxTiltSpeed = 6f;

		[Header("Camera - Follow")]
		public Vector3 cameraOffset = new Vector3(0f, 2f, -6f);
		public float followDistance = 6f; // kept for compatibility
		public float followHeight = 2f;   // kept for compatibility
		public float followSmoothness = 5f;

		[Header("Camera - Rotation")]
		public float cameraSensitivity = 120f;
		public float rotationSmooth = 10f;
		public float positionSmooth = 8f;
		public float pitchMin = -30f;
		public float pitchMax = 60f;
		public float targetLookHeight = 1.5f;

		[Header("Effects - Roll/Pitch/FOV")]
		public float maxRollAngle = 20f;
		public float rollSmoothness = 3f;
		public float pitchSensitivity = 0.15f;
		public float pitchSmoothness = 3f;
		public float baseFOV = 60f;
		public float flyFOV = 85f;
		public float fovSpeedInfluence = 0.4f;
		public float fovSmoothness = 5f;
		public float maxFOV = 80f;

		[Header("Effects - Bobbing / Idle")]
		public float bobFrequency = 1.5f;
		public float bobAmplitude = 0.15f;

		[Header("Effects - Particles")]
		public bool enableAirFlowParticles = true;

		[Header("Audio")]
		[Range(0f, 1f)] public float baseAirVolume = 0.3f;
		[Range(0f, 1f)] public float glideBoost = 0.4f;
		[Range(0f, 1f)] public float flapVolume = 0.8f;
	}
}