import TsumegoSpecSolution
import TsumegoSpecValuation
import Delta

/- Specialize the pass-loop rules to the same finite Go configurations,
   placement relation and resource streams as the published baseline. -/
namespace Golver.TsumegoSpec.V2
open PassLoop.Delta

variable {n : Nat} (adj : Fin n → Fin n → Prop) (region : PointSet (Fin n))

def enumeration (n : Nat) : Enumeration (Config (Fin n)) :=
  ⟨configs n, mem_configs n⟩

def passed (c : Config (Fin n)) : Config (Fin n) :=
  {c with turn := c.turn.other, ban := fun _ => false}

theorem pass_exact (c : Config (Fin n)) :
    advance adj region c .pass = some (passed c) := rfl

def placements (c : Config (Fin n)) (paid : Bool) (u : Config (Fin n)) : Prop :=
  ∃ q, c.ban q = paid ∧ advance adj region c (.play q) = some u

noncomputable def game (c : Config (Fin n)) : Position (Config (Fin n)) :=
  match boardEnd adj region c with
  | some .dead => .dead
  | some _ => .alive
  | none =>
    let f := placements adj region c false
    let k := placements adj region c true
    match c.turn with
    | .attack => .attack (passed c) f k
    | .defense => .defend (passed c) f k

def starts (c : Config (Fin n)) : Config (Fin n) × Config (Fin n) :=
  match c.turn with
  | .attack => (c, passed c)
  | .defense => (passed c, c)

theorem paired {c : Config (Fin n)} (ongoing : boardEnd adj region c = none) :
    PassLoop.Delta.Paired (game adj region) (starts c).1 (starts c).2 := by
  cases ht : c.turn with
  | attack =>
    left
    simp only [starts, ht]
    exact ⟨placements adj region c false, placements adj region c true, by simp [game, ongoing, ht]⟩
  | defense =>
    right
    simp only [starts, ht]
    exact ⟨placements adj region c false, placements adj region c true, by simp [game, ongoing, ht]⟩

inductive Score where
  | dead
  | ko (pm km : Rat) (twice : Nat) (pb kb : Rat)
  | alive
  deriving DecidableEq

def Score.key : Score → List Rat
  | .dead => [0]
  | .ko p k t b c => [1, p, k, (t : Rat) / 2, b, c]
  | .alive => [2]

def extend (v : Value) (twice : Nat) : Score :=
  match v with
  | .dead => .dead
  | .alive => .alive
  | .ko p k b c => .ko p k twice b c

-- At equal means, even opposite timing preferences cannot overturn
-- strict resistance. Once resistance ties the two timing fields decide.
theorem resistance_priority (p k b c b' c' : Rat) (u v : Nat)
    (h : (u : Rat) / 2 < (v : Rat) / 2) :
    (Score.ko p k u b c).key < (Score.ko p k v b' c').key :=
  List.Lex.cons (List.Lex.cons (List.Lex.cons (List.Lex.rel h)))

theorem timing_tiebreak (p k b c b' c' : Rat) (u : Nat) :
    (Score.ko p k u b c).key ≤ (Score.ko p k u b' c').key ↔ [b,c] ≤ [b',c'] := by
  simp only [Score.key, List.cons_le_cons_iff, Rat.lt_irrefl, false_or, true_and]

-- The same event is prepended to each of two traces. A shift of β
-- matters only after the corresponding means, and hence the shifts, tie.
private theorem shift_pass (z a b c d w x y t r s : Rat) :
    [a+z,b,r,c-a,d] ≤ [w+z,x,s,y-w,t] ↔ [a,b,r,c,d] ≤ [w,x,s,y,t] := by
  simp only [List.cons_le_cons_iff, List.nil_le, and_true]
  have means : a + z = w + z ↔ a = w := by grind
  rw [means, Rat.add_lt_add_right]
  by_cases h : a = w
  · subst w
    have lt : c - a < y - a ↔ c < y := by grind
    have eq : c - a = y - a ↔ c = y := by grind
    rw [lt, eq]
  · simp [h]

