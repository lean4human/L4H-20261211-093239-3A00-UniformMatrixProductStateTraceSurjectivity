import Mathlib

def wishpool_target_prop : Prop :=
  ∀ D d N : ℕ, 0 < D → 0 < d → 0 < N →
    let Word := Fin N → Fin d
    let Entry := Fin d × Fin D × Fin D
    let bound := fun (numVariables equations degree : ℕ) =>
      (2 * (equations + 1) * (degree + 1)) ^ ((2 : ℕ) ^ (numVariables + 2))
    let firstBound := bound (d * D * D) (d ^ N) N
    let FirstExponent := Entry → Fin (firstBound + 1)
    let FirstGrid := Entry → Fin (firstBound + N + 1)
    let Variable := Sum Word (Word × FirstExponent)
    let Equation := Sum Word FirstGrid
    let secondBound := bound (Fintype.card Variable) (Fintype.card Equation) 2
    let SecondExponent := Variable → Fin (secondBound + 1)
    let SecondGrid := Variable → Fin (secondBound + 3)
    let traceAt : FirstGrid → Word → ℚ := fun x w =>
      let matrices : Fin d → Matrix (Fin D) (Fin D) ℚ :=
        fun u i j => ((x (u, i, j)).val : ℚ)
      ((List.ofFn fun k : Fin N => matrices (w k)).prod).trace
    let polynomialAt : SecondGrid → Equation → ℚ := fun y eq =>
      match eq with
      | Sum.inl w =>
          ((y (Sum.inl (w ∘ finRotate N))).val : ℚ) - ((y (Sum.inl w)).val : ℚ)
      | Sum.inr x =>
          (Finset.univ.sum fun w : Word =>
            (Finset.univ.sum fun a : FirstExponent =>
              ((y (Sum.inr (w, a))).val : ℚ) *
                (Finset.univ.prod fun i : Entry => ((x i).val : ℚ) ^ (a i).val)) *
              (traceAt x w - ((y (Sum.inl w)).val : ℚ))) - 1
    (∃ c : Equation → SecondExponent → ℚ, ∀ y : SecondGrid,
      (Finset.univ.sum fun eq : Equation =>
        (Finset.univ.sum fun a : SecondExponent =>
          c eq a *
            (Finset.univ.prod fun v : Variable => ((y v).val : ℚ) ^ (a v).val)) *
          polynomialAt y eq) = 1) ↔
    (∀ t : Word → ℂ, (∀ w : Word, t (w ∘ finRotate N) = t w) →
      ∃ matrices : Fin d → Matrix (Fin D) (Fin D) ℂ,
        ∀ w : Word, ((List.ofFn fun k : Fin N => matrices (w k)).prod).trace = t w)
