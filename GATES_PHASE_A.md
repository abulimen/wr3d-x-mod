# Gates: WR3D Option A — Phase A (Assets SWC, Clean AS3 Source, ScreenRouter & Build Script)

OWNS: wr3d-as3-repo/**

Scope: Build the offline-verifiable Phase A foundation of `wr3d-as3-repo/`: (1) assets-only `libs/Game_assets.swc` with all 233 valid `SymbolClass` bindings and zero engine class collisions, (2) cleaned `src/` tree with 0 broken imports, 0 undeclared identifiers, 6 desktop ANE stubs, and pure-AS3 `ScreenRouter` replacing 27 Flash timeline scenes, and (3) `tools/build_mxmlc.sh` ready to compile `build/Game.swf` as soon as Apache Flex `mxmlc` is installed.

- [x] G1: `BuildAssetsSwc.java` builds `wr3d-as3-repo/libs/Game_assets.swc` from `Game (Copy).swf` and `verify_assets_swc.py` confirms all 233 valid `SymbolClass` asset bindings are exported in `catalog.xml` with zero `MainTimeline` / `flare.*` engine class collisions.
  CHECK: python3 wr3d-as3-repo/tools/verify_assets_swc.py
  EXPECT: ASSETS_SWC_VERIFIED
  EVIDENCE: automatic-evidence=v1; definition-sha256=cac5f95a82adbdebbe085a0e5005f2280d75ab824834ddd71fa298970a43e68f; exit=0; EXPECT=matched; output-sha256=204ec4a17ecefeb082aea48cd37aa0ad61fc638c4ecbc7e939c721132d14cd2f; output-bytes=961; shell=/bin/sh; cwd=/home/x/Projects/WR3D X MOD; path=fc88db4193ec/23 entries

- [x] G2: `prepare_clean_source.py` populates `wr3d-as3-repo/src/`, removes broken imports (`flash.display3d.*`, `game_fla.*`), declares all 21 previously undeclared identifiers, adds the 6 desktop no-op ANE stubs, and replaces all 27 Flash timeline scene jumps with `wr3d.core.ScreenRouter`.
  CHECK: python3 wr3d-as3-repo/tools/verify_clean_source.py
  EXPECT: CLEAN_SOURCE_VERIFIED
  EVIDENCE: automatic-evidence=v1; definition-sha256=835ea15dced07d17aa2c83da2eb376bbc45ea471af7a549f85d0017b2d1a3b8c; exit=0; EXPECT=matched; output-sha256=7d8469180fe74043b66c2fbf8e263b811616e9f577f1d440432076fe6fb7f103; output-bytes=215; shell=/bin/sh; cwd=/home/x/Projects/WR3D X MOD; path=fc88db4193ec/23 entries

- [x] G3: `wr3d-as3-repo/tools/build_mxmlc.sh` passes `bash -n` syntax validation and `wr3d-as3-repo/` is a clean Git repository with `.gitignore` and `README.md`.
  CHECK: bash -n wr3d-as3-repo/tools/build_mxmlc.sh && test -f wr3d-as3-repo/.gitignore && test -f wr3d-as3-repo/README.md && echo BUILD_SCAFFOLD_OK
  EXPECT: BUILD_SCAFFOLD_OK
  EVIDENCE: automatic-evidence=v1; definition-sha256=a76af6a37eb2bf5f7d24c626c4856e4d5b1d46521878c50f902c3fb5fe96f0bb; exit=0; EXPECT=matched; output-sha256=4a51d7e9dacc951d3979a7435c801ce5a9b042b0505dd0ae7ce28c7874e4c0c8; output-bytes=18; shell=/bin/sh; cwd=/home/x/Projects/WR3D X MOD; path=fc88db4193ec/23 entries