private theorem shift_threat (z a b c d w x y t r s : Rat) :
    [a,b+z,r,c,d-b] ≤ [w,x+z,s,y,t-x] ↔ [a,b,r,c,d] ≤ [w,x,s,y,t] := by
  simp only [List.cons_le_cons_iff, List.nil_le, and_true]
  have means : b + z = x + z ↔ b = x := by grind
  rw [means, Rat.add_lt_add_right]
  by_cases h : b = x
  · subst x
    have lt : d - b < t - b ↔ d < t := by grind
    have eq : d - b = t - b ↔ d = t := by grind
    rw [lt, eq]
  · simp [h]

def koKey (p k : Trace) (u : Nat) := (extend (valuation p k) u).key

-- Prefixing leaves both continuation queries unchanged. This statement
-- does not allow changing which revisit ends the main game.
theorem common_prefix_preserves_order (a b : Word) (p k q l : Trace) (u v : Nat) :
    koKey (p.withPrefix a) (k.withPrefix b) u ≤ koKey (q.withPrefix a) (l.withPrefix b) v ↔
      koKey p k u ≤ koKey q l v := by
  induction a with
  | nil =>
    induction b with
    | nil => rfl
    | cons e tail ih =>
      refine Iff.trans ?_ ih
      simp only [koKey, Trace.withPrefix, List.foldr_cons, valuation, coeffs_prepend,
        extend, Score.key, List.cons_le_cons_iff (a := (1 : Rat)) (b := 1),
        Rat.lt_irrefl, false_or, true_and]
      apply shift_threat
  | cons e tail ih =>
    refine Iff.trans ?_ ih
    simp only [koKey, Trace.withPrefix, List.foldr_cons, valuation, coeffs_prepend,
      extend, Score.key, List.cons_le_cons_iff (a := (1 : Rat)) (b := 1),
      Rat.lt_irrefl, false_or, true_and]
    apply shift_pass

-- Resolve a completed lap before comparing its key with other leaves.
noncomputable def finishLap (s : State (Fin n)) (result : Result) : Score :=
  let p := project .pass (lap s)
  let k := project .ko (lap s)
  if hp : p.total = 0 then
    if hk : k.total = 0 then
      let v := valuation (closed s .pass p hp) (closed s .ko k hk)
      if k ≠ [] then extend v 0
      else if p = [] then .alive
      else match result with
        | .dead => .dead
        | .alive => .alive
        | .ko t => extend v t
    else if k.total < 0 then .dead else .alive
  else if p.total < 0 then .dead else .alive

noncomputable def inspectWith (rule : Config (Fin n) → Config (Fin n) → Result)
    (s : State (Fin n)) : Option Score :=
  match boardEnd adj region s.config with
  | some v => some (extend v 0)
  | none => if s.config ∈ s.seen then
      some (finishLap s (rule (starts s.config).1 (starts s.config).2))
    else none

noncomputable def outcome :=
  inspectWith adj region (PassLoop.Delta.adjudicate (game adj region) (enumeration n))

theorem choice {s : State (Fin n)} (h : outcome adj region s = none) :
    inspect adj region s = .choose := by
  unfold outcome inspectWith at h
  unfold inspect
  cases he : boardEnd adj region s.config with
  | some => simp [he] at h
  | none =>
    by_cases hr : s.config ∈ s.seen <;> simp [he, hr] at h ⊢

inductive Play : State (Fin n) → State (Fin n) → Prop
  | move {s c m} : outcome adj region s = none →
      advance adj region s.config m = some c → Play s (s.next m c)

theorem play_step {s u : State (Fin n)} (h : Play adj region s u) : Step adj region s u := by
  cases h with
  | move h legal => exact .choose (choice adj region h) legal

