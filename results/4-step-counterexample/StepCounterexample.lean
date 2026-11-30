import Mathlib
/-! One step c ↦ (n-1+2D)[(1+nx)c+2x²c'], D = x d/dx, at n = 4 applied to
p = x(100x²+2x+100). Coefficient rule: [x^k] = (n+2k-1)(p_k+(n+2k-2)p_{k-1}). -/
open Polynomial
noncomputable def p : ℝ[X] := 100*X^3 + 2*X^2 + 100*X
noncomputable def step (n : ℕ) (c : ℝ[X]) : ℝ[X] :=
  let g := (1 + (n:ℝ[X])*X)*c + 2*X^2*derivative c
  ((n:ℝ[X])-1)*g + 2*X*derivative g
theorem step_p : step 4 p = X*(11000*X^3 + 1044*X^2 + 4214*X + 500) := by
  have d (k : ℕ) : derivative (k : ℝ[X]) = 0 := derivative_natCast
  have d2 : derivative (2 : ℝ[X]) = 0 := by exact_mod_cast d 2
  have d3 : derivative (3 : ℝ[X]) = 0 := by exact_mod_cast d 3
  have d4 : derivative (4 : ℝ[X]) = 0 := by exact_mod_cast d 4
  have d100 : derivative (100 : ℝ[X]) = 0 := by exact_mod_cast d 100
  simp only [step, p, derivative_add, derivative_mul, derivative_X_pow, derivative_X, derivative_one,
    Nat.cast_ofNat, map_ofNat, map_zero, d2, d3, d4, d100]
  have c2 : (C (2:ℝ) : ℝ[X]) = 2 := rfl
  norm_num [c2]
  ring
/-- roots of p (besides 0) have negative real part -/
theorem p_stable (z : ℂ) (h : 100*z^2 + 2*z + 100 = 0) : z.re < 0 := by
  have hr := congrArg Complex.re h; have hi := congrArg Complex.im h
  simp [pow_two, Complex.mul_re, Complex.mul_im] at hr hi
  have : z.im * (200*z.re + 2) = 0 := by linarith
  rcases mul_eq_zero.mp this with h0 | h0
  · rw [h0] at hr; nlinarith [sq_nonneg z.re]
  · linarith
/-- Routh-Hurwitz fails for the image: a2*a1 < a3*a0 -/
theorem routh_fails : (1044:ℤ)*4214 < 11000*500 := by norm_num
#print axioms step_p
#print axioms p_stable
