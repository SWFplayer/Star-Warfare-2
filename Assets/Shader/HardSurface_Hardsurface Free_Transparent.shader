Shader "HardSurface/Hardsurface Free/Transparent"
{
	Properties
	{
		_Color("Main Color", Color) = (1,1,1,1)
		_SpecColor("Specular Color", Color) = (1,1,1,1)
		_Shininess("Shininess", Range(0.01,3)) = 1.5
		_Gloss("Gloss", Range(0,1)) = 0.5
		_Reflection("Reflection", Range(0,1)) = 0.5
		_Cube("Reflection Cubemap", CUBE) = "black" {}
		_FrezPow("Fresnel Reflection", Range(0,2)) = 0.25
		_FrezFalloff("Fresnal/EdgeAlpha Falloff", Range(0,10)) = 4
		_EdgeAlpha("Edge Alpha", Range(0,1)) = 1
		_Metalics("Metalics", Range(0,1)) = 0.5
	}

		SubShader
		{
			Tags
			{
				"Queue" = "Transparent"
				"IgnoreProjector" = "True"
				"RenderType" = "Transparent"
			}

			LOD 100

			Pass
			{
				Name "FORWARD"
				Tags { "LightMode" = "ForwardBase" }

				Blend SrcAlpha OneMinusSrcAlpha
				ZWrite Off
				Cull Back

				CGPROGRAM
				#pragma vertex vert
				#pragma fragment frag
				#pragma multi_compile_fwdbase
				#pragma multi_compile_fog

				#include "UnityCG.cginc"
				#include "Lighting.cginc"
				#include "AutoLight.cginc"

				struct appdata
				{
					float4 vertex : POSITION;
					float3 normal : NORMAL;
					float2 uv : TEXCOORD0;
				};

				struct v2f
				{
					float4 pos : SV_POSITION;
					float2 uv : TEXCOORD0;
					float3 worldNormal : TEXCOORD1;
					float3 worldPos : TEXCOORD2;
					float3 reflDir : TEXCOORD3;
					SHADOW_COORDS(4)
					UNITY_FOG_COORDS(5)
				};

				fixed4 _Color;
				
				half _Shininess;
				half _Gloss;
				half _Reflection;
				samplerCUBE _Cube;
				half _FrezPow;
				half _FrezFalloff;
				half _EdgeAlpha;
				half _Metalics;

				v2f vert(appdata v)
				{
					v2f o;
					o.pos = UnityObjectToClipPos(v.vertex);
					o.uv = v.uv;
					o.worldNormal = UnityObjectToWorldNormal(v.normal);
					o.worldPos = mul(unity_ObjectToWorld, v.vertex).xyz;

					// Reflection vector in world space
					float3 viewDir = normalize(_WorldSpaceCameraPos - o.worldPos);
					o.reflDir = reflect(-viewDir, o.worldNormal);

					TRANSFER_SHADOW(o);
					UNITY_TRANSFER_FOG(o, o.pos);
					return o;
				}

				fixed4 frag(v2f i) : SV_Target
				{
					float3 N = normalize(i.worldNormal);
					float3 V = normalize(_WorldSpaceCameraPos - i.worldPos);
					float3 L = normalize(_WorldSpaceLightPos0.xyz);

					// Base color
					fixed4 baseCol = _Color;

					// Simple Lambert diffuse
					half ndotl = saturate(dot(N, L));
					fixed3 diffuse = baseCol.rgb * _LightColor0.rgb * ndotl;

					// Blinn-Phong specular
					float3 H = normalize(L + V);
					half spec = pow(saturate(dot(N, H)), _Shininess * 32.0) * _Gloss;
					fixed3 specular = _SpecColor.rgb * _LightColor0.rgb * spec;

					// Cubemap reflection
					float3 reflDir = reflect(-V, N);
					fixed3 reflection = texCUBE(_Cube, reflDir).rgb * _Reflection;

					// Fresnel
					half fresnel = pow(saturate(1.0 - dot(N, V)), _FrezFalloff) * _FrezPow;

					// Combine
					fixed3 col = diffuse * (1.0 - _Metalics) + specular + reflection + reflection * fresnel;

					// Edge alpha based on fresnel
					half alpha = baseCol.a * lerp(1.0, fresnel, _EdgeAlpha);

					fixed4 result = fixed4(col, alpha);
					UNITY_APPLY_FOG(i.fogCoord, result);
					return result;
				}
				ENDCG
			}

			Pass
			{
				Name "FORWARD_ADD"
				Tags { "LightMode" = "ForwardAdd" }
				Blend One One
				ZWrite Off

				CGPROGRAM
				#pragma vertex vert
				#pragma fragment frag
				#pragma multi_compile_fwdadd_fullshadows

				#include "UnityCG.cginc"
				#include "Lighting.cginc"
				#include "AutoLight.cginc"

				struct appdata
				{
					float4 vertex : POSITION;
					float3 normal : NORMAL;
				};

				struct v2f
				{
					float4 pos : SV_POSITION;
					float3 worldNormal : TEXCOORD0;
					float3 worldPos : TEXCOORD1;
					SHADOW_COORDS(2)
				};

				fixed4 _Color;
				
				half _Shininess;
				half _Gloss;

				v2f vert(appdata v)
				{
					v2f o;
					o.pos = UnityObjectToClipPos(v.vertex);
					o.worldNormal = UnityObjectToWorldNormal(v.normal);
					o.worldPos = mul(unity_ObjectToWorld, v.vertex).xyz;
					TRANSFER_SHADOW(o);
					return o;
				}

				fixed4 frag(v2f i) : SV_Target
				{
					float3 N = normalize(i.worldNormal);
					float3 V = normalize(_WorldSpaceCameraPos - i.worldPos);
					float3 L = normalize(UnityWorldSpaceLightDir(i.worldPos));

					half ndotl = saturate(dot(N, L));
					fixed3 diffuse = _Color.rgb * _LightColor0.rgb * ndotl;

					float3 H = normalize(L + V);
					half spec = pow(saturate(dot(N, H)), _Shininess * 32.0) * _Gloss;
					fixed3 specular = _SpecColor.rgb * _LightColor0.rgb * spec;

					fixed4 result = fixed4(diffuse + specular, 0);
					UNITY_LIGHT_ATTENUATION(atten, i, i.worldPos);
					result.rgb *= atten;
					return result;
				}
				ENDCG
			}
		}

			FallBack "Transparent/Diffuse"
}