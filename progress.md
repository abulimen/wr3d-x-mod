# Progress Log

## 2026-12-13 — Session Start (Post-Stabilization)
- Verified `Game.swf` compiled from `wr3d-as3-repo` runs cleanly in Bottles (title, Cast 3D models, Universe Editor, matches).
- User approved 3-stage roadmap:
  1. Stage 1: 6-Zone Body Damage, Injury Overhaul, & Visual HUD Indicators
  2. Stage 2: Adaptive Learning AI & Adversarial Fake-Outs
  3. Stage 3: Real WWE Match Pacing ("Work vs. Shoot") + Live Crowd Control (only approved bonus idea)
- Created `task_plan.md`, `findings.md`, and `progress.md`.
- Next: Build AS3 TDD test runner (`tools/run_as3_tests.mjs`) and write failing tests for `LimbDamageService` (Stage 1.0 & 1.1).

## Stage 1 Complete — 6-Zone Body Damage, Injury Overhaul & Visual HUD
- Built AS3 TDD runner (`tools/run_as3_tests.mjs`) and wrote 8 tests in `tests/LimbDamageServiceTest.as` (verified RED -> GREEN: 8/8 PASS).
- Implemented `wr3d.combat.ILimbDamageService`, `wr3d.combat.LimbDamageService`, and `wr3d.ui.BodyDamageHud`.
- Fixed vanilla WR3D bugs:
  - `RiskInjury()` no longer halves `pHealth` or forces `pHP = 0` knockdown on arm/torso injuries (proportional 14% health loss; knockdown only on Head/Leg injury).
  - `InputService.as:654` & `AnimationService.as:3275,3523,3578` now check `CanWrestlerRun(cyc)` / `HasLegInjury(cyc)` so arm injuries never block running or force leg limping.
  - `PhysicsService.as` scales strike power by arm integrity and routes impact damage to the matching body zone via `impactY`.
  - `MatchService.UpdateHealthMeter()` renders the 6-zone silhouette HUD + injured-limb callout (`L-ARM INJ`, `R-LEG INJ`, etc.) + dynamic Green→Yellow→Orange→Red health bar ramp.
- Compiled cleanly with `mxmlc -strict=true` and deployed `build/Game.swf` to Bottles.

## Stage 1.5 — Probabilistic Injury Risk, Gradual Limb Degradation & Targeted Submissions
- Updated `BodyDamageHud.as`: damaged (`0%`/`<15%`) zones show **solid red**; **flashing red** is reserved strictly for formally injured zones.
- Added 5 new TDD tests (`tests/LimbDamageServiceTest.as` -> 13/13 PASS):
  - Probabilistic injury scaling (`Green 1.0x -> Yellow 1.5x -> Orange 2.2x -> Red 3.2x`, never guaranteed at 0%, green can still suffer freak injury).
  - Gradual per-zone degradation: legs (run stumble chance + speed), back/torso (climb slip + lift failure), arms (strike power + breakout), head (stun duration + reversal sharpness).
  - Targeted submission damage & tap-out scaling (`BackGroundMmaService.HoldEffects`: 1.0x green -> 1.35x yellow -> 1.75x orange -> 2.25x red -> 3.0x formally injured).
- Compiled cleanly with `mxmlc -strict=true` and deployed to Bottles.

## Stage 2 Complete — "Legendary" Difficulty Tier, Adaptive Learning AI, Feints & Heel/Feud Limb Targeting
- Added new highest difficulty tier `optLevel == 6` (`"Legendary"`, right above `"Extremely Hard"`) in `BootService.textLevel` and `ScreenService` Options menu (`0..6`).
- Implemented `wr3d.ai.IImmuneRepertoireService` & `wr3d.ai.ImmuneRepertoireService` with 6 TDD tests (`19/19` total PASS):
  - Strictly gated to `optLevel >= 6` so classic difficulties `0..5` stay untouched.
  - Learns repeated player attack sequences (capped top-16 n-gram antibodies) to boost AI reversals (floored at `0.55x`), while rewarding fresh combos (`1.12x` novelty bonus).
  - Adversarial pre-commit feints in `TacticalAI.AI` cancel strike windups into grapples to punish premature reversal mashing.
  - Body-part-aware limb targeting inspects the player's 6-zone `LimbDamageService` state and hunts weakened, injured, or taped limbs — amplified for **Heels** (`+0.28`) and **Feud/Enemy rivals** (`+0.24`).
- Compiled cleanly with `mxmlc -strict=true` and deployed `build/Game.swf` to Bottles.

## Stage 2.5 Complete — SmartAIService (All 6 AI Upgrades), Ground-Release Physics & Smart Referees
- Implemented `wr3d.ai.ISmartAIService` & `wr3d.ai.SmartAIService` with 8 TDD tests (`27/27` total PASS):
  - Ground-Release Physics (ALL difficulties): releasing a downed/dragged opponent on the mat keeps them down (`pAnim = 50`, `pDT >= 40`) for immediate pins/submissions; standing them up and releasing leaves them groggy and schedules a 3–5s delayed collapse if weak (`<30%` HP) or leg-injured.
  - Referee Sprint-to-Pin vs. Corrupt Feud-Ref (ALL difficulties): impartial refs sprint (`pRun = 1`) to count pins; feuding refs deliberately walk slowly (`pRun = 0`).
  - Wrestling Style Personalities & Tag/Multi-Man pin-save sprints (`Average+` / `optLevel >= 2`).
  - Rope-Break drag-to-center, Count-out timing, Finisher setup & Anti-Special defense, Ref-aware DQ cheating & Ladder/Cage safety (`Hard+` / `optLevel >= 3`).
  - Stamina rest-hold breathers (`Very Hard+` / `optLevel >= 4`).
