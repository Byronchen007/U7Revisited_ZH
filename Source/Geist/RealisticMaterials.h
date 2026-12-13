///////////////////////////////////////////////////////////////////////////
//
// Name:     REALISTICMATERIALS.H
// Purpose:  管理 3D 真實攝影材質圖集與寫實 GLSL 著色器（Terrain/Cuboid/Model）
//
///////////////////////////////////////////////////////////////////////////

#ifndef _REALISTICMATERIALS_H_
#define _REALISTICMATERIALS_H_

#include "raylib.h"

namespace RealisticMaterials
{
	// 材質槽位定義（對應 2x4 material_atlas.png 的 Slot 0..7，8 代表水體）
	enum MaterialSlot : unsigned char
	{
		SLOT_GRASS = 0,
		SLOT_DIRT = 1,
		SLOT_COBBLE = 2,
		SLOT_STONE = 3,
		SLOT_WOOD = 4,
		SLOT_SAND = 5,
		SLOT_ROOF_TILE = 6,
		SLOT_PLASTER = 7,
		SLOT_WATER = 8,
	};

	void SetEnabled(bool enabled);
	bool IsEnabled();

	// 3D 主角與 NPC 立體渲染開關
	void SetCharactersEnabled(bool enabled);
	bool IsCharactersEnabled();

	// 載入材質圖集與寫實著色器（需在 InitWindow 與 ResourceManager/Shaders 準備完成後呼叫）
	void Init();
	void Shutdown();

	bool IsReady();
	bool IsCharactersReady();

	Texture2D GetMaterialAtlas();
	Shader GetTerrainShader();
	Shader GetModelShader();

	// 切換模型著色器模式（isRoof = 1.0f 強化瓦片凹凸，0.0f 一般模型）
	void SetModelShaderMode(float isRoof, float alphaCutoff = 0.5f);

	// 繪製真 3D 曲面浮雕＋厚度擠出角色（支援金屬/皮甲/布料/膚色立體光影與自然微呼吸）
	void DrawRealisticCharacter3D(
		const Camera3D& camera,
		Texture2D texture,
		Vector3 centerPos,
		Vector2 dims,
		float billboardAngleDeg,
		Color lighting,
		bool breatheAnim,
		float phaseSeed);

	// 沿當前太陽方向繪製即時動態 3D 人形地面投射陰影
	void DrawRealisticCharacterShadow(
		Texture2D texture,
		Vector3 feetPos,
		float drawHeightOffset,
		Vector2 dims,
		float billboardAngleDeg,
		bool uprightSheet,
		float viewFade,
		bool isInvisible);

	// 每幀更新所有寫實著色器的相機、時間、日夜太陽方向與開關狀態
	void UpdateFrameUniforms(Vector3 viewPos, float timeSec, Color dayNightColor, bool isDay, bool dungeonView, Shader cuboidShader = {});

	// 同步寫實著色器參數至地面平面物件著色器 (flatLit / flatLitPalette)
	void UpdateFlatShadersUniforms(Shader flatShader, Shader flatPaletteShader);

	// 切換平面著色器的寫實融合模式 (0.0=原版小物, 1.0=地表建築/山雪融合, 2.0=海岸浪花/水面融合)
	void SetFlatShaderRealisticMode(Shader shader, float mode);

	// 依據物件 Shape ID 與遊戲模式決定平面物件應採用的寫實融合模式 (0.0 / 1.0 / 2.0)
	float GetFlatRealisticModeForShape(int shapeId, bool isSerpentIsle = false);

	// 繪製地面前更新當前 Patch 座標與尺寸
	void UpdateTerrainPatchUniforms(int patchOriginX, int patchOriginZ, int patchSize);

	// 依據 0..149 地形 Shape ID 回傳遮罩顏色 (R=slot 0..8, G=waterMask, B=wetness, A=strength)
	Color ClassifyTerrainShape(int shapeId, bool isSerpentIsle = false);
}

#endif
