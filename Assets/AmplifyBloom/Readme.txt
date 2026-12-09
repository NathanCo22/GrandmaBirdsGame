About

  Amplify Bloom (c) Amplify Creations, Lda. All rights reserved.

  Amplify Bloom is a complete, fast and powerful Bloom Post-Process extension for Unity

  Redistribution of Amplify Bloom is frowned upon. If you want to share the
  software, please refer others to the official download page:

    http://amplify.pt/unity/amplify-bloom

Description

  Amplify Bloom brings industry-level post-process bloom effects into your project.
  Packed with high quality features that can be turned on/off and completely tweaked
  to fulfil your project needs.

Features

  * High-quality
  * High-performance
  * Highly tweakable
  * Bokeh filtering
  * Pseudo Lens Flare with Ghosts and Halos
  * Anamorphic Glare
  * Lens Dirt
  * Lens Starburst
  * Temporal filtering
  * Flickering mitigation
  * Scriptable Render Pipeline support, one package per pipeline

Supported Platforms

  * All platforms

Minimum Requirements

  Software

    Unity 2022.3 LTS

Quick Guide

  Amplify Bloom ships one package per render pipeline, each in its own folder next to
  this file with a Readme of its own that covers the setup steps for that pipeline. Only
  the package of the pipeline the project uses has to be kept. The Engine folder is
  shared by all of them and always stays.

  On every pipeline the effect is driven the same way:

  1) Register the effect with the pipeline, as described in the package's Readme
  2) On a Volume profile, press 'Add Override' and pick 'Post-processing/Amplify Bloom'
  3) Enable Intensity and raise it above zero

Per-camera Settings

  Amplify Bloom Instance is an optional component. Add it to a camera to override that
  camera's upscale quality, threshold size, precision, target texture, debug view and
  temporal filtering. A camera without one renders with the defaults. The Debug view is
  also on the volume override itself, where any setting other than None takes precedence
  over the camera's.

  It is also the replacement for the deprecated Amplify Bloom component, so scenes carried
  over from earlier versions may already have one.

  The volume stack is global, so every camera renders the effect once an override is
  active. To keep a specific camera out of it, use the pipeline's own switch, described in
  the package's Readme.

Troubleshooting

  The effect is skipped while Intensity and every Lens feature intensity are left at zero.

  If nothing renders at all, the effect is most likely not registered with the pipeline.
  The Amplify Bloom volume override and Amplify Bloom Instance inspectors both warn when
  that is the case.

Feedback

  To file error reports, questions or suggestions, you may use
  our feedback form online:

    http://amplify.pt/contact

  Or contact us directly:

    For general inquiries - info@amplify.pt
    For technical support - support@amplify.pt (customers only)

Acknowledgements

  This project was based on previous work by Victor Martins
  https://www.linkedin.com/in/victor-m-037632410/

  HDR Cubemap from No Emotion HDRs website
  http://noemotionhdrs.net/