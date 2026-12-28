import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.Data.Real.Basic
import Mathlib.Data.ZMod.Basic

set_option autoImplicit false
set_option warningAsError true

namespace Frontier.RudolphResidue

/-- Finitely many shifted generators and finitely many additive residue
characters force every real Laurent-valued equivariant homomorphism to vanish.
No multiplicative relation among the R z is imposed. -/
abbrev Vanish_Stmt : Prop :=
  ∀ {D : Type} [AddGroup D] (p : ℕ) [Fact p.Prime] [Finite (D →+ ZMod p)]
    (R : ℤ → D →+ D) (S : Set D), S.Finite →
    AddSubgroup.closure {x | ∃ s ∈ S, ∃ z : ℤ, x = R z s} = ⊤ →
    ∀ f : D →+ LaurentPolynomial ℝ,
      (∀ z x, f (R z x) = LaurentPolynomial.T z * f x) → f = 0

end Frontier.RudolphResidue
