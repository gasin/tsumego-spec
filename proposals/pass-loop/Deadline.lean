import Std

/-!
A finite deadline characterization of the v2 auxiliary Dead ruling.

The attacker cannot use ko threats. Only the defender's legal moves may
shrink upon expiry. Each ply, including a pass, uses one unit of time.
The objective is eventual capture. Repetitions do not stop play here.
-/

namespace Tsumego.Deadline

/-- States include the player to move, surviving targets and the ko ban.
Use a dummy action for the inactive player. Pad terminals by self-loops,
with capture marked by 'dead' and unconditional life a non-dead sink.
Only finite branching is required. -/
structure Game where
  State : Type
  Move : Type
  dead : State → Prop
  attack : State → Bool
  play : State → Move → State
  attacks : State → List Move
  replies : State → Bool → List Move
  hasAttack : ∀ s, attacks s ≠ []
  hasReply : ∀ s b, replies s b ≠ []
  extend : ∀ s m, m ∈ replies s false → m ∈ replies s true

namespace Game

variable (g : Game)

abbrev Attack (s : g.State) := {m // m ∈ g.attacks s}
abbrev Reply (s : g.State) (b : Bool) := {m // m ∈ g.replies s b}
abbrev History := List (g.State × Bool × g.Move)

/-- The attacker's observable inputs, with most recent move first. -/
abbrev Strategy := (s : g.State) → Bool → g.History → g.Attack s
/-- The defender can even observe the exact remaining time. -/
abbrev Defense := (s : g.State) → (n : Nat) → g.History → g.Reply s (decide (0 < n))
abbrev Policy := (s : g.State) → Bool → g.Attack s

def stationary (p : g.Policy) : g.Strategy := fun s b _ => p s b

def move (a : g.Strategy) (d : g.Defense) (s : g.State) (n : Nat) (h : g.History) : g.Move :=
  if g.attack s then (a s (decide (0 < n)) h).val else (d s n h).val

/-- State after exactly t plies, starting with n plies of defender access.
The defender's access expires before ply n+1. -/
def run (a : g.Strategy) (d : g.Defense) (s : g.State) (n : Nat) (h : g.History) :
    Nat → g.State
  | 0 => s
  | t+1 =>
    let m := g.move a d s n h
    run a d (g.play s m) (n-1) ((s,decide (0 < n),m)::h) t

def Wins (a : g.Strategy) (s : g.State) (n : Nat) : Prop :=
  ∀ d : g.Defense, ∃ t, g.dead (g.run a d s n [] t)

/-- A may tailor a full history-dependent strategy to the announced deadline. -/
def A (s : g.State) : Prop := ∀ n, ∃ a : g.Strategy, g.Wins a s n
/-- B sees the expiry flag but uses one strategy for every deadline. -/
def B (s : g.State) : Prop := ∃ a : g.Strategy, ∀ n, g.Wins a s n
def StationaryWin (s : g.State) : Prop := ∃ p : g.Policy, ∀ n, g.Wins (g.stationary p) s n

def pre (b : Bool) (P : g.State → Prop) (s : g.State) : Prop :=
  g.dead s ∨ if g.attack s then ∃ a : g.Attack s, P (g.play s a.val)
             else ∀ r : g.Reply s b, P (g.play s r.val)

/-- Capture in at most k plies once threats are disabled. -/
def reach : Nat → g.State → Prop
  | 0 => g.dead
  | k+1 => g.pre false (reach k)

def F (s : g.State) : Prop := ∃ k, g.reach k s

/-- The deadline approximants. Expiry changes the rules, not the objective. -/
def region : Nat → g.State → Prop
  | 0 => g.F
  | n+1 => g.pre true (region n)

def W (s : g.State) : Prop := ∀ n, g.region n s

private theorem bound {X : Type} (xs : List X) (P : X → Nat → Prop)
    (up : ∀ x i j, i ≤ j → P x i → P x j)
    (each : ∀ x ∈ xs, ∃ i, P x i) : ∃ i, ∀ x ∈ xs, P x i := by
  induction xs with
  | nil => exact ⟨0, by simp⟩
  | cons x xs ih =>
    obtain ⟨i, hi⟩ := each x (by simp)
    obtain ⟨j, hj⟩ := ih (fun y hy => each y (by simp [hy]))
    refine ⟨max i j, ?_⟩
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact up _ _ _ (Nat.le_max_left ..) hi
    · exact up _ _ _ (Nat.le_max_right ..) (hj y hy)

private theorem pre_mono {P Q : g.State → Prop} {b : Bool}
    (h : ∀ s, P s → Q s) (s : g.State) : g.pre b P s → g.pre b Q s := by
  unfold pre
  apply Or.imp_right
  split
  · rintro ⟨a,ha⟩
    exact ⟨a,h _ ha⟩
  · exact fun f r => h _ (f r)

theorem reach_step (k : Nat) (s : g.State) : g.reach k s → g.reach (k+1) s := by
  induction k generalizing s with
  | zero => exact fun h => Or.inl h
  | succ k ih => exact g.pre_mono ih s

theorem reach_mono (s : g.State) (i j : Nat) (h : i ≤ j) : g.reach i s → g.reach j s := by
  induction h with
  | refl => exact id
  | step _ ih => exact fun t => g.reach_step _ s (ih t)

/-- In particular, a defender cannot postpone capture by picking from a
family of replies with unbounded finite capture times. -/
theorem F_closed (s : g.State) (hp : g.pre false g.F s) : g.F s := by
  rcases hp with hd | hp
  · exact ⟨0, hd⟩
  split at hp
  · rename_i ht
    obtain ⟨a,k,hk⟩ := hp
    refine ⟨k+1, Or.inr ?_⟩
    rw [ite_eq_left ht]
    exact ⟨a,hk⟩
  · rename_i ht
    obtain ⟨k,hk⟩ := bound (g.replies s false).attach
      (fun r i => g.reach i (g.play s r.val)) (fun _ => g.reach_mono _)
      (fun r _ => hp r)
    refine ⟨k+1, Or.inr ?_⟩
    rw [ite_eq_right ht]
    exact fun r => hk r (List.mem_attach _ _)

theorem region_step (n : Nat) (s : g.State) : g.region (n+1) s → g.region n s := by
  induction n generalizing s with
  | zero =>
    intro h
    apply g.F_closed
    rcases h with hd | h
    · exact Or.inl hd
    right
    split at h <;> rename_i ht
    · rw [ite_eq_left ht]
      exact h
    · rw [ite_eq_right ht]
      exact fun r => h ⟨r.val,g.extend s _ r.property⟩
  | succ n ih => exact g.pre_mono ih s

theorem region_anti (s : g.State) (i j : Nat) (h : i ≤ j) :
    g.region j s → g.region i s := by
  induction h with
  | refl => exact id
  | step _ ih => exact fun t => ih (g.region_step _ s t)

/-- Finite branching lets one move work for all positive deadlines. -/
theorem W_closed (s : g.State) (hw : g.W s) : g.pre true g.W s := by
  by_cases hd : g.dead s
  · exact Or.inl hd
  right
  split <;> rename_i ht
  · apply Classical.byContradiction
    intro h
    have bad (a : g.Attack s) : ∃ n, ¬ g.region n (g.play s a.val) := by
      apply Classical.byContradiction
      exact fun he => h ⟨a,fun n => Classical.byContradiction (fun hn => he ⟨n,hn⟩)⟩
    obtain ⟨n,hn⟩ := bound (g.attacks s).attach
      (fun a i => ¬ g.region i (g.play s a.val))
      (fun _ _ _ le neg later => neg (g.region_anti _ _ _ le later)) (fun a _ => bad a)
    have step := (hw (n+1)).resolve_left hd
    rw [ite_eq_left ht] at step
    obtain ⟨a,ha⟩ := step
    exact hn a (List.mem_attach _ _) ha
  · intro r n
    have step := (hw (n+1)).resolve_left hd
    rw [ite_eq_right ht] at step
    exact step r

/-! Completeness of the approximants. One defender strategy avoids capture
forever outside the appropriate region, even against a history-based attack. -/

theorem pre_region (s : g.State) (n : Nat) :
    g.pre (decide (0 < n)) (g.region (n-1)) s → g.region n s := by
  cases n with
  | zero => exact g.F_closed s
  | succ n => exact id

private theorem escape (s : g.State) (n : Nat) :
    ∃ r : g.Reply s (decide (0 < n)), ¬ g.region n s → g.attack s = false →
      ¬ g.region (n-1) (g.play s r.val) := by
  by_cases h : ¬ g.region n s ∧ g.attack s = false
  · apply Classical.byContradiction
    intro bad
    apply h.1
    apply g.pre_region s n
    right
    rw [ite_eq_right (by simp [h.2] : ¬g.attack s = true)]
    intro r
    exact Classical.byContradiction (fun hr => bad ⟨r,fun _ _ => hr⟩)
  · obtain ⟨r,hr⟩ := List.exists_mem_of_ne_nil _ (g.hasReply s (decide (0 < n)))
    exact ⟨⟨r,hr⟩,fun hn ht => (h ⟨hn,ht⟩).elim⟩

noncomputable def avoid : g.Defense :=
  fun s n _ => Classical.choose (g.escape s n)

theorem avoid_forever (a : g.Strategy) (s : g.State) (n : Nat) (h : g.History)
    (bad : ¬ g.region n s) (t : Nat) : ¬ g.dead (g.run a g.avoid s n h t) := by
  induction t generalizing s n h with
  | zero => exact fun hd => bad (g.pre_region s n (Or.inl hd))
  | succ t ih =>
    rw [run]
    apply ih
    unfold move
    split <;> rename_i ht
    · intro good
      apply bad
      apply g.pre_region s n
      right
      rw [ite_eq_left ht]
      exact ⟨a s (decide (0 < n)) h,good⟩
    · exact Classical.choose_spec (g.escape s n) bad (by simpa using ht)

theorem wins_region {s : g.State} {n : Nat} {a : g.Strategy}
    (h : g.Wins a s n) : g.region n s := by
  apply Classical.byContradiction
  intro bad
  obtain ⟨t,ht⟩ := h g.avoid
  exact g.avoid_forever a s n [] bad t ht

theorem A_implies_W (s : g.State) (h : g.A s) : g.W s := by
  intro n
  obtain ⟨a,ha⟩ := h n
  exact g.wins_region ha

/-! A single stationary policy. After expiry, choose a move decreasing
the least capture rank. While the defender has threats, stay inside W. -/

private theorem least {P : Nat → Prop} (i : Nat) (hi : P i) :
    ∃ k, P k ∧ ∀ j, P j → k ≤ j := by
  induction i using Nat.strongRecOn with
  | ind i ih =>
    by_cases smaller : ∃ j, j < i ∧ P j
    · obtain ⟨j,hj,hp⟩ := smaller
      exact ih j hj hp
    · exact ⟨i,hi,fun j hj => Nat.le_of_not_gt (fun lt => smaller ⟨j,lt,hj⟩)⟩

private theorem safe_move (s : g.State) :
    ∃ a : g.Attack s, ¬ g.dead s → g.attack s = true → g.W s →
      g.W (g.play s a.val) := by
  by_cases h : ¬ g.dead s ∧ g.attack s = true ∧ g.W s
  · have hp := (g.W_closed s h.2.2).resolve_left h.1
    rw [ite_eq_left h.2.1] at hp
    obtain ⟨a,ha⟩ := hp
    exact ⟨a,fun _ _ _ => ha⟩
  · obtain ⟨a,ha⟩ := List.exists_mem_of_ne_nil _ (g.hasAttack s)
    exact ⟨⟨a,ha⟩,fun hd ht hw => (h ⟨hd,ht,hw⟩).elim⟩

private theorem fast_move (s : g.State) :
    ∃ a : g.Attack s, ¬ g.dead s → g.attack s = true →
      ∀ k, g.reach (k+1) s → g.reach k (g.play s a.val) := by
  by_cases h : ¬ g.dead s ∧ g.attack s = true ∧ ∃ i, g.reach (i+1) s
  · obtain ⟨hd,ht,i,hi⟩ := h
    obtain ⟨j,hj,hmin⟩ := least (P := fun j => g.reach (j+1) s) i hi
    have hp := hj.resolve_left hd
    rw [ite_eq_left ht] at hp
    obtain ⟨a,ha⟩ := hp
    exact ⟨a,fun _ _ k hk => g.reach_mono _ j k (hmin _ hk) ha⟩
  · obtain ⟨a,ha⟩ := List.exists_mem_of_ne_nil _ (g.hasAttack s)
    exact ⟨⟨a,ha⟩,fun hd ht k hk => (h ⟨hd,ht,k,hk⟩).elim⟩

noncomputable def policy : g.Policy :=
  fun s b => if b then Classical.choose (g.safe_move s) else Classical.choose (g.fast_move s)

theorem after_expiry (d : g.Defense) (s : g.State) (h : g.History) (k : Nat)
    (hk : g.reach k s) :
    ∃ t, t ≤ k ∧ g.dead (g.run (g.stationary g.policy) d s 0 h t) := by
  induction k generalizing s h with
  | zero => exact ⟨0, Nat.le_refl _, hk⟩
  | succ k ih =>
    by_cases hd : g.dead s
    · exact ⟨0, Nat.zero_le _, hd⟩
    let m := g.move (g.stationary g.policy) d s 0 h
    have next : g.reach k (g.play s m) := by
      unfold m move
      split <;> rename_i ht
      · exact Classical.choose_spec (g.fast_move s) hd ht k hk
      · have hp := hk.resolve_left hd
        rw [ite_eq_right ht] at hp
        exact hp (d s 0 h)
    obtain ⟨t,le,ht⟩ := ih _ ((s,false,m)::h) next
    exact ⟨t+1, Nat.succ_le_succ le, ht⟩

theorem capture (d : g.Defense) (s : g.State) (n : Nat) (h : g.History)
    (hw : g.W s) : ∃ t, g.dead (g.run (g.stationary g.policy) d s n h t) := by
  induction n generalizing s h with
  | zero =>
    obtain ⟨k,hk⟩ := hw 0
    obtain ⟨t,_,ht⟩ := g.after_expiry d s h k hk
    exact ⟨t,ht⟩
  | succ n ih =>
    by_cases hd : g.dead s
    · exact ⟨0,hd⟩
    let m := g.move (g.stationary g.policy) d s (n+1) h
    have next : g.W (g.play s m) := by
      unfold m move
      split <;> rename_i ht
      · exact Classical.choose_spec (g.safe_move s) hd ht hw
      · have hp := (g.W_closed s hw).resolve_left hd
        rw [ite_eq_right ht] at hp
        exact hp (d s (n+1) h)
    obtain ⟨t,ht⟩ := ih _ ((s,true,m)::h) next
    exact ⟨t+1,ht⟩

/-- One positional policy works simultaneously for every winning state
and every finite deadline, against all history-dependent defenses. -/
theorem uniform_policy :
    ∃ p : g.Policy, ∀ s, g.A s → ∀ n, g.Wins (g.stationary p) s n :=
  ⟨g.policy, fun s ha n d => g.capture d s n [] (g.A_implies_W s ha)⟩

theorem A_iff_stationary (s : g.State) : g.A s ↔ g.StationaryWin s := by
  obtain ⟨p,hp⟩ := g.uniform_policy
  exact ⟨fun ha => ⟨p,hp s ha⟩, fun ⟨q,hq⟩ n => ⟨g.stationary q,hq n⟩⟩

theorem A_iff_B (s : g.State) : g.A s ↔ g.B s := by
  constructor
  · intro ha
    obtain ⟨p,hp⟩ := (g.A_iff_stationary s).mp ha
    exact ⟨g.stationary p,hp⟩
  · exact fun ⟨a,ha⟩ n => ⟨a,ha n⟩

theorem A_iff_W (s : g.State) : g.A s ↔ g.W s :=
  ⟨g.A_implies_W s, fun hw n => ⟨g.stationary g.policy, fun d => g.capture d s n [] hw⟩⟩

/-! Fixed point characterizations for an implementation. -/

/-- F is the least set closed under capture and the expired predecessor. -/
theorem F_least (P : g.State → Prop) (closed : ∀ s, g.pre false P s → P s)
    (s : g.State) (hf : g.F s) : P s := by
  obtain ⟨k,hk⟩ := hf
  induction k generalizing s with
  | zero => exact closed s (Or.inl hk)
  | succ k ih => exact closed s (g.pre_mono ih s hk)

/-- W is the greatest subset of F in which the attacker can stay while
the defender still has threats. This also allows immediate capture. -/
theorem W_greatest (P : g.State → Prop) (base : ∀ s, P s → g.F s)
    (safe : ∀ s, P s → g.pre true P s) (s : g.State) (hp : P s) : g.W s := by
  intro n
  induction n generalizing s with
  | zero => exact base s hp
  | succ n ih => exact g.pre_mono ih s (safe s hp)

theorem W_fixed (s : g.State) : g.W s ↔ g.F s ∧ g.pre true g.W s := by
  constructor
  · exact fun hw => ⟨hw 0, g.W_closed s hw⟩
  · rintro ⟨hf,hp⟩ (_ | n)
    · exact hf
    · exact g.pre_mono (fun _ hw => hw n) s hp

/-- Equality of two consecutive approximants is a valid stopping test. -/
theorem stable_at (n : Nat) (stable : ∀ s, g.region n s → g.region (n+1) s)
    (s : g.State) : g.region n s ↔ g.A s := by
  rw [g.A_iff_W]
  exact ⟨g.W_greatest (g.region n) (fun x => g.region_anti x 0 n (Nat.zero_le _))
            stable s, fun h => h n⟩

/-- Only this stabilization result requires a finite state space. -/
theorem stabilizes (states : List g.State) (all : ∀ s, s ∈ states) :
    ∃ n, (∀ s, g.region n s ↔ g.region (n+1) s) ∧ (∀ s, g.region n s ↔ g.A s) := by
  have point (s : g.State) : ∃ n, ¬ g.W s → ¬ g.region n s := by
    by_cases h : g.W s
    · exact ⟨0,fun hn => (hn h).elim⟩
    · have bad : ∃ n, ¬ g.region n s := by
        apply Classical.byContradiction
        exact fun no => h (fun n => Classical.byContradiction (fun hn => no ⟨n,hn⟩))
      obtain ⟨n,hn⟩ := bad
      exact ⟨n,fun _ => hn⟩
  obtain ⟨n,hn⟩ := bound states (fun s i => ¬ g.W s → ¬ g.region i s)
    (fun s i j le hi hw hj => hi hw (g.region_anti s i j le hj)) (fun s _ => point s)
  have stable (s : g.State) (hs : g.region n s) : g.region (n+1) s := by
    have hw : g.W s := Classical.byContradiction (fun no => hn s (all s) no hs)
    exact hw (n+1)
  exact ⟨n,fun s => ⟨stable s,g.region_step n s⟩,g.stable_at n stable⟩

/-! A single announced deadline. Unlike the uniform policy above, this
strategy can use the number of moves played and the original deadline. -/

private theorem keep (s : g.State) (k : Nat) :
    ∃ a : g.Attack s, ¬g.dead s → g.attack s = true → g.region (k+1) s →
      g.region k (g.play s a.val) := by
  by_cases h : ¬g.dead s ∧ g.attack s = true ∧ g.region (k+1) s
  · have step := h.2.2.resolve_left h.1
    rw [ite_eq_left h.2.1] at step
    obtain ⟨a,ha⟩ := step
    exact ⟨a, fun _ _ _ => ha⟩
  · obtain ⟨a,ha⟩ := List.exists_mem_of_ne_nil _ (g.hasAttack s)
    exact ⟨⟨a,ha⟩, fun hd ht hw => (h ⟨hd,ht,hw⟩).elim⟩

noncomputable def announced (N : Nat) : g.Strategy :=
  fun s b h => if b then Classical.choose (g.keep s (N - h.length - 1)) else g.policy s false

private theorem expired_run (N : Nat) (d : g.Defense) (s : g.State) (h : g.History) (t : Nat) :
    g.run (g.announced N) d s 0 h t = g.run (g.stationary g.policy) d s 0 h t := by
  induction t generalizing s h with
  | zero => rfl
  | succ t ih =>
    rw [run, run]
    exact ih _ _

private theorem force_from (N k : Nat) (d : g.Defense) (s : g.State) (h : g.History)
    (rem : N - h.length = k) (hs : g.region k s) :
    ∃ t, g.dead (g.run (g.announced N) d s k h t) := by
  induction k generalizing s h with
  | zero =>
    obtain ⟨i,hi⟩ := hs
    obtain ⟨t,_,ht⟩ := g.after_expiry d s h i hi
    exact ⟨t, by rwa [g.expired_run]⟩
  | succ k ih =>
    by_cases hd : g.dead s
    · exact ⟨0,hd⟩
    let m := g.move (g.announced N) d s (k+1) h
    have next : g.region k (g.play s m) := by
      unfold m move
      split <;> rename_i ht
      · simp [announced, rem]
        exact Classical.choose_spec (g.keep s k) hd ht hs
      · have step := hs.resolve_left hd
        rw [ite_eq_right ht] at step
        exact step (d s (k+1) h)
    obtain ⟨t,ht⟩ := ih _ ((s,true,m)::h) (by simp; omega) next
    exact ⟨t+1,ht⟩

theorem region_iff (s : g.State) (n : Nat) :
    g.region n s ↔ ∃ a, g.Wins a s n :=
  ⟨fun hs => ⟨g.announced n, fun d => g.force_from n n d s [] rfl hs⟩,
   fun ⟨_,ha⟩ => g.wins_region ha⟩

end Game
end Tsumego.Deadline
