#version 330

// 真實寫實 3D 模型／斜屋頂著色器片段程式：
// 完全保留既有精準 UV 不破圖，加入 3D 方向光、金屬／石材／木紋／陶瓦微細節與凹凸立體光影。

in vec2 fragTexCoord;
in vec4 fragColor;
in vec3 fragWorldPos;
in vec3 fragWorldNormal;

uniform sampler2D texture0; // 模型原版（含 HD 放大）貼圖
uniform sampler2D texture1; // 2x4 真實攝影級材質圖集 (1024x2048)
uniform vec4 colDiffuse;

uniform float alphaCutoff;
uniform float uIsRoof;
uniform vec3 uViewPos;
uniform vec3 uSunDir;
uniform vec3 uSunColor;
uniform float uNightFactor;

out vec4 finalColor;

vec3 SampleMaterialSlot(int slot, vec2 worldUV)
{
	int s = clamp(slot, 0, 7);
	int col = s & 1;
	int row = s >> 1;

	vec2 tileUV = fract(worldUV);
	tileUV = tileUV * 0.992 + vec2(0.004);

	vec2 atlasUV = vec2((float(col) + tileUV.x) * 0.5, (float(row) + tileUV.y) * 0.25);
	return texture(texture1, atlasUV).rgb;
}

vec3 SampleTriplanar(int slot, vec3 worldPos, vec3 absN, float scale)
{
	vec3 weights = max(absN - vec3(0.2), vec3(0.001));
	weights /= (weights.x + weights.y + weights.z);

	vec3 cx = SampleMaterialSlot(slot, worldPos.zy * scale);
	vec3 cy = SampleMaterialSlot(slot, worldPos.xz * scale);
	vec3 cz = SampleMaterialSlot(slot, worldPos.xy * scale);
	return cx * weights.x + cy * weights.y + cz * weights.z;
}

void main()
{
	vec4 texelColor = texture(texture0, fragTexCoord);
	float cutoff = (alphaCutoff > 0.0) ? alphaCutoff : 0.5;
	if (texelColor.a < cutoff)
	{
		discard;
	}

	vec3 V = normalize(uViewPos - fragWorldPos);
	vec3 N = fragWorldNormal;
	if (length(N) < 0.1)
	{
		N = normalize(cross(dFdx(fragWorldPos), dFdy(fragWorldPos)) + vec3(0.0, 1e-4, 0.0));
	}
	else
	{
		N = normalize(N);
	}
	// 雙面渲染防黑保護
	if (dot(N, V) < 0.0)
	{
		N = -N;
	}
	vec3 absN = abs(N);

	float maxC = max(texelColor.r, max(texelColor.g, texelColor.b));
	float minC = min(texelColor.r, min(texelColor.g, texelColor.b));
	float sat = (maxC > 0.001) ? ((maxC - minC) / maxC) : 0.0;
	float luma = dot(texelColor.rgb, vec3(0.299, 0.587, 0.114));

	// 判定表面真實微材質槽位與金屬感
	int slot = 7;
	float metallicHint = 0.0;
	if (uIsRoof > 0.5)
	{
		// 屋頂依原本色調選擇紅陶瓦、灰石瓦或木瓦
		if (sat < 0.20)
			slot = 3;
		else if (texelColor.r > texelColor.g * 1.35)
			slot = 6;
		else
			slot = 4;
	}
	else
	{
		if (sat < 0.18)
		{
			slot = 3;
			metallicHint = smoothstep(0.45, 0.85, luma) * 0.55; // 亮灰鐵器／銀甲帶金屬高光
		}
		else if (texelColor.g > texelColor.r * 1.15 && texelColor.g > texelColor.b * 1.15)
		{
			slot = 0; // 樹葉與植物
		}
		else if (texelColor.r > texelColor.b * 1.4)
		{
			slot = (texelColor.r > 0.65 && texelColor.g > 0.50) ? 7 : 4; // 金黃器皿/布料 or 木材
			if (texelColor.r > 0.68 && texelColor.g > 0.52 && texelColor.b < 0.30)
			{
				metallicHint = 0.70;
			}
		}
	}

	float triScale = (uIsRoof > 0.5) ? 0.38 : 0.55;
	vec3 realMat = SampleTriplanar(slot, fragWorldPos, absN, triScale);
	float realLuma = dot(realMat, vec3(0.299, 0.587, 0.114));

	// 透過微導數構造模型貼圖 + 真實材質的雙重凹凸法線
	float lumaDx = dFdx(luma);
	float lumaDy = dFdy(luma);
	float matDx = dFdx(realLuma);
	float matDy = dFdy(realLuma);
	vec3 tangent = normalize(dFdx(fragWorldPos) + vec3(1e-5));
	vec3 bitangent = normalize(dFdy(fragWorldPos) + vec3(1e-5));

	float bumpWeight = (uIsRoof > 0.5) ? 2.1 : 1.1;
	vec3 bumpedN = normalize(N - tangent * (matDx * bumpWeight + lumaDx * 0.8) - bitangent * (matDy * bumpWeight + lumaDy * 0.8));

	// 混合真實微紋理（屋頂混合較強，精密道具保留較強原本彩繪細節）
	float detailMix = (uIsRoof > 0.5) ? 0.45 : 0.24;
	float toneBlend = (uIsRoof > 0.5) ? 0.62 : 0.35;
	vec3 detailTex = texelColor.rgb * mix(vec3(1.0), clamp(realMat / max(realLuma, 0.15) * (realLuma / 0.52), 0.72, 1.32), toneBlend);
	vec3 albedo = mix(detailTex, realMat * clamp(luma * 2.0, 0.15, 1.28), detailMix);

	// 方向光漫反射 + 天光陰影 + 金屬感／陶器高光
	vec3 L = normalize(uSunDir);
	float ndotl = clamp(dot(bumpedN, L) * 0.5 + 0.5, 0.0, 1.0);
	vec3 shadowCol = mix(vec3(0.72, 0.77, 0.86), vec3(0.55, 0.62, 0.78), uNightFactor);
	vec3 lightCol = mix(vec3(1.12, 1.07, 0.99), vec3(0.88, 0.92, 1.05), uNightFactor);
	vec3 diffuseLight = mix(shadowCol, lightCol, smoothstep(0.12, 0.92, ndotl));

	vec3 H = normalize(L + V);
	float shininess = mix(18.0, 56.0, metallicHint);
	float specStrength = mix(0.05, 0.32, metallicHint) * mix(1.0, 0.45, uNightFactor);
	float spec = pow(max(dot(bumpedN, H), 0.0), shininess) * specStrength;

	// 極輕微 Fresnel 邊緣光增加 3D 物件輪廓分離度
	float rim = pow(1.0 - max(dot(bumpedN, V), 0.0), 3.0) * 0.09 * (1.0 - uNightFactor * 0.5);

	vec3 lit = albedo * diffuseLight + uSunColor * spec + vec3(rim) * luma;
	finalColor = vec4(clamp(lit, 0.0, 1.0), texelColor.a) * fragColor * colDiffuse;
}
