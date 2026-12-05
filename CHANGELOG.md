# MythicRankHUD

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
