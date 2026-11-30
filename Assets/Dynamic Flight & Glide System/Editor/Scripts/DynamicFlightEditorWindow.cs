using UnityEngine;
using UnityEditor;
using System.IO;
using UnityEngine.Rendering;

namespace Yousset
{
	public class DynamicFlightEditorWindow : EditorWindow
	{
		private const string SETTINGS_PATH = "Assets/Dynamic Flight & Glide System/Runtime/Settings";
		private const string SETTINGS_ASSET = SETTINGS_PATH + "/DynamicFlightSettings.asset";
		private const string LOGO_PATH = "Assets/Dynamic Flight & Glide System/Editor/Icons/logo.png";

		private SerializedObject serializedSettings;
		private DynamicFlightSettings settings;

		private BirdController birdController;
		private BirdCameraController cameraController;
		private BirdFlightEffects flightEffects;

		private Texture2D logoTex;
		private Vector2 scrollPos;
		private int toolbarIndex = 0;
		private readonly string[] toolbarTabs = { "Controller", "Camera", "Effects", "Audio" };

		[MenuItem("Tools/Yousset Tools/Dynamic Flight & Glide System")]
		public static void ShowWindow()
		{
			GetWindow<DynamicFlightEditorWindow>("Dynamic Flight System");
		}

		private void OnEnable()
		{
			EnsureSettingsAssetExists();
			settings = AssetDatabase.LoadAssetAtPath<DynamicFlightSettings>(SETTINGS_ASSET);
			if (settings != null)
				serializedSettings = new SerializedObject(settings);

			RefreshSceneReferences();
			LoadLogo();
		}

		private void OnDisable() => SaveSettings();

		private void LoadLogo()
		{
			if (File.Exists(LOGO_PATH))
				logoTex = AssetDatabase.LoadAssetAtPath<Texture2D>(LOGO_PATH);
		}

		private void EnsureSettingsAssetExists()
		{
			if (!Directory.Exists(SETTINGS_PATH))
			{
				Directory.CreateDirectory(SETTINGS_PATH);
				AssetDatabase.Refresh();
			}

			var asset = AssetDatabase.LoadAssetAtPath<DynamicFlightSettings>(SETTINGS_ASSET);
			if (asset == null)
			{
				var newSettings = CreateInstance<DynamicFlightSettings>();
				AssetDatabase.CreateAsset(newSettings, SETTINGS_ASSET);
				AssetDatabase.SaveAssets();
				AssetDatabase.Refresh();
			}
		}

		private void RefreshSceneReferences()
		{
			birdController = FindObjectOfType<BirdController>();
			cameraController = FindObjectOfType<BirdCameraController>();
			flightEffects = FindObjectOfType<BirdFlightEffects>();
		}

		private void OnGUI()
		{
			if (settings == null)
			{
				EditorGUILayout.HelpBox("Settings asset not found or failed to load.", MessageType.Error);
				if (GUILayout.Button("Create Settings Asset"))
				{
					EnsureSettingsAssetExists();
					settings = AssetDatabase.LoadAssetAtPath<DynamicFlightSettings>(SETTINGS_ASSET);
					serializedSettings = new SerializedObject(settings);
				}
				return;
			}

			serializedSettings.Update();

			DrawHeader();

			toolbarIndex = GUILayout.Toolbar(toolbarIndex, toolbarTabs);
			EditorGUILayout.Space();

			scrollPos = EditorGUILayout.BeginScrollView(scrollPos);
			switch (toolbarIndex)
			{
				case 0: DrawControllerTab(); break;
				case 1: DrawCameraTab(); break;
				case 2: DrawEffectsTab(); break;
				case 3: DrawAudioTab(); break;
			}
			EditorGUILayout.EndScrollView();

			EditorGUILayout.Space();
			DrawFooterButtons();
			serializedSettings.ApplyModifiedProperties();

			EditorGUILayout.Space(10);
			DrawSupportFooter();
		}

		#region Header / Footer UI

		private void DrawHeader()
		{
			GUILayout.Space(10);
			if (logoTex != null)
			{
				float aspect = (float)logoTex.width / logoTex.height;
				Rect rect = GUILayoutUtility.GetRect(200, 100 * aspect, GUILayout.ExpandWidth(true));
				GUI.DrawTexture(rect, logoTex, ScaleMode.ScaleToFit);
			}

			GUILayout.Space(5);
			EditorGUILayout.LabelField("🕊️ Yousset Dynamic Flight & Glide System", EditorStyles.boldLabel);
			EditorGUILayout.HelpBox("Manage, tweak, and apply your bird flight, camera, and effects settings from one place.", MessageType.Info);
			GUILayout.Space(10);
		}

