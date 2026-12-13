#ifndef _PIXELUPSCALER_H_
#define _PIXELUPSCALER_H_

#include "raylib.h"

// 原生像素藝術邊緣自適應高清放大引擎。
// 在不改變 CPU 端原始邏輯尺寸與遊戲機制的前提下，將 2D/3D 物件、地形與屋頂貼圖
// 即時提升為 2x / 4x 高解析度。
namespace PixelUpscaler
{
	// 初始化放大倍率（僅接受 1、2、4，其他值自動夾至最接近的合法倍數；1 表示關閉放大）
	void Init(int scale);

	// 取得目前生效的全域放大倍率（1、2 或 4）
	int GetScale();

	// 取得實際應採用的倍數（若輸入圖片無效或僅 1x1 佔位圖則回傳 1）
	int EffectiveScale(int width, int height, int requestedScale);

	// 對 RGBA 貼圖執行 Alpha-Aware xBR 風格邊緣自適應平滑放大（支援 1 / 2 / 4 倍）。
	// 4x 模式為兩次 2x 迭代後於不透明核心區套用輕微輪廓銳化，並保護透明邊緣不滲黑邊。
	// 回傳的 Image 由呼叫端負責 UnloadImage。
	Image UpscaleRgba(const Image& src, int scale);

	// 專供調色盤索引貼圖（m_indexTexture）使用之嚴格無混色 Scale2x / Scale4x 放大，
	// 輸出像素僅複製原始合法鄰近索引，保證調色盤色彩動畫零破色。
	// 回傳的 Image 由呼叫端負責 UnloadImage。
	Image UpscaleIndexMap(const Image& src, int scale);

	// 專供等距格子圖集（如 Terrain 8x8 圖塊）使用之獨立邊界放大，
	// 逐格進行 edge clamp，絕不跨格邊界採樣而產生滲色。
	// 回傳的 Image 由呼叫端負責 UnloadImage。
	Image UpscaleTiledRgba(const Image& src, int tileSize, int scale);

	// 將來源圖集內的單一 (tileX, tileY) 圖塊重新高清放大並直接寫入目標高解析度圖集的對應位置，
	// 供水波／火焰調色盤動畫即時局部更新使用。
	void UpscaleSingleTileInto(const Image& src, Image& dst, int tileX, int tileY, int tileSize, int scale);
}

#endif
