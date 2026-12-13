///////////////////////////////////////////////////////////////////////////
//
// Name:     REALISTICMATERIALS.CPP
// Purpose:  載入 2x4 真實材質圖集與寫實 PBR 著色器，並提供 3D 主角/NPC 浮雕與投射陰影渲染
//
///////////////////////////////////////////////////////////////////////////

#include "RealisticMaterials.h"
#include "raymath.h"
#include "rlgl.h"

#include <algorithm>
#include <array>
#include <cmath>
#include <filesystem>
#include <string>
#include <vector>

namespace RealisticMaterials
{
	namespace
	{
		bool s_enabled = true;
		bool s_charactersEnabled = true;
		bool s_initialized = false;

		Texture2D s_materialAtlas{};
		Shader s_terrainShader{};
		Shader s_modelShader{};
		Shader s_characterShader{};
		Shader s_shadowShader{};
		unsigned int s_cachedCuboidShaderId = 0;
		unsigned int s_cachedFlatShaderId = 0;
		unsigned int s_cachedFlatPaletteShaderId = 0;

		Mesh s_characterReliefMesh{};
		Mesh s_shadowQuadMesh{};
		bool s_characterMeshReady = false;
		bool s_shadowMeshReady = false;
		Material s_characterMat{};
		Material s_shadowMat{};

		Vector3 s_lastViewPos = { 0.0f, 20.0f, 0.0f };
		Vector3 s_lastSunDir = { 0.58f, 0.72f, 0.38f };
		Vector3 s_lastSunColor = { 1.0f, 1.0f, 1.0f };
		float s_lastNightFactor = 0.0f;
		float s_lastTimeSec = 0.0f;

		struct ShaderUniformLocs
		{
			int viewPos = -1;
			int sunDir = -1;
			int sunColor = -1;
			int nightFactor = -1;
			int time = -1;
			int patchOrigin = -1;
			int patchSize = -1;
			int isRoof = -1;
			int alphaCutoff = -1;
			int enableRealistic = -1;
			int flatRealisticMode = -1;
			int texelSize = -1;
			int shellLayer = -1;
			int spriteAngleRad = -1;
			int shadowAlpha = -1;
		};

		ShaderUniformLocs s_terrainLocs{};
		ShaderUniformLocs s_cuboidLocs{};
		ShaderUniformLocs s_modelLocs{};
		ShaderUniformLocs s_characterLocs{};
		ShaderUniformLocs s_shadowLocs{};
		ShaderUniformLocs s_flatLocs{};
		ShaderUniformLocs s_flatPaletteLocs{};

		std::string ResolveAssetPath(const std::string& relPath)
		{
			const std::array<std::string, 2> candidates = {
				relPath,
				"Redist/" + relPath
			};
			std::error_code ec;
			for (const std::string& candidate : candidates)
			{
				if (std::filesystem::exists(candidate, ec))
				{
					return candidate;
				}
			}
			return relPath;
		}

		Shader LoadShaderResolved(const char* vsRelPath, const char* fsRelPath)
		{
			const std::string vsPath = vsRelPath ? ResolveAssetPath(vsRelPath) : std::string();
			const std::string fsPath = fsRelPath ? ResolveAssetPath(fsRelPath) : std::string();
			return LoadShader(vsRelPath ? vsPath.c_str() : nullptr, fsRelPath ? fsPath.c_str() : nullptr);
		}

		void CacheCommonLocs(Shader sh, ShaderUniformLocs& out)
		{
			out = {};
			if (sh.id == 0)
			{
				return;
			}
			out.viewPos = GetShaderLocation(sh, "uViewPos");
			out.sunDir = GetShaderLocation(sh, "uSunDir");
			out.sunColor = GetShaderLocation(sh, "uSunColor");
			out.nightFactor = GetShaderLocation(sh, "uNightFactor");
			out.time = GetShaderLocation(sh, "uTime");
			out.patchOrigin = GetShaderLocation(sh, "uPatchOrigin");
			out.patchSize = GetShaderLocation(sh, "uPatchSize");
			out.isRoof = GetShaderLocation(sh, "uIsRoof");
			out.alphaCutoff = GetShaderLocation(sh, "alphaCutoff");
			out.enableRealistic = GetShaderLocation(sh, "uEnableRealistic");
			out.flatRealisticMode = GetShaderLocation(sh, "uFlatRealisticMode");
			out.texelSize = GetShaderLocation(sh, "uTexelSize");
			out.shellLayer = GetShaderLocation(sh, "uShellLayer");
			out.spriteAngleRad = GetShaderLocation(sh, "uSpriteAngleRad");
			out.shadowAlpha = GetShaderLocation(sh, "uShadowAlpha");

			// 確保 texture1 / texture2 綁定至 Raylib SPECULAR / NORMAL 貼圖槽位
			int tex1Loc = GetShaderLocation(sh, "texture1");
			if (tex1Loc >= 0)
			{
				const_cast<int*>(sh.locs)[SHADER_LOC_MAP_SPECULAR] = tex1Loc;
			}
			int tex2Loc = GetShaderLocation(sh, "texture2");
			if (tex2Loc >= 0)
			{
				const_cast<int*>(sh.locs)[SHADER_LOC_MAP_NORMAL] = tex2Loc;
			}
		}

