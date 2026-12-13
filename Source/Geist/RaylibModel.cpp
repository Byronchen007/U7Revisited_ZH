#include <Geist/RaylibModel.h>
#include <Geist/Logging.h>
#include <Geist/PixelUpscaler.h>
#include <cassert>
#include <cstdint>
#include <raymath.h>
#include <string>
#include <unordered_map>
#include <vector>

using namespace std;

namespace
{
	// 判斷像素是否為 3D 模型圖集中常用的不透明純青色背景 RGBA(0, 255, 255, 255)
	inline bool IsPureCyanKeyPixel(const Color& c)
	{
		return c.r == 0 && c.g == 255 && c.b == 255 && c.a == 255;
	}

	// 將不透明純青背景轉換為鄰近前景色彩外擴（Color Bleeding），避免 Mipmap 與雙線性過濾滲出青邊雜點
	bool SanitizeCyanKeyBackground(Image& img)
	{
		if (img.data == nullptr || img.width <= 1 || img.height <= 1)
		{
			return false;
		}

		// 先轉為標準 RGBA8 格式以安全讀寫像素陣列
		ImageFormat(&img, PIXELFORMAT_UNCOMPRESSED_R8G8B8A8);
		Color* pixels = static_cast<Color*>(img.data);
		if (pixels == nullptr)
		{
			return false;
		}

		const int w = img.width;
		const int h = img.height;
		const int totalPixels = w * h;

		int cyanCount = 0;
		for (int i = 0; i < totalPixels; ++i)
		{
			if (IsPureCyanKeyPixel(pixels[i]))
			{
				++cyanCount;
			}
		}

		const bool anyCornerCyan =
			IsPureCyanKeyPixel(pixels[0]) ||
			IsPureCyanKeyPixel(pixels[w - 1]) ||
			IsPureCyanKeyPixel(pixels[(h - 1) * w]) ||
			IsPureCyanKeyPixel(pixels[(h - 1) * w + (w - 1)]);

		// 僅針對具備青色鍵背景特徵的模型圖集執行淨化，一般貼圖直接略過
		if (cyanCount <= 10 || (!anyCornerCyan && cyanCount * 50 < totalPixels))
		{
			return false;
		}

		std::vector<uint8_t> valid(static_cast<size_t>(totalPixels), 0);
		uint64_t sumR = 0;
		uint64_t sumG = 0;
		uint64_t sumB = 0;
		int validCount = 0;

		for (int i = 0; i < totalPixels; ++i)
		{
			const Color& c = pixels[i];
			if (!IsPureCyanKeyPixel(c) && c.a >= 128)
			{
				valid[static_cast<size_t>(i)] = 1;
				sumR += c.r;
				sumG += c.g;
				sumB += c.b;
				++validCount;
			}
		}

		if (validCount == 0)
		{
			return false;
		}

		const Color fallbackColor{
			static_cast<unsigned char>(sumR / static_cast<uint64_t>(validCount)),
			static_cast<unsigned char>(sumG / static_cast<uint64_t>(validCount)),
			static_cast<unsigned char>(sumB / static_cast<uint64_t>(validCount)),
			255
		};

		// 執行最多 16 輪 8 鄰域加權色彩外擴（上下左右權重 2、斜對角權重 1），維持 alpha = 255
		static constexpr int kDx[8] = { 0, -1, 1, 0, -1, 1, -1, 1 };
		static constexpr int kDy[8] = { -1, 0, 0, 1, -1, -1, 1, 1 };
		static constexpr int kWeight[8] = { 2, 2, 2, 2, 1, 1, 1, 1 };

		std::vector<uint8_t> nextValid = valid;
		std::vector<Color> nextPixels(pixels, pixels + totalPixels);

		for (int pass = 0; pass < 16; ++pass)
		{
			bool anyUpdated = false;
			for (int y = 0; y < h; ++y)
			{
				for (int x = 0; x < w; ++x)
				{
					const int idx = y * w + x;
					if (valid[static_cast<size_t>(idx)] != 0)
					{
						continue;
					}

					int accR = 0;
					int accG = 0;
					int accB = 0;
					int accW = 0;
					for (int k = 0; k < 8; ++k)
					{
						const int nx = x + kDx[k];
						const int ny = y + kDy[k];
						if (nx < 0 || nx >= w || ny < 0 || ny >= h)
						{
							continue;
						}
						const int nIdx = ny * w + nx;
						if (valid[static_cast<size_t>(nIdx)] == 0)
						{
							continue;
						}
						const Color& nc = pixels[nIdx];
						const int weight = kWeight[k];
						accR += static_cast<int>(nc.r) * weight;
						accG += static_cast<int>(nc.g) * weight;
						accB += static_cast<int>(nc.b) * weight;
						accW += weight;
					}

					if (accW > 0)
					{
						nextPixels[static_cast<size_t>(idx)] = Color{
							static_cast<unsigned char>((accR + accW / 2) / accW),
							static_cast<unsigned char>((accG + accW / 2) / accW),
							static_cast<unsigned char>((accB + accW / 2) / accW),
							255
						};
						nextValid[static_cast<size_t>(idx)] = 1;
						anyUpdated = true;
					}
				}
			}

			if (!anyUpdated)
			{
				break;
			}
			std::copy(nextPixels.begin(), nextPixels.end(), pixels);
			valid.swap(nextValid);
		}

		// 若仍有未擴及的遠端純青像素，全數改填前景平均色，確保 0 顆純青色背景殘留
		for (int i = 0; i < totalPixels; ++i)
		{
			if (IsPureCyanKeyPixel(pixels[i]))
			{
				pixels[i] = fallbackColor;
			}
		}

		return true;
	}
}

