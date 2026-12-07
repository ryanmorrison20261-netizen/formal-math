import Mathlib
namespace Paradox.Observer
theorem iterate_observation {S Q : Type*} (T : S → S) (q : S → Q)
    (U : Q → Q) (h : ∀ s, q (T s) = U (q s)) (n : Nat) (s : S) :
    q ((T^[n]) s) = (U^[n]) (q s) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', h, ih]
theorem affine_comp {R : Type*} [CommRing R] (a b c d x : R) :
    a * (c * x + d) + b = (a*c)*x + (a*d+b) := by ring
theorem factor956 : (956 : Nat) = 2^2 * 239 := by decide
theorem hex956 : (956 : Nat) = 0x3BC := by decide
theorem binary956 : (956 : Nat) = 0b1110111100 := by decide
theorem residue956 : (956 : Nat) % 251 = 203 ∧ 956 % 257 = 185 ∧ 956 % 263 = 167 := by decide
theorem gcd956 : Nat.gcd 956 100 = 4 := by decide
theorem lcm956 : Nat.lcm 956 100 = 23900 := by decide
theorem unsafe_cancel : (2 : ZMod 4) * 1 = 2 * 3 ∧ (1 : ZMod 4) ≠ 3 := by decide
theorem naive_quotient_failure : ((257 : Nat) % 257) % 16 ≠ 257 % 16 := by decide
end Paradox.Observer
