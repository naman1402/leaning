/-!
# Units 0–1 live exercise sheet

This file is the working surface for Unit 0 (proof workflow) and Unit 1
(traces and summaries).

- The first block is a set of worked examples. Read them with the Infoview
  open; they are reference material, not exercises.
- Sessions 1–5 are exercises. Every `sorry` is yours to replace.
- Where a definition is the exercise, the comment above it states what it must
  do and the theorems after it pin down the exact behaviour.
-/

/-! ## Worked examples -/

structure Position where
  collateral : Nat
  debt : Nat

def health(p: Position): Int := p.collateral - p.debt

def safe(p: Position): Prop :=
  p.debt <= p.collateral

def deposit(p: Position) (amount: Nat): Position :=
  { p with collateral := p.collateral + amount }

#check Position
#check health
#check safe
#check deposit

#eval deposit { collateral := 120, debt := 60 } 30

theorem deposit_increases_collateral (p: Position) (amount: Nat) :
  (deposit p amount).collateral = p.collateral + amount := by
  rfl

theorem deposit_debt (p : Position) (amount : Nat) :
  (deposit p amount).debt = p.debt := by
  rfl

def repayAll (p : Position) : Position :=
  { p with debt := 0 }

theorem repayAll_safe (p : Position) : safe (repayAll p) := by
  simp [safe, repayAll]

theorem safe_means_debt_le_collateral (p: Position) :
  safe p -> p.debt <= p.collateral := by
  intro h
  exact h


inductive Side where
  | buy
  | sell

def feeBps (s : Side) : Nat :=
  match s with
  | .buy => 30
  | .sell => 20

#eval feeBps .buy
#eval feeBps .sell

theorem fee_positive (s: Side): feeBps s > 0 := by
  cases s <;> decide

def total_collateral: List Position -> Nat
  | [] => 0
  | p :: ps => p.collateral + total_collateral ps

#eval total_collateral
  [{ collateral := 10, debt := 3 }, { collateral := 7, debt := 2 }]

theorem total_collateral_append (xs ys : List Position) :
  total_collateral (xs ++ ys) = total_collateral xs + total_collateral ys := by induction xs with
  | nil =>  simp[total_collateral]
  | cons x xs ih => simp[total_collateral, ih, Nat.add_assoc]


/-! ## Session 1: repay -/

-- 1
-- Define: reduce the debt by `amount`, leaving collateral unchanged.
-- `Nat` subtraction truncates at zero, so over-repaying is harmless.
def repay (p: Position) (amount: Nat): Position := by
  sorry

-- 2
theorem repay_does_not_change_collateral (p: Position) (amount: Nat):
  (repay p amount).collateral = p.collateral := by
  sorry

theorem repay_debt (p: Position) (amount: Nat):
  (repay p amount).debt = p.debt - amount := by
  sorry

-- 3
theorem repay_monotonicity (p: Position) (amount: Nat):
  (repay p amount).debt <= p.debt := by
  sorry

-- 4
theorem repay_safe (p: Position) (amount: Nat):
  safe p -> safe (repay p amount) := by
  sorry

-- 5
theorem repayAll_debt (p : Position) :
  (repayAll p).debt = 0 := by
  sorry

theorem repayAll_collateral (p : Position) :
  (repayAll p).collateral = p.collateral := by
  sorry

theorem repayAll_idempotent (p : Position) :
  repayAll (repayAll p) = repayAll p := by
  sorry


/-! ## Session 2: borrow and guarded transitions -/

-- 1
-- Define: increase the debt by `amount`, leaving collateral unchanged.
def borrow (p : Position) (amount : Nat) : Position := by
  sorry

theorem borrow_does_not_change_collateral (p: Position) (amount: Nat):
  (borrow p amount).collateral = p.collateral := by
  sorry

-- 2
theorem borrow_increases_debt (p: Position) (amount: Nat):
  p.debt <= (borrow p amount).debt := by
  sorry

-- 3
theorem borrow_is_safe (p: Position) (amount: Nat):
  safe p /\ p.debt + amount <= p.collateral -> safe (borrow p amount) := by
  sorry

-- 4
-- Unguarded borrowing can break safety: exhibit a safe position and an amount
-- for which the position after `borrow` is no longer safe.
theorem borrow_can_break_safety :
  ∃ (p : Position) (amount : Nat), safe p /\ ¬ safe (borrow p amount) := by
  sorry

-- 5
-- Define: borrow only when the resulting debt is still covered by collateral;
-- otherwise return the position unchanged.
def borrowIfSafe (p: Position) (amount: Nat) : Position := by
  sorry

