// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using UnityEngine;
using UnityEngine.Rendering;
#if UNITY_EDITOR
using UnityEditor;
#endif
using AmplifyBloom;
using AmplifyBloom.Universal;

namespace AmplifyBloom.Universal.UrbanNight
{
	// @diogo: Immediate mode UI, so the sample needs no uGUI package. Authored at native IMGUI size
	// and scaled with the screen height, which gives the old Canvas 1.5x at 1080p.
	public class MainUI : MonoBehaviour
	{
		private const float REFERENCE_HEIGHT = 1080f;
		private const float BASE_SCALE = 1.5f;
		private const float FPS_UPDATE_INTERVAL = 0.5f;

		private const int TOGGLE_BLOOM = 0;
		private const int TOGGLE_HIGH_PRECISION = 1;
		private const int TOGGLE_UPSCALE_TYPE = 2;
		private const int TOGGLE_TEMPORAL_FILTER = 3;
		private const int TOGGLE_BOKEH = 4;
		private const int TOGGLE_LENS_FLARE = 5;
		private const int TOGGLE_LENS_GLARE = 6;
		private const int TOGGLE_LENS_DIRT = 7;
		private const int TOGGLE_LENS_STARBURST = 8;
		private const int TOGGLE_COUNT = 9;

		private const int SLIDER_THRESHOLD_SIZE = 0;
		private const int SLIDER_THRESHOLD = 1;
		private const int SLIDER_DOWNSCALE_AMOUNT = 2;
		private const int SLIDER_INTENSITY = 3;
		private const int SLIDER_COUNT = 4;

		// @diogo: Gamepad navigation walks the toggles, then the sliders, in drawing order.
		private const int OPTION_COUNT = TOGGLE_COUNT + SLIDER_COUNT;

		private const float MARGIN = 10f;
		private const float PADDING = 6f;
		private const float GAP = 6f;
		private const float ROW_HEIGHT = 20f;
		private const float SLIDER_ROW_PITCH = 25f;
		private const float SLIDER_HEIGHT = 12f;
		private const float TOGGLE_WIDTH = 160f;
		private const float SLIDER_LABEL_WIDTH = 110f;
		private const float SLIDER_WIDTH = 90f;
		private const float QUIT_SIZE = 20f;
		private const float FPS_WIDTH = 90f;

		private static readonly Color PANEL_COLOR = new Color( 0f, 0f, 0f, 0.65f );

		// @diogo: The default skin's slider track is near black and disappears on the dark panel.
		private static readonly Color TRACK_COLOR = new Color( 1f, 1f, 1f, 0.3f );
		private const float TRACK_HEIGHT = 2f;
		private static readonly Color SELECTION_COLOR = new Color( 1f, 1f, 1f, 0.25f );
		private static readonly Color FPS_GOOD_COLOR = Color.green;
		private static readonly Color FPS_LOW_COLOR = Color.yellow;
		private static readonly Color FPS_BAD_COLOR = Color.red;

		private static readonly GUIContent[] s_toggleLabels =
		{
			new GUIContent( "Bloom" ),
			new GUIContent( "High Precision" ),
			new GUIContent( "Realistic Technique" ),
			new GUIContent( "Temporal Filter" ),
			new GUIContent( "Bokeh Filter" ),
			new GUIContent( "Lens Flare" ),
			new GUIContent( "Lens Glare" ),
			new GUIContent( "Lens Dirt" ),
			new GUIContent( "Lens Starburst" )
		};

		private static readonly GUIContent[] s_sliderLabels =
		{
			new GUIContent( "Source Downscale" ),
			new GUIContent( "Threshold" ),
			new GUIContent( "Bloom Downscale" ),
			new GUIContent( "Bloom Intensity" )
		};

		private static readonly float[] s_sliderMin = { 0f, 0f, 0f, 0f };
		private static readonly float[] s_sliderMax = { 2f, 3f, 6f, 10f };
		private static readonly bool[] s_sliderWholeNumbers = { true, false, true, false };

