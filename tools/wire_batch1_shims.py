#!/usr/bin/env python3
"""Deterministically replaces all 111 Batch 1 method bodies in MainTimeline.as with 1-line SOLID delegating shims."""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MAIN_AS = ROOT / "src" / "Game_fla" / "MainTimeline.as"

MATH_UTILS = {
    "Rnd", "RndOr", "RandomDecimal", "RndDec", "FindHighest", "FindLowest",
    "GetDifference", "GetDistance", "GetCentre", "Reached", "ReachedCord",
    "SmoothTransition", "PercentOf", "GetPercent", "RoundOff", "DecimalPlace",
    "FindInArray", "RndArray", "FileExists", "PursueInt",
}
ANGLE_MATH = {
    "LookAngle", "CleanAngle", "PursueAngle", "AngleTurn", "AngleDistance",
    "SnapAngle", "AdvanceX", "AdvanceY", "AdvanceZ", "AngleEdgeX", "AngleEdgeZ",
}
STAT_MATH = {"PursueStat"}

PLATFORM_METHODS = {
    "onServiceReady", "onServiceUnsupported", "onInventoryLoaded", "onInventoryFailed",
    "onItemDetails", "onDetailsFailed", "onPurchaseSuccess", "onPurchaseFailed",
    "BuySubscription", "BuyProduct", "RestorePurchases", "CheckOnline",
    "RetrievedOnlineData", "OnlineFailed", "AdViable", "ChangeAdProvider",
    "ShowAd", "LoadedHTML", "UpdateHTML", "MoveAd", "AdVisible",
    "CheckAdFailure", "RemoveAd", "PrepareInterstitial", "InterstitialReady",
    "DisplayInterstitial", "PrepareVideoAd", "VideoReady", "DisplayVideoAd",
    "PrepareMatchAd", "VisitStore", "UpdatePurchaseDisplay",
}

AUDIO_METHODS = {
    "StopSounds", "RestoreSounds", "ProduceSound", "PainSound", "ChokeVoice",
    "AgonyVoice", "StepSound", "RopeSound", "LoadAtmos", "ManageCrowd",
    "ManageAtmos", "Pop", "PickDeviceSong", "PlayDeviceSong", "StopDeviceSong",
    "PlayTheme", "PlayCharTheme", "ChangeMusicVol", "StopTheme", "RatingReaction",
}

TEXT_METHODS = {
    "ChangeFont", "LoadTextFields", "DisplayText", "ResetText", "SqueezeFont",
    "SqueezeText", "ResizeTextfield", "OutlineTextfield", "PostMessage", "AddTagline",
    "DisplayCommentary", "DescribeNumber", "DescribeHeight", "Dig", "DisplayFigure",
    "RemoveSpaces", "FirstLetter", "LastLetter", "FirstWord", "LastWord",
    "Pluralize", "DescribeA", "ShortName", "GenerateName", "FindTeamName",
    "TranslateText", "TranslateMenus",
}


def target_expr(name: str) -> str | None:
    if name in MATH_UTILS:
        return f"MathUtils.{name}"
    if name in ANGLE_MATH:
        return f"AngleMath.{name}"
    if name in STAT_MATH:
        return f"StatMath.{name}"
    if name in PLATFORM_METHODS:
        return f"this._context.platform.{name}"
    if name in AUDIO_METHODS:
        return f"this._context.audio.{name}"
    if name in TEXT_METHODS:
        return f"this._context.text.{name}"
    return None


def extract_param_names(params_str: str) -> list[str]:
    if not params_str.strip():
        return []
    names = []
    for part in params_str.split(","):
        p = part.strip()
        if not p:
            continue
        p = p.split("=")[0].strip()
        p = p.split(":")[0].strip()
        if p.startswith("..."):
            p = p[3:].strip()
        names.append(p)
    return names


def main() -> int:
    text = MAIN_AS.read_text(encoding="utf-8")
    lines = text.splitlines()
    orig_loc = len(lines)

    # Ensure wr3d.math.* imports exist
    needed_imports = [
        "   import wr3d.math.MathUtils;",
        "   import wr3d.math.AngleMath;",
        "   import wr3d.math.StatMath;",
    ]
    if "import wr3d.math.MathUtils;" not in text:
        for idx, ln in enumerate(lines):
            if "import wr3d.core.GameContext;" in ln:
                for imp in reversed(needed_imports):
                    lines.insert(idx + 1, imp)
                break

    func_re = re.compile(
        r"^(\s*(?:public|private|internal|protected)\s+function\s+(\w+)\s*\(([^)]*)\)\s*:\s*([^\s{]+))(.*)$"
    )

    out_lines: list[str] = []
    depth = 0
    i = 0
    replaced = set()

    while i < len(lines):
        line = lines[i]
        stripped = re.sub(r'"(?:\\.|[^"\\])*"', '""', line)
        if depth == 2:
            m = func_re.match(line)
            if m:
                sig, name, params_str, ret_type, _rest = m.groups()
                tgt = target_expr(name)
                if tgt is not None:
                    # Find closing brace of this function
                    start_i = i
                    f_depth = depth + stripped.count("{") - stripped.count("}")
                    j = i + 1
                    while j < len(lines) and f_depth > 2:
                        s2 = re.sub(r'"(?:\\.|[^"\\])*"', '""', lines[j])
                        f_depth += s2.count("{") - s2.count("}")
                        j += 1
                    # Also handle case where '{' was on line i+1 (so f_depth started at 2)
                    if j == i + 1 and "{" not in stripped:
                        s2 = re.sub(r'"(?:\\.|[^"\\])*"', '""', lines[j])
                        f_depth += s2.count("{") - s2.count("}")
                        j += 1
                        while j < len(lines) and f_depth > 2:
                            s2 = re.sub(r'"(?:\\.|[^"\\])*"', '""', lines[j])
                            f_depth += s2.count("{") - s2.count("}")
                            j += 1

                    arg_list = ", ".join(extract_param_names(params_str))
                    call = f"{tgt}({arg_list});"
                    if ret_type.strip() != "void":
                        body_line = f"         return {call}"
                    else:
                        body_line = f"         {call}"

                    out_lines.append(sig)
                    out_lines.append("      {")
                    out_lines.append(body_line)
                    out_lines.append("      }")
                    replaced.add(name)
                    i = j
                    continue

        depth += stripped.count("{") - stripped.count("}")
        out_lines.append(line)
        i += 1

    MAIN_AS.write_text("\n".join(out_lines) + "\n", encoding="utf-8")
    new_loc = len(out_lines)
    print(f"Replaced {len(replaced)}/111 Batch 1 methods in MainTimeline.as: {orig_loc:,} -> {new_loc:,} LOC (-{orig_loc - new_loc:,} LOC)")
    expected_all = MATH_UTILS | ANGLE_MATH | STAT_MATH | PLATFORM_METHODS | AUDIO_METHODS | TEXT_METHODS
    missing = sorted(expected_all - replaced)
    if missing:
        print(f"WARNING: missing methods: {missing}")
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
