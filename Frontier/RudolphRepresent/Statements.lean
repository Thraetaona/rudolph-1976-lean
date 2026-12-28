import Frontier.RudolphCompact.Statements
import Frontier.RudolphFieldShift.Proofs

set_option autoImplicit false
set_option warningAsError true

namespace Frontier.RudolphRepresent
open Frontier.RudolphSingular Frontier.RudolphSmooth Frontier.RudolphCompact
  Frontier.RudolphCircle Frontier.RudolphCochainCover Frontier.RudolphCochainEnds
  Frontier.RudolphSpace
noncomputable section

/-- Both coefficient systems use exactly the same finite base set.
The span contains all lifts, with no connectedness or orientation
requirements on inverse images of subspaces. -/
abbrev Represent_Stmt : Prop :=
  ∀ {k d : Loop}, Disk k d → Compress ↥(complement d) →
    ∃ S : Set (Tri ↥(complement d)), S.Finite ∧
      ∀ (Y : Type) [TopologicalSpace Y] (p : C(Y,↥(complement d))), IsCoveringMap p →
        let A := {u : Tri Y | p.comp u ∈ S}
        (∀ c : C₂ Y, boundary2 c = 0 →
          ∃ y, c - boundary3 y ∈ AddSubgroup.closure (FreeAbelianGroup.of '' A)) ∧
        ∀ (F : Type) [Field F] (c : Chains F (RudolphCochainCover.Rel (∅ : Set Y) Δ2)),
          rel2 F ∅ c = 0 → ∃ y, c - rel3 F ∅ y ∈ Submodule.span F (gen F ∅ '' A)

end
end Frontier.RudolphRepresent
