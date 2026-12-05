import TsumegoSpecSolution

namespace Golver.TsumegoSpec

variable {n : Nat}

def pointCount (r : PointSet (Fin n)) : Nat := (List.finRange n).countP r

private def distinct [DecidableEq α] : List α → List α
  | [] => []
  | a :: rest =>
    let d := distinct rest
    if a ∈ d then d else a :: d

private theorem mem_distinct [DecidableEq α] {a : α} {xs : List α} : a ∈ distinct xs ↔ a ∈ xs := by
  induction xs generalizing a with
  | nil => simp [distinct]
  | cons x xs ih =>
    simp only [distinct, List.mem_cons]
    by_cases h : x ∈ distinct xs
    · rw [ite_eq_left h,ih]
      have hx : x ∈ xs := (ih (a := x)).mp h
      constructor
      · exact Or.inr
      · rintro (rfl | h); exact hx; exact h
    · rw [ite_eq_right h,List.mem_cons,ih]

private theorem distinct_nodup [DecidableEq α] (xs : List α) : (distinct xs).Nodup := by
  induction xs with
  | nil => simp [distinct]
  | cons x xs ih =>
    simp only [distinct]
    split
    · exact ih
    · exact List.nodup_cons.mpr ⟨by assumption, ih⟩

noncomputable def validBoards (adj : Fin n → Fin n → Prop) : List (Board (Fin n)) := by
  classical
  exact distinct ((allBoards n).filter (fun b => decide (ValidBoard adj b)))

theorem validBoards_nodup (adj : Fin n → Fin n → Prop) : (validBoards adj).Nodup := by
  classical
  exact distinct_nodup _

theorem mem_validBoards {adj : Fin n → Fin n → Prop} {b : Board (Fin n)} :
    b ∈ validBoards adj ↔ ValidBoard adj b := by
  classical
  simp [validBoards, mem_distinct, mem_allBoards]

abbrev Subset (p q : PointSet (Fin n)) : Prop := ∀ i, p i = true → q i = true

private def bans : (n : Nat) → PointSet (Fin n) → List (PointSet (Fin n))
  | 0, _ => [Fin.elim0]
  | n+1, q =>
    (if q 0 then [false,true] else [false]).flatMap fun b =>
      (bans n (fun i => q i.succ)).map (Fin.cases b)

private theorem bans_cover {n} (q k : PointSet (Fin n)) (allowed : Subset k q) :
    k ∈ bans n q := by
  induction n with
  | zero =>
    simp only [bans,List.mem_singleton]
    funext i
    exact Fin.elim0 i
  | succ n ih =>
    simp only [bans,List.mem_flatMap,List.mem_map]
    refine ⟨k 0, ?_, (fun i => k i.succ), ih _ _ (fun i => allowed i.succ), ?_⟩
    · cases hq : q 0
      · have hk : k 0 = false := by
          cases h : k 0 <;> simp_all [Subset]
        simp [hk]
      · cases k 0 <;> simp
    · funext i
      exact Fin.cases (by simp) (fun j => by simp) i

private theorem bans_length (n : Nat) (q : PointSet (Fin n)) :
    (bans n q).length = 2 ^ pointCount q := by
  induction n with
  | zero => rfl
  | succ n ih =>
    cases h : q 0 <;>
      simp [bans,h,ih,pointCount,List.finRange_succ,List.countP_map,
        Function.comp_def,Nat.pow_succ,Nat.mul_two]

abbrev Core (n : Nat) := Board (Fin n) × Side × PointSet (Fin n)

def Config.core (c : Config (Fin n)) : Core n := (c.board,c.turn,c.ban)

noncomputable def cores (adj : Fin n → Fin n → Prop) (q : PointSet (Fin n)) : List (Core n) :=
  (validBoards adj).flatMap fun b =>
    [.attack,.defense].flatMap fun t =>
      (bans n q).map fun k => (b,t,k)

theorem cores_length (adj : Fin n → Fin n → Prop) (q : PointSet (Fin n)) :
    (cores adj q).length = 2 * (validBoards adj).length * 2^pointCount q := by
  have constant (l : List (Board (Fin n))) (a : Nat) : (l.map (fun _ => a)).sum = l.length*a := by
    induction l with
    | nil => simp
    | cons b l ih => simp [ih,Nat.add_mul,Nat.add_comm]
  simp only [cores,List.length_flatMap,List.length_map,List.map_cons,List.map_nil,List.sum_cons,
    List.sum_nil,Nat.add_zero,bans_length]
  rw [constant,Nat.mul_add,Nat.two_mul,Nat.add_mul]