		private void DrawFooterButtons()
		{
			EditorGUILayout.BeginHorizontal();
			if (GUILayout.Button("🔄 Reset to Defaults", GUILayout.Height(30)))
				ResetToDefaults();

			if (GUILayout.Button("✨ Create Demo Bird Setup", GUILayout.Height(30)))
				CreateDemoBird();

			EditorGUILayout.EndHorizontal();

			EditorGUILayout.Space();

			EditorGUILayout.BeginHorizontal();
			if (GUILayout.Button("💾 Save Settings"))
				SaveSettings();
			if (GUILayout.Button("⚙️ Apply to Scene"))
				ApplyToScene();
			if (GUILayout.Button("🔁 Refresh Scene References"))
				RefreshSceneReferences();
			EditorGUILayout.EndHorizontal();
		}

		private void DrawSupportFooter()
		{
			GUILayout.Space(10);
			EditorGUILayout.LabelField("", GUI.skin.horizontalSlider);
			GUILayout.Space(5);

			GUIStyle centerStyle = new GUIStyle(EditorStyles.centeredGreyMiniLabel)
			{
				fontSize = 10,
				wordWrap = true
			};

			EditorGUILayout.LabelField("Need help or support? Contact: support@youssetstudios.com", centerStyle);
			EditorGUILayout.LabelField("If you enjoy this system, please consider leaving a ★★★★★ rating on the Unity Asset Store!", centerStyle);
			GUILayout.Space(5);
		}

		#endregion

		#region Draw Tabs
		void DrawControllerTab()
		{
			DrawGroup("Movement", "walkSpeed", "flySpeed", "maxFlySpeed", "flyAccelerationRate", "smoothAcceleration", "smoothDeceleration", "gravityMultiplier", "turnSpeed");
			DrawGroup("Jump & Flight", "jumpLiftForce", "jumpHoldForce", "jumpHoldTime");
			DrawGroup("Detection & Hover", "groundCheckDistance", "raySpread", "hoverAmplitude", "hoverFrequency", "hoverSmoothness");
			DrawGroup("Camera Tilt (Controller)", "cameraTiltIntensity", "cameraTiltSmoothness", "maxTiltSpeed");
		}

		void DrawCameraTab()
		{
			DrawGroup("Follow", "cameraOffset", "followDistance", "followHeight", "followSmoothness", "targetLookHeight");
			DrawGroup("Rotation", "cameraSensitivity", "rotationSmooth", "positionSmooth", "pitchMin", "pitchMax");
		}

		void DrawEffectsTab()
		{
			DrawGroup("Roll / Pitch / FOV", "maxRollAngle", "rollSmoothness", "pitchSensitivity", "pitchSmoothness", "baseFOV", "flyFOV", "fovSpeedInfluence", "fovSmoothness", "maxFOV");
			DrawGroup("Bobbing / Particles", "bobFrequency", "bobAmplitude", "enableAirFlowParticles");
		}

		void DrawAudioTab() => DrawGroup("Audio", "baseAirVolume", "glideBoost", "flapVolume");

		void DrawGroup(string title, params string[] props)
		{
			EditorGUILayout.LabelField(title, EditorStyles.boldLabel);
			foreach (var p in props)
				DrawProp(p);
			GUILayout.Space(8);
		}

		void DrawProp(string propName)
		{
			var prop = serializedSettings.FindProperty(propName);
			if (prop != null)
				EditorGUILayout.PropertyField(prop, true);
			else
				EditorGUILayout.LabelField(propName + " (missing)", EditorStyles.helpBox);
		}
		#endregion

		#region Functional Buttons

		private void ResetToDefaults()
		{
			Undo.RecordObject(settings, "Reset Dynamic Flight Settings");
			var newSettings = CreateInstance<DynamicFlightSettings>();
			EditorUtility.CopySerialized(newSettings, settings);
			DestroyImmediate(newSettings);
			SaveSettings();
			Debug.Log("🔄 Dynamic Flight settings reset to defaults.");
		}

		private void CreateDemoBird()
		{
			string prefabPath = GetBirdPrefabPath();

			GameObject prefab = AssetDatabase.LoadAssetAtPath<GameObject>(prefabPath);

			if (prefab == null)
			{
				EditorUtility.DisplayDialog(
					"Prefab Not Found",
					$"Could not find Bird prefab at:\n\n{prefabPath}\n\nPlease make sure the prefab exists.",
					"OK"
				);
				return;
			}

			GameObject birdInstance = (GameObject)PrefabUtility.InstantiatePrefab(prefab);

			if (birdInstance != null)
			{
				Undo.RegisterCreatedObjectUndo(birdInstance, "Create Demo Bird");
				birdInstance.name = "Demo Bird";

				Vector3 spawnPos = SceneView.lastActiveSceneView != null
					? SceneView.lastActiveSceneView.camera.transform.position + Vector3.forward * 5f
					: Vector3.up * 2f;

				birdInstance.transform.position = spawnPos;

				Selection.activeGameObject = birdInstance;
				SceneView.lastActiveSceneView.FrameSelected();

				Debug.Log($"✨ Demo Bird spawned from: {prefabPath}");
			}
			else
			{
				Debug.LogWarning("Failed to instantiate Bird prefab.");
			}
		}

