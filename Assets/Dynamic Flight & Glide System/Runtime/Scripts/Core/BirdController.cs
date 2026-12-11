using UnityEngine;
using System.Collections;
using UnityEngine.InputSystem;

namespace Yousset
{
	/// <summary>
	/// Handles full bird movement mechanics including walking, jumping, flying, hovering, tilting, and underwater behavior.
	/// Designed for both grounded and aerial control using camera-relative input.
	/// </summary>
	[RequireComponent(typeof(Rigidbody))]
	public class BirdController : MonoBehaviour
	{
		public static BirdController instance;

		[Header("Movement Settings")]
		[Tooltip("Walking speed while the bird is grounded.")]
		public float walkSpeed = 3f;

		[Tooltip("Base flight speed when bird starts flying.")]
		public float flySpeed = 8f;

		[Tooltip("Multiplier applied to gravity while walking or falling.")]
		public float gravityMultiplier = 2f;

		[Tooltip("Rotation speed when turning the bird.")]
		public float turnSpeed = 4f;

		[Tooltip("Acceleration smoothing when starting movement.")]
		public float smoothAcceleration = 6f;

		[Tooltip("Deceleration smoothing when stopping movement.")]
		public float smoothDeceleration = 5f;

		[Header("Jump Settings")]
		[Tooltip("Initial upward force applied when starting a jump.")]
		public float jumpLiftForce = 6f;

		[Tooltip("Additional upward force applied while holding jump input.")]
		public float jumpHoldForce = 2f;

		[Tooltip("Duration that jump hold force is applied for.")]
		public float jumpHoldTime = 0.35f;

		[Header("Detection Settings")]
		[Tooltip("Distance below the bird to check for ground detection.")]
		public float groundCheckDistance = 0.7f;

		[Tooltip("Layers considered as ground for landing and jumping.")]
		public LayerMask groundLayer;

		[Tooltip("Spread distance for multi-ray ground detection.")]
		public float raySpread = 0.4f;

		[Header("Idle Flight Settings")]
		[Tooltip("Vertical amplitude of hover motion while idle in air.")]
		public float hoverAmplitude = 0.25f;

		[Tooltip("Frequency of idle hover oscillation.")]
		public float hoverFrequency = 0.7f;

		[Tooltip("Smoothness of hover position adjustment.")]
		public float hoverSmoothness = 2f;

		[Header("Dynamic Flight Speed Settings")]
		[Tooltip("Maximum flying speed the bird can reach while flying.")]
		public float maxFlySpeed = 20f;

		[Tooltip("Rate at which flying speed accelerates toward maximum.")]
		public float flyAccelerationRate = 1.5f;

		private float currentFlySpeed;

		[Header("Camera Flip / Tilt Settings")]
		[Tooltip("How much the bird tilts sideways when turning (roll intensity).")]
		public float cameraTiltIntensity = 30f;

		[Tooltip("How smoothly the bird tilt follows camera rotation changes.")]
		public float cameraTiltSmoothness = 4f;

		[Tooltip("Maximum speed for tilt response to camera yaw changes.")]
		public float maxTiltSpeed = 6f;

		private Rigidbody rb;

		[Space(2)]
		[Header("[States]")]
		[Tooltip("True if the bird is currently touching the ground.")]
		public bool isGrounded;

		[Tooltip("True if the bird is currently in flight mode.")]
		public bool isFlying;

		[Tooltip("True if the bird is gliding (slow descent).")]
		public bool isGliding;

		[Tooltip("True if the bird is currently in the process of landing.")]
		public bool isLanding;

		private bool resetMoving;

		[Tooltip("True if the bird is currently underwater.")]
		public bool isUnderwater;

		/// <summary>
		/// Current movement input direction, normalized and camera-relative.
		/// </summary>
		public Vector3 MovementInput { get; private set; } = Vector3.zero;

		/// <summary>
		/// Current speed magnitude of the bird’s movement.
		/// </summary>
		public float CurrentSpeed => currentVelocity.magnitude;

		[Tooltip("True while the bird is performing a jump.")]
		public bool isJumping;

		private bool isRising;

		private float horizontal;
		private float vertical;
		private Vector3 currentVelocity = Vector3.zero;

		private bool movementlocked;
		private Coroutine stopMovementCoroutine;

		private float hoverOffset;
		private float baseY;

		// Camera-based tilt handling
		private float targetTilt = 0f;
		private float currentTilt = 0f;
		private float lastCamYaw = 0f;

