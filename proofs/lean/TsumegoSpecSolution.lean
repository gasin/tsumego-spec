import TsumegoSpec

namespace Golver.TsumegoSpec

private def functions (alphabet : List α) : (n : Nat) → List (Fin n → α)
  | 0 => [Fin.elim0]
  | n + 1 => alphabet.flatMap fun a => (functions alphabet n).map (Fin.cases a)

private theorem mem_functions {alphabet : List α} (all : ∀ a, a ∈ alphabet) (n : Nat)
    (f : Fin n → α) : f ∈ functions alphabet n := by
  induction n with
  | zero =>
    simp only [functions, List.mem_singleton]
    funext i
    exact Fin.elim0 i
  | succ n ih =>
    simp only [functions, List.mem_flatMap, List.mem_map]
    refine ⟨f 0, all _, (fun i => f i.succ), ih _, ?_⟩
    funext i
    refine Fin.cases ?_ (fun j => ?_) i
    · simp
    · simp

private def sides : List Side := [.attack, .defense]
private def flags : List Bool := [false, true]
private def cells : List (Option Side) := [none, some .attack, some .defense]

private theorem mem_sides (t : Side) : t ∈ sides := by cases t <;> simp [sides]
private theorem mem_flags (t : Bool) : t ∈ flags := by cases t <;> simp [flags]
private theorem mem_cells (t : Option Side) : t ∈ cells := by
  cases t with
  | none => simp [cells]
  | some t => cases t <;> simp [cells]

def allBoards (n : Nat) : List (Board (Fin n)) := functions cells n

theorem mem_allBoards (b : Board (Fin n)) : b ∈ allBoards n :=
  mem_functions mem_cells n b

def configs (n : Nat) : List (Config (Fin n)) :=
  (functions cells n).flatMap fun b =>
  sides.flatMap fun t =>
  (functions flags n).flatMap fun k =>
  flags.flatMap fun ep =>
  flags.flatMap fun ek =>
  (functions flags n).map fun r => ⟨b, t, k, ep, ek, r⟩

theorem mem_configs (n : Nat) (c : Config (Fin n)) : c ∈ configs n := by
  simp only [configs, List.mem_flatMap, List.mem_map]
  exact ⟨c.board, mem_functions mem_cells n _, c.turn, mem_sides _, c.ban,
    mem_functions mem_flags n _, c.passOn, mem_flags _, c.koOn, mem_flags _,
    c.targets, mem_functions mem_flags n _, rfl⟩

theorem length_of_nodup_in {α : Type} (xs ys : List α)
    (uniq : xs.Nodup) (included : ∀ x, x ∈ xs → x ∈ ys) : xs.length ≤ ys.length := by
  classical
  induction xs generalizing ys with
  | nil => simp
  | cons x xs ih =>
    have nx := List.nodup_cons.mp uniq
    have mem : x ∈ ys := included _ (by simp)
    have smaller := ih (ys.erase x) nx.2 (by
      intro y hy
      have ne : y ≠ x := fun e => nx.1 (e ▸ hy)
      exact (List.mem_erase_of_ne ne).mpr (included _ (by simp [hy])))
    have eraseLen := List.length_erase_of_mem mem
    simp only [List.length_cons]
    have pos := List.length_pos_of_mem mem
    omega

def State.active (s : State X) : Nat := s.config.passOn.toNat + s.config.koOn.toNat

-- Encoding a finite configuration space gives a (loose) uniform bound.
def State.rank (s : State (Fin n)) : Nat :=
  let size := (configs n).length
  s.active * (size + 1) + (size - s.seen.length)

variable {n : Nat} (adj : Fin n → Fin n → Prop) (region : PointSet (Fin n))