		private string GetBirdPrefabPath()
		{
			if (IsURP())
			{
				return "Assets/Dynamic Flight & Glide System/Prefabs/URP/Bird_URP.prefab";
			}

			// Built-in fallback
			return "Assets/Dynamic Flight & Glide System/Prefabs/Built_In/Bird_Built_In.prefab";
		}

		private bool IsURP()
		{
			RenderPipelineAsset rpAsset = GraphicsSettings.currentRenderPipeline;

			if (rpAsset == null)
				return false; // Built-in RP

			return rpAsset.GetType().Name.Contains("Universal");
		}

		private void SaveSettings()
		{
			if (settings == null) return;
			EditorUtility.SetDirty(settings);
			AssetDatabase.SaveAssets();
			AssetDatabase.Refresh();
			Debug.Log("✅ Dynamic Flight Settings saved to: " + SETTINGS_ASSET);
		}

		private void ApplyToScene()
		{
			RefreshSceneReferences();

			if (birdController)
			{
				birdController.walkSpeed = settings.walkSpeed;
				birdController.flySpeed = settings.flySpeed;
				birdController.maxFlySpeed = settings.maxFlySpeed;
				birdController.flyAccelerationRate = settings.flyAccelerationRate;
				birdController.smoothAcceleration = settings.smoothAcceleration;
				birdController.smoothDeceleration = settings.smoothDeceleration;
				birdController.gravityMultiplier = settings.gravityMultiplier;
				birdController.turnSpeed = settings.turnSpeed;

				birdController.jumpLiftForce = settings.jumpLiftForce;
				birdController.jumpHoldForce = settings.jumpHoldForce;
				birdController.jumpHoldTime = settings.jumpHoldTime;

				birdController.groundCheckDistance = settings.groundCheckDistance;
				birdController.raySpread = settings.raySpread;

				birdController.hoverAmplitude = settings.hoverAmplitude;
				birdController.hoverFrequency = settings.hoverFrequency;
				birdController.hoverSmoothness = settings.hoverSmoothness;

				birdController.cameraTiltIntensity = settings.cameraTiltIntensity;
				birdController.cameraTiltSmoothness = settings.cameraTiltSmoothness;
				birdController.maxTiltSpeed = settings.maxTiltSpeed;
			}

			if (cameraController)
			{
				cameraController.distance = settings.followDistance;
				cameraController.height = settings.followHeight;
				cameraController.sensitivity = settings.cameraSensitivity;
				cameraController.rotationSmooth = settings.rotationSmooth;
				cameraController.positionSmooth = settings.positionSmooth;
				cameraController.pitchLimits = new Vector2(settings.pitchMin, settings.pitchMax);
				cameraController.targetLookHeight = settings.targetLookHeight;
			}

			if (flightEffects)
			{
				flightEffects.offset = settings.cameraOffset;
				flightEffects.followSmoothness = settings.followSmoothness;
				flightEffects.maxRollAngle = settings.maxRollAngle;
				flightEffects.rollSmoothness = settings.rollSmoothness;
				flightEffects.pitchSensitivity = settings.pitchSensitivity;
				flightEffects.pitchSmoothness = settings.pitchSmoothness;
				flightEffects.baseFOV = settings.baseFOV;
				flightEffects.flyFOV = settings.flyFOV;
				flightEffects.fovSpeedInfluence = settings.fovSpeedInfluence;
				flightEffects.fovSmoothness = settings.fovSmoothness;
				flightEffects.maxFOV = settings.maxFOV;
				flightEffects.bobFrequency = settings.bobFrequency;
				flightEffects.bobAmplitude = settings.bobAmplitude;
			}

			var soundMgr = FindObjectOfType<SoundManager>();
			if (soundMgr != null)
			{
				var type = soundMgr.GetType();
				var baseAir = type.GetField("baseVolume");
				if (baseAir != null) baseAir.SetValue(soundMgr, settings.baseAirVolume);
				var glideField = type.GetField("glideVolumeBoost");
				if (glideField != null) glideField.SetValue(soundMgr, settings.glideBoost);
				var flapField = type.GetField("flapVolume");
				if (flapField != null) flapField.SetValue(soundMgr, settings.flapVolume);
			}

			EditorUtility.SetDirty(birdController);
			if (cameraController) EditorUtility.SetDirty(cameraController);
			if (flightEffects) EditorUtility.SetDirty(flightEffects);

			Debug.Log("⚙️ Applied settings to scene objects.");
		}

		#endregion
	}
}