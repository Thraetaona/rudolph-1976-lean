import Frontier.RudolphBook4Unmarked.Proofs

set_option autoImplicit false
set_option warningAsError true

noncomputable section
open Set Topology
open scoped unitInterval
open Frontier.RudolphSmooth Frontier.RudolphTube Frontier.RudolphDiskExterior
  Frontier.RudolphZeroSurgery Frontier.RudolphCapPage Frontier.RudolphBookSum
  Frontier.RudolphMeridianLog Frontier.RudolphSingular Frontier.RudolphCircle
  Frontier.RudolphBookActual Frontier.RudolphBookGlue Frontier.RudolphBookSatellite
  FreeAbelianGroup
open Frontier.RudolphBook4Angle Frontier.RudolphPatternFlow Frontier.RudolphBook4Collar Frontier.RudolphBook4Unmarked
namespace Frontier.RudolphBook4Shear

variable {m : ℕ} {W : Fin m → Chart} {d : Loop} {e : OpenPartialHomeomorph E E}
    {a r : ℝ} {P : Type} [TopologicalSpace P] {i : C(PiecesOf W,E)} {j : C(P × Circle,E)}

/-- First argument is the disk meridian, second the disk longitude.
The normal parameter on the connector is left completely free. -/
def Along (e : OpenPartialHomeomorph E E) (a : ℝ) (j : C(P × Circle,E))
    (u : Circle → P) (q : C(Torus,Circle)) : Prop :=
  ∀ w z, ∃ v, j (u (q (w,z)),v) = ringAt e a (z,w)

/-- Only the longitudinal coordinate needs a zero winding meridian.
A map through a filled disk automatically provides this. -/
abbrev Disk_Stmt : Prop :=
  ∀ q : C(Torus,Circle), (∃ g : C(↥disk2,Circle), ∀ w : Circle,
    g ⟨w,(Circle.norm_coe w).le⟩ = q (w,1)) → Untwisted q

abbrev Shear_Stmt : Prop :=
  ∀ {m : ℕ} {W : Fin m → Chart} {d e r}, RudolphTube.Tube d e r →
    ∀ {a}, 0 < a → a < r → ∀ {P : Type} [TopologicalSpace P]
      {i : C(PiecesOf W,E)} {j : C(P × Circle,E)}, Parts W e a P i j →
    ∀ {u : Circle → P} {q}, Along e a j u q → Fiberwise q → Untwisted q →
    ∃ i' j', Unmarked W e a P i' j'

end Frontier.RudolphBook4Shear
end
