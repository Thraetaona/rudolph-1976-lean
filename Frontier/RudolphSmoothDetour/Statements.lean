import Frontier.RudolphSmoothTorus.Statements
import Frontier.RudolphSmoothSheets.Proofs
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Analytic.ChangeOrigin

set_option autoImplicit false
set_option warningAsError true

noncomputable section
open Set Complex Filter Topology FormalMultilinearSeries Polynomial
open scoped ContDiff Classical
open Frontier.RudolphSmooth Frontier.RudolphSmoothBranch Frontier.RudolphSmoothSheets

namespace Frontier.RudolphSmoothDetour

/-- Outside first, in the order of increasing copy counts in RudolphFinish. -/
def code (ts : List Stage) := (ts.map fun z => (z.p,z.q)).reverse

def mix (t : ℝ) (f g : ℂ → ℂ) (u : ℂ) := (1-t) • f u + t • g u

/-- The same punctured disk works simultaneously for all sheets and every
time. Multiplication by each nonidentity mth root gives an actual comparison. -/
def Apart (m : ℕ) (f g : ℂ → ℂ) : Prop :=
  ∀ᶠ u in 𝓝 (0 : ℂ), u ≠ 0 → ∀ ζ : ℂ, ζ^m = 1 → ζ ≠ 1 →
    ∀ t : ℝ, mix t f g (ζ*u) ≠ mix t f g u

abbrev Analytic_Stmt : Prop :=
  ∀ m a y r, Normalized m a y r → AnalyticAt ℂ y 0 ∧ y 0 = 0

abbrev Match_Stmt : Prop :=
  ∀ m n a b ts us, Tower m a ts → Tower n b us → code ts = code us →
    m = n ∧ ∀ ζ : ℂ, ζ^m = 1 → ζ ≠ 1 →
      ∃ k ∈ ts.map Stage.β, (∀ j < k, a j * ζ^j = a j ∧ b j * ζ^j = b j) ∧
        a k * ζ^k ≠ a k ∧ b k * ζ^k ≠ b k

abbrev Detour_Stmt : Prop :=
  ∀ m n a b y w r s ts us, Normalized m a y r → Normalized n b w s →
    Tower m a ts → Tower n b us → code ts = code us →
    m = n ∧ ∃ c : ℂ, c.re = 1 ∧ Apart m y (fun u => c * y u) ∧
      Apart m (fun u => c * y u) w

end Frontier.RudolphSmoothDetour
end
