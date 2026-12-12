# Gates: WR3D Option A — Phase B Batch 4 (Combat & Narrative — 138 Methods / ~100k LOC)

OWNS: wr3d-as3-repo/**

Scope: Extract all 94 combat methods (`wr3d.combat.*`) and all 44 promo/meeting methods (`wr3d.narrative.*`) — ~100,933 LOC total — wire them through `GameContext` + 1-line `MainTimeline.as` shims, and offline compile-verify all new classes via JPEXS `ffdec_lib.jar` + `airglobal.swc`.

- [x] G1: All Batch 4 SOLID classes (`wr3d.combat.*`, `wr3d.narrative.*`) compile cleanly to valid AVM2 bytecode offline via JPEXS `ffdec_lib.jar` + `airglobal.swc` with zero compiler errors.
  CHECK: python3 wr3d-as3-repo/tools/verify_batch4.py --gate G1
  EXPECT: BATCH4_COMPILE_PASS
  EVIDENCE: automatic-evidence=v1; definition-sha256=227f9f40c04f661b0a48cee9f1663172cbca1b38bdc52803240f02c431f9d205; exit=0; EXPECT=matched; output-sha256=5b75faf798944c49f7c89ffbd4bd10209824b8fab2118f82102b39411504f267; output-bytes=107; shell=/bin/sh; cwd=/home/x/Projects/WR3D X MOD; path=fc88db4193ec/23 entries

- [x] G2: `MainTimeline.as` delegates all 138 Batch 4 methods and shrinks to <= 46,000 LOC (over 75% reduction from original 182,235 LOC) while passing `verify_clean_source.py`.
  CHECK: python3 wr3d-as3-repo/tools/verify_batch4.py --gate G2
  EXPECT: BATCH4_SHRINK_PASS
  EVIDENCE: automatic-evidence=v1; definition-sha256=78fe4b15c8f000343629b84ceef74c47a92e37a375d5e067ffaa44855e67972a; exit=0; EXPECT=matched; output-sha256=2b9c736614dbded22b75a0b87a08a68af3f69161fba41104de169985a056c2c8; output-bytes=55; shell=/bin/sh; cwd=/home/x/Projects/WR3D X MOD; path=fc88db4193ec/23 entries
