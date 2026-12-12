import Mathlib

def wishpool_target_prop : Prop :=
  let isPermutation (p : List ℕ) : Prop :=
    p.Perm (List.range p.length)
  let occurs (q p : List ℕ) : Prop :=
    ∃ f : Fin q.length → Fin p.length,
      StrictMono f ∧
        ∀ i j : Fin q.length, q.get i < q.get j ↔ p.get (f i) < p.get (f j)
  let StackState := List ℕ × List ℕ × ℕ
  let step (r s : ℕ) (fromState toState : StackState) : Prop :=
    (∃ (x nextValue : ℕ) (unread above below : List ℕ),
      above.length < r ∧
        fromState = (x :: unread, above ++ below, nextValue) ∧
        toState = (unread, above ++ (x :: below), nextValue)) ∨
    (∃ (nextValue : ℕ) (unread above below : List ℕ),
      above.length < s ∧
        fromState = (unread, above ++ (nextValue :: below), nextValue) ∧
        toState = (unread, above ++ below, nextValue + 1))
  let sortable (r s : ℕ) (p : List ℕ) : Prop :=
    Relation.ReflTransGen (step r s) (p, [], 0) ([], [], p.length)
  ∀ r s : ℕ, 1 ≤ r → 1 ≤ s →
    Set.Finite {p : List ℕ | isPermutation p ∧ ¬ sortable r s p ∧
      ∀ q : List ℕ, isPermutation q → q.length < p.length →
        occurs q p → sortable r s q}
