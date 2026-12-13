#version 330

// 真實寫實 3D 模型／斜屋頂著色器頂點程式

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

void main()
{
	fragTexCoord = vertexTexCoord;
	fragColor = vertexColor;
	fragWorldPos = (matModel * vec4(vertexPosition, 1.0)).xyz;

	vec3 worldN = mat3(matModel) * vertexNormal;
	float len = length(worldN);
	fragWorldNormal = (len > 0.0001) ? (worldN / len) : vec3(0.0);

	gl_Position = mvp * vec4(vertexPosition, 1.0);
}
