using System.Collections;
using UnityEngine;
using UnityEngine.UI;

public class FadeManager : MonoBehaviour
{
    public Image fadeImage;
    public float duration = 1f;

    /*void Awake()
    {
        DontDestroyOnLoad(gameObject);
    }*/
    public IEnumerator FadeOut()
    {
        float t = 0;

        while (t < duration)
        {
            t += Time.deltaTime;
            float alpha = t / duration;
            fadeImage.color = new Color(0, 0, 0, alpha);
            yield return null;
        }
    }

    public IEnumerator FadeIn()
    {
        float t = duration;

        while (t > 0)
        {
            t -= Time.deltaTime;
            float alpha = t / duration;
            fadeImage.color = new Color(0, 0, 0, alpha);
            yield return null;
        }
    }
}