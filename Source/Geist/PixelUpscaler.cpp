#include "PixelUpscaler.h"

#include <algorithm>
#include <cmath>
#include <cstdlib>
#include <cstring>
#include <vector>

namespace PixelUpscaler
{
namespace
{
	int g_upscaleFactor = 4;

	int NormalizeScale(int scale)
	{
		if (scale <= 1)
		{
			return 1;
		}
		if (scale == 2)
		{
			return 2;
		}
		return 4;
	}

	inline uint32_t PackRgba(Color c)
	{
		return static_cast<uint32_t>(c.r) |
		       (static_cast<uint32_t>(c.g) << 8) |
		       (static_cast<uint32_t>(c.b) << 16) |
		       (static_cast<uint32_t>(c.a) << 24);
	}

	inline Color UnpackRgba(uint32_t v)
	{
		return Color{
			static_cast<unsigned char>(v & 0xFFu),
			static_cast<unsigned char>((v >> 8) & 0xFFu),
			static_cast<unsigned char>((v >> 16) & 0xFFu),
			static_cast<unsigned char>((v >> 24) & 0xFFu)
		};
	}

	// 計算感知色彩距離（加權 YCbCr），並在透明與不透明像素間給予極大懲罰，避免黑邊與輪廓破色
	inline uint32_t ColorDist(Color a, Color b)
	{
		const bool aOpaque = (a.a >= 128);
		const bool bOpaque = (b.a >= 128);
		if (!aOpaque && !bOpaque)
		{
			return 0;
		}
		if (aOpaque != bOpaque)
		{
			return 1000000u;
		}
		if (a.r == b.r && a.g == b.g && a.b == b.b)
		{
			return 0;
		}

		const int dr = static_cast<int>(a.r) - static_cast<int>(b.r);
		const int dg = static_cast<int>(a.g) - static_cast<int>(b.g);
		const int db = static_cast<int>(a.b) - static_cast<int>(b.b);

		// 近似 YUV 權重：亮度差異敏感度高於色度
		const int dy = (dr * 299 + dg * 587 + db * 114) / 1000;
		const int du = ((db - dr) * 500) / 1000;
		const int dv = ((dr - dg) * 500) / 1000;

		const uint32_t dist = static_cast<uint32_t>(dy * dy * 4 + du * du + dv * dv);
		return dist;
	}

	inline bool ColorsEqual(Color a, Color b)
	{
		const bool aOpaque = (a.a >= 128);
		const bool bOpaque = (b.a >= 128);
		if (!aOpaque && !bOpaque)
		{
			return true;
		}
		if (aOpaque != bOpaque)
		{
			return false;
		}
		return ColorDist(a, b) <= 1200u;
	}

	// Alpha-Aware 加權混色：(wA * a + wB * b) / (wA + wB)
	// 只混入非透明色階以避免透明像素的 RGB=0 滲成黑邊；最終 Alpha 依門檻二值化保持銳利 cutouts
	inline Color BlendAlphaAware(Color a, int wA, Color b, int wB)
	{
		const bool aOp = (a.a >= 128);
		const bool bOp = (b.a >= 128);
		if (!aOp && !bOp)
		{
			return Color{ 0, 0, 0, 0 };
		}

		const int totalW = wA + wB;
		if (totalW <= 0)
		{
			return aOp ? Color{ a.r, a.g, a.b, 255 } : Color{ 0, 0, 0, 0 };
		}

		const int alphaSum = static_cast<int>(a.a) * wA + static_cast<int>(b.a) * wB;
		if (alphaSum < 128 * totalW)
		{
			return Color{ 0, 0, 0, 0 };
		}

		int rgbW = 0;
		int rSum = 0;
		int gSum = 0;
		int bSum = 0;
		if (aOp)
		{
			rSum += static_cast<int>(a.r) * wA;
			gSum += static_cast<int>(a.g) * wA;
			bSum += static_cast<int>(a.b) * wA;
			rgbW += wA;
		}
		if (bOp)
		{
			rSum += static_cast<int>(b.r) * wB;
			gSum += static_cast<int>(b.g) * wB;
			bSum += static_cast<int>(b.b) * wB;
			rgbW += wB;
		}
		if (rgbW <= 0)
		{
			return Color{ 0, 0, 0, 0 };
		}

		return Color{
			static_cast<unsigned char>((rSum + rgbW / 2) / rgbW),
			static_cast<unsigned char>((gSum + rgbW / 2) / rgbW),
			static_cast<unsigned char>((bSum + rgbW / 2) / rgbW),
			255
		};
	}

