#include "Localization.h"
#include "Logging.h"
#include "json.hpp"

#include <algorithm>
#include <cctype>
#include <cmath>
#include <filesystem>
#include <fstream>
#include <set>
#include <unordered_map>

namespace fs = std::filesystem;

namespace Localization
{
namespace
{
	struct SpellLocEntry
	{
		std::string name;
		std::string desc;
	};

	bool g_isLocalized = false;
	std::string g_language = "en";
	std::string g_cjkFontPath;
	std::string g_baseDir = "Data/Localization";
	std::string g_langDir;

	std::vector<int> g_codepoints;
	std::unordered_map<std::string, std::string> g_uiTexts;
	std::unordered_map<int, std::string> g_shapeNames;
	std::unordered_map<int, std::string> g_miscNames;
	std::unordered_map<int, SpellLocEntry> g_spells;
	std::unordered_map<int, std::string> g_circleNames;
	std::unordered_map<std::string, std::string> g_reagentNames;

	// 字型快取：key 為 "fontPath|fontSize"，僅在 Shutdown() 統一釋放
	std::unordered_map<std::string, std::shared_ptr<Font>> g_fontCache;

	std::string ToLowerAscii(std::string s)
	{
		for (char& ch : s)
		{
			ch = static_cast<char>(std::tolower(static_cast<unsigned char>(ch)));
		}
		return s;
	}

	// 將單一檔案中的所有有效 UTF-8 codepoint 加入集合
	void CollectCodepointsFromFile(const fs::path& filePath, std::set<int>& codepointSet)
	{
		std::ifstream file(filePath, std::ios::binary);
		if (!file.is_open())
		{
			return;
		}
		std::string content((std::istreambuf_iterator<char>(file)), std::istreambuf_iterator<char>());
		size_t idx = 0;
		while (idx < content.size())
		{
			const uint32_t cp = NextUtf8Codepoint(content, idx);
			if (cp >= 0x20 && cp != 0x7F && cp <= 0x10FFFF)
			{
				codepointSet.insert(static_cast<int>(cp));
			}
		}
	}

	void BuildCodepoints(const std::string& langDir, const std::string& extraScriptsDir)
	{
		std::set<int> cpSet;

		// 基本 ASCII 可列印字元
		for (int cp = 0x20; cp <= 0x7E; ++cp)
		{
			cpSet.insert(cp);
		}
		// 常見中文／全形標點符號與破折號、刪節號
		for (int cp = 0x2010; cp <= 0x2027; ++cp)
		{
			cpSet.insert(cp);
		}
		for (int cp = 0x3000; cp <= 0x303F; ++cp)
		{
			cpSet.insert(cp);
		}
		for (int cp = 0xFF00; cp <= 0xFFEF; ++cp)
		{
			cpSet.insert(cp);
		}

		// 掃描本地化語系目錄下的所有 .json / .lua / .txt 檔案
		std::error_code ec;
		if (fs::exists(langDir, ec))
		{
			for (const auto& entry : fs::recursive_directory_iterator(langDir, ec))
			{
				if (!entry.is_regular_file(ec))
				{
					continue;
				}
				const std::string ext = ToLowerAscii(entry.path().extension().string());
				if (ext == ".json" || ext == ".lua" || ext == ".txt")
				{
					CollectCodepointsFromFile(entry.path(), cpSet);
				}
			}
		}

		// 一併掃描當前模式腳本目錄（如 Data/Scripts_SI），避免對話腳本新增中文字缺字顯示 '?'
		if (!extraScriptsDir.empty() && fs::exists(extraScriptsDir, ec))
		{
			for (const auto& entry : fs::recursive_directory_iterator(extraScriptsDir, ec))
			{
				if (!entry.is_regular_file(ec))
				{
					continue;
				}
				const std::string filenameLower = ToLowerAscii(entry.path().filename().string());
				if (filenameLower == "u7_engine_api.lua")
				{
					// 略過 API 說明文件以避免混入非對話特殊符號（如 U+2753）
					continue;
				}
				const std::string ext = ToLowerAscii(entry.path().extension().string());
				if (ext == ".lua" || ext == ".txt")
				{
					CollectCodepointsFromFile(entry.path(), cpSet);
				}
			}
		}

		// 一併掃描 GUI/*.ghost，確保元件預設文字與未來擴充不缺字
		if (fs::exists("GUI", ec))
		{
			for (const auto& entry : fs::directory_iterator("GUI", ec))
			{
				if (!entry.is_regular_file(ec))
				{
					continue;
				}
				if (ToLowerAscii(entry.path().extension().string()) == ".ghost")
				{
					CollectCodepointsFromFile(entry.path(), cpSet);
				}
			}
		}

		g_codepoints.assign(cpSet.begin(), cpSet.end());
	}

