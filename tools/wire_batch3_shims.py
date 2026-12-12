#!/usr/bin/env python3
"""Deterministically replaces all 146 Batch 3 method bodies in MainTimeline.as with 1-line SOLID shims."""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MAIN_AS = ROOT / "src" / "Game_fla" / "MainTimeline.as"

ARENA = {
    "GenerateArena", "GenerateAttendance", "ArenaCosts", "LoadArena", "SetupArena",
    "SetupRing", "ManageRing", "ShakeRing", "MeasureCorners", "TouchingCorner",
    "NearestCorner", "NearestOfCorners", "TranslateDoubleCorner", "FindCornerSlumps",
    "MeasureRopes", "SetupRopes", "ManageRopes", "InRopes", "TouchingRopes",
    "NearestRopes", "RopeSegment", "SetupCage", "ReorderCage", "ManageCage",
    "ShakeCage", "RiskCageFall", "CageDivide", "FindCageGap", "ChangeCageDoors",
    "LoadItems", "SetupItems", "ItemCycle", "MountItem", "DropItem", "StackItem",
    "TopOfStack", "BaseOfStack", "ResetItemStings", "ShakePlatform", "BreakItem",
    "RockItem", "ItemInteraction", "LoadWeapons", "LoadWeapon", "SetupWeapons",
    "WeaponCycle", "NearestWeapon", "AcquireWeapon", "BindWeapon", "DropViable",
    "DropWeapon", "RockWeapon", "WeaponImpact", "WeaponInteraction",
    "GetNoArena", "GetArenaType", "GetArenaCompany", "GetNoNameplate",
}

PHYSICS = {
    "MeasureBlocks", "InsideBlock", "EnforceBlocks", "WorldBlocks", "PlatformBlocks",
    "InsideRing", "BetweenRings", "RingCentre", "InsideBarriers", "FixLocation",
    "ApronBlocks", "ConfineToRing", "ApronViable", "MeasureItem", "RotateItemPoints",
    "InsideItem", "NearestItem", "NearestItemSide", "ScalingItem", "ItemBlocks",
    "ExtraItemBlocks", "FindSmashes", "WeaponBlocks", "BlockViable", "PlayerBlocks",
    "Advance", "EntryBlock", "ExitBlock", "FindImpacts", "ImpactChecks",
    "FindGroundImpacts", "LyingContact", "LyingOrientation", "CheckLanding",
    "ClearLanding", "RedirectFlight", "FlightPhysics", "FindFlyingImpacts",
}

ANIM = {
    "CageClimbingAnims", "TrainingAnims", "UpdateTrainingSpeed", "LoadPlayers",
    "LoadPlayer", "SetupPlayers", "SetupPlayer", "PlayerCycle", "PointHead",
    "Counterpart", "RemovePlayer", "LoadAnimations", "TranslateAnimFileID",
    "LoadTauntData", "ManageAnimations", "ChangeAnim", "TranslateTransition",
    "TurnViable", "TauntViable", "TriggerTaunt", "ApplyTauntToLimb", "GetTaunt",
    "CorrectPosture", "GetWalk", "ChangeMeetingPosture", "ChangeSittingPosture",
    "ClimbingAnims", "ShadowTransition", "FindCornerClimbing", "FindCornerDismounts",
    "DismountToRightApron", "DismountToLeftApron", "FindRollOuts", "CreateSpace",
    "KnockOffPlatform", "FallAnims", "LandingAnims", "LyingStates", "CollapseViable",
    "TriggerFall", "SellBackFall", "SellFrontFall", "SellBackLanding", "ChangePose",
    "SellViable", "SellPain", "RemoveSelling", "GetUp", "TriggerGroundTaunt",
    "FindFallOuts",
}


def target_expr(name: str) -> str | None:
    if name in ARENA:
        return f"this._context.arena.{name}"
    if name in PHYSICS:
        return f"this._context.physics.{name}"
    if name in ANIM:
        return f"this._context.anim.{name}"
    return None


def extract_param_names(params_str: str) -> list[str]:
    if not params_str.strip():
        return []
    names = []
    for part in params_str.split(","):
        p = part.strip()
        if not p:
            continue
        p = p.split("=")[0].strip().split(":")[0].strip()
        if p.startswith("..."):
            p = p[3:].strip()
        names.append(p)
    return names


def main() -> int:
    lines = MAIN_AS.read_text(encoding="utf-8").splitlines()
    orig_loc = len(lines)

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
                    f_depth = depth + stripped.count("{") - stripped.count("}")
                    j = i + 1
                    if "{" not in stripped:
                        s2 = re.sub(r'"(?:\\.|[^"\\])*"', '""', lines[j])
                        f_depth += s2.count("{") - s2.count("}")
                        j += 1
                    while j < len(lines) and f_depth > 2:
                        s2 = re.sub(r'"(?:\\.|[^"\\])*"', '""', lines[j])
                        f_depth += s2.count("{") - s2.count("}")
                        j += 1

                    arg_list = ", ".join(extract_param_names(params_str))
                    call = f"{tgt}({arg_list});"
                    body_line = f"         return {call}" if ret_type.strip() != "void" else f"         {call}"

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
    print(f"Replaced {len(replaced)}/146 Batch 3 methods in MainTimeline.as: {orig_loc:,} -> {new_loc:,} LOC (-{orig_loc - new_loc:,} LOC)")
    expected_all = ARENA | PHYSICS | ANIM
    missing = sorted(expected_all - replaced)
    if missing:
        print(f"WARNING: missing methods: {missing}")
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
