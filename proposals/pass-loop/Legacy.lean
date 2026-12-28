import ModelV2

/- Compatibility only. The current model does not import this module.
   Compare the old deadline and signed presentations at a single leaf.
   The new ordering of distinct leaves is intentionally different. -/
namespace PassLoop

variable {α : Type} (g : α → Node α)

-- N plies of unrestricted defense followed by the free-only attractor.
def window : Nat → Region α
  | 0 => attr g false
  | n+1 => pre g true (window n)

theorem decreasing (n : Nat) : Sub (window g (n+1)) (window g n) := by
  induction n with
  | zero =>
    have h := restrict g (attr g false)
    rw [attr_fixed] at h
    exact h
  | succ n ih => exact mono g true ih

def safe (x : α) : Prop := ∀ n, window g n x

theorem stabilized (xs : List α) (covers : ∀ x, x ∈ xs) (n : Nat)
    (hn : size xs (attr g false) ≤ n) : window g n = safe g := by
  have eq := stable xs covers (window g) (decreasing g)
    (fun _ h => congrArg (pre g true) h) n hn
  funext x
  refine propext ⟨fun hx m => ?_, fun h => h n⟩
  have sub : Sub (window g n) (window g m) := by
    induction m with
    | zero =>
      clear hx eq hn
      induction n with
      | zero => exact fun _ => id
      | succ n ih => exact fun y h => ih y (decreasing g n y h)
    | succ m ih => exact fun y h => mono g true ih y (eq ▸ h : window g (n+1) y)
  exact sub x hx

theorem safe_fixed (xs : List α) (covers : ∀ x, x ∈ xs) :
    pre g true (safe g) = safe g := by
  let n := size xs (attr g false)
  have eq := stabilized g xs covers n (Nat.le_refl _)
  rw [← eq]
  exact stable xs covers (window g) (decreasing g)
    (fun _ h => congrArg (pre g true) h) n (Nat.le_refl _) |>.symm

theorem greatest {p : Region α} (inside : Sub p (attr g false))
    (closed : Sub p (pre g true p)) : Sub p (safe g) := by
  intro x hx n
  induction n generalizing x with
  | zero => exact inside x hx
  | succ n ih => exact mono g true ih x (closed x hx)

theorem unlimited_subset : Sub (attr g true) (safe g) := by
  apply greatest
  · intro x hx
    have h := restrict g (attr g false)
    rw [attr_fixed] at h
    exact hx _ h
  · rw [attr_fixed]
    exact fun _ => id

-- The finite branch of the mixing rule. Twice rho is integral.
theorem mix_bounds (va vd : Int) (pass : va ≤ vd) (ko : 0 ≤ vd) :
    vd ≤ max 0 va + vd ∧ max 0 va + vd ≤ 2 * vd := by
  omega

-- Per-start delay is unchanged by any deadline promotion.
theorem delay_invariant {v w : Int} (h : v = w ∨ (v = -1 ∧ w = 0)) :
    max 0 v = max 0 w := by
  omega

-- Waiting can separate the two quantifier orders even with compulsory
-- availability of a free pass from every nonterminal node.
namespace Example

inductive State where
  | waitA | waitD | fightD | killA | dead | alive
open State

def arena : State → Node State
  | waitA => .attack (fun y => y = waitD ∨ y = fightD)
  | waitD => .defend (· = waitA) (fun _ => False)
  | fightD => .defend (· = killA) (· = alive)
  | killA => .attack (fun y => y = fightD ∨ y = dead)
  | dead => .dead
  | alive => .alive

