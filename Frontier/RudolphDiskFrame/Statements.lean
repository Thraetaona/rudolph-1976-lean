import Frontier.RudolphSmooth.Statements
import Mathlib.Analysis.Normed.Module.FiniteDimension

set_option autoImplicit false
set_option warningAsError true

namespace Frontier.RudolphDiskFrame
open Frontier.RudolphSmooth
open scoped ContDiff
noncomputable section

/-- One smooth field of left inverses along the entire given disk. -/
abbrev Left_Stmt : Prop :=
  ∀ k d, Disk k d → ∃ L : ℂ → E →L[ℝ] ℂ, ContDiff ℝ ∞ L ∧
    ∀ z ∈ disk2, ∀ v, L z (fderiv ℝ d z v) = v

/-- The real two-plane complement is smoothly framed on the whole disk,
including the original rim. No framing or neatness input. -/
abbrev Frame_Stmt : Prop :=
  ∀ k d, Disk k d → ∃ B : ℂ → ℂ →L[ℝ] E, ∀ z ∈ disk2,
    ContDiffAt ℝ ∞ B z ∧ Function.Injective (fun p : E => fderiv ℝ d z p.1 + B z p.2)

end
end Frontier.RudolphDiskFrame
