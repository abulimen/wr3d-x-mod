#!/usr/bin/env python3
"""Deterministically replaces all final 238 Batch 5 method bodies in MainTimeline.as with 1-line SOLID shims."""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MAIN_AS = ROOT / "src" / "Game_fla" / "MainTimeline.as"

AI = {"AI", "FocViable", "NearestOpponent", "AttackSensible", "AvoidDQ"}

MATCH = {
    "TagViable", "TagCorner", "TagPosition", "FindTags", "ResetMatch", "GetMatchRules",
    "CheckCast", "GenerateMatchSize", "ChangeMatchSize", "AddGimmick", "ConsistentRules",
    "GenerateExhibition", "DescribeMatch", "DescribeGimmick", "FindTitleInCast",
    "DescribeRules", "ManageEntrance", "ManageMatch", "PersonalScoreKeeping",
    "RefViable", "AutoRef", "RiskDQ", "LegalMan", "GetNewLegal", "FallsCount",
    "DeclareFall", "EndMatch", "CauseChaos", "DisplayLabels", "RestartMatch",
    "DisplayClock", "ReadCard", "DescribeSegment", "UpdateLoadingDescription",
    "ResetCard", "ResetSegment", "CountSegments", "InitialRatings",
    "MonitorEntertainment", "ToggleRatingsDisplay", "FindClose", "FindChemistry",
    "FindChaos", "GetMatchRating", "GetShowScore", "GetShowRating", "ApplyShowRating",
    "SimulateResult", "ResetCast", "FindCharacter", "FindInCast", "AddExtras",
    "AddIntruder", "IncludeHuman", "LoadHealthMeter", "UpdateHealthMeter",
    "DisplayMeters",
}

CAREER = {
    "GenerateCareer", "StartBookingCareer", "GetRealHour", "GetWeekDay", "GetRealDay",
    "GetRealWeek", "GetRealMonth", "GetRealYear", "CareerAge", "GetDate", "GetMonth",
    "GetWeek", "DescribeDate", "ResetSchedule", "ResetDate", "AdjustSchedule",
    "BookDate", "AssignMatch", "AssignGimmick", "AssignOpponent", "AssignPartner",
    "AssignReferee", "CastMatch", "TitleHolder", "DescribeTitle", "TitleMatch",
    "NextFreeDate", "LastResult", "MatchRecord", "OpponentHistory", "LastOpponent",
    "RemoveOpponent", "FindStreak", "BookInterpromotional", "RiskMatch",
    "UpdateTVListings", "RankTVShows", "FindBestChar", "ChangeWeight",
    "GenerateRosters", "MoveChar", "FindTopFed", "FindWorstFed", "UpdateFedProfile",
    "FedAverage", "CountRatio", "CountGender", "CountWages", "ResetRelationship",
    "FormTeam", "BecomeFriends", "BecomeEnemies", "ConsistentRelationships",
    "FindFriendship", "FindRivalry", "FindCorruption", "GimmickCompatible",
    "CareerMissions", "BookingMissions", "FindContractOffers", "ContractContext",
    "PrepareContract", "ContractScripts", "StatAverage", "PhysicalAverage",
    "CalculateWorth", "ContractFilter", "ClauseEntitled", "ClauseFilter",
    "GetContractVerdict", "PushLuck", "DealChanged", "GenerateContract",
    "FindContractMeetings", "BookingContractContext", "PrepareBookingContract",
    "BookingContractScripts", "SaleMeeting", "GetBookingContractVerdict",
    "AdvanceDate", "FindWeeklyNews", "FindMatchNews", "AddEvent", "UnreportEvent",
    "NewsCycle", "UpdateArticle", "ResetOldStats", "ResetNewStats",
    "CheckStatLimits", "ApplyInjury", "FindUnderdog", "FindSquash", "WinEffects",
    "TradeReactions", "CalculateFinances", "UpdateFinances",
}

SCREENS = {
    "LoadMenuBoxes", "MenuCycle", "BrowseOption", "PauseProcess", "TogglePauseMenu",
    "ChangeMenu", "CreateAlphabet", "GetListName", "FindAlphabetMatch",
    "ApplyListSelection", "LoadProfile", "UpdateProfile", "UpdateProfilePortrait",
    "DisplayContractVariable", "LoaderScreen", "TitleScreen", "OptionsScreen",
    "DisplayScreen", "PurchaseScreen", "CrossoverScreen", "CardSelectScreen",
    "CardScreen", "AddRow", "RosterSelectScreen", "SelectFed", "CharSelectScreen",
    "BindChampIcons", "SelectCharacter", "MatchSetupScreen", "ChangeTab",
    "UpdateTabs", "DrawMatchText", "SearchScreen", "UpdateSearchResults",
    "NewDateScreen", "NewsScreen", "CalendarScreen", "ReviewScreen", "FinanceScreen",
    "ChartsScreen", "GameScreen", "EditScreen", "TrainingScreen", "MeetingScreen",
    "ContractScreen", "ArrangeMatchScreen", "FramerScreen", "DelayScreen",
}

BOOT = {f"frame{i}" for i in range(1, 28)} | {
    "MaskLoading", "LoadingProgress", "ResourcesLoaded", "LoadXMLData", "onXMLLoadComplete",
}


def target_expr(name: str) -> str | None:
    if name in AI:
        return f"this._context.ai.{name}"
    if name in MATCH:
        return f"this._context.match.{name}"
    if name in CAREER:
        return f"this._context.career.{name}"
    if name in SCREENS:
        return f"this._context.screens.{name}"
    if name in BOOT:
        return f"this._context.boot.{name}"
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
    print(f"Replaced {len(replaced)}/238 Batch 5 methods in MainTimeline.as: {orig_loc:,} -> {new_loc:,} LOC (-{orig_loc - new_loc:,} LOC)")
    expected_all = AI | MATCH | CAREER | SCREENS | BOOT
    missing = sorted(expected_all - replaced)
    if missing:
        print(f"WARNING: missing methods: {missing}")
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
