#version 330

// 真實寫實地表著色器片段程式：
// 結合原版地表邊界與火把光影圖（texture0）、2x4 真實攝影材質圖集（texture1）、
// 與地形區塊材質遮罩（texture2），實現草地、泥土、鵝卵石、岩石、木板、沙灘與動態波光水面。

in vec2 fragTexCoord;
in vec4 fragColor;
in vec2 fragWorldXZ;

uniform sampler2D texture0; // 原版地面 RenderTarget（含像素邊界融合與動態光遮罩）
uniform sampler2D texture1; // 2x4 真實攝影級材質圖集 (1024x2048)
uniform sampler2D texture2; // patch x patch 材質遮罩 (R=slot/255, G=waterMask, B=wetness, A=strength)
uniform vec4 colDiffuse;

uniform vec2 uPatchOrigin;
uniform float uPatchSize;
uniform float uTime;
uniform vec3 uViewPos;
uniform vec3 uSunDir;
uniform vec3 uSunColor;
uniform float uNightFactor;

out vec4 finalColor;

// 從 2 欄 x 4 列的材質圖集安全取樣，內縮邊界 0.004 避免跨格滲色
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

// 雙尺度混合取樣消除大面積地面重複感
vec3 SampleGroundDetail(int slot, vec2 worldXZ, float freq)
{
	vec3 mainSample = SampleMaterialSlot(slot, worldXZ * freq);
	vec3 macroSample = SampleMaterialSlot(slot, worldXZ * (freq * 0.41) + vec2(0.37, 0.71));
	return mix(mainSample, macroSample, 0.28);
}

