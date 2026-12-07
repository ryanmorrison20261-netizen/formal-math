import Mathlib

namespace Paradox

def meshIndex (a b c : Fin 7) : Nat :=
  49 * a.val + 7 * b.val + c.val

theorem mesh_size : 7 ^ 3 = (343 : Nat) := by decide
theorem registry_size : 7 ^ 3 * 200 = (68600 : Nat) := by decide
theorem hex_binary_space : (16 : Nat) ^ 64 = 2 ^ 256 := by decide

theorem mesh_bound (a b c : Fin 7) : meshIndex a b c < 343 := by
  have ha := a.isLt
  have hb := b.isLt
  have hc := c.isLt
  unfold meshIndex
  omega

theorem mesh_injective (a b c x y z : Fin 7)
    (h : meshIndex a b c = meshIndex x y z) :
    a = x ∧ b = y ∧ c = z := by
  have ha := a.isLt
  have hb := b.isLt
  have hc := c.isLt
  have hx := x.isLt
  have hy := y.isLt
  have hz := z.isLt
  unfold meshIndex at h
  constructor
  · apply Fin.ext
    omega
  constructor
  · apply Fin.ext
    omega
  · apply Fin.ext
    omega

theorem mesh_surjective (n : Fin 343) :
    ∃ a b c : Fin 7, meshIndex a b c = n.val := by
  have hn := n.isLt
  refine ⟨⟨n.val / 49, by omega⟩,
    ⟨(n.val / 7) % 7, by omega⟩,
    ⟨n.val % 7, by omega⟩, ?_⟩
  unfold meshIndex
  dsimp
  omega

end Paradox