		// @diogo: Whole number sliders step once per gamepad push, not once per frame.
		private static readonly bool[] s_sliderSingleStep = { true, false, true, false };

		private static readonly GUIContent s_quitLabel = new GUIContent( "X" );

		public Volume volume;

		// @diogo: Both were hidden in the scene the uGUI panel shipped with.
		public bool showFrameRate = false;
		public bool showQuitButton = false;

		// @diogo: True while a press that began on the UI is held or a control is dragged, so the
		// scene does not treat it as a camera drag. A drag that began elsewhere keeps turning the
		// camera over a panel.
		public static bool IsPointerCaptured { get; private set; }

		private Camera m_camera;
		private AmplifyBloomInstance m_instance;

		// @diogo: The volume's runtime copy of the profile, never the shared asset. Taking it
		// instantiates the copy, which is why it is only taken here, in play mode.
		private AmplifyBloomProfile m_profile;

		private readonly bool[] m_toggleValues = new bool[ TOGGLE_COUNT ];
		private readonly float[] m_sliderValues = new float[ SLIDER_COUNT ];

		private bool m_gamePadMode = false;

		private int m_currentOption = 0;

		private int m_lastAxisValue = 0;
		private bool m_slideLatched = false;

		private float startingLensFlareIntensity;
		private float startingLensGlareIntensity;
		private float startingLensDirtIntensity;
		private float startingLensStarburstIntensity;

		private float m_fpsAccum = 0; // FPS accumulated over the interval
		private int m_fpsFrames = 0; // Frames drawn over the interval
		private float m_fpsTimeLeft = FPS_UPDATE_INTERVAL; // Left time for current interval
		private Color m_fpsColor = FPS_GOOD_COLOR;
		private bool m_fpsColorDirty = true;
		private readonly GUIContent m_fpsContent = new GUIContent( "-- FPS" );

		// @diogo: Styles can only come from the skin inside OnGUI, so they are built on first call.
		private GUIStyle m_toggleStyle;
		private GUIStyle m_labelStyle;
		private GUIStyle m_quitStyle;
		private GUIStyle m_fpsStyle;

		private float m_scale = 1f;
		private Matrix4x4 m_matrix = Matrix4x4.identity;
		private int m_layoutWidth = -1;
		private int m_layoutHeight = -1;
		private bool m_layoutQuitButton;

		private bool m_pressStartedOnUI;

		private Rect m_leftPanel;
		private Rect m_rightPanel;
		private Rect m_fpsPanel;
		private Rect m_quitRect;
		private readonly Rect[] m_toggleRects = new Rect[ TOGGLE_COUNT ];
		private readonly Rect[] m_sliderLabelRects = new Rect[ SLIDER_COUNT ];
		private readonly Rect[] m_sliderRects = new Rect[ SLIDER_COUNT ];
		private readonly Rect[] m_trackRects = new Rect[ SLIDER_COUNT ];
		private readonly Rect[] m_selectionRects = new Rect[ OPTION_COUNT ];