	// 將任意 Image 確保為 RGBA8 格式的矩形緩衝（回傳指標指向像素數組）
	void EnsureRgba8Buffer(const Image& src, std::vector<Color>& outPixels, int& outW, int& outH)
	{
		outW = src.width;
		outH = src.height;
		outPixels.resize(static_cast<size_t>(outW) * static_cast<size_t>(outH));

		if (src.format == PIXELFORMAT_UNCOMPRESSED_R8G8B8A8)
		{
			std::memcpy(outPixels.data(), src.data, outPixels.size() * sizeof(Color));
			return;
		}

		Image copy = ImageCopy(src);
		ImageFormat(&copy, PIXELFORMAT_UNCOMPRESSED_R8G8B8A8);
		if (copy.data != nullptr)
		{
			std::memcpy(outPixels.data(), copy.data, outPixels.size() * sizeof(Color));
			UnloadImage(copy);
		}
	}

	// 在指定子區域 [roiX, roiX+roiW) x [roiY, roiY+roiH) 執行 2x xBR 風格邊緣自適應放大。
	// 讀取鄰域時嚴格限定在 [clampMinX, clampMaxX] x [clampMinY, clampMaxY] 內（支援獨立 tile 邊界隔離）。
	void UpscaleRegion2x(
		const Color* src,
		int srcStride,
		int clampMinX,
		int clampMinY,
		int clampMaxX,
		int clampMaxY,
		int roiX,
		int roiY,
		int roiW,
		int roiH,
		Color* dst,
		int dstStride,
		int dstOffsetX,
		int dstOffsetY)
	{
		auto sample = [&](int x, int y) -> Color
		{
			const int cx = std::clamp(x, clampMinX, clampMaxX);
			const int cy = std::clamp(y, clampMinY, clampMaxY);
			return src[static_cast<size_t>(cy) * static_cast<size_t>(srcStride) + static_cast<size_t>(cx)];
		};

		// 核心象限偵測：針對對角 (sideA, sideB) 與反對角評估邊緣方向與混合比例
		auto computeCorner = [&](
			Color e,
			Color b, Color d, Color f, Color h,
			Color a, Color c, Color g, Color i,
			Color bUp, Color dLeft) -> Color
		{
			const uint32_t dBD = ColorDist(b, d);
			if (dBD >= 100000u)
			{
				return e;
			}

			// 僅在相鄰正交像素皆顯著不同於中心色或構成明確斜階時才觸發平滑
			const uint32_t dEB = ColorDist(e, b);
			const uint32_t dED = ColorDist(e, d);
			if (dEB <= 800u && dED <= 800u)
			{
				return e;
			}

			// 評估斜邊方向性權重：e-diagonal (a/e/i + f/h) 與 cross-diagonal (b/d + c/g)
			const uint32_t edrLeft =
				(ColorDist(e, c) + ColorDist(e, g) + ColorDist(d, i) + ColorDist(b, i) + 4u * ColorDist(b, d));
			const uint32_t edrRight =
				(ColorDist(e, b) + ColorDist(e, d) + ColorDist(c, g) + 4u * ColorDist(a, e) + ColorDist(e, i));

			// 若沒有明確朝左上補角優勢，或屬於 1px 細線交叉點則保留銳利中心色
			if (edrLeft >= edrRight)
			{
				return e;
			}
			// 確認目標角落色確實更靠近對稱邊，且中心點不同於鄰角
			if (ColorDist(d, b) >= ColorDist(e, d) && ColorDist(d, b) >= ColorDist(e, b))
			{
				return e;
			}

			// 選定代表側色（較接近彼此的 b 與 d 之中間混色）
			const Color blendSide = BlendAlphaAware(b, 1, d, 1);

			// 偵測 2:1 / 1:2 緩斜坡延伸（若同向外側仍連貫且角度一致，加深斜接權重）
			const bool steepH = ColorsEqual(b, bUp) && !ColorsEqual(e, c);
			const bool steepV = ColorsEqual(d, dLeft) && !ColorsEqual(e, g);
			if (steepH != steepV)
			{
				return BlendAlphaAware(blendSide, 3, e, 1);
			}
			return BlendAlphaAware(blendSide, 1, e, 1);
		};

		for (int ly = 0; ly < roiH; ++ly)
		{
			const int sy = roiY + ly;
			const int dy0 = dstOffsetY + ly * 2;
			const int dy1 = dy0 + 1;

			for (int lx = 0; lx < roiW; ++lx)
			{
				const int sx = roiX + lx;
				const int dx0 = dstOffsetX + lx * 2;
				const int dx1 = dx0 + 1;

				// 讀取 3x3 核心與延伸 4 鄰域
				const Color a = sample(sx - 1, sy - 1);
				const Color b = sample(sx,     sy - 1);
				const Color c = sample(sx + 1, sy - 1);
				const Color d = sample(sx - 1, sy);
				const Color e = sample(sx,     sy);
				const Color f = sample(sx + 1, sy);
				const Color g = sample(sx - 1, sy + 1);
				const Color h = sample(sx,     sy + 1);
				const Color i = sample(sx + 1, sy + 1);

				const Color bUp    = sample(sx,     sy - 2);
				const Color hDown  = sample(sx,     sy + 2);
				const Color dLeft  = sample(sx - 2, sy);
				const Color fRight = sample(sx + 2, sy);

				Color e0 = computeCorner(e, b, d, f, h, a, c, g, i, bUp, dLeft);
				Color e1 = computeCorner(e, b, f, d, h, c, a, i, g, bUp, fRight);
				Color e2 = computeCorner(e, h, d, f, b, g, i, a, c, hDown, dLeft);
				Color e3 = computeCorner(e, h, f, d, b, i, g, c, a, hDown, fRight);

				// 若輸出中心本身是透明且至少兩角未補實，維持透明清潔
				if (e.a < 128)
				{
					if (e0.a < 128) e0 = Color{ 0, 0, 0, 0 };
					if (e1.a < 128) e1 = Color{ 0, 0, 0, 0 };
					if (e2.a < 128) e2 = Color{ 0, 0, 0, 0 };
					if (e3.a < 128) e3 = Color{ 0, 0, 0, 0 };
				}

				dst[static_cast<size_t>(dy0) * static_cast<size_t>(dstStride) + static_cast<size_t>(dx0)] = e0;
				dst[static_cast<size_t>(dy0) * static_cast<size_t>(dstStride) + static_cast<size_t>(dx1)] = e1;
				dst[static_cast<size_t>(dy1) * static_cast<size_t>(dstStride) + static_cast<size_t>(dx0)] = e2;
				dst[static_cast<size_t>(dy1) * static_cast<size_t>(dstStride) + static_cast<size_t>(dx1)] = e3;
			}
		}
	}

