#!/usr/bin/env python3
"""Verification script for Phase B Batch 2 (offline JPEXS AS3 compile + MainTimeline shrinkage)."""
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
OUT_SWF = REPO / "build" / "batch2_compile_check.swf"

ALL_FILES = [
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
    # Batch 1
    SRC / "wr3d" / "math" / "MathUtils.as",
    SRC / "wr3d" / "math" / "AngleMath.as",
    SRC / "wr3d" / "math" / "StatMath.as",
    SRC / "wr3d" / "platform" / "IAdService.as",
    SRC / "wr3d" / "platform" / "IBillingService.as",
    SRC / "wr3d" / "platform" / "IOnlineService.as",
    SRC / "wr3d" / "platform" / "PlatformServices.as",
    SRC / "wr3d" / "audio" / "IAudioMixer.as",
    SRC / "wr3d" / "audio" / "AudioEngine.as",
    SRC / "wr3d" / "ui" / "ITextFormatter.as",
    SRC / "wr3d" / "ui" / "TextFormatter.as",
    # Batch 2
    SRC / "wr3d" / "persistence" / "ISaveManager.as",
    SRC / "wr3d" / "persistence" / "SaveManager.as",
    SRC / "wr3d" / "assets" / "ICostumeService.as",
    SRC / "wr3d" / "assets" / "CostumeService.as",
    SRC / "wr3d" / "assets" / "CharacterGenerator.as",
    SRC / "wr3d" / "input" / "IInputService.as",
    SRC / "wr3d" / "input" / "InputService.as",
    SRC / "wr3d" / "render" / "IRenderService.as",
    SRC / "wr3d" / "render" / "RenderService.as",
    # Core
    SRC / "wr3d" / "core" / "ScreenRouter.as",
    SRC / "wr3d" / "core" / "GameContext.as",
]


def gate_g1() -> None:
    for f in ALL_FILES:
        assert f.exists(), f"Missing source file: {f}"

    OUT_SWF.parent.mkdir(parents=True, exist_ok=True)
    cp = f"{FFDEC_BIN}/ffdec.jar:{FFDEC_BIN}/lib/*:{COMPILER_CLASSES}"
    cmd = [
        "java", "-Xmx2g", "-cp", cp, "FfdecAs3Compiler",
        str(AIR_SWC), str(BASE_SWF), str(OUT_SWF),
        *[str(f) for f in ALL_FILES],
    ]
    res = subprocess.run(cmd, capture_output=True, text=True)
    if res.returncode != 0 or "FFDEC_AS3_COMPILE_SUCCESS" not in res.stdout:
        print(res.stdout)
        print(res.stderr)
        raise SystemExit(1)
    print(f"Offline-compiled all {len(ALL_FILES)} Batch 1+2 AS3 files cleanly via JPEXS ffdec_lib.jar.")
    print("BATCH2_COMPILE_PASS")


def gate_g2() -> None:
    main_as = SRC / "Game_fla" / "MainTimeline.as"
    loc = len(main_as.read_text(encoding="utf-8").splitlines())
    print(f"MainTimeline.as current LOC: {loc:,}")
    assert loc <= 170500, f"Expected MainTimeline.as <= 170,500 LOC, got {loc}"

    res = subprocess.run(
        ["python3", str(REPO / "tools" / "verify_clean_source.py")],
        capture_output=True, text=True,
    )
    assert res.returncode == 0 and "CLEAN_SOURCE_VERIFIED" in res.stdout, f"{res.stdout}\n{res.stderr}"
    print("BATCH2_SHRINK_PASS")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--gate", choices=["G1", "G2"], required=True)
    args = parser.parse_args()
    {"G1": gate_g1, "G2": gate_g2}[args.gate]()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
