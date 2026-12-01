/-!
Unit 2 scratch surface.

Session 6 starts the selector-kernel lane.

Work here first. Once this material is solved and reviewed, the stable pieces
can move into `Core.lean`.
-/

namespace Unit2.SelectorKernels

/-!
Think of a `Quote` as one candidate route/venue/result from a search process.

- `venue` is just an identifier for now.
- `output` is the score we want to maximize.
- `valid` says whether the candidate is feasible.

This unit's new proof shape is:

1. define a small executable selector,
2. state the contract that a selected candidate should satisfy,
3. prove local and then list-wide correctness facts about that selector.
-/
structure Quote where
  venue : Nat
  output : Nat
  valid : Bool
deriving Repr, DecidableEq

def isValidQuote (q : Quote) : Prop :=
  q.valid = true

/-!
`betterQuote a b` keeps the current candidate `a` unless the challenger `b`
is valid and has output at least as large as `a`.

This intentionally uses `Bool` in the executable selector, while
`isValidQuote` gives us a `Prop`-shaped contract for proofs.
-/
def betterQuote (a b : Quote) : Quote :=
  if b.valid && a.output <= b.output then b else a

def selectBestQuote : List Quote -> Quote -> Quote
  | [], fallback => fallback
  | q :: qs, fallback => selectBestQuote qs (betterQuote fallback q)

#eval betterQuote
  { venue := 0, output := 100, valid := true }
  { venue := 1, output := 120, valid := true }

#eval selectBestQuote
  [ { venue := 1, output := 120, valid := true }
  , { venue := 2, output := 150, valid := false }
  , { venue := 3, output := 130, valid := true }
  ]
  { venue := 0, output := 100, valid := true }

/-!
## Your Work

Start with these local selector facts. Do not prove global optimality yet.
The point of this session is to get comfortable proving contracts about one
selector step.
-/

theorem betterQuote_keeps_left_when_right_invalid (a b : Quote) :
  b.valid = false -> betterQuote a b = a := by
  sorry


theorem betterQuote_takes_right_when_valid_and_not_worse (a b : Quote) :
  b.valid = true -> a.output <= b.output -> betterQuote a b = b := by
  sorry

theorem betterQuote_valid_if_left_valid (a b : Quote) :
  isValidQuote a -> isValidQuote (betterQuote a b) := by
  sorry

/-!
## Next: lift the local selector fact to the whole list

You proved that one `betterQuote` step preserves validity when the current
candidate is valid. Now prove the same contract for the recursive selector.

This is the first real Unit 2 pattern:

- local step lemma: `betterQuote_valid_if_left_valid`
- recursive selector: `selectBestQuote`
- global contract: valid fallback means valid final selection

The intended shape is induction on `quotes`, with the fallback generalized
because the recursive call changes it.
-/

theorem selectBestQuote_valid_if_fallback_valid (quotes : List Quote) (fallback : Quote) :
  isValidQuote fallback -> isValidQuote (selectBestQuote quotes fallback) := by
  sorry

/-!
## Session 7: score monotonicity for selectors

The last theorem proved that selection preserves validity if the initial
fallback is valid. This batch adds the second half of the selector contract:
the selected quote should not be worse than the fallback.

Work in order. The first theorem is local, the second lifts it over the list,
and the third asks you to combine the validity and score contracts.
-/

theorem betterQuote_output_ge_left (a b : Quote) :
  a.output <= (betterQuote a b).output := by
  sorry


theorem selectBestQuote_output_ge_fallback (quotes : List Quote) (fallback : Quote) :
  fallback.output <= (selectBestQuote quotes fallback).output := by
  sorry


theorem selectBestQuote_valid_and_output_ge_fallback (quotes : List Quote) (fallback : Quote) :
  isValidQuote fallback ->
    isValidQuote (selectBestQuote quotes fallback) /\
      fallback.output <= (selectBestQuote quotes fallback).output := by
  sorry

/-!
## Session 8: provenance and candidate membership

You now have two selector guarantees:

- validity is preserved from a valid fallback
- output is not worse than the fallback

The next contract family is provenance: the selector should not invent a quote.
Its result should be either the original fallback or one of the input
candidates. This is a different proof shape from score monotonicity because it
uses list membership.

This batch is larger on purpose. First, write one small spec predicate yourself.
Then prove membership facts for the local selector, lift them through the
recursive selector, and combine validity, score, and provenance into one
high-level contract.
-/

-- Definition exercise: replace `False` with the intended membership spec.
-- The result should say that `q` is either the fallback or one of the candidates.
def isFromCandidates (_q _fallback : Quote) (_quotes : List Quote) : Prop :=
  False

theorem fallback_isFromCandidates (fallback : Quote) (quotes : List Quote) :
  isFromCandidates fallback fallback quotes := by
  sorry

theorem betterQuote_eq_left_or_right (a b : Quote) :
  betterQuote a b = a \/ betterQuote a b = b := by
  sorry


theorem betterQuote_mem_pair (a b : Quote) :
  betterQuote a b ∈ [a, b] := by
  sorry