		void PushLightUniforms(Shader sh, const ShaderUniformLocs& locs, Vector3 viewPos, Vector3 sunDir,
			Vector3 sunCol, float nightFactor, float timeSec, float enableVal)
		{
			if (sh.id == 0)
			{
				return;
			}
			if (locs.viewPos >= 0)
			{
				float vp[3] = { viewPos.x, viewPos.y, viewPos.z };
				SetShaderValue(sh, locs.viewPos, vp, SHADER_UNIFORM_VEC3);
			}
			if (locs.sunDir >= 0)
			{
				float sd[3] = { sunDir.x, sunDir.y, sunDir.z };
				SetShaderValue(sh, locs.sunDir, sd, SHADER_UNIFORM_VEC3);
			}
			if (locs.sunColor >= 0)
			{
				float sc[3] = { sunCol.x, sunCol.y, sunCol.z };
				SetShaderValue(sh, locs.sunColor, sc, SHADER_UNIFORM_VEC3);
			}
			if (locs.nightFactor >= 0)
			{
				SetShaderValue(sh, locs.nightFactor, &nightFactor, SHADER_UNIFORM_FLOAT);
			}
			if (locs.time >= 0)
			{
				SetShaderValue(sh, locs.time, &timeSec, SHADER_UNIFORM_FLOAT);
			}
			if (locs.enableRealistic >= 0)
			{
				SetShaderValue(sh, locs.enableRealistic, &enableVal, SHADER_UNIFORM_FLOAT);
			}
		}

		// 建立 16x20 圓弧立體凸起的角色浮雕網格：中心向攝影機隆起 z=1.0，四邊柔和收束至 z=0.0
		Mesh BuildCharacterReliefMesh(int segX, int segY)
		{
			Mesh mesh{};
			const int cols = segX + 1;
			const int rows = segY + 1;
			mesh.vertexCount = cols * rows;
			mesh.triangleCount = segX * segY * 2;

			mesh.vertices = static_cast<float*>(RL_CALLOC(mesh.vertexCount * 3, sizeof(float)));
			mesh.texcoords = static_cast<float*>(RL_CALLOC(mesh.vertexCount * 2, sizeof(float)));
			mesh.normals = static_cast<float*>(RL_CALLOC(mesh.vertexCount * 3, sizeof(float)));
			mesh.indices = static_cast<unsigned short*>(RL_CALLOC(mesh.triangleCount * 3, sizeof(unsigned short)));

			constexpr float kPi = 3.1415926535f;
			for (int iy = 0; iy < rows; ++iy)
			{
				const float v = static_cast<float>(iy) / static_cast<float>(segY); // 0=頭頂, 1=腳底
				const float y = 0.5f - v;
				const float sinV = std::sinf(v * kPi);
				const float profileV = std::powf(std::max(0.0f, sinV), 0.65f);
				const float dProfileVdY = (sinV > 1e-4f)
					? (-0.65f * kPi * std::cosf(v * kPi) * std::powf(sinV, -0.35f))
					: 0.0f;

				for (int ix = 0; ix < cols; ++ix)
				{
					const float u = static_cast<float>(ix) / static_cast<float>(segX);
					const float x = u - 0.5f;
					const float sinU = std::sinf(u * kPi);
					const float z = sinU * profileV;

					const float dzdx = kPi * std::cosf(u * kPi) * profileV * 0.28f;
					const float dzdy = sinU * dProfileVdY * 0.18f;
					Vector3 n = Vector3Normalize(Vector3{ -dzdx, -dzdy, 1.0f });

					const int idx = iy * cols + ix;
					mesh.vertices[idx * 3 + 0] = x;
					mesh.vertices[idx * 3 + 1] = y;
					mesh.vertices[idx * 3 + 2] = z;

					mesh.texcoords[idx * 2 + 0] = u;
					mesh.texcoords[idx * 2 + 1] = v;

					mesh.normals[idx * 3 + 0] = n.x;
					mesh.normals[idx * 3 + 1] = n.y;
					mesh.normals[idx * 3 + 2] = n.z;
				}
			}

			int k = 0;
			for (int iy = 0; iy < segY; ++iy)
			{
				for (int ix = 0; ix < segX; ++ix)
				{
					const unsigned short a = static_cast<unsigned short>(iy * cols + ix);
					const unsigned short b = static_cast<unsigned short>(a + 1);
					const unsigned short c = static_cast<unsigned short>((iy + 1) * cols + ix);
					const unsigned short d = static_cast<unsigned short>(c + 1);

					mesh.indices[k++] = a;
					mesh.indices[k++] = c;
					mesh.indices[k++] = b;

					mesh.indices[k++] = b;
					mesh.indices[k++] = c;
					mesh.indices[k++] = d;
				}
			}

			UploadMesh(&mesh, false);
			return mesh;
		}