theorem step_nodup_and_decreases {s u : State (Fin n)} (uniq : s.seen.Nodup)
    (h : Step adj region s u) : u.seen.Nodup ∧ u.rank < s.rank := by
  classical
  cases h with
  | retire auto =>
    rcases continue_off adj region auto with ⟨active, t, rfl⟩ | ⟨active, t, rfl⟩
    · refine ⟨by simp [off, State.seen], ?_⟩
      cases ek : s.config.koOn <;>
        simp [State.rank, State.active, State.seen, off, active, ek, Nat.mul_succ, Nat.two_mul] <;> omega
    · refine ⟨by simp [off, State.seen], ?_⟩
      cases ep : s.config.passOn <;>
        simp [State.rank, State.active, State.seen, off, active, ep, Nat.mul_succ, Nat.two_mul] <;> omega
  | @choose _ m choose legal =>
    have unseen := choose_unseen adj region choose
    have fresh : (s.config :: s.seen).Nodup := List.nodup_cons.mpr ⟨unseen, uniq⟩
    have len := length_of_nodup_in _ (configs n) fresh (fun c _ => mem_configs n c)
    have ep := config_flags_preserved adj region legal .pass
    have ek := config_flags_preserved adj region legal .ko
    refine ⟨?_, ?_⟩
    · simp only [State.next, State.seen, List.map_append, List.map_cons, List.map_nil, Entry.record]
      simp only [State.seen, List.mem_map] at uniq unseen
      cases m <;> simpa [List.nodup_append, ne_comm, not_exists, not_and] using And.intro uniq unseen
    · simp only [State.rank, State.active, State.next, Config.enabled] at *
      simp only [ep, ek, Nat.add_lt_add_iff_left]
      simp only [State.seen, List.length_map, List.length_append, List.length_cons, List.length_nil] at *
      omega

abbrev SearchState (n : Nat) := {s : State (Fin n) // s.seen.Nodup}

theorem finite_play : WellFounded (fun (u s : SearchState n) => Step adj region s.val u.val) :=
  Subrelation.wf (fun {_ s} h => (step_nodup_and_decreases adj region s.property h).2)
    (measure (fun s : SearchState n => s.val.rank)).wf

theorem no_infinite_play (states : Nat → State (Fin n)) (initial : (states 0).seen.Nodup)
    (run : ∀ i, Step adj region (states i) (states (i+1))) : False := by
  have limit : ∀ i, (states i).seen.Nodup ∧ (states i).rank + i ≤ (states 0).rank := by
    intro i
    induction i with
    | zero => simpa using initial
    | succ i ih =>
      have ⟨uniq, drop⟩ := step_nodup_and_decreases adj region ih.1 (run i)
      exact ⟨uniq, by omega⟩
  have out := (limit ((states 0).rank+1)).2
  omega

theorem root_nodup (p : Problem adj) : (root p).seen.Nodup := by simp [root, State.seen]

-- Choosing from a nonempty list of outcomes always attains the extremum.
def better (t : Side) (a b : Value) : Value :=
  match t with
  | .attack => if a ≤ b then a else b
  | .defense => if a ≤ b then b else a

def extremum (t : Side) (first : Value) (rest : List Value) : Value :=
  rest.foldl (better t) first

def Preferred (t : Side) (best other : Value) : Prop :=
  match t with
  | .attack => best ≤ other
  | .defense => other ≤ best

theorem preferred_refl (t : Side) (a : Value) : Preferred t a a := by
  cases t <;> exact Std.le_refl _

theorem preferred_trans {t : Side} {a b c : Value}
    (ab : Preferred t a b) (bc : Preferred t b c) : Preferred t a c := by
  cases t
  · exact Std.le_trans (α := Value) ab bc
  · exact Std.le_trans (α := Value) bc ab

theorem prefer_both (t : Side) (a b : Value) :
    Preferred t (better t a b) a ∧ Preferred t (better t a b) b := by
  have tot := Std.le_total (a := a) (b := b)
  by_cases h : a ≤ b
  · cases t <;> simp [better, Preferred, h, Std.le_refl]
  · have hb := tot.resolve_left h
    cases t <;> simp [better, Preferred, h, hb, Std.le_refl]

theorem better_mem (t : Side) (a b : Value) : better t a b = a ∨ better t a b = b := by
  cases t <;> simp only [better] <;> split <;> simp

theorem extremum_attains (t : Side) (a : Value) (xs : List Value) :
    extremum t a xs ∈ a :: xs := by
  induction xs generalizing a with
  | nil => simp [extremum]
  | cons x xs ih =>
    have hm := ih (better t a x)
    rcases List.mem_cons.mp hm with h | h
    · rcases better_mem t a x with ha | hx <;> simp_all [extremum]
    · exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ h)

