using UnityEngine;
using UnityEngine.UI;

namespace Yousset
{
	/// <summary>
	/// Highlights UI key images (W, A, S, D, Space, E, Q) when the corresponding keys are pressed.
	/// Provides smooth color transitions for visual feedback during input.
	/// </summary>
	public class KeyHighlighter : MonoBehaviour
	{
		#region UI References

		[Header("Key UI Images")]
		[Tooltip("UI image for the 'W' key.")]
		public Image W;

		[Tooltip("UI image for the 'A' key.")]
		public Image A;

		[Tooltip("UI image for the 'S' key.")]
		public Image S;

		[Tooltip("UI image for the 'D' key.")]
		public Image D;

		[Tooltip("UI image for the 'Space' key.")]
		public Image Space;

		[Tooltip("UI image for the 'E' key.")]
		public Image E;

		[Tooltip("UI image for the 'Q' key.")]
		public Image Q;

		#endregion

		#region Settings

		[Header("Highlight Settings")]
		[Tooltip("Default color of the keys when not pressed.")]
		public Color normalColor = new Color(0.3f, 0.3f, 0.3f, 0.8f);

		[Tooltip("Color applied when a key is pressed.")]
		public Color highlightColor = new Color(1f, 0.8f, 0.2f, 1f);

		[Tooltip("Speed of the color fade transition.")]
		public float fadeSpeed = 8f;

		#endregion

		private void Start()
		{
			ResetAll();
		}

		private void Update()
		{
			UpdateKey(W, KeyCode.W);
			UpdateKey(A, KeyCode.A);
			UpdateKey(S, KeyCode.S);
			UpdateKey(D, KeyCode.D);
			UpdateKey(Space, KeyCode.Space);
			UpdateKey(E, KeyCode.E);
			UpdateKey(Q, KeyCode.Q);
		}

		/// <summary>
		/// Smoothly transitions the color of a key image based on whether the key is pressed.
		/// </summary>
		/// <param name="img">The UI image representing the key.</param>
		/// <param name="key">The key to check for input.</param>
		private void UpdateKey(Image img, KeyCode key)
		{
			if (img == null) return;

			Color targetColor = Input.GetKey(key) ? highlightColor : normalColor;
			img.color = Color.Lerp(img.color, targetColor, Time.deltaTime * fadeSpeed);
		}

		/// <summary>
		/// Resets all key UI images to their default color.
		/// </summary>
		private void ResetAll()
		{
			if (W != null) W.color = normalColor;
			if (A != null) A.color = normalColor;
			if (S != null) S.color = normalColor;
			if (D != null) D.color = normalColor;
			if (Space != null) Space.color = normalColor;
			if (E != null) E.color = normalColor;
			if (Q != null) Q.color = normalColor;
		}
	}
}