		// 建立地面投影四邊形：z=0 對應腳底 (v=1)，z=1 對應頭頂影端 (v=0)
		Mesh BuildShadowQuadMesh()
		{
			Mesh mesh{};
			mesh.vertexCount = 4;
			mesh.triangleCount = 2;

			mesh.vertices = static_cast<float*>(RL_CALLOC(4 * 3, sizeof(float)));
			mesh.texcoords = static_cast<float*>(RL_CALLOC(4 * 2, sizeof(float)));
			mesh.normals = static_cast<float*>(RL_CALLOC(4 * 3, sizeof(float)));
			mesh.indices = static_cast<unsigned short*>(RL_CALLOC(6, sizeof(unsigned short)));

			// V0: (-0.5, 0, 0) -> (0, 1) 腳底左
			// V1: (+0.5, 0, 0) -> (1, 1) 腳底右
			// V2: (-0.5, 0, 1) -> (0, 0) 頭頂左
			// V3: (+0.5, 0, 1) -> (1, 0) 頭頂右
			const float verts[12] = {
				-0.5f, 0.0f, 0.0f,
				 0.5f, 0.0f, 0.0f,
				-0.5f, 0.0f, 1.0f,
				 0.5f, 0.0f, 1.0f
			};
			const float uvs[8] = {
				0.0f, 1.0f,
				1.0f, 1.0f,
				0.0f, 0.0f,
				1.0f, 0.0f
			};
			const float norms[12] = {
				0.0f, 1.0f, 0.0f,
				0.0f, 1.0f, 0.0f,
				0.0f, 1.0f, 0.0f,
				0.0f, 1.0f, 0.0f
			};
			const unsigned short idxs[6] = { 0, 2, 1, 1, 2, 3 };

			std::copy(verts, verts + 12, mesh.vertices);
			std::copy(uvs, uvs + 8, mesh.texcoords);
			std::copy(norms, norms + 12, mesh.normals);
			std::copy(idxs, idxs + 6, mesh.indices);

			UploadMesh(&mesh, false);
			return mesh;
		}

		// 以世界空間正交三軸與位置構造 Raylib Matrix（右手法則，欄向量基底）
		Matrix MakeBasisTransform(Vector3 axisX, Vector3 axisY, Vector3 axisZ, Vector3 pos)
		{
			Matrix m{};
			m.m0 = axisX.x; m.m4 = axisY.x; m.m8 = axisZ.x;  m.m12 = pos.x;
			m.m1 = axisX.y; m.m5 = axisY.y; m.m9 = axisZ.y;  m.m13 = pos.y;
			m.m2 = axisX.z; m.m6 = axisY.z; m.m10 = axisZ.z; m.m14 = pos.z;
			m.m3 = 0.0f;    m.m7 = 0.0f;    m.m11 = 0.0f;    m.m15 = 1.0f;
			return m;
		}
	}

	void SetEnabled(bool enabled)
	{
		s_enabled = enabled;
	}

	bool IsEnabled()
	{
		return s_enabled;
	}

	void SetCharactersEnabled(bool enabled)
	{
		s_charactersEnabled = enabled;
	}

	bool IsCharactersEnabled()
	{
		return s_charactersEnabled;
	}

	void Init()
	{
		if (s_initialized || !IsWindowReady())
		{
			return;
		}
		s_initialized = true;

		const std::string atlasPath = ResolveAssetPath("Data/RealisticMaterials/material_atlas.png");
		std::error_code ec;
		if (std::filesystem::exists(atlasPath, ec))
		{
			Image img = LoadImage(atlasPath.c_str());
			if (img.data != nullptr)
			{
				s_materialAtlas = LoadTextureFromImage(img);
				UnloadImage(img);
				if (s_materialAtlas.id > 0)
				{
					GenTextureMipmaps(&s_materialAtlas);
					SetTextureFilter(s_materialAtlas, TEXTURE_FILTER_ANISOTROPIC_4X);
					SetTextureWrap(s_materialAtlas, TEXTURE_WRAP_CLAMP);
					TraceLog(LOG_INFO, "RealisticMaterials: loaded atlas %dx%d from %s",
						s_materialAtlas.width, s_materialAtlas.height, atlasPath.c_str());
				}
			}
		}
		else
		{
			TraceLog(LOG_WARNING, "RealisticMaterials: material_atlas.png not found at %s", atlasPath.c_str());
		}

		s_terrainShader = LoadShaderResolved("Data/Shaders/realisticTerrain.vs", "Data/Shaders/realisticTerrain.fs");
		CacheCommonLocs(s_terrainShader, s_terrainLocs);
		if (s_terrainShader.id == 0)
		{
			TraceLog(LOG_ERROR, "RealisticMaterials: failed to load realisticTerrain shader");
		}

		s_modelShader = LoadShaderResolved("Data/Shaders/realisticModel.vs", "Data/Shaders/realisticModel.fs");
		CacheCommonLocs(s_modelShader, s_modelLocs);
		if (s_modelShader.id == 0)
		{
			TraceLog(LOG_ERROR, "RealisticMaterials: failed to load realisticModel shader");
		}
		else
		{
			SetModelShaderMode(0.0f, 0.5f);
		}

		s_characterShader = LoadShaderResolved("Data/Shaders/realisticCharacter.vs", "Data/Shaders/realisticCharacter.fs");
		CacheCommonLocs(s_characterShader, s_characterLocs);
		if (s_characterShader.id == 0)
		{
			TraceLog(LOG_ERROR, "RealisticMaterials: failed to load realisticCharacter shader");
		}
		else
		{
			s_characterReliefMesh = BuildCharacterReliefMesh(16, 20);
			s_characterMeshReady = (s_characterReliefMesh.vertexCount > 0);
			s_characterMat = LoadMaterialDefault();
			s_characterMat.shader = s_characterShader;
		}

		s_shadowShader = LoadShaderResolved("Data/Shaders/characterShadow.vs", "Data/Shaders/characterShadow.fs");
		CacheCommonLocs(s_shadowShader, s_shadowLocs);
		if (s_shadowShader.id == 0)
		{
			TraceLog(LOG_ERROR, "RealisticMaterials: failed to load characterShadow shader");
		}
		else
		{
			s_shadowQuadMesh = BuildShadowQuadMesh();
			s_shadowMeshReady = (s_shadowQuadMesh.vertexCount > 0);
			s_shadowMat = LoadMaterialDefault();
			s_shadowMat.shader = s_shadowShader;
		}
	}

