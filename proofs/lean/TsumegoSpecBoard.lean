import Std

namespace Golver.TsumegoSpec

inductive Side where
  | attack | defense
  deriving DecidableEq, Repr

def Side.other : Side → Side
  | .attack => .defense
  | .defense => .attack

def Side.sign : Side → Int
  | .attack => -1
  | .defense => 1

variable {X : Type}

abbrev Board (X : Type) := X → Option Side
abbrev PointSet (X : Type) := X → Bool

def adjacent (w h : Nat) (p q : Fin (w * h)) : Prop :=
  (p.val / w = q.val / w ∧
    (p.val % w + 1 = q.val % w ∨ q.val % w + 1 = p.val % w)) ∨
  (p.val % w = q.val % w ∧
    (p.val / w + 1 = q.val / w ∨ q.val / w + 1 = p.val / w))

inductive Block (adj : X → X → Prop) (b : Board X) (t : Side) (q : X) : X → Prop
  | start : b q = some t → Block adj b t q q
  | extend {p r} : Block adj b t q p → adj p r → b r = some t → Block adj b t q r

def Liberty (adj : X → X → Prop) (b : Board X) (t : Side) (q r : X) : Prop :=
  b r = none ∧ ∃ p, Block adj b t q p ∧ adj p r

def ValidBoard (adj : X → X → Prop) (b : Board X) : Prop :=
  ∀ q t, b q = some t → ∃ r, Liberty adj b t q r

structure Problem (adj : X → X → Prop) where
  board : Board X
  region : PointSet X
  goals : PointSet X
  turn : Side
  valid : ValidBoard adj board
  nonempty : ∃ g, goals g = true
  defender : ∀ g, goals g = true → board g = some .defense
  distinct : ∀ g g', goals g = true → goals g' = true → g ≠ g' →
    ¬ Block adj board .defense g g'

def put [DecidableEq X] (b : Board X) (t : Side) (q : X) : Board X :=
  fun r => if r = q then some t else b r

noncomputable def capture (adj : X → X → Prop) (b : Board X) (t : Side) : Board X := by
  classical
  exact fun r =>
    if b r = some t.other ∧ ¬ ∃ l, Liberty adj b t.other r l then none else b r

noncomputable def place [DecidableEq X] (adj : X → X → Prop) (region : PointSet X)
    (b : Board X) (t : Side) (q : X) : Option (Board X) := by
  classical
  let result := capture adj (put b t q) t
  exact if region q = true ∧ b q = none ∧ ∃ r, Liberty adj result t q r
    then some result else none

theorem place_spec [DecidableEq X] {adj : X → X → Prop} {region : PointSet X} {b d : Board X} {t : Side} {q : X} :
    place adj region b t q = some d ↔
      region q = true ∧ b q = none ∧
        (∃ r, Liberty adj (capture adj (put b t q) t) t q r) ∧
        d = capture adj (put b t q) t := by
  classical
  by_cases h : region q = true ∧ b q = none ∧ ∃ r, Liberty adj (capture adj (put b t q) t) t q r
  · simp [place, h, eq_comm]
  · simp only [place, ite_eq_right h, reduceCtorEq, false_iff]
    exact fun hd => h ⟨hd.1, hd.2.1, hd.2.2.1⟩

inductive AttackReach [DecidableEq X] (adj : X → X → Prop) (region : PointSet X) :
    Board X → Board X → Prop
  | here (b) : AttackReach adj region b b
  | step {b d e q} : place adj region b .attack q = some d →
      AttackReach adj region d e → AttackReach adj region b e

def UnconditionallyLives [DecidableEq X] (adj : X → X → Prop) (region : PointSet X) (b : Board X) (g : X) : Prop :=
  ∀ d, AttackReach adj region b d → d g = some .defense

def remain (r : PointSet X) (b : Board X) : PointSet X :=
  fun g => r g && decide (b g = some .defense)

theorem remain_subset {r : PointSet X} {b : Board X} {g : X} :
    remain r b g = true → r g = true := by
  intro h
  exact (Bool.and_eq_true_iff.mp h).1

theorem remain_defender {r : PointSet X} {b : Board X} {g : X} :
    remain r b g = true → b g = some .defense := by simp [remain]