bool RaylibModel::ModelMeshesAreFullySkinned(const Model& model)
{
	if (model.meshCount <= 0 || model.boneCount <= 0 || model.bones == nullptr)
	{
		return false;
	}

	// raylib's UpdateModelAnimation logs
	//   "Mesh N has no connection to bones"
	// for every mesh with null boneIds. Only apply anims when every mesh is skinned.
	for (int i = 0; i < model.meshCount; ++i)
	{
		if (model.meshes[i].boneIds == nullptr || model.meshes[i].boneWeights == nullptr)
		{
			return false;
		}
	}
	return true;
}

RaylibModel::RaylibModel(const std::string& filename)
	: m_Filename(filename)
{
	m_Model = LoadModel(filename.c_str());
	if (!m_Model.meshCount) {
		throw("Failed to load model " + filename);
	}

	bool is_obj = IsFileExtension(filename.c_str(), ".obj");

	if (is_obj) {
		string mtlPath = filename;
		mtlPath.replace(mtlPath.find(".obj"), 4, ".mtl");

		int materialCount = 0;
		// Load material
		Material* material = LoadMaterials(mtlPath.c_str(), &materialCount);
		// Set map diffuse texture.
		if (material && materialCount > 0) {
			m_Model.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = material[0].maps[0].texture;
		}
	}

	// 對 3D 自訂模型貼圖執行純青色鍵背景淨化、安全高清增強與各向異性 Mipmap 過濾
	if (IsWindowReady() && m_Model.materialCount > 0 && m_Model.materials != nullptr)
	{
		std::unordered_map<unsigned int, Texture2D> upgradedTextures;
		const int upscaleScale = PixelUpscaler::GetScale();
		const int modelScale = std::min(upscaleScale, 2);

		for (int i = 0; i < m_Model.materialCount; ++i)
		{
			Texture2D& diffTex = m_Model.materials[i].maps[MATERIAL_MAP_DIFFUSE].texture;
			if (diffTex.id == 0 || diffTex.width <= 1 || diffTex.height <= 1)
			{
				continue;
			}
			const unsigned int oldId = diffTex.id;
			auto found = upgradedTextures.find(oldId);
			if (found != upgradedTextures.end())
			{
				diffTex = found->second;
				continue;
			}

			Texture2D finalTex = diffTex;
			const int origWidth = diffTex.width;
			const int origHeight = diffTex.height;

			if (origWidth <= 1024 && origHeight <= 1024)
			{
				Image img = LoadImageFromTexture(diffTex);
				if (img.data != nullptr)
				{
					const bool sanitized = SanitizeCyanKeyBackground(img);
					if (upscaleScale > 1 && origWidth <= 128 && origHeight <= 128)
					{
						// 以淨化完純青背景後的圖象進行高清放大，從源頭阻絕青色混合進前景邊緣
						Image up = PixelUpscaler::UpscaleRgba(img, modelScale);
						if (up.data != nullptr)
						{
							Texture2D newTex = LoadTextureFromImage(up);
							UnloadImage(up);
							if (newTex.id > 0)
							{
								UnloadTexture(diffTex);
								finalTex = newTex;
							}
						}
					}
					else if (sanitized)
					{
						// 寬度或高度大於 128 的青底模型圖集直接上傳淨化後版本
						Texture2D newTex = LoadTextureFromImage(img);
						if (newTex.id > 0)
						{
							UnloadTexture(diffTex);
							finalTex = newTex;
						}
					}
					UnloadImage(img);
				}
			}

			if (upscaleScale > 1)
			{
				GenTextureMipmaps(&finalTex);
				SetTextureFilter(finalTex, TEXTURE_FILTER_ANISOTROPIC_4X);
			}
			upgradedTextures[oldId] = finalTex;
			diffTex = finalTex;
		}
	}

	// Try loading animations. Don't bother with OBJ files that don't have
	// any.
	if (!is_obj) {
		m_Anims = LoadModelAnimations(filename.c_str(), &m_AnimCount);
	}

	m_CanApplySkeletalAnim = (m_Anims != nullptr && m_AnimCount > 0
		&& ModelMeshesAreFullySkinned(m_Model));

	// Anim clips without per-vertex bone data: raylib would spam warnings every
	// frame when ShapeData calls UpdateAnim("idle"). Log once and drop the clips.
	if (m_Anims != nullptr && m_AnimCount > 0 && !m_CanApplySkeletalAnim)
	{
		int meshesMissingBones = 0;
		for (int i = 0; i < m_Model.meshCount; ++i)
		{
			if (m_Model.meshes[i].boneIds == nullptr || m_Model.meshes[i].boneWeights == nullptr)
			{
				++meshesMissingBones;
			}
		}

		Log("MODEL ANIM SKIP (no bone skinning on mesh): " + filename
			+ " | anims=" + std::to_string(m_AnimCount)
			+ " | modelBones=" + std::to_string(m_Model.boneCount)
			+ " | meshes=" + std::to_string(m_Model.meshCount)
			+ " | meshesWithoutBoneIds=" + std::to_string(meshesMissingBones)
			+ " | firstAnim=\"" + std::string(m_Anims[0].name ? m_Anims[0].name : "") + "\"");

		UnloadModelAnimations(m_Anims, m_AnimCount);
		m_Anims = nullptr;
		m_AnimCount = 0;
	}
}

