import Mathlib
namespace Paradox.BitcoinPublicMath
def fieldPrime : Nat := 2^256 - 2^32 - 977
theorem fieldPrime_value : fieldPrime = 0xFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFC2F := by decide
def onCurve (x y : ZMod (2^256 - 2^32 - 977)) : Prop :=
  y^2 = x^3 + 7
-- A finite registry is a lossy index, not a secret-key inverse.
def meshBucket (x : Nat) := x % 68600
theorem distinct_same_bucket : ∃ x y : Nat, x ≠ y ∧ meshBucket x = meshBucket y := by
  exact ⟨0, 68600, by decide, by decide⟩
end Paradox.BitcoinPublicMath