		void Awake()
		{
			IsPointerCaptured = false;

			m_camera = Camera.main;
		#if UNITY_EDITOR
			if ( PlayerSettings.colorSpace == ColorSpace.Gamma )
			{
				Debug.LogWarning("Detected Gamma Color Space. For better visual results please switch to Linear Color Space by going to Player Settings > Other Settings > Rendering Path > Color Space > Linear.");
			}

			if ( !m_camera.allowHDR )
			{
				Debug.LogWarning( "Detected LDR on camera. For better visual results please switch to HDR by hitting the HDR toggle on the Camera component." );
			}
		#endif

			m_instance = m_camera.GetComponent<AmplifyBloomInstance>();

			if ( volume == null || !volume.profile.TryGet( out m_profile ) )
			{
				Debug.LogError( "The Volume assigned to the UI holds no Amplify Bloom override.", this );
				enabled = false;
				return;
			}

			startingLensFlareIntensity = m_profile.lensFlareIntensity.value;
			startingLensGlareIntensity = m_profile.lensGlareIntensity.value;
			startingLensDirtIntensity = m_profile.lensDirtIntensity.value;
			startingLensStarburstIntensity = m_profile.lensStarburstIntensity.value;

			m_toggleValues[ TOGGLE_BLOOM ] = m_profile.active;
			m_toggleValues[ TOGGLE_HIGH_PRECISION ] = ( m_instance.Precision != PrecisionMode.Low );
			m_toggleValues[ TOGGLE_UPSCALE_TYPE ] = ( m_instance.UpscaleQuality == UpscaleQualityEnum.Realistic );
			m_toggleValues[ TOGGLE_TEMPORAL_FILTER ] = m_instance.TemporalFilteringActive;
			m_toggleValues[ TOGGLE_BOKEH ] = m_profile.bokehFilterEnabled.value;
			m_toggleValues[ TOGGLE_LENS_FLARE ] = m_profile.lensFlareIntensity.value > 0;
			m_toggleValues[ TOGGLE_LENS_GLARE ] = m_profile.lensGlareIntensity.value > 0;
			m_toggleValues[ TOGGLE_LENS_DIRT ] = m_profile.lensDirtIntensity.value > 0;
			m_toggleValues[ TOGGLE_LENS_STARBURST ] = m_profile.lensStarburstIntensity.value > 0;

			m_sliderValues[ SLIDER_THRESHOLD_SIZE ] = ( float ) m_instance.MainThresholdSize;
			m_sliderValues[ SLIDER_THRESHOLD ] = m_profile.threshold.value;
			m_sliderValues[ SLIDER_DOWNSCALE_AMOUNT ] = m_profile.downsampleCount.value;
			m_sliderValues[ SLIDER_INTENSITY ] = m_profile.intensity.value;

			m_gamePadMode = UrbanNightInput.GamepadConnected;
		}

		void OnDisable()
		{
			IsPointerCaptured = false;
			m_pressStartedOnUI = false;
		}

		public void OnQuitButton()
		{
			Application.Quit();
		}

		private bool IsOptionInteractable( int option )
		{
			return option == TOGGLE_BLOOM || m_toggleValues[ TOGGLE_BLOOM ];
		}

		private void SetToggle( int toggle, bool value )
		{
			if ( m_toggleValues[ toggle ] == value )
				return;

			m_toggleValues[ toggle ] = value;

			switch ( toggle )
			{
				case TOGGLE_BLOOM: m_profile.active = value; break;
				case TOGGLE_HIGH_PRECISION: m_instance.Precision = value ? PrecisionMode.Medium : PrecisionMode.Low; break;
				case TOGGLE_UPSCALE_TYPE: m_instance.UpscaleQuality = ( value ) ? UpscaleQualityEnum.Realistic : UpscaleQualityEnum.Natural; break;
				case TOGGLE_TEMPORAL_FILTER: m_instance.TemporalFilteringActive = value; break;
				case TOGGLE_BOKEH: m_profile.bokehFilterEnabled.value = value; break;
				case TOGGLE_LENS_FLARE: m_profile.lensFlareIntensity.value = value ? startingLensFlareIntensity : 0; break;
				case TOGGLE_LENS_GLARE: m_profile.lensGlareIntensity.value = value ? startingLensGlareIntensity : 0; break;
				case TOGGLE_LENS_DIRT: m_profile.lensDirtIntensity.value = value ? startingLensDirtIntensity : 0; break;
				case TOGGLE_LENS_STARBURST: m_profile.lensStarburstIntensity.value = value ? startingLensStarburstIntensity : 0; break;
			}
		}

