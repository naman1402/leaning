# Unit 1: Traces and Summaries

Purpose:
- move from local transitions to reducers and execution semantics
- prove append/compositionality and summary-vs-execution laws

Where the work happens:
- Sessions 3–5 in `Leaning/Basic.lean`
  (`Event`, `applyEvent`, `applyEvents`, borrow-free/repay-free traces, and
  trace summaries)

Current curated status:
- `Core.lean` is an empty stub; it is populated from `Basic.lean` when the
  unit is closed out

What this unit should teach:
- why reducers compose
- how restricted traces let stronger theorems hold
- how a simple summary function can match a more operational interpreter

Typical theorem families:
- append laws
- restricted-trace safety or monotonicity
- summary-vs-execution equalities