	// 對高解析 4x 影像內部（3x3 皆為不透明）施加輕微輪廓銳化，凸顯材質細節
	void ApplyGentleSharpenRegion(
		Color* buf,
		int stride,
		int startX,
		int startY,
		int regionW,
		int regionH,
		float strength)
	{
		if (buf == nullptr || regionW < 3 || regionH < 3 || strength <= 0.0f)
		{
			return;
		}
		std::vector<Color> copy(static_cast<size_t>(regionW) * static_cast<size_t>(regionH));
		for (int y = 0; y < regionH; ++y)
		{
			std::memcpy(
				&copy[static_cast<size_t>(y) * static_cast<size_t>(regionW)],
				&buf[static_cast<size_t>(startY + y) * static_cast<size_t>(stride) + static_cast<size_t>(startX)],
				static_cast<size_t>(regionW) * sizeof(Color));
		}

		auto at = [&](int lx, int ly) -> Color
		{
			return copy[static_cast<size_t>(ly) * static_cast<size_t>(regionW) + static_cast<size_t>(lx)];
		};

		for (int y = 1; y < regionH - 1; ++y)
		{
			for (int x = 1; x < regionW - 1; ++x)
			{
				const Color c = at(x, y);
				const Color n = at(x, y - 1);
				const Color s = at(x, y + 1);
				const Color w = at(x - 1, y);
				const Color e = at(x + 1, y);
				if (c.a < 250 || n.a < 250 || s.a < 250 || w.a < 250 || e.a < 250)
				{
					continue;
				}

				const float avgR = (n.r + s.r + w.r + e.r) * 0.25f;
				const float avgG = (n.g + s.g + w.g + e.g) * 0.25f;
				const float avgB = (n.b + s.b + w.b + e.b) * 0.25f;

				const int outR = std::clamp(static_cast<int>(std::lround(c.r + (c.r - avgR) * strength)), 0, 255);
				const int outG = std::clamp(static_cast<int>(std::lround(c.g + (c.g - avgG) * strength)), 0, 255);
				const int outB = std::clamp(static_cast<int>(std::lround(c.b + (c.b - avgB) * strength)), 0, 255);
				buf[static_cast<size_t>(startY + y) * static_cast<size_t>(stride) + static_cast<size_t>(startX + x)] =
					Color{ static_cast<unsigned char>(outR), static_cast<unsigned char>(outG), static_cast<unsigned char>(outB), c.a };
			}
		}
	}

