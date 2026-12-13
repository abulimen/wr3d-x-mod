# Gates: WR3D Option A — Phase B Batch 5 (Final 238 Methods: AI, Match, Career, UI Screens, Boot)

OWNS: wr3d-as3-repo/**

Scope: Extract the final 238 methods (`wr3d.ai`, `wr3d.match`, `wr3d.career`, `wr3d.ui.ScreenService`, `wr3d.core.BootService`), wire them through `GameContext` + 1-line `MainTimeline.as` shims, verify 772/772 methods extracted (zero imperative logic remaining in `MainTimeline.as`), and offline compile-verify all Batch 5 classes via JPEXS `ffdec_lib.jar` + `airglobal.swc`.

- [x] G1: All Batch 5 SOLID classes (`wr3d.ai.*`, `wr3d.match.*`, `wr3d.career.*`, `wr3d.ui.ScreenService`, `wr3d.core.BootService`, updated `GameContext`) compile cleanly to valid AVM2 bytecode offline via JPEXS `ffdec_lib.jar` + `airglobal.swc`.
  CHECK: python3 wr3d-as3-repo/tools/verify_batch5.py --gate G1
  EXPECT: BATCH5_COMPILE_PASS
  EVIDENCE: automatic-evidence=v1; definition-sha256=84ac46e4439af5b2e2de481af30f8bc2da28b23170e718a9cf754da7660d358b; exit=0; EXPECT=matched; output-sha256=5ae3618c7e9e35b6fbe4c25fa7ac3c0510bf64743df039b0be6fb45cf1da4421; output-bytes=95; shell=/bin/sh; cwd=/home/x/Projects/WR3D X MOD; path=fc88db4193ec/23 entries

- [x] G2: `MainTimeline.as` shrinks to <= 7,500 LOC (>95.8% reduction from 182,235 LOC — state declarations + 1-line delegating shims only, zero remaining multi-line game logic methods) while passing `verify_clean_source.py`.
  CHECK: python3 wr3d-as3-repo/tools/verify_batch5.py --gate G2
  EXPECT: BATCH5_FINAL_PASS
  EVIDENCE: automatic-evidence=v1; definition-sha256=7ef06d34eded635fa25d63a73284e2c670ef411f7b360a313165c3f64658414d; exit=0; EXPECT=matched; output-sha256=8b57632770c184b031e03a4f1ceac354178fdd0f09f040411873ba9f19dfd559; output-bytes=196; shell=/bin/sh; cwd=/home/x/Projects/WR3D X MOD; path=fc88db4193ec/23 entries
