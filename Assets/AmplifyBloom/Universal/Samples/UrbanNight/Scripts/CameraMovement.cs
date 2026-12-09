// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using UnityEngine;

namespace AmplifyBloom.Universal.UrbanNight
{
	public class CameraMovement : MonoBehaviour
	{
		private bool m_gamePadMode = false;

		public float moveSpeed = 1f;
		public float yawSpeed = 3;
		public float pitchSpeed = 3;

		private float _yaw = 0;
		private float _pitch = 0;

		private Transform _transform;

		void Start()
		{
			_transform = transform;

			_pitch = _transform.localEulerAngles.x;
			_yaw = _transform.localEulerAngles.y;

#if !UNITY_EDITOR && ( UNITY_IOS || UNITY_ANDROID )
			m_gamePadMode = false;
#else
			if ( UrbanNightInput.GamepadConnected )
			{
				m_gamePadMode = true;
			}
#endif
		}

		void Update()
		{
#if !UNITY_EDITOR && ( UNITY_IOS || UNITY_ANDROID )

			if ( !MainUI.IsPointerCaptured )
			{
				if ( UrbanNightInput.TouchHeld )
				{
					Vector2 deltaPos = UrbanNightInput.TouchDelta;
					ChangeYaw( deltaPos.x * yawSpeed );
					ChangePitch( -deltaPos.y * pitchSpeed );
				}
			}

#else
			if ( m_gamePadMode )
			{
				Vector2 stick = UrbanNightInput.GamepadStick;
				ChangeYaw( stick.x * yawSpeed );
				ChangePitch( -stick.y * pitchSpeed );
			}
			else
			{
				if ( UrbanNightInput.PointerHeld && !MainUI.IsPointerCaptured )
				{
					Vector2 delta = UrbanNightInput.PointerDelta;
					ChangeYaw( delta.x * yawSpeed );
					ChangePitch( -delta.y * pitchSpeed );
				}
			}
#endif
		}

		void MoveForwards( float delta )
		{
			_transform.position += delta * _transform.forward;
		}

		void Strafe( float delta )
		{
			_transform.position += delta * _transform.right;
		}

		void ChangeYaw( float delta )
		{
			_yaw += delta;
			WrapAngle( ref _yaw );
			_transform.localEulerAngles = new Vector3( _pitch, _yaw, 0 );
		}

		void ChangePitch( float delta )
		{
			_pitch += delta;
			WrapAngle( ref _pitch );
			_transform.localEulerAngles = new Vector3( _pitch, _yaw, 0 );
		}

		public void WrapAngle( ref float angle )
		{
			if ( angle < 0 )
				angle = 360 + angle;

			if ( angle > 360 )
				angle = angle - 360;
		}

		public bool GamePadMode
		{
			get
			{
				return m_gamePadMode;
			}
		}

	}
}