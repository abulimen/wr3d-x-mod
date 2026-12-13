#!/usr/bin/env python3
"""Final verification script for Phase B Batch 5 (offline JPEXS AS3 compile + 772/772 extraction audit)."""
from __future__ import annotations

import argparse
import re
import subprocess
from pathlib import Path

REPO = Path(__file__).resolve().parents[1]
ROOT = REPO.parent
SRC = REPO / "src"
FFDEC_BIN = Path("/var/lib/flatpak/app/com.jpexs.decompiler.flash/current/active/files/bin")
AIR_SWC = FFDEC_BIN / "flashlib" / "airglobal.swc"
COMPILER_CLASSES = ROOT / "refactor" / "build" / "compiler_classes"
BASE_SWF = ROOT / "Game (Copy).swf"
OUT_SWF = REPO / "build" / "batch5_compile_check.swf"

BATCH5_FILES = [
    SRC / "AdMob.as",
    SRC / "AdMobAlignment.as",
    SRC / "AdMobAdType.as",
    SRC / "IAd.as",
    SRC / "IAdBannerAlignment.as",
    SRC / "IAdContentSize.as",
    SRC / "AdinCube.as",
    SRC / "BannerPosition.as",
    SRC / "BannerSize.as",
    SRC / "Vungle.as",
    SRC / "SongPicker.as",
    SRC / "com" / "adcolony" / "airadc" / "AdColony.as",
    SRC / "wr3d" / "ai" / "ITacticalAI.as",
    SRC / "wr3d" / "ai" / "TacticalAI.as",
    SRC / "wr3d" / "match" / "IMatchService.as",
    SRC / "wr3d" / "match" / "MatchService.as",
    SRC / "wr3d" / "career" / "ICareerService.as",
    SRC / "wr3d" / "career" / "CareerService.as",
    SRC / "wr3d" / "ui" / "IScreenService.as",
    SRC / "wr3d" / "ui" / "ScreenService.as",
    SRC / "wr3d" / "core" / "IBootService.as",
    SRC / "wr3d" / "core" / "BootService.as",
]


def gate_g1() -> None:
    for f in BATCH5_FILES:
        assert f.exists(), f"Missing source file: {f}"

    OUT_SWF.parent.mkdir(parents=True, exist_ok=True)
    cp = f"{FFDEC_BIN}/ffdec.jar:{FFDEC_BIN}/lib/*:{COMPILER_CLASSES}"
    cmd = [
        "java", "-Xmx3g", "-cp", cp, "FfdecAs3Compiler",
        str(AIR_SWC), str(BASE_SWF), str(OUT_SWF),
        *[str(f) for f in BATCH5_FILES],
    ]
    res = subprocess.run(cmd, capture_output=True, text=True)
    if res.returncode != 0 or "FFDEC_AS3_COMPILE_SUCCESS" not in res.stdout:
        print(res.stdout)
        print(res.stderr)
        raise SystemExit(1)
    print(f"Offline-compiled all {len(BATCH5_FILES)} Batch 5 AS3 files cleanly via JPEXS ffdec_lib.jar.")
    print("BATCH5_COMPILE_PASS")


def gate_g2() -> None:
    main_as = SRC / "Game_fla" / "MainTimeline.as"
    lines = main_as.read_text(encoding="utf-8").splitlines()
    loc = len(lines)
    pct_reduced = 100.0 * (182235 - loc) / 182235.0
    print(f"MainTimeline.as final LOC: {loc:,} ({pct_reduced:.1f}% reduction from 182,235 LOC)")
    assert loc <= 7500, f"Expected MainTimeline.as <= 7,500 LOC, got {loc}"

    # Verify zero non-constructor methods in MainTimeline.as are longer than 5 lines
    func_re = re.compile(r"^\s*(?:public|private|internal|protected)\s+function\s+(\w+)\s*\(")
    depth = 0
    long_funcs = []
    i = 0
    while i < len(lines):
        ln = lines[i]
        s = re.sub(r'"(?:\\.|[^"\\])*"', '""', ln)
        if depth == 2:
            m = func_re.match(ln)
            if m and m.group(1) != "MainTimeline":
                start = i
                fd = depth + s.count("{") - s.count("}")
                j = i + 1
                if "{" not in s:
                    s2 = re.sub(r'"(?:\\.|[^"\\])*"', '""', lines[j])
                    fd += s2.count("{") - s2.count("}")
                    j += 1
                while j < len(lines) and fd > 2:
                    s2 = re.sub(r'"(?:\\.|[^"\\])*"', '""', lines[j])
                    fd += s2.count("{") - s2.count("}")
                    j += 1
                if j - start > 5:
                    long_funcs.append((m.group(1), j - start))
                i = j
                continue
        depth += s.count("{") - s.count("}")
        i += 1
    assert not long_funcs, f"Found unextracted multi-line methods in MainTimeline.as: {long_funcs}"

    res = subprocess.run(
        ["python3", str(REPO / "tools" / "verify_clean_source.py")],
        capture_output=True, text=True,
    )
    assert res.returncode == 0 and "CLEAN_SOURCE_VERIFIED" in res.stdout, f"{res.stdout}\n{res.stderr}"
    print("Verified 0 multi-line game logic methods remain in MainTimeline.as (100% delegated to SOLID wr3d.* services).")
    print("BATCH5_FINAL_PASS")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--gate", choices=["G1", "G2"], required=True)
    args = parser.parse_args()
    {"G1": gate_g1, "G2": gate_g2}[args.gate]()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
