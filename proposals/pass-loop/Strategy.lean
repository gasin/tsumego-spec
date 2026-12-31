import ModelV2

/- Pure policies may use the full move history. The auxiliary adjudication
   is part of the terminal score, not an extra move by either policy. -/
namespace Golver.TsumegoSpec.V2

variable {n : Nat} (adj : Fin n → Fin n → Prop) (region : PointSet (Fin n))

def Legal (f : Policy n) : Prop :=
  ∀ past (s : SearchState n), outcome adj region s.val = none →
    ∃ c, advance adj region s.val.config (f past s.val) = some c

-- Both editions use the same first-revisit tree. Apply the edition's
-- ranking at every terminal, before taking any minima or maxima.
namespace Ranked
variable (rank : Score → Key)

inductive Paired (a d : Policy n) : List (Move (Fin n)) → State (Fin n) → Key → Prop
  | finish {past s v} : outcome adj region s = some v → Paired a d past s (rank v)
  | play {past s c v} : outcome adj region s = none →
      advance adj region s.config (selectPolicy a d past s) = some c →
      Paired a d (selectPolicy a d past s :: past) (s.next (selectPolicy a d past s) c) v →
      Paired a d past s v

theorem paired_exists {a d : Policy n} (ha : Legal adj region a) (hd : Legal adj region d)
    (past : List (Move (Fin n))) (s : SearchState n) : ∃ v, Paired adj region rank a d past s.val v := by
  induction s using (finite_play adj region).induction generalizing past with
  | h s ih =>
    cases hs : outcome adj region s.val with
    | some v => exact ⟨_, .finish hs⟩
    | none =>
      let m := selectPolicy a d past s.val
      have legal : ∃ c, advance adj region s.val.config m = some c := by
        cases ht : s.val.config.turn with
        | attack => simpa [m, selectPolicy, ht] using ha past s hs
        | defense => simpa [m, selectPolicy, ht] using hd past s hs
      obtain ⟨c,hc⟩ := legal
      have step : Step adj region s.val (s.val.next m c) := play_step adj region (.move hs hc)
      obtain ⟨v,hv⟩ := ih ⟨_,(step_nodup_and_decreases adj region s.property step).1⟩ step (m :: past)
      exact ⟨v, .play hs hc hv⟩