def Config.validFor (adj : Fin n → Fin n → Prop) (q g : PointSet (Fin n)) (c : Config (Fin n)) : Prop :=
  ValidBoard adj c.board ∧ Subset c.ban q ∧ Subset c.targets g

private theorem core_mem {adj : Fin n → Fin n → Prop} {q g : PointSet (Fin n)} {c : Config (Fin n)}
    (ok : c.validFor adj q g) : c.core ∈ cores adj q := by
  simp only [cores,List.mem_flatMap,List.mem_map]
  exact ⟨c.board, mem_validBoards.mpr ok.1, c.turn, by cases c.turn <;> simp,
    c.ban, bans_cover q c.ban ok.2.1, rfl⟩

private theorem advance_valid {adj : Fin n → Fin n → Prop} {q g : PointSet (Fin n)}
    (sym : ∀ i j, adj i j → adj j i) {c d : Config (Fin n)} {m : Move (Fin n)}
    (before : c.validFor adj q g) (legal : advance adj q c m = some d) :
    d.validFor adj q g := by
  classical
  cases m with
  | pass =>
    simp only [advance,Option.some.injEq] at legal
    subst d
    exact ⟨before.1, by intro _ h; contradiction, before.2.2⟩
  | play pt =>
    simp only [advance] at legal
    split at legal
    · contradiction
    · cases hp : place adj q c.board c.turn pt <;> simp [hp] at legal
      subst d
      refine ⟨place_preserves_valid sym before.1 hp, ?_, ?_⟩
      · intro i hi
        exact (place_spec.mp (of_decide_eq_true hi)).1
      · intro i hi
        exact before.2.2 _ (remain_subset hi)

private theorem targets_compat {c d : Config (Fin n)} {m : Move (Fin n)}
    {adj : Fin n → Fin n → Prop} {q : PointSet (Fin n)}
    (h : advance adj q c m = some d) : Subset d.targets c.targets :=
  fun _ => targets_never_revive adj q h

private theorem count_lt {a b : PointSet (Fin n)} (h : Subset a b) (ne : a ≠ b) :
    pointCount a < pointCount b := by
  classical
  obtain ⟨i, hi⟩ : ∃ i, a i ≠ b i := by
    by_cases hx : ∃ i, a i ≠ b i
    · exact hx
    · exfalso
      apply ne
      funext i
      by_cases he : a i = b i
      · exact he
      · exact False.elim (hx ⟨i,he⟩)
  have ha : a i = false := by cases v : a i <;> grind [h i]
  have hb : b i = true := by cases v : b i <;> grind
  let ps := List.finRange n
  have hn : ((ps.filter a).cons i).Nodup := by
    apply List.nodup_cons.mpr
    exact ⟨by simp [ha], (List.filter_sublist (p := a)).nodup (List.nodup_finRange n)⟩
  have size := length_of_nodup_in _ (ps.filter b) hn (by
    intro j hj
    rcases List.mem_cons.mp hj with rfl | hj
    · simp [ps,hb,List.mem_finRange]
    · exact List.mem_filter.mpr ⟨(List.mem_filter.mp hj).1,h j (List.mem_filter.mp hj).2⟩)
  simp only [pointCount,List.countP_eq_length_filter]
  dsimp [ps] at size
  omega

private def compatible (c d : Config (Fin n)) : Prop :=
  c.targets=d.targets ∧ c.passOn=d.passOn ∧ c.koOn=d.koOn

private noncomputable def slots (s : State (Fin n)) : List (Config (Fin n)) := by
  classical
  exact s.seen.filter (fun c => decide (compatible c s.config))

private theorem compatible_core_injective {a b ref : Config (Fin n)}
    (ha : compatible a ref) (hb : compatible b ref) (hc : a.core=b.core) : a=b := by
  cases a
  cases b
  cases ref
  simp [compatible,Config.core] at *
  grind

private theorem seen_next (s : State (Fin n)) (m : Move (Fin n)) (c : Config (Fin n)) :
    (s.next m c).seen = s.seen ++ [s.config] := by
  cases m <;> simp [State.next,State.seen,Entry.record]

