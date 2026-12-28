import Frontier.Portfolio08Charts.Proofs
import Canon.Other.Proofs.Lemmas.Topology.SingularHomology.RudolphOrientation
import Frontier.RudolphDual4Orbit.Proofs
import Frontier.RudolphFusion.Proofs

set_option autoImplicit false
set_option warningAsError true

namespace Frontier.RudolphDomain
open Canon Topology Set Frontier.RudolphSmooth Frontier.RudolphFilled Frontier.RudolphTube
  Frontier.RudolphDual4Orbit Frontier.RudolphDual4Pullback Frontier.RudolphSpace
  Frontier.RudolphSingular Frontier.RudolphHeightBoundary Frontier.RudolphPageDual
noncomputable section

abbrev Euclid := EuclideanSpace ℝ (Fin 4)

abbrev Ambient_Stmt : Prop :=
  ∀ {X : Type} [TopologicalSpace X], IsTopologicalManifoldWithBoundary 4 X →
    ∀ f : (↥(manifoldInterior 4 X)) → Euclid, IsOpenEmbedding f → IsOrientableManifold 4 X

abbrev Base_Stmt : Prop :=
  ∀ {d e r a}, Tube d e r → 0 < a → a < r →
    IsTopologicalManifoldWithBoundary 4 (↥(K d e a)) ∧
    manifoldBoundary 4 (↥(K d e a)) = Subtype.val ⁻¹' full d e a ∧
    Class (↥(K d e a))

abbrev Actual_Stmt : Prop :=
  ∀ {d e r a}, Tube d e r → 0 < a → a < r →
  ∀ {G : Type} [AddGroup G] [TopologicalSpace G]
    {x : ↥(complement d)} {ρ : Travel x →+ G}
    {W : FiberBundleCore ↥(complement d) ↥(complement d) G}
    {l : G →+ ℤ} {h : W.TotalSpace → ℝ} {u : G}
    (reg : Regular ρ W), l u = 1 → Both W l h →
    RudolphDual4Compact.Oriented (inside W.proj (K d e a) (full d e a))
      (RudolphDual4Cover.turns reg (K d e a) u)

end
end Frontier.RudolphDomain