theorem extremum_bounds (t : Side) (a : Value) (xs : List Value) :
    ∀ x ∈ a :: xs, Preferred t (extremum t a xs) x := by
  induction xs generalizing a with
  | nil =>
    intro x h
    simpa [extremum, List.mem_singleton.mp h] using preferred_refl t x
  | cons y ys ih =>
    intro x hx
    have h := ih (better t a y)
    have pref := h (better t a y) (by simp)
    rcases List.mem_cons.mp hx with he | hx
    · rw [he]
      exact preferred_trans pref (prefer_both t a y).1
    · rcases List.mem_cons.mp hx with he | hx
      · rw [he]
        exact preferred_trans pref (prefer_both t a y).2
      · exact h _ (List.mem_cons_of_mem _ hx)

theorem extremum_unique (t : Side) (a : Value) (xs : List Value) (v : Value)
    (attained : v ∈ a :: xs) (bounds : ∀ x ∈ a :: xs, Preferred t v x) :
    v = extremum t a xs := by
  have lhs := bounds _ (extremum_attains t a xs)
  have rhs := extremum_bounds t a xs _ attained
  cases t
  · exact Std.le_antisymm (α := Value) lhs rhs
  · exact Std.le_antisymm (α := Value) rhs lhs

inductive Solved : State (Fin n) → Value → Prop
  | finish {s w} : inspect adj region s = .finish w → Solved s w
  | retire {s u w} : inspect adj region s = .continue u → Solved u w → Solved s w
  | choose {s v} {f : Move (Fin n) → Value} : inspect adj region s = .choose →
      (∀ m c, advance adj region s.config m = some c → Solved (s.next m c) (f m)) →
      (∃ m c, advance adj region s.config m = some c ∧ f m = v) →
      (∀ m c, advance adj region s.config m = some c → Preferred s.config.turn v (f m)) →
      Solved s v

private noncomputable def placementValues (c : Config (Fin n)) (f : Move (Fin n) → Value) :
    List Value := by
  classical
  exact (List.finRange n).filterMap fun q => (advance adj region c (.play q)).map fun _ => f (.play q)

private theorem mem_placementValues {c : Config (Fin n)} {f : Move (Fin n) → Value} {v : Value} :
    v ∈ placementValues adj region c f ↔
      ∃ q d, advance adj region c (.play q) = some d ∧ f (.play q) = v := by
  classical
  simp only [placementValues, List.mem_filterMap, List.mem_finRange, true_and]
  constructor
  · rintro ⟨q, eq⟩
    cases h : advance adj region c (.play q) with
    | none => simp [h] at eq
    | some d => exact ⟨q, d, h, Option.some.inj (by simpa only [h, Option.map_some] using eq)⟩
  · rintro ⟨q, d, h, eq⟩
    exact ⟨q, by simp [h, eq]⟩

