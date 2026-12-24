Shader "StarWarfare/Scene/Blend_Detail_Normal_Lightmap_LOD100" {
	Properties{
		_LightMap("Brightness Light Map ", Float) = 0.4
		_Color("Diffuse Color", Color) = (0.5,0.5,0.5,0.5)
		_MainTex("Diffuse (RGB) Specular (A)", 2D) = "white" {}
		_MainTexB("Diffuse (RGB) Specular (A) blend", 2D) = "white" {}
		_MaskMap("Blend Mask map", 2D) = "white" {}

		_Shininess("Shininess for Light Map", Range(0.03,1)) = 1
		_SpecColor("Specular Color", Color) = (1,1,1,1)
		_SpecularPower("Specular", Float) = 1
		_GlossPower("Gloss", Float) = 1
		_UVDetailNormalTile("UV Detail Normal Tile", Float) = 1
		_DetailNormalMulti("Detail Normal Multi", Float) = 1
		_NormalTex("Normal (RGB)", 2D) = "bump" {}
		_DetailNormal("Detail Normal map", 2D) = "white" {}
		_LightDir("LightDirection", Vector) = (0,0,0,0)
		_Attenuation("Attenuation", Range(0,1)) = 0.5
		_DetailNormalB("Detail Normal map blend", 2D) = "black" {}
		_UVDetailNormalTileB("UV Detail Normal Tile blend", Float) = 1
		_DetailNormalMultiB("Detail Normal Multi blend", Float) = 1
		_LightDirB("LightDirection of blend", Vector) = (0,0,0,0)
		_BlendRate("Blend Rate For Test", Range(0,1)) = 0
	}

		SubShader{
			LOD 100
			Tags { "RenderType" = "Opaque" }

			CGPROGRAM
			#pragma surface surf CustomSpecularLightmap fullforwardshadows
			#pragma target 3.0

			sampler2D _MainTex;
			fixed4 _Color;
			half _LightPower;
			half _Attenuation;

			struct Input {
				float2 uv_MainTex;
			};

			void surf(Input IN, inout SurfaceOutput o) {
				o.Albedo = tex2D(_MainTex, IN.uv_MainTex).rgb;
				o.Alpha = 1.0;
			}

			inline fixed4 LightingCustomSpecularLightmap(SurfaceOutput s, fixed3 lightDir, half3 viewDir, fixed atten) {
				half NdotL = _LightPower;

				half3 shadow = _Attenuation * 2.0;
				half3 ambient = UNITY_LIGHTMODEL_AMBIENT.rgb;

				half3 diffLight = lerp(shadow * NdotL, ambient + 1.0, ambient);

				fixed3 color = (s.Albedo * diffLight) * _Color.rgb;

				fixed4 c;
				c.rgb = color;
				c.a = 1.0;
				return c;
			}
			ENDCG
		}

			Fallback "Mobile/Diffuse"
}