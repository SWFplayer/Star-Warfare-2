Shader "StarWarfare/Scene/Emissive_Reflection_Lightmap_LOD100" {
	Properties{
		_LightMap("Brightness Light Map ", Float) = 0.4
		_Color("Diffuse Color", Color) = (0.5,0.5,0.5,0.5)
		_MainTex("Diffuse (RGB) Specular (A)", 2D) = "white" {}
		_Emissive("Emissive", 2D) = "black" {}

		_Shininess("Shininess for Light Map", Range(0.03,1)) = 1
		_SpecColor("Specular Color", Color) = (1,1,1,1)
		_SpecularPower("Specular", Float) = 1
		_GlossPower("Gloss", Float) = 1
		_LightPower("lightPower", Float) = 1
		_LightDir("LightDirection", Vector) = (0,0,0,0)
		_Attenuation("Attenuation", Range(0,1)) = 0.5
		_SpecTex("Specular Tex", 2D) = "Black" {}
		_ReflectionPower("Reflection Power", Float) = 0
		_2DReflect("2D Reflection", 2D) = "black" {}
		_Param1("reflection Parameter 1", Float) = 0.6
		_Param2("reflection Parameter 2", Float) = 0.07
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

			Fallback "Diffuse"
}