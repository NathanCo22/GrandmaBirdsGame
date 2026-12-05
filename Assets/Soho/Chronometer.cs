
using UnityEngine;
using UnityEngine.Events;

public class Chronometer : MonoBehaviour
{
    public float currentTime = 0f;

    public bool isRunning = false;

    public UnityEvent onStart;
    public UnityEvent onRestart;
    public UnityEvent onStop;

    private void Update()
    {
        if (isRunning)
        {
            currentTime += Time.deltaTime;
        }
    }

    public void StartChronometer()
    {
        if (isRunning)
            return;

        isRunning = true;
        onStart?.Invoke();
    }

    public void RestartChronometer()
    {
        currentTime = 0f;
        isRunning = true;

        onRestart?.Invoke();
    }

    public void StopChronometer()
    {
        if (!isRunning)
            return;

        isRunning = false;
        onStop?.Invoke();
    }

    public void ResetChronometer()
    {
        currentTime = 0f;
    }
}
