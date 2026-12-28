import Frontier.RudolphZZCochainLaurent.Proofs
import Mathlib.Data.Real.Basic

set_option autoImplicit false
set_option warningAsError true

namespace Frontier.RudolphLaurentDual

/-- A finite Laurent module with no nonzero Laurent-valued functional
is finite-dimensional over the coefficient field. -/
abbrev Finite_Stmt : Prop :=
  ∀ (M : Type) [AddCommGroup M] [Module ℝ M] [Module (LaurentPolynomial ℝ) M]
    [IsScalarTower ℝ (LaurentPolynomial ℝ) M] [Module.Finite (LaurentPolynomial ℝ) M],
    (∀ f : M →ₗ[LaurentPolynomial ℝ] LaurentPolynomial ℝ, f = 0) → Module.Finite ℝ M

end Frontier.RudolphLaurentDual