RaylibModel::~RaylibModel()
{
	if (!m_Model.meshCount) {
		assert(!m_Anims && !m_AnimCount);
		return;
	}

	UnloadModel(m_Model);
	if (m_Anims) {
		UnloadModelAnimations(m_Anims, m_AnimCount);
	}
}

RaylibModel::RaylibModel(RaylibModel&& other)
{
	*this = std::move(other);
}

RaylibModel& RaylibModel::operator=(RaylibModel&& other)
{
	if (this != &other)
	{
		m_Filename = std::move(other.m_Filename);
		m_Model = other.m_Model;
		m_Anims = other.m_Anims;
		m_AnimCount = other.m_AnimCount;
		m_CanApplySkeletalAnim = other.m_CanApplySkeletalAnim;
		m_DecenterOffset = other.m_DecenterOffset;
		m_HasFlatUV = other.m_HasFlatUV;
		m_LastFlatUV = other.m_LastFlatUV;
		m_AnimFrame = other.m_AnimFrame;
		m_CurrentAnim = std::move(other.m_CurrentAnim);

		other.m_Model = {{ 0 }};
		other.m_Anims = nullptr;
		other.m_AnimCount = 0;
		other.m_CanApplySkeletalAnim = false;
		other.m_DecenterOffset = { 0, 0, 0 };
		other.m_HasFlatUV = false;
		other.m_AnimFrame = 0;
		other.m_CurrentAnim.clear();
		other.m_Filename.clear();
	}

	return *this;
}

RaylibModel& RaylibModel::Decenter()
{
	BoundingBox bounds = GetModelBoundingBox(m_Model);
	Vector3 center = Vector3 {
		(bounds.min.x + bounds.max.x) / 2.0f,
			(bounds.min.y + bounds.max.y) / 2.0f,
			(bounds.min.z + bounds.max.z) / 2.0f
	};

	// Remember the XZ shift so callers (flag hinge yaw) can express points in
	// post-Decenter local space — DrawModelEx rotates about local origin, which
	// is the AABB center after this transform.
	m_DecenterOffset = Vector3{ center.x, 0.0f, center.z };

	Matrix translation = MatrixTranslate(-center.x, 0, -center.z);
	m_Model.transform = MatrixMultiply(m_Model.transform, translation);

	return *this;
}

