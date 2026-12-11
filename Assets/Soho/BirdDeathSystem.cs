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

    public Transform decalShooter;

    [Tooltip("Duration of time you have to watch the bird suffer. ")]
    public float deathScreenDuration = 2f;

    public int reincarnationWaitTime = 1;

    [Tooltip("Effects that play EVERYTIMES. ")]
    public UnityEvent UniversalDeathEffects;

    public UnityEvent OnRespawnEffects;

    public UnityEvent OnWin;

    public void Die()
    {
        bird.StopMovement(deathScreenDuration + reincarnationWaitTime);

        UniversalDeathEffects.Invoke();

        StartCoroutine(Transition(respawnPoint));

    }

    IEnumerator Transition(Transform respawnpoint)
    {
        yield return new WaitForSeconds(deathScreenDuration);

        yield return StartCoroutine(fadeScreen.FadeOut());

        yield return new WaitForSeconds(reincarnationWaitTime/2);

        

        bird.Respawn(respawnPoint);

        bird.StopMovement(1);

        yield return new WaitForSeconds(reincarnationWaitTime/2);

        OnRespawnEffects.Invoke();

        yield return StartCoroutine(fadeScreen.FadeIn());
    }
    public void ShootDecal(GameObject decalPrefab)
    {
        Ray ray = new Ray(decalShooter.position, transform.forward);
        RaycastHit hit;

        if (Physics.Raycast(ray, out hit, 1000))
        {
            GameObject newDecal = Instantiate(decalPrefab, hit.point + (hit.normal * 0.01f), Quaternion.identity);

            newDecal.transform.rotation = Quaternion.LookRotation(-hit.normal);

        }
    }

    public void Win()
    {
        StartCoroutine(EndTransition());
    }

    IEnumerator EndTransition()
    {
        OnWin.Invoke();
        yield return StartCoroutine(fadeScreen.FadeOutEnd());
    }
}
