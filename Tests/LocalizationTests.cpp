#include "Geist/Localization.h"
#include "raylib.h"
#include "lua.hpp"

#include <algorithm>
#include <filesystem>
#include <iostream>
#include <string>
#include <vector>

namespace fs = std::filesystem;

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

	bool ContainsCodepoint(const std::vector<int>& cps, uint32_t target)
	{
		return std::binary_search(cps.begin(), cps.end(), static_cast<int>(target));
	}

	// 將單一 UTF-8 字串轉換為首個 codepoint
	uint32_t FirstCodepoint(const std::string& s)
	{
		size_t idx = 0;
		return Localization::NextUtf8Codepoint(s, idx);
	}
}

int main()
{
	// 若從 build 或倉庫根目錄直接執行，自動切換至 Redist 作為資源根目錄
	if (!fs::exists("Data/Localization") && fs::exists("Redist/Data/Localization"))
	{
		fs::current_path("Redist");
	}
	else if (!fs::exists("Data/Localization") && fs::exists("../../Redist/Data/Localization"))
	{
		fs::current_path("../../Redist");
	}
	else if (!fs::exists("Data/Localization") && fs::exists("../Redist/Data/Localization"))
	{
		fs::current_path("../Redist");
	}

	// 1. 測試繁體中文初始化與字典載入
	Localization::Init("zh-TW", "Data/Fonts/NotoSansTC-SemiBold.ttf", "Data/Localization");
	Expect(Localization::IsLocalized(), "zh-TW should enable localization");
	Expect(Localization::GetLanguage() == "zh-TW", "Language should be zh-TW");

	// 物件名稱與雜項名稱
	Expect(Localization::GetShapeName(0) == "地毯", "Shape 0 should be 地毯");
	Expect(Localization::GetShapeName(4) == "草地", "Shape 4 should be 草地");
	Expect(Localization::GetMiscName(256) == "黑珍珠", "Misc 256 should be 黑珍珠");
	Expect(Localization::GetMiscName(259) == "曼陀羅根", "Misc 259 should be 曼陀羅根");

	// 法術與藥材名稱
	Expect(Localization::GetSpellName(0) == "喚醒術", "Spell 0 should be 喚醒術");
	Expect(Localization::GetSpellName(25) == "醫療術", "Spell 25 should be 醫療術");
	Expect(Localization::GetCircleName(1) == "第一環", "Circle 1 should be 第一環");
	Expect(Localization::GetReagentName("Black Pearl") == "黑珍珠", "Reagent Black Pearl should be 黑珍珠");

	// UI 字串與常用選項
	Expect(Localization::GetUiText("Start New Game") == "開始新遊戲", "Start New Game should translate");
	Expect(Localization::GetUiText("name") == "姓名", "name should translate to 姓名");
	Expect(Localization::GetUiText("job") == "職業", "job should translate to 職業");
	Expect(Localization::GetUiText("bye") == "告辭", "bye should translate to 告辭");
	Expect(Localization::GetUiText("milord") == "大人", "milord should translate to 大人");
	Expect(Localization::GetUiText("milady") == "女士", "milady should translate to 女士");
	Expect(Localization::GetUiText("Options") == "選項", "Options should translate to 選項");
	Expect(Localization::GetUiText("GOLD: ") == "金幣：", "GOLD prefix should translate");
	Expect(Localization::GetUiText("Too heavy! Cannot carry that much.") == "太重了！搬不動這麼多東西。", "Overweight warning should translate");
	Expect(Localization::GetUiText("Loading chunks...") == "正在載入地形區塊……", "Loading stage text should translate");
	Expect(Localization::GetUiText("Time: ") == "時間：", "Time prefix should translate");

	// 2. 驗證 Codepoint 收集包含 ASCII 與中文對話字元
	const std::vector<int>& cps = Localization::GetCodepoints();
	Expect(!cps.empty(), "Codepoints should not be empty");
	Expect(ContainsCodepoint(cps, 'A'), "Codepoints should include ASCII 'A'");
	Expect(ContainsCodepoint(cps, FirstCodepoint("聖")), "Codepoints should include 聖");
	Expect(ContainsCodepoint(cps, FirstCodepoint("者")), "Codepoints should include 者");
	Expect(ContainsCodepoint(cps, FirstCodepoint("地")), "Codepoints should include 地");
	Expect(ContainsCodepoint(cps, FirstCodepoint("毯")), "Codepoints should include 毯");

	// 3. 驗證 CPU 端 NotoSansTC-SemiBold.ttf 全量字集在 18px 與 40px 下的光柵化與圖集打包
	int dataSize = 0;
	unsigned char* fontData = LoadFileData("Data/Fonts/NotoSansTC-SemiBold.ttf", &dataSize);
	Expect(fontData != nullptr && dataSize > 0, "Should read NotoSansTC-SemiBold.ttf bytes");
	if (fontData != nullptr && dataSize > 0)
	{
		std::vector<int> allCps = cps;
		const std::vector<int> checkCps = {
			static_cast<int>('A'),
			static_cast<int>(FirstCodepoint("聖")),
			static_cast<int>(FirstCodepoint("者")),
			static_cast<int>(FirstCodepoint("地")),
			static_cast<int>(FirstCodepoint("毯"))
		};

		for (int testSize : {18, 40})
		{
			GlyphInfo* glyphs = LoadFontData(
				fontData,
				dataSize,
				testSize,
				allCps.data(),
				static_cast<int>(allCps.size()),
				FONT_DEFAULT);
			Expect(glyphs != nullptr, "LoadFontData should rasterize all localized codepoints at size " + std::to_string(testSize));
			if (glyphs != nullptr)
			{
				Localization::BoostGlyphAlpha(glyphs, static_cast<int>(allCps.size()), 0.72f);

				for (int targetCp : checkCps)
				{
					auto it = std::find(allCps.begin(), allCps.end(), targetCp);
					Expect(it != allCps.end(), "Sample cp must exist in allCps");
					if (it != allCps.end())
					{
						const size_t idx = static_cast<size_t>(std::distance(allCps.begin(), it));
						Expect(glyphs[idx].advanceX > 0, "Glyph advanceX should be > 0");
						const Image& img = glyphs[idx].image;
						Expect(img.data != nullptr && img.width > 0, "Glyph bitmap should be non-empty");
						if (img.data != nullptr && img.format == PIXELFORMAT_UNCOMPRESSED_GRAYSCALE)
						{
							const unsigned char* pix = static_cast<const unsigned char*>(img.data);
							unsigned char maxAlpha = 0;
							for (int p = 0; p < img.width * img.height; ++p)
							{
								if (pix[p] > maxAlpha) maxAlpha = pix[p];
							}
							Expect(maxAlpha >= 200, "Glyph bitmap should have solid high-alpha strokes");
						}
					}
				}

				Rectangle* glyphRecs = nullptr;
				Image atlas = GenImageFontAtlas(glyphs, &glyphRecs, static_cast<int>(allCps.size()), testSize, 4, 0);
				std::cout << "Font atlas (" << testSize << "px, " << allCps.size() << " codepoints): "
				          << atlas.width << "x" << atlas.height << '\n';
				Expect(atlas.data != nullptr && atlas.width > 0 && atlas.height > 0,
				       "GenImageFontAtlas should succeed at size " + std::to_string(testSize));
				if (testSize == 18)
				{
					Expect(atlas.width <= 4096 && atlas.height <= 4096,
					       "Base 18px font atlas must fit within 4096x4096");
				}
				else if (atlas.width > 4096 || atlas.height > 4096)
				{
					// 若全字集於 40px 超過 4096x4096，驗證自動降級步驟（38 -> 36 -> 34...）能找到合規圖集
					bool fittedSmaller = false;
					for (int down = testSize - 2; down >= 18; down -= 2)
					{
						GlyphInfo* dg = LoadFontData(fontData, dataSize, down, allCps.data(), static_cast<int>(allCps.size()), FONT_DEFAULT);
						if (!dg) break;
						Rectangle* dRecs = nullptr;
						Image dAtlas = GenImageFontAtlas(dg, &dRecs, static_cast<int>(allCps.size()), down, 4, 0);
						const bool ok = (dAtlas.data != nullptr && dAtlas.width <= 4096 && dAtlas.height <= 4096);
						std::cout << "Downscaled hi-res font atlas (" << down << "px): "
						          << dAtlas.width << "x" << dAtlas.height << '\n';
						UnloadImage(dAtlas);
						if (dRecs) MemFree(dRecs);
						UnloadFontData(dg, static_cast<int>(allCps.size()));
						if (ok)
						{
							fittedSmaller = true;
							break;
						}
					}
					Expect(fittedSmaller, "Hi-res font downscale fallback must fit within 4096x4096");
				}

				UnloadImage(atlas);
				if (glyphRecs != nullptr)
				{
					MemFree(glyphRecs);
				}
				UnloadFontData(glyphs, static_cast<int>(allCps.size()));
			}
		}
		UnloadFileData(fontData);
	}

	// 4. 驗證 WrapUtf8Lines 中文與中英混排斷行、禁則標點與硬換行
	auto charWidth10Px = [](const std::string& s) -> float
	{
		float w = 0.0f;
		size_t idx = 0;
		while (idx < s.size())
		{
			const uint32_t cp = Localization::NextUtf8Codepoint(s, idx);
			w += (cp < 0x80) ? 6.0f : 12.0f;
		}
		return w;
	};

	const std::vector<std::string> cjkLines = Localization::WrapUtf8Lines("歡迎來到不列顛尼亞，聖者。", 48.0f, charWidth10Px);
	Expect(cjkLines.size() >= 3, "CJK text should wrap into multiple lines");
	for (const std::string& line : cjkLines)
	{
		const uint32_t first = FirstCodepoint(line);
		Expect(!Localization::IsNoLineStartPunctuation(first), "Line must not start with forbidden punctuation");
	}

	const std::vector<std::string> mixedLines = Localization::WrapUtf8Lines("你好 Iolo\n第二行 Avatar", 70.0f, charWidth10Px);
	Expect(mixedLines.size() >= 2, "Mixed text with newline should preserve line breaks");

	// 5. 驗證腳本覆蓋路徑解析與全量 Lua 5.4 語法檢查
	const std::vector<std::string> requiredLocalizedScripts = {
		"npc_iolo_0001.lua",
		"object_sign_0379.lua",
		"object_sign_0820.lua",
		"object_tombstone_0715.lua",
		"door_password_blackbird_0305.lua",
		"spell_manages_a_magical_ritual_by_er_0414.lua",
		"utility_word_pair_soup_0869.lua"
	};
	for (const std::string& reqName : requiredLocalizedScripts)
	{
		const std::string resolved = Localization::ResolveScriptPath("Data/Scripts", reqName);
		Expect(resolved.find("Localization") != std::string::npos && resolved.find(reqName) != std::string::npos,
		       "zh-TW should resolve " + reqName + " to localized override");
	}

	std::vector<std::string> zhScripts;
	for (const auto& entry : fs::recursive_directory_iterator("Data/Localization/zh-TW/Scripts"))
	{
		if (entry.is_regular_file() && entry.path().extension() == ".lua")
		{
			zhScripts.push_back(entry.path().string());
		}
	}
	std::sort(zhScripts.begin(), zhScripts.end());
	std::cout << "Localized Lua scripts count: " << zhScripts.size() << '\n';
	Expect(zhScripts.size() >= 600, "Should have at least 600 localized Lua scripts");

	lua_State* L = luaL_newstate();
	Expect(L != nullptr, "Lua VM should initialize");
	if (L != nullptr)
	{
		for (const std::string& scriptPath : zhScripts)
		{
			const int loadRes = luaL_loadfile(L, scriptPath.c_str());
			if (loadRes != LUA_OK)
			{
				const char* err = lua_tostring(L, -1);
				Expect(false, "Lua syntax error in " + scriptPath + ": " + (err ? err : "unknown"));
				lua_pop(L, 1);
			}
			else
			{
				lua_pop(L, 1);
			}
		}
		lua_close(L);
	}

	// 6. 驗證巨蛇之島模式傳入 Data/Scripts_SI 時，先前遺漏的 SI 對話常用繁中字完整納入碼表
	Localization::Init("zh-TW", "Data/Fonts/NotoSansTC-SemiBold.ttf", "Data/Localization_SI", "Data/Scripts_SI");
	Expect(Localization::IsLocalized(), "SI zh-TW should enable localization");
	const std::vector<int>& siCps = Localization::GetCodepoints();
	for (const char* ch : { "事", "什", "但", "何", "們", "做", "兩", "勢", "蒙", "狼", "軍", "團" })
	{
		Expect(ContainsCodepoint(siCps, FirstCodepoint(ch)),
		       std::string("SI codepoints should include dialogue char ") + ch);
	}

	// 7. 驗證切回英文模式時還原原路徑並停用本地化
	Localization::Init("en", "", "Data/Localization");
	Expect(!Localization::IsLocalized(), "Language en should disable localization");
	const std::string resolvedEn = Localization::ResolveScriptPath("Data/Scripts", "npc_iolo_0001.lua");
	Expect(resolvedEn.find("Localization") == std::string::npos &&
	       resolvedEn.find("npc_iolo_0001.lua") != std::string::npos,
	       "en should resolve npc_iolo_0001.lua back to Data/Scripts");

	Localization::Shutdown();

	if (g_failures == 0)
	{
		std::cout << "LocalizationTests: ALL PASSED\n";
		return 0;
	}
	std::cerr << "LocalizationTests: " << g_failures << " FAILURE(S)\n";
	return 1;
}
