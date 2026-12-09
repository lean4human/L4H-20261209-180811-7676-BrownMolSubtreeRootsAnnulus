import Mathlib

open scoped BigOperators

private def brownMol42ConnectedSubsets {V : Type*} (G : SimpleGraph V) :=
  {s : Finset V // (G.induce (↑s : Set V)).Connected}

private noncomputable instance brownMol42ConnectedSubsetsFintype
    {V : Type*} [Finite V] (G : SimpleGraph V) :
    Fintype (brownMol42ConnectedSubsets G) :=
  letI := Fintype.ofFinite V
  Fintype.ofFinite {s : Finset V // (G.induce (↑s : Set V)).Connected}

/-- The generating polynomial of the nonempty connected induced vertex sets. -/
noncomputable def brownMol42SubtreePolynomial {V : Type*} [Finite V]
    (G : SimpleGraph V) : Polynomial ℂ :=
  ∑ s : brownMol42ConnectedSubsets G, Polynomial.X ^ s.val.card

/-- Brown and Mol, arXiv:1810.08655v1, Conjecture 4.2 (p. 14). -/
def wishpool_target_prop : Prop :=
  ∀ {V : Type} [Fintype V] (G : SimpleGraph V), G.IsTree → 2 ≤ Fintype.card V →
    ∀ z : ℂ, (brownMol42SubtreePolynomial G).eval z = 0 →
      let m : ℝ := (Fintype.card V - 1 : ℕ)
      (1 / 2 : ℝ) ≤ ‖z + 1 / 2‖ ∧ ‖z + 1 / 2‖ ≤ 1 / 2 + m ^ (1 / m)