	bool ReadJsonFile(const fs::path& path, nlohmann::json& outJson)
	{
		std::ifstream file(path);
		if (!file.is_open())
		{
			return false;
		}
		try
		{
			file >> outJson;
			return true;
		}
		catch (const std::exception& e)
		{
			Log(std::string("Localization: Failed to parse JSON ") + path.string() + ": " + e.what());
			return false;
		}
	}

	void LoadDictionaries(const std::string& langDir)
	{
		nlohmann::json uiJson;
		if (ReadJsonFile(fs::path(langDir) / "ui.json", uiJson) && uiJson.is_object())
		{
			for (auto it = uiJson.begin(); it != uiJson.end(); ++it)
			{
				if (it.value().is_string())
				{
					g_uiTexts[it.key()] = it.value().get<std::string>();
				}
			}
		}

		nlohmann::json shapesJson;
		if (ReadJsonFile(fs::path(langDir) / "shapes.json", shapesJson) && shapesJson.is_object())
		{
			for (auto it = shapesJson.begin(); it != shapesJson.end(); ++it)
			{
				if (!it.value().is_string())
				{
					continue;
				}
				try
				{
					const int shapeId = std::stoi(it.key());
					g_shapeNames[shapeId] = it.value().get<std::string>();
				}
				catch (...)
				{
				}
			}
		}

		nlohmann::json miscJson;
		if (ReadJsonFile(fs::path(langDir) / "misc_names.json", miscJson) && miscJson.is_object())
		{
			for (auto it = miscJson.begin(); it != miscJson.end(); ++it)
			{
				if (!it.value().is_string())
				{
					continue;
				}
				try
				{
					const int miscId = std::stoi(it.key());
					g_miscNames[miscId] = it.value().get<std::string>();
				}
				catch (...)
				{
				}
			}
		}

		nlohmann::json spellsJson;
		if (ReadJsonFile(fs::path(langDir) / "spells.json", spellsJson) && spellsJson.is_object())
		{
			if (spellsJson.contains("circles") && spellsJson["circles"].is_object())
			{
				const auto& circles = spellsJson["circles"];
				for (auto it = circles.begin(); it != circles.end(); ++it)
				{
					if (!it.value().is_string())
					{
						continue;
					}
					try
					{
						g_circleNames[std::stoi(it.key())] = it.value().get<std::string>();
					}
					catch (...)
					{
					}
				}
			}

			if (spellsJson.contains("reagents") && spellsJson["reagents"].is_object())
			{
				const auto& reagents = spellsJson["reagents"];
				for (auto it = reagents.begin(); it != reagents.end(); ++it)
				{
					if (it.value().is_string())
					{
						g_reagentNames[it.key()] = it.value().get<std::string>();
					}
				}
			}

			if (spellsJson.contains("spells") && spellsJson["spells"].is_object())
			{
				const auto& spells = spellsJson["spells"];
				for (auto it = spells.begin(); it != spells.end(); ++it)
				{
					if (!it.value().is_object())
					{
						continue;
					}
					try
					{
						const int spellId = std::stoi(it.key());
						SpellLocEntry entry;
						entry.name = it.value().value("name", "");
						entry.desc = it.value().value("desc", "");
						g_spells[spellId] = std::move(entry);
					}
					catch (...)
					{
					}
				}
			}
		}
	}

