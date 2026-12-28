import TsumegoSpecValuation

namespace Golver.TsumegoSpec

/-- Positions start at zero. The nth prefix consumes exactly n events. -/
def prefixSum (x : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n + 1 => prefixSum x n + x n

def partialSums (x : Nat → Rat) (i : Nat) : Rat := prefixSum x (i + 1)

def centeredSums (x : Nat → Rat) (mu : Rat) : Nat → Rat :=
  partialSums (fun i => partialSums x i - mu)

def PeriodicFrom (x : Nat → Rat) (m p : Nat) : Prop :=
  ∀ i, m ≤ i → x (i + p) = x i

def Cesaro (x : Nat → Rat) (v : Rat) : Prop :=
  ∀ e : Rat, 0 < e → ∃ N : Nat, ∀ n : Nat, N ≤ n →
    -e < prefixSum x n / (n : Rat) - v ∧ prefixSum x n / (n : Rat) - v < e

private theorem centered_prefix (x : Nat → Rat) (u : Rat) (n : Nat) :
    prefixSum (fun i => x i - u) n = prefixSum x n - (n : Rat) * u := by
  induction n with
  | zero => simp [prefixSum, Rat.sub_self]
  | succ n ih =>
    simp only [prefixSum, ih, Rat.natCast_add]
    grind

private theorem periodic_window {x : Nat → Rat} {m p : Nat}
    (periodic : PeriodicFrom x m p) (i : Nat) (hi : m ≤ i) :
    prefixSum x (i + p) - prefixSum x i = prefixSum x (m + p) - prefixSum x m := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hi
  induction j with
  | zero => simp
  | succ j ih =>
    have h := periodic (m + j) (by omega)
    have pos : m + (j + 1) + p = (m + j + p) + 1 := by omega
    rw [pos, Nat.add_succ]
    simp only [prefixSum]
    grind

private theorem periodic_partials {x : Nat → Rat} {m p : Nat}
    (periodic : PeriodicFrom x m p)
    (zeroSum : prefixSum x (m+p) = prefixSum x m) :
    PeriodicFrom (partialSums x) m p := by
  intro i hi
  unfold partialSums
  have h := periodic_window periodic (i+1) (by omega)
  rw [show i+p+1=i+1+p by omega]
  grind

private theorem finite_error (x : Nat → Rat) (v : Rat) (n : Nat) :
    ∃ C : Rat, 0 ≤ C ∧ ∀ i < n, -C ≤ prefixSum x i - (i : Rat)*v ∧
      prefixSum x i - (i : Rat)*v ≤ C := by
  induction n with
  | zero => exact ⟨0, by decide, fun _ h => False.elim (by omega)⟩
  | succ n ih =>
    obtain ⟨C,hC,h⟩ := ih
    let t := prefixSum x n - (n : Rat)*v
    have hp : 0 ≤ t.abs := Rat.abs_nonneg
    have both : -t.abs ≤ t ∧ t ≤ t.abs := by
      by_cases sg : 0 ≤ t
      · rw [Rat.abs_of_nonneg sg]; grind
      · have le : t ≤ 0 := by grind
        rw [Rat.abs_of_nonpos le]; grind
    refine ⟨C + t.abs, by grind, ?_⟩
    intro i hi
    by_cases he : i = n
    · subst i
      change -(C+t.abs) ≤ t ∧ t ≤ C+t.abs
      grind
    · have b := h i (by omega)
      grind

private theorem periodic_error {x : Nat → Rat} {m p : Nat} (hp : 0 < p)
    (periodic : PeriodicFrom x m p) (v : Rat)
    (mean : prefixSum x (m+p) - prefixSum x m = (p : Rat)*v) :
    ∃ C : Rat, 0 ≤ C ∧ ∀ n, -C ≤ prefixSum x n - (n : Rat)*v ∧ prefixSum x n - (n : Rat)*v ≤ C := by
  obtain ⟨C,hC,small⟩ := finite_error x v (m+p)
  refine ⟨C,hC,?_⟩
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n < m+p
    · exact small n h
    · let k := n-p
      have defn : n=k+p := by dsimp [k]; omega
      have earlier := ih k (by dsimp [k]; omega)
      have hd := periodic_window periodic k (by dsimp [k]; omega)
      have cast : (n : Rat) = (k : Rat)+(p : Rat) := by rw [defn, Rat.natCast_add]
      rw [defn] at ⊢
      rw [Rat.natCast_add]
      grind

private theorem nat_above (a : Rat) : ∃ n : Nat, a < (n : Rat) := by
  let z := a.floor + 1
  have hz : a < (z : Rat) := Rat.floor_lt_iff.mp (by dsimp [z]; omega)
  refine ⟨z.toNat, ?_⟩
  have he : z ≤ (z.toNat : Int) := by omega
  have hle : (z : Rat) ≤ (z.toNat : Rat) := by
    rw [← Rat.intCast_natCast]
    exact Rat.intCast_le_intCast.mpr he
  grind

private theorem error_implies_Cesaro {x : Nat → Rat} {v C : Rat}
    (h : ∀ n, -C ≤ prefixSum x n - (n : Rat)*v ∧ prefixSum x n - (n : Rat)*v ≤ C) :
    Cesaro x v := by
  intro e he
  obtain ⟨N,hN⟩ := nat_above (C/e)
  refine ⟨N+1, ?_⟩
  intro n hn
  have pos : (0 : Rat) < (n : Rat) := Rat.natCast_pos.mpr (by omega)
  have le : (N : Rat) ≤ (n : Rat) := Rat.natCast_le_natCast.mpr (by omega)
  have lt : C/e < (n : Rat) := by grind
  have bound := (Rat.div_lt_iff he).mp lt
  have hz : (n : Rat)*(n : Rat)⁻¹=1 := Rat.mul_inv_cancel _ (by grind)
  have equiv : prefixSum x n / (n : Rat) - v =
      (prefixSum x n - (n : Rat)*v) / (n : Rat) := by simp only [Rat.div_def]; grind
  rw [equiv]
  have err := h n
  constructor
  · apply (Rat.lt_div_iff pos).mpr
    grind
  · apply (Rat.div_lt_iff pos).mpr
    grind

theorem eventually_periodic_cesaro {x : Nat → Rat} {m p : Nat} (hp : 0 < p)
    (periodic : PeriodicFrom x m p) :
    Cesaro x ((prefixSum x (m+p)-prefixSum x m)/(p : Rat)) := by
  have nonzero : (p : Rat) ≠ 0 := by have := Rat.natCast_pos.mpr hp; grind
  let v := (prefixSum x (m+p)-prefixSum x m)/(p : Rat)
  have hmean : prefixSum x (m+p)-prefixSum x m=(p : Rat)*v := by
    dsimp [v]
    rw [Rat.div_def]
    have cancel := Rat.mul_inv_cancel (p : Rat) nonzero
    grind
  obtain ⟨_,_,uniform⟩ := periodic_error hp periodic v hmean
  exact error_implies_Cesaro uniform

theorem cesaro_unique {x : Nat → Rat} {a b : Rat} (ha : Cesaro x a) (hb : Cesaro x b) :
    a = b := by
  have le_of_both : ∀ (l r : Rat), Cesaro x l → Cesaro x r → l ≤ r := by
    intro l r hl hr
    by_cases ord : l ≤ r
    · exact ord
    · have pos : 0 < (l-r)/2 := by
        apply (Rat.lt_div_iff (by decide)).mpr
        grind
      obtain ⟨L,hL⟩ := hl _ pos
      obtain ⟨R,hR⟩ := hr _ pos
      have a := (hL (L+R) (by omega)).1
      have b := (hR (L+R) (by omega)).2
      have mul : (2 : Rat)*(2 : Rat)⁻¹=1 := Rat.mul_inv_cancel _ (by decide)
      simp only [Rat.div_def] at a b
      grind
  exact Rat.le_antisymm (le_of_both _ _ ha hb) (le_of_both _ _ hb ha)

private def wordAt (w : Word) (n : Nat) : Rat :=
  match w[n]? with
  | some e => e.value
  | none => 0

/-- The infinite stream described by a finite zero-padded or eventually
periodic trace. No normalization of stems or periods is used. -/
def Trace.stream : Trace → Nat → Rat
  | .finite u => wordAt u
  | .periodic u v _ _ => fun i =>
      if i < u.length then wordAt u i else wordAt v ((i-u.length) % v.length)

@[simp] theorem stream_prepend_zero (e : Event) (t : Trace) :
    (t.prepend e).stream 0 = (e.value : Rat) := by
  cases t <;> simp [Trace.prepend,Trace.stream,wordAt]

@[simp] theorem stream_prepend_succ (e : Event) (t : Trace) (i : Nat) :
    (t.prepend e).stream (i+1) = t.stream i := by
  cases t with
  | finite u => simp [Trace.prepend,Trace.stream,wordAt]
  | periodic u v hn hb =>
    by_cases h : i < u.length <;>
      simp [Trace.prepend,Trace.stream,wordAt,h,Nat.succ_sub_succ_eq_sub]

private structure MomentsAt (r : Moments) (x : Nat → Rat) (n : Nat) : Prop where
  index : r.n = n
  sum : (r.s : Rat) = prefixSum x n
  area : (r.a : Rat) = prefixSum (partialSums x) n
  volume : (r.b : Rat) = prefixSum (partialSums (partialSums x)) n

private theorem moments_step_matches {r : Moments} {x : Nat → Rat} {n : Nat}
    (atN : MomentsAt r x n) (e : Event) (ev : x n = (e.value : Rat)) :
    MomentsAt (r.step e) x (n+1) := by
  constructor
  · simp [Moments.step, atN.index]
  · simp only [Moments.step, prefixSum, Rat.intCast_add, atN.sum, ev]
  · simp only [Moments.step, prefixSum, partialSums, Rat.intCast_add, atN.sum, atN.area, ev]
  · simp only [Moments.step, prefixSum, partialSums, Rat.intCast_add, atN.sum, atN.area, atN.volume, ev]

private theorem moments_match (w : Word) {x : Nat → Rat} {n : Nat} {r : Moments}
    (init : MomentsAt r x n) (agree : ∀ i < w.length, x (n+i) = wordAt w i) :
    MomentsAt (moments w r) x (n+w.length) := by
  induction w generalizing n r with
  | nil => simpa [moments] using init
  | cons e w ih =>
    have h : x n = (e.value : Rat) := by
      simpa [wordAt] using agree 0 (by simp)
    have next := moments_step_matches init e h
    have tail : ∀ i < w.length, x (n+1+i) = wordAt w i := by
      intro i hi
      have hi' : i+1 < (e::w).length := by simpa using hi
      have equal := agree (i+1) hi'
      rw [show n+1+i=n+(i+1) by omega]
      simpa [wordAt] using equal
    have matchTail := ih next tail
    rw [show n+1+w.length=n+(e::w).length by simp; omega] at matchTail
    exact matchTail

private theorem moments_at_stem (u : Word) (x : Nat → Rat)
    (agree : ∀ i < u.length, x i = wordAt u i) :
    MomentsAt (moments u) x u.length := by
  have start : MomentsAt {} x 0 := ⟨rfl,rfl,rfl,rfl⟩
  simpa only [Nat.zero_add] using moments_match u start (by simpa using agree)

private theorem moments_sum (w : Word) (r : Moments) :
    (moments w r).s = r.s + w.total := by
  induction w generalizing r with
  | nil => simp [moments, Word.total]
  | cons e w ih =>
    change (moments w (r.step e)).s = _
    rw [ih]
    simp only [Moments.step, Word.total, List.map_cons, List.sum_cons]
    omega

private def triangle (n : Nat) : Rat := (n : Rat)*((n : Rat)+1)/2

private theorem triangle_succ (n : Nat) : triangle (n+1) = triangle n + ((n+1 : Nat) : Rat) := by
  simp only [triangle, Rat.natCast_add, Rat.div_def]
  have half : (2 : Rat)*(2 : Rat)⁻¹=1 := Rat.mul_inv_cancel _ (by decide)
  grind

private theorem centered_double_sum (x : Nat → Rat) (mu : Rat) (n : Nat) :
    prefixSum (centeredSums x mu) n =
      prefixSum (partialSums (partialSums x)) n - triangle n * mu := by
  induction n with
  | zero =>
    have ht : triangle 0 = 0 := by decide +kernel
    simp [prefixSum, ht, Rat.sub_self]
  | succ n ih =>
    change prefixSum (centeredSums x mu) n + centeredSums x mu n =
      prefixSum (partialSums (partialSums x)) n + partialSums (partialSums x) n - triangle (n+1) * mu
    have centered : centeredSums x mu n =
        partialSums (partialSums x) n - ((n+1 : Nat) : Rat)*mu :=
      centered_prefix (partialSums x) mu (n+1)
    rw [ih, centered, triangle_succ]
    grind

private theorem divOne (a : Rat) : a / 1 = a := by
  rw [Rat.div_def, show (1 : Rat)⁻¹ = 1 by decide +kernel, Rat.mul_one]

-- A finite word has a single zero for its repeating tail.
def Trace.window : Trace → Nat × Nat
  | .finite u => (u.length, 1)
  | .periodic u v _ _ => (u.length, v.length)

def windowMean (x : Nat → Rat) (m p : Nat) : Rat :=
  (prefixSum x (m+p) - prefixSum x m) / (p : Rat)

/-- Both running sums include the stem. Only their averages use the window. -/
structure OnePeriod (t : Trace) (m p : Nat) : Prop where
  positive : 0 < p
  balance : PeriodicFrom (partialSums t.stream) m p
  centered : PeriodicFrom (centeredSums t.stream t.coeffs.1) m p
  mean : windowMean (partialSums t.stream) m p = t.coeffs.1
  bias : windowMean (centeredSums t.stream t.coeffs.1) m p = t.coeffs.2

private theorem closed_of_finite (u : Word) :
    OnePeriod (.finite u) u.length 1 := by
  let x := (.finite u : Trace).stream
  let m := u.length
  have zeros : ∀ i ≥ m, x i = 0 := by
    intro i hi
    simp [x, Trace.stream, wordAt, List.getElem?_eq_none hi]
  have per : PeriodicFrom x m 1 := by
    intro i hi
    rw [zeros i hi, zeros (i+1) (by omega)]
  have same : prefixSum x (m+1) = prefixSum x m := by
    simp [prefixSum, zeros m (Nat.le_refl _), Rat.add_zero]
  have st := moments_at_stem u x (fun _ _ => rfl)
  have ps := periodic_partials per same
  let mu := (moments u).s
  have hmu : prefixSum (partialSums x) (m+1)-prefixSum (partialSums x) m = (mu : Rat) := by
    change prefixSum (partialSums x) m + prefixSum x (m+1) - prefixSum (partialSums x) m = _
    rw [same]
    grind [st.sum]
  have centeredPer : PeriodicFrom (fun i => partialSums x i - mu) m 1 :=
    fun i hi => by simpa only using congrArg (fun v : Rat => v - (mu : Rat)) (ps i hi)
  have zero : prefixSum (fun i => partialSums x i - (mu : Rat)) (m+1) =
      prefixSum (fun i => partialSums x i - (mu : Rat)) m := by
    simp only [prefixSum]
    have ht : partialSums x m = (mu : Rat) := same.trans st.sum.symm
    rw [ht]
    grind
  have pb := periodic_partials centeredPer zero
  have hb : prefixSum (centeredSums x mu) (m+1)-prefixSum (centeredSums x mu) m =
      (moments u).a - ((moments u).n : Rat) * mu := by
    simp only [prefixSum]
    have now : centeredSums x mu m =
        prefixSum (partialSums x) m - (m : Rat) * mu := by
      change prefixSum (fun i => partialSums x i - (mu : Rat)) (m+1) = _
      rw [zero, centered_prefix]
    rw [now, st.area, st.index]
    grind
  refine ⟨by decide, ps, pb, ?_, ?_⟩
  · unfold windowMean
    rw [hmu]
    exact divOne (mu : Rat)
  · change (prefixSum (centeredSums x mu) (m+1) - prefixSum (centeredSums x mu) m) / (1 : Rat) = _
    rw [hb]
    exact divOne ((.finite u : Trace).coeffs.2)

private theorem closed_of_periodic (u v : Word) (ne : v ≠ []) (balance : v.total = 0) :
    OnePeriod (.periodic u v ne balance) u.length v.length := by
  let t := Trace.periodic u v ne balance
  let x := t.stream
  let m := u.length
  let p := v.length
  let a := moments u
  let b := moments v a
  let mu := ((b.a - a.a : Int) : Rat)/(p : Rat)
  have hp : 0 < p := List.length_pos_iff.mpr ne
  have nonzero : (p : Rat) ≠ 0 := by have := Rat.natCast_pos.mpr hp; grind
  have cancel := Rat.mul_inv_cancel (p : Rat) nonzero
  have ha : MomentsAt a x m := moments_at_stem u x (by
    intro i hi
    simp [t, x, Trace.stream, hi])
  have hb : MomentsAt b x (m+p) := moments_match v ha (by
    intro i hi
    have outside : ¬m+i<m := by omega
    change (if m+i<m then wordAt u (m+i) else wordAt v ((m+i-m)%p)) = _
    rw [ite_eq_right outside, show m+i-m=i by omega, Nat.mod_eq_of_lt hi])
  have hpper : PeriodicFrom x m p := by
    intro i hi
    change (if i+p<m then wordAt u (i+p) else wordAt v ((i+p-m)%p)) =
      (if i<m then wordAt u i else wordAt v ((i-m)%p))
    rw [ite_eq_right (by omega : ¬i+p<m), ite_eq_right (by omega : ¬i<m)]
    rw [show i+p-m=i-m+p by omega,Nat.add_mod_right]
  have ends : prefixSum x (m+p) = prefixSum x m := by
    have equal : b.s=a.s := by dsimp [b]; rw [moments_sum,balance,Int.add_zero]
    rw [← hb.sum,← ha.sum,equal]
  have ps := periodic_partials hpper ends
  have avg : (prefixSum (partialSums x) (m+p)-prefixSum (partialSums x) m)/(p : Rat) = mu := by
    rw [← hb.area, ← ha.area]
    simp [mu,Rat.intCast_sub]
  have cen : PeriodicFrom (fun i => partialSums x i - mu) m p :=
    fun i hi => by simpa only using congrArg (fun y : Rat => y-mu) (ps i hi)
  have zeros : prefixSum (fun i => partialSums x i - mu) (m+p) =
      prefixSum (fun i => partialSums x i - mu) m := by
    simp only [centered_prefix,Rat.natCast_add]
    rw [Rat.div_def] at avg
    grind
  have pcs := periodic_partials cen zeros
  have cb : (prefixSum (centeredSums x mu) (m+p)-prefixSum (centeredSums x mu) m)/(p : Rat) =
      ((b.b - a.b : Int) : Rat)/(p : Rat) - mu*((a.n : Rat) + ((p : Rat)+1)/2) := by
    simp only [centered_double_sum,← hb.volume,← ha.volume,ha.index,Rat.intCast_sub,triangle,Rat.natCast_add,Rat.div_def]
    have half : (2 : Rat)*(2 : Rat)⁻¹=1 := Rat.mul_inv_cancel _ (by decide)
    grind
  exact ⟨hp, ps, pcs, avg, cb⟩

/-- The same one-period calculation works for both forms of resource stream. -/
theorem coeffs_one_period (t : Trace) : OnePeriod t t.window.1 t.window.2 := by
  cases t with
  | finite u => exact closed_of_finite u
  | periodic u v ne balance => exact closed_of_periodic u v ne balance

/-- Both rational coefficients compute exactly the two limits in the specification. -/
theorem coeffs_cesaro (t : Trace) :
    Cesaro (partialSums t.stream) t.coeffs.1 ∧
    Cesaro (centeredSums t.stream t.coeffs.1) t.coeffs.2 := by
  have h := coeffs_one_period t
  constructor
  · rw [← h.mean]
    exact eventually_periodic_cesaro h.positive h.balance
  · rw [← h.bias]
    exact eventually_periodic_cesaro h.positive h.centered

/-- Changing the finite stem or period leaves the value unchanged whenever the
infinite stream of events is the same. -/
theorem coeffs_eq_of_stream_eq {x y : Trace} (same : x.stream = y.stream) :
    x.coeffs = y.coeffs := by
  obtain ⟨xm,xb⟩ := coeffs_cesaro x
  obtain ⟨ym,yb⟩ := coeffs_cesaro y
  rw [same] at xm xb
  have m := cesaro_unique xm ym
  rw [m] at xb
  exact Prod.ext m (cesaro_unique xb yb)

end Golver.TsumegoSpec
