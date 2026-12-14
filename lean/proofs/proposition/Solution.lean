import Target

theorem b25_eq_iff {G : Type*} [Group G] (N : Subgroup G) [N.Normal] (x y : G) :
    QuotientGroup.mk' N x = QuotientGroup.mk' N y ↔ x⁻¹ * y ∈ N := by
  rw [QuotientGroup.mk'_apply, QuotientGroup.mk'_apply]
  exact QuotientGroup.eq

theorem wishpool_solution : wishpool_target_prop := by
  intro G _ _ H n T ρ c κ _ _ hdec _ hκ iterate kernelConditions N _ _ _ q
  have hκt : ∀ t : T, κ (t : G) = (c t : G) * (t : G) := by
    intro t
    have := hκ 1 t
    simpa using this
  constructor
  · intro L t u h htu
    have hg : (t : G)⁻¹ * ((h : G) * (u : G)) ∈ N := (b25_eq_iff N _ _).mp htu
    have hL := L (t : G) ((t : G)⁻¹ * ((h : G) * (u : G))) hg
    rw [mul_inv_cancel_left, hκt, hκ] at hL
    have hq := (b25_eq_iff N _ _).mpr hL
    have hq' : q ((c t : G) * (t : G)) = q ((ρ h : G) * (c u : G) * (u : G)) := hq
    have htu' : q (t : G) = q ((h : G) * (u : G)) := htu
    rw [map_mul, map_mul, map_mul, htu', map_mul] at hq'
    rw [map_mul, map_mul]
    have := congrArg (fun z => z * (q (u : G))⁻¹) hq'
    simpa [mul_assoc] using this
  · intro R a g hg
    obtain ⟨t, ⟨h, ha⟩, -⟩ := hdec a
    obtain ⟨u, ⟨h', hag⟩, -⟩ := hdec (a * g)
    obtain ⟨k, hkdef⟩ : ∃ k : H, h' = h * k := ⟨h⁻¹ * h', by group⟩
    have hqg : q g = 1 := (QuotientGroup.eq_one_iff g).mpr hg
    have hqa : q a = q (a * g) := by rw [map_mul, hqg, mul_one]
    rw [hag, ha, hkdef, Subgroup.coe_mul, map_mul, map_mul, map_mul] at hqa
    have hk : q (t : G) = q (k : G) * q (u : G) := by
      have := congrArg (fun z => (q (h : G))⁻¹ * z) hqa
      simpa [mul_assoc] using this
    have hk' : q (t : G) = q ((k : G) * (u : G)) := by rw [map_mul]; exact hk
    have hR := R t u k hk'
    rw [map_mul, map_mul] at hR
    have hρ : (ρ h' : G) = (ρ h : G) * (ρ k : G) := by
      rw [hkdef, map_mul, Subgroup.coe_mul]
    have hR' : q (ρ k : G) = q (c t : G) * q (k : G) * (q (c u : G))⁻¹ := by
      rw [hR]; group
    apply (QuotientGroup.eq_one_iff _).mp
    show q ((κ a)⁻¹ * κ (a * g)) = 1
    rw [hag, ha, hκ, hκ, hρ]
    simp only [map_mul, map_inv]
    rw [hk, hR']
    group
