using UnityEngine;
using UnityEngine.UI;

public class DeathCount : MonoBehaviour
{

    public float deathNumber = 0;
    public Text DeeathValue;

    public void AddDeath()
    {
        deathNumber = deathNumber + 1;
    }
    private void UpdateChrono()
    {
        DeeathValue.text = $"{deathNumber}";
    }

    private void Update()
    {
        UpdateChrono();
    }
  

}