	void Shutdown()
	{
		if (s_materialAtlas.id > 0)
		{
			UnloadTexture(s_materialAtlas);
			s_materialAtlas = {};
		}
		if (s_terrainShader.id > 0)
		{
			UnloadShader(s_terrainShader);
			s_terrainShader = {};
		}
		if (s_modelShader.id > 0)
		{
			UnloadShader(s_modelShader);
			s_modelShader = {};
		}
		if (s_characterShader.id > 0)
		{
			UnloadShader(s_characterShader);
			s_characterShader = {};
		}
		if (s_shadowShader.id > 0)
		{
			UnloadShader(s_shadowShader);
			s_shadowShader = {};
		}
		if (s_characterMeshReady)
		{
			UnloadMesh(s_characterReliefMesh);
			s_characterReliefMesh = {};
			s_characterMeshReady = false;
		}
		if (s_shadowMeshReady)
		{
			UnloadMesh(s_shadowQuadMesh);
			s_shadowQuadMesh = {};
			s_shadowMeshReady = false;
		}
		// 僅釋放 LoadMaterialDefault 建立的 maps 陣列，不手動釋放外部借用的貼圖
		if (s_characterMat.maps != nullptr)
		{
			RL_FREE(s_characterMat.maps);
			s_characterMat.maps = nullptr;
		}
		if (s_shadowMat.maps != nullptr)
		{
			RL_FREE(s_shadowMat.maps);
			s_shadowMat.maps = nullptr;
		}
		s_terrainLocs = {};
		s_cuboidLocs = {};
		s_modelLocs = {};
		s_characterLocs = {};
		s_shadowLocs = {};
		s_flatLocs = {};
		s_flatPaletteLocs = {};
		s_cachedCuboidShaderId = 0;
		s_cachedFlatShaderId = 0;
		s_cachedFlatPaletteShaderId = 0;
		s_initialized = false;
	}

	bool IsReady()
	{
		return s_enabled && s_materialAtlas.id > 0;
	}

	bool IsCharactersReady()
	{
		return s_charactersEnabled && s_characterShader.id > 0 && s_characterMeshReady && s_materialAtlas.id > 0;
	}

	Texture2D GetMaterialAtlas()
	{
		return s_materialAtlas;
	}

	Shader GetTerrainShader()
	{
		return s_terrainShader;
	}

	Shader GetModelShader()
	{
		return s_modelShader;
	}

	void SetModelShaderMode(float isRoof, float alphaCutoff)
	{
		if (s_modelShader.id == 0)
		{
			return;
		}
		if (s_modelLocs.isRoof >= 0)
		{
			SetShaderValue(s_modelShader, s_modelLocs.isRoof, &isRoof, SHADER_UNIFORM_FLOAT);
		}
		if (s_modelLocs.alphaCutoff >= 0)
		{
			SetShaderValue(s_modelShader, s_modelLocs.alphaCutoff, &alphaCutoff, SHADER_UNIFORM_FLOAT);
		}
	}

	void UpdateFrameUniforms(Vector3 viewPos, float timeSec, Color dayNightColor, bool isDay, bool dungeonView, Shader cuboidShader)
	{
		if (cuboidShader.id > 0 && cuboidShader.id != s_cachedCuboidShaderId)
		{
			CacheCommonLocs(cuboidShader, s_cuboidLocs);
			s_cachedCuboidShaderId = cuboidShader.id;
		}

		const float nightFactor = (dungeonView || !isDay) ? 1.0f : 0.0f;
		// 以穩定的 45 度黃金日照角照射等距 3D 世界，讓牆面、角色與地形明暗分明
		Vector3 sunDir = Vector3Normalize(Vector3{ 0.58f, 0.72f, 0.38f });
		const float r = dayNightColor.r / 255.0f;
		const float g = dayNightColor.g / 255.0f;
		const float b = dayNightColor.b / 255.0f;
		Vector3 sunColor = {
			std::max(0.28f, r),
			std::max(0.30f, g),
			std::max(0.38f, b)
		};
		const float enableVal = IsReady() ? 1.0f : 0.0f;

		s_lastViewPos = viewPos;
		s_lastSunDir = sunDir;
		s_lastSunColor = sunColor;
		s_lastNightFactor = nightFactor;
		s_lastTimeSec = timeSec;

		PushLightUniforms(s_terrainShader, s_terrainLocs, viewPos, sunDir, sunColor, nightFactor, timeSec, enableVal);
		PushLightUniforms(cuboidShader, s_cuboidLocs, viewPos, sunDir, sunColor, nightFactor, timeSec, enableVal);
		PushLightUniforms(s_modelShader, s_modelLocs, viewPos, sunDir, sunColor, nightFactor, timeSec, enableVal);
		PushLightUniforms(s_characterShader, s_characterLocs, viewPos, sunDir, sunColor, nightFactor, timeSec,
			IsCharactersReady() ? 1.0f : 0.0f);
	}