theorem fixed_flags {s u : State (Fin n)} (h : Play adj region s u) (r : Resource) :
    u.config.enabled r = s.config.enabled r := by
  cases h with
  | move _ legal => exact config_flags_preserved adj region legal r

theorem terminates (states : Nat → State (Fin n)) (initial : (states 0).seen.Nodup)
    (run : ∀ i, Play adj region (states i) (states (i+1))) : False :=
  no_infinite_play adj region states initial (fun i => play_step adj region (run i))

-- The history includes exactly the sources of legal main-game moves.
-- The current configuration need not be distinct from those sources.
inductive Generated (p : Problem adj) : State (Fin n) → Prop
  | initial : Generated p (root p)
  | move {s u} : Generated p s → Play adj p.region s u → Generated p u

theorem history_nodup {p : Problem adj} {s : State (Fin n)}
    (h : Generated adj p s) : s.seen.Nodup := by
  induction h with
  | initial => exact root_nodup adj p
  | move _ move ih =>
    exact (step_nodup_and_decreases adj p.region ih (play_step adj p.region move)).1

theorem history_bound {p : Problem adj} {s : State (Fin n)}
    (h : Generated adj p s) (space : List (Config (Fin n)))
    (covers : ∀ c, c ∈ s.seen → c ∈ space) : s.epoch.length ≤ space.length := by
  simpa [State.seen] using length_of_nodup_in _ space (history_nodup adj h) covers

-- The three branches in section 10 use only membership in C and S.
-- Escape refers to the defender start. A successful escape outside
-- the finite-delay region never overrides Alive.
theorem auxiliary_cases {a d : Config (Fin n)} (h : PassLoop.Delta.Paired (game adj region) a d) :
    let g := game adj region
    let e := enumeration n
    let v := PassLoop.Delta.adjudicate g e a d
    (v = .alive ↔ ¬PassLoop.Delta.capture g d) ∧ (v = .dead ↔ ¬escape g e d) ∧
    (v = .ko (delay g e a + delay g e d) ↔ PassLoop.Delta.capture g d ∧ escape g e d) := by
  classical
  have inc : ¬escape (game adj region) (enumeration n) d → PassLoop.Delta.capture (game adj region) d := by
    intro trapped
    have hz := trapped_zero _ _ trapped
    apply Classical.byContradiction; intro hn
    rw [(delta_infinite _ _ d).mpr hn] at hz
    contradiction
  dsimp only
  rw [adjudicate_eq _ _ h]
  split <;> simp_all <;> grind

-- Minimax in the exact lexicographic score keys. A proof records values
-- only for legal children, together with an attaining move and a bound.
abbrev Key := List Rat
local instance : Min Key := minOfLe
local instance : Max Key := maxOfLe

def prefers (t : Side) (x y : Key) : Prop :=
  match t with
  | .attack => x ≤ y
  | .defense => y ≤ x

-- Both editions use the same first-revisit tree. Apply the edition's
-- ranking at every terminal, before taking any minima or maxima.
namespace Ranked
variable (rank : Score → Key)

inductive Solves : State (Fin n) → Key → Prop
  | finish {s v} : outcome adj region s = some v → Solves s (rank v)
  | choose {s v} {f : Move (Fin n) → Key} : outcome adj region s = none →
      (∀ m c, advance adj region s.config m = some c → Solves (s.next m c) (f m)) →
      (∃ m c, advance adj region s.config m = some c ∧ f m = v) →
      (∀ m c, advance adj region s.config m = some c → prefers s.config.turn v (f m)) →
      Solves s v

