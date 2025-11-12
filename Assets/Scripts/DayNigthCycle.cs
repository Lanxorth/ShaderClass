using UnityEngine;

public class DayNightCycle : MonoBehaviour
{
    [Header("Cycle Settings")]
    [Tooltip("Durée d'un cycle complet (jour + nuit) en secondes.")]
    public float dayLengthInSeconds = 120f;

    [Tooltip("Heure de départ du cycle (0 = minuit, 0.25 = 6h, 0.5 = midi, 0.75 = 18h).")]
    [Range(0f, 1f)]
    public float startTime = 0.25f;

    public bool rotateLight = true;

    [Header("Light Settings")]
    public Light sun;
    public Gradient sunColor;
    public AnimationCurve sunIntensity;

    [Header("Ambient Light Settings")]
    public Gradient ambientColor; // Couleur globale de l’ambiance (nuit bleue, jour blanc)

    [Header("Skybox Settings (optionnel)")]
    public Material skyboxMaterial;
    public Gradient skyTint;
    public Gradient groundColor;

    [Header("Debug")]
    [Range(0f, 1f)]
    public float timeOfDay;

    private void Start()
    {
        timeOfDay = startTime;
    }

    private void Update()
    {
        timeOfDay += Time.deltaTime / dayLengthInSeconds;
        if (timeOfDay >= 1f)
            timeOfDay = 0f;

        UpdateLighting(timeOfDay);
    }

    void UpdateLighting(float time)
    {
        if (rotateLight && sun != null)
        {
            float sunAngle = (time * 360f) - 90f;
            sun.transform.rotation = Quaternion.Euler(sunAngle, 170f, 0);
        }

        // Couleur et intensité du soleil
        if (sun != null)
        {
            sun.color = sunColor.Evaluate(time);
            sun.intensity = sunIntensity.Evaluate(time);
        }

        // Lumière ambiante bleutée la nuit
        RenderSettings.ambientLight = ambientColor.Evaluate(time);

        // Skybox optionnelle
        if (skyboxMaterial != null)
        {
            skyboxMaterial.SetColor("_SkyTint", skyTint.Evaluate(time));
            skyboxMaterial.SetColor("_GroundColor", groundColor.Evaluate(time));
        }
    }
}
