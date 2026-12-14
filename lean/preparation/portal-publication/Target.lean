import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (G : Type*) [Group G] [Finite G] (H : Subgroup G) (n : ℕ)
    (T : Set G) (ρ : H ≃* H) (c : T → H) (κ : G ≃ G),
    2 ≤ n →
    (1 : G) ∈ T →
    (∀ a : G, ∃! t : T, ∃ h : H, a = (h : G) * (t : G)) →
    (∀ t : T, (t : G) = 1 → c t = 1) →
    (∀ (h : H) (t : T), κ ((h : G) * (t : G)) =
      (ρ h : G) * (c t : G) * (t : G)) →
    let iterate (f : H → H) (k : ℕ) (x : H) : H :=
      Nat.rec (motive := fun _ => H) x (fun _ d => f d) k
    let kernelConditions : Subgroup G → Prop := fun K =>
      K.Normal ∧
      (∀ h : H, (iterate (ρ : H → H) n h : G) * (h : G)⁻¹ ∈ K) ∧
      (∀ t : T,
        (↑(iterate (fun d : H => ρ d * c t) n (1 : H)) : G) ∈ K) ∧
      (∀ h : H, (h : G) ∈ K → (ρ h : G) ∈ K)
    ∀ (N : Subgroup G) [N.Normal], kernelConditions N →
      (∀ K : Subgroup G, kernelConditions K → N ≤ K) →
      let q : G →* G ⧸ N := QuotientGroup.mk' N
      ((∀ a g : G, g ∈ N → (κ a)⁻¹ * κ (a * g) ∈ N) ↔
        (∀ (t u : T) (h : H), q (t : G) = q ((h : G) * (u : G)) →
          q ((c t : G) * (h : G)) = q ((ρ h : G) * (c u : G))))