private theorem optimal (c : Config (Fin n)) (f : Move (Fin n) → Key) :
    ∃ v, (∃ m u, advance adj region c m = some u ∧ f m = v) ∧
      ∀ m u, advance adj region c m = some u → prefers c.turn v (f m) := by
  classical
  let moves := Move.pass :: (List.finRange n).map Move.play
  let keys := (moves.filter fun m => (advance adj region c m).isSome).map f
  have all (m) : m ∈ moves := by cases m <;> simp [moves]
  have mem (v) : v ∈ keys ↔ ∃ m u, advance adj region c m = some u ∧ f m = v := by
    simp only [keys, List.mem_map, List.mem_filter, all, true_and, Option.isSome_iff_exists]
    grind
  have contains (m u) (h : advance adj region c m = some u) : f m ∈ keys :=
    (mem _).mpr ⟨m, u, h, rfl⟩
  have ne : keys ≠ [] := by
    have ps := contains .pass _ (pass_exact adj region c)
    exact List.ne_nil_of_mem ps
  cases c.turn with
  | attack =>
    exact ⟨_, (mem _).mp (List.min_mem ne), fun m u h => List.min_le_of_mem (contains m u h)⟩
  | defense =>
    exact ⟨_, (mem _).mp (List.max_mem ne), fun m u h => List.le_max_of_mem (contains m u h)⟩

theorem exists_value (s : SearchState n) : ∃ v, Solves adj region rank s.val v := by
  classical
  induction s using (finite_play adj region).induction with
  | h s ih =>
    cases h : outcome adj region s.val with
    | some v => exact ⟨_, .finish h⟩
    | none =>
      have children : ∀ m, ∃ v, ∀ c, advance adj region s.val.config m = some c →
          Solves adj region rank (s.val.next m c) v := by
        intro m
        cases hm : advance adj region s.val.config m with
        | none => exact ⟨[], by simp⟩
        | some c =>
          have step : Step adj region s.val (s.val.next m c) := .choose (choice adj region h) hm
          obtain ⟨v, hv⟩ := ih ⟨_, (step_nodup_and_decreases adj region s.property step).1⟩ step
          exact ⟨v, by simp only [Option.some.injEq]; rintro _ rfl; exact hv⟩
      obtain ⟨v, hit, bound⟩ := optimal adj region s.val.config
        (fun m => Classical.choose (children m))
      exact ⟨v, .choose h (fun m => Classical.choose_spec (children m)) hit bound⟩

theorem unique_value {s : State (Fin n)} {v w : Key}
    (one : Solves adj region rank s v) (another : Solves adj region rank s w) : v = w := by
  induction one generalizing w with
  | finish h =>
    cases another with
    | finish hh => exact congrArg rank (Option.some.inj (h.symm.trans hh))
    | choose hh _ _ _ => rw [h] at hh; contradiction
  | @choose s v f h _ hit bound ih =>
    cases another with
    | finish hh => rw [h] at hh; contradiction
    | @choose _ _ g _ sub hit₂ bound₂ =>
      obtain ⟨m, c, hm, rfl⟩ := hit
      obtain ⟨l, d, hl, rfl⟩ := hit₂
      have a := bound l d hl
      have b := bound₂ m c hm
      rw [ih l d hl (sub l d hl)] at a
      rw [← ih m c hm (sub m c hm)] at b
      cases ht : s.config.turn <;> simp only [prefers, ht] at a b
      · exact Std.le_antisymm a b
      · exact Std.le_antisymm b a

theorem root_value (p : Problem adj) :
    ∃ v, Solves adj p.region rank (root p) v ∧ ∀ w, Solves adj p.region rank (root p) w → w = v := by
  obtain ⟨v, hv⟩ := exists_value adj p.region rank ⟨root p, root_nodup adj p⟩
  exact ⟨v, hv, fun _ hw => unique_value adj p.region rank hw hv⟩

end Ranked

theorem root_value (p : Problem adj) :
    ∃ v, Ranked.Solves adj p.region Score.key (root p) v ∧ ∀ w, Ranked.Solves adj p.region Score.key (root p) w → w = v :=
  Ranked.root_value adj Score.key p

end Golver.TsumegoSpec.V2
