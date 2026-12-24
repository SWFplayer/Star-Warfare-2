Shader "Particles/AdditiveScroll" {
	Properties{
		_TintColor("Tint Color", Color) = (0.5,0.5,0.5,0.5)
		_MainTex("Particle Texture", 2D) = "white" {}
		_DetailTex("2nd layer (RGB)", 2D) = "white" {}
		_InvFade("Soft Particles Factor", Range(0.01,3)) = 1

			_ScrollX("Base layer Scroll speed X", Float) = 1
			_ScrollY("Base layer Scroll speed Y", Float) = 0
			_Scroll2X("2nd layer Scroll speed X", Float) = 1
			_Scroll2Y("2nd layer Scroll speed Y", Float) = 0
			_SineAmplX("Base layer sine amplitude X", Float) = 0.5
			_SineAmplY("Base layer sine amplitude Y", Float) = 0.5
			_SineFreqX("Base layer sine freq X", Float) = 10
			_SineFreqY("Base layer sine freq Y", Float) = 10
			_SineAmplX2("2nd layer sine amplitude X", Float) = 0.5
			_SineAmplY2("2nd layer sine amplitude Y", Float) = 0.5
			_SineFreqX2("2nd layer sine freq X", Float) = 10
			_SineFreqY2("2nd layer sine freq Y", Float) = 10
			_MMultiplier("Layer Multiplier", Float) = 2
	}

		SubShader{
			Tags { "QUEUE" = "Transparent" "IGNOREPROJECTOR" = "true" "RenderType" = "Transparent" }

			Pass {
				Tags { "QUEUE" = "Transparent" "IGNOREPROJECTOR" = "true" "RenderType" = "Transparent" }

				ZWrite Off
				Cull Off
				Fog { Color(0,0,0,0) }
				Blend SrcAlpha One
				AlphaTest Greater 0.01
				ColorMask RGB

				CGPROGRAM
				#pragma vertex vert
				#pragma fragment frag
				#pragma multi_compile SOFTPARTICLES_OFF SOFTPARTICLES_ON
				#include "UnityCG.cginc"

				struct appdata_t {
					float4 vertex : POSITION;
					fixed4 color : COLOR;
					float2 uv     : TEXCOORD0;
				};

				struct v2f {
					float4 vertex   : SV_POSITION;
					fixed4 color : COLOR;
					float4 uv       : TEXCOORD0;       
					#ifdef SOFTPARTICLES_ON
					float4 projPos  : TEXCOORD1;
					#endif
				};

				sampler2D _MainTex;
				sampler2D _DetailTex;
				float4 _MainTex_ST;
				float4 _DetailTex_ST;
				fixed4 _TintColor;

				float _ScrollX, _ScrollY, _Scroll2X, _Scroll2Y;
				float _SineAmplX, _SineAmplY, _SineFreqX, _SineFreqY;
				float _SineAmplX2, _SineAmplY2, _SineFreqX2, _SineFreqY2;
				float _MMultiplier;

				#ifdef SOFTPARTICLES_ON
				sampler2D _CameraDepthTexture;
				float _InvFade;
				#endif

				v2f vert(appdata_t v) {
					v2f o;
					o.vertex = UnityObjectToClipPos(v.vertex);
					o.color = v.color;

					float2 baseUV = v.uv * _MainTex_ST.xy + _MainTex_ST.zw
						+ frac(float2(_ScrollX, _ScrollY) * _Time.xy);
					float2 detailUV = v.uv * _DetailTex_ST.xy + _DetailTex_ST.zw
						+ frac(float2(_Scroll2X, _Scroll2Y) * _Time.xy);

					baseUV.x += sin(_Time.x * _SineFreqX)  * _SineAmplX;
					baseUV.y += sin(_Time.x * _SineFreqY)  * _SineAmplY;
					detailUV.x += sin(_Time.x * _SineFreqX2) * _SineAmplX2;
					detailUV.y += sin(_Time.x * _SineFreqY2) * _SineAmplY2;

					o.uv = float4(baseUV, detailUV);
					#ifdef SOFTPARTICLES_ON
					o.projPos = ComputeScreenPos(o.vertex);
					COMPUTE_EYEDEPTH(o.projPos.z);
					#endif

					return o;
				}

				fixed4 frag(v2f i) : SV_Target {
					fixed4 color = i.color;

					#ifdef SOFTPARTICLES_ON
					float sceneDepth = LinearEyeDepth(
						SAMPLE_DEPTH_TEXTURE_PROJ(_CameraDepthTexture,
												  UNITY_PROJ_COORD(i.projPos)));
					float depthDelta = sceneDepth - i.projPos.z;
					color.a *= clamp(_InvFade * depthDelta, 0.0, 1.0);
					#endif

					fixed4 mainTex = tex2D(_MainTex, i.uv.xy);
					fixed4 detailTex = tex2D(_DetailTex, i.uv.zw);

					fixed4 col = 2.0 * color * _TintColor * (mainTex * detailTex) * _MMultiplier;

					return col;
				}
				ENDCG
			}
		}
}