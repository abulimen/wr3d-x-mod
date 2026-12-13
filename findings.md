# Findings & Codebase Ground Truth

## 1. Why Vanilla WR3D Injuries Feel Broken (Direct Evidence)
- **`src/wr3d/combat/StrikeAndAerialService.as:334-378` (`RiskInjury`)**:
  - Lines 352-353: `this._host.pHealth[cyc] /= 2; this._host.pHP[cyc] = 0;` — ANY injury instantly slashes total health in half AND zeroes `pHP` (forcing immediate collapse/knockdown).
  - Maps `bodyPart`: `3 -> pInjured 1..4` (Head/Neck/Shoulder), `2 -> pInjured 4..8` (Shoulder/Rib/Back/Groin), `1 -> pInjured 10` (Leg).
- **`src/wr3d/core/BootService.as:361`**:
  - `textInjury = ["Body", "Head", "Neck", "Neck", "Shoulder", "Rib", "Back", "Rib", "Groin", "Leg", "Leg"]` (indices `0..10`).
- **`src/wr3d/input/InputService.as:654`**:
  - `if (this._host.pDashState[cyc] <= -1000 && this._host.pDashTim[cyc] > 0 && this._host.pInjured[cyc] == 0)` — blocks dashing/running for **ALL** injuries, even Shoulder/Arm (`pInjured == 4`)!
- **`src/wr3d/anim/AnimationService.as:3275,3523,3578`**:
  - Line 3578: `... && this._host.pInjured[cyc] == 0` — blocks running for ALL injuries, not just legs!
  - Line 3275: `if (this._host.pInjured[cyc] != 0)` — forces hunched/crippled idle stance for ALL injuries.
  - Line 3523: `if (... || this._host.pInjured[cyc] != 0 ...)` — forces stumbling/slow movement for ALL injuries.
- **`src/wr3d/match/MatchService.as:7087-7145` (`UpdateHealthMeter`)**:
  - `meterClip.HealthMeter.scaleX = this._host.pShowHealth[cyc] / (this._host.optLength * 5000);`
  - Only shows a single flat green bar (or flashing solid red when `pInjured != 0`), with zero indication of *which* body part is hurt or how damaged individual limbs are.

## 2. Build & Test Toolchain
- **Compiler**: `/home/x/sdk/apache-flex-sdk/bin/mxmlc` (`-strict=true -swf-version=34 -default-frame-rate=15 -default-size 600 400 -use-direct-blit=true`).
- **Node.js**: `v24.12.0` available for fast local TDD execution of AS3 unit tests (`tools/run_as3_tests.mjs`).
- **Bottles deployment target**: `/home/x/.var/app/com.usebottles.bottles/data/bottles/bottles/WR3D/drive_c/Program Files (x86)/WR3D 2K25 BY LEAD(2)/WR3D 2K25 BY LEAD/Game.swf`.
