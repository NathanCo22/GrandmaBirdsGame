using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Rendering;

public enum RayGeometryType
{
    Ribbon,
    Cylinder
}

[System.Serializable]
public class RayGeometrySettings
{
    public RayGeometryType geometryType = RayGeometryType.Ribbon;

    [Header("Ribbon")]
    [Min(0.001f)]
    public float ribbonWidth = 0.025f;

    [Header("Cylinder")]
    [Min(3)]
    public int radialSegments = 8;

    [Min(0.001f)]
    public float cylinderRadius = 0.025f;
}

public static class VertexRayMeshBuilder
{
    public static Mesh Build( List<Vector3[]> paths, RayGeometrySettings settings, bool dynamicMesh, Mesh mesh = null)
    {
        List<Vector3> vertices = new();
        List<Vector3> normals = new();
        List<Vector2> uvs = new();
        List<int> triangles = new();

        foreach (Vector3[] path in paths)
        {
            if (path == null || path.Length < 2)
                continue;

            if (settings.geometryType == RayGeometryType.Ribbon)
            {
                BuildRibbon( path, settings, vertices, normals, uvs, triangles);
            }
            else
            {
                BuildCylinder( path, settings, vertices, normals, uvs, triangles);
            }
        }

        if (mesh == null)
        {
            mesh = new Mesh();
            mesh.name = "Vertex Ray Generated Mesh";

            if (dynamicMesh) mesh.MarkDynamic();
        }
        else
        {
            mesh.Clear();
        }

        if (vertices.Count > 65535 && mesh.indexFormat != IndexFormat.UInt32)
        {
            mesh.indexFormat = IndexFormat.UInt32;
        }

        mesh.SetVertices(vertices);
        mesh.SetNormals(normals);
        mesh.SetUVs(0, uvs);
        mesh.SetTriangles(triangles, 0);
        mesh.RecalculateBounds();

        return mesh;
    }

    private static void BuildRibbon( Vector3[] path, RayGeometrySettings settings, List<Vector3> vertices, List<Vector3> normals, List<Vector2> uvs, List<int> triangles)
    {
        int baseIndex = vertices.Count;

        for (int i = 0; i < path.Length; i++)
        {
            Vector3 tangent = GetTangent(path, i);

            Vector3 reference = Vector3.up;

            if (Mathf.Abs(Vector3.Dot(tangent, reference)) > 0.99f) reference = Vector3.right;

            Vector3 side = Vector3.Cross( tangent, reference).normalized;

            Vector3 faceNormal = Vector3.Cross( side, tangent).normalized;

            Vector3 offset = side * settings.ribbonWidth * 0.5f;

            vertices.Add(path[i] - offset);
            vertices.Add(path[i] + offset);

            normals.Add(faceNormal);
            normals.Add(faceNormal);

            float v = i / (float)(path.Length - 1);

            uvs.Add(new Vector2(0f, v));
            uvs.Add(new Vector2(1f, v));

            if (i < path.Length - 1)
            {
                int current = baseIndex + i * 2;

                // Front face
                triangles.Add(current);
                triangles.Add(current + 2);
                triangles.Add(current + 1);

                triangles.Add(current + 1);
                triangles.Add(current + 2);
                triangles.Add(current + 3);

                // Back face
                triangles.Add(current + 1);
                triangles.Add(current + 2);
                triangles.Add(current);

                triangles.Add(current + 3);
                triangles.Add(current + 2);
                triangles.Add(current + 1);
            }
        }
    }

    private static void BuildCylinder( Vector3[] path, RayGeometrySettings settings, List<Vector3> vertices, List<Vector3> normals, List<Vector2> uvs, List<int> triangles)
    {
        int radial = Mathf.Max(3, settings.radialSegments);
        int baseIndex = vertices.Count;

        Vector3 previousTangent = Vector3.zero;
        Vector3 previousNormal = Vector3.zero;

        for (int i = 0; i < path.Length; i++)
        {
            Vector3 tangent = GetTangent(path, i);

            Vector3 frameNormal;

            if (i == 0)
            {
                Vector3 reference = Vector3.up;

                if (Mathf.Abs(Vector3.Dot(tangent, reference)) > 0.99f)
                    reference = Vector3.right;

                frameNormal = Vector3.Cross( tangent, reference).normalized;
            }
            else
            {
                // Parallel transport:
                // Rotate the previous frame to follow the new tangent.
                Quaternion rotation = Quaternion.FromToRotation( previousTangent, tangent);

                frameNormal = rotation * previousNormal;

                // Re-orthogonalize the frame
                frameNormal = Vector3.ProjectOnPlane( frameNormal, tangent).normalized;
            }

            Vector3 binormal = Vector3.Cross( tangent, frameNormal).normalized;

            for (int j = 0; j < radial; j++)
            {
                float angle = j / (float)radial * Mathf.PI * 2f;

                Vector3 radialDirection = frameNormal * Mathf.Cos(angle) + binormal * Mathf.Sin(angle);

                vertices.Add( path[i] + radialDirection * settings.cylinderRadius);

                normals.Add(radialDirection);

                uvs.Add(new Vector2( j / (float)radial, i / (float)(path.Length - 1)));

                if (i < path.Length - 1)
                {
                    int current = baseIndex + i * radial + j;
                    int next = baseIndex + i * radial + (j + 1) % radial;

                    int nextRing = current + radial;
                    int nextRingNext = next + radial;

                    // Two triangles per quad
                    triangles.Add(current);
                    triangles.Add(next);
                    triangles.Add(nextRing);

                    triangles.Add(next);
                    triangles.Add(nextRingNext);
                    triangles.Add(nextRing);
                }
            }

            previousTangent = tangent;
            previousNormal = frameNormal;
        }
    }

    private static Vector3 GetTangent( Vector3[] path, int index)
    {
        if (index == 0)
            return (path[1] - path[0]).normalized;

        if (index == path.Length - 1)
            return (path[index] - path[index - 1]).normalized;

        return (path[index + 1] - path[index - 1]).normalized;
    }
}
