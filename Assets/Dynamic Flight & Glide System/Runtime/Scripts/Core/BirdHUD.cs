using UnityEngine;
using UnityEngine.UI;

namespace Yousset
{
	/// <summary>
	/// Displays real-time flight data such as speed, altitude, and state for the bird controller.
	/// Updates the on-screen HUD based on the bird's current movement and position.
	/// </summary>
	public class BirdHUD : MonoBehaviour
	{
		[Header("References")]
		[Tooltip("Reference to the active BirdController in the scene.")]
		public BirdController bird;

		[Header("UI Texts")]
		[Tooltip("Text element displaying the bird's current speed.")]
		public Text speedText;

		[Tooltip("Text element displaying the bird's altitude (Y position).")]
		public Text altitudeText;

		[Tooltip("Text element displaying the bird's current state (e.g., Flying, Grounded).")]
		public Text stateText;

		[Tooltip("Text element displaying the distance to the ground below the bird.")]
		public Text groundDistanceText;

		[Header("Ray Settings")]
		[Tooltip("Maximum raycast distance for detecting ground below the bird.")]
		public float maxRayDistance = 100f;

		[Tooltip("Layer mask used to detect valid ground surfaces.")]
		public LayerMask groundLayer;

		private float groundDistance;

		/// <summary>
		/// Updates the HUD and ground distance each frame.
		/// </summary>
		private void Update()
		{
			if (bird == null) return;

			UpdateGroundDistance();
			UpdateHUD();
		}

		/// <summary>
		/// Calculates the distance between the bird and the ground using a downward raycast.
		/// </summary>
		private void UpdateGroundDistance()
		{
			Ray ray = new Ray(bird.transform.position, Vector3.down);
			if (Physics.Raycast(ray, out RaycastHit hit, maxRayDistance, groundLayer))
				groundDistance = hit.distance;
			else
				groundDistance = maxRayDistance;
		}

		/// <summary>
		/// Updates all on-screen HUD text elements with current bird data.
		/// </summary>
		private void UpdateHUD()
		{
			// --- Speed ---
			float speed = bird.CurrentSpeed;
			speedText.text = $"Speed: {speed:0.0} m/s";

			// --- Altitude ---
			altitudeText.text = $"Altitude: {bird.transform.position.y:0.0} m";

			// --- Ground Distance ---
			groundDistanceText.text = $"Ground Dist: {groundDistance:0.0} m";

			// --- State ---
			string state = bird.isFlying ? "Flying"
						 : bird.isJumping ? "Jumping"
						 : bird.isGrounded ? "Grounded"
						 : "Falling";

			stateText.text = $"State: {state}";
		}
	}
}