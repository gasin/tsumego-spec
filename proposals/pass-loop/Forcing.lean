import Delta

/- Pure strategies on auxiliary games. The player pursuing the goal
   controls attack nodes. Only the free edges of this arena are used.
   A terminal stutters so a pair of policies always defines a total run. -/
namespace PassLoop.Forcing
open Delta

variable {α : Type} (g : α → Node α)

def goal (x : α) := g x = .dead
def own (x : α) := ∃ f, g x = .attack f

def edge (x y : α) : Prop :=
  match g x with
  | .dead | .alive => y = x
  | .attack f | .defend f _ => f y

structure Branching : Prop where
  legal : ∀ x, ∃ y, edge g x y
  cover : ∀ x, ∃ xs : List α, ∀ y, edge g x y → y ∈ xs

-- The head is the current vertex. The tail stores the entire past,
-- most recent first. Either policy can distinguish separate visits.
abbrev History (α : Type) := α × List α
def push (h : History α) (y : α) : History α := (y, h.1 :: h.2)
abbrev Policy := (h : History α) → {y // edge g h.1 y}

noncomputable def advance (a d : Policy g) (h : History α) : History α := by
  classical
  exact push h (if own g h.1 then (a h).val else (d h).val)

noncomputable def run (a d : Policy g) (h : History α) : Nat → History α
  | 0 => h
  | n+1 => advance g a d (run a d h n)

def Wins (a : Policy g) (h : History α) : Prop :=
  ∀ d : Policy g, ∃ n, goal g (run g a d h n).1

def Forced (x : α) := ∃ a : Policy g, Wins g a (x, [])

-- Uniform bound for the same policy, even if it remembers every move.
def Tree (a : Policy g) : Nat → History α → Prop
  | 0, _ => False
  | n+1, h => goal g h.1 ∨ ∀ y, edge g h.1 y →
      (own g h.1 → y = (a h).val) → Tree a n (push h y)

theorem later_tree (a : Policy g) {t s : Nat} (le : t ≤ s) (h : History α) :
    Tree g a t h → Tree g a s h := by
  induction t generalizing s h with
  | zero => exact False.elim
  | succ t ih =>
    cases s with
    | zero => contradiction
    | succ s =>
      rw [Tree, Tree]
      exact Or.imp_right fun all y hy sel => ih (Nat.le_of_succ_le_succ le) _ (all y hy sel)

private theorem common (xs : List α) (p : α → Prop) (a : Policy g) (h : History α)
    (each : ∀ y ∈ xs, p y → ∃ t, Tree g a t (push h y)) :
    ∃ t, ∀ y ∈ xs, p y → Tree g a t (push h y) := by
  classical
  induction xs with
  | nil => exact ⟨0, by simp⟩
  | cons x xs ih =>
    obtain ⟨s,hs⟩ := ih (fun y hy => each y (by simp [hy]))
    by_cases hx : p x
    · obtain ⟨t,ht⟩ := each x (by simp) hx
      refine ⟨max t s, ?_⟩
      intro y hy hp
      rcases List.mem_cons.mp hy with rfl | hy
      · exact later_tree g a (Nat.le_max_left _ _) _ ht
      · exact later_tree g a (Nat.le_max_right _ _) _ (hs y hy hp)
    · exact ⟨s, by simpa [hx] using hs⟩

-- König's argument. If no depth suffices, choose an unbounded child
-- at each history. These choices give one opposing strategy avoiding
-- the goal forever, contradicting eventual success against every policy.
theorem uniform (b : Branching g) {a : Policy g} {h : History α} (win : Wins g a h) :
    ∃ t, Tree g a t h := by
  classical
  let bad := fun u => ¬∃ t, Tree g a t u
  have next (u : History α) : ∃ y : {y // edge g u.1 y},
      bad u → (own g u.1 → y.val = (a u).val) ∧ bad (push u y.val) := by
    by_cases hu : bad u
    · apply Classical.byContradiction; intro hn
      obtain ⟨xs,hxs⟩ := b.cover u.1
      let p := fun y => edge g u.1 y ∧ (own g u.1 → y = (a u).val)
      have each : ∀ y ∈ xs, p y → ∃ t, Tree g a t (push u y) := by
        intro y _ hy
        exact Classical.byContradiction fun no => hn ⟨⟨y,hy.1⟩, fun _ => ⟨hy.2,no⟩⟩
      obtain ⟨t,ht⟩ := common g xs p a u each
      exact hu ⟨t+1,.inr fun y e sel => ht y (hxs y e) ⟨e,sel⟩⟩
    · exact ⟨a u, fun H => (hu H).elim⟩
  let d : Policy g := fun u => (next u).choose
  have preserve (u) (hu : bad u) : bad (advance g a d u) := by
    have z : (own g u.1 → (d u).val = (a u).val) ∧ bad (push u (d u).val) :=
      (next u).choose_spec hu
    by_cases ho : own g u.1
    · simpa [advance, ho, z.1 ho] using z.2
    · simpa [advance, ho] using z.2
  apply Classical.byContradiction; intro hn
  have stays (i) : bad (run g a d h i) := by
    induction i with
    | zero => exact hn
    | succ i ih => exact preserve _ ih
  obtain ⟨i,hi⟩ := win d
  exact stays i ⟨1, .inl hi⟩

private theorem backward (x : α) (r : Region α) :
    pre g false r x ↔ goal g x ∨
      ((own g x → ∃ y, edge g x y ∧ r y) ∧
       (¬own g x → ∀ y, edge g x y → r y) ∧ g x ≠ .alive) := by
  unfold goal own edge pre
  cases g x <;> simp

theorem tree_reach (a : Policy g) (t : Nat) (h : History α) :
    Tree g a t h → reach g false t h.1 := by
  induction t generalizing h with
  | zero => exact False.elim
  | succ t ih =>
    rw [Tree, reach, backward]
    rintro (done | sub)
    · exact .inl done
    have pick (ho : own g h.1) : ∃ y, edge g h.1 y ∧ reach g false t y :=
      ⟨_, (a h).property, ih _ (sub _ (a h).property (fun _ => rfl))⟩
    have all (ho : ¬own g h.1) (y) (hy : edge g h.1 y) : reach g false t y :=
      ih _ (sub y hy (fun z => (ho z).elim))
    refine .inr ⟨pick,all,?_⟩
    intro alive
    have hn : ¬own g h.1 := by simp [own, alive]
    have hr := all hn h.1 (by simp [edge, alive])
    cases t with
    | zero => exact hr
    | succ t => simp [reach, pre, alive] at hr

-- Select a legal move using the remaining height of the proof.
theorem policy_of_reach (b : Branching g) {x t} (ht : reach g false t x) :
    Forced g x := by
  classical
  have pick (h : History α) : ∃ y : {y // edge g h.1 y},
      ∀ n, t = h.2.length + (n+1) → reach g false (n+1) h.1 →
        own g h.1 → reach g false n y.val := by
    by_cases yes : ∃ n, t = h.2.length + (n+1) ∧ reach g false (n+1) h.1 ∧ own g h.1
    · obtain ⟨n,hn,hr,ho⟩ := yes
      rw [reach, backward] at hr
      have notDone : ¬goal g h.1 := by obtain ⟨f,hf⟩ := ho; simp [goal,hf]
      obtain ⟨y,e,hy⟩ := (hr.resolve_left notDone).1 ho
      exact ⟨⟨y,e⟩, fun m hm _ _ => (show m = n by omega).symm ▸ hy⟩
    · obtain ⟨y,e⟩ := b.legal h.1
      exact ⟨⟨y,e⟩, fun n hn hr ho => (yes ⟨n,hn,hr,ho⟩).elim⟩
  let a : Policy g := fun h => (pick h).choose
  refine ⟨a, ?_⟩
  intro d
  let u := run g a d (x, [])
  have len (i) : (u i).2.length = i := by
    induction i with
    | zero => rfl
    | succ i ih => exact congrArg Nat.succ ih
  apply Classical.byContradiction; intro no
  have stays (i) (hi : i ≤ t) : reach g false (t-i) (u i).1 := by
    induction i with
    | zero => exact ht
    | succ i ih =>
      let n := t-(i+1)
      have prev := ih (by omega)
      rw [show t-i = n+1 by omega] at prev
      change reach g false n (advance g a d (u i)).1
      by_cases ho : own g (u i).1
      · simp only [advance, ho, ite_true, push]
        exact (pick (u i)).choose_spec n (by rw [len]; omega) prev ho
      · rw [reach, backward] at prev
        simp only [advance, ho, ite_false, push]
        exact (prev.resolve_left (fun h => no ⟨i,h⟩)).2.1 ho _ (d _).property
  have h := stays t (Nat.le_refl _)
  rw [Nat.sub_self] at h
  exact h

theorem forced_iff (b : Branching g) (x : α) :
    Forced g x ↔ ∃ t, reach g false t x := by
  constructor
  · rintro ⟨a,ha⟩
    obtain ⟨t,ht⟩ := uniform g b ha
    exact ⟨t, tree_reach g a t _ ht⟩
  · rintro ⟨_,h⟩
    exact policy_of_reach g b h

-- The finer arena can remember the move on every edge. Projecting
-- away this label must retain the goal, the player to move and the
-- set of successors. The same criterion applies to the inclusion of
-- a successor-closed subarena. No global surjectivity is needed.
section Projection
variable {β : Type} (f : β → Node β) (π : β → α)

structure Projection : Prop where
  target : ∀ x, goal f x ↔ goal g (π x)
  failed : ∀ x, f x = .alive ↔ g (π x) = .alive
  player : ∀ x, own f x ↔ own g (π x)
  forward : ∀ x y, edge f x y → edge g (π x) (π y)
  lift : ∀ x z, edge g (π x) z → ∃ y, edge f x y ∧ π y = z

theorem project_reach (p : Projection g f π) (t : Nat) (x : β) :
    reach f false t x ↔ reach g false t (π x) := by
  induction t generalizing x with
  | zero => rfl
  | succ t ih =>
    rw [reach, reach, backward, backward, p.target, p.player, Ne, p.failed]
    apply or_congr_right
    constructor
    · rintro ⟨someMove, allMoves, ongoing⟩
      refine ⟨fun h => ?_, fun h z e => ?_, ongoing⟩
      · obtain ⟨y,hy,r⟩ := someMove h
        exact ⟨π y,p.forward x y hy,(ih y).mp r⟩
      · obtain ⟨y,hy,rfl⟩ := p.lift x z e
        exact (ih y).mp (allMoves h y hy)
    · rintro ⟨someMove, allMoves, ongoing⟩
      refine ⟨fun h => ?_, fun h y e => ?_, ongoing⟩
      · obtain ⟨z,hz,r⟩ := someMove h
        obtain ⟨y,hy,rfl⟩ := p.lift x z hz
        exact ⟨y,hy,(ih y).mpr r⟩
      · exact (ih y).mpr (allMoves h (π y) (p.forward x y e))

theorem project_forced (p : Projection g f π) (bg : Branching g) (bf : Branching f) (x : β) :
    Forced f x ↔ Forced g (π x) := by
  rw [forced_iff _ bf, forced_iff _ bg]
  exact exists_congr fun t => project_reach g f π p t x

end Projection

variable (p : Game α) (e : Enumeration α)

-- Capture with zero or unrestricted A payments. The pass always supplies
-- a legal edge, even on a board with no legal placement.
include e in
theorem capture_iff (pay : Bool) (x : α) :
    Forced (arena p pay) x ↔ attr (arena p pay) false x := by
  have b : Branching (arena p pay) := by
    refine ⟨?_,fun _ => ⟨e.xs,fun y _ => e.covers y⟩⟩
    intro u
    unfold edge arena
    cases p u <;> simp
  rw [forced_iff _ b]
  exact ⟨fun ⟨t,h⟩ => reach_least _ t x h,
    fun h => ⟨_, (reach_attr _ false e.xs e.covers).symm ▸ h⟩⟩

-- Escape interchanges the roles. Here the pursuer is the defender.
theorem escape_iff (x : α) :
    Forced (exitArena p e) x ↔ escape p e x := by
  classical
  have b : Branching (exitArena p e) := by
    refine ⟨?_,fun _ => ⟨e.xs,fun y _ => e.covers y⟩⟩
    intro u
    unfold edge
    simp only [exitArena]
    by_cases h : delta p e u = some 0 <;> cases p u <;> simp [h]
  rw [forced_iff _ b]
  exact ⟨fun ⟨t,h⟩ => reach_least _ t x h,fun h => ⟨_, (escape_bound p e).symm ▸ h⟩⟩

-- Keep the actual count, without assuming a bound on passes. A first
-- payment above the threshold loses immediately. Otherwise the only
-- remaining objective is finite capture, with A still allowed to pay.
inductive Monitor (α : Type) where
  | before (spent : Nat) (x : α)
  | after (x : α)
  | failed
open Monitor

def paid (k spent : Nat) (x : α) : Monitor α :=
  if spent + 1 ≤ k then after x else failed

def image (f : α → Monitor α) (r : Region α) : Region (Monitor α) :=
  fun u => ∃ y, r y ∧ f y = u

def test (k : Nat) : Monitor α → Node (Monitor α)
  | failed => .alive
  | after x =>
    match arena p true x with
    | .dead => .dead
    | .alive => .alive
    | .attack f => .attack (image after f)
    | .defend f _ => .defend (image after f) (fun _ => False)
  | before s x =>
    match p x with
    | .dead => .dead
    | .alive => .alive
    | .attack y f r => .attack fun u =>
        u = before s y ∨ image (before s) f u ∨ image (paid k s) r u
    | .defend y f _ => .defend (fun u =>
        u = before (s+1) y ∨ image (before s) f u) (fun _ => False)

include e in
theorem finite_choices (k : Nat) : Branching (test p k) := by
  refine ⟨?_,?_⟩
  · intro u
    cases u with
    | failed => exact ⟨_,rfl⟩
    | after x =>
      unfold edge
      simp only [test, arena]
      cases p x <;> simp [image]
    | before s x =>
      unfold edge
      simp only [test]
      cases p x <;> simp
  · intro u
    have all := e.covers
    cases u with
    | failed => exact ⟨[failed], by simp [edge,test]⟩
    | after x =>
      refine ⟨e.xs.map after, ?_⟩
      unfold edge
      simp only [test, arena]
      cases p x <;> simp [image, all] <;> grind
    | before s x =>
      refine ⟨e.xs.map (before s) ++ e.xs.map (before (s+1)) ++ e.xs.map (paid k s), ?_⟩
      unfold edge
      simp only [test]
      cases p x <;> simp [image, all] <;> grind

theorem after_iff (k t : Nat) (x : α) :
    reach (test p k) false t (after x) ↔ reach (arena p true) false t x := by
  induction t generalizing x with
  | zero => rfl
  | succ t ih =>
    simp only [reach, pre, test]
    cases arena p true x <;> simp [image, ih] <;> grind

theorem counted (k t s : Nat) (x : α) :
    reach (test p k) false t (before s x) ↔ history p t k s x := by
  induction t generalizing x s with
  | zero => rfl
  | succ t ih =>
    have pay (y : α) : reach (test p k) false t (paid k s y) ↔
        s + 1 ≤ k ∧ reach (arena p true) false t y := by
      unfold paid
      split
      · rename_i h; simp [h, after_iff]
      · rename_i h; cases t <;> simp [reach, pre, test, h]
    simp only [reach, pre, test, history, step]
    cases p x <;> simp [image, ih] <;> grind

theorem delay_iff (k : Nat) (x : α) :
    Forced (test p k) (before 0 x) ↔ ∃ d, delta p e x = some d ∧ d ≤ k := by
  rw [forced_iff _ (finite_choices p e k), delta_spec]
  simp only [counted, remaining, Nat.sub_zero]

end PassLoop.Forcing