		private void SetSlider( int slider, float value )
		{
			value = Mathf.Clamp( value, s_sliderMin[ slider ], s_sliderMax[ slider ] );
			if ( s_sliderWholeNumbers[ slider ] )
			{
				value = Mathf.Round( value );
			}

			if ( m_sliderValues[ slider ] == value )
				return;

			m_sliderValues[ slider ] = value;

			switch ( slider )
			{
				case SLIDER_THRESHOLD_SIZE: m_instance.MainThresholdSize = ( MainThresholdSizeEnum ) value; break;
				case SLIDER_THRESHOLD: m_profile.threshold.value = value; break;
				case SLIDER_DOWNSCALE_AMOUNT: m_profile.downsampleCount.value = ( int ) value; break;
				case SLIDER_INTENSITY: m_profile.intensity.value = value; break;
			}
		}

		private void UpdateGamepad()
		{
			Vector2 stick = UrbanNightInput.GamepadStick;

			int axisValue = ( int ) stick.y;
			if ( axisValue != m_lastAxisValue )
			{
				m_lastAxisValue = axisValue;

				if ( axisValue == 1 )
				{
					m_currentOption = ( m_currentOption + 1 ) % OPTION_COUNT;
				}
				else if ( axisValue == -1 )
				{
					m_currentOption = ( m_currentOption == 0 ) ? ( OPTION_COUNT - 1 ) : ( m_currentOption - 1 );
				}
			}

			bool interactable = IsOptionInteractable( m_currentOption );

			if ( UrbanNightInput.GamepadSubmitPressed && interactable && m_currentOption < TOGGLE_COUNT )
			{
				SetToggle( m_currentOption, !m_toggleValues[ m_currentOption ] );
			}

			float slideValue = stick.x;
			if ( Mathf.Abs( slideValue ) > 0 )
			{
				int slider = m_currentOption - TOGGLE_COUNT;
				if ( interactable && slider >= 0 && !( s_sliderSingleStep[ slider ] && m_slideLatched ) )
				{
					m_slideLatched = true;

					if ( s_sliderWholeNumbers[ slider ] )
					{
						SetSlider( slider, m_sliderValues[ slider ] + ( slideValue > 0 ? 1 : -1 ) );
					}
					else
					{
						SetSlider( slider, m_sliderValues[ slider ] + slideValue * Time.deltaTime );
					}
				}
			}
			else
			{
				m_slideLatched = false;
			}
		}

		private void UpdateFrameRate()
		{
			m_fpsTimeLeft -= Time.deltaTime;
			m_fpsAccum += Time.timeScale / Time.deltaTime;
			++m_fpsFrames;
			if ( m_fpsTimeLeft <= 0.0 )
			{
				float fps = m_fpsAccum / m_fpsFrames;
				m_fpsContent.text = System.String.Format( System.Globalization.CultureInfo.InvariantCulture, "{0:F2} FPS", fps );

				if ( fps < 30 )
					m_fpsColor = FPS_BAD_COLOR;
				else if ( fps < 50 )
					m_fpsColor = FPS_LOW_COLOR;
				else
					m_fpsColor = FPS_GOOD_COLOR;
				m_fpsColorDirty = true;

				m_fpsTimeLeft = FPS_UPDATE_INTERVAL;
				m_fpsAccum = 0.0F;
				m_fpsFrames = 0;
			}
		}

		void Update()
		{
			UpdateFrameRate();

			if ( m_gamePadMode )
			{
				UpdateGamepad();
			}

			if ( UrbanNightInput.QuitPressed )
			{
				OnQuitButton();
			}

			if ( UrbanNightInput.DigitPressed( 0 ) )
			{
				m_camera.orthographic = !m_camera.orthographic;
			}

			if ( UrbanNightInput.DigitPressed( 1 ) )
			{
				SetToggle( TOGGLE_BLOOM, !m_toggleValues[ TOGGLE_BLOOM ] );
			}

			if ( m_toggleValues[ TOGGLE_BLOOM ] )
			{
				// @diogo: Keys 2 to 6 map to the toggles from Bokeh Filter to Lens Starburst.
				for ( int digit = 2; digit <= 6; digit++ )
				{
					if ( UrbanNightInput.DigitPressed( digit ) )
					{
						int toggle = TOGGLE_BOKEH + digit - 2;
						SetToggle( toggle, !m_toggleValues[ toggle ] );
					}
				}
			}
		}

