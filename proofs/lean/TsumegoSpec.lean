import TsumegoSpecBoard

namespace Golver.TsumegoSpec

inductive Event where
  | minus | plus
  deriving DecidableEq, Repr

def Event.value : Event → Int
  | .minus => -1
  | .plus => 1

def Side.event : Side → Event
  | .attack => .minus
  | .defense => .plus

abbrev Word := List Event

def Word.total (w : Word) : Int := (w.map Event.value).sum

inductive Trace where
  | finite (stem : Word)
  | periodic (stem period : Word) (nonempty : period ≠ []) (balanced : Word.total period = 0)

def Trace.append (trace : Trace) (e : Option Event) : Trace :=
  match trace, e with
  | .finite u, some a => .finite (u ++ [a])
  | _, _ => trace

def Trace.close (trace : Trace) (v : Word) (balance : Word.total v = 0) : Trace :=
  match trace with
  | .finite w => if h : v = [] then .finite w else .periodic (w.take (w.length - v.length)) v h balance
  | .periodic .. => trace

/-- n, S_n, A_n, B_n, where A and B are successive prefix sums of S. -/
structure Moments where
  n : Nat := 0
  s : Int := 0
  a : Int := 0
  b : Int := 0

def Moments.step (m : Moments) (e : Event) : Moments :=
  let s := m.s + e.value
  let a := m.a + s
  ⟨m.n + 1, s, a, m.b + a⟩

def moments (u : Word) (initial : Moments := {}) : Moments := u.foldl Moments.step initial

theorem moments_append (u v : Word) (m : Moments) :
    moments (u ++ v) m = moments v (moments u m) := by simp [moments, List.foldl_append]

def Trace.coeffs : Trace → Rat × Rat
  | .finite u =>
    let m := moments u
    (m.s, m.a - (m.n : Rat) * m.s)
  | .periodic u v _ _ =>
    let m := moments u
    let n := moments v m
    let len : Rat := (v.length : Rat)
    let mu : Rat := (n.a - m.a : Int) / len
    (mu, (n.b - m.b : Int) / len - mu * ((m.n : Rat) + (len + 1) / 2))

inductive Value where
  | dead
  | ko (passMean koMean passBias koBias : Rat)
  | alive
  deriving DecidableEq, Repr

def Value.key : Value → List Rat
  | .dead => [0]
  | .ko p k bp bk => [1, p, k, bp, bk]
  | .alive => [2]

instance : LE Value := ⟨fun a b => a.key ≤ b.key⟩

theorem Value.key_injective {a b : Value} : a.key = b.key → a = b := by
  cases a <;> cases b <;> simp [Value.key] <;> (try decide) <;> grind

instance : Std.IsLinearOrder Value where
  le_refl x := Std.le_refl (a := Value.key x)
  le_trans _ _ _ ab bc := Std.le_trans (α := List Rat) ab bc
  le_antisymm _ _ ab ba := Value.key_injective (Std.le_antisymm (α := List Rat) ab ba)
  le_total x y := Std.le_total (a := Value.key x) (b := Value.key y)

instance : DecidableLE Value := fun a b => inferInstanceAs (Decidable (a.key ≤ b.key))

def valuation (p k : Trace) : Value :=
  let (pm, pb) := p.coeffs
  let (km, kb) := k.coeffs
  .ko pm km pb kb

variable {X : Type}

inductive Move (X : Type) where
  | pass
  | play (point : X)
  deriving DecidableEq, Repr

structure Config (X : Type) where
  board : Board X
  turn : Side
  ban : PointSet X
  passOn : Bool
  koOn : Bool
  targets : PointSet X

noncomputable instance : DecidableEq (Config X) := fun _ _ => Classical.propDecidable _

inductive Resource where
  | pass | ko

def Config.enabled (c : Config X) : Resource → Bool
  | .pass => c.passOn
  | .ko => c.koOn

structure Entry (X : Type) where
  config : Config X
  move : Move X
  passEvent : Option Event
  koEvent : Option Event

