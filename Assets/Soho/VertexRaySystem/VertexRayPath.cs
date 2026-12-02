using UnityEngine;

public enum RayPathType
{
    Straight,
    Curved,
    Animated
}

[System.Serializable]
public class RayPathSettings
{
    public RayPathType pathType = RayPathType.Straight;

    [Min(1)]
    public int subdivisions = 8;

    [Header("Curve")]
    public float curveStrength = 0.25f;

    [Header("Animation")]
    public float noiseAmplitude = 0.2f;
    public float noiseFrequency = 2f;
    public float animationSpeed = 1f;
}

public static class VertexRayPath
{
    public static Vector3[] Generate( Vector3 start, Vector3 end, RayPathSettings settings, float time, int seed)
    {
        int count = settings.subdivisions + 1;

        Vector3[] points = new Vector3[count];

        Vector3 direction = end - start;
        float distance = direction.magnitude;

        if (distance < 0.0001f)
        {
            for (int i = 0; i < count; i++) points[1] = start;

            return points;
        }

        direction /= distance;

        Vector3 reference = Vector3.up;

        if (Mathf.Abs(Vector3.Dot(direction, reference)) > 0.99f) reference = Vector3.right;

        Vector3 side = Vector3.Cross(direction, reference).normalized;
        Vector3 up = Vector3.Cross(direction, side).normalized;

        Vector3 control1 = Vector3.Lerp(start, end,0.33f) + up * distance * settings.curveStrength;

        Vector3 control2 = Vector3.Lerp(start, end, 0.66f) + up * distance * settings.curveStrength;

        for (int i = 0; i < count; i++)
        {
            float t = i / (float)settings.subdivisions;
            Vector3 point;

            if (settings.pathType == RayPathType.Straight)
            {
                point = Vector3.Lerp(start, end, t);
            }
            else
            {
                float oneMinusT = 1f - t;

                point = oneMinusT * oneMinusT * oneMinusT * start +
                    3f * oneMinusT * oneMinusT * t * control1 +
                    3f * oneMinusT * t * t * control2 +
                    t * t * t * end;
            }

            if (settings.pathType == RayPathType.Animated)
            {
                float noiseTime = time * settings.animationSpeed;

                float noiseX = Mathf.PerlinNoise( seed * 0.1f, t * settings.noiseFrequency + noiseTime) - 0.5f;

                float noiseY = Mathf.PerlinNoise( seed * 0.2f, t * settings.noiseFrequency + noiseTime + 50f) - 0.5f;

                Vector3 offset = side * noiseX + up * noiseY;

                // Keep endpoints attached
                float envelope = Mathf.Sin(t * Mathf.PI);

                point += offset * settings.noiseAmplitude * envelope;
            }
            points[i] = point;
        }
        return points;
    }
}
