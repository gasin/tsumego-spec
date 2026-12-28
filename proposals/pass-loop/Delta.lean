import Continuation

/- Spec v2. The free relation lists placements only. The pass edge is
   explicit, so the two starts need not be related by an involution. -/
namespace PassLoop
namespace Delta

variable {α : Type}

inductive Position (α : Type) where
  | dead
  | alive
  | attack (pass : α) (free paid : Region α)
  | defend (pass : α) (free paid : Region α)

abbrev Game (α : Type) := α → Position α
variable (g : Game α)

-- Project onto the arena for status (false) or unrestricted A capture (true).
def arena (allowA : Bool) (x : α) : Node α :=
  match g x with
  | .dead => .dead
  | .alive => .alive
  | .attack p f k => .attack (fun y => y = p ∨ f y ∨ (allowA = true ∧ k y))
  | .defend p f k => .defend (fun y => y = p ∨ f y) k

abbrev capture := attr (arena g true) false
abbrev free := attr (arena g false) false

-- Premises for an A payment, a D pass and all ordinary edges respectively.
def step (pay wait rest : Region α) (x : α) : Prop :=
  match g x with
  | .dead => True
  | .alive => False
  | .attack p f k => rest p ∨ (∃ y, f y ∧ rest y) ∨ ∃ y, k y ∧ pay y
  | .defend p f _ => wait p ∧ ∀ y, f y → rest y

