import Mathlib.Geometry.Manifold.Instances.Real

set_option autoImplicit false
set_option warningAsError true
set_option maxHeartbeats 1500000


/-!
# The half-space is a Hausdorff space
-/

noncomputable section

namespace Canon

/-- The Euclidean half-space, a subspace of Euclidean space, is Hausdorff. -/
instance instT2SpaceEuclideanHalfSpace {n : ℕ} [NeZero n] : T2Space (EuclideanHalfSpace n) :=
  inferInstanceAs (T2Space {x : EuclideanSpace ℝ (Fin n) // 0 ≤ x 0})

end Canon

-- MODIFIED FOR THE RUDOLPH FORMALIZATION. This file was ported from Quantum topology in Lean
-- to Lean 4.34.1 and the pinned Mathlib. See ThirdParty/CHANGES.md and ThirdParty/NOTICE.