	void UpdateFlatShadersUniforms(Shader flatShader, Shader flatPaletteShader)
	{
		const float enableVal = IsReady() ? 1.0f : 0.0f;
		if (flatShader.id > 0)
		{
			if (flatShader.id != s_cachedFlatShaderId)
			{
				CacheCommonLocs(flatShader, s_flatLocs);
				s_cachedFlatShaderId = flatShader.id;
			}
			PushLightUniforms(flatShader, s_flatLocs, s_lastViewPos, s_lastSunDir, s_lastSunColor,
				s_lastNightFactor, s_lastTimeSec, enableVal);
		}
		if (flatPaletteShader.id > 0)
		{
			if (flatPaletteShader.id != s_cachedFlatPaletteShaderId)
			{
				s_flatPaletteLocs = {};
				s_flatPaletteLocs.viewPos = GetShaderLocation(flatPaletteShader, "uViewPos");
				s_flatPaletteLocs.sunDir = GetShaderLocation(flatPaletteShader, "uSunDir");
				s_flatPaletteLocs.sunColor = GetShaderLocation(flatPaletteShader, "uSunColor");
				s_flatPaletteLocs.nightFactor = GetShaderLocation(flatPaletteShader, "uNightFactor");
				s_flatPaletteLocs.time = GetShaderLocation(flatPaletteShader, "uTime");
				s_flatPaletteLocs.enableRealistic = GetShaderLocation(flatPaletteShader, "uEnableRealistic");
				s_flatPaletteLocs.flatRealisticMode = GetShaderLocation(flatPaletteShader, "uFlatRealisticMode");
				s_cachedFlatPaletteShaderId = flatPaletteShader.id;
			}
			PushLightUniforms(flatPaletteShader, s_flatPaletteLocs, s_lastViewPos, s_lastSunDir, s_lastSunColor,
				s_lastNightFactor, s_lastTimeSec, enableVal);
		}
	}

	void SetFlatShaderRealisticMode(Shader shader, float mode)
	{
		if (shader.id == 0)
		{
			return;
		}
		int loc = -1;
		if (shader.id == s_cachedFlatShaderId)
		{
			loc = s_flatLocs.flatRealisticMode;
		}
		else if (shader.id == s_cachedFlatPaletteShaderId)
		{
			loc = s_flatPaletteLocs.flatRealisticMode;
		}
		else
		{
			loc = GetShaderLocation(shader, "uFlatRealisticMode");
		}
		if (loc >= 0)
		{
			SetShaderValue(shader, loc, &mode, SHADER_UNIFORM_FLOAT);
		}
	}

	float GetFlatRealisticModeForShape(int shapeId, bool isSerpentIsle)
	{
		// 模式 2.0：海岸浪花（surf）與動態水波（waves），與寫實海浪／沙灘無縫融合
		switch (shapeId)
		{
			case 384: case 612: case 613: case 632: case 699: case 736:
			case 737: case 751: case 808: case 834: case 875: case 907:
			case 911: case 918: case 985: case 1008: case 1009: case 1012:
			case 1020: case 1022:
				return 2.0f;
			default:
				break;
		}
		if (isSerpentIsle && (shapeId == 779 || shapeId == 941))
		{
			return 2.0f;
		}

		// 模式 1.0：冰面、山頂天花板、大型石木地板與地毯
		switch (shapeId)
		{
			case 180: case 182: case 183: case 189: case 234: case 269:
			case 324: case 367: case 368: case 369: case 370: case 388:
			case 463: case 513: case 750: case 829: case 969: case 983:
			case 1016:
				return 1.0f;
			default:
				break;
		}
		// 巨蛇之島雪山山形
		if (isSerpentIsle && (shapeId == 436 || shapeId == 437 || shapeId == 444 || shapeId == 448 || shapeId == 466))
		{
			return 1.0f;
		}

		// 其餘小型道具（鑰匙 641、鑰匙圈 485、書本、武器、熔岩、裂縫等）維持原版清晰呈現
		return 0.0f;
	}

	void UpdateTerrainPatchUniforms(int patchOriginX, int patchOriginZ, int patchSize)
	{
		if (s_terrainShader.id == 0)
		{
			return;
		}
		if (s_terrainLocs.patchOrigin >= 0)
		{
			float orig[2] = { static_cast<float>(patchOriginX), static_cast<float>(patchOriginZ) };
			SetShaderValue(s_terrainShader, s_terrainLocs.patchOrigin, orig, SHADER_UNIFORM_VEC2);
		}
		if (s_terrainLocs.patchSize >= 0)
		{
			float sz = static_cast<float>(patchSize);
			SetShaderValue(s_terrainShader, s_terrainLocs.patchSize, &sz, SHADER_UNIFORM_FLOAT);
		}
	}

