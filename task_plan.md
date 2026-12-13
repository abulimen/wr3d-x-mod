# WR3D X MOD — Next-Gen Gameplay & Realism Plan (WWE 2K27-Grade)

## Scope (User-Approved)
Build in **3 clean stages** using **TDD (Red-Green-Refactor)**, **Karpathy guidelines** (surgical changes, verifiable criteria), and **planning-with-files**.
- **Only bonus/child idea included**: **Live Crowd Control** (when the crowd chants "Boring!", AI hears it and immediately tries a high-risk move or comeback to wake the fans up).

---

## Stage 1: 6-Zone Body Damage, Injury Overhaul, & Visual HUD Indicators [complete — awaiting live Bottles verification]
**Goal:** Fix WR3D's broken single-bar / instant-cripple injury system so each limb has realistic, distinct consequences and clear visual HUD feedback.

### Sub-steps
- [x] **1.0** Build fast AS3 TDD runner (`tools/run_as3_tests.mjs`) so every feature starts with a failing test (RED) before writing production code (GREEN).
- [x] **1.1** Create `wr3d.combat.LimbDamageService` (TDD first: `tests/LimbDamageServiceTest.as` — 8/8 PASS).
- [x] **1.2** Wire `LimbDamageService` into `GameContext`, `MainTimeline`, `PhysicsService`, `StrikeAndAerialService` (`RiskInjury`), `InputService`, `AnimationService`, and `MatchService`.
- [x] **1.3** Build **Visual 6-Zone Body Damage HUD & Upgraded Health Bar** (`wr3d.ui.BodyDamageHud`).
- [x] **1.4** Compile with `mxmlc -strict=true`, run full TDD test suite (8/8 pass), deploy to Bottles. Ready for live user test before Stage 2.

---

## Stage 2: Adaptive Learning AI, Adversarial Feints, Limb-Targeting AI & "Legendary" Tier [complete]
**Goal:** Add a new highest difficulty tier (`optLevel == 6`: `"Legendary"` above `"Extremely Hard"`) that unlocks all new smart-AI behaviors without altering classic `0..5` difficulties.
- [x] **2.1** TDD + implement `wr3d.ai.ImmuneRepertoireService` (`tests/ImmuneRepertoireServiceTest.as` — 6/6 PASS, 19/19 total).
- [x] **2.2** Added `"Legendary"` (`optLevel == 6`) to `BootService.textLevel` and `ScreenService` Options browser (`0..6`), clamping legacy `intensity` formulas safely for `optLevel == 6`.
- [x] **2.3** Wired `ImmuneRepertoireService` into `GameContext`, `MainTimeline`, `FrontGrappleService` (`RiskReversal`), `PhysicsService`, `TacticalAI` (feints + limb-aware Heel/Feud targeting), and `MatchService` (`ResetMatch`).
- [x] **2.4** Ran full 19-test TDD suite, compiled with `mxmlc -strict=true`, deployed to Bottles.

---

## Stage 2.5: Full AI Intelligence Expansion, Ground-Release Physics & Smart Referees [complete]
**Goal:** Add all 6 AI upgrades across appropriate difficulty tiers + realistic ground-release/drag-to-pin physics + sprinting/corrupt referees.
- [x] **2.5.1** TDD + implemented `wr3d.ai.SmartAIService` (`tests/SmartAIServiceTest.as` — 8/8 PASS, 27/27 total).
- [x] **2.5.2** Wired into `GameContext`, `MainTimeline`, `TacticalAI`, `BackGroundMmaService` (ground-release stays down; stand-up release stuns + 3–5s collapse), `AnimationService` (delayed collapse tick), and `MatchService`.
- [x] **2.5.3** Ran full 27-test TDD suite, compiled with `mxmlc -strict=true`, deployed to Bottles.

## Stage 3: Real WWE Match Pacing ("Work vs. Shoot") + Live Crowd Control [complete]
**Goal:** Transform matches on `Legendary` (`optLevel >= 6`) from 30-second finisher spam into dramatic 5-phase WWE storytelling, with backstage-heat sandbagging/shooting and **Live Crowd Control** (AI hears "Boring!" chants and audibles a high-risk spot/comeback).
- [x] **3.1** TDD + implemented `wr3d.match.MatchPsychologyService` (`tests/MatchPsychologyServiceTest.as` — 5/5 PASS, 40/40 total).
- [x] **3.2** Wired into `GameContext`, `MainTimeline`, `MatchService` (`ResetMatch`, `ManageMatch`), `AudioEngine` (`sCrowd[11]` `BoredChant` -> `notifyCrowdBored()`), `BackGroundMmaService` (`ReleasePin` cold-finisher adrenaline kickout), `FrontGrappleService` (`RiskReversal` sandbag penalty), and `TacticalAI` (Live Crowd Control audible).
- [x] **3.3** Ran full 40-test TDD suite, compiled with `mxmlc -strict=true`, deployed to Bottles.
