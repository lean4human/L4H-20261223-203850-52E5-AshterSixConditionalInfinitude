import Target
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Nat.Prime.Basic

theorem wishpool_solution : wishpool_target_prop := by
  intro h
  constructor
  · intro B
    by_contra hle
    obtain ⟨p, q, hp, hq, h2p, _, hpq⟩ := h (Nat.factorial (B + 2)) (Nat.factorial_pos (B + 2))
    have hpB : p ≤ B := Nat.le_of_not_lt fun hgt => hle ⟨p, hgt, hp, h2p⟩
    have hpdvd : p ∣ Nat.factorial (B + 2) := Nat.dvd_factorial hp.pos (by omega)
    have hpdvd6 : p ∣ 6 * Nat.factorial (B + 2) := dvd_mul_of_dvd_right hpdvd 6
    rw [← hpq] at hpdvd6
    have hpdvdq : p ∣ q := (Nat.dvd_add_right (dvd_refl p)).mp hpdvd6
    have heq : p = q := (Nat.prime_dvd_prime_iff_eq hp hq).mp hpdvdq
    have hfact : B + 2 ≤ Nat.factorial (B + 2) := Nat.self_le_factorial (B + 2)
    omega
  · intro B
    by_contra hle
    obtain ⟨p, q, hp, hq, _, h4q, hpq⟩ := h (Nat.factorial (B + 2)) (Nat.factorial_pos (B + 2))
    have hqB : q ≤ B := Nat.le_of_not_lt fun hgt => hle ⟨q, hgt, hq, h4q⟩
    have hqdvd : q ∣ Nat.factorial (B + 2) := Nat.dvd_factorial hq.pos (by omega)
    have hqdvd6 : q ∣ 6 * Nat.factorial (B + 2) := dvd_mul_of_dvd_right hqdvd 6
    rw [← hpq] at hqdvd6
    have hqdvdp : q ∣ p := (Nat.dvd_add_left (dvd_refl q)).mp hqdvd6
    have heq : q = p := (Nat.prime_dvd_prime_iff_eq hq hp).mp hqdvdp
    have hfact : B + 2 ≤ Nat.factorial (B + 2) := Nat.self_le_factorial (B + 2)
    omega
