# Gates: WR3D Option A — Phase B Batch 3 (Arena, Physics, Animation)

OWNS: wr3d-as3-repo/**

Scope: Extract 146 methods (~25,387 LOC) across 3 parallel SOLID packages (`wr3d.arena`, `wr3d.physics`, `wr3d.anim`), wire them through `GameContext` + 1-line `MainTimeline.as` shims, and offline compile-verify all new classes via JPEXS `ffdec_lib.jar` + `airglobal.swc`.

- [x] G1: All Batch 3 SOLID classes (`wr3d.arena.*`, `wr3d.physics.*`, `wr3d.anim.*`) compile cleanly to valid AVM2 bytecode offline via JPEXS `ffdec_lib.jar` + `airglobal.swc` with zero compiler errors.
  CHECK: python3 wr3d-as3-repo/tools/verify_batch3.py --gate G1
  EXPECT: BATCH3_COMPILE_PASS
  EVIDENCE: automatic-evidence=v1; definition-sha256=bd897294d6a2dc866204ffbc998bb09e78ce1e1d5abf036521ce64f80df51b08; exit=0; EXPECT=matched; output-sha256=3c585f671cffbc6d3b7c57a6432b849d2763ffe5315595cbed8c0720d0ec4af8; output-bytes=94; shell=/bin/sh; cwd=/home/x/Projects/WR3D X MOD; path=fc88db4193ec/23 entries

- [x] G2: `MainTimeline.as` delegates all 146 Batch 3 methods to the new SOLID services and shrinks by >= 24,000 additional LOC (to <= 145,500 LOC) while passing `verify_clean_source.py`.
  CHECK: python3 wr3d-as3-repo/tools/verify_batch3.py --gate G2
  EXPECT: BATCH3_SHRINK_PASS
  EVIDENCE: automatic-evidence=v1; definition-sha256=c8a987146e1e17eeafc4f99e96e42f0e9a844af40eed41446947a11074daf190; exit=0; EXPECT=matched; output-sha256=ed82bea3939b9dfe842aec967526bc18359308ad6e0dc6dc4f53ddf66d6de3fa; output-bytes=56; shell=/bin/sh; cwd=/home/x/Projects/WR3D X MOD; path=fc88db4193ec/23 entries
