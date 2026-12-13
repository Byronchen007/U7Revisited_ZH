#version 330

// Palette-index flat (water glisten etc.), lit by the terrain light map.
// texture0: index map (R = palette index, A = opacity). texture1: 256x1 palette LUT.

in vec2 fragTexCoord;
in vec4 fragColor;
in vec2 fragWorldXZ;

uniform sampler2D texture0;
uniform sampler2D texture1;
uniform sampler2D texture2;   // terrain light map (MATERIAL_MAP_NORMAL slot)
uniform vec4 colDiffuse;
uniform vec2 lightOrigin;
uniform float lightSize;
uniform vec4 lightAmbient;

uniform vec3 uViewPos;
uniform vec3 uSunDir;
uniform vec3 uSunColor;
uniform float uNightFactor;
uniform float uTime;
uniform float uEnableRealistic;
uniform float uFlatRealisticMode;

out vec4 finalColor;

vec4 CellLight()
{
	vec2 cell = floor(fragWorldXZ) - lightOrigin;
	if (cell.x < 0.0 || cell.y < 0.0 || cell.x >= lightSize || cell.y >= lightSize)
		return lightAmbient;
	return vec4(texelFetch(texture2, ivec2(cell), 0).rgb, 1.0);
}

void main()
{
	vec4 indexSample = texture(texture0, fragTexCoord);
	if (indexSample.a < 0.5)
		discard;

	int idx = int(indexSample.r * 255.0 + 0.5);
	vec4 texelColor = texture(texture1, vec2((float(idx) + 0.5) / 256.0, 0.5));
	if (texelColor.a < 0.01)
		discard;

	vec4 cellLight = CellLight();
	float blueBias = texelColor.b - max(texelColor.r, texelColor.g);
	if (uEnableRealistic > 0.5 && uFlatRealisticMode > 1.5 && blueBias > 0.03)
	{
		vec3 V = normalize(uViewPos - vec3(fragWorldXZ.x, 0.0, fragWorldXZ.y));
		vec3 L = normalize(uSunDir);
		float lightLuma = dot(cellLight.rgb, vec3(0.299, 0.587, 0.114));
		float baseLuma = dot(texelColor.rgb, vec3(0.299, 0.587, 0.114));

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
		finalColor = vec4(clamp(litWater, 0.0, 1.0), texelColor.a) * colDiffuse * fragColor * cellLight;
		return;
	}

	finalColor = texelColor * colDiffuse * fragColor * cellLight;
}
