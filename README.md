# WR3D Option A — Standalone AS3 Repository (`wr3d-as3-repo`)

Clean, standalone ActionScript 3 source tree for **Wrestling Revolution 3D (WR3D)** engineered to compile from scratch with Apache Flex `mxmlc -strict=true` + an assets-only `libs/Game_assets.swc` (no Flash IDE `.fla` timeline required).

## Directory Layout

- `libs/Game_assets.swc` — Assets-only SWC exporting all 233 `SymbolClass` asset bindings (sounds, fonts, movie clips, bitmaps, and 27 Flare3D `ByteArrayAsset` shaders/textures) with zero engine class collisions.
- `src/` — Cleaned AS3 source tree:
  - `src/Game_fla/MainTimeline.as` — Strict-mode cleaned document class (`0` broken imports, `0` undeclared identifiers, `0` Flash timeline `addFrameScript` / scene `gotoAndStop` calls).
  - `src/wr3d/core/ScreenRouter.as` — Pure-AS3 27-scene router replacing Flash IDE's timeline scenes (`"Loader"` .. `"Redirect"`).
  - `src/wr3d/core/GameContext.as` — Composition root & service registry for Phase B subsystem extraction.
  - Desktop no-op ANE stubs (`AdMob`, `AdMobAlignment`, `AdMobAdType`, `IAd`, `IAdBannerAlignment`, `IAdContentSize`, `AdinCube`, `BannerPosition`, `BannerSize`, `Vungle`, `SongPicker`, `com.adcolony.airadc.AdColony`).
  - Engine libraries (`flare/`, `deng/`, `mx/`, `com/milkmangames/`, `GameVer.as`, `GameInputControlName.as`).
- `tools/` — Deterministic build & verification scripts:
  - `tools/prepare_clean_source.py` — Regenerates and cleans `src/` from `../Game_extracted/scripts/`.
  - `tools/verify_clean_source.py` — Offline static verifier for Phase A source cleanliness.
  - `tools/verify_assets_swc.py` — Offline verifier for `libs/Game_assets.swc`.
  - `tools/build_mxmlc.sh` — Compiles `src/` + `libs/Game_assets.swc` + `airglobal.swc` -> `build/Game.swf`.

## Verification & Build

```bash
# Verify assets SWC (G1)
python3 tools/verify_assets_swc.py

# Regenerate & verify clean AS3 source (G2)
python3 tools/prepare_clean_source.py
python3 tools/verify_clean_source.py

# Build standalone Game.swf (requires Apache Flex mxmlc)
./tools/build_mxmlc.sh
```