def Entry.project (e : Entry X) : Resource → Option Event
  | .pass => e.passEvent
  | .ko => e.koEvent

def Entry.record (c : Config X) (m : Move X) : Entry X :=
  match m with
  | .pass => ⟨c, m, if c.passOn then some c.turn.event else none, none⟩
  | .play q => ⟨c, m, none, if c.ban q then some c.turn.other.event else none⟩

structure State (X : Type) where
  config : Config X
  epoch : List (Entry X)
  passTrace : Trace
  koTrace : Trace

def State.trace (s : State X) : Resource → Trace
  | .pass => s.passTrace
  | .ko => s.koTrace

def State.seen (s : State X) : List (Config X) := s.epoch.map Entry.config

def root {adj : X → X → Prop} (i : Problem adj) : State X :=
  ⟨⟨i.board, i.turn, fun _ => false, true, true, i.goals⟩, [], .finite [], .finite []⟩

variable [DecidableEq X] (adj : X → X → Prop) (region : PointSet X)

noncomputable def advance (c : Config X) : Move X → Option (Config X)
  | .pass => some { c with turn := c.turn.other, ban := fun _ => false }
  | .play q => by
    classical
    exact if c.ban q && !c.koOn then none else
      (place adj region c.board c.turn q).map fun b =>
        { c with
          board := b
          turn := c.turn.other
          ban := fun r => decide (place adj region b c.turn.other r = some c.board)
          targets := remain c.targets b }

def appendIf (on : Bool) (trace : Trace) (event : Option Event) : Trace :=
  if on then trace.append event else trace

def State.next (s : State X) (m : Move X) (c : Config X) : State X :=
  let e := Entry.record s.config m
  ⟨c, s.epoch ++ [e], appendIf s.config.passOn s.passTrace e.passEvent,
    appendIf s.config.koOn s.koTrace e.koEvent⟩

noncomputable def boardEnd (c : Config X) : Option Value := by
  classical
  exact if (∀ q, c.targets q = false) then some .dead
    else if (∃ g, c.targets g = true ∧ UnconditionallyLives adj region c.board g)
      then some .alive else none

noncomputable def repeatIndex (s : State X) : Nat := by
  classical
  exact s.epoch.findIdx (fun e => decide (e.config = s.config))

noncomputable def lap (s : State X) : List (Entry X) := s.epoch.drop (repeatIndex s)

def project (r : Resource) (h : List (Entry X)) : Word := h.filterMap (fun e => e.project r)

def closed (s : State X) (r : Resource) (v : Word) (h : Word.total v = 0) : Trace :=
  if s.config.enabled r then (s.trace r).close v h else s.trace r

def off (s : State X) : Resource → Trace → State X
  | .pass, trace => { s with config := { s.config with passOn := false }, epoch := [], passTrace := trace }
  | .ko, trace => { s with config := { s.config with koOn := false }, epoch := [], koTrace := trace }

noncomputable def adjudicate (s : State X) : Value ⊕ State X := by
  classical
  let cycle := lap s
  let p := project .pass cycle
  let k := project .ko cycle
  exact if hp : p.total = 0 then
    if hk : k.total = 0 then
      if k ≠ [] then
        .inl (valuation (closed s .pass p hp) (closed s .ko k hk))
      else if ¬ cycle.any (fun e => match e.move with | .pass => true | _ => false) then
        .inl .alive
      else if s.config.passOn then .inr (off s .pass (closed s .pass p hp))
      else if s.config.koOn then .inr (off s .ko (closed s .ko k hk))
      else .inl .alive
    else .inl (if k.total < 0 then .dead else .alive)
  else .inl (if p.total < 0 then .dead else .alive)

inductive Inspection (X : Type) where
  | finish (value : Value)
  | continue (state : State X)
  | choose

noncomputable def inspect (s : State X) : Inspection X := by
  classical
  exact match boardEnd adj region s.config with
  | some w => .finish w
  | none =>
    if s.config ∈ s.seen then
      match adjudicate s with
      | .inl w => .finish w
      | .inr state => .continue state
    else .choose

