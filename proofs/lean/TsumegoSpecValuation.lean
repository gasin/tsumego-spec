import TsumegoSpec

namespace Golver.TsumegoSpec

def Trace.prepend (e : Event) : Trace → Trace
  | .finite u => .finite (e :: u)
  | .periodic u v hn hb => .periodic (e :: u) v hn hb

private def shifted (z : Int) (m d : Moments) : Prop :=
  d.n = m.n + 1 ∧ d.s = m.s + z ∧
    d.a = m.a + ((m.n : Int) + 1) * z ∧
    2 * (d.b - m.b) = ((m.n : Int) + 1) * ((m.n : Int) + 2) * z

private theorem step_shifted (e : Event) {z : Int} {m d : Moments} (h : shifted z m d) :
    shifted z (m.step e) (d.step e) := by
  simp only [shifted, Moments.step, Int.natCast_add, Int.natCast_one] at *
  obtain ⟨hn, hs, ha, hb⟩ := h
  refine ⟨by omega, by omega, ?_, ?_⟩ <;> grind

private theorem moments_shifted (u : Word) {z : Int} {m d : Moments} (h : shifted z m d) :
    shifted z (moments u m) (moments u d) := by
  induction u generalizing m d with
  | nil => exact h
  | cons e v ih => exact ih (step_shifted e h)

private theorem prepend_shifted (e : Event) (u : Word) :
    shifted e.value (moments u) (moments (e :: u)) :=
  moments_shifted u (by unfold shifted; cases e <;> decide +kernel)

private theorem moments_length (u : Word) (m : Moments) : (moments u m).n = m.n + u.length := by
  induction u generalizing m with
  | nil => simp [moments]
  | cons e v ih =>
    change (moments v (m.step e)).n = m.n + (e :: v).length
    rw [ih]
    simp only [Moments.step, List.length_cons]
    omega

private theorem shift_rat {z : Int} {m d : Moments} (h : shifted z m d) :
    (d.n : Rat) = (m.n : Rat) + 1 ∧ (d.s : Rat) = m.s + (z : Rat) ∧
    (d.a : Rat) = m.a + ((m.n : Rat) + 1) * z ∧
    2 * ((d.b : Rat) - m.b) = ((m.n : Rat) + 1) * ((m.n : Rat) + 2) * z := by
  obtain ⟨hn, hs, ha, hb⟩ := h
  exact ⟨by simp [hn, Rat.natCast_add], by simp [hs, Rat.intCast_add],
    by simpa [Rat.intCast_add, Rat.intCast_mul, Rat.intCast_natCast] using congrArg (fun x : Int => (x : Rat)) ha,
    by simpa [Rat.intCast_sub, Rat.intCast_add, Rat.intCast_mul, Rat.intCast_natCast] using congrArg (fun x : Int => (x : Rat)) hb⟩

