// Amplify Bloom - Advanced Bloom Post-Effect for Unity
// Copyright (c) Amplify Creations, Lda <info@amplify.pt>

using UnityEngine;

namespace AmplifyBloom.Universal.DynamicMask
{
	// @diogo: Puts the renderers of this object and its children in the bloom mask. They are marked
	// with a rendering layer instead of a GameObject layer, so the project needs no layer or tag
	// set up and objects can be added to the mask at runtime.
	[DisallowMultipleComponent]
	public class DynamicMaskTarget : MonoBehaviour
	{
		// @diogo: The rendering layer reserved for the mask. Rendering layers need no project setup,
		// and the masks of lights only look at the low bits.
		public const uint RenderingLayer = 1u << 31;

		private Renderer[] m_renderers;

		void OnEnable()
		{
			m_renderers = GetComponentsInChildren<Renderer>( true );

			for ( int i = 0; i < m_renderers.Length; i++ )
			{
				m_renderers[ i ].renderingLayerMask |= RenderingLayer;
			}
		}

		void OnDisable()
		{
			if ( m_renderers == null )
			{
				return;
			}

			for ( int i = 0; i < m_renderers.Length; i++ )
			{
				if ( m_renderers[ i ] != null )
				{
					m_renderers[ i ].renderingLayerMask &= ~RenderingLayer;
				}
			}

			m_renderers = null;
		}
	}
}
