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

## Stage 2: Adaptive Learning AI & Adversarial Fake-Outs (Feints) [pending]
**Goal:** Make AI opponents genuinely smart — learning repeated player combos within a match and across Career rematches, plus mixing in grapple/strike fake-outs.
- [ ] **2.1** TDD + implement `wr3d.ai.ImmuneRepertoireService` (3-move n-gram ring buffer, top-16 affinity map per opponent, decay, novelty bonus).
- [ ] **2.2** Wire affinity multiplier into `FrontGrappleService.RiskReversal`/`RiskCounter` and `BackGroundMmaService`.
- [ ] **2.3** Add `TacticalAI` pre-commit feints (`animTim < 100` cancel via `ChangeAnim` to bait reversal mashing into counter-traps).
- [ ] **2.4** Persist top-K rival antibodies in `SaveManager` / `CareerService` with week-over-week decay.
- [ ] **2.5** Compile, test, deploy to Bottles, verify live.

---

## Stage 3: Real WWE Match Pacing ("Work vs. Shoot") + Live Crowd Control [pending]
**Goal:** Transform matches from 30-second finisher spam into dramatic 5-phase WWE storytelling, with live crowd-driven AI audibles.
- [ ] **3.1** TDD + implement `wr3d.match.MatchPsychologyService` (`pacingPhase` 0..4, `kayfabeIntegrity`, `shootHeat`, cold-finisher adrenaline kickout, "Sell" bonus).
- [ ] **3.2** Wire into `MatchService.ManageMatch()`, `TacticalAI.AttackSensible()`, and `FrontGrappleService` (sandbagging when backstage heat is high).
- [ ] **3.3** Implement **Live Crowd Control** (the single approved bonus idea): when `AudioEngine` / crowd state triggers `BoredChant`, `TacticalAI` detects it and immediately audibles a high-risk aerial/signature/comeback move to wake the crowd up.
- [ ] **3.4** Compile, test, deploy to Bottles, verify live.
