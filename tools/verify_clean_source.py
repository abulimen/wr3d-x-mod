#!/usr/bin/env python3
"""
Offline verifier for Phase A clean AS3 source & ScreenRouter (Gate G2).
"""

from __future__ import annotations

import re
import sys
from pathlib import Path

EXPECTED_SCENES = [
    "Loader",
    "Titles",
    "Options",
    "Display",
    "Purchases",
    "Crossover",
    "Card Select",
    "Card",
    "Roster Select",
    "Character Select",
    "Match Setup",
    "Search",
    "New Date",
    "News",
    "Calendar",
    "Reviews",
    "Finances",
    "Charts",
    "Game",
    "Editor",
    "Training",
    "Meeting",
    "Negotiations",
    "Arrange Match",
    "Framer",
    "Delay",
    "Redirect",
]

EXPECTED_ANE_STUBS = [
    "AdMob.as",
    "AdMobAlignment.as",
    "AdMobAdType.as",
    "IAd.as",
    "IAdBannerAlignment.as",
    "IAdContentSize.as",
    "AdinCube.as",
    "BannerPosition.as",
    "BannerSize.as",
    "Vungle.as",
    "SongPicker.as",
    "com/adcolony/airadc/AdColony.as",
]

REQUIRED_CLASS_FIELDS = [
    "_router",
    "_context",
    "negDate",
    "negMatch",
    "negGimmick",
    "adSize",
    "alignX",
    "alignY",
    "align",
    "matchScorer",
    "no_portraits",
    "gWarning",
    "adColonyZone",
    "adAndroidInterID",
    "adiOSInterID",
    "arenaSetup",
    "gamActive",
    "arenaRing",
    "fileDir",
]


def check_balanced_braces(text: str) -> tuple[bool, int]:
    """Check brace balance ignoring string literals and single/multi-line comments."""
    depth = 0
    i = 0
    n = len(text)
    in_str: str | None = None
    in_line_comment = False
    in_block_comment = False

    while i < n:
        ch = text[i]
        nxt = text[i + 1] if i + 1 < n else ""

        if in_line_comment:
            if ch == "\n":
                in_line_comment = False
            i += 1
            continue

        if in_block_comment:
            if ch == "*" and nxt == "/":
                in_block_comment = False
                i += 2
                continue
            i += 1
            continue

        if in_str is not None:
            if ch == "\\":
                i += 2
                continue
            if ch == in_str:
                in_str = None
            i += 1
            continue

        if ch == "/" and nxt == "/":
            in_line_comment = True
            i += 2
            continue
        if ch == "/" and nxt == "*":
            in_block_comment = True
            i += 2
            continue
        if ch in ('"', "'"):
            in_str = ch
            i += 1
            continue

        if ch == "{":
            depth += 1
        elif ch == "}":
            depth -= 1
            if depth < 0:
                return False, depth
        i += 1

    return depth == 0, depth


