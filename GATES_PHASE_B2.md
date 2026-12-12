# Gates: WR3D Option A — Phase B Batch 2 (Persistence, Costumes/CharGen, Input, Render)

OWNS: wr3d-as3-repo/**

Scope: Extract 139 methods (~11,328 LOC) across 4 parallel SOLID packages (`wr3d.persistence`, `wr3d.assets`, `wr3d.input`, `wr3d.render`), wire them through `GameContext` + 1-line `MainTimeline.as` shims, and offline compile-verify all new classes via JPEXS `ffdec_lib.jar` + `airglobal.swc`.

- [x] G1: All Batch 2 SOLID classes compile cleanly to valid AVM2 bytecode offline via JPEXS `ffdec_lib.jar` + `airglobal.swc` with zero compiler errors.
  CHECK: python3 wr3d-as3-repo/tools/verify_batch2.py --gate G1
  EXPECT: BATCH2_COMPILE_PASS
  EVIDENCE: automatic-evidence=v1; definition-sha256=afe61723dfd8eeb095d34234f2303b2b6d73dbe903f7ec5314bde6e22e3d9683; exit=0; EXPECT=matched; output-sha256=960a52a8bedd1b3980e58eb3c4de28a8a557bc8beb2bee8ede8df14d64e1b749; output-bytes=97; shell=/bin/sh; cwd=/home/x/Projects/WR3D X MOD; path=fc88db4193ec/23 entries

- [x] G2: `MainTimeline.as` delegates all 139 Batch 2 methods to the new SOLID services and shrinks by >= 10,000 additional LOC (to <= 170,500 LOC) while passing `verify_clean_source.py`.
  CHECK: python3 wr3d-as3-repo/tools/verify_batch2.py --gate G2
  EXPECT: BATCH2_SHRINK_PASS
  EVIDENCE: automatic-evidence=v1; definition-sha256=b4bbdfe31b6276ff0c5149780e11cc36ef910babb4fc3e1c95ef1643e392216b; exit=0; EXPECT=matched; output-sha256=577c0596a38a92933dcd743fc4cb4acb655afcf51e3b3eec7a88a7675afde225; output-bytes=56; shell=/bin/sh; cwd=/home/x/Projects/WR3D X MOD; path=fc88db4193ec/23 entries
