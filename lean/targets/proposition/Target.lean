import Mathlib

open scoped BigOperators Classical

/-- Every vertex is reachable from every other vertex along positive-rate arcs. -/
def PolettiniPinnedTreeSpan.Irreducible {N : ℕ} (r : Fin N → Fin N → ℝ) : Prop :=
  ∀ x y, Relation.ReflTransGen (fun a b => 0 < r a b) x y

/-- A parent map points each non-root vertex toward the root along a graph arc. -/
def PolettiniPinnedTreeSpan.IsRootedTree {N : ℕ}
    (r : Fin N → Fin N → ℝ) (x : Fin N) (p : Fin N → Fin N) : Prop :=
  p x = x ∧ (∀ v, v ≠ x → 0 < r v (p v)) ∧ ∀ v, ∃ k, p^[k] v = x

/-- The parent map uses the oriented arc `u → v` at a non-root vertex. -/
def PolettiniPinnedTreeSpan.Contains {N : ℕ}
    (x : Fin N) (p : Fin N → Fin N) (u v : Fin N) : Prop :=
  u ≠ x ∧ p u = v

/-- The pin is absent, used forward, or used backward. -/
def PolettiniPinnedTreeSpan.HasStatus {N : ℕ}
    (x : Fin N) (p : Fin N → Fin N) (e : Fin N × Fin N) : Option Bool → Prop
  | none => ¬ PolettiniPinnedTreeSpan.Contains x p e.1 e.2 ∧
      ¬ PolettiniPinnedTreeSpan.Contains x p e.2 e.1
  | some true => PolettiniPinnedTreeSpan.Contains x p e.1 e.2 ∧
      ¬ PolettiniPinnedTreeSpan.Contains x p e.2 e.1
  | some false => PolettiniPinnedTreeSpan.Contains x p e.2 e.1 ∧
      ¬ PolettiniPinnedTreeSpan.Contains x p e.1 e.2

/-- Each coordinate sums tree weights over all trees with its specified pin statuses. -/
noncomputable def PolettiniPinnedTreeSpan.tau {N n : ℕ}
    (r : Fin N → Fin N → ℝ) (pins : Fin n → Fin N × Fin N) (x : Fin N) :
    (Fin n → Option Bool) → ℝ :=
  fun s => ∑ p ∈ Finset.univ.filter (fun p : Fin N → Fin N =>
      PolettiniPinnedTreeSpan.IsRootedTree r x p ∧
        ∀ i, PolettiniPinnedTreeSpan.HasStatus x p (pins i) (s i)),
    ∏ v ∈ Finset.univ.erase x, r v (p v)

/-- Deletion sets the rates of both orientations of each pin to zero. -/
noncomputable def PolettiniPinnedTreeSpan.deletePins {N n : ℕ}
    (r : Fin N → Fin N → ℝ) (pins : Fin n → Fin N × Fin N) : Fin N → Fin N → ℝ :=
  fun a b => if ∃ i, (pins i = (a, b) ∨ pins i = (b, a)) then 0 else r a b

/-- The root-indexed vectors span a real space of dimension `n + 1`. -/
def wishpool_target_prop : Prop :=
  ∀ (N n : ℕ) (r : Fin N → Fin N → ℝ) (pins : Fin n → Fin N × Fin N),
    (∀ a b, 0 ≤ r a b) → PolettiniPinnedTreeSpan.Irreducible r →
    (∀ i, (pins i).1 ≠ (pins i).2 ∧ 0 < r (pins i).1 (pins i).2 ∧
      0 < r (pins i).2 (pins i).1) →
    Function.Injective (fun i => Sym2.mk (pins i)) →
    PolettiniPinnedTreeSpan.Irreducible (PolettiniPinnedTreeSpan.deletePins r pins) →
    Module.finrank ℝ (Submodule.span ℝ (Set.range (PolettiniPinnedTreeSpan.tau r pins))) = n + 1
