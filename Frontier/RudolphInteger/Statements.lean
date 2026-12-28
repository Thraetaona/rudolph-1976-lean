import Frontier.RudolphTwo.Statements
import Mathlib.Algebra.Module.ZMod
import Mathlib.FieldTheory.Finite.Basic

set_option autoImplicit false
set_option warningAsError true
namespace Frontier.RudolphInteger
open Frontier.RudolphSingular Frontier.RudolphTwo Frontier.RudolphCyclicRank
  Frontier.RudolphCircle Frontier.RudolphCochainCover Frontier.RudolphCochainEnds
  Frontier.RudolphFieldShift FreeAbelianGroup
noncomputable section

variable (Y : Type) [TopologicalSpace Y]
abbrev Z := (boundary2 (X := Y)).ker
abbrev B := (boundary3 (X := Y)).range.comap (Z Y).subtype
abbrev D := Z Y ⧸ B Y
def cl : Z Y →+ D Y := QuotientAddGroup.mk' (B Y)

/-- Primitivity of the kernel is enough for extension. -/
abbrev Extend_Stmt : Prop :=
  ∀ {U V : Type} [AddCommGroup U] [AddCommGroup V] [Module.IsTorsionFree ℤ V]
    (d : U →+ V) (p : ℕ) [Fact p.Prime] (χ : d.ker →+ ZMod p),
      ∃ f : U →+ ZMod p, ∀ x : d.ker, f x.val = χ x

abbrev Residue_Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (p : ℕ) [Fact p.Prime],
    Module.Finite (ZMod p) (H2 (ZMod p) X) → Finite (D X →+ ZMod p)

abbrev Real_Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Module.Finite ℝ (D X →+ ℝ) → Module.Finite ℝ (H2 ℝ X)

end
end Frontier.RudolphInteger
