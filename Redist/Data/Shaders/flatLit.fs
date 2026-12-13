#version 330

// RGB flat with alpha cutout, lit by the terrain light map (one texel per tile),
// 並在開啟寫實材質時針對海岸浪花（surf）與地表平面自動融合 2x4 真實材質圖集與動態波光水面。

in vec2 fragTexCoord;
in vec4 fragColor;
in vec2 fragWorldXZ;

uniform sampler2D texture0;   // flat art
uniform sampler2D texture1;   // 2x4 真實攝影級材質圖集 (1024x2048)
uniform sampler2D texture2;   // terrain light map (MATERIAL_MAP_NORMAL slot)
uniform vec4 colDiffuse;      // tint without lighting (debug tint, fades)
uniform vec2 lightOrigin;     // world tile of light-map texel (0, 0)
uniform float lightSize;      // light map is lightSize x lightSize tiles
uniform vec4 lightAmbient;    // outside the map

uniform vec3 uViewPos;
uniform vec3 uSunDir;
uniform vec3 uSunColor;
uniform float uNightFactor;
uniform float uTime;
uniform float uEnableRealistic;
uniform float uFlatRealisticMode; // 0=原版小物, 1=一般地表/建築平面, 2=海岸浪花/水波

out vec4 finalColor;

vec4 CellLight()
{
	vec2 cell = floor(fragWorldXZ) - lightOrigin;
	if (cell.x < 0.0 || cell.y < 0.0 || cell.x >= lightSize || cell.y >= lightSize)
		return lightAmbient;
	return vec4(texelFetch(texture2, ivec2(cell), 0).rgb, 1.0);
}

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
	vec4 texelColor = texture(texture0, fragTexCoord);
	if (texelColor.a < 0.5)
		discard;

	vec4 cellLight = CellLight();
	if (uEnableRealistic < 0.5 || uFlatRealisticMode < 0.5)
	{
		finalColor = texelColor * fragColor * colDiffuse * cellLight;
		return;
	}

	vec3 V = normalize(uViewPos - vec3(fragWorldXZ.x, 0.0, fragWorldXZ.y));
	vec3 L = normalize(uSunDir);
	float lightLuma = dot(cellLight.rgb, vec3(0.299, 0.587, 0.114));
	float maxC = max(texelColor.r, max(texelColor.g, texelColor.b));
	float minC = min(texelColor.r, min(texelColor.g, texelColor.b));
	float sat = (maxC > 0.001) ? ((maxC - minC) / maxC) : 0.0;
	float baseLuma = dot(texelColor.rgb, vec3(0.299, 0.587, 0.114));
	float blueBias = texelColor.b - max(texelColor.r, texelColor.g);

	// 模式 2：海岸浪花／水波，水面像素與寫實海水同頻無縫銜接，保留白沫浪花並融合沙灘
	if (uFlatRealisticMode > 1.5)
	{
		float isWater = smoothstep(0.02, 0.09, blueBias);
		float isFoam = smoothstep(0.58, 0.78, baseLuma) * (1.0 - smoothstep(0.18, 0.38, sat));
		if (isWater > 0.25 || isFoam > 0.35)
		{
			vec2 p = fragWorldXZ * 1.45;
			float t = uTime * 1.15;
			float w1 = sin(p.x * 2.1 + t) * cos(p.y * 1.9 - t * 0.85);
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
			vec3 waterAlbedo = mix(texelColor.rgb * 0.95, deepTint * (0.45 + 1.05 * baseLuma), 0.72);
			vec3 skyReflect = mix(vec3(0.45, 0.68, 0.90), vec3(0.10, 0.16, 0.32), uNightFactor);

			vec3 litWater = waterAlbedo * (0.72 + 0.42 * ndotl) + skyReflect * fresnel * 0.42;
			litWater += uSunColor * spec * mix(0.75, 0.45, uNightFactor) * clamp(lightLuma * 1.6, 0.15, 1.0);
			// 在水波上溫和疊加原版白色浪花高光
			vec3 foamCol = mix(litWater, vec3(0.86, 0.93, 0.98), isFoam * 0.65);

			vec3 sandSample = SampleGroundDetail(5, fragWorldXZ, 0.26);
			vec3 nonWaterCol = mix(texelColor.rgb, sandSample * clamp(baseLuma * 1.95, 0.2, 1.25), 0.62);
			float blendAmt = max(isWater, isFoam * 0.85);
			vec3 outCol = mix(nonWaterCol, foamCol, clamp(blendAmt, 0.0, 1.0));
			finalColor = vec4(clamp(outCol, 0.0, 1.0), texelColor.a) * fragColor * colDiffuse * cellLight;
			return;
		}
	}

	// 海岸沙泥邊緣或一般地表平面：依原像素色相選取對應材質槽位
	int slot = 3;
	float tileFreq = 0.26;
	float blendStrength = 0.58;
	if (uFlatRealisticMode > 1.5)
	{
		// 海岸非水像素優先對應沙灘／泥岸／草地
		if (texelColor.g > texelColor.r * 1.12 && texelColor.g > texelColor.b * 1.12)
			slot = 0; // 草地
		else if (baseLuma < 0.36 && sat > 0.20)
			slot = 1; // 濕泥岸
		else
			slot = 5; // 沙灘
		blendStrength = 0.62;
	}
	else
	{
		if (texelColor.g > texelColor.r * 1.12 && texelColor.g > texelColor.b * 1.12)
		{
			slot = 0; // 草苔／植物覆蓋
		}
		else if (sat < 0.22 && maxC > 0.72)
		{
			slot = 7; // 潔白雪地／淺灰泥（維持輕柔細紋理避免白雪變髒）
			blendStrength = 0.34;
		}
		else if (sat < 0.22)
		{
			slot = 3; // 灰色山岩／石磚地面
		}
		else if (texelColor.r > texelColor.b * 1.35)
		{
			slot = (maxC > 0.62 && texelColor.g > 0.45) ? 5 : 4; // 米黃沙石 or 深棕木材
		}
		else
		{
			slot = 7;
		}
	}

	vec3 realC = SampleGroundDetail(slot, fragWorldXZ, tileFreq);
	float eps = 0.045;
	float h0 = dot(realC, vec3(0.299, 0.587, 0.114));
	float hx = dot(SampleGroundDetail(slot, fragWorldXZ + vec2(eps, 0.0), tileFreq), vec3(0.299, 0.587, 0.114));
	float hz = dot(SampleGroundDetail(slot, fragWorldXZ + vec2(0.0, eps), tileFreq), vec3(0.299, 0.587, 0.114));
	float bumpScale = (slot == 2 || slot == 3) ? 4.8 : 3.2;
	vec3 groundN = normalize(vec3((h0 - hx) * bumpScale, 1.0, (h0 - hz) * bumpScale));

	vec3 macroShift = realC / max(vec3(dot(realC, vec3(0.333))), vec3(0.18));
	vec3 blendedByTone = clamp(texelColor.rgb * mix(vec3(1.0), macroShift, 0.72), 0.0, 1.0);
	vec3 surfaceColor = mix(blendedByTone, realC * clamp(baseLuma * 2.10, 0.15, 1.35), blendStrength);

	float ndotl = max(dot(groundN, L), 0.0);
	vec3 hemiLight = mix(vec3(0.78, 0.82, 0.90), vec3(1.06, 1.03, 0.96), ndotl);
	surfaceColor *= mix(hemiLight, vec3(1.0), 0.25);

	finalColor = vec4(clamp(surfaceColor, 0.0, 1.0), texelColor.a) * fragColor * colDiffuse * cellLight;
}