private theorem used_count {s : State (Fin n)} {adj : Fin n → Fin n → Prop} {q g : PointSet (Fin n)}
    (ok : s.config.validFor adj q g ∧ ∀ c ∈ s.seen, c.validFor adj q g)
    (uniq : s.seen.Nodup) (fresh : s.config ∉ s.seen) :
    (slots s).length + 1 ≤ (cores adj q).length := by
  classical
  have compact : (s.config :: slots s).Nodup := by
    apply List.nodup_cons.mpr
    refine ⟨?_, List.Sublist.nodup List.filter_sublist uniq⟩
    intro h
    exact fresh (List.mem_filter.mp h).1
  have same : ∀ c ∈ s.config :: slots s, compatible c s.config := by
    intro c hc
    rcases List.mem_cons.mp hc with rfl | hl
    · exact ⟨rfl,rfl,rfl⟩
    · exact of_decide_eq_true (List.mem_filter.mp hl).2
  have enumOk : ∀ c ∈ s.config :: slots s, c.validFor adj q g := by
    intro c hc
    rcases List.mem_cons.mp hc with rfl | hl
    · exact ok.1
    · exact ok.2 c (List.mem_filter.mp hl).1
  have mapped : ((s.config :: slots s).map Config.core).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem (l := s.config :: slots s) _ compact
    intro a b ha hb ne eq
    exact ne (compatible_core_injective (same a ha) (same b hb) eq)
  have len := length_of_nodup_in _ (cores adj q) mapped (by
    intro a ha
    obtain ⟨c,hc,eq⟩ := List.mem_map.mp ha
    rw [← eq]
    exact core_mem (enumOk c hc))
  simpa only [List.length_map,List.length_cons] using len

private def State.boundBase (s : State (Fin n)) (g : PointSet (Fin n)) : Nat :=
  s.active * (pointCount g + 1) + pointCount s.config.targets

private noncomputable def potential (s : State (Fin n)) (g : PointSet (Fin n)) (N : Nat) : Nat :=
  s.boundBase g * N + (N-(slots s).length)

private theorem next_potential {s : State (Fin n)} {c : Config (Fin n)} {m : Move (Fin n)}
    {adj : Fin n → Fin n → Prop} {q g : PointSet (Fin n)}
    (ok : s.config.validFor adj q g ∧ ∀ c ∈ s.seen, c.validFor adj q g)
    (uniq : s.seen.Nodup) (choice : inspect adj q s = .choose)
    (legal : advance adj q s.config m = some c) :
    potential (s.next m c) g (cores adj q).length < potential s g (cores adj q).length := by
  classical
  let N := (cores adj q).length
  have hused : (slots s).length + 1 ≤ N := used_count ok uniq (choose_unseen adj q choice)
  have flagsP : c.passOn = s.config.passOn := config_flags_preserved adj q legal .pass
  have flagsK : c.koOn = s.config.koOn := config_flags_preserved adj q legal .ko
  have sub := targets_compat legal
  by_cases h : c.targets = s.config.targets
  · have used : slots (s.next m c) = slots s ++ [s.config] := by
      have agree (d : Config (Fin n)) : compatible d (s.next m c).config ↔ compatible d s.config := by
        change compatible d c ↔ _
        simp [compatible,h,flagsP,flagsK]
      unfold slots
      rw [seen_next,List.filter_append]
      simp only [agree]
      simp [compatible]
    have base : (s.next m c).boundBase g=s.boundBase g := by
      simp [State.boundBase,State.active,State.next,flagsP,flagsK,h]
    simpa only [potential,base,used,List.length_append,List.length_cons,List.length_nil,
      Nat.zero_add,Nat.add_lt_add_iff_left] using
      (show N-((slots s).length+1) < N-(slots s).length by omega)
  · have diff := count_lt sub h
    have base : (s.next m c).boundBase g + 1 ≤ s.boundBase g := by
      simp only [State.boundBase,State.active,State.next,flagsP,flagsK]
      omega
    have bound := Nat.mul_le_mul_right N base
    rw [Nat.add_mul,Nat.one_mul] at bound
    change (s.next m c).boundBase g * N + (N-(slots (s.next m c)).length) <
      s.boundBase g * N + (N-(slots s).length)
    omega

theorem automatic_consumes_phase {s u : State (Fin n)} {adj : Fin n → Fin n → Prop}
    {q : PointSet (Fin n)} (auto : inspect adj q s = .continue u) :
    u.active+1=s.active := by
  rcases continue_off adj q auto with ⟨on,t,rfl⟩ | ⟨on,t,rfl⟩ <;>
    simp [State.active,off,on] <;> omega

private theorem auto_potential {s u : State (Fin n)} {adj : Fin n → Fin n → Prop}
    {q g : PointSet (Fin n)}
    (auto : inspect adj q s = .continue u) :
    potential u g (cores adj q).length ≤ potential s g (cores adj q).length := by
  have active := automatic_consumes_phase auto
  have target : u.config.targets=s.config.targets := by
    rcases continue_off adj q auto with ⟨_,_,rfl⟩ | ⟨_,_,rfl⟩ <;> rfl
  have base : u.boundBase g+1 ≤ s.boundBase g := by
    rw [State.boundBase,State.boundBase,target,← active,Nat.add_mul,Nat.one_mul]
    omega
  let N := (cores adj q).length
  have bound := Nat.mul_le_mul_right N base
  rw [Nat.add_mul,Nat.one_mul] at bound
  change u.boundBase g*N+(N-(slots u).length) ≤ s.boundBase g*N+(N-(slots s).length)
  omega

