import Deadline
import ModelV2

/- Specialize the deadline theorem to actual Go moves. The deadline is
   a characterization of the safety region S, not a parameter of δ. -/
namespace Golver.TsumegoSpec.V2.Expiry

open PassLoop PassLoop.Delta
open scoped Classical

variable {n : Nat} (adj : Fin n → Fin n → Prop) (region : PointSet (Fin n))

-- Only pass remains as a dummy action at a terminal. Its successor there
-- is the terminal itself. On an ongoing board a pass clears the ban.
noncomputable def options (c : Config (Fin n)) (pay : Bool) : List (Move (Fin n)) :=
  .pass :: ((List.finRange n).filter fun q =>
    (boardEnd adj region c).isNone && (!c.ban q || pay) &&
    (advance adj region c (.play q)).isSome).map Move.play

noncomputable def play (c : Config (Fin n)) (m : Move (Fin n)) : Config (Fin n) :=
  match boardEnd adj region c with
  | some _ => c
  | none => (advance adj region c m).getD c

theorem mem_play (c : Config (Fin n)) (b : Bool) (q : Fin n) :
    Move.play q ∈ options adj region c b ↔ boardEnd adj region c = none ∧
    (c.ban q = false ∨ b = true) ∧ ∃ y, advance adj region c (.play q) = some y := by
  simp [options, List.mem_finRange, Option.isSome_iff_exists, and_assoc]

noncomputable def model : Tsumego.Deadline.Game where
  State := Config (Fin n)
  Move := Move (Fin n)
  dead c := boardEnd adj region c = some .dead
  attack c := decide (c.turn = .attack)
  play := play adj region
  attacks c := options adj region c false
  replies := options adj region
  hasAttack _ := List.cons_ne_nil _ _
  hasReply _ _ := List.cons_ne_nil _ _
  extend c m h := by
    cases m with
    | pass => exact List.mem_cons_self
    | play q =>
      obtain ⟨hc, _, hq⟩ := (mem_play adj region c false q).mp h
      exact (mem_play adj region c true q).mpr ⟨hc, Or.inr rfl, hq⟩

def edge (c : Config (Fin n)) (b : Bool) (y : Config (Fin n)) : Prop :=
  y = passed c ∨ placements adj region c false y ∨
    (b = true ∧ placements adj region c true y)

