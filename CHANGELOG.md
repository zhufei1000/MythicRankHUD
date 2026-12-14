# MythicRankHUD

## 1.8.0

- One MythicRankHUD package now supports English, Simplified Chinese and Traditional Chinese. The UI follows the game's text language.
- The default run-summary footer uses Simplified Chinese on CN, Traditional Chinese on TW and English elsewhere, independently of the ranking data you select. Custom messages still take priority.
- Improve rank and date formatting and clarify party announcements and settings.
- Upgrading from QFXMythicRankHUD? Disable the old addon to prevent duplicate panels and announcements. The new folder has separate settings. Both /myrank and /qfxrank open settings.

## 1.7.1

- Add support for WoW Retail 12.1.7.
- Use HUD-owned frame layers for group finder overlays so restricted host frame strata and levels cannot interrupt positioning.

## 1.7.0

- Attach the season bar and side panel to Lychee LFG (LycheeGroup), following its window position, size, and visibility.
- Support Lychee's on-demand interface and delayed first open without permanent polling. Preserve switching between group-finder windows and deferred updates after combat.

## 1.6.10

- Support WoW 12.1.5 and account-level chat restrictions.
- Preserve ceremony placement when switching settings tabs.
- Synchronize shared Lua and media with the current regional source; keep variant localization and SavedVariables separate.
- Keep QFXAddonManager settings integration exclusive to the regional variant.