/-- Counts legal moves and automatic transitions separately. -/
inductive LegalPrefix (adj : Fin n → Fin n → Prop) (q : PointSet (Fin n)) : State (Fin n) → Nat → Nat → Prop
  | stop (s) : LegalPrefix adj q s 0 0
  | auto {s u moves autos} : inspect adj q s = .continue u →
      LegalPrefix adj q u moves autos → LegalPrefix adj q s moves (autos+1)
  | play {s c m moves autos} : inspect adj q s = .choose → advance adj q s.config m = some c →
      LegalPrefix adj q (s.next m c) moves autos → LegalPrefix adj q s (moves+1) autos

private theorem prefix_bound {adj : Fin n → Fin n → Prop} {q g : PointSet (Fin n)}
    (sym : ∀ i j, adj i j → adj j i) {s : State (Fin n)} {k a : Nat}
    (play : LegalPrefix adj q s k a)
    (ok : s.config.validFor adj q g ∧ ∀ c ∈ s.seen, c.validFor adj q g)
    (uniq : s.seen.Nodup) :
    k ≤ potential s g (cores adj q).length := by
  induction play with
  | stop => omega
  | auto auto _ ih =>
    have step := (step_nodup_and_decreases adj q uniq (Step.retire auto)).1
    have b := ih (by
      rcases continue_off adj q auto with ⟨_,_,rfl⟩ | ⟨_,_,rfl⟩ <;> simpa [Config.validFor,off,State.seen] using ok.1) step
    exact Nat.le_trans b (auto_potential auto)
  | @play s c m _ _ ch legal _ ih =>
    have step := (step_nodup_and_decreases adj q uniq (Step.choose ch legal)).1
    have b := ih (by
      refine ⟨advance_valid sym ok.1 legal, ?_⟩
      intro d hd
      rw [seen_next,List.mem_append,List.mem_singleton] at hd
      rcases hd with h | rfl
      · exact ok.2 _ h
      · exact ok.1) step
    exact Nat.succ_le_of_lt (Nat.lt_of_le_of_lt b (next_potential ok uniq ch legal))

/-- Every legal prefix, hence every complete line, satisfies the bound
3(g+1)N with the actual valid-board count and the cardinality of the move region. -/
theorem legal_move_bound {adj : Fin n → Fin n → Prop} (sym : ∀ i j, adj i j → adj j i)
    (p : Problem adj) {k a : Nat} (play : LegalPrefix adj p.region (root p) k a) :
    k ≤ 3 * (pointCount p.goals + 1) * (2 * (validBoards adj).length * (2 ^ pointCount p.region)) := by
  have b := prefix_bound (g := p.goals) sym play (by
    refine ⟨⟨p.valid, ?_, ?_⟩, ?_⟩
    · intro _ h
      contradiction
    · intro _ h
      exact h
    · simp [root,State.seen]) (root_nodup adj p)
  have empty : slots (root p) = [] := by simp [slots,root,State.seen]
  unfold potential at b
  rw [empty] at b
  simp only [List.length_nil,Nat.sub_zero,State.boundBase,State.active,
    root,Bool.toNat_true,cores_length] at b
  have coeff : (1+1)*(pointCount p.goals+1)+pointCount p.goals+1 = 3*(pointCount p.goals+1) := by omega
  rw [← coeff,Nat.add_mul,Nat.one_mul]
  exact b

theorem automatic_bound {adj : Fin n → Fin n → Prop} {q : PointSet (Fin n)}
    {s : State (Fin n)} {moves autos : Nat} (p : LegalPrefix adj q s moves autos) :
    autos ≤ s.active := by
  induction p with
  | stop => omega
  | auto h _ ih =>
    have eq := automatic_consumes_phase h
    omega
  | @play s c m _ _ _ legal _ ih =>
    have hp : c.passOn=s.config.passOn := config_flags_preserved adj q legal .pass
    have hk : c.koOn=s.config.koOn := config_flags_preserved adj q legal .ko
    have eq : (s.next m c).active=s.active := by simp [State.active,State.next,hp,hk]
    rw [eq] at ih
    exact ih

theorem root_automatic_bound {adj : Fin n → Fin n → Prop} (p : Problem adj)
    {moves autos : Nat} (path : LegalPrefix adj p.region (root p) moves autos) : autos ≤ 2 :=
  automatic_bound path

end Golver.TsumegoSpec
