#!/usr/bin/env python3
"""Deterministically replaces all 139 Batch 2 method bodies in MainTimeline.as with 1-line SOLID shims."""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MAIN_AS = ROOT / "src" / "Game_fla" / "MainTimeline.as"

PERSISTENCE = {
    "LoadSystem", "SaveSystem", "LoadOptions", "SaveOptions", "LoadProgress", "SaveProgress",
    "SaveArena", "RestoreArena", "BackupArena", "SaveCard", "SaveCharts",
    "SaveDefaultChars", "LoadDefaultChars", "LoadedDefaultChars",
    "LoadDeviceChars", "SaveDeviceChars", "SaveDeviceChar",
    "SaveDefaultRosters", "LoadDefaultRosters", "LoadedDefaultRosters",
    "LoadDeviceRosters", "SaveDeviceRosters",
}

COSTUMES = {
    "LoadModelPaths", "LoadTextures", "CheckCostumeLimits", "ApplyTexture", "BrowsingCostumes",
    "SameTexture", "GetRace", "FindFlesh", "FindBareFeet", "RacialShade", "HairShade",
    "ChangeFilter", "OffsetSkinTones", "OffsetSkinTone", "ApplyFleshColour",
    "ApplyCostume", "ApplyLimb", "ApplyFace", "MouthOffset", "ApplyHair", "ApplyHeadwear",
    "BlackoutPortrait", "UpdateCostume", "UpdateLimb", "UpdateHairstyle", "UpdateHeadwear",
    "UpdateModelVisibility", "ToggleClothing", "GrimaceViable", "FacialExpressions",
}

CHARGEN = {
    "GenerateCharacter", "GenerateStats", "GenerateRelationships", "GenerateGimmick",
    "GenerateAttacks", "GenerateMoves", "CopyCharacter", "CopyMoves", "GenerateCostume",
    "GenerateHairStyle", "GenerateHairColour", "GenerateBeard", "GenerateFace",
    "GenerateHeadwear", "GenerateColour", "GenderCompatible", "MaskedFace", "WearReferee",
    "StripCostume", "CopyCostume", "CopyCostumes", "CopyLimb", "CopyColour", "ResetColour",
    "ConformToGender", "FindCostumeChanges", "GetMeetingCostume", "GetEntranceGearCount",
}

INPUT = {
    "DeactivateDevice", "ReactivateDevice", "TouchBegin", "TouchMove", "TouchRelease",
    "FindGestures", "MousePress", "MouseRelease", "KeyPress", "KeyRelease", "SetKeyStatus",
    "GetInput", "TranslateInput", "ControlNewPlayer", "DirPressed", "ActionPressed",
    "FindStruggle", "NearestPoint", "RequestAngle", "SwitchFocus",
    "ControllerActivated", "ControllerRemoved",
    "UpdateP1Gamepad", "UpdateP2Gamepad", "UpdateP3Gamepad", "UpdateP4Gamepad",
    "MapGamepad", "NavigateMenu", "FindNewOption", "ButtonPressed", "ButtonBrowse",
    "LoadControlDiagram", "LoadVirtualControls", "VirtualInput", "GamepadLogic",
    "AssignControls", "MapKeysToGamepad", "GamepadInput", "GetAnalog",
    "LoadKeyPrompts", "DisplayKeyPrompts",
}

RENDER = {
    "ChangeColour", "DrainColour", "SetQuality", "LoadCamera", "ManageCamera",
    "ClosestCamAngle", "CamViable", "TempFocus", "RenderScreen", "LoadLights",
    "ManageLighting", "RenderPlayer", "PostUpdateEffects",
    "LimbX", "LimbY", "LimbZ", "ScreenX", "ScreenY",
}


def target_expr(name: str) -> str | None:
    if name in PERSISTENCE:
        return f"this._context.persistence.{name}"
    if name in COSTUMES:
        return f"this._context.costumes.{name}"
    if name in CHARGEN:
        return f"this._context.charGen.{name}"
    if name in INPUT:
        return f"this._context.input.{name}"
    if name in RENDER:
        return f"this._context.render.{name}"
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
    print(f"Replaced {len(replaced)}/139 Batch 2 methods in MainTimeline.as: {orig_loc:,} -> {new_loc:,} LOC (-{orig_loc - new_loc:,} LOC)")
    expected_all = PERSISTENCE | COSTUMES | CHARGEN | INPUT | RENDER
    missing = sorted(expected_all - replaced)
    if missing:
        print(f"WARNING: missing methods: {missing}")
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
