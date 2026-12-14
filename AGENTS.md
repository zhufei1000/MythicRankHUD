# MythicRankHUD

- Maintain one MythicRankHUD addon for all regions. Build it with tools/build_release.ps1. The UI follows the game text locale and the default run-summary ad follows the connected region.
- Tag-triggered publishing uploads MythicRankHUD to CurseForge project 1616156 and GitHub. Use the same release for the existing NetEase DD and NewBeeBox projects.
- Do not increment versions for local fixes. Only an explicitly requested formal release permits a version increment.
- Before game sync, back up changed files outside the game and preserve player SavedVariables.
