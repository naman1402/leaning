# Tutor Memory

This file is readable markdown but optimized for the tutor agent.
Use it as retrieval-first learner and repo state, not as another instruction
file.

## Progress Ledger

This is the canonical checkpoint section for the tutoring system.
When the tutor needs to know "where are we?", start here before inferring from
the rest of the repo.

Current unit:
- Unit 0: Proof Workflow

Current sub-unit / frontier:
- Session 1 in progress: `repay` and its postconditions in
  `Leaning/Basic.lean` (handed over 2026-12-01, not yet reviewed)

Last solid checkpoint:
- none yet for this learner; the repo was reset to an unsolved state on
  2026-12-01

Current live artifact:
- `Leaning/Basic.lean` (worked examples, then Sessions 1–5 for Units 0–1)

Exercise sheets already scaffolded (inherited, all unsolved):
- Units 0–1: `Leaning/Basic.lean`, Sessions 1–5
- Unit 2: `Leaning/Units/Unit2_SelectorKernels/Scratch.lean`, Sessions 6–10
- Unit 3: `Leaning/Units/Unit3_StrategicGamesAndMechanisms/Scratch.lean`,
  Sessions 11–13
- Unit 4: `Leaning/Units/Unit4_ArithmeticAndBounds/Scratch.lean`,
  Sessions 14–15
- Unit 5: `Leaning/Units/Unit5_KeyedLedgers/Scratch.lean`, Sessions 16–18

Current curated migration status:
- every `Core.lean` is an empty stub; nothing is curated yet

Explicitly not started as Lean artifacts yet:
- Unit 6: AMM Kernels and the SX Framework (constprod, outputbound, homogeneous, etc.)
- Unit 7: AMM Economic Properties (gain_direction, arbitrage_solve)
- Unit 8: LP Mechanics (deposit, redeem, supply conservation)
- Unit 9: Novel AMM Designs (fee-aware SX, new invariant curves)
- Unit 10: Verification Bridges / Integer Bridge (capstone)

Inherited sheets are a starting point, not a contract:
- they were written for and paced to the previous learner
- skip, compress, reorder, or replace sessions based on what the current
  learner demonstrates

