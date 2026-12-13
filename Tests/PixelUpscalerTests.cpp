#include "Geist/PixelUpscaler.h"
#include "Geist/RealisticMaterials.h"
#include "raylib.h"

#include <chrono>
#include <iostream>
#include <set>
#include <string>

namespace
{
	int g_failures = 0;

	void Expect(bool condition, const std::string& message)
	{
		if (!condition)
		{
			std::cerr << "FAIL: " << message << '\n';
			++g_failures;
		}
	}
}

int main()
{
	// 1. 測試初始化夾值與 1x1 佔位保護
	PixelUpscaler::Init(4);
	Expect(PixelUpscaler::GetScale() == 4, "Scale 4 should be preserved");
	PixelUpscaler::Init(3);
	Expect(PixelUpscaler::GetScale() == 4, "Unsupported scale 3 should normalize to 4");
	PixelUpscaler::Init(2);
	Expect(PixelUpscaler::GetScale() == 2, "Scale 2 should be preserved");
	PixelUpscaler::Init(1);
	Expect(PixelUpscaler::GetScale() == 1, "Scale 1 should be preserved");
	Expect(PixelUpscaler::EffectiveScale(1, 1, 4) == 1, "1x1 placeholder must stay 1x");
	Expect(PixelUpscaler::EffectiveScale(16, 16, 4) == 4, "16x16 texture should allow 4x");

	// 2. 測試 RGBA 1x/2x/4x 尺寸、斜線平滑與透明邊緣零黑框保護
	Image diag = GenImageColor(8, 8, Color{ 0, 0, 0, 0 });
	ImageFormat(&diag, PIXELFORMAT_UNCOMPRESSED_R8G8B8A8);
	for (int i = 0; i < 8; ++i)
	{
		ImageDrawPixel(&diag, i, i, Color{ 220, 180, 90, 255 });
		if (i + 1 < 8)
		{
			ImageDrawPixel(&diag, i + 1, i, Color{ 240, 210, 140, 255 });
		}
	}

	Image up1 = PixelUpscaler::UpscaleRgba(diag, 1);
	Expect(up1.width == 8 && up1.height == 8, "1x upscale should preserve 8x8 dimensions");
	UnloadImage(up1);

	Image up2 = PixelUpscaler::UpscaleRgba(diag, 2);
	Expect(up2.width == 16 && up2.height == 16, "2x upscale should yield 16x16");
	UnloadImage(up2);

	Image up4 = PixelUpscaler::UpscaleRgba(diag, 4);
	Expect(up4.width == 32 && up4.height == 32, "4x upscale should yield 32x32");

	// 檢查透明區域不可出現非零 RGB 黑邊雜訊，實心區域 Alpha 必須乾淨為 0 或 255
	const Color* px4 = static_cast<const Color*>(up4.data);
	bool alphaClean = true;
	bool transparentClean = true;
	int opaqueCount = 0;
	for (int i = 0; i < up4.width * up4.height; ++i)
	{
		if (px4[i].a != 0 && px4[i].a != 255)
		{
			alphaClean = false;
		}
		if (px4[i].a == 0 && (px4[i].r != 0 || px4[i].g != 0 || px4[i].b != 0))
		{
			transparentClean = false;
		}
		if (px4[i].a == 255)
		{
			++opaqueCount;
		}
	}
	Expect(alphaClean, "4x alpha channel must stay binary (0 or 255) for sharp alphaDiscard");
	Expect(transparentClean, "Transparent texels must stay clean {0,0,0,0}");
	Expect(opaqueCount > 0, "Upscaled diagonal line must produce opaque texels");
	UnloadImage(up4);
	UnloadImage(diag);

	// 3. 測試調色盤索引貼圖放大 (Scale2x/Scale4x) 嚴格無混色與索引集合守恆
	Image idxImg = GenImageColor(8, 8, Color{ 224, 0, 0, 255 });
	ImageFormat(&idxImg, PIXELFORMAT_UNCOMPRESSED_R8G8B8A8);
	for (int y = 0; y < 8; ++y)
	{
		for (int x = 0; x < 8; ++x)
		{
			if ((x + y) % 2 == 0)
			{
				ImageDrawPixel(&idxImg, x, y, Color{ 231, 0, 0, 255 });
			}
			else if (x == 0 && y == 0)
			{
				ImageDrawPixel(&idxImg, x, y, Color{ 0, 0, 0, 0 });
			}
		}
	}

	Image idxUp4 = PixelUpscaler::UpscaleIndexMap(idxImg, 4);
	Expect(idxUp4.width == 32 && idxUp4.height == 32, "4x index map should be 32x32");
	const std::set<unsigned char> allowedIndices = { 0, 224, 231 };
	bool indexPreserved = true;
	const Color* idxPx = static_cast<const Color*>(idxUp4.data);
	for (int i = 0; i < idxUp4.width * idxUp4.height; ++i)
	{
		if (allowedIndices.find(idxPx[i].r) == allowedIndices.end())
		{
			indexPreserved = false;
			break;
		}
	}
	Expect(indexPreserved, "UpscaleIndexMap must never blend or invent invalid palette indices");
	UnloadImage(idxUp4);
	UnloadImage(idxImg);

	// 4. 測試地形 8x8 獨立圖塊放大：相鄰兩格不同純色不可跨格滲色
	Image tiles = GenImageColor(16, 8, Color{ 20, 120, 40, 255 });
	ImageFormat(&tiles, PIXELFORMAT_UNCOMPRESSED_R8G8B8A8);
	for (int y = 0; y < 8; ++y)
	{
		for (int x = 8; x < 16; ++x)
		{
			ImageDrawPixel(&tiles, x, y, Color{ 200, 30, 30, 255 });
		}
	}
	Image tilesUp2 = PixelUpscaler::UpscaleTiledRgba(tiles, 8, 2);
	Expect(tilesUp2.width == 32 && tilesUp2.height == 16, "2x tiled image should be 32x16");
	const Color* tPx = static_cast<const Color*>(tilesUp2.data);
	bool leftClean = true;
	bool rightClean = true;
	for (int y = 0; y < 16; ++y)
	{
		for (int x = 0; x < 16; ++x)
		{
			const Color c = tPx[y * 32 + x];
			if (c.r != 20 || c.g != 120 || c.b != 40) leftClean = false;
		}
		for (int x = 16; x < 32; ++x)
		{
			const Color c = tPx[y * 32 + x];
			if (c.r != 200 || c.g != 30 || c.b != 30) rightClean = false;
		}
	}
	Expect(leftClean && rightClean, "UpscaleTiledRgba must strictly isolate adjacent 8x8 tile borders");

	// 測試單格原地重算接口
	ImageDrawPixel(&tiles, 1, 1, Color{ 60, 180, 90, 255 });
	PixelUpscaler::UpscaleSingleTileInto(tiles, tilesUp2, 0, 0, 8, 2);
	UnloadImage(tilesUp2);
	UnloadImage(tiles);

	// 5. 基準測試：連續對 500 張 32x32 圖執行 4x 高清放大之 CPU 耗時
	Image benchSrc = GenImageColor(32, 32, Color{ 100, 140, 180, 255 });
	ImageFormat(&benchSrc, PIXELFORMAT_UNCOMPRESSED_R8G8B8A8);
	for (int y = 4; y < 28; ++y)
	{
		for (int x = 4; x < 28; ++x)
		{
			ImageDrawPixel(&benchSrc, x, y, Color{
				static_cast<unsigned char>((x * 7) & 0xFF),
				static_cast<unsigned char>((y * 9) & 0xFF),
				static_cast<unsigned char>(((x + y) * 5) & 0xFF),
				255
			});
		}
	}
	const auto t0 = std::chrono::steady_clock::now();
	for (int k = 0; k < 500; ++k)
	{
		Image out = PixelUpscaler::UpscaleRgba(benchSrc, 4);
		UnloadImage(out);
	}
	const auto t1 = std::chrono::steady_clock::now();
	const double elapsedMs = std::chrono::duration<double, std::milli>(t1 - t0).count();
	std::cout << "Benchmark: 500 x (32x32 -> 128x128 @ 4x) took " << elapsedMs << " ms\n";
	UnloadImage(benchSrc);

	// 6. 驗證真實 3D 地形材質分類不越界且分類語意正確
	for (int s = 0; s < 160; ++s)
	{
		const Color c = RealisticMaterials::ClassifyTerrainShape(s);
		Expect(c.r <= RealisticMaterials::SLOT_WATER, "Material slot ID must stay in [0, 8]");
	}
	Expect(RealisticMaterials::ClassifyTerrainShape(4).r == RealisticMaterials::SLOT_GRASS, "Shape 4 should map to grass");
	Expect(RealisticMaterials::ClassifyTerrainShape(8).r == RealisticMaterials::SLOT_WATER, "Shape 8 should map to water");
	Expect(RealisticMaterials::ClassifyTerrainShape(24).r == RealisticMaterials::SLOT_COBBLE, "Shape 24 should map to cobble");
	Expect(RealisticMaterials::ClassifyTerrainShape(17).r == RealisticMaterials::SLOT_WOOD, "Shape 17 should map to wood");
	Expect(RealisticMaterials::ClassifyTerrainShape(10).r == RealisticMaterials::SLOT_SAND, "Shape 10 should map to sand");
	Expect(RealisticMaterials::ClassifyTerrainShape(12).a == 0, "Shape 12 void must preserve original alpha mask");

	RealisticMaterials::SetCharactersEnabled(false);
	Expect(!RealisticMaterials::IsCharactersEnabled(), "SetCharactersEnabled(false) should disable 3D characters");
	RealisticMaterials::SetCharactersEnabled(true);
	Expect(RealisticMaterials::IsCharactersEnabled(), "SetCharactersEnabled(true) should enable 3D characters");

	if (g_failures == 0)
	{
		std::cout << "PixelUpscalerTests: ALL PASSED\n";
		return 0;
	}
	std::cerr << "PixelUpscalerTests: " << g_failures << " FAILURE(S)\n";
	return 1;
}
