Amplify Bloom - Universal Render Pipeline

  This folder holds the Universal Render Pipeline package of Amplify Bloom. It needs the
  Engine folder next to it. The Readme beside that folder covers what is common to every
  pipeline, this one covers what is specific to Universal.

Setup

  1) Add the 'Amplify Bloom' renderer feature to the Universal Renderer asset your
     cameras use
  2) On a Volume profile, press 'Add Override' and pick 'Post-processing/Amplify Bloom'
  3) Enable Intensity and raise it above zero

Per-camera Settings

  The volume stack is global, so every camera rendering through a Universal Renderer that
  carries the feature renders the effect once an override is active. To keep a specific
  camera out of it, have it render through a separate renderer without the feature.

Troubleshooting

  If nothing renders at all, the feature is most likely missing from every Universal
  Renderer. The Amplify Bloom volume override and Amplify Bloom Instance inspectors both
  warn when that is the case.

Sample

  Samples/UrbanNight/UrbanNight.unity is the Urban Night demo scene set up for this
  pipeline: a global Volume holds the 'UrbanNight Volume Profile' override and the camera
  carries an Amplify Bloom Instance plus a UI that toggles the effect and its lens
  features and tweaks the main settings in play mode. The scene renders through whatever
  Universal Renderer the project uses, so step 1 above still applies to it. The camera
  turns Depth Texture on for itself, which the Bokeh filter needs, whatever the Universal
  Pipeline asset says.

Documentation

  Please refer to the following website for an up-to-date online manual:

    https://wiki.amplify.pt/index.php?title=Unity_Products:Amplify_Bloom_URP/Manual
