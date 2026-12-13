#version 330

// 真實寫實地表著色器頂點程式：傳遞貼圖 UV 與世界座標 XZ

in vec3 vertexPosition;
in vec2 vertexTexCoord;
in vec4 vertexColor;

uniform mat4 mvp;
uniform mat4 matModel;

out vec2 fragTexCoord;
out vec4 fragColor;
out vec2 fragWorldXZ;

void main()
{
	fragTexCoord = vertexTexCoord;
	fragColor = vertexColor;
	fragWorldXZ = (matModel * vec4(vertexPosition, 1.0)).xz;
	gl_Position = mvp * vec4(vertexPosition, 1.0);
}