		// New Input System
		private PlayerControls controls;
		private Vector2 moveInput;
		private bool jumpPressed;
		private bool ascendHeld;
		private bool descendHeld;
		[HideInInspector] public Vector2 lookInput;


		private void Awake()
		{
			instance = this;

			controls = new PlayerControls();

			controls.Move.Newaction.performed += ctx =>
			{
				moveInput = ctx.ReadValue<Vector2>();
			};

			controls.Move.Newaction.canceled += ctx =>
			{
				moveInput = Vector2.zero;
			};

			controls.Move.Ascend.performed += ctx => ascendHeld = true;
			controls.Move.Ascend.canceled += ctx => ascendHeld = false;

			controls.Move.Descend.performed += ctx => descendHeld = true;
			controls.Move.Descend.canceled += ctx => descendHeld = false;

			controls.Move.Look.performed += ctx =>
			{
				lookInput = ctx.ReadValue<Vector2>();
			};
			controls.Move.Look.canceled += ctx => lookInput = Vector2.zero;

			controls.Move.Jump.performed += ctx =>
			{
				jumpPressed = true;
			};
		}

		private void OnEnable() => controls.Enable();
		private void OnDisable() => controls.Disable();


        [Header("Flight Braking Settings")]
        [Tooltip("How quickly the bird loses speed when braking.")]
        public float brakingDeceleration = 8f;

        [Tooltip("Minimum speed the bird can reach when braking.")]
        public float minimumBrakeSpeed = 0f;

        private void Start()
		{
			rb = GetComponent<Rigidbody>();
			rb.useGravity = true;
			rb.linearDamping = 1f;
			hoverOffset = Random.Range(0f, Mathf.PI * 2f);

			if (Camera.main != null)
				lastCamYaw = Camera.main.transform.eulerAngles.y;
		}

		private void Update()
		{
			HandleInput();

			isGrounded = CheckGroundMultiRay();

			if (!isGrounded && !isFlying && !isRising)
				EnterFlightMode();

			if (isFlying && isGrounded && !isLanding && !isRising)
				StartCoroutine(LandSmoothly());

			if (resetMoving)
			{
				if (isLanding)
				{
					transform.rotation = Quaternion.Slerp(
						transform.rotation,
						Quaternion.Euler(Vector3.zero),
						7 * Time.deltaTime
					);
				}

				if (Quaternion.Angle(transform.rotation, Quaternion.Euler(Vector3.zero)) < 0.4f)
					resetMoving = false;
			}
		}

        private void FixedUpdate()
        {
            if (movementlocked)
            {
                currentVelocity = Vector3.zero;
                rb.linearVelocity = Vector3.zero;
                return;
            }

            if (isFlying)
                HandleFlying();
            else if (!isJumping)
                HandleWalking();
        }

        #region INPUTS

        /// <summary>
        /// Handles all the controller inputs.
        /// </summary>
        private void HandleInput()
		{
			horizontal = moveInput.x;
			vertical = moveInput.y;

			if (jumpPressed)
			{
				if (isGrounded && !isFlying)
					StartCoroutine(SmoothJumpRoutine());

				jumpPressed = false;
			}
		}

        #endregion

        public void StopMovement(float duration)
        {
            if (stopMovementCoroutine != null)
                StopCoroutine(stopMovementCoroutine);

            stopMovementCoroutine = StartCoroutine(StopMovementRoutine(duration));
        }

        private IEnumerator StopMovementRoutine(float duration)
        {
            movementlocked = true;

            currentVelocity = Vector3.zero;
            rb.linearVelocity = Vector3.zero;

            yield return new WaitForSeconds(duration);

            currentVelocity = Vector3.zero;
            rb.linearVelocity = Vector3.zero;

            baseY = transform.position.y;
            movementlocked = false;

            stopMovementCoroutine = null;
        }

		public void Respawn(Transform Destination)
		{
			transform.position = Destination.position;
			//yield return StopMovementRoutine(d);
		}

        #region Walking