	// 嚴格無混色 Scale2x / EPX：每個輸出像素 100% 原樣複製自相鄰原始索引像素
	void Scale2xIndexBuffer(const Color* src, int w, int h, std::vector<Color>& dst)
	{
		const int dw = w * 2;
		const int dh = h * 2;
		dst.resize(static_cast<size_t>(dw) * static_cast<size_t>(dh));

		auto samplePacked = [&](int x, int y) -> uint32_t
		{
			const int cx = std::clamp(x, 0, w - 1);
			const int cy = std::clamp(y, 0, h - 1);
			return PackRgba(src[static_cast<size_t>(cy) * static_cast<size_t>(w) + static_cast<size_t>(cx)]);
		};

		for (int y = 0; y < h; ++y)
		{
			for (int x = 0; x < w; ++x)
			{
				const uint32_t P = samplePacked(x, y);
				const uint32_t A = samplePacked(x, y - 1);
				const uint32_t B = samplePacked(x + 1, y);
				const uint32_t C = samplePacked(x - 1, y);
				const uint32_t D = samplePacked(x, y + 1);

				uint32_t p0 = P;
				uint32_t p1 = P;
				uint32_t p2 = P;
				uint32_t p3 = P;

				if (C != B && A != D)
				{
					if (A == C) p0 = A;
					if (A == B) p1 = B;
					if (D == C) p2 = C;
					if (D == B) p3 = D;
				}

				const size_t r0 = static_cast<size_t>(y * 2) * static_cast<size_t>(dw) + static_cast<size_t>(x * 2);
				const size_t r1 = static_cast<size_t>(y * 2 + 1) * static_cast<size_t>(dw) + static_cast<size_t>(x * 2);
				dst[r0]     = UnpackRgba(p0);
				dst[r0 + 1] = UnpackRgba(p1);
				dst[r1]     = UnpackRgba(p2);
				dst[r1 + 1] = UnpackRgba(p3);
			}
		}
	}

