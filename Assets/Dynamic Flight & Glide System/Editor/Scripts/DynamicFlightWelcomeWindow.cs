using UnityEditor;
using UnityEngine;
using System.IO;
using System.Diagnostics;

namespace Yousset
{
	/// <summary>
	/// Displays a welcome window for the Dynamic Flight & Glide System,
	/// providing quick access to documentation, support, and asset rating.
	/// Includes a 'Don't Show Again' option.
	/// </summary>
	public class DynamicFlightWelcomeWindow : EditorWindow
	{
		private Texture2D logoTexture;
		private GUIStyle headerStyle;
		private GUIStyle textStyle;

		private static readonly string DocumentationPath =
			"Assets/Dynamic Flight & Glide System/Yousset Dynamic Flight_Documentation_V1.0.0.pdf";

		private const string AssetStoreURL =
			"https://assetstore.unity.com/packages/slug/230808";
		private const string SupportEmail = "yousseftq77@gmail.com";
		private const string GmailComposeURL =
			"https://mail.google.com/mail/?view=cm&fs=1&to=" + SupportEmail +
			"&su=Dynamic%20Flight%20%26%20Glide%20System%20Support&body=Hello%20Yousset%20Studios%2C%0A%0A";

		private const string DontShowKey = "Yousset_DynamicFlight_Welcome_DontShow";

		[MenuItem("Tools/Yousset Tools/Welcome Window", false, 0)]
		public static void ShowWindow()
		{
			var window = GetWindow<DynamicFlightWelcomeWindow>("Welcome");
			window.minSize = new Vector2(520, 440);
			window.Show();
		}

		[InitializeOnLoadMethod]
		private static void AutoShowOnImport()
		{
			// Automatically show window only once unless user disabled it
			if (!EditorPrefs.GetBool(DontShowKey, false))
			{
				EditorApplication.delayCall += () =>
				{
					if (!HasOpenInstances<DynamicFlightWelcomeWindow>())
						ShowWindow();
				};
			}
		}

		private void OnEnable()
		{
			logoTexture = (Texture2D)AssetDatabase.LoadAssetAtPath(
				"Assets/Dynamic Flight & Glide System/Editor/Icons/logo.png", typeof(Texture2D));

			headerStyle = new GUIStyle(EditorStyles.boldLabel)
			{
				fontSize = 18,
				alignment = TextAnchor.MiddleCenter
			};

			textStyle = new GUIStyle(EditorStyles.label)
			{
				wordWrap = true,
				fontSize = 12,
				alignment = TextAnchor.MiddleCenter
			};
		}

		private void OnGUI()
		{
			GUILayout.Space(15);

			// --- Logo ---
			if (logoTexture)
			{
				GUILayout.BeginHorizontal();
				GUILayout.FlexibleSpace();
				GUILayout.Label(logoTexture, GUILayout.Width(128), GUILayout.Height(128));
				GUILayout.FlexibleSpace();
				GUILayout.EndHorizontal();
			}

			GUILayout.Space(10);
			GUILayout.Label("Welcome to Dynamic Flight & Glide System", headerStyle);
			GUILayout.Space(10);
			GUILayout.Label(
				"Thank you for choosing Yousset Studios’ Dynamic Flight & Glide System!\n\n" +
				"A physics-based, fully animated bird flight and glide controller with sound, camera, and editor customization tools.",
				textStyle);

			GUILayout.Space(25);

			// --- Buttons ---
			DrawCenteredButton("Open Documentation", OpenDocumentation);
			GUILayout.Space(10);
			DrawCenteredButton("Rate on Asset Store", () => OpenInChrome(AssetStoreURL));
			GUILayout.Space(10);
			DrawCenteredButton("Contact Support", () => OpenInChrome(GmailComposeURL));

			GUILayout.Space(25);

			EditorGUILayout.LabelField("", GUI.skin.horizontalSlider);

			// --- Don't show again ---
			GUILayout.BeginHorizontal();
			GUILayout.FlexibleSpace();
			bool dontShow = EditorPrefs.GetBool(DontShowKey, false);
			bool newValue = GUILayout.Toggle(dontShow, " Don't show this again");
			GUILayout.FlexibleSpace();
			GUILayout.EndHorizontal();

			if (newValue != dontShow)
				EditorPrefs.SetBool(DontShowKey, newValue);

			GUILayout.Space(15);

			GUILayout.Label("Yousset Studios © 2025", EditorStyles.centeredGreyMiniLabel);
			GUILayout.Label("Version 1.0.0", EditorStyles.centeredGreyMiniLabel);
		}

		private void DrawCenteredButton(string label, System.Action action)
		{
			GUILayout.BeginHorizontal();
			GUILayout.FlexibleSpace();
			if (GUILayout.Button(label, GUILayout.Width(200), GUILayout.Height(35)))
				action?.Invoke();
			GUILayout.FlexibleSpace();
			GUILayout.EndHorizontal();
		}

		private void DrawDontShowAgain()
		{
			GUILayout.BeginHorizontal();
			GUILayout.FlexibleSpace();

			bool dontShow = EditorPrefs.GetBool(DontShowKey, false);
			bool newValue = GUILayout.Toggle(dontShow, " Don't show this again");

			if (newValue != dontShow)
			{
				EditorPrefs.SetBool(DontShowKey, newValue);
			}

			GUILayout.FlexibleSpace();
			GUILayout.EndHorizontal();
		}

		private void OpenDocumentation()
		{
			string fullPath = Path.GetFullPath(DocumentationPath);
			if (File.Exists(fullPath))
				OpenInChrome(fullPath);
			else
				EditorUtility.DisplayDialog("Documentation Not Found",
					"Could not locate the documentation file at:\n" + DocumentationPath, "OK");
		}

		/// <summary>
		/// Attempts to open a file or URL using Google Chrome, if available.
		/// </summary>
		private void OpenInChrome(string pathOrUrl)
		{
			try
			{
				string chromePath = GetChromePath();
				if (!string.IsNullOrEmpty(chromePath))
					Process.Start(chromePath, $"\"{pathOrUrl}\"");
				else
					Application.OpenURL(pathOrUrl);
			}
			catch
			{
				Application.OpenURL(pathOrUrl);
			}
		}

		private string GetChromePath()
		{
#if UNITY_EDITOR_WIN
			string[] possiblePaths = new[]
			{
				@"C:\Program Files\Google\Chrome\Application\chrome.exe",
				@"C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"
			};
			foreach (var path in possiblePaths)
				if (File.Exists(path))
					return path;
#elif UNITY_EDITOR_OSX
			string path = "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome";
			if (File.Exists(path)) return path;
#endif
			return null;
		}
	}
}