import Frontier.RudolphSmoothArc.Proofs
import Mathlib.Analysis.Complex.RemovableSingularity

set_option autoImplicit false
set_option warningAsError true

noncomputable section
open Set Complex Filter Topology
open scoped ContDiff ComplexConjugate
open Frontier.RudolphSmooth Frontier.RudolphSmoothBranch Frontier.RudolphSmoothSheets
open Frontier.RudolphSmoothDetour Frontier.RudolphSmoothIdentify Frontier.RudolphSmoothArc
namespace Frontier.RudolphSmoothPrimitive

/-- One nonconstant holomorphic germ contained in the zero set.
No injectivity, order, regularity on the punctured disk, or onto input. -/
def ContainsCurve (f : E → ℂ) : Prop :=
  ∃ P : Loop, AnalyticAt ℂ P 0 ∧ P 0 = 0 ∧ (¬ ∀ᶠ u in 𝓝 (0:ℂ), P u = 0) ∧
    ∀ᶠ u in 𝓝 (0:ℂ), f (P u) = 0

abbrev Primitive_Stmt : Prop :=
  ∀ f : E → ℂ, ContainsCurve f → ∃ Q, Arc f Q

abbrev Recognize_Stmt : Prop :=
  ∀ k : Loop, ∀ f : E → ℂ, ∀ ε > (0:ℝ),
    (∀ s ∈ Ioo (0:ℝ) ε, ∃ l, PositiveLink f s l ∧ Isotopic l k) →
    ContainsCurve f →
      ∃ m a y r ts, Normalized m a y r ∧ Tower m a ts ∧ Measured m a [] ts ∧
        Model k (code ts) ∧ (¬ Isotopic k standard → ts ≠ [] ∧ 1 < m)

end Frontier.RudolphSmoothPrimitive
end