theorem paired_unique {a d : Policy n} {past : List (Move (Fin n))} {s : State (Fin n)} {v w : Key}
    (first : Paired adj region rank a d past s v) (second : Paired adj region rank a d past s w) : v = w := by
  induction first generalizing w with
  | finish h =>
    cases second with
    | finish z => exact congrArg rank (Option.some.inj (h.symm.trans z))
    | play z _ _ => rw [h] at z; contradiction
  | play h legal _ ih =>
    cases second with
    | finish z => rw [h] at z; contradiction
    | play _ legal' sub =>
      cases Option.some.inj (legal.symm.trans legal')
      exact ih sub

def Attains (s : State (Fin n)) (m : Move (Fin n)) : Prop :=
  ∃ c v, advance adj region s.config m = some c ∧
    Solves adj region rank s v ∧ Solves adj region rank (s.next m c) v

noncomputable def best : Policy n := by
  classical
  exact fun _ s => if h : ∃ m, Attains adj region rank s m then h.choose else .pass

theorem best_attains {s : State (Fin n)} {v : Key} (sol : Solves adj region rank s v)
    (active : outcome adj region s = none) (past : List (Move (Fin n))) :
    ∃ c, advance adj region s.config (best adj region rank past s) = some c ∧
      Solves adj region rank (s.next (best adj region rank past s) c) v := by
  classical
  have ex : ∃ m, Attains adj region rank s m := by
    cases sol with
    | finish h => rw [h] at active; contradiction
    | choose h children hit bound =>
      obtain ⟨m,c,hm,rfl⟩ := hit
      exact ⟨m,c,_,hm,.choose h children ⟨m,c,hm,rfl⟩ bound, children m c hm⟩
  simp only [best, dite_eq_left ex]
  obtain ⟨c,w,hm,hw,sub⟩ := ex.choose_spec
  rw [unique_value adj region rank sol hw]
  exact ⟨c,hm,sub⟩

theorem best_legal : Legal adj region (best adj region rank) := by
  intro past s active
  obtain ⟨_,sol⟩ := exists_value adj region rank s
  obtain ⟨c,hc,_⟩ := best_attains adj region rank sol active past
  exact ⟨c,hc⟩

-- At our own move the child has the same value. At an opponent move
-- the bound can only improve in our direction.
theorem guarantee (side : Side) {a d : Policy n}
    (own : (match side with | .attack => a | .defense => d) = best adj region rank)
    {past : List (Move (Fin n))} {s : State (Fin n)} {u v : Key}
    (played : Paired adj region rank a d past s u) (sol : Solves adj region rank s v) :
    prefers side u v := by
  induction played generalizing v with
  | finish h =>
    rw [← unique_value adj region rank (.finish h) sol]
    cases side <;> exact Std.le_refl _
  | @play past s c u h legal _ ih =>
    by_cases me : s.config.turn = side
    · have eq : selectPolicy a d past s = best adj region rank past s := by
        cases side <;> simp only [selectPolicy, me] <;> rw [← own]
      obtain ⟨k,hk,sub⟩ := best_attains adj region rank sol h past
      rw [← eq] at hk sub
      cases Option.some.inj (legal.symm.trans hk)
      exact ih sub
    · cases sol with
      | finish hh => rw [h] at hh; contradiction
      | choose _ children _ bound =>
        have sub := ih (children _ _ legal)
        have step := bound _ _ legal
        cases side <;> cases ht : s.config.turn <;> simp [ht, prefers] at me sub step ⊢
        · exact Std.le_trans sub step
        · exact Std.le_trans step sub

/-- A single pair of policies attains the value at every valid state,
    even against opponents who condition on the entire move history. -/
theorem saddle (s : SearchState n) (past : List (Move (Fin n))) {v : Key}
    (sol : Solves adj region rank s.val v) :
    let opt := best adj region rank
    Paired adj region rank opt opt past s.val v ∧
    (∀ d, Legal adj region d → ∃ u, Paired adj region rank opt d past s.val u ∧ u ≤ v) ∧
    (∀ a, Legal adj region a → ∃ w, Paired adj region rank a opt past s.val w ∧ v ≤ w) := by
  have ok := best_legal adj region rank
  obtain ⟨u,hu⟩ := paired_exists adj region rank ok ok past s
  have eq : u = v := Std.le_antisymm (guarantee adj region rank .attack rfl hu sol)
    (guarantee adj region rank .defense rfl hu sol)
  refine ⟨eq ▸ hu, ?_, ?_⟩
  · intro d hd
    obtain ⟨w,hw⟩ := paired_exists adj region rank ok hd past s
    exact ⟨w,hw,guarantee adj region rank .attack rfl hw sol⟩
  · intro a ha
    obtain ⟨w,hw⟩ := paired_exists adj region rank ha ok past s
    exact ⟨w,hw,guarantee adj region rank .defense rfl hw sol⟩

theorem root_saddle (p : Problem adj) :
    let opt := best adj p.region rank
    ∃ v, Solves adj p.region rank (root p) v ∧ Paired adj p.region rank opt opt [] (root p) v ∧
      (∀ d, Legal adj p.region d → ∃ u, Paired adj p.region rank opt d [] (root p) u ∧ u ≤ v) ∧
      (∀ a, Legal adj p.region a → ∃ w, Paired adj p.region rank a opt [] (root p) w ∧ v ≤ w) := by
  obtain ⟨v,hv,_⟩ := root_value adj rank p
  exact ⟨v,hv,saddle adj p.region rank ⟨root p,root_nodup adj p⟩ [] hv⟩

end Ranked

theorem root_saddle (p : Problem adj) :
    let opt := Ranked.best adj p.region Score.key
    ∃ v, Ranked.Solves adj p.region Score.key (root p) v ∧ Ranked.Paired adj p.region Score.key opt opt [] (root p) v ∧
      (∀ d, Legal adj p.region d → ∃ u, Ranked.Paired adj p.region Score.key opt d [] (root p) u ∧ u ≤ v) ∧
      (∀ a, Legal adj p.region a → ∃ w, Ranked.Paired adj p.region Score.key a opt [] (root p) w ∧ v ≤ w) :=
  Ranked.root_saddle adj Score.key p

end Golver.TsumegoSpec.V2