theorem edge_iff {c : Config (Fin n)} (hc : boardEnd adj region c = none)
    (b : Bool) (y : Config (Fin n)) :
    edge adj region c b y ↔
      ∃ m : {m // m ∈ options adj region c b}, play adj region c m.val = y := by
  constructor
  · rintro (rfl | ⟨q,hq,hy⟩ | ⟨hb,q,hq,hy⟩)
    · exact ⟨⟨.pass, List.mem_cons_self⟩, by simp [play, hc, pass_exact]⟩
    · exact ⟨⟨.play q, (mem_play adj region c b q).mpr ⟨hc, Or.inl hq, y, hy⟩⟩,
        by simp [play, hc, hy]⟩
    · exact ⟨⟨.play q, (mem_play adj region c b q).mpr ⟨hc, Or.inr hb, y, hy⟩⟩,
        by simp [play, hc, hy]⟩
  · rintro ⟨⟨m, hm⟩, rfl⟩
    cases m with
    | pass => exact Or.inl (by simp [play, hc, pass_exact])
    | play q =>
      obtain ⟨_, h, z, hz⟩ := (mem_play adj region c b q).mp hm
      simp only [play, hc, hz, Option.getD_some]
      cases hq : c.ban q with
      | false => exact Or.inr (Or.inl ⟨q,hq,hz⟩)
      | true => exact Or.inr (Or.inr ⟨h.resolve_left (by simp [hq]),q,hq,hz⟩)

-- An Alive sink is padded in the run model, whereas the v2 predecessor
-- rejects it immediately. The extra self-loop contributes only on P itself.
theorem pre_iff (b : Bool) (P : Region (Config (Fin n))) (c : Config (Fin n)) :
    (model adj region).pre b P c ↔
      pre (arena (game adj region) false) b P c ∨ (boardEnd adj region c ≠ none ∧ P c) := by
  cases hc : boardEnd adj region c with
  | some v =>
    cases v <;> cases ht : c.turn <;>
      simp [Tsumego.Deadline.Game.pre, Tsumego.Deadline.Game.Attack, Tsumego.Deadline.Game.Reply,
        model, play, hc, ht, options, pre, arena, game]
  | none =>
    cases ht : c.turn with
    | attack =>
      have step : (∃ m : {m // m ∈ options adj region c false}, P (play adj region c m.val)) ↔
          ∃ y, edge adj region c false y ∧ P y := by
        simp only [edge_iff adj region hc]
        exact ⟨fun ⟨m,h⟩ => ⟨_,⟨m,rfl⟩,h⟩, fun ⟨_,⟨m,rfl⟩,h⟩ => ⟨m,h⟩⟩
      simpa [Tsumego.Deadline.Game.pre, Tsumego.Deadline.Game.Attack, model, pre, arena,
        game, ht, hc, edge] using step
    | defense =>
      have step : (∀ m : {m // m ∈ options adj region c b}, P (play adj region c m.val)) ↔
          ∀ y, edge adj region c b y → P y := by
        simp only [edge_iff adj region hc]
        exact ⟨fun h _ ⟨m,eq⟩ => eq ▸ h m, fun h m => h _ ⟨m,rfl⟩⟩
      simpa [Tsumego.Deadline.Game.pre, Tsumego.Deadline.Game.Reply, model, pre, arena,
        game, ht, hc, edge, or_assoc] using step

theorem F_eq : (model adj region).F = free (game adj region) := by
  let g := game adj region
  let m := model adj region
  funext c
  apply propext
  constructor
  · apply m.F_least (free g) _ c
    intro x hx
    rcases (pre_iff adj region false (free g) x).mp hx with h | h
    · rwa [attr_fixed] at h
    · exact h.2
  · intro h
    exact h m.F (fun x hx => m.F_closed x ((pre_iff adj region false m.F x).mpr (.inl hx)))

theorem F_iff (c : Config (Fin n)) :
    (model adj region).F c ↔ delta (game adj region) (enumeration n) c = some 0 := by
  rw [F_eq, delta_zero]

-- The absorbing self-loop cannot add an Alive board to a subset of F.
theorem pre_in_F (b : Bool) {P : Region (Config (Fin n))}
    (sub : Sub P (model adj region).F) (c : Config (Fin n)) :
    (model adj region).pre b P c ↔ pre (arena (game adj region) false) b P c := by
  rw [pre_iff]
  refine or_iff_left_of_imp ?_
  rintro ⟨terminal, hp⟩
  have hf := sub c hp
  rw [F_eq, free, ← attr_fixed] at hf
  cases hc : boardEnd adj region c with
  | none => exact (terminal hc).elim
  | some v => cases v <;> simp [pre, arena, game, hc] at hf ⊢

-- Every finite iterate, not just the limit, uses the book's predecessor.
theorem region_step_eq (k : Nat) :
    let m := model adj region
    m.region (k+1) = pre (arena (game adj region) false) true (m.region k) := by
  let m := model adj region
  have sub : Sub (m.region k) m.F :=
    fun c => m.region_anti c 0 k (Nat.zero_le k)
  exact funext fun c => propext (pre_in_F adj region true sub c)

theorem W_iff (c : Config (Fin n)) :
    (model adj region).W c ↔ ¬escape (game adj region) (enumeration n) c := by
  let m := model adj region
  rw [no_escape]
  constructor
  · intro hw
    have sub : Sub m.W m.F := fun _ h => h 0
    exact ⟨m.W, fun x h => (F_iff adj region x).mp (sub x h),
      fun x h => (pre_in_F adj region true sub x).mp (m.W_closed x h), hw⟩
  · rintro ⟨P,zero,closed,h⟩
    exact m.W_greatest P (fun x hx => (F_iff adj region x).mpr (zero x hx))
      (fun x hx => (pre_iff adj region true P x).mpr (.inl (closed x hx))) c h

theorem announced_iff (c : Config (Fin n)) :
    (model adj region).A c ↔ ¬escape (game adj region) (enumeration n) c :=
  ((model adj region).A_iff_W c).trans (W_iff adj region c)

-- All three quantifier orders characterize exactly the same auxiliary ruling.
theorem dead_iff {c : Config (Fin n)} (ongoing : boardEnd adj region c = none) :
    let d := (starts c).2
    let m := model adj region
    let r := PassLoop.Delta.adjudicate (game adj region) (enumeration n) (starts c).1 d
    (r = .dead ↔ m.A d) ∧ (r = .dead ↔ m.B d) ∧ (r = .dead ↔ m.StationaryWin d) := by
  have h := (auxiliary_cases adj region (paired adj region ongoing)).2.1
  have a := h.trans (announced_iff adj region (starts c).2).symm
  exact ⟨a, a.trans ((model adj region).A_iff_B _),
    a.trans ((model adj region).A_iff_stationary _)⟩

-- No conclusion about other laps or main-game strategies is needed.
theorem pass_loop_dead_iff (s : State (Fin n))
    (ongoing : boardEnd adj region s.config = none) (repeatAt : s.config ∈ s.seen)
    (balanced : (project .pass (lap s)).total = 0)
    (passes : project .pass (lap s) ≠ []) (freeLap : project .ko (lap s) = []) :
    outcome adj region s = some .dead ↔
      (model adj region).StationaryWin (starts s.config).2 := by
  rw [← (dead_iff adj region ongoing).2.2]
  have nilTotal : Word.total [] = 0 := rfl
  simp only [outcome, inspectWith, ongoing, repeatAt, ite_true]
  cases PassLoop.Delta.adjudicate (game adj region) (enumeration n)
      (starts s.config).1 (starts s.config).2 <;>
    simp [finishLap, balanced, passes, freeLap, nilTotal, valuation, extend]

theorem uniform :
    let m := model adj region
    ∃ p : m.Policy, ∀ c, ¬escape (game adj region) (enumeration n) c →
      ∀ k, m.Wins (m.stationary p) c k := by
  obtain ⟨p,h⟩ := (model adj region).uniform_policy
  exact ⟨p,fun c hc => h c ((announced_iff adj region c).mpr hc)⟩

-- The descending sequence starts in F. Counting its members gives a
-- finite test and, outside S, one finite deadline defeating every attack.
theorem bounded (xs : List (Config (Fin n))) (covers : ∀ c, c ∈ xs) :
    let m := model adj region
    let k := size xs m.F
    m.region k = m.region (k+1) ∧
    ∀ c, m.region k c ↔ ¬escape (game adj region) (enumeration n) c := by
  let m := model adj region
  let k := size xs m.F
  have eq : m.region k = m.region (k+1) :=
    stable xs covers m.region (fun i x => m.region_step i x)
      (fun _ h => congrArg (m.pre true) h) k (Nat.le_refl _)
  exact ⟨eq, fun x => (m.stable_at k (fun y => (congrFun eq y).mp) x).trans
    (announced_iff adj region x)⟩

theorem refutation (c : Config (Fin n)) (h : escape (game adj region) (enumeration n) c) :
    let m := model adj region
    let k := size (configs n) m.F
    ∃ d : m.Defense, ∀ a : m.Strategy, ∀ t, ¬m.dead (m.run a d c k [] t) := by
  let m := model adj region
  have bad := (bounded adj region (configs n) (mem_configs n)).2 c
  exact ⟨m.avoid, fun a => m.avoid_forever a c _ [] (fun hr => bad.mp hr h)⟩

theorem test_at_bound (xs : List (Config (Fin n))) (covers : ∀ c, c ∈ xs)
    (c : Config (Fin n)) :
    let m := model adj region
    (∃ a, m.Wins a c (size xs m.F)) ↔ m.StationaryWin c := by
  let m := model adj region
  exact (m.region_iff c _).symm.trans (((bounded adj region xs covers).2 c).trans
    ((announced_iff adj region c).symm.trans (m.A_iff_stationary c)))

end Golver.TsumegoSpec.V2.Expiry
