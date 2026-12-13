#version 330

// 3D 角色地面投射陰影片段程式：
// 依照人物當前貼圖剪影即時投影並柔化邊緣，形成跟隨太陽方向與動作姿態的真實動態地影。

in vec2 fragTexCoord;
in vec4 fragColor;

uniform sampler2D texture0;
uniform vec4 colDiffuse;

uniform vec2 uTexelSize;
uniform float uSpriteAngleRad;
uniform float uShadowAlpha;

out vec4 finalColor;

float SampleAlphaRot(vec2 uv, float ang)
{
	vec2 p = uv - vec2(0.5);
	if (abs(ang) > 0.001)
	{
		float c = cos(ang);
		float s = sin(ang);
		p = vec2(p.x * c - p.y * s, p.x * s + p.y * c);
	}
	p += vec2(0.5);
	if (p.x < 0.0 || p.x > 1.0 || p.y < 0.0 || p.y > 1.0)
	{
		return 0.0;
	}
	return texture(texture0, p).a;
}

void main()
{
	vec2 stepUV = max(uTexelSize * 2.0, vec2(0.012));
	float a0 = SampleAlphaRot(fragTexCoord, uSpriteAngleRad);
	float a1 = SampleAlphaRot(fragTexCoord + vec2(stepUV.x, 0.0), uSpriteAngleRad);
	float a2 = SampleAlphaRot(fragTexCoord - vec2(stepUV.x, 0.0), uSpriteAngleRad);
	float a3 = SampleAlphaRot(fragTexCoord + vec2(0.0, stepUV.y), uSpriteAngleRad);
	float a4 = SampleAlphaRot(fragTexCoord - vec2(0.0, stepUV.y), uSpriteAngleRad);

	float mask = (a0 * 2.0 + a1 + a2 + a3 + a4) / 6.0;
	if (mask < 0.08)
	{
		discard;
	}

	// 距腳底越遠（頭頂端 v -> 0）陰影自然柔和淡出
	float distFade = mix(0.42, 1.0, smoothstep(0.05, 0.95, fragTexCoord.y));
	float alpha = clamp(mask * distFade * uShadowAlpha * colDiffuse.a * fragColor.a, 0.0, 0.72);
	finalColor = vec4(0.05, 0.07, 0.12, alpha);
}
