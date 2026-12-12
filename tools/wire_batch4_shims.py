#!/usr/bin/env python3
"""Deterministically replaces all 138 Batch 4 method bodies in MainTimeline.as with 1-line SOLID shims."""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MAIN_AS = ROOT / "src" / "Game_fla" / "MainTimeline.as"

FRONT_GRAPPLE = {
    "FrontMoves", "FrontMovesA", "FrontMovesB", "FrontMovesC", "FrontMovesD",
    "FrontMovesE", "FrontMovesF", "InstantMoves", "TriggerMoves", "ExecuteMove",
    "SyncMove", "CentreSync", "DirectMove", "MoveTravel", "SizeDifference",
    "RiskStruggle", "RiskReversal", "RiskCounter", "BreakMove", "BreakEffects",
    "ThrowOut", "MoveImpact", "MoveAttack", "PrematureFinisher",
    "RiskPutLowCounters", "RiskDipLowCounters", "RiskBellyCounters",
    "RiskLeapCounters", "RiskGoOverheadCounters", "RiskPutOverheadCounters",
    "RiskHighHugCounters", "TeamMoves", "TeamSync", "GetTeamMove",
}

BACK_GROUND_MMA = {
    "BackMoves", "TriggerBackMoves", "RiskCountersToRear", "RiskCountersFromRear",
    "GroundMoves", "TriggerGroundMoves", "CornerMoves", "CornerSync",
    "RiskCornerLiftCounters", "RiskCornerKnockDown", "MMAMoves", "MMAMove",
    "MMAStrikeHold", "PinViable", "SeamlessHold", "HoldEffects", "ReleaseHold",
    "ReleaseHoldEffects", "ApplyMovePin", "ReleasePin", "NearestPinSide",
    "SyncPin", "NearestGrapplePoint", "DirectHold", "HoldPoint",
    "FindHoldExits", "GetHoldInput", "FindHoldStrikes", "AnimateHoldStrikes",
    "TransitionEffects",
}

STRIKES = {
    "MonitorStatus", "Facing", "RiskHeadDamage", "RiskInjury", "AttackAnims",
    "AttackViable", "GrabViable", "MidAttack", "AimLevel", "SelectAttack",
    "GetAttackRange", "GetAttackSpeed", "CockAttack", "HitReaction",
    "GetSellSequence", "DoubleImpact", "RiskParry", "TriggerAttackMoves",
    "GetDT", "AddDT", "CrushAnims", "RisingImmunity", "GroundReaction",
    "AttackFall", "SellSentonLanding", "FlyingAnims", "FlyViable",
    "PerchedMovement", "ResetStings", "RideVictim",
}

PROMOS = {
    "AssignPromo", "PromoUsed", "CareerPromos", "LoadSpeechBubble", "ManagePromos",
    "DisplayPromo", "TriggerPromo", "CastActors", "FindActor", "MakeSpeech",
    "GetNewPromoGesture", "SwitchAllegiance", "RiskTurn", "FindStrength",
    "FindContractStrength", "TutorialTriggers", "TutorialPromos", "TrainingScripts",
    "TrainingEffects", "TrainingSideEffects", "SpontaneousPromos", "PostMatchAngles",
    "ShowPromos",
}

MEETINGS = {
    "FindMeetings", "FindOfficeMeetings", "FindWrestlerMeetings", "FindMatchMeetings",
    "PrepareTopic", "PrepareMeeting", "MeetingScripts", "NextStage", "ChangeAttitude",
    "FindBoardMeetings", "FindStaffMeetings", "FindBookedMatchMeetings",
    "PrepareBookingTopic", "BookingMeetingScripts", "RecruitmentMeetings",
    "GetManagerVerdict", "GetPartnerVerdict", "GetManagerCut", "BookStable",
    "ArrangeMatchScripts", "GetMatchVerdict",
}


def target_expr(name: str) -> str | None:
    if name in FRONT_GRAPPLE:
        return f"this._context.frontGrapple.{name}"
    if name in BACK_GROUND_MMA:
        return f"this._context.backGroundMma.{name}"
    if name in STRIKES:
        return f"this._context.strikes.{name}"
    if name in PROMOS:
        return f"this._context.promos.{name}"
    if name in MEETINGS:
        return f"this._context.meetings.{name}"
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
    print(f"Replaced {len(replaced)}/138 Batch 4 methods in MainTimeline.as: {orig_loc:,} -> {new_loc:,} LOC (-{orig_loc - new_loc:,} LOC)")
    expected_all = FRONT_GRAPPLE | BACK_GROUND_MMA | STRIKES | PROMOS | MEETINGS
    missing = sorted(expected_all - replaced)
    if missing:
        print(f"WARNING: missing methods: {missing}")
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