Reference solutions (previous learner's solved Units 0–5):
- upstream repo `Suryansh-23/leaning`, also this fork's history at commit
  `7eb8492`
- read a solved file with
  `git show 7eb8492:Leaning/Basic.lean` (or the unit `Scratch.lean` path)
- tutor may use them for calibration; show them to the learner only after an
  attempt

Repo and remotes:
- `origin` = `naman1402/leaning` (the learner's fork; all pushes and PRs go here)
- `upstream` = `Suryansh-23/leaning` (read-only reference; never push or open
  PRs there; the push URL is deliberately disabled)

Reference material (`.context/` is gitignored and is NOT present in this
clone; re-fetch what is needed when Unit 6 approaches):
- `.context/lean4-amm/` — dpusceddu/lean4-amm (Pusceddu & Bartoletti, FMBC 2024)
  calibration target for Unit 6 SX definitions and property names
- `.context/papers/lean4-amm-pusceddu-bartoletti-2024.pdf` — FMBC 2024 paper
- `.context/papers/lean4-amm-fees-bartoletti-2025.pdf` — 2025 fees follow-on
- `.context/papers/stableswap-egorov-2019.pdf` — Curve stableswap whitepaper
- `.context/curve-contract/` — Curve Finance reference Vyper implementation
- `.context/papers/coq-dex-nielsen-2023.pdf` — Coq/ConCert DEX (CPP 2023)
- `.context/papers/tickmath-tranquilli-2024.pdf` — TLA+ tick math (2024)

Unit 9 capstone: stableswap (Curve v1) as a novel SX instance — first
proof-assistant formalization of stableswap anywhere

Unit 10 research findings:
- No existing proof assistant formalizes an integer AMM approximation bound
- Tranquilli & Gupta (arXiv 2512.06203) is the only published rounding-bound
  work for integer AMMs — uses TLA+, not a proof assistant
- Q64.96 / UQ112x112 fixed-point representations unformalized in any system
- Aeneas (arXiv 2206.07185) is the Rust → Lean 4 extraction pipeline; no DeFi
  application exists yet
- Key Mathlib surfaces: Int.floor_le, Nat.div_add_mod, le_floorDiv_iff_smul_le,
  omega, norm_cast — all in stable Mathlib4

## Last Checkpoint

Date:
- 2026-12-01

What was verified:
- all checks with Lean 4.30.0-rc2 and mathlib `v4.30.0-rc2`; no errors, only
  the intended `sorry` warnings
- `Leaning/Basic.lean`: 44 `sorry` warnings
- `Leaning/Units/Unit2_SelectorKernels/Scratch.lean`: 21
- `Leaning/Units/Unit3_StrategicGamesAndMechanisms/Scratch.lean`: 17
- `Leaning/Units/Unit4_ArithmeticAndBounds/Scratch.lean`: 12
- `Leaning/Units/Unit5_KeyedLedgers/Scratch.lean`: 27 (needs
  `lake build` first, because it imports the Unit 4 `Core.lean`)
- `~/.elan/bin/lake build` completes successfully

What was established:
- fork `naman1402/leaning` created from `Suryansh-23/leaning`
- every solved proof in Units 0–5 replaced with `sorry`; definition exercises
  returned to their scaffold placeholders
- `Core.lean` files for Units 0–4 reset to stubs;
  `Leaning/Appendix/BasicHistory.lean` (a solved snapshot) removed
- learner state in this file reset for a new learner

Next intended move:
- review the learner's Session 1 attempt; background questions (languages
  used, DeFi familiarity) were asked and are still unanswered

## Stable Profile

Current learner: Naman (GitHub `naman1402`). Profile is mostly unknown and
must be calibrated from behavior, not assumed.

Known so far:
- new to Lean; chose this repo as the way to learn it
- wants to learn through AI tutoring with exercises to solve, not by reading
  someone else's solutions
- did not write this curriculum; it was inherited from another learner

To find out in Session 1:
- programming background and comfort with functional style / pattern matching
- familiarity with DeFi and protocol concepts (collateral, AMMs, auctions)
- prior exposure to proofs or other proof assistants
- actual goal: Lean in general, or DeFi/AMM verification specifically
- preferred pace and hint density

## Current Frontier

- Active live file: `Leaning/Basic.lean`
- Covered so far by the current learner: nothing
- First exercises: Session 1 (`repay`, field postconditions, monotonicity,
  safety preservation, `repayAll` facts)
- The worked examples at the top of `Leaning/Basic.lean` introduce
  `structure`, `def`, record update, `rfl`, `simp [defs]`, `intro`/`exact`,
  `cases ... <;> decide`, recursive list definitions, and one `induction` proof

## Concept State

### Mastered Or Usable

- none demonstrated yet

### Usable But Shaky

- none observed yet

### Explicit Growth Goals

- to be set with the learner in Session 1
- inherited roadmap goals, pending confirmation: proof-state fluency, proof-shape
  diversity, protocol/mechanism/state-machine reasoning, and verification
  bridges toward real implementations

## Active Adaptation Policy

Inherited defaults from the previous learner. Treat them as starting
assumptions and revise them on evidence:

- Prefer open-ended problems over worked examples.
- Do not keep the learner trapped in one local problem class too long.
- Introduce new tools when they unlock the next unit, not just for coverage.
- Keep the book dynamic and tutor-like rather than rigid and worksheet-like.

Specific to the reset:

- The inherited Unit 0–1 sheet asks the learner to write definitions as well
  as proofs. If definition-writing stalls a true beginner, give the definition
  and keep the proofs open rather than stepping down the whole session.
- The AMM-focused roadmap was chosen for the previous learner's goals. Confirm
  it fits before investing in Units 6–10.

## Active Experiment

- none running for the current learner
- inherited hypothesis, not yet evaluated here: a mixed spiral progression
  with explicit protocol relevance and lightweight tool roundups outperforms a
  narrower "one proof pattern at a time" progression

## Logbook Policy

Use the logbook section below for compact, append-only session notes.

Each entry should try to capture:
- session intent
- what the tutor actually did
- what was validated or tested
- what the learner response/behavior signaled
- how the tutor should adapt
- the resulting checkpoint / next move

This is the durable conversation-to-progress bridge.

## Recent Observations

None yet for the current learner.

The previous learner's observations and full session logbook (2026-04-26 to
2026-05-03) are in `git show 7eb8492:MEMORY.md`. They are evidence about a
different person; use them only as background on how the sheets were designed
and paced.

## Session Logbook

### 2026-12-01 - Fork And Reset For A New Learner

Session intent:
- turn a clone of another learner's solved tutoring repo into a clean starting
  point for a new learner

Tutor actions:
- forked `Suryansh-23/leaning` to `naman1402/leaning`; repointed `origin` to
  the fork and kept the original as a push-disabled `upstream`
- replaced every solved theorem and lemma proof in `Leaning/Basic.lean` and
  the Unit 2–5 `Scratch.lean` files with `sorry`
- returned definition exercises to their original scaffold placeholders,
  taken from the scaffold commits where they exist
- for Sessions 1–5 in `Leaning/Basic.lean`, which predate the scaffold
  commits, blanked the function definitions and added a one-line spec comment
  to each so the exercise stays well-posed
- restated Session 2 exercise 4, which survived only as a commented-out
  attempt, as an existence theorem (`borrow_can_break_safety`)
- kept the pre-Session-1 block of `Leaning/Basic.lean` as worked examples
- reset `Core.lean` for Units 0–4 to stubs and removed the solved
  `BasicHistory.lean` snapshot
- reset this file and updated `README.md`, `AGENTS.md`, `docs/architecture.md`,
  and the Unit 0–1 READMEs

Validation / tests:
- every reset exercise sheet (`Leaning/Basic.lean` and the Unit 2–5
  `Scratch.lean` files) compiles with only `sorry` warnings
- `~/.elan/bin/lake build` completes successfully

Learner response / behavior:
- asked directly whether the repo can be used to learn Lean and how to start
- chose the fork-and-reset path and set the git rules: work only in the fork,
  never touch the original repo, use the original as the reference solutions

Tutor analysis:
- no evidence yet about level; Session 1 doubles as calibration
- the inherited sheets assume comfort with programming and DeFi vocabulary;
  check both early

Checkpoint result:
- clean unsolved state merged into the fork's `main` (PR #1, squash commit
  `73db5a2`); work continues directly on `main`
  `main` by pull request

Next move:
- Unit 0 Session 1 was handed over with a prerequisite roundup on 2026-12-01;
  wait for the learner's attempt, then review
