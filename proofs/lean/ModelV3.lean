import Ruling
import Strategy
import TsumegoSpecCesaro

namespace Golver.TsumegoSpec.V3
open PassLoop.Delta

abbrev Key := V2.Key

-- The natural number stored with a ko is twice its resistance.
inductive Score where
  | dead
  | ko (effectivePass koMean : Rat)
  | alive
  deriving DecidableEq

def Score.key : Score → List Rat
  | .dead => [0]
  | .ko u k => [1, u, k]
  | .alive => [2]

def effective (p : Rat) (twice : Nat) : Rat := p + (twice : Rat) / 4

def extend (v : Value) (twice : Nat) : Score :=
  match v with
  | .dead => .dead
  | .alive => .alive
  | .ko p k _ _ => .ko (effective p twice) k

def koKey (p k : Trace) (u : Nat) := (extend (valuation p k) u).key

theorem prefix_mean (a : Word) (p : Trace) :
    (p.withPrefix a).coeffs.1 = p.coeffs.1 + (a.total : Rat) := by
  induction a with
  | nil => simp [Trace.withPrefix, Word.total, Rat.add_zero]
  | cons e tail ih =>
    change ((p.withPrefix tail).prepend e).coeffs.1 = _
    rw [coeffs_prepend]
    simp only [ih, Word.total, List.map_cons, List.sum_cons, Rat.intCast_add]
    grind

theorem prefix_score (a b : Word) (p k : Trace) (u : Nat) :
    koKey (p.withPrefix a) (k.withPrefix b) u =
      [1, effective p.coeffs.1 u + a.total, k.coeffs.1 + b.total] := by
  simp only [koKey, extend, valuation, Score.key, prefix_mean, effective]
  grind

-- Finite prefixes translate both coordinates. The terminal ruling and
-- first revisit must be fixed independently on each branch.
theorem common_prefix_preserves_order (a b : Word) (p k q l : Trace) (u v : Nat) :
    koKey (p.withPrefix a) (k.withPrefix b) u ≤ koKey (q.withPrefix a) (l.withPrefix b) v ↔
      koKey p k u ≤ koKey q l v := by
  rw [prefix_score, prefix_score]
  simp only [koKey, extend, valuation, Score.key, List.cons_le_cons_iff, List.nil_le,
    and_true, Rat.lt_irrefl, false_or, true_and, Rat.add_lt_add_right]
  grind

-- The second edition's terminal record already contains every input
-- required by the third edition. Project before comparing any children.
def rank : V2.Score → Key
  | .dead => Score.dead.key
  | .alive => Score.alive.key
  | .ko p k t _ _ => (Score.ko (effective p t) k).key

theorem terminal_rank (v : Value) (t : Nat) :
    rank (V2.extend v t) = (extend v t).key := by cases v <;> rfl

variable {n : Nat} (adj : Fin n → Fin n → Prop)

-- Specialize the original first-revisit adjudication to the v3 terminal key.
-- The two auxiliary plays supply delays, never additional resource events.
open scoped Classical in
theorem pass_loop_key (region : PointSet (Fin n)) (s : State (Fin n))
    (ongoing : boardEnd adj region s.config = none) (repeatAt : s.config ∈ s.seen)
    (balanced : (project .pass (lap s)).total = 0)
    (passes : project .pass (lap s) ≠ []) (freeLap : project .ko (lap s) = []) :
    let g := V2.game adj region
    let e := V2.enumeration n
    let a := (V2.starts s.config).1
    let d := (V2.starts s.config).2
    let p := closed s .pass _ balanced
    let k := closed s .ko [] rfl
    (V2.outcome adj region s).map rank = some (
      if V2.Regions.Kill adj region d then Score.dead.key
      else if delta g e d = none then Score.alive.key
      else koKey p k (delay g e a + delay g e d)) := by
  dsimp only
  rw [V2.Regions.direct_score adj region s ongoing repeatAt balanced passes freeLap]
  split
  · rfl
  · split <;> rfl

theorem root_value (p : Problem adj) :
    ∃ v, V2.Ranked.Solves adj p.region rank (root p) v ∧ ∀ w, V2.Ranked.Solves adj p.region rank (root p) w → w = v :=
  V2.Ranked.root_value adj rank p

