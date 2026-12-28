import DeadlineV2
import Forcing

/- Connect the first-revisit score to the two forcing objectives. Only the
   successor of the pairing pass has its ko ban cleared. -/
namespace Golver.TsumegoSpec.V2
open PassLoop.Delta PassLoop.Forcing

variable {n : Nat} (adj : Fin n → Fin n → Prop) (region : PointSet (Fin n))

theorem pass_loop_forcing (s : State (Fin n))
    (ongoing : boardEnd adj region s.config = none) (repeatAt : s.config ∈ s.seen)
    (balanced : (project .pass (lap s)).total = 0)
    (passes : project .pass (lap s) ≠ []) (freeLap : project .ko (lap s) = []) :
    let g := game adj region
    let e := enumeration n
    let a := (starts s.config).1
    let d := (starts s.config).2
    let cap := Forced (arena g true) d
    let exit := Forced (exitArena g e) d
    let v := valuation (closed s .pass _ balanced) (closed s .ko [] rfl)
    let answer := outcome adj region s
    (¬cap → answer = some .alive) ∧
    (¬exit → answer = some .dead) ∧
    (cap → exit → answer = some (extend v (delay g e a + delay g e d))) := by
  dsimp only
  have h := auxiliary_cases adj region (paired adj region ongoing)
  dsimp only at h
  have hc := capture_iff (game adj region) (enumeration n) true (starts s.config).2
  have he := escape_iff (game adj region) (enumeration n) (starts s.config).2
  simp only [outcome, inspectWith, ongoing, repeatAt, ite_true]
  have nilTotal : Word.total [] = 0 := rfl
  refine ⟨fun hn => ?_, fun hn => ?_, fun hw hx => ?_⟩
  · rw [h.1.mpr (mt hc.mpr hn)]
    simp [finishLap, balanced, passes, freeLap, nilTotal]
  · rw [h.2.1.mpr (mt he.mpr hn)]
    simp [finishLap, balanced, passes, freeLap, nilTotal]
  · rw [h.2.2.mpr ⟨hc.mp hw, he.mp hx⟩]
    simp [finishLap, balanced, passes, freeLap, nilTotal]

-- Sections 8–10. The two parameters count different things: defender
-- passes before the first attack payment, and plies of defender access.
namespace Regions
open scoped Classical

def L (k : Nat) (x : Config (Fin n)) : Prop :=
  Forced (test (game adj region) k) (.before 0 x)

def W (N : Nat) (x : Config (Fin n)) : Prop :=
  let m := Expiry.model adj region
  ∃ σ, m.Wins σ x N

def Kill (x : Config (Fin n)) : Prop := ∀ N, W adj region N x

theorem L_eq (k : Nat) : L adj region k = limit (game adj region) k := by
  funext x
  apply propext
  rw [L, delay_iff _ (enumeration n), delta_spec, budget_iff _ (enumeration n)]

theorem W_eq (N : Nat) : W adj region N = (Expiry.model adj region).region N := by
  funext x
  exact propext ((Expiry.model adj region).region_iff x N).symm

theorem common_origin : W adj region 0 = L adj region 0 := by
  rw [W_eq, L_eq, limit]
  exact Expiry.F_eq adj region

theorem nested (N k : Nat) (x : Config (Fin n)) :
    (W adj region (N+1) x → W adj region N x) ∧
    (W adj region N x → L adj region k x) ∧
    (L adj region k x → L adj region (k+1) x) := by
  have base : W adj region N x → L adj region 0 x := by
    rw [← common_origin, W_eq, W_eq]
    exact (Expiry.model adj region).region_anti x 0 N (Nat.zero_le _)
  rw [W_eq, W_eq, L_eq, L_eq]
  rw [W_eq, L_eq] at base
  exact ⟨(Expiry.model adj region).region_step N x,
    fun h => monotone _ (enumeration n) (Nat.zero_le _) x (base h),
    monotone _ (enumeration n) (Nat.le_succ _) x⟩

theorem kill_iff (x : Config (Fin n)) :
    Kill adj region x ↔ ¬escape (game adj region) (enumeration n) x :=
  Expiry.announced_iff adj region x

theorem kill_zero (x : Config (Fin n)) (h : Kill adj region x) :
    delta (game adj region) (enumeration n) x = some 0 := by
  have hx := h 0
  rw [common_origin, L_eq, limit] at hx
  exact (delta_zero _ _ _).mpr hx

-- The score already contains the main trace. Neither auxiliary play
-- contributes an event. The natural number passed to extend is twice ρ.
theorem direct_score (s : State (Fin n))
    (ongoing : boardEnd adj region s.config = none) (repeatAt : s.config ∈ s.seen)
    (balanced : (project .pass (lap s)).total = 0)
    (passes : project .pass (lap s) ≠ []) (freeLap : project .ko (lap s) = []) :
    let g := game adj region
    let e := enumeration n
    let a := (starts s.config).1
    let d := (starts s.config).2
    let v := valuation (closed s .pass _ balanced) (closed s .ko [] rfl)
    outcome adj region s = some (
      if Kill adj region d then .dead
      else if delta g e d = none then .alive
      else extend v (delay g e a + delay g e d)) := by
  dsimp only
  have nilTotal : Word.total [] = 0 := rfl
  simp only [outcome, inspectWith, ongoing, repeatAt, ite_true,
    adjudicate_eq _ (enumeration n) (paired adj region ongoing),
    kill_iff, delta_infinite]
  by_cases he : escape (game adj region) (enumeration n) (starts s.config).2
  · by_cases hc : PassLoop.Delta.capture (game adj region) (starts s.config).2 <;>
      simp [he, hc, finishLap, balanced, passes, freeLap, nilTotal]
  · simp [he, finishLap, balanced, passes, freeLap, nilTotal]

end Regions
end Golver.TsumegoSpec.V2
