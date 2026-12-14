local root = (arg and arg[1] or ".") .. "/"
local loadUtil = assert(loadfile(root .. "Util.lua"))
local loadRegion = assert(loadfile(root .. "Region.lua"))
local loadBase = assert(loadfile(root .. "Locale.lua"))
local loadTranslations = assert(loadfile(root .. "LocaleCN.lua"))

local audioReads = 0
_G.C_CVar = { GetCVar = function() audioReads = audioReads + 1; return "enUS" end }

local function LoadLocales(addonName, textLocale, regionID)
    _G.GetLocale = function() return textLocale end
    _G.GetCurrentRegion = function() return regionID end
    local ns = {}
    loadUtil(addonName, ns)
    loadRegion(addonName, ns)
    loadBase(addonName, ns)
    loadTranslations(addonName, ns)
    return ns
end

local englishAd = "[MythicRankHUD] M+ rank, cutoffs & next targets - CurseForge"
local simplifiedAd = "[QFX大秘境排名HUD {date}]"
local traditionalAd = "[QFX傳奇鑰石排名HUD {date}]"

local mixed = LoadLocales("MythicRankHUD", "zhCN", 1)
assert(mixed.UILocale == "zhCN" and mixed.L.SCORE == "大秘境分数")
assert(mixed.L.RUN_GAIN_LINE_AD == englishAd and mixed.AdText.RUN_REGION_LABEL_US == "US")
assert(mixed.IsBuiltInAdTemplate(simplifiedAd) and mixed.IsBuiltInAdTemplate(traditionalAd))
assert(not mixed.IsBuiltInAdTemplate("My custom ad"))

local simplified = LoadLocales("MythicRankHUD", "enUS", 5)
assert(simplified.UILocale == "enUS" and simplified.L.SCORE == "M+ Score")
assert(simplified.L.RUN_GAIN_LINE_AD == simplifiedAd)
assert(simplified.AdText.RUN_REGION_LABEL_CN == "国服" and simplified.AdText.PACK_DATE_SEPARATOR == "-")

local traditional = LoadLocales("MythicRankHUD", "zhTW", 4)
assert(traditional.UILocale == "zhTW" and traditional.L.SCORE == "傳奇鑰石分數")
assert(traditional.L.RUN_GAIN_LINE_AD == traditionalAd)

local taiwan = LoadLocales("MythicRankHUD", "enUS", 4)
assert(taiwan.L.SCORE == "M+ Score" and taiwan.L.RUN_GAIN_LINE_AD == traditionalAd)
assert(mixed.GetRegionLabel("us") == "美服" and taiwan.GetRegionLabel("tw") == "TW")
local korean = LoadLocales("MythicRankHUD", "zhTW", 2)
assert(korean.UILocale == "zhTW" and korean.L.RUN_GAIN_LINE_AD == englishAd)

local fallback = LoadLocales("MythicRankHUD", "zhTW", nil)
assert(fallback.UILocale == "zhTW" and fallback.L.RUN_GAIN_LINE_AD == englishAd)

local other = LoadLocales("MythicRankHUD", "frFR", 3)
assert(other.UILocale == "enUS" and other.L.RUN_GAIN_LINE_AD == englishAd)
assert(audioReads == 0, "reading audio settings must not affect either language")

print("Locale_test: OK")