	Image CreateRgbaImageFromBuffer(const std::vector<Color>& pixels, int width, int height)
	{
		Image out{};
		const size_t byteCount = static_cast<size_t>(width) * static_cast<size_t>(height) * sizeof(Color);
		void* raw = RL_MALLOC(byteCount);
		if (raw == nullptr)
		{
			return out;
		}
		std::memcpy(raw, pixels.data(), byteCount);
		out.data = raw;
		out.width = width;
		out.height = height;
		out.mipmaps = 1;
		out.format = PIXELFORMAT_UNCOMPRESSED_R8G8B8A8;
		return out;
	}
} // namespace

void Init(int scale)
{
	g_upscaleFactor = NormalizeScale(scale);
}

int GetScale()
{
	return g_upscaleFactor;
}

int EffectiveScale(int width, int height, int requestedScale)
{
	const int norm = NormalizeScale(requestedScale);
	if (norm <= 1 || width <= 1 || height <= 1)
	{
		return 1;
	}
	return norm;
}

Image UpscaleRgba(const Image& src, int scale)
{
	if (src.data == nullptr || src.width <= 0 || src.height <= 0)
	{
		return Image{};
	}
	const int eff = EffectiveScale(src.width, src.height, scale);
	if (eff <= 1)
	{
		return ImageCopy(src);
	}

	std::vector<Color> buf0;
	int w = 0;
	int h = 0;
	EnsureRgba8Buffer(src, buf0, w, h);

	std::vector<Color> buf2x(static_cast<size_t>(w * 2) * static_cast<size_t>(h * 2));
	UpscaleRegion2x(
		buf0.data(), w,
		0, 0, w - 1, h - 1,
		0, 0, w, h,
		buf2x.data(), w * 2, 0, 0);

	if (eff == 2)
	{
		return CreateRgbaImageFromBuffer(buf2x, w * 2, h * 2);
	}

	const int w2 = w * 2;
	const int h2 = h * 2;
	const int w4 = w * 4;
	const int h4 = h * 4;
	std::vector<Color> buf4x(static_cast<size_t>(w4) * static_cast<size_t>(h4));
	UpscaleRegion2x(
		buf2x.data(), w2,
		0, 0, w2 - 1, h2 - 1,
		0, 0, w2, h2,
		buf4x.data(), w4, 0, 0);
	ApplyGentleSharpenRegion(buf4x.data(), w4, 0, 0, w4, h4, 0.18f);

	return CreateRgbaImageFromBuffer(buf4x, w4, h4);
}

Image UpscaleIndexMap(const Image& src, int scale)
{
	if (src.data == nullptr || src.width <= 0 || src.height <= 0)
	{
		return Image{};
	}
	const int eff = EffectiveScale(src.width, src.height, scale);
	if (eff <= 1)
	{
		return ImageCopy(src);
	}

	std::vector<Color> cur;
	int w = 0;
	int h = 0;
	EnsureRgba8Buffer(src, cur, w, h);

	std::vector<Color> next;
	Scale2xIndexBuffer(cur.data(), w, h, next);
	if (eff == 2)
	{
		return CreateRgbaImageFromBuffer(next, w * 2, h * 2);
	}

	std::vector<Color> final4x;
	Scale2xIndexBuffer(next.data(), w * 2, h * 2, final4x);
	return CreateRgbaImageFromBuffer(final4x, w * 4, h * 4);
}

Image UpscaleTiledRgba(const Image& src, int tileSize, int scale)
{
	if (src.data == nullptr || src.width <= 0 || src.height <= 0 || tileSize <= 0)
	{
		return Image{};
	}
	const int eff = EffectiveScale(src.width, src.height, scale);
	if (eff <= 1)
	{
		return ImageCopy(src);
	}

	std::vector<Color> srcPixels;
	int w = 0;
	int h = 0;
	EnsureRgba8Buffer(src, srcPixels, w, h);

	const int dstW = w * eff;
	const int dstH = h * eff;
	std::vector<Color> dstPixels(static_cast<size_t>(dstW) * static_cast<size_t>(dstH), Color{ 0, 0, 0, 0 });

	const int tilesX = (w + tileSize - 1) / tileSize;
	const int tilesY = (h + tileSize - 1) / tileSize;
	std::vector<Color> scratch2x;

	for (int ty = 0; ty < tilesY; ++ty)
	{
		const int rx = 0;
		const int ry = ty * tileSize;
		const int rh = std::min(tileSize, h - ry);

		for (int tx = 0; tx < tilesX; ++tx)
		{
			const int curX = tx * tileSize;
			const int rw = std::min(tileSize, w - curX);
			if (rw <= 0 || rh <= 0)
			{
				continue;
			}

			if (eff == 2)
			{
				UpscaleRegion2x(
					srcPixels.data(), w,
					curX, ry, curX + rw - 1, ry + rh - 1,
					curX, ry, rw, rh,
					dstPixels.data(), dstW, curX * 2, ry * 2);
			}
			else
			{
				const int tw2 = rw * 2;
				const int th2 = rh * 2;
				scratch2x.resize(static_cast<size_t>(tw2) * static_cast<size_t>(th2));
				UpscaleRegion2x(
					srcPixels.data(), w,
					curX, ry, curX + rw - 1, ry + rh - 1,
					curX, ry, rw, rh,
					scratch2x.data(), tw2, 0, 0);
				UpscaleRegion2x(
					scratch2x.data(), tw2,
					0, 0, tw2 - 1, th2 - 1,
					0, 0, tw2, th2,
					dstPixels.data(), dstW, curX * 4, ry * 4);
				ApplyGentleSharpenRegion(dstPixels.data(), dstW, curX * 4, ry * 4, rw * 4, rh * 4, 0.18f);
			}
		}
		(void)rx;
	}

	return CreateRgbaImageFromBuffer(dstPixels, dstW, dstH);
}

void UpscaleSingleTileInto(const Image& src, Image& dst, int tileX, int tileY, int tileSize, int scale)
{
	if (src.data == nullptr || dst.data == nullptr || tileSize <= 0)
	{
		return;
	}
	const int eff = EffectiveScale(src.width, src.height, scale);
	if (eff <= 1 || dst.width != src.width * eff || dst.height != src.height * eff)
	{
		return;
	}
	if (src.format != PIXELFORMAT_UNCOMPRESSED_R8G8B8A8 || dst.format != PIXELFORMAT_UNCOMPRESSED_R8G8B8A8)
	{
		return;
	}

	const int rx = tileX * tileSize;
	const int ry = tileY * tileSize;
	if (rx < 0 || ry < 0 || rx >= src.width || ry >= src.height)
	{
		return;
	}
	const int rw = std::min(tileSize, src.width - rx);
	const int rh = std::min(tileSize, src.height - ry);

	const Color* srcPtr = static_cast<const Color*>(src.data);
	Color* dstPtr = static_cast<Color*>(dst.data);

	if (eff == 2)
	{
		UpscaleRegion2x(
			srcPtr, src.width,
			rx, ry, rx + rw - 1, ry + rh - 1,
			rx, ry, rw, rh,
			dstPtr, dst.width, rx * 2, ry * 2);
	}
	else
	{
		const int tw2 = rw * 2;
		const int th2 = rh * 2;
		std::vector<Color> scratch2x(static_cast<size_t>(tw2) * static_cast<size_t>(th2));
		UpscaleRegion2x(
			srcPtr, src.width,
			rx, ry, rx + rw - 1, ry + rh - 1,
			rx, ry, rw, rh,
			scratch2x.data(), tw2, 0, 0);
		UpscaleRegion2x(
			scratch2x.data(), tw2,
			0, 0, tw2 - 1, th2 - 1,
			0, 0, tw2, th2,
			dstPtr, dst.width, rx * 4, ry * 4);
		ApplyGentleSharpenRegion(dstPtr, dst.width, rx * 4, ry * 4, rw * 4, rh * 4, 0.18f);
	}
}

} // namespace PixelUpscaler
