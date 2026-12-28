import Frontier.RudolphBookSatellite.Proofs
import Frontier.RudolphCableChain.Proofs

set_option autoImplicit false
set_option warningAsError true

noncomputable section
open Set Complex
open Frontier.RudolphPhase Frontier.RudolphFlight

open Frontier.RudolphPatternChart Frontier.RudolphBookGlue

open Frontier.RudolphPatternFlow Frontier.RudolphSmooth

open Frontier.RudolphBookSatellite Frontier.RudolphLongitude
namespace Frontier.RudolphBookBasis

def initial (x : Point) : E := RudolphLongitude.chart x.1 x.2

def rotate (b t : ℝ) (z : E) : E :=
  ((cis (t*b):ℂ) * z.1,(cis t:ℂ)*z.2)

abbrev Base_Stmt : Prop :=
  (∀ z : Circle, initial (z,0) = standard z) ∧
  (∀ r : ℝ, 0 < r → r < 1 →
    outside initial r = sphere3 ∩ {z | r ≤ ‖z.2‖} ∧ Ready initial r ∧
    ∀ b, ∃ B, Marked initial r b B ∧
      (∀ x, B.phase x = direction x.val.2) ∧
      ∀ t x, (B.flow.go (t,x)).val = rotate b t x.val)

end Frontier.RudolphBookBasis
end
