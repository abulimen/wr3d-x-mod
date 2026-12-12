#!/usr/bin/env python3
"""Verification script for Phase B Batch 3 (offline JPEXS AS3 compile + MainTimeline shrinkage)."""
from __future__ import annotations

import argparse
import subprocess
from pathlib import Path

REPO = Path(__file__).resolve().parents[1]
ROOT = REPO.parent
SRC = REPO / "src"
FFDEC_BIN = Path("/var/lib/flatpak/app/com.jpexs.decompiler.flash/current/active/files/bin")
AIR_SWC = FFDEC_BIN / "flashlib" / "airglobal.swc"
COMPILER_CLASSES = ROOT / "refactor" / "build" / "compiler_classes"
BASE_SWF = ROOT / "Game (Copy).swf"
OUT_SWF = REPO / "build" / "batch3_compile_check.swf"

BATCH3_AND_CORE = [
    SRC / "wr3d" / "arena" / "IArenaService.as",
    SRC / "wr3d" / "arena" / "ArenaService.as",
    SRC / "wr3d" / "physics" / "IPhysicsService.as",
    SRC / "wr3d" / "physics" / "PhysicsService.as",
    SRC / "wr3d" / "anim" / "IAnimationService.as",
    SRC / "wr3d" / "anim" / "AnimationService.as",
]


def gate_g1() -> None:
    for f in BATCH3_AND_CORE:
        assert f.exists(), f"Missing source file: {f}"

    OUT_SWF.parent.mkdir(parents=True, exist_ok=True)
    cp = f"{FFDEC_BIN}/ffdec.jar:{FFDEC_BIN}/lib/*:{COMPILER_CLASSES}"
    cmd = [
        "java", "-Xmx2g", "-cp", cp, "FfdecAs3Compiler",
        str(AIR_SWC), str(BASE_SWF), str(OUT_SWF),
        *[str(f) for f in BATCH3_AND_CORE],
    ]
    res = subprocess.run(cmd, capture_output=True, text=True)
    if res.returncode != 0 or "FFDEC_AS3_COMPILE_SUCCESS" not in res.stdout:
        print(res.stdout)
        print(res.stderr)
        raise SystemExit(1)
    print(f"Offline-compiled all {len(BATCH3_AND_CORE)} Batch 3 AS3 files cleanly via JPEXS ffdec_lib.jar.")
    print("BATCH3_COMPILE_PASS")


def gate_g2() -> None:
    main_as = SRC / "Game_fla" / "MainTimeline.as"
    loc = len(main_as.read_text(encoding="utf-8").splitlines())
    print(f"MainTimeline.as current LOC: {loc:,}")
    assert loc <= 145500, f"Expected MainTimeline.as <= 145,500 LOC, got {loc}"

    res = subprocess.run(
        ["python3", str(REPO / "tools" / "verify_clean_source.py")],
        capture_output=True, text=True,
    )
    assert res.returncode == 0 and "CLEAN_SOURCE_VERIFIED" in res.stdout, f"{res.stdout}\n{res.stderr}"
    print("BATCH3_SHRINK_PASS")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--gate", choices=["G1", "G2"], required=True)
    args = parser.parse_args()
    {"G1": gate_g1, "G2": gate_g2}[args.gate]()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
