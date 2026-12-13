#version 330

// 真實 3D 立體角色著色器頂點程式：
// 接收程序化生成的 16x20 曲面立體凸起角色網格，輸出世界位置、曲面法線與 UV。

in vec3 vertexPosition;
in vec2 vertexTexCoord;
in vec3 vertexNormal;
in vec4 vertexColor;

uniform mat4 mvp;
uniform mat4 matModel;

out vec2 fragTexCoord;
out vec4 fragColor;
out vec3 fragWorldPos;
out vec3 fragWorldNormal;
out vec2 fragLocalUV;

void main()
{
	fragTexCoord = vertexTexCoord;
	fragLocalUV = vertexTexCoord;
	fragColor = vertexColor;
	fragWorldPos = (matModel * vec4(vertexPosition, 1.0)).xyz;

	// 使用轉置逆矩陣或正規化模型基底轉換法線，以抵抗非等比例縮放造成的法線歪斜
	mat3 normalMat = mat3(transpose(inverse(matModel)));
	vec3 worldN = normalMat * vertexNormal;
	float len = length(worldN);
	fragWorldNormal = (len > 0.0001) ? (worldN / len) : vec3(0.0, 0.0, 1.0);

	gl_Position = mvp * vec4(vertexPosition, 1.0);
}
