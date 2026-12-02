
using System.Collections.Generic;
using UnityEngine;

public enum RayGenerationMode
{
    Static,
    Runtime
}

public enum RaycastUpdateMode
{
    EveryFrame,
    Interval,
    Manual
}

[RequireComponent(typeof(MeshFilter))]
public class VertexRayGenerator : MonoBehaviour
{
    [Header("Execution")]
    public RayGenerationMode generationMode = RayGenerationMode.Static;

    public RaycastUpdateMode raycastUpdateMode = RaycastUpdateMode.Interval;

    [Min(0.01f)]
    public float raycastInterval = 0.5f;

    [Header("Raycasting")]
    [Range(0f, 100f)]
    public float samplePercentage = 20f;

    public float rayDistance = 5f;
    public float rayOriginOffset = 0.01f;
    public LayerMask layerMask = ~0;

    [Header("Random")]
    public int randomSeed = 12345;

    [Header("Path Settings")]
    public RayPathSettings pathSettings = new RayPathSettings();

    [Header("Geometry Settings")]
    public RayGeometrySettings geometrySettings = new RayGeometrySettings();

    [Header("Rendering")]
    public Material generatedMaterial;

    // Source mesh data
    private Mesh sourceMesh;

    private Vector3[] sourceVertices;
    private Vector3[] sourceNormals;

    // Stored ray connections
    private List<RayConnection> connections = new List<RayConnection>();

    // Generated paths
    private List<Vector3[]> generatedPaths = new List<Vector3[]>();

    // Generated geometry
    private Mesh generatedMesh;
    private GameObject generatedObject;

    private MeshFilter generatedMeshFilter;
    private MeshRenderer generatedMeshRenderer;

    private float raycastTimer;

    [System.Serializable]
    private struct RayConnection
    {
        public Vector3 start;
        public Vector3 end;
        public int seed;

        public RayConnection(Vector3 start, Vector3 end, int seed)
        {
            this.start = start;
            this.end = end;
            this.seed = seed;
        }
    }

    private void Start()
    {
        Initialize();

        if (generationMode == RayGenerationMode.Static)
        {
            GenerateNow();
        }
        else
        {
            // First generation immediately
            GenerateNow();
        }
    }

    private void Update()
    {
        if (generationMode != RayGenerationMode.Runtime)
            return;

        bool shouldRecast = false;

        switch (raycastUpdateMode)
        {
            case RaycastUpdateMode.EveryFrame:

                shouldRecast = true;
                break;

            case RaycastUpdateMode.Interval:

                raycastTimer += Time.deltaTime;

                if (raycastTimer >= raycastInterval)
                {
                    raycastTimer = 0f;
                    shouldRecast = true;
                }

                break;

            case RaycastUpdateMode.Manual:

                break;
        }

        if (shouldRecast)
        {
            CastRays();
            RebuildGeometry();
        }
        else if (pathSettings.pathType == RayPathType.Animated)
        {
            RebuildGeometry();
        }
    }

    private void Initialize()
    {
        MeshFilter sourceFilter = GetComponent<MeshFilter>();

        sourceMesh = sourceFilter.sharedMesh;

        if (sourceMesh == null)
        {
            Debug.LogWarning(
                "VertexRayGenerator: No source mesh found.",
                this
            );

            return;
        }

        sourceVertices = sourceMesh.vertices;
        sourceNormals = sourceMesh.normals;

        if (sourceNormals.Length != sourceVertices.Length)
        {
            Debug.LogWarning(
                "VertexRayGenerator: Mesh normals are missing.",
                this
            );
        }

        CreateGeneratedObject();
    }

