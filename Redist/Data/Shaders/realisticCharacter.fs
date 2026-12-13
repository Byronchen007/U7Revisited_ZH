#version 330

// 真實 3D 立體角色著色器片段程式：
// 結合曲面凸起 3D 網格法線、Alpha 輪廓＋衣褶雕刻法線、金屬/皮甲/布料/膚色材質識別、
// 方向光、背光輪廓光、接觸 AO 與背面深度擠出厚度殼層，將紙片角色升級為紮實 3D 立體感。

in vec2 fragTexCoord;
in vec4 fragColor;
in vec3 fragWorldPos;
in vec3 fragWorldNormal;
in vec2 fragLocalUV;

uniform sampler2D texture0; // 角色當前影格貼圖
uniform sampler2D texture1; // 2x4 真實攝影材質圖集 (1024x2048)
uniform vec4 colDiffuse;

uniform vec2 uTexelSize;
uniform vec3 uViewPos;
uniform vec3 uSunDir;
uniform vec3 uSunColor;
uniform float uNightFactor;
uniform float uShellLayer; // 0.0 = 主 3D 浮雕表面, 1.0 = 背面深度厚度殼層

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

void main()
{
	vec4 texelColor = texture(texture0, fragTexCoord);
	// 平滑 Alpha 裁切：保留柔和抗鋸齒邊緣同時不留方框滲色
	if (texelColor.a < 0.38)
	{
		discard;
	}

	vec3 V = normalize(uViewPos - fragWorldPos);
	vec3 N0 = normalize(fragWorldNormal);
	if (dot(N0, V) < 0.0)
	{
		N0 = -N0;
	}

	// 透過螢幕空間導數構造角色切線與副切線框架，讓貼圖凹凸完美對齊 3D 世界旋轉方向
	vec3 dPdx = dFdx(fragWorldPos);
	vec3 dPdy = dFdy(fragWorldPos);
	vec2 dUVdx = dFdx(fragTexCoord);
	vec2 dUVdy = dFdy(fragTexCoord);

	float det = dUVdx.x * dUVdy.y - dUVdy.x * dUVdx.y;
	vec3 tangent;
	vec3 bitangent;
	if (abs(det) > 1e-8)
	{
		float invDet = 1.0 / det;
		tangent = (dPdx * dUVdy.y - dPdy * dUVdx.y) * invDet;
		bitangent = (-dPdx * dUVdy.x + dPdy * dUVdx.x) * invDet;
		float tLen = length(tangent);
		float bLen = length(bitangent);
		tangent = (tLen > 1e-5) ? (tangent / tLen) : vec3(1.0, 0.0, 0.0);
		bitangent = (bLen > 1e-5) ? (bitangent / bLen) : vec3(0.0, 1.0, 0.0);
	}
	else
	{
		vec3 upRef = (abs(N0.y) < 0.95) ? vec3(0.0, 1.0, 0.0) : vec3(1.0, 0.0, 0.0);
		tangent = normalize(cross(upRef, N0));
		bitangent = normalize(cross(N0, tangent));
	}

	// 8 鄰域取樣建構「剪影 Alpha 邊緣圓弧 + 盔甲衣褶亮度」3D 雕刻法線
	vec2 stepUV = max(uTexelSize * 2.2, vec2(0.004));
	vec4 sL = texture(texture0, clamp(fragTexCoord - vec2(stepUV.x, 0.0), 0.0, 1.0));
	vec4 sR = texture(texture0, clamp(fragTexCoord + vec2(stepUV.x, 0.0), 0.0, 1.0));
	vec4 sU = texture(texture0, clamp(fragTexCoord - vec2(0.0, stepUV.y), 0.0, 1.0));
	vec4 sD = texture(texture0, clamp(fragTexCoord + vec2(0.0, stepUV.y), 0.0, 1.0));

	vec3 lumaW = vec3(0.299, 0.587, 0.114);
	float dAx = (sR.a - sL.a);
	float dAy = (sD.a - sU.a);
	float dLx = dot(sR.rgb - sL.rgb, lumaW) * min(sR.a, sL.a);
	float dLy = dot(sD.rgb - sU.rgb, lumaW) * min(sD.a, sU.a);

	// 注意 UV v 軸由上往下，而我們希望不透明邊緣向外自然彎曲，形成立體圓柱側邊
	vec3 sculptedN = normalize(
		N0 * 1.15
		- tangent * (dAx * 0.95 + dLx * 0.72)
		- bitangent * (dAy * 0.75 + dLy * 0.65)
	);

	// 背面深度擠出厚度殼層：呈現厚實深暗側壁立體體積
	if (uShellLayer > 0.5)
	{
		vec3 shellCol = texelColor.rgb * mix(vec3(0.46, 0.48, 0.56), vec3(0.32, 0.36, 0.48), uNightFactor);
		finalColor = vec4(shellCol, 1.0) * fragColor * colDiffuse;
		return;
	}

	// 自動分類人物材質（金屬盔甲/刀劍、皮甲木弓、暖調膚色、絲絨布料）
	float maxC = max(texelColor.r, max(texelColor.g, texelColor.b));
	float minC = min(texelColor.r, min(texelColor.g, texelColor.b));
	float sat = (maxC > 0.001) ? ((maxC - minC) / maxC) : 0.0;
	float luma = dot(texelColor.rgb, lumaW);

	bool isGold = (texelColor.r > 0.60 && texelColor.g > 0.44 && texelColor.b < 0.34 && sat > 0.35);
	bool isSteel = (sat < 0.24 && luma > 0.36 && luma < 0.90);
	bool isSkin = (texelColor.r > 0.48 && texelColor.g > 0.28 && texelColor.b > 0.16 &&
		texelColor.r > texelColor.g * 1.08 && texelColor.g > texelColor.b * 1.06 &&
		sat >= 0.22 && sat <= 0.65);
	bool isLeather = (!isSkin && !isGold && texelColor.r > texelColor.b * 1.25 && luma < 0.58);

	float metallic = (isGold || isSteel) ? 0.78 : 0.0;
	float shininess = isGold ? 64.0 : (isSteel ? 56.0 : (isLeather ? 24.0 : 14.0));
	float specAmt = isGold ? 0.48 : (isSteel ? 0.38 : (isLeather ? 0.14 : (isSkin ? 0.06 : 0.09)));

	// 微量融入真實皮革/織物微表面紋理（不毀損原本角色臉孔與精緻細節）
	vec2 bodyUV = fragLocalUV * vec2(1.4, 2.2) + fragWorldPos.xz * 0.12;
	vec3 microMat = SampleMaterialSlot(isLeather ? 4 : 7, bodyUV);
	float microLuma = dot(microMat, lumaW);
	float microGain = clamp(microLuma / 0.52, 0.80, 1.20);
	float microStrength = isSkin ? 0.06 : (metallic > 0.5 ? 0.12 : 0.24);
	vec3 albedo = texelColor.rgb * mix(vec3(1.0), (microMat / max(microLuma, 0.15)) * microGain, microStrength);

	// 太陽方向光 + 半球漫反射 + 膚色次表面柔光
	vec3 L = normalize(uSunDir);
	float rawNdotL = dot(sculptedN, L);
	float wrap = isSkin ? 0.45 : 0.28;
	float ndotl = clamp((rawNdotL + wrap) / (1.0 + wrap), 0.0, 1.0);

	vec3 shadowTint = mix(vec3(0.70, 0.75, 0.86), vec3(0.54, 0.60, 0.76), uNightFactor);
	vec3 sunTint = mix(vec3(1.18, 1.12, 1.02), vec3(0.88, 0.93, 1.06), uNightFactor);
	vec3 dirLight = mix(shadowTint, sunTint, smoothstep(0.05, 0.92, ndotl));

	// 金屬對照高光 + 非金屬布料/皮革高光
	vec3 H = normalize(L + V);
	float spec = pow(max(dot(sculptedN, H), 0.0), shininess) * specAmt * mix(1.0, 0.45, uNightFactor);
	vec3 specTint = mix(uSunColor, texelColor.rgb * 1.35 + vec3(0.25), metallic * 0.65);

	// 電影級背光輪廓光（Rim Light）：讓角色立體脫離地面背景
	float fresnel = pow(1.0 - max(dot(sculptedN, V), 0.0), 2.6);
	float rimMask = isSkin ? 0.08 : mix(0.20, 0.34, metallic);
	vec3 rimCol = mix(vec3(0.95, 0.92, 0.85), vec3(0.45, 0.58, 0.82), uNightFactor);

	// 腳底貼地接觸環境遮蔽（Contact AO）
	float footAO = mix(1.0, 0.84, smoothstep(0.76, 1.0, fragLocalUV.y));

	vec3 lit = albedo * dirLight * footAO + specTint * spec + rimCol * fresnel * rimMask * (0.45 + 0.55 * luma);
	finalColor = vec4(clamp(lit, 0.0, 1.0), 1.0) * fragColor * colDiffuse;
}