	std::string EncodeUtf8(uint32_t cp)
	{
		std::string out;
		if (cp <= 0x7F)
		{
			out.push_back(static_cast<char>(cp));
		}
		else if (cp <= 0x7FF)
		{
			out.push_back(static_cast<char>(0xC0 | ((cp >> 6) & 0x1F)));
			out.push_back(static_cast<char>(0x80 | (cp & 0x3F)));
		}
		else if (cp <= 0xFFFF)
		{
			out.push_back(static_cast<char>(0xE0 | ((cp >> 12) & 0x0F)));
			out.push_back(static_cast<char>(0x80 | ((cp >> 6) & 0x3F)));
			out.push_back(static_cast<char>(0x80 | (cp & 0x3F)));
		}
		else if (cp <= 0x10FFFF)
		{
			out.push_back(static_cast<char>(0xF0 | ((cp >> 18) & 0x07)));
			out.push_back(static_cast<char>(0x80 | ((cp >> 12) & 0x3F)));
			out.push_back(static_cast<char>(0x80 | ((cp >> 6) & 0x3F)));
			out.push_back(static_cast<char>(0x80 | (cp & 0x3F)));
		}
		return out;
	}

	// 將單一無空白段落切分為排版的最小單元：
	// ASCII 連續詞（如英文單字或數字）維持整詞；CJK 字元各自獨立（並盡量附帶緊隨的避頭標點）
	std::vector<std::string> SplitMixedTokens(const std::string& rawLine)
	{
		std::vector<std::string> tokens;
		std::string asciiWord;
		size_t idx = 0;

		auto flushAscii = [&]()
		{
			if (!asciiWord.empty())
			{
				tokens.push_back(std::move(asciiWord));
				asciiWord.clear();
			}
		};

		while (idx < rawLine.size())
		{
			const uint32_t cp = NextUtf8Codepoint(rawLine, idx);
			if (cp == ' ' || cp == '\t')
			{
				flushAscii();
				if (tokens.empty() || tokens.back() != " ")
				{
					tokens.push_back(" ");
				}
				continue;
			}

			if (cp < 0x80)
			{
				asciiWord.push_back(static_cast<char>(cp));
			}
			else if (IsNoLineStartPunctuation(cp))
			{
				// 禁則避頭標點優先附著於前一個 token，防止斷在行首
				if (!asciiWord.empty())
				{
					asciiWord += EncodeUtf8(cp);
					flushAscii();
				}
				else if (!tokens.empty() && tokens.back() != " ")
				{
					tokens.back() += EncodeUtf8(cp);
				}
				else
				{
					tokens.push_back(EncodeUtf8(cp));
				}
			}
			else
			{
				flushAscii();
				tokens.push_back(EncodeUtf8(cp));
			}
		}

		flushAscii();
		return tokens;
	}
	// 依指定字級烘焙 CJK 點陣並建立字型圖集；套用適度 Gamma 強化以提升筆畫清晰度
	// 若點陣圖集超過 4096x4096 硬體上限，自動降級字級重烘以避免貼圖配置失敗
	bool BakeCjkFontAtSize(const std::string& fontPath, int effectiveSize, Font& outFont)
	{
		outFont = Font{};
		int fileSize = 0;
		unsigned char* fileData = LoadFileData(fontPath.c_str(), &fileSize);
		if (fileData == nullptr || fileSize <= 0)
		{
			return false;
		}

		int* cpPtr = g_codepoints.empty() ? nullptr : g_codepoints.data();
		int cpCount = static_cast<int>(g_codepoints.size());
		if (cpPtr == nullptr || cpCount <= 0)
		{
			cpCount = 95;
		}

		constexpr int kMaxAtlasDim = 4096;
		constexpr int kMinCjkFallbackSize = 14;
		int trySize = std::max(effectiveSize, kMinCjkFallbackSize);

		GlyphInfo* chosenGlyphs = nullptr;
		Rectangle* chosenRecs = nullptr;
		Image chosenAtlas{};
		int chosenSize = trySize;

		while (trySize >= kMinCjkFallbackSize)
		{
			GlyphInfo* glyphs = LoadFontData(fileData, fileSize, trySize, cpPtr, cpCount, FONT_DEFAULT);
			if (glyphs == nullptr)
			{
				break;
			}

			// 適度增強筆畫核心透明度，改善細筆畫在抗鋸齒下的發灰模糊現象
			BoostGlyphAlpha(glyphs, cpCount, 0.72f);

			Rectangle* recs = nullptr;
			Image atlas = GenImageFontAtlas(glyphs, &recs, cpCount, trySize, 4, 0);
			if (atlas.data == nullptr || atlas.width <= 0 || atlas.height <= 0)
			{
				UnloadFontData(glyphs, cpCount);
				if (recs != nullptr)
				{
					MemFree(recs);
				}
				break;
			}

			if ((atlas.width <= kMaxAtlasDim && atlas.height <= kMaxAtlasDim) || trySize <= kMinCjkFallbackSize)
			{
				if (trySize != effectiveSize)
				{
					Log("Localization: Font atlas at size " + std::to_string(effectiveSize) +
					    " exceeded 4096x4096; downscaled to " + std::to_string(trySize) +
					    " (" + std::to_string(atlas.width) + "x" + std::to_string(atlas.height) + ")");
				}
				chosenGlyphs = glyphs;
				chosenRecs = recs;
				chosenAtlas = atlas;
				chosenSize = trySize;
				break;
			}

			// 圖集超過 4096x4096，釋放本次資料並降 2px 重試
			Log("Localization: Atlas " + std::to_string(atlas.width) + "x" + std::to_string(atlas.height) +
			    " at size " + std::to_string(trySize) + " exceeds " + std::to_string(kMaxAtlasDim) + ", retrying smaller size...");
			UnloadImage(atlas);
			UnloadFontData(glyphs, cpCount);
			if (recs != nullptr)
			{
				MemFree(recs);
			}
			trySize -= 2;
		}

		UnloadFileData(fileData);
		if (chosenGlyphs == nullptr || chosenAtlas.data == nullptr)
		{
			return false;
		}

		Texture2D tex = LoadTextureFromImage(chosenAtlas);
		UnloadImage(chosenAtlas);
		if (tex.id == 0)
		{
			UnloadFontData(chosenGlyphs, cpCount);
			if (chosenRecs != nullptr)
			{
				MemFree(chosenRecs);
			}
			return false;
		}

		SetTextureFilter(tex, TEXTURE_FILTER_BILINEAR);
		outFont.baseSize = chosenSize;
		outFont.glyphCount = cpCount;
		outFont.glyphPadding = 4;
		outFont.texture = tex;
		outFont.recs = chosenRecs;
		outFont.glyphs = chosenGlyphs;
		return true;
	}
} // namespace

void BoostGlyphAlpha(GlyphInfo* glyphs, int glyphCount, float gamma)
{
	if (glyphs == nullptr || glyphCount <= 0 || gamma <= 0.0f)
	{
		return;
	}

	// 預先建立 256 階 Gamma 查找表，避免逐像素重複呼叫 powf
	unsigned char lut[256];
	lut[0] = 0;
	lut[255] = 255;
	for (int v = 1; v < 255; ++v)
	{
		const float norm = static_cast<float>(v) / 255.0f;
		const int boosted = static_cast<int>(std::lround(std::pow(norm, gamma) * 255.0f));
		lut[v] = static_cast<unsigned char>(std::clamp(boosted, 0, 255));
	}

	for (int i = 0; i < glyphCount; ++i)
	{
		Image& img = glyphs[i].image;
		if (img.data == nullptr || img.width <= 0 || img.height <= 0)
		{
			continue;
		}
		if (img.format != PIXELFORMAT_UNCOMPRESSED_GRAYSCALE)
		{
			continue;
		}
		unsigned char* pixels = static_cast<unsigned char*>(img.data);
		const int total = img.width * img.height;
		for (int p = 0; p < total; ++p)
		{
			pixels[p] = lut[pixels[p]];
		}
	}
}

void Init(const std::string& language,
          const std::string& cjkFontPath,
          const std::string& baseDir,
          const std::string& extraScriptsDir)
{
	Shutdown();

	g_language = language.empty() ? "en" : language;
	g_cjkFontPath = cjkFontPath;
	g_baseDir = baseDir.empty() ? "Data/Localization" : baseDir;

	const std::string lowerLang = ToLowerAscii(g_language);
	if (lowerLang == "en" || lowerLang == "english")
	{
		g_isLocalized = false;
		g_langDir.clear();
		return;
	}

	g_langDir = (fs::path(g_baseDir) / g_language).string();
	std::error_code ec;
	if (!fs::exists(g_langDir, ec))
	{
		Log("Localization: Directory not found: " + g_langDir + ", falling back to English.");
		g_isLocalized = false;
		return;
	}

	g_isLocalized = true;
	LoadDictionaries(g_langDir);
	BuildCodepoints(g_langDir, extraScriptsDir);

	Log("Localization initialized: lang=" + g_language +
	    ", shapes=" + std::to_string(g_shapeNames.size()) +
	    ", misc=" + std::to_string(g_miscNames.size()) +
	    ", spells=" + std::to_string(g_spells.size()) +
	    ", ui=" + std::to_string(g_uiTexts.size()) +
	    ", codepoints=" + std::to_string(g_codepoints.size()));
}

void Shutdown()
{
	if (IsWindowReady())
	{
		for (auto& kv : g_fontCache)
		{
			if (kv.second && kv.second->texture.id != 0)
			{
				UnloadFont(*kv.second);
			}
		}
	}
	g_fontCache.clear();
	g_codepoints.clear();
	g_uiTexts.clear();
	g_shapeNames.clear();
	g_miscNames.clear();
	g_spells.clear();
	g_circleNames.clear();
	g_reagentNames.clear();
	g_isLocalized = false;
	g_langDir.clear();
}

bool IsLocalized()
{
	return g_isLocalized;
}

const std::string& GetLanguage()
{
	return g_language;
}

const std::string& GetCjkFontPath()
{
	return g_cjkFontPath;
}

const std::vector<int>& GetCodepoints()
{
	return g_codepoints;
}

std::shared_ptr<Font> LoadLocalizedFontShared(const std::string& fallbackFontPath,
                                              int fontSize,
                                              int minCjkSize)
{
	if (fontSize <= 0)
	{
		fontSize = 12;
	}

	std::error_code ec;
	const bool useCjk = g_isLocalized && !g_cjkFontPath.empty() && fs::exists(g_cjkFontPath, ec);
	if (!useCjk)
	{
		Font fallbackFont = LoadFontEx(fallbackFontPath.c_str(), fontSize, nullptr, 0);
		if (fallbackFont.texture.id == 0)
		{
			return std::make_shared<Font>(GetFontDefault());
		}
		return std::shared_ptr<Font>(new Font(fallbackFont), [](Font* f)
		{
			if (f)
			{
				if (IsWindowReady() && f->texture.id != 0)
				{
					UnloadFont(*f);
				}
				delete f;
			}
		});
	}

	const int effectiveSize = std::max(fontSize, minCjkSize);
	const std::string cacheKey = g_cjkFontPath + "|" + std::to_string(effectiveSize);
	auto cached = g_fontCache.find(cacheKey);
	if (cached != g_fontCache.end())
	{
		return cached->second;
	}

	Font cjkFont{};
	if (!BakeCjkFontAtSize(g_cjkFontPath, effectiveSize, cjkFont) || cjkFont.texture.id == 0)
	{
		Log("Localization: Failed to load CJK font " + g_cjkFontPath + ", falling back to " + fallbackFontPath);
		Font fallbackFont = LoadFontEx(fallbackFontPath.c_str(), fontSize, nullptr, 0);
		if (fallbackFont.texture.id == 0)
		{
			return std::make_shared<Font>(GetFontDefault());
		}
		return std::shared_ptr<Font>(new Font(fallbackFont), [](Font* f)
		{
			if (f)
			{
				if (IsWindowReady() && f->texture.id != 0)
				{
					UnloadFont(*f);
				}
				delete f;
			}
		});
	}

	// 由 g_fontCache 持有所有權，紋理統一在 Shutdown() 卸載
	auto owner = std::shared_ptr<Font>(new Font(cjkFont), [](Font* f)
	{
		delete f;
	});
	g_fontCache[cacheKey] = owner;
	return owner;
}

std::shared_ptr<Font> GetHiResDialogueFont(float drawScale)
{
	std::error_code ec;
	if (!g_isLocalized || drawScale <= 1.0f || g_cjkFontPath.empty() || !fs::exists(g_cjkFontPath, ec))
	{
		return nullptr;
	}

	const int bakeSize = std::clamp(static_cast<int>(std::lround(18.0f * drawScale)), 24, 40);
	const std::string cacheKey = g_cjkFontPath + "|hires|" + std::to_string(bakeSize);
	auto cached = g_fontCache.find(cacheKey);
	if (cached != g_fontCache.end())
	{
		return cached->second;
	}

	Font cjkFont{};
	if (!BakeCjkFontAtSize(g_cjkFontPath, bakeSize, cjkFont) || cjkFont.texture.id == 0)
	{
		return nullptr;
	}

	auto owner = std::shared_ptr<Font>(new Font(cjkFont), [](Font* f)
	{
		delete f;
	});
	g_fontCache[cacheKey] = owner;
	return owner;
}

std::string GetUiText(const std::string& keyOrEnglish, const std::string& fallback)
{
	if (g_isLocalized)
	{
		auto it = g_uiTexts.find(keyOrEnglish);
		if (it != g_uiTexts.end() && !it->second.empty())
		{
			return it->second;
		}
	}
	return fallback.empty() ? keyOrEnglish : fallback;
}

std::string GetShapeName(int shapeId)
{
	if (!g_isLocalized)
	{
		return {};
	}
	auto it = g_shapeNames.find(shapeId);
	return (it != g_shapeNames.end()) ? it->second : std::string();
}

std::string GetMiscName(int miscIndex)
{
	if (!g_isLocalized)
	{
		return {};
	}
	auto it = g_miscNames.find(miscIndex);
	return (it != g_miscNames.end()) ? it->second : std::string();
}

std::string GetSpellName(int spellId)
{
	if (!g_isLocalized)
	{
		return {};
	}
	auto it = g_spells.find(spellId);
	return (it != g_spells.end()) ? it->second.name : std::string();
}

std::string GetSpellDesc(int spellId)
{
	if (!g_isLocalized)
	{
		return {};
	}
	auto it = g_spells.find(spellId);
	return (it != g_spells.end()) ? it->second.desc : std::string();
}

std::string GetCircleName(int circle)
{
	if (!g_isLocalized)
	{
		return {};
	}
	auto it = g_circleNames.find(circle);
	return (it != g_circleNames.end()) ? it->second : std::string();
}

std::string GetReagentName(const std::string& enName)
{
	if (!g_isLocalized)
	{
		return enName;
	}
	auto it = g_reagentNames.find(enName);
	return (it != g_reagentNames.end() && !it->second.empty()) ? it->second : enName;
}

std::string ResolveScriptPath(const std::string& baseDir, const std::string& filename)
{
	if (g_isLocalized && !g_langDir.empty())
	{
		const fs::path localizedPath = fs::path(g_langDir) / "Scripts" / filename;
		std::error_code ec;
		if (fs::exists(localizedPath, ec) && fs::is_regular_file(localizedPath, ec))
		{
			return localizedPath.string();
		}
	}
	return (fs::path(baseDir) / filename).string();
}

uint32_t NextUtf8Codepoint(const std::string& text, size_t& index)
{
	if (index >= text.size())
	{
		return 0;
	}

	const unsigned char b0 = static_cast<unsigned char>(text[index]);
	if (b0 < 0x80)
	{
		++index;
		return b0;
	}

	size_t len = 1;
	uint32_t cp = b0;
	if ((b0 & 0xE0) == 0xC0)
	{
		len = 2;
		cp = b0 & 0x1F;
	}
	else if ((b0 & 0xF0) == 0xE0)
	{
		len = 3;
		cp = b0 & 0x0F;
	}
	else if ((b0 & 0xF8) == 0xF0)
	{
		len = 4;
		cp = b0 & 0x07;
	}
	else
	{
		++index;
		return 0xFFFD;
	}

	if (index + len > text.size())
	{
		++index;
		return 0xFFFD;
	}

	for (size_t i = 1; i < len; ++i)
	{
		const unsigned char bx = static_cast<unsigned char>(text[index + i]);
		if ((bx & 0xC0) != 0x80)
		{
			++index;
			return 0xFFFD;
		}
		cp = (cp << 6) | (bx & 0x3F);
	}

	index += len;
	return cp;
}

bool IsCjkOrFullwidth(uint32_t cp)
{
	return (cp >= 0x2E80 && cp <= 0x9FFF) ||
	       (cp >= 0xF900 && cp <= 0xFAFF) ||
	       (cp >= 0xFE30 && cp <= 0xFE6F) ||
	       (cp >= 0xFF00 && cp <= 0xFFEF) ||
	       (cp >= 0x20000 && cp <= 0x2FA1F);
}

bool IsNoLineStartPunctuation(uint32_t cp)
{
	switch (cp)
	{
	case 0x3001: // 、
	case 0x3002: // 。
	case 0xFF0C: // ，
	case 0xFF0E: // ．
	case 0xFF01: // ！
	case 0xFF1F: // ？
	case 0xFF1A: // ：
	case 0xFF1B: // ；
	case 0x300D: // 」
	case 0x300F: // 』
	case 0xFF09: // ）
	case 0x3011: // 】
	case 0x300B: // 》
	case 0x3009: // 〉
	case 0x2026: // …
	case 0x201D: // ”
	case 0x2019: // ’
		return true;
	default:
		return false;
	}
}

bool IsSentenceEndCodepoint(uint32_t cp)
{
	return cp == '.' || cp == '!' || cp == '?' ||
	       cp == 0x3002 || // 。
	       cp == 0xFF01 || // ！
	       cp == 0xFF1F;   // ？
}

bool IsSentenceCloserCodepoint(uint32_t cp)
{
	return cp == '"' || cp == '\'' || cp == ')' || cp == ']' || cp == '*' || cp == '}' ||
	       cp == 0x300D || // 」
	       cp == 0x300F || // 』
	       cp == 0xFF09 || // ）
	       cp == 0x3011 || // 】
	       cp == 0x300B || // 》
	       cp == 0x201D || // ”
	       cp == 0x2019;   // ’
}

std::vector<std::string> WrapUtf8Lines(
	const std::string& text,
	float maxWidth,
	const std::function<float(const std::string&)>& measureWidth)
{
	std::vector<std::string> lines;
	if (text.empty())
	{
		lines.emplace_back();
		return lines;
	}

	size_t pos = 0;
	while (pos <= text.size())
	{
		const size_t nl = text.find('\n', pos);
		std::string rawLine = (nl == std::string::npos) ? text.substr(pos) : text.substr(pos, nl - pos);
		if (!rawLine.empty() && rawLine.back() == '\r')
		{
			rawLine.pop_back();
		}

		if (rawLine.empty())
		{
			lines.emplace_back();
		}
		else
		{
			const std::vector<std::string> tokens = SplitMixedTokens(rawLine);
			std::string currentLine;

			for (const std::string& token : tokens)
			{
				if (token == " ")
				{
					// 行首忽略前導空白
					if (!currentLine.empty() && currentLine.back() != ' ')
					{
						if (measureWidth(currentLine + " ") <= maxWidth)
						{
							currentLine.push_back(' ');
						}
					}
					continue;
				}

				const std::string candidate = currentLine + token;
				if (!currentLine.empty() && measureWidth(candidate) > maxWidth)
				{
					while (!currentLine.empty() && currentLine.back() == ' ')
					{
						currentLine.pop_back();
					}
					lines.push_back(currentLine);
					currentLine.clear();
				}

				// 若單一長英文 token 本身就超過 maxWidth，依 UTF-8 codepoint 強制斷行
				if (currentLine.empty() && measureWidth(token) > maxWidth)
				{
					size_t tidx = 0;
					std::string piece;
					while (tidx < token.size())
					{
						const uint32_t cp = NextUtf8Codepoint(token, tidx);
						const std::string ch = EncodeUtf8(cp);
						if (!piece.empty() && measureWidth(piece + ch) > maxWidth)
						{
							lines.push_back(piece);
							piece = ch;
						}
						else
						{
							piece += ch;
						}
					}
					currentLine = std::move(piece);
				}
				else
				{
					currentLine += token;
				}
			}

			while (!currentLine.empty() && currentLine.back() == ' ')
			{
				currentLine.pop_back();
			}
			lines.push_back(currentLine);
		}

		if (nl == std::string::npos)
		{
			break;
		}
		pos = nl + 1;
	}

	return lines;
}

} // namespace Localization