void main()
{
	vec4 baseTex = texture(texture0, fragTexCoord);
	if (baseTex.a < 0.05)
	{
		discard;
	}

	int pSize = max(2, int(uPatchSize));
	ivec2 cell = clamp(ivec2(floor(fragWorldXZ) - uPatchOrigin), ivec2(0), ivec2(pSize - 1));
	vec4 mask = texelFetch(texture2, cell, 0);

	float strength = mask.a;
	// 地下城純黑區域或乙太/虛空保持原樣
	if (strength < 0.05 || dot(baseTex.rgb, vec3(1.0)) < 0.015)
	{
		finalColor = baseTex * fragColor * colDiffuse;
		return;
	}

	int slot = int(floor(mask.r * 255.0 + 0.5));
	float waterMask = mask.g;
	float wetness = mask.b;

	// 偵測海岸／沼澤等混合格裡實際屬於水體的藍色像素
	float blueBias = baseTex.b - max(baseTex.r, baseTex.g);
	float pixelWater = smoothstep(0.03, 0.14, blueBias);
	float isWater = (slot >= 8) ? 1.0 : clamp(waterMask * pixelWater * 1.6, 0.0, 1.0);

	vec3 V = normalize(uViewPos - vec3(fragWorldXZ.x, 0.0, fragWorldXZ.y));
	vec3 L = normalize(uSunDir);

	// 從原版像素分離亮度／光照因子，確保火把光圓與日夜色調完整保留
	float baseLuma = dot(baseTex.rgb, vec3(0.299, 0.587, 0.114));

	if (isWater > 0.55)
	{
		// 動態真實波光水面渲染
		vec2 p = fragWorldXZ * 1.45;
		float t = uTime * 1.15;
		float w1 = sin(p.x * 2.1 + t) * cos(p.y * 1.9 - t * 0.85);
		float w2 = sin((p.x + p.y) * 3.4 - t * 1.35) * 0.55;
		float w3 = cos((p.x - p.y) * 5.2 + t * 1.9) * 0.25;

		vec2 grad = vec2(
			cos(p.x * 2.1 + t) * 2.1 * cos(p.y * 1.9 - t * 0.85) + cos((p.x + p.y) * 3.4 - t * 1.35) * 1.87 - sin((p.x - p.y) * 5.2 + t * 1.9) * 1.3,
			-sin(p.x * 2.1 + t) * 1.9 * sin(p.y * 1.9 - t * 0.85) + cos((p.x + p.y) * 3.4 - t * 1.35) * 1.87 + sin((p.x - p.y) * 5.2 + t * 1.9) * 1.3
		);
		vec3 waterN = normalize(vec3(-grad.x * 0.055, 1.0, -grad.y * 0.055));

		float ndotl = max(dot(waterN, L), 0.0);
		vec3 H = normalize(L + V);
		float spec = pow(max(dot(waterN, H), 0.0), 96.0);
		float fresnel = pow(1.0 - max(dot(waterN, V), 0.0), 3.2);

		vec3 deepTint = mix(vec3(0.05, 0.24, 0.36), vec3(0.11, 0.42, 0.52), clamp(w1 * 0.3 + 0.5, 0.0, 1.0));
		// 保留原本水域深淺顏色引導與火把光衰減
		vec3 waterAlbedo = mix(baseTex.rgb * 1.1, deepTint * (0.45 + 1.15 * baseLuma), 0.65);
		vec3 skyReflect = mix(vec3(0.45, 0.68, 0.90), vec3(0.10, 0.16, 0.32), uNightFactor);

		vec3 litWater = waterAlbedo * (0.72 + 0.42 * ndotl) + skyReflect * fresnel * 0.42;
		litWater += uSunColor * spec * mix(0.75, 0.45, uNightFactor) * clamp(baseLuma * 2.2, 0.15, 1.0);
		litWater = mix(litWater, SampleGroundDetail(5, fragWorldXZ, 0.22) * vec3(0.6, 0.72, 0.76), (1.0 - isWater) * 0.5);

		finalColor = vec4(clamp(litWater, 0.0, 1.0), baseTex.a) * fragColor * colDiffuse;
		return;
	}

	// 一般真實攝影地面材質取樣與微法線凹凸
	float tileFreq = (slot == 2 || slot == 4) ? 0.32 : 0.26;
	vec3 realC = SampleGroundDetail(slot, fragWorldXZ, tileFreq);

	// 計算高度微分構造真實微表面凹凸法線
	float eps = 0.045;
	float h0 = dot(realC, vec3(0.299, 0.587, 0.114));
	float hx = dot(SampleGroundDetail(slot, fragWorldXZ + vec2(eps, 0.0), tileFreq), vec3(0.299, 0.587, 0.114));
	float hz = dot(SampleGroundDetail(slot, fragWorldXZ + vec2(0.0, eps), tileFreq), vec3(0.299, 0.587, 0.114));
	float bumpScale = (slot == 2 || slot == 3) ? 5.2 : 3.4;
	vec3 groundN = normalize(vec3((h0 - hx) * bumpScale, 1.0, (h0 - hz) * bumpScale));

	// 以真實攝影質感主導地表表現，同時保留原版地形邊界色調變化與動態火把照明
	vec3 macroShift = realC / max(vec3(dot(realC, vec3(0.333))), vec3(0.18));
	vec3 blendedByTone = clamp(baseTex.rgb * mix(vec3(1.0), macroShift, 0.72), 0.0, 1.0);
	// 依真實攝影色與原版地貌做物理比例混合，避免綠草偏泥或沙地變灰
	vec3 surfaceColor = mix(blendedByTone, realC * clamp(baseLuma * 2.15, 0.12, 1.35), 0.58 * strength);

	// 微法線方向光照明（陰影面微偏天藍，亮面微偏太陽暖色）
	float ndotl = max(dot(groundN, L), 0.0);
	vec3 hemiLight = mix(vec3(0.76, 0.80, 0.88), vec3(1.06, 1.03, 0.96), ndotl);
	surfaceColor *= mix(hemiLight, vec3(1.0), 0.22);

	// 濕地或石子路給予柔和物理高光
	if (wetness > 0.05 || slot == 2)
	{
		vec3 H = normalize(L + V);
		float shininess = (wetness > 0.2) ? 48.0 : 22.0;
		float specAmt = (wetness > 0.2) ? (0.18 * wetness) : 0.05;
		float spec = pow(max(dot(groundN, H), 0.0), shininess) * specAmt;
		surfaceColor += uSunColor * spec * clamp(baseLuma * 2.0, 0.1, 1.0);
	}

	finalColor = vec4(clamp(surfaceColor, 0.0, 1.0), baseTex.a) * fragColor * colDiffuse;
}