theorem coeffs_prepend (e : Event) (x : Trace) :
    (x.prepend e).coeffs = (x.coeffs.1 + e.value, x.coeffs.2 - x.coeffs.1) := by
  cases x with
  | finite u =>
    have ⟨hn, hs, ha, _⟩ := shift_rat (prepend_shifted e u)
    simp only [Trace.prepend, Trace.coeffs, Prod.mk.injEq]
    exact ⟨hs, by grind⟩
  | periodic u v hn hb =>
    let m := moments u
    let n := moments v m
    let m' := moments (e :: u)
    let n' := moments v m'
    have hlen : (n.n : Rat) = (m.n : Rat) + (v.length : Rat) := by
      change ((moments v m).n : Rat) = _
      rw [moments_length, Rat.natCast_add]
    have pos : (0 : Rat) < v.length := Rat.natCast_pos.mpr (List.length_pos_iff.mpr hn)
    have hdiv := Rat.mul_inv_cancel (v.length : Rat) (by grind)
    have ⟨hmen, _, hmea, hmeb⟩ := shift_rat (prepend_shifted e u)
    have ⟨hnen, _, hnea, hneb⟩ := shift_rat (moments_shifted v (prepend_shifted e u))
    simp only [Trace.prepend, Trace.coeffs, Prod.mk.injEq, Rat.intCast_sub, Rat.div_def]
    change
      ((n'.a : Rat) - m'.a) * (v.length : Rat)⁻¹ =
          ((n.a : Rat) - m.a) * (v.length : Rat)⁻¹ + e.value ∧
      ((n'.b : Rat) - m'.b) * (v.length : Rat)⁻¹ -
          ((n'.a : Rat) - m'.a) * (v.length : Rat)⁻¹ *
            ((m'.n : Rat) + ((v.length : Rat) + 1) * (2 : Rat)⁻¹) =
        ((n.b : Rat) - m.b) * (v.length : Rat)⁻¹ -
          ((n.a : Rat) - m.a) * (v.length : Rat)⁻¹ *
            ((m.n : Rat) + ((v.length : Rat) + 1) * (2 : Rat)⁻¹) -
          ((n.a : Rat) - m.a) * (v.length : Rat)⁻¹
    change (m'.n : Rat) = (m.n : Rat) + 1 at hmen
    change (m'.a : Rat) = (m.a : Rat) + ((m.n : Rat) + 1) * e.value at hmea
    change 2 * ((m'.b : Rat) - m.b) = ((m.n : Rat) + 1) * ((m.n : Rat) + 2) * e.value at hmeb
    change (n'.a : Rat) = (n.a : Rat) + ((n.n : Rat) + 1) * e.value at hnea
    change 2 * ((n'.b : Rat) - n.b) = ((n.n : Rat) + 1) * ((n.n : Rat) + 2) * e.value at hneb
    clear hnen pos
    have ha : ((n'.a : Rat) - m'.a) * (v.length : Rat)⁻¹ =
        ((n.a : Rat) - m.a) * (v.length : Rat)⁻¹ + e.value := by grind
    refine ⟨ha, ?_⟩
    rw [ha, hmen]
    have half : (2 : Rat)⁻¹ = 1 / 2 := by decide +kernel
    rw [half]
    have half_num : (2 : Rat) * (1 / 2) = 1 := by decide +kernel
    grind

private theorem pass_key (z a b c d w x y t : Rat) :
    [a+z, b, c-a, d] ≤ [w+z, x, y-w, t] ↔ [a,b,c,d] ≤ [w,x,y,t] := by
  simp only [List.cons_le_cons_iff, List.nil_le, and_true]
  have means : a + z = w + z ↔ a = w := by grind
  rw [means, Rat.add_lt_add_right]
  by_cases h : a = w
  · subst w
    have lt : c - a < y - a ↔ c < y := by grind
    have eq : c - a = y - a ↔ c = y := by grind
    rw [lt, eq]
  · simp [h]

private theorem ko_key (z a b c d w x y t : Rat) :
    [a,b+z,c,d-b] ≤ [w,x+z,y,t-x] ↔ [a,b,c,d] ≤ [w,x,y,t] := by
  simp only [List.cons_le_cons_iff, List.nil_le, and_true]
  have means : b + z = x + z ↔ b = x := by grind
  rw [means, Rat.add_lt_add_right]
  by_cases h : b = x
  · subst x
    have lt : d - b < t - b ↔ d < t := by grind
    have eq : d - b = t - b ↔ d = t := by grind
    rw [lt, eq]
  · simp [h]

private theorem pass_prepend_preserves_order (e : Event) (p k q l : Trace) :
    valuation (p.prepend e) k ≤ valuation (q.prepend e) l ↔ valuation p k ≤ valuation q l := by
  show (valuation (p.prepend e) k).key ≤ (valuation (q.prepend e) l).key ↔
    (valuation p k).key ≤ (valuation q l).key
  cases hp : p.coeffs; cases hk : k.coeffs; cases hq : q.coeffs; cases hl : l.coeffs
  simpa only [valuation, coeffs_prepend, hp, hk, hq, hl, Value.key,
    List.cons_le_cons_iff (a := (1 : Rat)) (b := 1), Rat.lt_irrefl, false_or, true_and] using
    pass_key (e.value : Rat) _ _ _ _ _ _ _ _

private theorem ko_prepend_preserves_order (e : Event) (p k q l : Trace) :
    valuation p (k.prepend e) ≤ valuation q (l.prepend e) ↔ valuation p k ≤ valuation q l := by
  show (valuation p (k.prepend e)).key ≤ (valuation q (l.prepend e)).key ↔
    (valuation p k).key ≤ (valuation q l).key
  cases hp : p.coeffs; cases hk : k.coeffs; cases hq : q.coeffs; cases hl : l.coeffs
  simpa only [valuation, coeffs_prepend, hp, hk, hq, hl, Value.key,
    List.cons_le_cons_iff (a := (1 : Rat)) (b := 1), Rat.lt_irrefl, false_or, true_and] using
    ko_key (e.value : Rat) _ _ _ _ _ _ _ _

def Trace.withPrefix (stem : Word) (trace : Trace) : Trace :=
  stem.foldr Trace.prepend trace

theorem common_prefix_preserves_order (a b : Word) (p k q l : Trace) :
    valuation (p.withPrefix a) (k.withPrefix b) ≤ valuation (q.withPrefix a) (l.withPrefix b) ↔
      valuation p k ≤ valuation q l := by
  induction a with
  | nil =>
    induction b with
    | nil => rfl
    | cons e tail ih =>
      exact (ko_prepend_preserves_order e p (k.withPrefix tail) q (l.withPrefix tail)).trans ih
  | cons e tail ih =>
    exact (pass_prepend_preserves_order e (p.withPrefix tail) (k.withPrefix b)
      (q.withPrefix tail) (l.withPrefix b)).trans ih

end Golver.TsumegoSpec