theorem solved_exists (s : SearchState n) : ∃ v, Solved adj region s.val v := by
  classical
  induction s using (finite_play adj region).induction with
  | h s ih =>
    cases h : inspect adj region s.val with
    | finish w => exact ⟨w, .finish h⟩
    | «continue» u =>
      have step : Step adj region s.val u := .retire h
      obtain ⟨v, hv⟩ := ih ⟨u, (step_nodup_and_decreases adj region s.property step).1⟩ step
      exact ⟨v, .retire h hv⟩
    | choose =>
      have children : ∀ m, ∃ v, ∀ c, advance adj region s.val.config m = some c →
          Solved adj region (s.val.next m c) v := by
        intro m
        cases hm : advance adj region s.val.config m with
        | none => exact ⟨.dead, by simp⟩
        | some c =>
          have step : Step adj region s.val (s.val.next m c) := .choose h hm
          obtain ⟨v, hv⟩ := ih ⟨_, (step_nodup_and_decreases adj region s.property step).1⟩ step
          exact ⟨v, by simp only [Option.some.injEq]; rintro _ rfl; exact hv⟩
      let f := fun m => Classical.choose (children m)
      have hf := fun m => Classical.choose_spec (children m)
      let rest := placementValues adj region s.val.config f
      let v := extremum s.val.config.turn (f .pass) rest
      refine ⟨v, .choose h hf ?_ ?_⟩
      · rcases List.mem_cons.mp (extremum_attains s.val.config.turn (f .pass) rest) with he | he
        · obtain ⟨c, hc⟩ := pass_always_legal adj region s.val.config
          exact ⟨.pass, c, hc, he.symm⟩
        · obtain ⟨q, c, hc, eq⟩ := (mem_placementValues adj region).mp he
          exact ⟨.play q, c, hc, eq⟩
      · intro m c hm
        apply extremum_bounds
        cases m with
        | pass => exact List.mem_cons_self
        | play q => exact List.mem_cons_of_mem _ ((mem_placementValues adj region).mpr ⟨q, c, hm, rfl⟩)

theorem solved_unique {s : State (Fin n)} {v w : Value}
    (one : Solved adj region s v) (another : Solved adj region s w) : v = w := by
  induction one generalizing w with
  | finish h =>
    cases another with
    | finish hh => exact Inspection.finish.inj (h.symm.trans hh)
    | retire hh _ | choose hh _ _ _ => rw [h] at hh; contradiction
  | retire h _ ih =>
    cases another with
    | finish hh | choose hh _ _ _ => rw [h] at hh; contradiction
    | retire hh child =>
      cases Inspection.continue.inj (h.symm.trans hh)
      exact ih child
  | @choose s v f h _ attain bound ih =>
    cases another with
    | finish hh | retire hh _ => rw [h] at hh; contradiction
    | @choose _ _ g _ sub attain₂ bound₂ =>
      obtain ⟨m, c, hm, hv⟩ := attain
      obtain ⟨k, d, hk, hw⟩ := attain₂
      have same := fun l b hl => ih l b hl (sub l b hl)
      have a : Preferred s.config.turn v w := by
        rw [← hw, ← same k d hk]
        exact bound k d hk
      have b : Preferred s.config.turn w v := by
        rw [← hv, same m c hm]
        exact bound₂ m c hm
      cases ht : s.config.turn with
      | attack => exact Std.le_antisymm (α := Value) (by simpa [Preferred, ht] using a) (by simpa [Preferred, ht] using b)
      | defense => exact Std.le_antisymm (α := Value) (by simpa [Preferred, ht] using b) (by simpa [Preferred, ht] using a)

def OptimalMove (s : State (Fin n)) (v : Value) (m : Move (Fin n)) : Prop :=
  ∃ c, advance adj region s.config m = some c ∧ Solved adj region (s.next m c) v

theorem optimal_move_exists {s : State (Fin n)} {v : Value}
    (h : inspect adj region s = .choose) (solved : Solved adj region s v) :
    ∃ m, OptimalMove adj region s v m := by
  cases solved with
  | finish hh | retire hh _ => rw [h] at hh; contradiction
  | choose _ children attain _ =>
    obtain ⟨m, c, hm, eq⟩ := attain
    exact ⟨m, c, hm, eq ▸ children m c hm⟩

theorem everywhere_unique (s : SearchState n) : ∃ v, Solved adj region s.val v ∧
    ∀ w, Solved adj region s.val w → w = v := by
  obtain ⟨v, hv⟩ := solved_exists adj region s
  exact ⟨v, hv, fun _ hw => solved_unique adj region hw hv⟩