theorem attack_preserves_own [DecidableEq X] {adj : X → X → Prop} {region : PointSet X} {b d : Board X}
    {q r : X} (step : place adj region b .attack q = some d) (own : b r = some .attack) :
    d r = some .attack := by
  classical
  have h := place_spec.mp step
  have keep : put b .attack q r = some .attack := by
    by_cases hr : r = q <;> simp [put, hr, own]
  rw [h.2.2.2]
  simp [capture, Side.other, keep]

theorem attack_adds_stone [DecidableEq X] {adj : X → X → Prop} {region : PointSet X} {b d : Board X}
    {q : X} (step : place adj region b .attack q = some d) :
    b q = none ∧ d q = some .attack := by
  classical
  have h := place_spec.mp step
  refine ⟨h.2.1, ?_⟩
  rw [h.2.2.2]
  simp [capture, put, Side.other]

theorem place_preserves_outside_empty [DecidableEq X] {adj : X → X → Prop} {region : PointSet X} {b d : Board X}
    {t : Side} {q r : X} (step : place adj region b t q = some d)
    (outside : region r = false) (empty : b r = none) : d r = none := by
  classical
  have h := place_spec.mp step
  have diff : r ≠ q := by
    intro eq
    subst r
    simp [outside] at h
  rw [h.2.2.2]
  simp [capture, put, diff, empty]

theorem block_transfer {adj : X → X → Prop} {b d : Board X} {t : Side} {p q : X}
    (h : Block adj b t p q) (keep : ∀ r, b r = some t → d r = some t) :
    Block adj d t p q := by
  induction h with
  | start stone => exact .start (keep _ stone)
  | extend _ edge stone ih => exact .extend ih edge (keep _ stone)

theorem block_at {adj : X → X → Prop} {b : Board X} {t : Side} {p q : X}
    (h : Block adj b t p q) : b q = some t := by
  cases h with
  | start stone => exact stone
  | extend _ _ stone => exact stone

theorem block_from {adj : X → X → Prop} {b : Board X} {t : Side} {p q : X}
    (h : Block adj b t p q) : b p = some t := by
  induction h with
  | start stone => exact stone
  | extend _ _ _ ih => exact ih

theorem block_append {adj : X → X → Prop} {b : Board X} {t : Side} {p q r : X}
    (a : Block adj b t p q) (z : Block adj b t q r) : Block adj b t p r := by
  induction z with
  | start => exact a
  | extend _ edge stone ih => exact .extend ih edge stone

theorem block_reverse {adj : X → X → Prop} {b : Board X} {t : Side} {p q : X}
    (sym : ∀ p q, adj p q → adj q p) (h : Block adj b t p q) : Block adj b t q p := by
  induction h with
  | start stone => exact .start stone
  | extend prev edge stone ih =>
    exact block_append (.extend (.start stone) (sym _ _ edge) (block_at prev)) ih

private theorem block_transfer_from {adj : X → X → Prop} {b d : Board X} {t : Side} {g p : X}
    (linked : Block adj b t g p) (keep : ∀ y, Block adj b t g y → d y = some t) :
    Block adj d t g p := by
  induction linked with
  | start stone => exact .start (keep _ (.start stone))
  | extend prev hop stone ih => exact .extend ih hop (keep _ (.extend prev hop stone))

@[simp] theorem Side.other_other (t : Side) : t.other.other = t := by cases t <;> rfl

theorem capture_empty {adj : X → X → Prop} {b : Board X} {t : Side} {p : X}
    (h : b p = none) : capture adj b t p = none := by simp [capture, h]

theorem capture_own {adj : X → X → Prop} {b : Board X} {t : Side} {p : X}
    (h : b p = some t) : capture adj b t p = some t := by
  cases t <;> simp [capture, Side.other, h]

private theorem capture_source {adj : X → X → Prop} {b : Board X} {t k : Side} {p : X}
    (stone : capture adj b t p = some k) : b p = some k := by
  classical
  simp only [capture] at stone
  split at stone
  · contradiction
  · exact stone

private theorem capture_opponent_liberty {adj : X → X → Prop}
    (sym : ∀ p q, adj p q → adj q p) {b : Board X} {t : Side} {p : X}
    (stone : capture adj b t p = some t.other) :
    ∃ r, Liberty adj (capture adj b t) t.other p r := by
  classical
  have source := capture_source stone
  have h : ∃ r, Liberty adj b t.other p r := by
    by_cases has : ∃ r, Liberty adj b t.other p r
    · exact has
    · simp [capture, source, has] at stone
  obtain ⟨r, empty, q, linked, edge⟩ := h
  have keep : ∀ y, Block adj b t.other p y → capture adj b t y = some t.other := by
    intro y py
    have hy : ∃ a, Liberty adj b t.other y a :=
      ⟨r, empty, q, block_append (block_reverse sym py) linked, edge⟩
    simp [capture, block_at py, hy]
  exact ⟨r, capture_empty empty, q, block_transfer_from linked keep, edge⟩