    private void CreateGeneratedObject()
    {
        if (generatedObject != null)
            return;

        generatedObject = new GameObject("Generated Geometry");

        generatedObject.transform.SetParent(transform, false);

        generatedMeshFilter = generatedObject.AddComponent<MeshFilter>();

        generatedMeshRenderer = generatedObject.AddComponent<MeshRenderer>();

        generatedMeshRenderer.sharedMaterial = generatedMaterial;

        if (generationMode == RayGenerationMode.Runtime)
        {
            generatedMesh = new Mesh();
            generatedMesh.name = "Runtime Vertex Ray Mesh";
            generatedMesh.MarkDynamic();

            generatedMeshFilter.sharedMesh = generatedMesh;
        }
    }

    [ContextMenu("Generate Now")]
    public void GenerateNow()
    {
        if (sourceMesh == null)
            Initialize();

        if (sourceMesh == null ||
            sourceNormals.Length != sourceVertices.Length)
            return;

        CastRays();
        RebuildGeometry();
    }

    private void CastRays()
    {
        connections.Clear();

        int vertexCount = sourceVertices.Length;

        int selectedCount = Mathf.RoundToInt( vertexCount * samplePercentage / 100f);

        selectedCount = Mathf.Clamp( selectedCount, 0, vertexCount);

        // Create index list
        List<int> indices = new List<int>();

        for (int i = 0; i < vertexCount; i++) indices.Add(i);

        // Deterministic random selection
        System.Random random = new System.Random(randomSeed);

        // Fisher-Yates shuffle
        for (int i = indices.Count - 1; i > 0; i--)
        {
            int j = random.Next(i + 1);

            (indices[i], indices[j]) = (indices[j], indices[i]);
        }

        // Correct normal transformation
        Matrix4x4 normalMatrix = transform.localToWorldMatrix.inverse.transpose;

        for (int i = 0; i < selectedCount; i++)
        {
            int vertexIndex = indices[i];

            Vector3 localStart = sourceVertices[vertexIndex];

            Vector3 worldStart = transform.TransformPoint(localStart);

            Vector3 worldNormal = normalMatrix.MultiplyVector( sourceNormals[vertexIndex]).normalized;

            Vector3 rayOrigin = worldStart + worldNormal * rayOriginOffset;

            if (Physics.Raycast( rayOrigin, worldNormal, out RaycastHit hit, rayDistance, layerMask, QueryTriggerInteraction.Ignore))
            {
                connections.Add( new RayConnection( worldStart, hit.point, vertexIndex));

            }
        }
    }

    private void RebuildGeometry()
    {
        generatedPaths.Clear();

        for (int i = 0; i < connections.Count; i++)
        {
            RayConnection connection = connections[i];

            // Convert world positions into local space
            Vector3 localStart = transform.InverseTransformPoint( connection.start);

            Vector3 localEnd =
                transform.InverseTransformPoint( connection.end);

            // Generate path
            Vector3[] path = VertexRayPath.Generate( localStart, localEnd, pathSettings, Time.time, connection.seed);

            generatedPaths.Add(path);
        }

        // Build the geometry
        generatedMesh = VertexRayMeshBuilder.Build( generatedPaths, geometrySettings, generationMode == RayGenerationMode.Runtime, generatedMesh);

        generatedMeshFilter.sharedMesh = generatedMesh;

        generatedMeshRenderer.sharedMaterial = generatedMaterial;
    }

    [ContextMenu("Clear Generated Geometry")]
    public void ClearGenerated()
    {
        connections.Clear();
        generatedPaths.Clear();

        if (generatedMesh != null)
        {
            if (Application.isPlaying)
                Destroy(generatedMesh);
            else
                DestroyImmediate(generatedMesh);
        }

        if (generatedObject != null)
        {
            if (Application.isPlaying)
                Destroy(generatedObject);
            else
                DestroyImmediate(generatedObject);
        }

        generatedMesh = null;
        generatedObject = null;

        generatedMeshFilter = null;
        generatedMeshRenderer = null;
    }

    private void OnDestroy()
    {
        if (generatedMesh != null)
        {
            if (Application.isPlaying)
                Destroy(generatedMesh);
            else
                DestroyImmediate(generatedMesh);
        }
    }
}
