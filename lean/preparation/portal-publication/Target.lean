import Mathlib.Combinatorics.Enumerative.Partition.Basic

/-- The intervals indexed by the parts have distinct positive representatives. -/
def WisemanA387118.ChoosableInitial (parts : List ℕ) : Prop :=
  ∃ f : Fin parts.length → ℕ,
    Function.Injective f ∧ ∀ i, 1 ≤ f i ∧ f i ≤ parts.get i

/-- In a reversed partition, each part is at least its one-based index. -/
def WisemanA387118.Superdiagonal (parts : List ℕ) : Prop :=
  ∀ i : Fin parts.length, (i : ℕ) + 1 ≤ parts.get i

open scoped Classical in
/-- A387118 counts the partitions whose initial intervals have no such representatives. -/
noncomputable def WisemanA387118.withoutChoosableInitial (n : ℕ) : ℕ :=
  ((Finset.univ : Finset (Nat.Partition n)).filter
    (fun p => ¬ WisemanA387118.ChoosableInitial (p.parts.sort (· ≥ ·)))).card

open scoped Classical in
/-- The number of reversed partitions that fail the superdiagonal condition. -/
noncomputable def WisemanA387118.nonSuperdiagonal (n : ℕ) : ℕ :=
  ((Finset.univ : Finset (Nat.Partition n)).filter
    (fun p => ¬ WisemanA387118.Superdiagonal (p.parts.sort (· ≤ ·)))).card

/-- Wiseman's count identity in the comments of OEIS A387118. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, WisemanA387118.withoutChoosableInitial n = WisemanA387118.nonSuperdiagonal n