theorem step_mono {u v w u' v' w' : Region α}
    (hu : Sub u u') (hv : Sub v v') (hw : Sub w w') :
    Sub (step g u v w) (step g u' v' w') := by
  intro x
  unfold step
  cases g x <;> unfold Sub at * <;> grind

theorem arena_step (a : Bool) (r : Region α) :
    pre (arena g a) false r = step g (fun y => a = true ∧ r y) r r := by
  funext x
  unfold pre arena step
  cases g x <;> simp <;> grind

-- Finite capture trees before the first payment. Round 0 has no proof,
-- round 1 admits immediate terminals. Budget 0 allows only free attacks.
def win : Nat → Nat → Region α
  | 0, _ => fun _ => False
  | t+1, k => step g (fun y => 0 < k ∧ reach (arena g true) false t y)
      (win t (k-1)) (win t k)

theorem reach_inc (a : Bool) (t : Nat) :
    Sub (reach (arena g a) false t) (reach (arena g a) false (t+1)) := by
  induction t with
  | zero => exact fun _ h => False.elim h
  | succ t ih => exact mono _ false ih

theorem win_inc (t k : Nat) : Sub (win g t k) (win g (t+1) k) := by
  induction t generalizing k with
  | zero => exact fun _ h => False.elim h
  | succ t ih =>
    simp only [win]
    exact step_mono g (fun y h => ⟨h.1, reach_inc g true t y h.2⟩) (ih _) (ih _)

theorem later {t s : Nat} (h : t ≤ s) (k : Nat) : Sub (win g t k) (win g s k) := by
  induction h with
  | refl => exact fun _ => id
  | step _ ih => exact fun x hx => win_inc g _ k x (ih x hx)

theorem more (t : Nat) {k l : Nat} (h : k ≤ l) : Sub (win g t k) (win g t l) := by
  induction t generalizing k l with
  | zero => exact fun _ => id
  | succ t ih =>
    simp only [win]
    exact step_mono g (fun _ hx => ⟨Nat.lt_of_lt_of_le hx.1 h, hx.2⟩)
      (ih (Nat.sub_le_sub_right h 1)) (ih h)

theorem zero (t : Nat) : win g t 0 = reach (arena g false) false t := by
  induction t with
  | zero => rfl
  | succ t ih => simp [win, reach, arena_step, ih]

theorem bounded (t k : Nat) : Sub (win g t k) (reach (arena g true) false t) := by
  induction t generalizing k with
  | zero => exact fun _ => id
  | succ t ih =>
    rw [win, reach, arena_step]
    exact step_mono g (fun _ hx => ⟨rfl, hx.2⟩) (ih _) (ih _)

theorem enough (t k : Nat) (h : t ≤ k) :
    Sub (reach (arena g true) false t) (win g t k) := by
  induction t generalizing k with
  | zero => exact fun _ => id
  | succ t ih =>
    rw [win, reach, arena_step]
    exact step_mono g (fun _ hx => ⟨by omega, hx.2⟩) (ih _ (by omega)) (ih _ (by omega))

-- Each positive threshold is an ordinary reachability test. Evaluate
-- payment and D pass requirements outside the current least fixed point.
noncomputable def cut (r : Region α) (x : α) : Node α := by
  classical
  exact match g x with
  | .dead => .dead
  | .alive => .alive
  | .attack p f k =>
      if ∃ y, k y ∧ capture g y then .dead else .attack (fun y => y = p ∨ f y)
  | .defend p f k => if r p then .defend f k else .alive

theorem cut_step (r q : Region α) :
    pre (cut g r) false q = step g (capture g) r q := by
  classical
  funext x
  unfold pre cut step
  cases g x with
  | dead | alive => rfl
  | attack p f k => by_cases h : ∃ y, k y ∧ capture g y <;> simp [h] <;> grind
  | defend p f k => by_cases h : r p <;> simp [h]

noncomputable def limit : Nat → Region α
  | 0 => free g
  | k+1 => attr (cut g (limit k)) false

theorem limit_step (k : Nat) :
    step g (capture g) (limit g k) (limit g (k+1)) = limit g (k+1) := by
  rw [← cut_step, limit, attr_fixed]

theorem reach_least (f : α → Node α) (t : Nat) :
    Sub (reach f false t) (attr f false) := by
  induction t with
  | zero => exact fun _ h => False.elim h
  | succ t ih =>
    have h := mono f false ih
    rw [attr_fixed] at h
    exact h

theorem sound (t k : Nat) : Sub (win g t k) (limit g k) := by
  induction t generalizing k with
  | zero => exact fun _ h => False.elim h
  | succ t ih =>
    cases k with
    | zero => rw [zero]; exact reach_least _ _
    | succ k =>
      rw [win, ← limit_step]
      exact step_mono g (fun y h => reach_least _ t y h.2) (ih _) (ih _)

structure Enumeration (α : Type) where
  xs : List α
  covers : ∀ x, x ∈ xs

variable (e : Enumeration α)
abbrev count (u : Enumeration α) := u.xs.length

-- One block per threshold. Paying consumes the remaining capture proof,
-- whereas a D pass moves to the previously established budget.
theorem complete (k : Nat) :
    Sub (limit g k) (win g (count e * (k+1)) k) := by
  induction k with
  | zero =>
    simp only [Nat.zero_add, Nat.mul_one, zero, count, reach_attr _ _ e.xs e.covers, limit, free]
    exact fun _ => id
  | succ k ih =>
    let m := count e * (k+1)
    have cap (t : Nat) : Sub (capture g) (reach (arena g true) false (m+t)) := by
      have le : count e ≤ m+t := by unfold m; rw [Nat.mul_succ]; omega
      intro x hx
      have base : reach (arena g true) false (count e) x :=
        (reach_attr _ _ e.xs e.covers).symm ▸ hx
      generalize m+t = r at le ⊢
      induction le with
      | refl => exact base
      | step _ h => exact reach_inc _ _ _ x h
    have block (t : Nat) :
        Sub (reach (cut g (limit g k)) false t) (win g (m+t) (k+1)) := by
      induction t with
      | zero => exact fun _ h => False.elim h
      | succ t h =>
        rw [reach, cut_step, ← Nat.add_assoc, win]
        exact step_mono g (fun y hy => ⟨by omega, cap t y hy⟩)
          (fun y hy => later g (Nat.le_add_right m t) k y (ih y hy)) h
    rw [limit, ← reach_attr _ _ e.xs e.covers, Nat.mul_succ (count e) (k+1)]
    exact block (count e)

include e

theorem budget_iff (k : Nat) (x : α) :
    limit g k x ↔ ∃ t, win g t k x := by
  constructor
  · exact fun h => ⟨_, complete g e k x h⟩
  · exact fun ⟨t, h⟩ => sound g t k x h

theorem monotone {k l : Nat} (le : k ≤ l) : Sub (limit g k) (limit g l) := by
  intro x h
  obtain ⟨t, ht⟩ := (budget_iff g e k x).mp h
  exact sound g t l x (more g t le x ht)

theorem finite_only (k : Nat) : Sub (limit g k) (capture g) :=
  fun x h => reach_least _ _ x (bounded g _ k x (complete g e k x h))

theorem budget_bound : limit g (count e) = capture g := by
  funext x
  refine propext ⟨finite_only g e _ x, fun hx => ?_⟩
  have h := enough g (count e) (count e) (Nat.le_refl _)
  unfold count at h
  rw [reach_attr _ _ e.xs e.covers] at h
  exact sound g _ _ x (h x hx)

-- A whole unchanged threshold set already contains every attainable capture.
theorem plateau (k : Nat) (eq : limit g k = limit g (k+1)) :
    limit g k = capture g := by
  have same (n : Nat) : limit g (k+n) = limit g k := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Nat.add_succ, limit, ih, ← limit, ← eq]
  funext x
  apply propext
  refine ⟨finite_only g e k x, fun hx => ?_⟩
  have h := monotone g e (Nat.le_add_left (count e) k) x
  rw [same, budget_bound g e] at h
  exact h hx

-- Count only configurations with positive finite delay. Duplicates in e
-- loosen this bound, as in the corresponding expiry bound.
theorem gap_bound :
    limit g (size e.xs (fun x => capture g x ∧ ¬free g x)) = capture g := by
  classical
  let gap := fun (i : Nat) (x : α) => capture g x ∧ ¬limit g i x
  have dec (i : Nat) : Sub (gap (i+1)) (gap i) :=
    fun x h => ⟨h.1, fun hx => h.2 (monotone g e (Nat.le_succ i) x hx)⟩
  have inj (i j : Nat) (h : gap i = gap j) : limit g i = limit g j := by
    funext x
    have hi := finite_only g e i x
    have hj := finite_only g e j x
    have he := congrFun h x
    unfold gap at he
    exact propext (by grind)
  have keep (i : Nat) (h : gap i = gap (i+1)) : gap (i+1) = gap (i+2) := by
    have e1 := inj i (i+1) h
    have e2 : limit g (i+1) = limit g (i+2) := by
      rw [limit, e1, ← limit]
    funext x
    simp only [gap, e2]
  let b := size e.xs (gap 0)
  have eq := stable e.xs e.covers gap dec keep b (Nat.le_refl _)
  exact plateau g e b (inj _ _ eq)

-- A single simultaneous induction rule for all thresholds. The edge
-- after payment needs some finite certificate, with no remaining budget.
def familyStep (r : Nat → Region α) (k : Nat) : Region α :=
  step g (fun y => 0 < k ∧ ∃ j, r j y) (r (k-1)) (r k)

theorem family_fixed (k : Nat) : familyStep g (limit g) k = limit g k := by
  have anyBudget : (fun y => ∃ j, limit g j y) = capture g := by
    funext y
    exact propext ⟨fun ⟨j, h⟩ => finite_only g e j y h,
      fun h => ⟨count e, (budget_bound g e).symm ▸ h⟩⟩
  cases k with
  | zero =>
    have h := attr_fixed (arena g false) false
    rw [arena_step] at h
    simpa [familyStep, limit, free] using h
  | succ k =>
    unfold familyStep
    simp only [Nat.zero_lt_succ, true_and, Nat.succ_sub_one]
    rw [anyBudget, limit_step]

theorem family_least (r : Nat → Region α)
    (closed : ∀ k, Sub (familyStep g r k) (r k)) (k : Nat) :
    Sub (limit g k) (r k) := by
  have inc (t j : Nat) : Sub (win g t j) (r j) := by
    induction t generalizing j with
    | zero => exact fun _ h => False.elim h
    | succ t ih =>
      intro x hx
      apply closed j x
      rw [win] at hx
      exact step_mono g (fun y hy =>
        ⟨hy.1, t, ih t y (enough g t t (Nat.le_refl _) y hy.2)⟩)
        (ih _) (ih _) x hx
  exact fun x hx => inc _ k x (complete g e k x hx)

-- Compute the least successful budget by bounded downward search.
noncomputable def first (p : Nat → Prop) : Nat → Nat := by
  classical
  exact Nat.rec 0 (fun k prev => if p k then prev else k+1)

omit e in
theorem first_spec (p : Nat → Prop) (inc : ∀ i j, i ≤ j → p i → p j)
    (n : Nat) (h : p n) : ∀ k, first p n ≤ k ↔ p k := by
  classical
  intro k
  induction n with
  | zero => exact ⟨fun le => inc _ _ le h, fun _ => Nat.zero_le _⟩
  | succ n ih =>
    by_cases prev : p n
    · simpa [first, prev] using ih prev
    · simp only [first, ite_eq_right prev]
      refine ⟨fun le => inc _ _ le h, fun hk => ?_⟩
      apply Classical.byContradiction; intro bad
      exact prev (inc k n (by omega) hk)

noncomputable def delay (x : α) : Nat :=
  first (fun k => limit g k x) (count e)

-- No finite fallback is observable outside the capture region.
noncomputable def delta (x : α) : Option Nat := by
  classical
  exact if capture g x then some (delay g e x) else none

theorem delay_spec {x : α} (h : capture g x) (k : Nat) :
    delay g e x ≤ k ↔ limit g k x :=
  first_spec (fun k => limit g k x) (fun _ _ le => monotone g e le x) (count e)
    (by rw [budget_bound]; exact h) k

theorem delta_spec (x : α) (k : Nat) :
    (∃ d, delta g e x = some d ∧ d ≤ k) ↔ ∃ t, win g t k x := by
  classical
  rw [← budget_iff g e]
  by_cases h : capture g x
  · simp [delta, h, delay_spec g e h]
  · simp [delta, h, show ¬limit g k x from fun hx => h (finite_only g e k x hx)]

theorem delay_zero {x : α} (h : capture g x) :
    delay g e x = 0 ↔ free g x := by
  simpa [limit] using delay_spec g e h 0

theorem delay_bound {x : α} (h : capture g x) : delay g e x ≤ count e :=
  (delay_spec g e h _).mpr (by rwa [budget_bound])

-- The previous draft counted earlier D passes in the history, then
-- compared the actual first payment cost against a fixed threshold k.
def history : Nat → Nat → Nat → Region α
  | 0, _, _ => fun _ => False
  | t+1, k, spent => step g
      (fun y => spent + 1 ≤ k ∧ reach (arena g true) false t y)
      (history t k (spent+1)) (history t k spent)

omit e in
theorem remaining (t k spent : Nat) :
    history g t k spent = win g t (k - spent) := by
  induction t generalizing spent with
  | zero => rfl
  | succ t ih =>
    have h : spent + 1 ≤ k ↔ 0 < k - spent := by omega
    rw [history, win, ih, ih, Nat.sub_sub, h]

-- Positions are paired by ONE pass. The other pass need not return to
-- the original state when the first one cleared a ko ban.
def Paired (a d : α) : Prop :=
  (∃ f k, g a = .attack d f k) ∨ (∃ f k, g d = .defend a f k)

variable {a d : α}

theorem pass_limit (pair : Paired g a d) (k : Nat) (h : limit g k d) :
    limit g k a := by
  obtain ⟨t, ht⟩ := (budget_iff g e k d).mp h
  rcases pair with ⟨f, u, ha⟩ | ⟨f, u, hd⟩
  · apply sound g (t+1) k
    simp only [win, step, ha]
    exact .inl ht
  · cases t with
    | zero => exact False.elim ht
    | succ t =>
      simp only [win, step, hd] at ht
      exact sound g t k a (more g t (Nat.sub_le k 1) a ht.1)

theorem pass_capture (pair : Paired g a d) (h : capture g d) : capture g a := by
  rw [← budget_bound g e] at h ⊢
  exact pass_limit g e pair _ h

theorem ordered (pair : Paired g a d) (h : capture g d) :
    delay g e a ≤ delay g e d := by
  rw [delay_spec g e (pass_capture g e pair h)]
  exact pass_limit g e pair _ ((delay_spec g e h _).mp (Nat.le_refl _))

theorem strict_pass {f k : Region α} (hd : g d = .defend a f k)
    (h : capture g d) (pos : 0 < delay g e a) : delay g e a + 1 ≤ delay g e d := by
  have ha := pass_capture g e (.inr ⟨_, _, hd⟩) h
  obtain ⟨t, ht⟩ := (budget_iff g e _ d).mp ((delay_spec g e h _).mp (Nat.le_refl _))
  cases t with
  | zero => exact False.elim ht
  | succ t =>
    simp only [win, step, hd] at ht
    have le := (delay_spec g e ha _).mpr (sound g t _ a ht.1)
    omega

theorem independent (other : Enumeration α) {x : α} (h : capture g x) :
    delay g e x = delay g other x := by
  apply Nat.le_antisymm
  · exact (delay_spec g e h _).mpr ((delay_spec g other h _).mp (Nat.le_refl _))
  · exact (delay_spec g other h _).mpr ((delay_spec g e h _).mp (Nat.le_refl _))

-- A compact exact representation of the outcome of the balanced pass
-- case. The argument to ko is twice rho. The stream coefficients are
-- unchanged and therefore omitted from this type.
inductive Result where
  | dead | alive | ko (twice : Nat)

theorem delta_zero (x : α) : delta g e x = some 0 ↔ free g x := by
  have h := delta_spec g e x 0
  rw [← budget_iff g e] at h
  simpa [limit] using h

theorem delta_infinite (x : α) : delta g e x = none ↔ ¬capture g x := by
  classical
  simp [delta]

-- Reuse finite reachability with D as the player pursuing a goal.
-- A nonzero delay (including infinity) is an immediate success.
-- The defender only needs to keep the play inside a region excluding
-- Dead. A's paid replies are legal here, D's are not.
def avoids (r : Region α) (x : α) : Prop :=
  match g x with
  | .dead => False
  | .alive => True
  | .attack p f k => ∀ y, y = p ∨ f y ∨ k y → r y
  | .defend p f _ => ∃ y, (y = p ∨ f y) ∧ r y

omit e in
theorem avoids_dual (r : Region α) (x : α) :
    avoids g (fun y => ¬r y) x ↔ ¬pre (arena g true) false r x := by
  classical
  unfold avoids pre arena
  cases g x <;> simp <;> grind

theorem infinite_certificate (x : α) :
    delta g e x = none ↔ ∃ r, r x ∧ Sub r (avoids g r) := by
  classical
  rw [delta_infinite]
  constructor
  · intro h
    refine ⟨fun y => ¬capture g y, h, fun y hy => (avoids_dual g (capture g) y).mpr ?_⟩
    rwa [show pre (arena g true) false (capture g) = capture g from attr_fixed _ _]
  · rintro ⟨r,hx,closed⟩ cap
    apply cap (fun y => ¬r y) _ hx
    intro y step hy
    apply (avoids_dual g (fun z => ¬r z) y).mp _ step
    simpa only [Classical.not_not] using closed y hy

-- Inside the zero region D may pay, while A must play for free.
noncomputable def exitArena (x : α) : Node α := by
  classical
  exact if delta g e x = some 0 then
    match g x with
    | .dead => .alive
    | .alive => .dead
    | .attack p f _ => .defend (fun y => y = p ∨ f y) (fun _ => False)
    | .defend p f k => .attack (fun y => y = p ∨ f y ∨ k y)
  else .dead

abbrev escape := attr (exitArena g e) false

theorem escape_bound : reach (exitArena g e) false (count e) = escape g e :=
  reach_attr _ _ e.xs e.covers

theorem exit_dual (q : Region α) (x : α) :
    (¬ pre (exitArena g e) false q x) ↔
      delta g e x = some 0 ∧ pre (arena g false) true (fun y => ¬q y) x := by
  classical
  by_cases hz : delta g e x = some 0
  · simp only [pre, exitArena, hz, ite_true, true_and, arena]
    cases g x <;> simp <;> grind
  · simp [pre, exitArena, hz]

-- A can keep the play inside the zero region indefinitely. This is
-- safety, not a requirement to capture against every paid defense.
theorem no_escape (x : α) : (¬escape g e x) ↔
    ∃ p : Region α, Sub p (fun y => delta g e y = some 0) ∧
      Sub p (pre (arena g false) true p) ∧ p x := by
  classical
  constructor
  · intro hx
    have inv (y : α) (hy : ¬escape g e y) :=
      (exit_dual g e (escape g e) y).mp (by rwa [attr_fixed])
    exact ⟨fun y => ¬escape g e y, fun y h => (inv y h).1, fun y h => (inv y h).2, hx⟩
  · rintro ⟨p, zeroes, closed, hx⟩ h
    apply h (fun y => ¬p y) _ hx
    intro y step hy
    apply (exit_dual g e (fun z => ¬p z) y).mpr _ step
    have inc : Sub p (fun z => ¬¬ p z) := fun _ hp hn => hn hp
    exact ⟨zeroes y hy, mono _ true inc y (closed y hy)⟩

theorem trapped_zero {x : α} (h : ¬escape g e x) : delta g e x = some 0 := by
  obtain ⟨_, hz, _, hx⟩ := (no_escape g e x).mp h
  exact hz _ hx

-- Local reuse of completed safety proofs. In particular, the proof of
-- free capture at a defense node must also cover any paid recapture.
-- This one-step rule alone cannot justify a cycle. Use no_escape there.
theorem no_escape_step (x : α) :
    (¬escape g e x) ↔ pre (arena g false) true (fun y => ¬escape g e y) x := by
  have h := exit_dual g e (escape g e) x
  rw [show pre (exitArena g e) false (escape g e) = escape g e from attr_fixed _ _] at h
  refine ⟨fun hx => (h.mp hx).2, fun step => h.mpr ⟨?_, step⟩⟩
  apply (delta_zero g e x).mpr
  have sub : Sub (fun y => ¬escape g e y) (free g) :=
    fun y hy => (delta_zero g e y).mp (trapped_zero g e hy)
  have proof := restrict (arena g false) (free g) x (mono _ true sub x step)
  rwa [show pre (arena g false) false (free g) = free g from attr_fixed _ _] at proof

-- Only zero on the defender start needs a second test. The attack
-- start then also has zero delay, so no separate query is needed.
noncomputable def adjudicate (a d : α) : Result := by
  classical
  exact match delta g e d with
    | none => .alive
    | some 0 => if escape g e d then .ko 0 else .dead
    | some (k+1) => .ko (delay g e a + (k+1))

theorem zero_pair (pair : Paired g a d) (h : delta g e d = some 0) :
    delta g e a = some 0 := by
  rw [delta_zero] at h ⊢
  exact pass_limit g e pair 0 h

open scoped Classical in
theorem adjudicate_eq (pair : Paired g a d) :
    adjudicate g e a d =
      if ¬escape g e d then .dead else
      if capture g d then .ko (delay g e a + delay g e d) else .alive := by
  classical
  by_cases hd : capture g d
  · have h : delta g e d = some (delay g e d) := by simp [delta, hd]
    have le := ordered g e pair hd
    cases eq : delay g e d with
    | zero =>
      have ha : delay g e a = 0 := by omega
      simp [adjudicate, h, hd, eq, ha]
    | succ k =>
      have he : escape g e d := by
        apply Classical.byContradiction; intro hn
        have := trapped_zero g e hn
        simp [h, eq] at this
      simp [adjudicate, h, hd, eq, he]
  · have h := (delta_infinite g e d).mpr hd
    have he : escape g e d := by
      apply Classical.byContradiction; intro hn
      have := trapped_zero g e hn
      simp [h] at this
    simp [adjudicate, h, hd, he]

-- Neither the size of the enumeration nor its multiplicities affect
-- the delay, the escape target or the final decision.
theorem delta_independent (other : Enumeration α) : delta g e = delta g other := by
  classical
  funext x
  by_cases h : capture g x
  · simp [delta, h, independent g e other h]
  · simp [delta, h]

theorem adjudicate_independent (other : Enumeration α) (pair : Paired g a d) :
    adjudicate g e a d = adjudicate g other a d := by
  classical
  have same : exitArena g e = exitArena g other := by
    funext x
    simp only [exitArena, delta_independent g e other]
  rw [adjudicate_eq g e pair, adjudicate_eq g other pair]
  by_cases h : capture g d
  · simp only [escape, same, independent g e other h,
      independent g e other (pass_capture g e pair h)]
  · simp [h, escape, same]

end Delta
end PassLoop
