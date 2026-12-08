using UnityEngine;
using System.Collections;
using UnityEngine.Pool;
using UnityEngine.Rendering.Universal;


public class DecalSpawner : MonoBehaviour
{
    IObjectPool<DecalProjector> decalpool;

    public Material decalMat;
    public LayerMask decalLayers = +1;
    public Vector3 decalSize = new Vector3(0.5f, 0.5f, 0.5f);
    public float fadeDuration = 5f;

    public float maxHitDistance = 1f;
    Camera cam;

    void Start()
    {
        cam = Camera.main;

        decalpool = new ObjectPool<DecalProjector>(createFunc: () =>
        {
            GameObject go = new GameObject("DecalProjector");
            DecalProjector dp = go.AddComponent<DecalProjector>();
            dp.material = decalMat;
            dp.fadeFactor = 1f;
            dp.fadeScale = 0.95f;
            return dp;
        },
        actionOnGet: dp => dp.gameObject.SetActive(true),
        actionOnRelease: dp => dp.gameObject.SetActive(false),
        actionOnDestroy: dp => Destroy(dp.gameObject),
        collectionCheck: false,
        defaultCapacity: 10,
        maxSize: 20
        );
    }

    public void Impact()
    {

        //SpawnDecal(Physics.Raycast(transform.position, transform.forward, out RaycastHit hit, maxHitDistance, decalLayers, QueryTriggerInteraction.Ignore));
    }

    public void SpawnDecal()
    {
        if (Physics.Raycast(transform.position, transform.forward, out RaycastHit hit, maxHitDistance, decalLayers, QueryTriggerInteraction.Ignore))
        {

            DecalProjector projector = decalpool.Get();

            projector.transform.position = hit.point + hit.normal * 0.01f;

            Quaternion normalRotaton = Quaternion.LookRotation(-hit.normal, Vector3.up);
            Quaternion randomROtation = Quaternion.Euler(0, 0, Random.Range(0f, 360f));
            projector.transform.rotation = normalRotaton * randomROtation;

            projector.size = decalSize;

        }  
    }


}