- Compiled cleanly with `mxmlc -strict=true` and deployed `build/Game.swf` to Bottles.

## Stage 2.6 — Ground-Grapple Release Fix, Legendary Agile Dodge, Active Mid-Air Counters & Ground Leg Takedown
- Fixed real ground-grapple release bug in `BackGroundMmaService.as:15012` (aborting a ground grapple no longer triggers `ExecuteMove(411/451)` stand-up; keeps downed opponent on the mat for immediate pin/submission).
- Added 3 new TDD tests (`30/30` total PASS):
  - Legendary agile side-step/dodge & counter vs running/flying attacks (`SmartAIService.getLegendaryDodgeChance` + `TacticalAI.as`).
  - Active Mid-Air Counters (`SmartAIService.evaluateMidAirCounter` + `PhysicsService.FindFlyingImpacts`): Big Attack (`contact=23`) and Grapple (`contact=22`) give `82%` mid-air counter chance vs flying grapples & flying attacks (grapple-catch blocked on dropkicks `1304, 1305`).
  - Ground-to-Standing Leg Takedown for both Player & AI on ALL difficulties (`InputService.TranslateInput` + `TacticalAI.as`).
- Compiled cleanly with `mxmlc -strict=true` and deployed to Bottles.

## Stage 2.7 — Height + Body-Build Weight & Momentum Physics
- Implemented `wr3d.physics.IWeightPhysicsService` & `wr3d.physics.WeightPhysicsService` with 5 TDD tests (`35/35` total PASS):
  - Combines BOTH height (`pScale`) and body build (`charBuild`) into `getWrestlerMass(cyc)`.
  - Fresh bigger/tougher opponents resist knockdowns from smaller attackers' big/running strikes (`PhysicsService.FindImpacts`), staying standing unless weakened.
  - Flying attacks (and especially flying dropkicks `1304, 1305`) have much higher knockdown odds (`PhysicsService.FindFlyingImpacts`).
  - Smaller wrestlers struggle to lift/carry bigger opponents unless they have high Strength (`FrontGrappleService.RiskReversal`).
  - Bigger (tall + heavy) wrestlers climb slower, botch springboards more often (`AnimationService.ClimbingAnims`), and deal massive bonus damage (`1.25x–1.55x`) when landing top-rope dives (`PhysicsService.FindFlyingImpacts`).
- Compiled cleanly with `mxmlc -strict=true` and deployed `build/Game.swf` to Bottles.

## Stage 3 Complete — WWE Match Pacing ("Work vs. Shoot") + Live Crowd Control
- Implemented `wr3d.match.IMatchPsychologyService` & `wr3d.match.MatchPsychologyService` with 5 TDD tests (`40/40` total PASS):
  - 5-phase match pacing arc (`OPENING -> HEAT -> HOPE_SPOT -> FALSE_FINISH -> CLIMAX`) ticked inside `MatchService.ManageMatch()`.
  - Cold early pins in `OPENING`/`HEAT` trigger automatic adrenaline kickouts (`BackGroundMmaService.ReleasePin`).
  - Backstage feuds seed `shootHeat`, causing rivals in Shoot mode to sandbag lifts (`FrontGrappleService.RiskReversal`).
  - **Live Crowd Control**: `AudioEngine` notifies `MatchPsychologyService` on `sCrowd[11]` (`BoredChant`), and `TacticalAI` immediately audibles a high-risk sprint/power spot to wake the fans up.
- Compiled cleanly with `mxmlc -strict=true` and deployed final `build/Game.swf` to Bottles.

## Stage 3.5 — Signature & Finisher Move Editor + Mode Criteria
- Implemented `wr3d.combat.ISignatureFinisherService` & `wr3d.combat.SignatureFinisherService` with 4 TDD tests (`44/44` total PASS):
  - Added new **Moves → `Signature & Finisher`** editor page (`screenPage == 158`) in `ScreenService.as` letting you choose `Grapple` or `Attack` for both Signature and Finisher + pick the move (persisted in `WR3D_SigFin` SharedObject).
  - Criteria: Signature Mode unlocks at `>= 750` Momentum (75%) and awards `+1` Finisher slot on hit (`1.35×` damage); Finisher Mode stores up to `3` Finishers (earned via Signature or `1000` Momentum) and deals `1.65×` damage on hit.
- Compiled cleanly with `mxmlc -strict=true` and deployed `build/Game.swf` to Bottles.

## Stage 4 Complete — WWE 2K Lifebar HUD, 3 Gameplay Polish Tweaks & Hybrid Procedural Ragdoll
- Implemented `wr3d.ui.Wwe2kHud` (dark beveled WWE 2K card, bold uppercase name, top-left red injury debuff squares, recoverable-damage trail + Green→Yellow→Orange→Red health bar, hexagonal Special/Signature badge, Momentum bar, 3 slanted yellow Finisher slots, and integrated 6-zone anatomical silhouette with live white-gold hit/submission highlighting).
- Implemented `wr3d.physics.IProceduralRagdollService` & `wr3d.physics.ProceduralRagdollService` (Option A: Hybrid Procedural Ragdoll — spring-damper recoil/bounce directly on Flare3D `Pivot3D` limbs).
- Applied all 3 gameplay polish tweaks:
  - Resisted running/big strikes on big/tough opponents now deliver a heavy stagger + knockback (`HitReaction(v, 18)` + pushback) instead of shrugging it off.
  - Crawling floor grapple input preserved in `InputService.TranslateInput` with full diving leg-takedown animation (`ChangeAnim(cyc, 1104)` + `SellFrontFall(focTgt)`).
  - Basic ground strikes no longer auto-flatten rising opponents with `>= 30%` health (flinch/stagger instead).
- Verified `47/47` TDD tests passing, zero `mxmlc -strict=true` errors, deployed to Bottles.