theorem root_saddle (p : Problem adj) :
    let opt := V2.Ranked.best adj p.region rank
    ∃ v, V2.Ranked.Solves adj p.region rank (root p) v ∧ V2.Ranked.Paired adj p.region rank opt opt [] (root p) v ∧
      (∀ d, V2.Legal adj p.region d → ∃ u, V2.Ranked.Paired adj p.region rank opt d [] (root p) u ∧ u ≤ v) ∧
      (∀ a, V2.Legal adj p.region a → ∃ w, V2.Ranked.Paired adj p.region rank a opt [] (root p) w ∧ v ≤ w) :=
  V2.Ranked.root_saddle adj rank p

theorem score_key_injective {x y : Score} (h : x.key = y.key) : x = y := by
  cases x <;> cases y <;> simp [Score.key] at * <;> (try decide) <;> grind

theorem life_order (u k : Rat) :
    Score.dead.key < (Score.ko u k).key ∧ (Score.ko u k).key < Score.alive.key :=
  ⟨List.Lex.rel (by decide), List.Lex.rel (by decide)⟩

theorem lex_iff (u k v l : Rat) :
    (Score.ko u k).key ≤ (Score.ko v l).key ↔ u < v ∨ (u = v ∧ k ≤ l) := by
  simp only [Score.key, List.cons_le_cons_iff, List.nil_le, and_true, Rat.lt_irrefl,
    false_or, true_and]
  grind

theorem same_streams {p k q l : Trace} (hp : p.stream = q.stream)
    (hk : k.stream = l.stream) (u v : Nat) :
    koKey p k u = koKey q l v ↔ u = v := by
  simp only [koKey, extend, valuation, Score.key, coeffs_eq_of_stream_eq hp,
    coeffs_eq_of_stream_eq hk, List.cons.injEq, effective, true_and, and_true]
  constructor
  · intro h
    have hv : (u : Rat) = (v : Rat) := by grind
    exact Rat.natCast_inj.mp hv
  · exact fun h => by rw [h]

theorem half_rho (p : Rat) (a d : Nat) :
    effective p (a+d) = p + ((a : Rat) + d) / 2 / 2 := by
  unfold effective
  rw [Rat.natCast_add]
  grind

theorem delay_bounds (p : Rat) (a d : Nat) (h : a ≤ d) :
    p + (d : Rat) / 4 ≤ effective p (a+d) ∧
    effective p (a+d) ≤ p + (d : Rat) / 2 := by
  have ha := Rat.natCast_le_natCast.mpr h
  have hz : 0 ≤ (a : Rat) := Rat.natCast_nonneg
  rw [half_rho]
  grind

-- The guard is the actual Ko return of the paired auxiliary game.
theorem ruling_bounds {α : Type} (g : Game α) (e : Enumeration α)
    {a d : α} {u : Nat} (pair : PassLoop.Delta.Paired g a d)
    (h : PassLoop.Delta.adjudicate g e a d = .ko u) (p k : Trace) :
    (Score.ko (p.coeffs.1 + (delay g e d : Rat) / 4) k.coeffs.1).key ≤ koKey p k u ∧
    koKey p k u ≤ (Score.ko (p.coeffs.1 + (delay g e d : Rat) / 2) k.coeffs.1).key := by
  classical
  rw [adjudicate_eq g e pair] at h
  split at h
  · contradiction
  split at h
  · rename_i hc
    cases h
    have bounds := delay_bounds p.coeffs.1 _ _ (ordered g e pair hc)
    simp only [koKey, extend, valuation, lex_iff]
    grind
  · contradiction

-- The branch with u starts one pass behind the one with v. Defense maximizes.
theorem one_pass (p k l : Rat) (u v : Nat) :
    (Score.ko (effective (p+1) v) l).key < (Score.ko (effective p u) k).key ↔
      v+4 < u ∨ (v+4 = u ∧ l < k) := by
  have key_lt (x y : Rat) :
      (Score.ko x l).key < (Score.ko y k).key ↔ x < y ∨ (x = y ∧ l < k) := by
    simp only [Score.key, List.cons_lt_cons_iff, Rat.lt_irrefl, false_or, true_and]
    grind
  rw [key_lt]
  have lt := Rat.natCast_lt_natCast (a := v+4) (b := u)
  have eq := Rat.natCast_inj (a := v+4) (b := u)
  rw [Rat.natCast_add] at lt eq
  unfold effective
  grind