RaylibModel& RaylibModel::UpdateFlatUV(float uvXmin, float uvXmax, float uvYmin, float uvYmax)
{
	// Callers set UVs before nearly every flat draw, usually to the same full-frame values.
	// Re-uploading an in-flight buffer is cheap on some drivers but forces a GPU flush on
	// macOS, so skip the upload when nothing changed.
	if (m_HasFlatUV && m_LastFlatUV.x == uvXmin && m_LastFlatUV.y == uvXmax &&
		m_LastFlatUV.z == uvYmin && m_LastFlatUV.w == uvYmax)
	{
		return *this;
	}
	m_HasFlatUV = true;
	m_LastFlatUV = { uvXmin, uvXmax, uvYmin, uvYmax };

	Mesh mesh = m_Model.meshes[0];
	
	// here is the dirty secret to how I can do UV updates, I had to get the vertex order and print it out so that I'd know.
	//   if flat.obj changes, we'd need to re-run this to get the new vertex order.  Potentially could be done programattically, but this works.
	/*
	int vertNum = 0;
	int vertMax = mesh.vertexCount;
	for (int i = 0; i < vertMax; ++i) {
		// Update UV coordinates here
		//mesh.texcoords[i * 2]     = 0.5f;
		//mesh.texcoords[i * 2 + 1] = 1.0f;
		//Log("Vertex " + std::to_string(i) + " UV " + std::to_string(mesh.texcoords[i * 2]) + ", " + std::to_string(mesh.texcoords[i * 2 + 1]) + ".", "anims.log");
	}
	*/
	int i = 0;
	mesh.texcoords[i * 2] = uvXmin;
	mesh.texcoords[i * 2 + 1] = uvYmin;
	i = 3;
	mesh.texcoords[i * 2] = uvXmin;
	mesh.texcoords[i * 2 + 1] = uvYmin;
	i = 2;
	mesh.texcoords[i * 2] = uvXmax;
	mesh.texcoords[i * 2 + 1] = uvYmax;
	i = 4;
	mesh.texcoords[i * 2] = uvXmax;
	mesh.texcoords[i * 2 + 1] = uvYmax;
	i = 1;
	mesh.texcoords[i * 2] = uvXmax;
	mesh.texcoords[i * 2 + 1] = uvYmin;
	i = 5;
	mesh.texcoords[i * 2] = uvXmin;
	mesh.texcoords[i * 2 + 1] = uvYmax;

	int bufferId = 1;
	UpdateMeshBuffer(mesh, bufferId, mesh.texcoords, mesh.vertexCount * 2 * sizeof(float), 0);
	return *this;
}

void RaylibModel::UpdateAnim(const std::string& animName, float speedMul) {
	// Unskinned models (or models whose anims were dropped at load) are a no-op.
	if (!m_CanApplySkeletalAnim || !m_Anims || m_AnimCount <= 0) {
		return;
	}

	// Wind Off / freeze: always snap to frame 0 (do not rely on GetTime()*0).
	if (speedMul <= 0.0f) {
		SetAnimationFrame(animName, 0);
		return;
	}

	int animIdx = -1;
	unsigned int currentFrame = 0;

	// Look for the named animation in this model.
	for (int i = 0; i < m_AnimCount; ++i) {
		if (m_Anims[i].frameCount == 0) {
			continue;
		}

		if (animName == m_Anims[i].name) {
			animIdx = i;
			// Base 24 fps, scaled by speedMul (flag wind, etc.).
			currentFrame = static_cast<unsigned int>(GetTime() * 24.0 * static_cast<double>(speedMul))
				% static_cast<unsigned int>(m_Anims[i].frameCount);
			break;
		}
	}

	// It doesn't have it, return.
	if (animIdx < 0) {
		return;
	}

	// Animation exists and we should show a different frame than we currently
	// are, update the model.
	if (animName != m_CurrentAnim || currentFrame != m_AnimFrame) {
		m_CurrentAnim = animName;
		m_AnimFrame = currentFrame;
		UpdateModelAnimation(m_Model, m_Anims[animIdx], m_AnimFrame);
	}
}

bool RaylibModel::SetAnimationFrame(const std::string& animName, int frame)
{
	if (!m_CanApplySkeletalAnim || !m_Anims || m_AnimCount <= 0)
	{
		return false;
	}

	// Look for the named animation in this model.
	bool animValid = false;
	int i = 0;
	for (; i < m_AnimCount; ++i)
	{
		if (animName == m_Anims[i].name)
		{
			// Make sure it has the frame we want.
			if (m_Anims[i].frameCount > frame)
			{
				animValid = true;
			}
			break;
		}
	}

	// It doesn't have it, return.
	if (!animValid)
	{
		return false;
	}

	m_CurrentAnim = animName;
	m_AnimFrame = static_cast<unsigned int>(frame);
	UpdateModelAnimation(m_Model, m_Anims[i], frame);
	return true;
}

bool RaylibModel::HasAnimation(const std::string& animName) const
{
	return GetAnimationFrameCount(animName) > 0;
}

int RaylibModel::GetAnimationFrameCount(const std::string& animName) const
{
	if (!m_CanApplySkeletalAnim || !m_Anims || m_AnimCount <= 0)
		return 0;

	for (int i = 0; i < m_AnimCount; ++i)
	{
		if (animName == m_Anims[i].name)
			return m_Anims[i].frameCount;
	}
	return 0;
}