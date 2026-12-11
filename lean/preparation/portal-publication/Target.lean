import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop := by
  classical
  let Config := fun N : ℕ =>
    {s : Fin N → Bool // ∀ i j : Fin N, i.val + 1 = j.val →
      ¬ (s i = true ∧ s j = true)}
  let particleCount : (N : ℕ) → Config N → ℕ := fun N s =>
    (Finset.univ.filter (fun j : Fin N => s.val j = true)).card
  let supercharge : (N : ℕ) → ℝ → Matrix (Config N) (Config N) ℂ :=
    fun N y r s =>
      ∑ j : Fin N,
        if s.val j = true ∧ r.val j = false ∧
            (∀ i : Fin N, i ≠ j → r.val i = s.val i) then
          Complex.ofReal (if (j.val + 1) % 3 = 0 then 1 else y) *
            (-1 : ℂ) ^ (Finset.univ.filter (fun i : Fin N =>
              i.val < j.val ∧ s.val i = true)).card
        else 0
  let hamiltonian : (N : ℕ) → ℝ → Matrix (Config N) (Config N) ℂ :=
    fun N y =>
      let q := supercharge N y
      q * Matrix.conjTranspose q + Matrix.conjTranspose q * q
  let firstDensity : (N : ℕ) → (Config N → ℂ) → ℝ := fun N ψ =>
    (∑ s : Config N,
      if ∃ j : Fin N, j.val = 0 ∧ s.val j = true then ‖ψ s‖ ^ 2 else 0) /
    (∑ s : Config N, ‖ψ s‖ ^ 2)
  let sites : ℕ → ℕ := fun m => 3 * (m + 1) - 1
  let StateFamily := (m : ℕ) → Config (sites m) → ℂ
  let isGroundFamily : ℝ → StateFamily → Prop := fun y ψ =>
    ∀ m : ℕ,
      ψ m ≠ 0 ∧
      (∀ s : Config (sites m), particleCount (sites m) s ≠ m + 1 → ψ m s = 0) ∧
      Matrix.mulVec (hamiltonian (sites m) y) (ψ m) = 0
  let weakLimit : ℝ → ℝ := fun t =>
    (1 + 12 * t ^ 2 + 24 * t ^ 4 - (1 + 8 * t ^ 2) * Real.sqrt (1 + 8 * t ^ 2)) /
      (32 * t ^ 2)
  let strongLimit : ℝ → ℝ := fun t =>
    (1 - 4 * t ^ 2 + 8 * t ^ 4 - 8 * t * (t ^ 2 - 1) * Real.sqrt (t ^ 2 - 1)) /
      (16 * t ^ 2)
  exact ∀ y : ℝ, 0 < |y| → |y| ≠ 1 →
    (∃ ψ : StateFamily, isGroundFamily y ψ) ∧
    ∀ ψ : StateFamily, isGroundFamily y ψ →
      Filter.Tendsto (fun m : ℕ => firstDensity (sites m) (ψ m))
        Filter.atTop (nhds (if |y| < 1 then weakLimit |y| else strongLimit |y|))