theorem selectBestQuote_eq_fallback_or_mem (quotes : List Quote) (fallback : Quote) :
  selectBestQuote quotes fallback = fallback \/
    selectBestQuote quotes fallback ∈ quotes := by
  sorry


theorem selectBestQuote_mem_fallback_cons (quotes : List Quote) (fallback : Quote) :
  selectBestQuote quotes fallback ∈ fallback :: quotes := by
  sorry

theorem selectBestQuote_basic_contract (quotes : List Quote) (fallback : Quote) :
  isValidQuote fallback ->
    isValidQuote (selectBestQuote quotes fallback) /\
      fallback.output <= (selectBestQuote quotes fallback).output /\
        isFromCandidates (selectBestQuote quotes fallback) fallback quotes := by
  sorry

/-!
## Session 9: global optimality over valid candidates

The previous session proved provenance: `selectBestQuote` does not invent a
quote. This session adds the core selector guarantee: valid candidates should
not beat the selected quote on output.

First, write the local spec predicate. Then prove local dominance for one
`betterQuote` step, show that dominance survives later selector steps, and lift
the result over list membership.
-/

-- Definition exercise: replace `False` with the intended dominance spec.
-- It should mean: every valid `candidate` has output no greater than `selected`.
def dominatesValidCandidate (_selected _candidate : Quote) : Prop :=
  False

theorem betterQuote_dominates_right (a b : Quote) :
  dominatesValidCandidate (betterQuote a b) b := by
  sorry

theorem selectBestQuote_preserves_dominance (quotes : List Quote) (selected candidate : Quote) :
  dominatesValidCandidate selected candidate ->
    dominatesValidCandidate (selectBestQuote quotes selected) candidate := by
  sorry

theorem selectBestQuote_dominates_member (quotes : List Quote) (fallback candidate : Quote) :
  candidate ∈ quotes ->
    dominatesValidCandidate (selectBestQuote quotes fallback) candidate := by
  sorry

theorem selectBestQuote_dominates_fallback (quotes : List Quote) (fallback : Quote) :
  dominatesValidCandidate (selectBestQuote quotes fallback) fallback := by
  sorry

theorem selectBestQuote_optimal_for_allowed_candidates (quotes : List Quote) (fallback candidate : Quote) :
  candidate ∈ fallback :: quotes ->
    dominatesValidCandidate (selectBestQuote quotes fallback) candidate := by
  sorry


theorem selectBestQuote_full_contract (quotes : List Quote) (fallback : Quote) :
  isValidQuote fallback ->
    isValidQuote (selectBestQuote quotes fallback) /\
      isFromCandidates (selectBestQuote quotes fallback) fallback quotes /\
        ∀ candidate,
          candidate ∈ fallback :: quotes ->
            dominatesValidCandidate (selectBestQuote quotes fallback) candidate := by
  sorry

/-!
## Session 10: Unit 2 Closeout — Tie Behavior and All-Invalid Case

Two edge cases round out the selector's behavioral specification:

1. **Tie-breaking direction**: when both candidates are valid and have equal
   output, `betterQuote` is right-biased — the challenger (right argument) wins.

2. **All-invalid fallback**: when every candidate in the list is invalid,
   `selectBestQuote` returns the original fallback unchanged.

After the two theorems, a concrete order-sensitivity check shows what the
right-bias means for a real routing scenario.
-/

-- Exercise 1.
-- Prove the right-bias on ties.
-- When b is valid and the output values are equal, betterQuote picks b.
theorem betterQuote_tie_takes_right (a b : Quote) :
  b.valid = true -> a.output = b.output -> betterQuote a b = b := by
  sorry

-- Exercise 2.
-- Prove that when no candidate in the list is valid, the fallback is returned.
-- Hint: use induction generalizing fallback.
-- In the cons case, the hypothesis `∀ q ∈ h :: t, q.valid = false` can be
-- split into a head fact and a tail fact with `List.forall_mem_cons`.
theorem selectBestQuote_fallback_when_no_valid (quotes : List Quote) (fallback : Quote) :
  (∀ q ∈ quotes, q.valid = false) ->
    selectBestQuote quotes fallback = fallback := by
  sorry

/-!
### Order Sensitivity Check

`selectBestQuote` is right-biased: among valid candidates with equal output,
the later one in the list wins. This means the selector is NOT commutative —
routing result depends on the order venues are presented.

Verify concretely, then confirm formally.
-/

private def qA : Quote := { venue := 1, output := 100, valid := true }
private def qB : Quote := { venue := 2, output := 100, valid := true }
private def qFb : Quote := { venue := 0, output := 0, valid := true }

#eval selectBestQuote [qA, qB] qFb   -- expect qB (venue 2 wins, it's later)
#eval selectBestQuote [qB, qA] qFb   -- expect qA (venue 1 wins, it's later)

-- Exercise 3 (uses native_decide — no proof work needed, just run it).
-- Confirm the order-sensitivity result as a formal statement.
example : selectBestQuote [qA, qB] qFb ≠ selectBestQuote [qB, qA] qFb := by
  native_decide

end Unit2.SelectorKernels
