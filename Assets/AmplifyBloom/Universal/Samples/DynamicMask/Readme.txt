Amplify Bloom - Dynamic Mask (Universal Render Pipeline)

  This sample limits Amplify Bloom to part of the screen with a mask texture.
  DynamicMask.unity shows two cubes, CubeRed and CubeBlue, and only lets bloom
  through on the blue one, which carries a Dynamic Mask Target component.

Setup (required before pressing Play)

  The only requirement is the 'Amplify Bloom' renderer feature on the Universal
  Renderer asset your cameras use. Opening the scene offers to set the project up
  for you (the pipeline asset, the feature and Linear color space): press Fix in
  the dialog.

  The mask itself needs no renderer feature, and the Render Color Mask component asks
  the pipeline for the camera depth texture on its own, so Depth Texture can stay off
  on the Universal Pipeline asset.

How It Works

  The mask is a texture the size of the camera view: where it is white bloom goes through,
  where it is black it is held back. It is handed to the Mask Texture of the Amplify Bloom
  volume override, in play mode, on the volume's runtime copy of the profile.

  The Main Camera carries a Render Color Mask component, which owns the mask texture and
  hands it to the volume. It also adds the mask pass to its own camera's render, right
  before Amplify Bloom: every object carrying a Dynamic Mask Target component, and its
  children, is drawn through the ColorMask shader, and each of their pixels is tested
  against the camera depth texture, so whatever hides them keeps them out of the mask.
  CubeBlue carries one, and the component can be added to any object, at runtime as well.

  Invert Mask on the Render Color Mask component swaps the two colors. The scene has it
  on, so only the objects carrying a Dynamic Mask Target bloom.
