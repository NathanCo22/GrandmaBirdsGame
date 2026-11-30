using UnityEngine;

namespace Yousset
{
	/// <summary>
	/// Controls animation parameters for the bird based on its current flight state, 
	/// movement input, and grounded conditions.
	/// Handles transitions between flap, glide, land, and idle states dynamically.
	/// </summary>
	[RequireComponent(typeof(Animator))]
	public class BirdAnimationController : MonoBehaviour
	{
		[Header("References")]
		[Tooltip("Reference to the BirdController that provides movement and state data.")]
		public BirdController birdController;

		[Tooltip("Animator component that drives bird animations. Automatically assigned if left null.")]
		public Animator animator;

		[Header("Settings")]
		[Tooltip("Movement input magnitude threshold for triggering flapping while walking on the ground.")]
		public float groundMoveFlapThreshold = 0.2f;

		[Tooltip("Velocity magnitude threshold in-air for triggering flapping.")]
		public float inAirFlapSpeedThreshold = 2.0f;

		[Tooltip("Minimum vertical input magnitude considered as directional (gliding) movement.")]
		public float verticalInputDirectionalThreshold = 0.5f;

		[Tooltip("Horizontal-to-vertical input ratio used to differentiate flapping from gliding.")]
		public float horizonalityForFlap = 0.7f;

		[Tooltip("Speed of smoothing animation parameter transitions.")]
		public float blendSmooth = 8f;

		// Animator parameter names (must exist in Animator Controller)
		private const string paramFlap = "Flap";
		private const string paramGlide = "Gliding";
		private const string paramLand = "Landing";
		private const string paramIdle = "Idle";
		private const string paramGrounded = "Grounded";

		// Cached animation states
		private bool setFlap;
		private bool setGlide;
		private bool setLand;
		private bool setIdle;
		private bool setGrounded;

		/// <summary>
		/// Ensures animator and bird controller references are assigned and ready.
		/// </summary>
		void Start()
		{
			if (animator == null) animator = GetComponent<Animator>();
			if (birdController == null) birdController = GetComponent<BirdController>();

			if (animator == null)
				Debug.LogWarning("BirdAnimationController: Animator missing.");
			if (birdController == null)
				Debug.LogWarning("BirdAnimationController: BirdController missing.");
		}

		/// <summary>
		/// Continuously updates the bird’s animation state based on movement, flight, and ground conditions.
		/// </summary>
		void Update()
		{
			if (birdController == null || animator == null) return;

			// Retrieve state data from BirdController
			bool grounded = birdController.isGrounded;
			bool flying = birdController.isFlying;
			bool landing = birdController.isLanding;
			Vector3 moveInput = birdController.MovementInput;
			float inputMag = moveInput.magnitude;
			float speed = birdController.CurrentSpeed;

			// Initialize state flags
			bool wantFlap = false;
			bool wantGlide = false;
			bool wantLand = false;
			bool isIdle = moveInput.magnitude < 0.01f;
			bool isGrounded = grounded;

			// Landing takes priority
			if (landing)
			{
				wantLand = true;
			}
			else if (grounded)
			{
				// On ground: flap if moving above threshold
				wantFlap = inputMag > groundMoveFlapThreshold;
			}
			else if (flying)
			{
				// In-air behavior
				float verticalComponent = Mathf.Abs(moveInput.y);
				Vector3 horizontalInput = new Vector3(moveInput.x, 0f, moveInput.z);
				float horizontalMag = horizontalInput.magnitude;
				float horizRatio = (horizontalMag + 0.0001f) / (horizontalMag + verticalComponent + 0.0001f);

				// Determine glide or flap state
				wantGlide = birdController.isGliding;
				wantFlap = !wantGlide && speed > inAirFlapSpeedThreshold;
			}

			// Apply animation parameters
			SetAnimatorState(wantFlap, wantGlide, wantLand, isIdle, isGrounded);
		}

		/// <summary>
		/// Updates animator boolean parameters to reflect the bird’s state.
		/// </summary>
		/// <param name="flap">True if the bird should play the flapping animation.</param>
		/// <param name="glide">True if the bird should play the gliding animation.</param>
		/// <param name="land">True if the bird should play the landing animation.</param>
		/// <param name="idle">True if the bird should play the idle animation.</param>
		/// <param name="grounded">True if the bird is on the ground.</param>
		void SetAnimatorState(bool flap, bool glide, bool land, bool idle, bool grounded)
		{
			// Skip if no state changed
			if (setFlap == flap && setGlide == glide && setLand == land && setIdle == idle && setGrounded == grounded)
				return;

			// Update cached states
			setFlap = flap;
			setGlide = glide;
			setLand = land;
			setIdle = idle;
			setGrounded = grounded;

			// Apply to animator
			animator.SetBool(paramFlap, setFlap);
			animator.SetBool(paramGlide, setGlide);
		//	animator.SetBool(paramLand, setLand);
			animator.SetBool(paramIdle, setIdle);
			animator.SetBool(paramGrounded, setGrounded);
		}
	}
}