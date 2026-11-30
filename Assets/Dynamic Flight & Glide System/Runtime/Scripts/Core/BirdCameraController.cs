using UnityEngine;

namespace Yousset
{
	/// <summary>
	/// Controls a third-person camera that smoothly follows and orbits around a bird or any target.
	/// Handles rotation via mouse input, smooth position updates, and adjustable camera offsets.
	/// </summary>
	public class BirdCameraController : MonoBehaviour
	{
		[Header("Target")]
		[Tooltip("The transform the camera will follow and orbit around.")]
		public Transform target;

		[Header("Camera Settings")]
		[Tooltip("Distance from the target.")]
		public float distance = 6f;

		[Tooltip("Vertical height offset of the camera relative to the target.")]
		public float height = 2f;

		[Tooltip("Mouse sensitivity for camera rotation.")]
		public float sensitivity = 120f;

		[Tooltip("Smoothness factor for camera rotation interpolation.")]
		public float rotationSmooth = 10f;

		[Tooltip("Smoothness factor for camera position interpolation.")]
		public float positionSmooth = 8f;

		[Tooltip("Minimum and maximum vertical rotation angles (pitch).")]
		public Vector2 pitchLimits = new Vector2(-30f, 60f);

		[Header("Follow Offset")]
		[Tooltip("Vertical offset of the camera's focus point relative to the target.")]
		public float targetLookHeight = 1.5f;

		private float rotX;
		private float rotY;
		private Vector3 currentVelocity;
		private Quaternion targetRotation;

		/// <summary>
		/// Initializes camera rotation and locks the cursor for better control.
		/// </summary>
		void Start()
		{
			if (target == null)
			{
				Debug.LogWarning("Camera target not assigned!");
				enabled = false;
				return;
			}

			Cursor.lockState = CursorLockMode.Locked;
			Cursor.visible = false;

			Vector3 angles = transform.eulerAngles;
			rotX = angles.y;
			rotY = angles.x;
		}

		/// <summary>
		/// Performs smooth camera follow and rotation updates each frame.
		/// </summary>
		void LateUpdate()
		{
			if (!target) return;

			// --- Input rotation ---
			float mouseX = BirdController.instance.lookInput.x;
			float mouseY = BirdController.instance.lookInput.y;

			rotX += mouseX * sensitivity * Time.deltaTime;
			rotY -= mouseY * sensitivity * Time.deltaTime;
			rotY = Mathf.Clamp(rotY, pitchLimits.x, pitchLimits.y);

			// --- Smooth camera rotation ---
			targetRotation = Quaternion.Euler(rotY, rotX, 0);
			transform.rotation = Quaternion.Slerp(transform.rotation, targetRotation, rotationSmooth * Time.deltaTime);

			// --- Compute desired position ---
			Vector3 targetCenter = target.position + Vector3.up * targetLookHeight;
			Vector3 desiredPosition = targetCenter - transform.forward * distance + Vector3.up * (height - targetLookHeight);

			// --- Smooth follow (position only) ---
			transform.position = Vector3.SmoothDamp(transform.position, desiredPosition, ref currentVelocity, 2.5f / positionSmooth);
		}
	}
}