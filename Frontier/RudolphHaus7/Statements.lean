import Frontier.RudolphAligned.Proofs
import Frontier.RudolphEnds4.Proofs
import Frontier.RudolphCurrent5.Proofs
import Frontier.RudolphCurrent6.Proofs
import Frontier.RudolphReturn6.Proofs

set_option autoImplicit false
set_option warningAsError true
set_option maxHeartbeats 2500000
noncomputable section
open Frontier.RudolphSingular Frontier.RudolphCircle Frontier.RudolphPageH1
  Frontier.RudolphSmall Frontier.RudolphModel5 Frontier.RudolphCaps5Glue
  FreeAbelianGroup Set Topology
open scoped unitInterval
open Canon Frontier.RudolphPageCups Frontier.RudolphFlux Frontier.RudolphDual4Cap
  Frontier.RudolphStokes Frontier.RudolphDual4Coordinates Frontier.RudolphOriented
  Frontier.RudolphPrism5 Frontier.RudolphLocal5 Frontier.RudolphCross5 Frontier.RudolphLocal6
  Frontier.RudolphCohom6Radial Frontier.RudolphCohom6Restrict Frontier.RudolphCohom6Collar
  Frontier.RudolphCohom6Chain Frontier.RudolphCohom6Cup
  Frontier.RudolphBookAnnuli Frontier.RudolphBookCyclic Frontier.RudolphCaps5Open
variable {X Y S B D : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace S]
namespace Frontier.RudolphHaus7

def radius (γ : B → C(Circle,S)) (x : Space γ) : ℝ :=
  Sum.elim (fun _ => 1) (fun t => ‖t.2.val‖) x.val

abbrev Haus_Stmt : Prop :=
  ∀ {B S : Type} [TopologicalSpace S] [T2Space S] (γ : B → C(Circle,S)),
    Continuous (radius γ) ∧ T2Space (Space γ)

abbrev Thick_Stmt : Prop :=
  ∀ {X B S : Type} [TopologicalSpace X] [TopologicalSpace S] [CompactSpace S] [T2Space S] [Finite B]
    {γ : B → C(Circle,S)}, Thick (X × Circle) →
    ∀ {U : Set X}, IsOpen U → ∀ (f : C(↥U,Space γ)), IsOpenEmbedding f →
    range (base γ) ⊆ range f →
    (∀ b : B, ∃ z : Core, disk γ b z ∈ range f) →
    Thick (Space γ × Circle)

end Frontier.RudolphHaus7
end