        /// <summary>
        /// Handles ground-based walking movement using camera-relative input.
        /// </summary>
        private void HandleWalking()
		{
			Vector3 camForward = Camera.main.transform.forward;
			camForward.y = 0;
			camForward.Normalize();

			Vector3 camRight = Camera.main.transform.right;
			camRight.y = 0;
			camRight.Normalize();

			Vector3 move = (camForward * vertical + camRight * horizontal).normalized;
			Vector3 targetVelocity = move * walkSpeed;

			MovementInput = move;

			currentVelocity = Vector3.Lerp(currentVelocity, targetVelocity,
				Time.deltaTime * (move.sqrMagnitude > 0.1f ? smoothAcceleration : smoothDeceleration));

			rb.MovePosition(rb.position + currentVelocity * Time.deltaTime);

			if (move.sqrMagnitude > 0.1f)
			{
				Quaternion targetRotation = Quaternion.LookRotation(move);
				transform.rotation = Quaternion.Slerp(transform.rotation, targetRotation, turnSpeed * Time.deltaTime);
			}

			if (!isGrounded)
				rb.AddForce(Physics.gravity * gravityMultiplier, ForceMode.Acceleration);
		}

		#endregion

		#region Jump

		/// <summary>
		/// Smooth jump arc routine that lifts the bird and transitions to flight if still airborne.
		/// </summary>
		private IEnumerator SmoothJumpRoutine()
		{
			if (isRising) yield break;
			isRising = true;
			isJumping = true;
			rb.useGravity = false;

			rb.linearVelocity = new Vector3(rb.linearVelocity.x, 0f, rb.linearVelocity.z);
			rb.AddForce(Vector3.up * jumpLiftForce, ForceMode.VelocityChange);

			float timer = 0f;
			while (timer < jumpHoldTime)
			{
				rb.AddForce(Vector3.up * jumpHoldForce, ForceMode.Acceleration);
				timer += Time.deltaTime;
				yield return null;
			}

			rb.useGravity = true;
			isJumping = false;

			yield return new WaitForSeconds(0.15f);
			isRising = false;

			if (!isGrounded)
				EnterFlightMode();
		}

		#endregion

		#region Flying

		/// <summary>
		/// Handles aerial flight input, direction, tilt, hover motion, and speed transitions.
		/// </summary>
		private void HandleFlying()
		{
			if (isLanding) return;

			Vector3 camForward = Camera.main.transform.forward;
			Vector3 camRight = Camera.main.transform.right;
			Vector3 camUp = Camera.main.transform.up;

			camForward.Normalize();
			camRight.Normalize();
			camUp.Normalize();

			float pitchInput = moveInput.y;
			float yawInput = moveInput.x;

            bool isBraking = pitchInput < -0.1f;

            if (isBraking)
                pitchInput = 0f;

            float ascendInput = 0f;
			if (ascendHeld) ascendInput = 1f;
			if (descendHeld) ascendInput = -1f;

			isGliding = ascendHeld || descendHeld;

			Vector3 moveDir = (camForward * pitchInput + camRight * yawInput + camUp * ascendInput).normalized;
			MovementInput = moveDir;

            if (isBraking)
            {
                // Reduce current velocity instead of moving backwards.
                currentVelocity = Vector3.MoveTowards(
                    currentVelocity,
                    Vector3.zero,
                    brakingDeceleration * Time.deltaTime
                );

                currentFlySpeed = currentVelocity.magnitude;
            }
            else
            {
                // Normal flight speed behaviour.
                if (moveDir.sqrMagnitude > 0.01f)
                    currentFlySpeed = Mathf.MoveTowards(
                        currentFlySpeed,
                        maxFlySpeed,
                        flyAccelerationRate * Time.deltaTime
                    );
                else
                    currentFlySpeed = Mathf.MoveTowards(
                        currentFlySpeed,
                        flySpeed,
                        flyAccelerationRate * Time.deltaTime * 0.5f
                    );

                Vector3 targetVel = moveDir * currentFlySpeed;

                currentVelocity = Vector3.Lerp(
                    currentVelocity,
                    targetVel,
                    Time.deltaTime * (moveDir.sqrMagnitude > 0.1f
                        ? smoothAcceleration
                        : smoothDeceleration)
                );
            }

            ApplyCameraTilt();

			if (moveDir.sqrMagnitude < 0.01f)
			{
				float hoverWave = Mathf.Sin(Time.time * hoverFrequency + hoverOffset) * hoverAmplitude;
				float targetY = baseY + hoverWave;

				Vector3 pos = transform.position;
				pos.y = Mathf.Lerp(pos.y, targetY, Time.deltaTime * hoverSmoothness);
				rb.MovePosition(pos);

				Vector3 flatForward = camForward;
				flatForward.y = 0;
				if (flatForward.sqrMagnitude > 0.01f)
				{
					Quaternion restoreRot = Quaternion.LookRotation(flatForward.normalized, Vector3.up);
					transform.rotation = Quaternion.Slerp(transform.rotation, restoreRot, Time.deltaTime * (turnSpeed * 0.8f));
				}
			}
			else
			{
				rb.linearVelocity = currentVelocity;
				baseY = transform.position.y;

				Quaternion targetRot = Quaternion.LookRotation(moveDir, Vector3.up);
				Quaternion tiltRot = targetRot * Quaternion.Euler(0f, 0f, currentTilt);
				transform.rotation = Quaternion.Slerp(transform.rotation, tiltRot, turnSpeed * Time.deltaTime);
			}

			//rb.AddForce(Vector3.up * 0.4f, ForceMode.Acceleration);
		}