theorem ignores_bias (p k b c x y : Rat) (t : Nat) :
    extend (.ko p k b c) t = extend (.ko p k x y) t := rfl

def resolved (p k : Trace) : Result → Score
  | .dead => .dead
  | .alive => .alive
  | .ko u => extend (valuation p k) u

-- Excluding limit 0 is enough even before knowing whether capture is finite.
theorem first_quarter {α : Type} (g : Game α) (e : Enumeration α) {a d : α}
    (pair : PassLoop.Delta.Paired g a d) (h : ¬limit g 0 d) (p k : Trace) :
    koKey p k 1 ≤ (resolved p k (PassLoop.Delta.adjudicate g e a d)).key := by
  classical
  rw [adjudicate_eq g e pair]
  split
  · rename_i he
    exact False.elim (h ((delta_zero g e d).mp (trapped_zero g e he)))
  split
  · rename_i hc
    have pos := mt (delay_spec g e hc 0).mp h
    have le : 1 ≤ delay g e a + delay g e d := by omega
    have t := Rat.natCast_le_natCast.mpr le
    simp only [resolved, koKey, extend, valuation, lex_iff, effective]
    grind
  · exact Std.le_of_lt (life_order _ _).2

-- Only a certified budget bound is used here. No cache-size assumption.
theorem cap_upper {α : Type} (g : Game α) (e : Enumeration α) {a d : α}
    (pair : PassLoop.Delta.Paired g a d) (hc : PassLoop.Delta.capture g d)
    (b : Nat) (hb : delay g e d ≤ b) (p k : Trace) :
    (resolved p k (PassLoop.Delta.adjudicate g e a d)).key ≤ koKey p k (2*b) := by
  classical
  rw [adjudicate_eq g e pair, ite_eq_left hc]
  split
  · exact Std.le_of_lt (life_order _ _).1
  · have ha := ordered g e pair hc
    have le : delay g e a + delay g e d ≤ 2*b := by omega
    have t := Rat.natCast_le_natCast.mpr le
    simp only [resolved, koKey, extend, valuation, lex_iff, effective]
    grind

def threshold (strict : Bool) (pivot x : Key) : Prop :=
  if strict then pivot < x else pivot ≤ x

theorem safe_cut (strict : Bool) (pivot lo x hi : Key) (lb : lo ≤ x) (ub : x ≤ hi) :
    (threshold strict pivot lo → threshold strict pivot x) ∧
    (¬threshold strict pivot hi → ¬threshold strict pivot x) := by
  cases strict <;> simp only [threshold, Bool.false_eq_true, ite_false, ite_true] <;>
    constructor <;> intro h
  · exact Std.le_trans h lb
  · exact fun hx => h (Std.le_trans hx ub)
  · exact Std.lt_of_lt_of_le h lb
  · exact fun hx => h (Std.lt_of_lt_of_le hx ub)

def attackFirst : Trace := .periodic [] [.minus, .plus] (by decide) (by decide)
def defenseFirst : Trace := .periodic [] [.plus, .minus] (by decide) (by decide)

theorem rotated (k : Trace) (u : Nat) :
    koKey (attackFirst.prepend .plus) k u = koKey defenseFirst k u := by
  have hp : (attackFirst.prepend .plus).stream = defenseFirst.stream := by
    funext i
    cases i with
    | zero => rfl
    | succ i =>
      rw [stream_prepend_succ]
      simp only [attackFirst, defenseFirst, Trace.stream, List.length_nil, List.length_cons,
        Nat.not_lt_zero, ite_false, Nat.sub_zero]
      by_cases h : i % 2 = 0
      · rw [show (i+1)%2 = 1 by omega, h]
        rfl
      · rw [show (i+1)%2 = 0 by omega, show i%2 = 1 by omega]
        rfl
  exact (same_streams hp (rfl : k.stream = k.stream) _ _).mpr rfl

-- Numeric fixtures only. These delays are inputs, not derived by solving the boards.
theorem two_pass_examples :
    koKey attackFirst (.finite []) (1+2) = [1, 1/4, 0] ∧
    koKey attackFirst (.finite []) (2+3) = [1, 3/4, 0] := by decide +kernel

end Golver.TsumegoSpec.V3
