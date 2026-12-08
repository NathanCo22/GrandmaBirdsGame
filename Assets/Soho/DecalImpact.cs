using UnityEngine;

public class DecalImpact : MonoBehaviour
{
    //public GameObject decalPrefab;
    public float maxDistance = 100f;

    void Update()
    {

    }

    public void ShootDecal(GameObject decalPrefab)
    {
        Ray ray = Camera.main.ScreenPointToRay(Input.mousePosition);
        RaycastHit hit;

        if (Physics.Raycast(ray, out hit, maxDistance))
        {
            GameObject newDecal = Instantiate(decalPrefab, hit.point + (hit.normal * 0.01f), Quaternion.identity);

            newDecal.transform.rotation = Quaternion.LookRotation(-hit.normal);

        }
    }
}