theorem borrowIfSafe_is_safe (p: Position) (amount: Nat):
  safe p -> safe (borrowIfSafe p amount) := by
  sorry


/-! ## Session 3: aggregates over lists of positions -/

-- 1
-- Define: the sum of debts over a list of positions.
def total_debt : List Position -> Nat := by
  sorry

theorem total_debt_empty_list_zero:
  total_debt [] = 0 := by
  sorry

theorem total_debt_recursive (p: Position) (ps: List Position):
  total_debt (p :: ps) = p.debt + total_debt ps := by
  sorry

-- 2
theorem total_debt_append (xs ys : List Position) :
  total_debt (xs ++ ys) = total_debt xs + total_debt ys := by
  sorry

-- 3
-- Define: a portfolio is safe when its total debt is covered by its total
-- collateral.
def portfolioSafe (ps : List Position) : Prop := by
  sorry

theorem portfolioSafe_nil : portfolioSafe [] := by
  sorry

-- 4
theorem portfolioSafe_of_two_safe
  (p1 p2 : Position) :
  safe p1 -> safe p2 -> portfolioSafe [p1, p2] := by
  sorry

-- 5
-- Define: deposit `amount` into every position of the list.
def depositAll (ps : List Position) (amount : Nat) : List Position := by
  sorry

theorem total_debt_depositAll (ps : List Position) (amount : Nat) :
  total_debt (depositAll ps amount) = total_debt ps := by
  sorry


/-! ## Session 4: events and traces -/

-- 1
inductive Event where
  | deposit : Nat -> Event
  | repay : Nat -> Event
  | borrow : Nat -> Event

#check Event.deposit

-- 2
-- Define: apply one event to a position using `deposit`, `repay`, `borrow`.
def applyEvent (p : Position): Event -> Position := by
  sorry

-- 3
-- Define: apply a list of events left to right, starting from `p`.
def applyEvents (p : Position) : List Event -> Position := by
  sorry

-- 4
theorem applying_no_event_changes_nothing (p: Position):
  applyEvents p [] = p := by
  sorry

theorem applying_singleton_event (p: Position) (e: Event):
  applyEvents p [e] = applyEvent p e := by
  sorry

theorem applyEvents_append (p : Position) (xs ys : List Event) :
  applyEvents p (xs ++ ys) = applyEvents (applyEvents p xs) ys := by
  sorry

-- 5
-- Define: an event is borrow-free when it is not a `borrow`.
def isBorrowFree : Event -> Prop := by
  sorry

-- Define: a trace is borrow-free when every event in it is borrow-free.
def areBorrowFree : List Event -> Prop := by
  sorry

-- 6
theorem deposit_safe (p : Position) (amount : Nat) :
  safe p -> safe (deposit p amount) := by
  sorry

theorem safe_and_no_borrows_remains_safe (p: Position) (trace: List Event):
  safe p -> areBorrowFree trace -> safe (applyEvents p trace) := by
  sorry

theorem borrow_free_trace_debt_le_start (p: Position) (trace: List Event):
  areBorrowFree trace -> p.debt >= ((applyEvents p) trace).debt := by
  sorry


/-! ## Session 5: trace summaries -/

-- 1
-- Define: the amount an event deposits (zero for non-deposit events).
def depositAmount : Event -> Nat := by
  sorry

-- Define: the total amount deposited across a trace.
def totalDeposits : List Event -> Nat := by
  sorry

-- 2
theorem totalDeposits_append (xs ys : List Event) :
  totalDeposits (xs ++ ys) = totalDeposits xs + totalDeposits ys := by
  sorry

-- 3
-- Define: an event is repay-free when it is not a `repay`.
def isRepayFree : Event -> Prop := by
  sorry

-- Define: a trace is repay-free when every event in it is repay-free.
def areRepayFree : List Event -> Prop := by
  sorry

-- 4
theorem repay_free_trace_collateral_eq_start_plus_totalDeposits
  (p : Position) (trace : List Event) :
  areRepayFree trace ->
  (applyEvents p trace).collateral = p.collateral + totalDeposits trace := by
  sorry

-- 5
-- Define: the amount an event borrows (zero for non-borrow events).
def borrowAmount : Event -> Nat := by
  sorry

-- Define: the total amount borrowed across a trace.
def totalBorrows : List Event -> Nat := by
  sorry

-- 6
-- Define: an executable (`Bool`) check that an event is a `borrow`.
def isBorrow (e: Event): Bool := by
  sorry

theorem trace_with_only_borrows (p: Position) (trace: List Event):
  trace.all isBorrow -> (applyEvents p trace).debt = p.debt + totalBorrows trace := by
  sorry
