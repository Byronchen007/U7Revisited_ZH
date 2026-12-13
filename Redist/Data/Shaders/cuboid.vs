#version 330

// Input vertex attributes
in vec3 vertexPosition;
in vec2 vertexTexCoord;
in vec3 vertexNormal;
in vec4 vertexColor;

// Input uniform values
uniform mat4 mvp;
uniform mat4 matModel;
uniform vec2 cuboidTexCoords[72];
// Per-face lighting tint (TOP, FRONT, RIGHT, BOTTOM, BACK, LEFT) — 6 verts/face.
uniform vec4 cuboidFaceLight[6];

// Output vertex attributes (to fragment shader)
out vec2 fragTexCoord;
out vec4 fragColor;
out vec3 fragWorldPos;
out vec3 fragWorldNormal;
out float fragLocalY;

// 依據 6 個面索引取得立方體本地法線 (TOP, FRONT, RIGHT, BOTTOM, BACK, LEFT)
vec3 GetCuboidLocalNormal(int faceIndex)
{
	if (faceIndex == 0) return vec3(0.0, 1.0, 0.0);
	if (faceIndex == 1) return vec3(0.0, 0.0, 1.0);
	if (faceIndex == 2) return vec3(1.0, 0.0, 0.0);
	if (faceIndex == 3) return vec3(0.0, -1.0, 0.0);
	if (faceIndex == 4) return vec3(0.0, 0.0, -1.0);
	return vec3(-1.0, 0.0, 0.0);
}

void main()
{
	int faceIdx = clamp(gl_VertexID / 6, 0, 5);
	fragTexCoord = cuboidTexCoords[gl_VertexID];
	fragColor = cuboidFaceLight[faceIdx];
	fragWorldPos = (matModel * vec4(vertexPosition, 1.0)).xyz;
	fragLocalY = vertexPosition.y;

	vec3 localN = GetCuboidLocalNormal(faceIdx);
	vec3 worldN = mat3(matModel) * localN;
	float nLen = length(worldN);
	fragWorldNormal = (nLen > 0.0001) ? (worldN / nLen) : localN;

	gl_Position = mvp * vec4(vertexPosition, 1.0);
}