	void DrawRealisticCharacter3D(
		const Camera3D& camera,
		Texture2D texture,
		Vector3 centerPos,
		Vector2 dims,
		float billboardAngleDeg,
		Color lighting,
		bool breatheAnim,
		float phaseSeed)
	{
		if (!IsCharactersReady() || texture.id == 0 || texture.width <= 0 || texture.height <= 0)
		{
			return;
		}

		// 構造與 Raylib DrawBillboardPro 一致的正交朝向基底：
		// 正交視角取 camera.position - camera.target 以避免畫面邊緣傾倒；透視視角取朝向攝影機方向
		Vector3 forward = (camera.projection == CAMERA_ORTHOGRAPHIC)
			? Vector3Subtract(camera.position, camera.target)
			: Vector3Subtract(camera.position, centerPos);
		if (Vector3LengthSqr(forward) < 1e-6f)
		{
			forward = Vector3{ 0.0f, 0.0f, 1.0f };
		}
		else
		{
			forward = Vector3Normalize(forward);
		}

		Vector3 worldUp = Vector3{ 0.0f, 1.0f, 0.0f };
		Vector3 right = Vector3CrossProduct(worldUp, forward);
		if (Vector3LengthSqr(right) < 1e-6f)
		{
			right = Vector3{ 1.0f, 0.0f, 0.0f };
		}
		else
		{
			right = Vector3Normalize(right);
		}
		Vector3 trueUp = Vector3Normalize(Vector3CrossProduct(forward, right));

		// 若有 +/-45 度等旋轉角度，繞 forward 軸旋轉 right 與 trueUp（正角順逆維持與 DrawBillboardPro 一致）
		if (std::fabsf(billboardAngleDeg) > 0.01f)
		{
			const float rad = billboardAngleDeg * DEG2RAD;
			right = Vector3RotateByAxisAngle(right, forward, rad);
			trueUp = Vector3RotateByAxisAngle(trueUp, forward, rad);
		}

		// 輕微待機呼吸動畫，同時向下對齊維持雙腳位置穩定
		float width = dims.x;
		float height = dims.y;
		Vector3 drawCenter = centerPos;
		if (breatheAnim)
		{
			const float breath = std::sinf(s_lastTimeSec * 2.5f + phaseSeed);
			const float newHeight = height * (1.0f + 0.012f * breath);
			drawCenter = Vector3Add(drawCenter, Vector3Scale(trueUp, (newHeight - height) * 0.5f));
			height = newHeight;
		}

		if (s_characterLocs.texelSize >= 0)
		{
			float ts[2] = { 1.0f / static_cast<float>(texture.width), 1.0f / static_cast<float>(texture.height) };
			SetShaderValue(s_characterShader, s_characterLocs.texelSize, ts, SHADER_UNIFORM_VEC2);
		}

		s_characterMat.shader = s_characterShader;
		s_characterMat.maps[MATERIAL_MAP_DIFFUSE].texture = texture;
		s_characterMat.maps[MATERIAL_MAP_DIFFUSE].color = lighting;
		s_characterMat.maps[MATERIAL_MAP_SPECULAR].texture = s_materialAtlas;

		const float thickness = std::clamp(std::min(width, height) * 0.25f, 0.14f, 0.48f);

		// Pass 1：背面深度擠出厚度殼層，營造側面立體人物體積
		if (s_characterLocs.shellLayer >= 0)
		{
			float shellVal = 1.0f;
			SetShaderValue(s_characterShader, s_characterLocs.shellLayer, &shellVal, SHADER_UNIFORM_FLOAT);
		}
		{
			Vector3 shellPos = Vector3Subtract(drawCenter, Vector3Scale(forward, thickness * 0.42f));
			Matrix matShell = MakeBasisTransform(
				Vector3Scale(right, width * 1.035f),
				Vector3Scale(trueUp, height * 1.02f),
				Vector3Scale(forward, thickness * 0.72f),
				shellPos);
			DrawMesh(s_characterReliefMesh, s_characterMat, matShell);
		}

		// Pass 2：主 3D 曲面浮雕體（金屬/皮甲/布料/膚色雕刻法線與光影）
		if (s_characterLocs.shellLayer >= 0)
		{
			float shellVal = 0.0f;
			SetShaderValue(s_characterShader, s_characterLocs.shellLayer, &shellVal, SHADER_UNIFORM_FLOAT);
		}
		{
			Matrix matBody = MakeBasisTransform(
				Vector3Scale(right, width),
				Vector3Scale(trueUp, height),
				Vector3Scale(forward, thickness),
				drawCenter);
			DrawMesh(s_characterReliefMesh, s_characterMat, matBody);
		}
	}

