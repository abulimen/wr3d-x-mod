# Gates: WR3D Option A — Phase B Batch 1 (4 Parallel Leaf SOLID Packages)

OWNS: wr3d-as3-repo/**

Scope: Extract the 4 leaf domains (`wr3d.math`, `wr3d.platform`, `wr3d.audio`, `wr3d.ui.TextFormatter` — 111 methods) out of `wr3d-as3-repo/src/Game_fla/MainTimeline.as` into clean SOLID AS3 packages, wire them through `GameContext` + 1-line `MainTimeline.as` delegating shims, and offline compile-verify every new class via JPEXS `ffdec_lib.jar` + `airglobal.swc`.

- [x] G1: All Batch 1 SOLID classes (`wr3d.math.*`, `wr3d.platform.*`, `wr3d.audio.*`, `wr3d.ui.*`) compile to valid AVM2 bytecode offline via JPEXS `ffdec_lib.jar` + `airglobal.swc` with zero compiler errors.
  CHECK: python3 wr3d-as3-repo/tools/verify_batch1.py --gate G1
  EXPECT: BATCH1_COMPILE_PASS
  EVIDENCE: automatic-evidence=v1; definition-sha256=dd462ba2cedc36443a2486ac3261de59b49c4eb0341784cefb5757d8afe8d10f; exit=0; EXPECT=matched; output-sha256=09ebb13cab8c42265d7b4062010d3b347c268465079c816d4f9397a6147f23de; output-bytes=91; shell=/bin/sh; cwd=/home/x/Projects/WR3D X MOD; path=fc88db4193ec/23 entries

- [x] G2: `MainTimeline.as` delegates all extracted Batch 1 methods to the new SOLID services and shrinks by >= 1,500 LOC compared to Phase A baseline (`182,300+` LOC), while still passing `verify_clean_source.py`.
  CHECK: python3 wr3d-as3-repo/tools/verify_batch1.py --gate G2
  EXPECT: BATCH1_SHRINK_PASS
  EVIDENCE: automatic-evidence=v1; definition-sha256=9221fab510ba4dc988532ea44156f5134d7367a955641682d5671fa0d2c7687f; exit=0; EXPECT=matched; output-sha256=05a33b0b3627f8ca80f150ddcbe76ff8e0a10e525bf048fe84957400f890cafa; output-bytes=56; shell=/bin/sh; cwd=/home/x/Projects/WR3D X MOD; path=fc88db4193ec/23 entries
