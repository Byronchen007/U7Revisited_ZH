#ifndef _GEIST_LOCALIZATION_H_
#define _GEIST_LOCALIZATION_H_

#include <cstdint>
#include <functional>
#include <memory>
#include <string>
#include <unordered_map>
#include <vector>
#include "raylib.h"

namespace Localization
{
	// 初始化本地化系統；若語系為空或 "en"，則不啟用中文覆蓋與 CJK 字型烘焙
	void Init(const std::string& language,
	          const std::string& cjkFontPath,
	          const std::string& baseDir = "Data/Localization",
	          const std::string& extraScriptsDir = "");

	// 釋放快取字型與內部字典（僅在 Raylib 視窗存活時呼叫 UnloadFont）
	void Shutdown();

	// 查詢目前是否啟用非英文的本地化模式
	bool IsLocalized();

	// 取得目前設定的語系代碼與 CJK 字型路徑
	const std::string& GetLanguage();
	const std::string& GetCjkFontPath();

	// 取得已收集並去重排序的字集 Codepoints（供 Raylib LoadFontEx / LoadFontData 使用）
	const std::vector<int>& GetCodepoints();

	// 載入並快取支援本地化的字型；英文模式或字型缺失時自動退回原字型
	std::shared_ptr<Font> LoadLocalizedFontShared(const std::string& fallbackFontPath,
	                                              int fontSize,
	                                              int minCjkSize = 0);

	// 取得依目前螢幕縮放比例烘焙的高解析度對話字型（原生螢幕座標繪製用，不經低解析度縮放模糊）
	std::shared_ptr<Font> GetHiResDialogueFont(float drawScale);

	// 對灰階字形點陣套用 Gamma 強化，提升小字與繁體字筆畫飽和度
	void BoostGlyphAlpha(GlyphInfo* glyphs, int glyphCount, float gamma = 0.72f);

	// 查詢 UI 字串翻譯；找不到時回傳 fallback（若為空則回傳 keyOrEnglish）
	std::string GetUiText(const std::string& keyOrEnglish, const std::string& fallback = "");

	// 查詢物件 shape 名稱翻譯（無對應則回傳空字串）
	std::string GetShapeName(int shapeId);

	// 查詢 misc_names 條目翻譯（無對應則回傳空字串）
	std::string GetMiscName(int miscIndex);

	// 查詢法術名稱、法術說明、法術環階與施法材料中文名稱（無對應則回傳空字串或原英文）
	std::string GetSpellName(int spellId);
	std::string GetSpellDesc(int spellId);
	std::string GetCircleName(int circle);
	std::string GetReagentName(const std::string& enName);

	// 解析腳本路徑：若本地化目錄存在同名覆蓋腳本則優先使用，否則回傳原路徑
	std::string ResolveScriptPath(const std::string& baseDir, const std::string& filename);

	// UTF-8 解碼與 CJK 排版輔助函式
	uint32_t NextUtf8Codepoint(const std::string& text, size_t& index);
	bool IsCjkOrFullwidth(uint32_t cp);
	bool IsNoLineStartPunctuation(uint32_t cp);
	bool IsSentenceEndCodepoint(uint32_t cp);
	bool IsSentenceCloserCodepoint(uint32_t cp);

	// 依據指定最大寬度與量測函式進行中英混排 UTF-8 自動換行
	std::vector<std::string> WrapUtf8Lines(
		const std::string& text,
		float maxWidth,
		const std::function<float(const std::string&)>& measureWidth);
}

#endif