		private void BuildStyles()
		{
			m_toggleStyle = new GUIStyle( GUI.skin.toggle );
			m_toggleStyle.fontSize = 12;

			m_labelStyle = new GUIStyle( GUI.skin.label );
			m_labelStyle.fontSize = 12;
			m_labelStyle.alignment = TextAnchor.MiddleLeft;

			m_quitStyle = new GUIStyle( GUI.skin.button );
			m_quitStyle.fontSize = 12;

			m_fpsStyle = new GUIStyle( GUI.skin.label );
			m_fpsStyle.fontSize = 14;
			m_fpsStyle.fontStyle = FontStyle.Bold;
			m_fpsStyle.alignment = TextAnchor.MiddleCenter;
		}

		// @diogo: Rects are rebuilt only when the screen size changes, not on every event.
		private void BuildLayout()
		{
			m_layoutWidth = Screen.width;
			m_layoutHeight = Screen.height;
			m_layoutQuitButton = showQuitButton;

			m_scale = Mathf.Max( Screen.height / REFERENCE_HEIGHT * BASE_SCALE, 0.01f );
			m_matrix = Matrix4x4.Scale( new Vector3( m_scale, m_scale, 1f ) );
			float width = Screen.width / m_scale;

			m_leftPanel = new Rect( MARGIN, MARGIN, TOGGLE_WIDTH + PADDING * 2, TOGGLE_COUNT * ROW_HEIGHT + PADDING * 2 );
			for ( int i = 0; i < TOGGLE_COUNT; i++ )
			{
				m_toggleRects[ i ] = new Rect( m_leftPanel.x + PADDING, m_leftPanel.y + PADDING + i * ROW_HEIGHT, TOGGLE_WIDTH, ROW_HEIGHT );
				m_selectionRects[ i ] = m_toggleRects[ i ];
			}

			m_fpsPanel = new Rect( MARGIN, m_leftPanel.yMax + GAP, FPS_WIDTH, ROW_HEIGHT + 4 );

			m_quitRect = new Rect( width - MARGIN - QUIT_SIZE, MARGIN, QUIT_SIZE, QUIT_SIZE );

			float rowWidth = SLIDER_LABEL_WIDTH + GAP + SLIDER_WIDTH;
			float panelWidth = rowWidth + PADDING * 2;
			float panelHeight = ( SLIDER_COUNT - 1 ) * SLIDER_ROW_PITCH + ROW_HEIGHT + PADDING * 2;
			float rightEdge = showQuitButton ? m_quitRect.x - GAP : width - MARGIN;
			m_rightPanel = new Rect( rightEdge - panelWidth, MARGIN, panelWidth, panelHeight );
			for ( int i = 0; i < SLIDER_COUNT; i++ )
			{
				float x = m_rightPanel.x + PADDING;
				float y = m_rightPanel.y + PADDING + i * SLIDER_ROW_PITCH;
				m_sliderLabelRects[ i ] = new Rect( x, y, SLIDER_LABEL_WIDTH, ROW_HEIGHT );
				m_sliderRects[ i ] = new Rect( x + SLIDER_LABEL_WIDTH + GAP, y + ( ROW_HEIGHT - SLIDER_HEIGHT ) * 0.5f, SLIDER_WIDTH, SLIDER_HEIGHT );
				m_trackRects[ i ] = new Rect( m_sliderRects[ i ].x, y + ( ROW_HEIGHT - TRACK_HEIGHT ) * 0.5f, SLIDER_WIDTH, TRACK_HEIGHT );
				m_selectionRects[ TOGGLE_COUNT + i ] = new Rect( x, y, rowWidth, ROW_HEIGHT );
			}
		}

