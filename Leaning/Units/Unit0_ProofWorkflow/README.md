# Unit 0: Proof Workflow

Purpose:
- build Lean proof-state fluency
- use tiny models and guarded transitions
- establish the active tutoring style before larger protocol artifacts

Where the work happens:
- worked examples and Sessions 1–2 in `Leaning/Basic.lean`
  (`Position` / `safe` / `deposit` / `repay` / `borrowIfSafe`)

Current curated status:
- `Core.lean` is an empty stub; it is populated from `Basic.lean` when the
  unit is closed out

What this unit should teach:
- how to read goals and hypotheses in Infoview
- the difference between a definition, a proposition, and a proof term
- when simple `simp` is enough and when the proof shape matters

Typical theorem families:
- field-level postconditions
- operation preserves invariant
- guarded operation is safe under a check
