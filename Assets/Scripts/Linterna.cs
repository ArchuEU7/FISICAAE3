using UnityEngine;

public class Linterna : MonoBehaviour
{
    public Light foco;
    bool encendida;

    public void Encender() { encendida = true; }
    public void Apagar() { encendida = false; }

    void LateUpdate()
    {
        foco.enabled = encendida;
        Transform t = foco.transform;
        float cos = Mathf.Cos(foco.spotAngle * 0.5f * Mathf.Deg2Rad);
        Shader.SetGlobalVector("_LuzPos", t.position);
        Shader.SetGlobalVector("_LuzDir", t.forward);
        Shader.SetGlobalVector("_LuzDatos", new Vector4(cos, foco.range, encendida ? 1f : 0f, 0f));
    }
}