		/// <summary>
		/// Applies camera-based tilt rotation for smoother aerial steering visuals.
		/// </summary>
		private void ApplyCameraTilt()
		{
			if (Camera.main == null) return;

			float currentCamYaw = Camera.main.transform.eulerAngles.y;
			float deltaYaw = Mathf.DeltaAngle(lastCamYaw, currentCamYaw);
			lastCamYaw = currentCamYaw;

			float yawSpeed = Mathf.Clamp(deltaYaw / Time.deltaTime, -maxTiltSpeed, maxTiltSpeed);
			targetTilt = Mathf.Clamp(-yawSpeed * cameraTiltIntensity, -cameraTiltIntensity, cameraTiltIntensity);

			currentTilt = Mathf.Lerp(currentTilt, targetTilt, Time.deltaTime * cameraTiltSmoothness);
		}

		#endregion

		#region Flight Transitions

		/// <summary>
		/// Transitions the bird from grounded state into flight mode.
		/// </summary>
		private void EnterFlightMode()
		{
			isFlying = true;
			isLanding = false;
			rb.useGravity = false;
			rb.linearDamping = 0.5f;
			baseY = transform.position.y;
			currentFlySpeed = flySpeed;
		}

		/// <summary>
		/// Smoothly transitions the bird from flight to grounded landing.
		/// </summary>
		private IEnumerator LandSmoothly()
		{
			isLanding = true;
			resetMoving = true;

			rb.linearVelocity = Vector3.Lerp(rb.linearVelocity, Vector3.zero, 0.3f);
			rb.useGravity = true;
			rb.linearDamping = 3f;

			yield return new WaitForSeconds(0.2f);

			isFlying = false;
			isLanding = false;
			currentFlySpeed = flySpeed;
			rb.linearDamping = 1f;
		}

		#endregion

		#region Ground Detection

		/// <summary>
		/// Performs a multi-ray ground check to detect surfaces below the bird.
		/// </summary>
		private bool CheckGroundMultiRay()
		{
			Vector3[] rayOffsets =
			{
				Vector3.zero,
				Vector3.forward * raySpread,
				Vector3.back * raySpread,
				Vector3.left * raySpread,
				Vector3.right * raySpread,
				Vector3.up * 0.2f
			};

			foreach (var offset in rayOffsets)
			{
				Vector3 origin = transform.position + offset;
				if (Physics.Raycast(origin, Vector3.down, groundCheckDistance, groundLayer))
					return true;
			}
			return false;
		}

		private void OnDrawGizmosSelected()
		{
			Gizmos.color = Color.yellow;
			Vector3[] rayOffsets =
			{
				Vector3.zero,
				Vector3.forward * raySpread,
				Vector3.back * raySpread,
				Vector3.left * raySpread,
				Vector3.right * raySpread,
				Vector3.up * 0.2f
			};

			foreach (var offset in rayOffsets)
			{
				Vector3 origin = transform.position + offset;
				Gizmos.DrawLine(origin, origin + Vector3.down * groundCheckDistance);
			}
		}

		#endregion

		#region Water Detection

		private void OnTriggerEnter(Collider other)
		{
			if (other.CompareTag("Water"))
				EnterWater();
		}

		private void OnTriggerExit(Collider other)
		{
			if (other.CompareTag("Water"))
				ExitWater();
		}

		/// <summary>
		/// Called when entering a water trigger — adjusts physics for underwater movement.
		/// </summary>
		private void EnterWater()
		{
			isUnderwater = true;
			rb.linearDamping = 3f;
			rb.useGravity = false;
		}

		/// <summary>
		/// Called when exiting a water trigger — restores normal gravity and drag.
		/// </summary>
		private void ExitWater()
		{
			isUnderwater = false;
			rb.linearDamping = 0f;
			rb.useGravity = true;
		}

		#endregion
	}
}