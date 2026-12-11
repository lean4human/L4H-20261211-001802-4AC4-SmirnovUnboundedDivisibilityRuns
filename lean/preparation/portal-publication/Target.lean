import Mathlib

/- The definitions and Fibonacci prefix-product proof come from
   D5.S1.Recurrence.SmirnovDivisibilityRuns.result
   at Trureturing revision 5f1bb01d92f79c036c93b564d2a7931573620ef4. -/

open scoped BigOperators

private def onesRecurrence (R : Type) (order : ℕ) [CommSemiring R] :
    LinearRecurrence R :=
  ⟨order, fun _ => 1⟩

-- Lean index i is paper index n = i + 1.
private def denominator (s : Fin 5 → ℤ) : ℕ → ℤ :=
  (onesRecurrence ℤ 2).mkSol ![s 0, s 1]

private def numerator (s : Fin 5 → ℤ) : ℕ → ℤ :=
  (onesRecurrence ℤ 3).mkSol ![s 2, s 3, s 4]

private def RunUpTo (s : Fin 5 → ℤ) (r : ℕ) : Prop :=
  ∀ i < r, denominator s i ≠ 0 ∧ denominator s i ∣ numerator s i

private noncomputable def runLength (s : Fin 5 → ℤ) : ℕ∞ :=
  ⨆ r : {r : ℕ // RunUpTo s r}, (r.val : ℕ∞)

private def seedBox (B : ℕ) : Finset (Fin 5 → ℤ) :=
  (Fintype.piFinset (fun _ : Fin 5 => Finset.Icc (-(B : ℤ)) B)).filter fun s =>
    (s 0 ≠ 0 ∨ s 1 ≠ 0) ∧ (s 2 ≠ 0 ∨ s 3 ≠ 0 ∨ s 4 ≠ 0)

private noncomputable def E (B : ℕ) : ℕ∞ :=
  (seedBox B).sup runLength

def wishpool_target_prop : Prop :=
  ∀ r : ℕ, ∃ B₀ : ℕ, 1 ≤ B₀ ∧
    ∀ B : ℕ, B₀ ≤ B → (r : ℕ∞) ≤ E B