/-- A line whose moves all attain the same minimax value and which ends
at a game terminal. Automatic transitions contribute no move. -/
inductive OptimalLine : State (Fin n) → Value → List (Move (Fin n)) → Prop
  | finish {s v} : inspect adj region s = .finish v → OptimalLine s v []
  | retire {s u v line} : inspect adj region s = .continue u →
      OptimalLine u v line → OptimalLine s v line
  | play {s c v m line} : inspect adj region s = .choose →
      advance adj region s.config m = some c → Solved adj region s v →
      OptimalLine (s.next m c) v line → OptimalLine s v (m :: line)

theorem solved_has_optimal_line {s : State (Fin n)} {v : Value} (h : Solved adj region s v) :
    ∃ line, OptimalLine adj region s v line := by
  induction h with
  | finish endRule => exact ⟨[], .finish endRule⟩
  | retire transition _ ih =>
    obtain ⟨line, hl⟩ := ih
    exact ⟨line, .retire transition hl⟩
  | choose legal children attained bounds ih =>
    obtain ⟨m, c, hm, eq⟩ := attained
    obtain ⟨line, hl⟩ := ih m c hm
    exact ⟨m :: line, .play legal hm (.choose legal children ⟨m, c, hm, eq⟩ bounds) (eq ▸ hl)⟩

noncomputable def problemValue (p : Problem adj) : Value :=
  Classical.choose (solved_exists adj p.region ⟨root p, root_nodup adj p⟩)

theorem problem_value_solved (p : Problem adj) :
    Solved adj p.region (root p) (problemValue adj p) :=
  Classical.choose_spec (solved_exists adj p.region ⟨root p, root_nodup adj p⟩)

noncomputable def bestMoves (p : Problem adj) : List (Move (Fin n)) := by
  classical
  exact match inspect adj p.region (root p) with
    | .choose => (.pass :: (List.finRange n).map Move.play).filter fun m =>
        decide (OptimalMove adj p.region (root p) (problemValue adj p) m)
    | _ => []

theorem best_moves_exact (p : Problem adj) (m : Move (Fin n)) :
    m ∈ bestMoves adj p ↔ inspect adj p.region (root p) = .choose ∧
      OptimalMove adj p.region (root p) (problemValue adj p) m := by
  classical
  unfold bestMoves
  split
  · have all : m ∈ (Move.pass :: (List.finRange n).map Move.play) := by
      cases m <;> simp [List.mem_finRange]
    simp [*]
  · rename_i h
    have no : inspect adj p.region (root p) ≠ .choose := by
      intro yes
      exact h yes
    simp [no]

/-- The opponent may take any legal move. The indicated side follows its policy
on the full state, which contains the information used by the history rules. -/
inductive Guided (side : Side) (policy : State (Fin n) → Move (Fin n)) : State (Fin n) → Value → Prop
  | finish {s v} : inspect adj region s = .finish v → Guided side policy s v
  | retire {s u v} : inspect adj region s = .continue u → Guided side policy u v → Guided side policy s v
  | play {s c m v} : inspect adj region s = .choose → advance adj region s.config m = some c →
      (s.config.turn = side → m = policy s) → Guided side policy (s.next m c) v → Guided side policy s v

noncomputable def optimalPolicy (s : State (Fin n)) : Move (Fin n) := by
  classical
  exact if h : ∃ m v, inspect adj region s = .choose ∧ Solved adj region s v ∧
      OptimalMove adj region s v m then Classical.choose h else .pass

theorem policy_optimal {s : State (Fin n)} {v : Value}
    (turnChoice : inspect adj region s = .choose) (solved : Solved adj region s v) :
    OptimalMove adj region s v (optimalPolicy adj region s) := by
  classical
  obtain ⟨m, hm⟩ := optimal_move_exists adj region turnChoice solved
  have h : ∃ m w, inspect adj region s = .choose ∧ Solved adj region s w ∧ OptimalMove adj region s w m :=
    ⟨m, v, turnChoice, solved, hm⟩
  obtain ⟨w, _, hw, opt⟩ := Classical.choose_spec h
  rw [solved_unique adj region hw solved] at opt
  unfold optimalPolicy
  rw [dite_eq_left h]
  exact opt

