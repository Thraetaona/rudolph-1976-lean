import Frontier.RudolphRealOrbit.Statements
import Frontier.RudolphSheetTransfer.Statements
import Frontier.RudolphHeightBoundary.Statements
import Frontier.RudolphFullRank.Statements
import Frontier.RudolphPairRank.Statements
import Frontier.RudolphOuter.Statements
import Frontier.RudolphOuterH1.Statements
import Frontier.RudolphRepresent.Statements

set_option autoImplicit false
set_option warningAsError true
namespace Frontier.RudolphCoverRank
open Frontier.RudolphSmooth Frontier.RudolphSingular Frontier.RudolphTube Frontier.RudolphFilled
  Frontier.RudolphSpace Frontier.RudolphCyclicRank Frontier.RudolphRealOrbit
  Frontier.RudolphCochainCover Frontier.RudolphCochainEnds Frontier.RudolphCocycles
  Frontier.RudolphHeight Frontier.RudolphHeightBoundary Frontier.RudolphStep
  Frontier.RudolphTower Frontier.RudolphLift
open scoped unitInterval
noncomputable section

variable {Y X : Type} [TopologicalSpace Y] [TopologicalSpace X]

def Detects (k : Type) [Field k] (A : Set Y) (h : Y → ℝ) : Prop :=
  IsCompact (zeroSet h) ∧
  ∀ z : Cochains k (RudolphCochainCover.Rel A Δ2), cob k A z = 0 →
    ((∃ (L : Set Y) (u : Cochains k (RudolphCochainCover.Rel A Δ2)), IsCompact L ∧
      Near L u ∧ cob k A u = second h z) ↔
       ∃ g : Cochains k (RudolphCochainCover.Rel A I), z = g.comp (rel2 k A))

def OnPair (k : Type) [Field k] (p : Y → X) (K F : Set X) : Prop :=
  let D := p ⁻¹' K
  let A := {y : ↥D | p y.val ∈ F}
  Module.Finite k (H2 k Y) ∧ Module.Finite k (H2 k ↥D) ∧
    Module.Finite k (H1 k ↥(p ⁻¹' F)) ∧
    Module.Finite k (Homology (rel2 k A) (rel3 k A)) ∧
    ∀ h : Y → ℝ, CutLaw p h → Detects k A (fun y => h y.val)

/-- Applies also when the whole lifted boundary has multiple components. -/
abbrev Rank_Stmt : Prop :=
  ∀ (xs : List Loop) (k d : Loop), HasSum xs k → Disk k d →
    ∀ {e : OpenPartialHomeomorph E E} {r a : ℝ}, Tube d e r → 0 < a → a < r →
    ∀ {x : ↥(complement d)}, x ∈ RudolphFullRank.old d e a →
    ∀ (t : Path x x), (∀ u, t u ∈ RudolphFullRank.old d e a) → Integral t →
    ∀ {deg : Travel x →+ ℤ} {Z : FiberBundleCore ↥(complement d) ↥(complement d) ℤ},
    Regular deg Z → deg (cls t) = 1 →
      (∀ (F : Type) [Field F], Module.Finite F (H2 F Z.TotalSpace)) ∧
      (∀ (p : ℕ) [Fact p.Prime], OnPair (ZMod p) Z.proj (K d e a) (full d e a)) ∧
      OnPair ℝ Z.proj (K d e a) (full d e a) ∧
      ∀ {G : Type} [AddGroup G] [TopologicalSpace G] {π : Travel x →+ G}
        {W : FiberBundleCore ↥(complement d) ↥(complement d) G}, Regular π W →
      ∀ (l : G →+ ℤ) [Finite l.ker], l (π (cls t)) = 1 →
        IsCoveringMap (RudolphTower.forget Z W l) →
        ∀ (p : ℕ) [Fact p.Prime], (∀ g : l.ker, p • g = 0) →
        OnPair (ZMod p) W.proj (K d e a) (full d e a) ∧ OnPair ℝ W.proj (K d e a) (full d e a)

end
end Frontier.RudolphCoverRank
