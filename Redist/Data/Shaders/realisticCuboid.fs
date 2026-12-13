#version 330

// 真實寫實建築立方體著色器（城牆、木牆、木柵欄、石階、地板）
// 結合原版門窗貼圖語意、三平面世界映射真實 PBR 材質、凹凸法線、方向光與貼地接觸陰影（Contact AO）。

in vec2 fragTexCoord;
in vec4 fragColor;
in vec3 fragWorldPos;
in vec3 fragWorldNormal;
in float fragLocalY;

uniform sampler2D texture0; // 原版立方體面貼圖
uniform sampler2D texture1; // 2x4 真實攝影級材質圖集 (1024x2048)
uniform vec4 colDiffuse;

uniform vec3 uViewPos;
uniform vec3 uSunDir;
uniform vec3 uSunColor;
uniform float uNightFactor;
uniform float uEnableRealistic;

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
	if (texelColor.a < 0.5)
	{
		discard;
	}

	if (uEnableRealistic < 0.5)
	{
		finalColor = texelColor * fragColor * colDiffuse;
		return;
	}

	vec3 V = normalize(uViewPos - fragWorldPos);
	vec3 N = normalize(fragWorldNormal);
	// 遊戲關閉背面剔除，確保薄牆雙面不會法線反轉黑屏
	if (dot(N, V) < 0.0)
	{
		N = -N;
	}
	vec3 absN = abs(N);

	// 根據原版立方體像素色相自動挑選對應的真實材質（石磚 / 木紋 / 紅磚 / 灰泥）
	float maxC = max(texelColor.r, max(texelColor.g, texelColor.b));
	float minC = min(texelColor.r, min(texelColor.g, texelColor.b));
	float sat = (maxC > 0.001) ? ((maxC - minC) / maxC) : 0.0;

	int chosenSlot = 3; // 預設灰石磚
	if (texelColor.g > texelColor.r * 1.15 && texelColor.g > texelColor.b * 1.15)
	{
		chosenSlot = 0; // 草苔／綠飾
	}
	else if (sat < 0.22)
	{
		chosenSlot = (maxC > 0.72) ? 7 : 3; // 淺色灰泥 or 灰色城牆石磚
	}
	else if (texelColor.r > texelColor.b * 1.45)
	{
		chosenSlot = (texelColor.r > texelColor.g * 1.65) ? 6 : 4; // 偏紅磚瓦 or 暖棕原木
	}
	else
	{
		chosenSlot = 7;
	}

	float matScale = (chosenSlot == 4) ? 0.42 : 0.34;
	vec3 realMat = SampleTriplanar(chosenSlot, fragWorldPos, absN, matScale);
	float realLuma = dot(realMat, vec3(0.299, 0.587, 0.114));

	// 取得貼圖自身梯度 + 真實材質微凹凸構造立體法線
	float texL0 = dot(texelColor.rgb, vec3(0.299, 0.587, 0.114));
	float texDx = dFdx(texL0);
	float texDy = dFdy(texL0);
	float matDx = dFdx(realLuma);
	float matDy = dFdy(realLuma);

	vec3 dPdx = dFdx(fragWorldPos);
	vec3 dPdy = dFdy(fragWorldPos);
	vec3 tangent = normalize(dPdx + vec3(1e-5));
	vec3 bitangent = normalize(dPdy + vec3(1e-5));
	float bumpAmt = 1.65;
	vec3 bumpedN = normalize(N - (tangent * (matDx * bumpAmt + texDx * 0.9)) - (bitangent * (matDy * bumpAmt + texDy * 0.9)));

	// 將真實材質細紋理融入原版建築像素（保持門框、窗戶、雕花與石塊原色彩比例）
	float realNorm = realLuma / 0.52;
	vec3 detailColor = texelColor.rgb * mix(vec3(1.0), realMat / max(realLuma, 0.15) * clamp(realNorm, 0.72, 1.32), 0.62);
	vec3 albedo = mix(detailColor, realMat * clamp(texL0 * 1.95, 0.18, 1.30), 0.34);

	// 太陽方向光 + 半球天光 + 貼地接觸陰影（Contact AO）
	vec3 L = normalize(uSunDir);
	float ndotl = dot(bumpedN, L);
	float diffuseFactor = clamp(ndotl * 0.5 + 0.5, 0.0, 1.0);
	vec3 shadowTint = mix(vec3(0.68, 0.73, 0.84), vec3(0.50, 0.56, 0.72), uNightFactor);
	vec3 sunTint = mix(vec3(1.14, 1.09, 1.00), vec3(0.85, 0.90, 1.05), uNightFactor);
	vec3 dirLight = mix(shadowTint, sunTint, smoothstep(0.15, 0.95, diffuseFactor));

	// 牆體底部近地面壓暗，凸顯建築厚重感
	float contactAO = mix(0.82, 1.0, smoothstep(0.0, 0.32, clamp(fragLocalY, 0.0, 1.0)));

	// 柔和 Blinn-Phong 高光
	vec3 H = normalize(L + V);
	float specPower = (chosenSlot == 3 || chosenSlot == 6) ? 28.0 : 18.0;
	float spec = pow(max(dot(bumpedN, H), 0.0), specPower) * mix(0.08, 0.03, uNightFactor);

	vec3 lit = albedo * dirLight * contactAO + uSunColor * spec;
	finalColor = vec4(clamp(lit, 0.0, 1.0), texelColor.a) * fragColor * colDiffuse;
}