theorem policy_legal {s : SearchState n} (c : inspect adj region s.val = .choose) :
    ∃ u, advance adj region s.val.config (optimalPolicy adj region s.val) = some u := by
  obtain ⟨v, hv⟩ := solved_exists adj region s
  obtain ⟨u, hu, _⟩ := policy_optimal adj region c hv
  exact ⟨u, hu⟩

theorem solved_choice_bounds {s : State (Fin n)} {v w : Value} {m : Move (Fin n)}
    {c : Config (Fin n)} (choice : inspect adj region s = .choose)
    (next : advance adj region s.config m = some c)
    (best : Solved adj region s v) (child : Solved adj region (s.next m c) w) :
    Preferred s.config.turn v w := by
  cases best with
  | finish endEq | retire endEq _ => rw [choice] at endEq; contradiction
  | choose _ children _ bound =>
    rw [← solved_unique adj region (children m c next) child]
    exact bound m c next

theorem policy_guarantees (side : Side) {s : State (Fin n)} {w : Value}
    (run : Guided adj region side (optimalPolicy adj region) s w)
    {v : Value} (best : Solved adj region s v) : Preferred side w v := by
  induction run generalizing v with
  | finish endEq =>
    rw [solved_unique adj region best (.finish endEq)]
    exact preferred_refl side _
  | retire moved _ ih =>
    cases best with
    | finish h | choose h _ _ _ => rw [moved] at h; contradiction
    | retire same child =>
      cases Inspection.continue.inj (moved.symm.trans same)
      exact ih child
  | @play s c m w choose legal follows _ ih =>
    by_cases turn : s.config.turn = side
    · obtain ⟨d, hd, solved⟩ := policy_optimal adj region choose best
      rw [← follows turn, legal, Option.some.injEq] at hd
      subst d
      rw [← follows turn] at solved
      exact ih solved
    · have opponents : ∀ x y, Preferred s.config.turn x y → Preferred side y x := by
        cases side <;> cases ht : s.config.turn <;> simp_all [Preferred]
      cases best with
      | finish endEq | retire endEq _ => rw [choose] at endEq; contradiction
      | choose _ children _ bound =>
        exact preferred_trans (ih (children m c legal)) (opponents _ _ (bound m c legal))

/-- Strategies may read all previously chosen moves, including moves before
an automatic phase change. The most recent move is at the head of the list. -/
abbrev Policy (n : Nat) := List (Move (Fin n)) → State (Fin n) → Move (Fin n)

def LegalPolicy (f : Policy n) : Prop :=
  ∀ past (s : SearchState n), inspect adj region s.val = .choose →
    ∃ c, advance adj region s.val.config (f past s.val) = some c

def selectPolicy (a d : Policy n) (past : List (Move (Fin n))) (s : State (Fin n)) : Move (Fin n) :=
  match s.config.turn with
  | .attack => a past s
  | .defense => d past s

/-- Terminal outcome of a play when both players have chosen pure policies. -/
inductive Paired (attack defense : Policy n) : List (Move (Fin n)) → State (Fin n) → Value → Prop
  | finish {past s v} : inspect adj region s = .finish v → Paired attack defense past s v
  | retire {past s u v} : inspect adj region s = .continue u →
      Paired attack defense past u v → Paired attack defense past s v
  | play {past s c v} : inspect adj region s = .choose →
      advance adj region s.config (selectPolicy attack defense past s) = some c →
      Paired attack defense (selectPolicy attack defense past s :: past)
        (s.next (selectPolicy attack defense past s) c) v → Paired attack defense past s v

