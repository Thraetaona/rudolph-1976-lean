import Frontier.RudolphJacobi8.Proofs
import Frontier.RudolphForest8A.Proofs

set_option maxHeartbeats 2000000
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
open Frontier.RudolphPatternFlow Frontier.RudolphBook4Frame Frontier.RudolphBook4Graph
  Frontier.RudolphBook4Join Frontier.RudolphPatternChart Frontier.RudolphBookBasis
  Frontier.RudolphBookNest Frontier.RudolphSmoothBranch Frontier.RudolphNestedLink
  Frontier.RudolphSignedBook Frontier.RudolphSmoothBraids Frontier.RudolphSmoothProfile
  Frontier.RudolphBookTrace Frontier.RudolphBookScale Frontier.RudolphBook4Axes
open Filter Complex
open scoped ContDiff ComplexConjugate
open Frontier.RudolphBook4Model
open Frontier.RudolphAmbientMove Frontier.RudolphAmbientTransport
open Frontier.RudolphAmbient Frontier.RudolphForest8
namespace Frontier.RudolphMotion8

abbrev Lift_Stmt : Prop := Mobility
abbrev Travel_Stmt : Prop :=
  ∀ {m : ℕ} (W : Fin m → Chart) {k l}, Isotopic k l → Grove W k → Grove W l

end Frontier.RudolphMotion8
end
