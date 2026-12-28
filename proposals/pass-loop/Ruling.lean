import ModelV2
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

end Golver.TsumegoSpec.V2