theorem place_preserves_valid [DecidableEq X] {adj : X → X → Prop} {region : PointSet X}
    (sym : ∀ p q, adj p q → adj q p) {b d : Board X} {t : Side} {q : X}
    (valid : ValidBoard adj b) (step : place adj region b t q = some d) :
    ValidBoard adj d := by
  classical
  have h := place_spec.mp step
  rw [h.2.2.2]
  let z := capture adj (put b t q) t
  have atQ : z q = some t := capture_own (by simp [put])
  have keep : ∀ r, b r = some t → z r = some t := by
    intro r old
    apply capture_own
    by_cases rq : r = q <;> simp [put, rq, old]
  intro p mover stone
  change z p = some mover at stone
  by_cases same : mover = t
  · subst mover
    by_cases link : Block adj z t p q
    · obtain ⟨r, empty, k, path, edge⟩ := h.2.2.1
      exact ⟨r, empty, k, block_append link path, edge⟩
    · have neq : p ≠ q := fun eq => link (eq ▸ Block.start stone)
      have old : b p = some t := by
        simpa only [put, ite_eq_right neq] using capture_source stone
      obtain ⟨r, empty, k, path, edge⟩ := valid p t old
      have good : Block adj z t p k := block_transfer path keep
      have rq : r ≠ q := by
        intro eq
        subst r
        exact link (.extend good edge atQ)
      have newEmpty : z r = none := capture_empty (by simp [put, rq, empty])
      exact ⟨r, newEmpty, k, good, edge⟩
  · have other : mover = t.other := by cases t <;> cases mover <;> simp_all [Side.other]
    subst mover
    exact capture_opponent_liberty sym stone

theorem place_preserves_outside_liberty [DecidableEq X] {adj : X → X → Prop}
    {region : PointSet X} (sym : ∀ p q, adj p q → adj q p) {b d : Board X} {t k : Side} {q g r : X}
    (play : place adj region b t q = some d) (outside : region r = false) (lib : Liberty adj b k g r) :
    Liberty adj d k g r := by
  classical
  obtain ⟨empty, p, linked, edge⟩ := lib
  have h := place_spec.mp play
  have keepPut : ∀ y, b y = some k → put b t q y = some k := by
    intro y stone
    have ne : y ≠ q := by
      intro eq
      subst y
      simp [h.2.1] at stone
    simp [put, ne, stone]
  have keep : ∀ y, Block adj b k g y → d y = some k := by
    intro y gy
    have yp := block_append (block_reverse sym gy) linked
    have l : Liberty adj (put b t q) k y r := by
      have ne : r ≠ q := by
        intro eq
        subst r
        simp [outside] at h
      exact ⟨by simp [put, ne, empty], p, block_transfer yp keepPut, edge⟩
    rw [h.2.2.2]
    have lp : ∃ v, Liberty adj (put b t q) k y v := ⟨r, l⟩
    by_cases ht : k = t.other
    · subst k
      simp [capture, keepPut y (block_at gy), lp]
    · have ne : some k ≠ some t.other := by simp [ht]
      simp [capture, keepPut y (block_at gy), ne]
  exact ⟨place_preserves_outside_empty play outside empty, p, block_transfer_from linked keep, edge⟩

theorem adjacent_sym (w h : Nat) (q r : Fin (w * h)) :
    adjacent w h q r → adjacent w h r q := by
  simp only [adjacent]
  omega

theorem outside_liberty_lives [DecidableEq X] {adj : X → X → Prop} {region : PointSet X}
    (sym : ∀ p q, adj p q → adj q p) {b : Board X} {g r : X}
    (outside : region r = false) (lib : Liberty adj b .defense g r) :
    UnconditionallyLives adj region b g := by
  intro d path
  induction path with
  | here =>
    obtain ⟨_, _, linked, _⟩ := lib
    exact block_from linked
  | step play _ ih => exact ih (place_preserves_outside_liberty sym play outside lib)

end Golver.TsumegoSpec