		void OnGUI()
		{
			if ( m_toggleStyle == null )
			{
				BuildStyles();
			}

			if ( m_layoutWidth != Screen.width || m_layoutHeight != Screen.height || m_layoutQuitButton != showQuitButton )
			{
				BuildLayout();
			}

			Event currentEvent = Event.current;

			// @diogo: Read before the matrix is applied; the panels are tested in scaled space.
			Vector2 pointer = currentEvent.mousePosition / m_scale;

			Matrix4x4 previousMatrix = GUI.matrix;
			Color previousColor = GUI.color;
			bool previousEnabled = GUI.enabled;

			GUI.matrix = m_matrix;
			GUI.enabled = true;

			GUI.color = PANEL_COLOR;
			GUI.DrawTexture( m_leftPanel, Texture2D.whiteTexture );
			GUI.DrawTexture( m_rightPanel, Texture2D.whiteTexture );
			if ( showFrameRate )
			{
				GUI.DrawTexture( m_fpsPanel, Texture2D.whiteTexture );
			}

			if ( m_gamePadMode )
			{
				GUI.color = SELECTION_COLOR;
				GUI.DrawTexture( m_selectionRects[ m_currentOption ], Texture2D.whiteTexture );
			}

			GUI.color = Color.white;

			bool bloomOn = m_toggleValues[ TOGGLE_BLOOM ];
			for ( int i = 0; i < TOGGLE_COUNT; i++ )
			{
				// @diogo: Everything but the Bloom toggle is disabled while the effect is off.
				GUI.enabled = ( i == TOGGLE_BLOOM ) || bloomOn;
				bool value = GUI.Toggle( m_toggleRects[ i ], m_toggleValues[ i ], s_toggleLabels[ i ], m_toggleStyle );
				if ( value != m_toggleValues[ i ] )
				{
					SetToggle( i, value );
				}
			}

			GUI.enabled = bloomOn;
			for ( int i = 0; i < SLIDER_COUNT; i++ )
			{
				GUI.Label( m_sliderLabelRects[ i ], s_sliderLabels[ i ], m_labelStyle );

				float shown = Mathf.Clamp( m_sliderValues[ i ], s_sliderMin[ i ], s_sliderMax[ i ] );
				GUI.color = TRACK_COLOR;
				GUI.DrawTexture( m_trackRects[ i ], Texture2D.whiteTexture );
				GUI.color = Color.white;

				float value = GUI.HorizontalSlider( m_sliderRects[ i ], shown, s_sliderMin[ i ], s_sliderMax[ i ] );
				if ( value != shown )
				{
					SetSlider( i, value );
				}
			}

			GUI.enabled = true;
			if ( showQuitButton && GUI.Button( m_quitRect, s_quitLabel, m_quitStyle ) )
			{
				OnQuitButton();
			}

			if ( showFrameRate )
			{
				if ( m_fpsColorDirty )
				{
					m_fpsStyle.normal.textColor = m_fpsColor;
					m_fpsColorDirty = false;
				}
				GUI.Label( m_fpsPanel, m_fpsContent, m_fpsStyle );
			}

			GUI.matrix = previousMatrix;
			GUI.color = previousColor;
			GUI.enabled = previousEnabled;

			// @diogo: Settled on the press itself, so a drag keeps the owner it started with. The
			// release is read raw so it lands even when it happens away from every control.
			if ( currentEvent.type == EventType.MouseDown )
			{
				m_pressStartedOnUI = m_leftPanel.Contains( pointer ) || m_rightPanel.Contains( pointer )
					|| ( showFrameRate && m_fpsPanel.Contains( pointer ) )
					|| ( showQuitButton && m_quitRect.Contains( pointer ) );
			}
			else if ( currentEvent.rawType == EventType.MouseUp )
			{
				m_pressStartedOnUI = false;
			}

			IsPointerCaptured = m_pressStartedOnUI || GUIUtility.hotControl != 0;
		}
	}
}