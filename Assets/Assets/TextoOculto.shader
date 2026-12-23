Shader "Practica/TextoOculto"
{
    Properties
    {
        _Mascara ("Texto (blanco sobre negro)", 2D) = "black" {}
        _ColorPared ("Color pared", Color) = (0.2, 0.2, 0.25, 1)
        _ColorTinta ("Color tinta", Color) = (0.2, 1, 0.8, 1)
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" }
        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_instancing
            #include "UnityCG.cginc"

            sampler2D _Mascara;
            float4 _ColorPared, _ColorTinta;
            float4 _LuzPos, _LuzDir, _LuzDatos; // los envía Linterna.cs

            struct appdata
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };
            struct v2f
            {
                float4 pos : SV_POSITION;
                float2 uv : TEXCOORD0;
                float3 mundo : TEXCOORD1;
                UNITY_VERTEX_OUTPUT_STEREO
            };

            v2f vert (appdata v)
            {
                v2f o;
                UNITY_SETUP_INSTANCE_ID(v);
                UNITY_INITIALIZE_OUTPUT(v2f, o);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
                o.pos = UnityObjectToClipPos(v.vertex);
                o.uv = v.uv;
                o.mundo = mul(unity_ObjectToWorld, v.vertex).xyz;
                return o;
            }

            float4 frag (v2f i) : SV_Target
            {
                float3 haz = i.mundo - _LuzPos.xyz;
                float dist = max(length(haz), 0.001);
                float cono = smoothstep(_LuzDatos.x, lerp(_LuzDatos.x, 1, 0.4),
                                        dot(haz / dist, _LuzDir.xyz));
                float luz = cono * saturate(1 - dist / max(_LuzDatos.y, 0.01)) * _LuzDatos.z;
                float tinta = tex2D(_Mascara, i.uv).r;
                float4 pared = _ColorPared * (0.4 + luz);
                return lerp(pared, _ColorTinta, tinta * saturate(luz * 2));
            }
            ENDCG
        }
    }
}