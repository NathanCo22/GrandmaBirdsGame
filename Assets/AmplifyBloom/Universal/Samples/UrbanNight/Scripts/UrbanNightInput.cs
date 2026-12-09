// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using UnityEngine;
#if AMPLIFY_BLOOM_INPUT_SYSTEM && !ENABLE_LEGACY_INPUT_MANAGER
using UnityEngine.InputSystem;
#endif

namespace AmplifyBloom.Universal.UrbanNight
{
	// @diogo: Every input read in the sample goes through here so it runs on either input backend.
	// A project with only the Input System enabled throws on any legacy Input call, so that case
	// reads the devices directly, while anything with the Input Manager enabled reads it as before.
	internal static class UrbanNightInput
	{
#if AMPLIFY_BLOOM_INPUT_SYSTEM && !ENABLE_LEGACY_INPUT_MANAGER
		// @diogo: The Input Manager scales its mouse axes down from raw pixels by its default
		// sensitivity, matched here so the camera turns at the same rate on both backends.
		private const float MouseAxisScale = 0.1f;

		private static readonly Key[] s_digitKeys = { Key.Digit0, Key.Digit1, Key.Digit2, Key.Digit3, Key.Digit4, Key.Digit5, Key.Digit6, Key.Digit7, Key.Digit8, Key.Digit9 };

		public static bool GamepadConnected => Gamepad.current != null;
		public static Vector2 GamepadStick => Gamepad.current != null ? Gamepad.current.leftStick.ReadValue() : Vector2.zero;
		public static bool GamepadSubmitPressed => Gamepad.current != null && Gamepad.current.buttonSouth.wasPressedThisFrame;

		public static bool PointerHeld => Mouse.current != null && Mouse.current.leftButton.isPressed;
		public static Vector2 PointerDelta => Mouse.current != null ? Mouse.current.delta.ReadValue() * MouseAxisScale : Vector2.zero;

		public static bool TouchHeld => Touchscreen.current != null && Touchscreen.current.primaryTouch.press.isPressed;
		public static Vector2 TouchDelta => Touchscreen.current != null ? Touchscreen.current.primaryTouch.delta.ReadValue() : Vector2.zero;

		public static bool QuitPressed => Keyboard.current != null && Keyboard.current.leftAltKey.isPressed && Keyboard.current.qKey.isPressed;

		public static bool DigitPressed( int digit )
		{
			return Keyboard.current != null && Keyboard.current[ s_digitKeys[ digit ] ].wasPressedThisFrame;
		}
#else
		private const string HorizontalAxis = "Horizontal";
		private const string VerticalAxis = "Vertical";
		private const string MouseXAxis = "Mouse X";
		private const string MouseYAxis = "Mouse Y";
		private const string SubmitButton = "Submit";

		public static bool GamepadConnected => Input.GetJoystickNames().Length > 0;
		public static Vector2 GamepadStick => new Vector2( Input.GetAxisRaw( HorizontalAxis ), Input.GetAxisRaw( VerticalAxis ) );
		public static bool GamepadSubmitPressed => Input.GetButtonDown( SubmitButton );

		public static bool PointerHeld => Input.GetMouseButton( 0 );
		public static Vector2 PointerDelta => new Vector2( Input.GetAxisRaw( MouseXAxis ), Input.GetAxisRaw( MouseYAxis ) );

		public static bool TouchHeld => Input.touchCount > 0;
		public static Vector2 TouchDelta => Input.touchCount > 0 ? Input.GetTouch( 0 ).deltaPosition : Vector2.zero;

		public static bool QuitPressed => Input.GetKey( KeyCode.LeftAlt ) && Input.GetKey( KeyCode.Q );

		public static bool DigitPressed( int digit )
		{
			return Input.GetKeyDown( KeyCode.Alpha0 + digit );
		}
#endif
	}
}