theorem strict_gap : safe arena waitA ∧ ¬attr arena true waitA := by
  let waiting := fun y => y = waitA ∨ y = waitD
  have inside : Sub waiting (attr arena false) := by
    intro x hx p hp
    have hd : p dead := hp dead (by trivial)
    have hk : p killA := hp killA ⟨dead, Or.inr rfl, hd⟩
    have hf : p fightD := hp fightD (by simpa [pre, arena] using hk)
    have ha : p waitA := hp waitA ⟨fightD, Or.inr rfl, hf⟩
    rcases hx with rfl | rfl
    · exact ha
    · exact hp waitD (by simpa [pre, arena] using ha)
  have closed : Sub waiting (pre arena true waiting) := by
    intro x hx
    rcases hx with rfl | rfl
    · exact ⟨waitD, Or.inl rfl, Or.inr rfl⟩
    · simp [pre, arena, waiting]
  refine ⟨greatest arena inside closed waitA (.inl rfl), fun h => ?_⟩
  let won := fun y => y = dead ∨ y = killA
  have invariant : Sub (pre arena true won) won := by
    intro x
    cases x <;> simp [pre, arena, won] <;> grind
  exact (by simpa [won] using h won invariant : False)

end Example
end PassLoop

namespace PassLoop.Delta

variable {α : Type} (g : Game α) (e : Enumeration α) {a d : α}

-- The old deadline test and the new no-escape test agree pointwise.
include e
theorem status_equivalent (x : α) :
    (¬ escape g e x) ↔ safe (arena g false) x := by
  rw [no_escape]
  constructor
  · rintro ⟨p, hp, closed, hx⟩
    exact greatest _ (fun y hy => (delta_zero g e y).mp (hp y hy)) closed x hx
  · intro h
    refine ⟨safe (arena g false), fun y hy => (delta_zero g e y).mpr (hy 0), ?_, h⟩
    rw [safe_fixed _ e.xs e.covers]
    exact fun _ => id

abbrev secure := safe (arena g false)

-- Only the old comparison uses a signed rank, and only on C.
noncomputable def oldRank (x : α) : Int := by
  classical
  exact if secure g x then -1 else
    Int.ofNat (first (fun k => ∃ t, history g t k 0 x) (count e))

theorem projected {x : α} (h : capture g x) :
    max 0 (oldRank g e x) = Int.ofNat (delay g e x) := by
  classical
  by_cases hs : secure g x
  · have hz := (delay_zero g e h).mpr (hs 0)
    simp [oldRank, hs, hz]; decide
  have same : (fun k => ∃ t, history g t k 0 x) = (fun k => limit g k x) := by
    funext k
    simp only [remaining, Nat.sub_zero, budget_iff g e]
  simp [oldRank, hs, same, delay]

noncomputable def oldResult (a d : α) : Result := by
  classical
  exact if capture g d then
    if oldRank g e d < 0 then .dead else
      .ko (max 0 (oldRank g e a) + oldRank g e d).toNat
    else .alive

theorem equivalent (pair : Paired g a d) :
    adjudicate g e a d = oldResult g e a d := by
  classical
  rw [adjudicate_eq g e pair]
  have compat : (¬escape g e d) ↔ secure g d := status_equivalent g e d
  simp only [compat]
  by_cases hs : secure g d
  · have hc := finite_only g e 0 d (hs 0)
    simp [oldResult, oldRank, hs, hc]
  have nn : 0 ≤ oldRank g e d := by simp [oldRank, hs]
  by_cases h : capture g d
  · have hd := projected g e h
    rw [show max 0 (oldRank g e d) = oldRank g e d from by omega] at hd
    have ha := projected g e (pass_capture g e pair h)
    simp [oldResult, hs, h, ha, hd]
    rw [ite_eq_right (by omega)]
    congr 1
  · simp [oldResult, hs, h]


end PassLoop.Delta

namespace Golver.TsumegoSpec.V2
open PassLoop.Delta
variable {n : Nat} (adj : Fin n → Fin n → Prop) (region : PointSet (Fin n))

theorem board_equivalent {c : Config (Fin n)} (ongoing : boardEnd adj region c = none) :
    PassLoop.Delta.adjudicate (game adj region) (enumeration n) (starts c).1 (starts c).2 =
    oldResult (game adj region) (enumeration n) (starts c).1 (starts c).2 :=
  equivalent _ _ (paired adj region ongoing)

theorem same_outcome (s : State (Fin n)) :
    outcome adj region s =
    inspectWith adj region (oldResult (game adj region) (enumeration n)) s := by
  unfold outcome inspectWith
  cases h : boardEnd adj region s.config with
  | some => rfl
  | none => rw [board_equivalent adj region h]

end Golver.TsumegoSpec.V2