	void DrawRealisticCharacterShadow(
		Texture2D texture,
		Vector3 feetPos,
		float drawHeightOffset,
		Vector2 dims,
		float billboardAngleDeg,
		bool uprightSheet,
		float viewFade,
		bool isInvisible)
	{
		if (!IsCharactersEnabled() || s_shadowShader.id == 0 || !s_shadowMeshReady || texture.id == 0)
		{
			return;
		}
		if (viewFade <= 0.02f)
		{
			return;
		}

		// 沿著陽光反方向投影至地面平面 XZ
		Vector3 sunXZ = Vector3{ -s_lastSunDir.x, 0.0f, -s_lastSunDir.z };
		if (Vector3LengthSqr(sunXZ) < 1e-5f)
		{
			sunXZ = Vector3{ -0.7f, 0.0f, -0.7f };
		}
		sunXZ = Vector3Normalize(sunXZ);
		Vector3 shadowRight = Vector3Normalize(Vector3CrossProduct(Vector3{ 0.0f, 1.0f, 0.0f }, sunXZ));

		// 飛行單位影子依飛行高度產生投影偏移，營造離地高度感
		Vector3 origin = feetPos;
		origin.y += 0.028f;
		if (drawHeightOffset > 0.05f)
		{
			origin = Vector3Add(origin, Vector3Scale(sunXZ, drawHeightOffset * 0.55f));
		}

		const float shadowWidth = dims.x * 0.90f;
		const float shadowLength = dims.y * 0.68f;
		float alpha = (s_lastNightFactor > 0.5f ? 0.18f : 0.42f) * viewFade;
		if (isInvisible)
		{
			alpha *= 0.28f;
		}

		if (s_shadowLocs.texelSize >= 0)
		{
			float ts[2] = { 1.0f / static_cast<float>(texture.width), 1.0f / static_cast<float>(texture.height) };
			SetShaderValue(s_shadowShader, s_shadowLocs.texelSize, ts, SHADER_UNIFORM_VEC2);
		}
		if (s_shadowLocs.spriteAngleRad >= 0)
		{
			// 非直立 WalkSheets 的原版斜角貼圖需反向補償，使地面影子呈站立投影方向
			float angRad = uprightSheet ? 0.0f : (-billboardAngleDeg * DEG2RAD);
			SetShaderValue(s_shadowShader, s_shadowLocs.spriteAngleRad, &angRad, SHADER_UNIFORM_FLOAT);
		}
		if (s_shadowLocs.shadowAlpha >= 0)
		{
			SetShaderValue(s_shadowShader, s_shadowLocs.shadowAlpha, &alpha, SHADER_UNIFORM_FLOAT);
		}

		s_shadowMat.shader = s_shadowShader;
		s_shadowMat.maps[MATERIAL_MAP_DIFFUSE].texture = texture;
		s_shadowMat.maps[MATERIAL_MAP_DIFFUSE].color = WHITE;

		Matrix matShadow = MakeBasisTransform(
			Vector3Scale(shadowRight, shadowWidth),
			Vector3{ 0.0f, 1.0f, 0.0f },
			Vector3Scale(sunXZ, shadowLength),
			origin);

		rlDisableDepthMask();
		BeginBlendMode(BLEND_ALPHA);
		DrawMesh(s_shadowQuadMesh, s_shadowMat, matShadow);
		EndBlendMode();
		rlEnableDepthMask();
	}