theorem paired_exists {a d : Policy n} (atk : LegalPolicy adj region a) (defn : LegalPolicy adj region d)
    (past : List (Move (Fin n))) (s : SearchState n) : ∃ v, Paired adj region a d past s.val v := by
  induction s using (finite_play adj region).induction generalizing past with
  | h s ih =>
    cases hs : inspect adj region s.val with
    | finish v => exact ⟨v,.finish hs⟩
    | «continue» u =>
      have step : Step adj region s.val u := .retire hs
      obtain ⟨v,hv⟩ := ih ⟨u,(step_nodup_and_decreases adj region s.property step).1⟩ step past
      exact ⟨v,.retire hs hv⟩
    | choose =>
      let m := selectPolicy a d past s.val
      have legal : ∃ c, advance adj region s.val.config m = some c := by
        cases ht : s.val.config.turn with
        | attack => simpa [m,selectPolicy,ht] using atk past s hs
        | defense => simpa [m,selectPolicy,ht] using defn past s hs
      obtain ⟨c,hc⟩ := legal
      have step : Step adj region s.val (s.val.next m c) := .choose hs hc
      obtain ⟨v,hv⟩ := ih ⟨_,(step_nodup_and_decreases adj region s.property step).1⟩ step (m :: past)
      exact ⟨v,.play hs hc hv⟩

theorem paired_unique {a d : Policy n} {past : List (Move (Fin n))} {s : State (Fin n)} {v w : Value}
    (first : Paired adj region a d past s v) (second : Paired adj region a d past s w) : v = w := by
  induction first generalizing w with
  | finish h =>
    cases second with
    | finish z => exact Inspection.finish.inj (h.symm.trans z)
    | retire z _ | play z _ _ => rw [h] at z; contradiction
  | retire h _ ih =>
    cases second with
    | finish z | play z _ _ => rw [h] at z; contradiction
    | retire z sub =>
      cases Inspection.continue.inj (h.symm.trans z)
      exact ih sub
  | play h legal _ ih =>
    cases second with
    | finish z | retire z _ => rw [h] at z; contradiction
    | play _ legal' sub =>
      cases Option.some.inj (legal.symm.trans legal')
      exact ih sub

theorem paired_guided {a d : Policy n} {past : List (Move (Fin n))} {s : State (Fin n)} {v : Value}
    (side : Side) (policy : State (Fin n) → Move (Fin n))
    (own : ∀ h w, (match side with | .attack => a h w | .defense => d h w) = policy w)
    (paired : Paired adj region a d past s v) :
    Guided adj region side policy s v := by
  induction paired with
  | finish h => exact .finish h
  | retire h _ ih => exact .retire h ih
  | @play past s _ _ ch legal _ ih =>
    exact .play ch legal (by intro turn; cases side <;> simp only [selectPolicy,turn] <;> exact own past s) ih

theorem optimal_policy_is_legal : LegalPolicy adj region (fun _ => optimalPolicy adj region) :=
  fun _ _ => policy_legal adj region

/-- Both sides' optimal policies guarantee the minimax value against arbitrary
pure legal policies of their opponent. -/
theorem root_saddle (p : Problem adj) (a d : Policy n)
    (atk : LegalPolicy adj p.region a) (defn : LegalPolicy adj p.region d) :
    (∃ v, Paired adj p.region (fun _ => optimalPolicy adj p.region) d [] (root p) v ∧
      v ≤ problemValue adj p) ∧
    (∃ w, Paired adj p.region a (fun _ => optimalPolicy adj p.region) [] (root p) w ∧
      problemValue adj p ≤ w) := by
  let initial : SearchState n := ⟨root p,root_nodup adj p⟩
  have optimalIsLegal := optimal_policy_is_legal adj p.region
  obtain ⟨v,hv⟩ := paired_exists adj p.region optimalIsLegal defn [] initial
  obtain ⟨w,hw⟩ := paired_exists adj p.region atk optimalIsLegal [] initial
  have solved := problem_value_solved adj p
  have ga := paired_guided adj p.region .attack _ (by intros; rfl) hv
  have gd := paired_guided adj p.region .defense _ (by intros; rfl) hw
  exact ⟨⟨v,hv,policy_guarantees adj p.region .attack ga solved⟩,
    ⟨w,hw,policy_guarantees adj p.region .defense gd solved⟩⟩

end Golver.TsumegoSpec