inductive Step : State X → State X → Prop
  | retire {s u} : inspect adj region s = .continue u → Step s u
  | choose {s c m} : inspect adj region s = .choose →
      advance adj region s.config m = some c → Step s (s.next m c)

theorem pass_always_legal (c : Config X) : ∃ d, advance adj region c .pass = some d := ⟨_, rfl⟩

theorem turn_changes {c d : Config X} {m : Move X}
    (h : advance adj region c m = some d) : d.turn = c.turn.other := by
  classical
  cases m with
  | pass =>
    simp only [advance, Option.some.injEq] at h
    subst d
    rfl
  | play q =>
    simp only [advance] at h
    split at h
    · contradiction
    · cases hp : place adj region c.board c.turn q <;> simp [hp] at h
      simp [← h]

theorem config_flags_preserved {c d : Config X} {m : Move X}
    (h : advance adj region c m = some d) (r : Resource) :
    d.enabled r = c.enabled r := by
  classical
  cases m with
  | pass =>
    simp only [advance, Option.some.injEq] at h
    subst d
    rfl
  | play q =>
    simp only [advance] at h
    split at h
    · contradiction
    · cases hp : place adj region c.board c.turn q <;> simp [hp] at h
      cases r <;> simp [← h, Config.enabled]

theorem targets_never_revive {c d : Config X} {m : Move X} {g : X}
    (h : advance adj region c m = some d) (alive : d.targets g = true) : c.targets g = true := by
  classical
  cases m with
  | pass =>
    simp only [advance, Option.some.injEq] at h
    subst d
    exact alive
  | play q =>
    simp only [advance] at h
    split at h
    · contradiction
    · cases hp : place adj region c.board c.turn q <;> simp [hp] at h
      rw [← h] at alive
      exact remain_subset alive

theorem choose_unseen {s : State X} (ch : inspect adj region s = .choose) :
    s.config ∉ s.seen := by
  classical
  unfold inspect at ch
  split at ch
  · contradiction
  · split at ch
    · split at ch <;> contradiction
    · assumption

theorem continue_off {s u : State X} (h : inspect adj region s = .continue u) :
    (s.config.passOn = true ∧ ∃ trace, u = off s .pass trace) ∨
      (s.config.koOn = true ∧ ∃ trace, u = off s .ko trace) := by
  classical
  unfold inspect at h
  split at h
  · contradiction
  · split at h
    · rename_i hit
      split at h
      · contradiction
      · rename_i decision eq
        simp only [Inspection.continue.injEq] at h
        subst u
        dsimp [adjudicate] at eq
        split at eq
        · split at eq
          · split at eq
            · contradiction
            · split at eq
              · contradiction
              · split at eq
                · exact Or.inl ⟨by assumption, _, (Sum.inr.inj eq).symm⟩
                · split at eq
                  · exact Or.inr ⟨by assumption, _, (Sum.inr.inj eq).symm⟩
                  · contradiction
          · contradiction
        · contradiction
    · contradiction

theorem disabled_stays_frozen {s u : State X} (h : Step adj region s u)
    (r : Resource) (disabled : s.config.enabled r = false) :
    u.config.enabled r = false ∧ u.trace r = s.trace r := by
  cases h with
  | retire hj =>
    rcases continue_off adj region hj with ⟨active, t, rfl⟩ | ⟨active, t, rfl⟩ <;>
      cases r <;> simp_all [Config.enabled, State.trace, off]
  | choose _ legal =>
    have flags := config_flags_preserved adj region legal r
    cases r <;> simp_all [State.next, State.trace, Config.enabled, appendIf]

