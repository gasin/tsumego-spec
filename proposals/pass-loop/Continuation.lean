import Std

/- Finite reachability. Each use chooses which player pursues the goal. -/
namespace PassLoop

variable {α : Type}

inductive Node (α : Type) where
  | dead
  | alive
  | attack (free : α → Prop)
  | defend (free paid : α → Prop)

abbrev Region (α : Type) := α → Prop

def Sub (p q : Region α) : Prop := ∀ x, p x → q x

def pre (g : α → Node α) (allow : Bool) (p : Region α) (x : α) : Prop :=
  match g x with
  | .dead => True
  | .alive => False
  | .attack free => ∃ y, free y ∧ p y
  | .defend free paid => ∀ y, free y ∨ (allow = true ∧ paid y) → p y

variable (g : α → Node α)

theorem mono (b : Bool) {p q : Region α} (h : Sub p q) :
    Sub (pre g b p) (pre g b q) := by
  intro x
  unfold pre
  cases g x with
  | dead | alive => exact id
  | attack => exact fun ⟨y, e, hy⟩ => ⟨y, e, h y hy⟩
  | defend => exact fun hp y e => h y (hp y e)

theorem restrict (p : Region α) : Sub (pre g true p) (pre g false p) := by
  intro x
  unfold pre
  cases g x <;> simp <;> grind

-- Capture in a bounded number of steps. Round zero has no certificates.
def reach (b : Bool) : Nat → Region α
  | 0 => fun _ => False
  | n+1 => pre g b (reach b n)

-- The least region closed under backward capture proofs.
def attr (b : Bool) (x : α) : Prop := ∀ p, Sub (pre g b p) p → p x

theorem attr_fixed (b : Bool) : pre g b (attr g b) = attr g b := by
  have h : Sub (pre g b (attr g b)) (attr g b) := by
    intro x hx p hp
    exact hp x (mono g b (fun y hy => hy p hp) x hx)
  funext x
  exact propext ⟨h x, fun hx => hx _ (mono g b h)⟩

-- A descending chain on an enumerated arena can shrink only finitely often.
noncomputable def size (xs : List α) (p : Region α) : Nat := by
  classical
  exact (xs.filter (fun x => decide (p x))).length

private theorem measure (xs : List α) {p q : Region α} (h : Sub p q) :
    size xs p ≤ size xs q ∧
    (size xs p = size xs q → ∀ x ∈ xs, q x → p x) := by
  classical
  induction xs with
  | nil => simp [size]
  | cons y ys ih =>
    simp only [size, List.filter_cons, decide_eq_true_eq] at *
    have hy := h y
    by_cases hp : p y <;> by_cases hq : q y <;>
      simp [hp, hq] <;> grind

theorem stable (xs : List α) (covers : ∀ x, x ∈ xs)
    (s : Nat → Region α) (dec : ∀ n, Sub (s (n+1)) (s n))
    (persist : ∀ n, s n = s (n+1) → s (n+1) = s (n+2)) :
    ∀ n, size xs (s 0) ≤ n → s n = s (n+1) := by
  have bound : ∀ n, s n = s (n+1) ∨ size xs (s n) + n ≤ size xs (s 0) := by
    intro n
    induction n with
    | zero => exact .inr (by simp)
    | succ n ih =>
      rcases ih with eq | le
      · exact .inl (persist n eq)
      have m := measure xs (dec n)
      by_cases e : size xs (s (n+1)) = size xs (s n)
      · have eq : s n = s (n+1) :=
          funext fun x => propext ⟨m.2 e x (covers x), dec n x⟩
        exact .inl (persist n eq)
      exact .inr (by omega)
  intro n hn
  rcases bound n with eq | le
  · exact eq
  have m := measure xs (dec n)
  exact funext fun x => propext ⟨m.2 (by omega) x (covers x), dec n x⟩

theorem reach_attr (b : Bool) (xs : List α) (covers : ∀ x, x ∈ xs) :
    reach g b xs.length = attr g b := by
  have inc : ∀ n, Sub (reach g b n) (reach g b (n+1)) := by
    intro n
    induction n with
    | zero => exact fun _ h => False.elim h
    | succ n ih => exact mono g b ih
  let s := fun n x => ¬reach g b n x
  have equiv (n : Nat) : s n = s (n+1) ↔ reach g b n = reach g b (n+1) := by
    simp [s, funext_iff] <;> grind
  have eq := (equiv xs.length).mp (stable xs covers s
    (fun n x h hx => h (inc n x hx))
    (fun n h => (equiv (n+1)).mpr (congrArg (pre g b) ((equiv n).mp h)))
    xs.length (by unfold size; exact List.length_filter_le _ _))
  have sub : ∀ n, Sub (reach g b n) (attr g b) := by
    intro n
    induction n with
    | zero => exact fun _ h => False.elim h
    | succ n ih =>
      have h := mono g b ih
      rw [attr_fixed] at h
      exact h
  exact funext fun x => propext ⟨sub _ x, fun h => h _ (fun _ hx => eq.symm ▸
    (show reach g b (xs.length+1) _ from hx))⟩

-- Distances in a common integer unit. For a rational candidate, clear
-- denominators in the two endpoints and the candidate together.
theorem center (a d z : Int) (h : a ≤ d) :
    d - a ≤ 2 * (max (z - a).natAbs (d - z).natAbs : Nat) ∧
    (d - a = 2 * (max (z - a).natAbs (d - z).natAbs : Nat) ↔ 2 * z = a + d) := by
  omega

-- The two carpenter's-square pairs, with nonnegative integer weights.
-- a and d are weights on the attacker and defender starts respectively.
theorem carpenter_gap (a d : Nat) :
    (4 * d < 2 * a + 3 * d ↔ d < 2 * a) ∧
    (4 * d = 2 * a + 3 * d ↔ d = 2 * a) := by
  omega

-- With equal weights, only the charge for requiring a first payment
-- separates the two pairs. Both totals count three preceding passes.
theorem carpenter_fee (fee : Nat) :
    ((1 + fee) + (2 + fee)) = (0 + (3 + fee)) + fee := by
  omega

end PassLoop
