import Frontier.RudolphZZSingular.Statements
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

set_option autoImplicit false
set_option warningAsError true

namespace Frontier.RudolphCircle
open scoped unitInterval
open Frontier.RudolphSingular
noncomputable section

/-- A single positive turn. Reversing a normal coordinate amounts to
conjugating the chosen inclusion and retraction. -/
def turn : Path (1 : Circle) 1 where
  toFun u := Circle.exp (2 * Real.pi * (u : ℝ))
  continuous_toFun := by fun_prop
  source' := by simp
  target' := by simp

abbrev Integral_Stmt : Prop := Integral turn

abbrev Transfer_Stmt : Prop :=
  ∀ {X : Type} [TopologicalSpace X] (i : C(Circle,X)) (r : C(X,Circle)),
    (i.comp r).Homotopic (ContinuousMap.id X) → (∀ z, r (i z) = z) →
    ∀ (t : Path (i 1) (i 1)), (∀ u, t u = i (turn u)) → Integral t

end
end Frontier.RudolphCircle