omit [DecidableEq X] in
theorem first_revisit {s : State X} (h : s.config ∈ s.seen) :
    ∃ bound : repeatIndex s < s.epoch.length,
      (s.epoch[repeatIndex s]'bound).config = s.config ∧
      ∀ j (before : j < repeatIndex s), (s.epoch[j]'(Nat.lt_trans before bound)).config ≠ s.config := by
  classical
  obtain ⟨e, he, eq⟩ := List.mem_map.mp h
  have bound : repeatIndex s < s.epoch.length := by
    unfold repeatIndex
    apply List.findIdx_lt_length.mpr
    exact ⟨e, he, decide_eq_true eq⟩
  refine ⟨bound, ?_, ?_⟩
  · exact of_decide_eq_true (List.findIdx_getElem (w := bound))
  · intro j hj
    have hn := List.not_of_lt_findIdx hj
    exact of_decide_eq_false hn

def ActiveSuffix (s : State X) : Prop :=
  ∀ r, s.config.enabled r = true → ∃ u, s.trace r = .finite (u ++ project r s.epoch)

omit [DecidableEq X] in
theorem root_active_suffix {adj : X → X → Prop} (p : Problem adj) : ActiveSuffix (root p) := by
  intro r _
  cases r <;> exact ⟨[], rfl⟩

theorem suffix_invariant {s u : State X} (valid : ActiveSuffix s) (step : Step adj region s u) :
    ActiveSuffix u := by
  intro r active
  cases step with
  | retire auto =>
    rcases continue_off adj region auto with ⟨_, t, rfl⟩ | ⟨_, t, rfl⟩ <;> cases r
    · simp [off, Config.enabled] at active
    · obtain ⟨w, hw⟩ := valid .ko active
      exact ⟨w ++ project .ko s.epoch, by simpa [off, State.trace, project] using hw⟩
    · obtain ⟨w, hw⟩ := valid .pass active
      exact ⟨w ++ project .pass s.epoch, by simpa [off, State.trace, project] using hw⟩
    · simp [off, Config.enabled] at active
  | @choose c m _ legal =>
    have enabled := config_flags_preserved adj region legal r
    have wasOn : s.config.enabled r = true := enabled.symm.trans active
    obtain ⟨w, hw⟩ := valid r wasOn
    refine ⟨w, ?_⟩
    cases r
    · cases he : (Entry.record s.config m).passEvent <;>
        simp_all [State.next, State.trace, Config.enabled, appendIf, project,
          List.filterMap_append, Entry.project, Trace.append, List.append_assoc]
    · cases he : (Entry.record s.config m).koEvent <;>
        simp_all [State.next, State.trace, Config.enabled, appendIf, project,
          List.filterMap_append, Entry.project, Trace.append, List.append_assoc]

private theorem trace_close_append (u v : Word) (hv : v ≠ []) (balance : Word.total v = 0) :
    (Trace.finite (u ++ v)).close v balance = .periodic u v hv balance := by
  simp [Trace.close, hv]

omit [DecidableEq X] in
theorem close_uses_first_lap {s : State X} (valid : ActiveSuffix s) (r : Resource)
    (active : s.config.enabled r = true) (nonempty : project r (lap s) ≠ [])
    (balance : Word.total (project r (lap s)) = 0) :
    ∃ u, s.trace r = .finite (u ++ project r (lap s)) ∧
      closed s r (project r (lap s)) balance =
        .periodic u (project r (lap s)) nonempty balance := by
  obtain ⟨w, hw⟩ := valid r active
  let u := w ++ project r (s.epoch.take (repeatIndex s))
  have hword : s.trace r = .finite (u ++ project r (lap s)) := by
    rw [hw]
    have h := List.take_append_drop (repeatIndex s) s.epoch
    have eq := congrArg (project r) h
    change project r (s.epoch.take (repeatIndex s) ++ s.epoch.drop (repeatIndex s)) = _ at eq
    unfold project at eq
    rw [List.filterMap_append] at eq
    exact congrArg Trace.finite (by
      simpa only [u, project, lap, List.append_assoc] using congrArg (fun l => w ++ l) eq.symm)
  exact ⟨u, hword, by rw [closed, ite_eq_left active, hword, trace_close_append _ _ nonempty]⟩

-- These different presentations expand to the same infinite resource word.
example : (Trace.periodic [.plus] [.minus, .plus] (by decide) (by decide)).coeffs =
    (Trace.periodic [] [.plus, .minus] (by decide) (by decide)).coeffs := by decide +kernel

end Golver.TsumegoSpec
