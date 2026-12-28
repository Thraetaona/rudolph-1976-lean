import Frontier.RudolphAligned.Proofs
import Frontier.RudolphEnds4.Proofs
import Frontier.RudolphCurrent5.Proofs

set_option autoImplicit false
set_option warningAsError true
set_option maxHeartbeats 1800000
noncomputable section
namespace Frontier.RudolphJets6
open Frontier.RudolphEichlerDivisors Module

/-- Linear models of the divisor estimate, without analytic representatives. -/
abbrev Realize_Stmt : Prop :=
  ∀ g m a b : ℕ, 0 < a → (m : ℤ) = (g : ℤ) - 1 + a - b →
    Nonempty (Jets g m a b)

abbrev Empty_Stmt : Prop :=
  ∀ g m : ℕ, Jets g m 0 0 → g ≤ m

end Frontier.RudolphJets6
end