def main() -> int:
    repo_root = Path(__file__).resolve().parent.parent
    src_dir = repo_root / "src"
    errors: list[str] = []

    main_timeline = src_dir / "Game_fla" / "MainTimeline.as"
    if not main_timeline.is_file():
        print(f"FAIL: missing {main_timeline}", file=sys.stderr)
        return 1

    mt_text = main_timeline.read_text(encoding="utf-8", errors="ignore")

    # 1. Broken imports
    if re.search(r"\bimport\s+flash\.display3d\.", mt_text):
        errors.append("MainTimeline.as still contains broken import flash.display3d.*")
    if re.search(r"\bimport\s+game_fla\.", mt_text):
        errors.append("MainTimeline.as still contains broken import game_fla.*")

    # 2. Unqualified gotoAndStop(1, "...") scene calls
    bad_gotos = re.findall(r'(?<![.\w])gotoAndStop\(\s*1\s*,\s*"[^"]+"\s*\)', mt_text)
    if bad_gotos:
        errors.append(f"MainTimeline.as still has {len(bad_gotos)} unqualified scene gotoAndStop calls")

    router_search_text = mt_text
    _src_root = Path(__file__).resolve().parents[1] / "src"
    for extra in (_src_root / "wr3d" / "ui" / "ScreenService.as", _src_root / "wr3d" / "core" / "BootService.as"):
        if extra.exists():
            router_search_text += "\n" + extra.read_text(encoding="utf-8")
    router_gos = re.findall(r'(?:this|this\._host)\._router\.go\("([^"]+)"\)', router_search_text)
    if len(router_gos) < 52:
        errors.append(f"Expected >=52 _router.go(...) calls across MainTimeline/ScreenService/BootService, found {len(router_gos)}")

    # 3. addFrameScript
    if "addFrameScript(" in mt_text:
        errors.append("MainTimeline.as still contains addFrameScript(...)")

    # 4. Untyped for each (var x in ...)
    untyped_fe = re.findall(r"for each \(var \w+ in ", mt_text)
    if untyped_fe:
        errors.append(f"MainTimeline.as still has {len(untyped_fe)} untyped for-each loops")

    # 5. Required class fields
    for field in REQUIRED_CLASS_FIELDS:
        if not re.search(rf"public var {re.escape(field)}\s*:", mt_text):
            errors.append(f"MainTimeline.as missing field declaration: {field}")

    # 6. Balanced braces
    balanced, depth = check_balanced_braces(mt_text)
    if not balanced:
        errors.append(f"MainTimeline.as has unbalanced braces (final depth={depth})")

    # 7. All 12 ANE stub classes exist and have balanced braces
    for rel in EXPECTED_ANE_STUBS:
        p = src_dir / rel
        if not p.is_file():
            errors.append(f"Missing ANE stub: src/{rel}")
        else:
            ok, d = check_balanced_braces(p.read_text(encoding="utf-8"))
            if not ok:
                errors.append(f"ANE stub src/{rel} has unbalanced braces (depth={d})")

    # 8. No ByteArrayAsset / [Embed asset stubs leaked into src/
    leaked = []
    for p in src_dir.rglob("*.as"):
        t = p.read_text(encoding="utf-8", errors="ignore")
        if "extends ByteArrayAsset" in t or "[Embed" in t:
            leaked.append(str(p.relative_to(src_dir)))
    if leaked:
        errors.append(f"SWC asset classes leaked into src/: {leaked[:5]} (total {len(leaked)})")

    # 9. ScreenRouter maps all 27 scenes
    router_path = src_dir / "wr3d" / "core" / "ScreenRouter.as"
    if not router_path.is_file():
        errors.append("Missing src/wr3d/core/ScreenRouter.as")
    else:
        rt_text = router_path.read_text(encoding="utf-8")
        ok, d = check_balanced_braces(rt_text)
        if not ok:
            errors.append(f"ScreenRouter.as has unbalanced braces (depth={d})")
        for idx, scene in enumerate(EXPECTED_SCENES, 1):
            pattern = rf'this\.register\("{re.escape(scene)}",\s*this\._root\.frame{idx}\)'
            if not re.search(pattern, rt_text):
                errors.append(f"ScreenRouter.as missing scene mapping: {scene} -> frame{idx}")

    # 10. GameContext exists
    ctx_path = src_dir / "wr3d" / "core" / "GameContext.as"
    if not ctx_path.is_file():
        errors.append("Missing src/wr3d/core/GameContext.as")
    else:
        ok, d = check_balanced_braces(ctx_path.read_text(encoding="utf-8"))
        if not ok:
            errors.append(f"GameContext.as has unbalanced braces (depth={d})")

    if errors:
        for err in errors:
            print(f"FAIL: {err}", file=sys.stderr)
        return 1

    print(
        f"Verified: MainTimeline.as (0 broken imports, 0 addFrameScript, "
        f"{len(router_gos)} router.go calls, 0 untyped for-each, balanced braces), "
        f"{len(EXPECTED_ANE_STUBS)} ANE stubs, 27 ScreenRouter scenes, GameContext, "
        f"0 leaked SWC assets."
    )
    print("CLEAN_SOURCE_VERIFIED")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
