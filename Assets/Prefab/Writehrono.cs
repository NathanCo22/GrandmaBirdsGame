using UnityEngine;
using UnityEngine.UI;

public class Writehrono : MonoBehaviour
{

    public Chronometer chrono;
    public Text ChronoValue;

    private void UpdateChrono()
    {
        float tTime = chrono.currentTime;
        ChronoValue.text = $"{tTime}";
    }

    private void Update()
    {
        UpdateChrono();
    }

}
