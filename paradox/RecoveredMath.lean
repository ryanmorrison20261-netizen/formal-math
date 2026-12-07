import Mathlib
namespace Paradox.Recovered
theorem tree_counts : (List.range 7).map (fun i => (7 : Nat) ^ (i+1)) = [7,49,343,2401,16807,117649,823543] := by decide
theorem configuration_count : 25 * 10 * 7 * 343 = (600250 : Nat) := by decide
def bucket (x : Nat) : Nat := x % 68600
theorem bucket_bound (x : Nat) : bucket x < 68600 := by
  unfold bucket
  omega
theorem bucket_collision (x : Nat) : bucket (x + 68600) = bucket x := by
  unfold bucket
  omega
def shear (a b : ZMod 7) := (a+b,b)
def unshear (a b : ZMod 7) := (a-b,b)
theorem shear_inverse (a b : ZMod 7) : unshear (shear a b).1 (shear a b).2 = (a,b) := by
  simp [shear, unshear]
theorem reciprocal_100 (x : ZMod 100) : 3 * (67 * x) = x := by
  calc
    3 * (67 * x) = (3 * 67) * x := by ring
    _ = x := by have h : (3 * 67 : ZMod 100) = 1 := by decide
                rw [h, one_mul]
end Paradox.Recovered