	Color ClassifyTerrainShape(int shapeId, bool isSerpentIsle)
	{
		// R = slot (0..8), G = waterMask (0..255), B = wetness (0..255), A = effect strength (0..255)
		if (shapeId < 0 || shapeId >= 150)
		{
			return Color{ SLOT_GRASS, 0, 0, 220 };
		}

		if (isSerpentIsle)
		{
			// 巨蛇之島專屬地形 (Shape 0..149 含雪地、冰面、冰水與巨蛇大道)
			// 虛空／深淵／陷阱
			if (shapeId == 12 || shapeId == 35 || shapeId == 48 || shapeId == 80 || shapeId == 81)
			{
				return Color{ SLOT_PLASTER, 0, 0, 0 };
			}

			// 水體與冰水（補齊 TFA 標記為 is_water 的 2, 19, 20, 26, 30, 64, 65）
			if (shapeId == 0 || shapeId == 2 || shapeId == 3 || shapeId == 6 || shapeId == 7 ||
				shapeId == 8 || shapeId == 13 || shapeId == 19 || shapeId == 20 || shapeId == 26 ||
				shapeId == 30 || shapeId == 64 || shapeId == 65 || shapeId == 84 || shapeId == 112)
			{
				return Color{ SLOT_WATER, 255, 255, 255 };
			}

			// 雪地（保留原版潔白雪色並附加微顆粒）
			if (shapeId == 31 || shapeId == 32)
			{
				return Color{ SLOT_PLASTER, 0, 0, 130 };
			}

			// 冰與結冰地面（保留冰藍光澤）
			if (shapeId == 9 || shapeId == 11 || shapeId == 16 || shapeId == 25 || shapeId == 33 ||
				(shapeId >= 42 && shapeId <= 46) || shapeId == 68 || shapeId == 69)
			{
				return Color{ SLOT_STONE, 0, 210, 135 };
			}

			// 泥岸水陸交界
			if (shapeId == 29 || (shapeId >= 85 && shapeId <= 109))
			{
				return Color{ SLOT_DIRT, 160, 210, 240 };
			}

			// 沼澤
			if (shapeId == 22 || (shapeId >= 113 && shapeId <= 117))
			{
				return Color{ SLOT_DIRT, 90, 225, 235 };
			}

			// 鵝卵石／磚地／巨蛇大道（T38 在 SI TFA 具水體標記，附上 waterMask 僅針對藍色水面混合）
			if (shapeId == 1 || shapeId == 15 || shapeId == 18 || shapeId == 24 ||
				shapeId == 37 || shapeId == 38)
			{
				const unsigned char wm = (shapeId == 38) ? 140 : 0;
				return Color{ SLOT_COBBLE, wm, 32, 255 };
			}

			// 石地板／洞穴／峽谷壁（T14, T39 在 SI TFA 具水體標記，附上 waterMask 僅針對藍色水面混合）
			if (shapeId == 4 || shapeId == 5 || shapeId == 14 || shapeId == 21 ||
				shapeId == 34 || shapeId == 39 || shapeId == 40 ||
				(shapeId >= 49 && shapeId <= 63) || shapeId == 70 || shapeId == 71)
			{
				const unsigned char wm = (shapeId == 14 || shapeId == 39) ? 140 : 0;
				return Color{ SLOT_STONE, wm, 20, 255 };
			}

			// 木地板
			if (shapeId == 17 || shapeId == 36 || shapeId == 74)
			{
				return Color{ SLOT_WOOD, 0, 16, 255 };
			}

			// 地毯
			if (shapeId == 27 || shapeId == 47)
			{
				return Color{ SLOT_PLASTER, 0, 0, 220 };
			}

			// 沙地與沙質草地
			if (shapeId == 10 || shapeId == 28 || shapeId == 111 || (shapeId >= 118 && shapeId <= 133))
			{
				return Color{ SLOT_SAND, 0, 0, 245 };
			}

			// 泥土／爛泥
			if (shapeId == 23 || shapeId == 67 || shapeId == 72 || shapeId == 73 ||
				shapeId == 149 || (shapeId >= 134 && shapeId <= 145))
			{
				const unsigned char wet = (shapeId == 67 || shapeId == 149 || (shapeId >= 134 && shapeId <= 145)) ? 140 : 20;
				return Color{ SLOT_DIRT, 0, wet, 255 };
			}

			// 多石草地
			if (shapeId == 79)
			{
				return Color{ SLOT_COBBLE, 0, 0, 235 };
			}

			// 其餘草地（41, 66, 78, 146..148 等）
			return Color{ SLOT_GRASS, 0, 0, 255 };
		}

		// 乙太／虛空保持原味特效
		if (shapeId == 11 || shapeId == 12 || shapeId == 48)
		{
			return Color{ SLOT_PLASTER, 0, 0, 0 };
		}

		// 純水面與淺灘（補齊 TFA 標記為 is_water 的 2, 19, 20, 26, 30, 64, 65）
		if (shapeId == 2 || shapeId == 7 || shapeId == 8 || shapeId == 13 || shapeId == 14 ||
			shapeId == 15 || shapeId == 19 || shapeId == 20 || shapeId == 26 || shapeId == 30 ||
			shapeId == 64 || shapeId == 65 || shapeId == 84 || shapeId == 112)
		{
			return Color{ SLOT_WATER, 255, 255, 255 };
		}

		// 泥岸／水陸交界（由 Shader 依據像素藍度混合水面波紋與濕泥）
		if (shapeId == 29 || (shapeId >= 85 && shapeId <= 109))
		{
			return Color{ SLOT_DIRT, 160, 210, 240 };
		}

		// 沼澤
		if (shapeId == 22 || (shapeId >= 113 && shapeId <= 117))
		{
			return Color{ SLOT_DIRT, 90, 225, 235 };
		}

		// 鵝卵石與人行道
		if (shapeId == 1 || shapeId == 24)
		{
			return Color{ SLOT_COBBLE, 0, 24, 255 };
		}

		// 石地板與洞穴石地
		if (shapeId == 5 || shapeId == 21 || (shapeId >= 49 && shapeId <= 63))
		{
			return Color{ SLOT_STONE, 0, 20, 255 };
		}

		// 瓷磚地板
		if (shapeId == 18)
		{
			return Color{ SLOT_COBBLE, 0, 48, 255 };
		}

		// 木地板
		if (shapeId == 17)
		{
			return Color{ SLOT_WOOD, 0, 16, 255 };
		}

		// 地毯
		if (shapeId == 0 || shapeId == 27 || shapeId == 47)
		{
			return Color{ SLOT_PLASTER, 0, 0, 220 };
		}

		// 沙地與沙質草地
		if (shapeId == 10 || shapeId == 28 || shapeId == 111 || (shapeId >= 118 && shapeId <= 133))
		{
			return Color{ SLOT_SAND, 0, 0, 245 };
		}

		// 泥土／車轍／爛泥／長草爛泥
		if (shapeId == 16 || shapeId == 23 || shapeId == 25 || shapeId == 67 ||
			shapeId == 149 || (shapeId >= 134 && shapeId <= 145))
		{
			const unsigned char wet = (shapeId == 67 || shapeId == 149 || (shapeId >= 134 && shapeId <= 145)) ? 140 : 20;
			return Color{ SLOT_DIRT, 0, wet, 255 };
		}

		// 多石草地
		if (shapeId == 46)
		{
			return Color{ SLOT_COBBLE, 0, 0, 235 };
		}

		// 其餘皆為一般草地（4, 31..45, 66, 146..148 等）
		return Color{ SLOT_GRASS, 0, 0, 255 };
	}
}
