using System.Collections;
using Unity.VectorGraphics;
using UnityEngine;
using UnityEngine.Events;
using UnityEngine.SceneManagement;
using Yousset;

public class BirdDeathSystem : MonoBehaviour
{
    public static BirdDeathSystem instance;
    public FadeManager fadeScreen;

    public BirdController bird;
    public Transform respawnPoint;

    [Tooltip("Duration of time you have to watch the bird suffer. ")]
    public float deathScreenDuration = 2f;

    public int reincarnationWaitTime = 1;

    [Tooltip("Effects that play EVERYTIMES. ")]
    public UnityEvent UniversalDeathEffects;

    public void Die()
    {
        bird.StopMovement(deathScreenDuration*2);

        UniversalDeathEffects.Invoke();

        StartCoroutine(Transition(respawnPoint));

    }

    IEnumerator Transition(Transform respawnpoint)
    {
        yield return new WaitForSeconds(deathScreenDuration);

        yield return StartCoroutine(fadeScreen.FadeOut());

        yield return new WaitForSeconds(reincarnationWaitTime/2);

        bird.Respawn(respawnPoint);

        yield return new WaitForSeconds(reincarnationWaitTime/2);

        yield return StartCoroutine(fadeScreen.FadeIn());
    }

}
