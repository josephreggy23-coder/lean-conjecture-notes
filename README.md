<!-- umbrella-banner -->
<p align="center"><img src=".github/banner-inter.png" alt="Formally Verified Notes on Open Polynomial Conjectures" width="100%"><br><sub>Banner: EEG recording photo by Laurens R. Krol, <a href="https://creativecommons.org/licenses/by/4.0/">CC BY 4.0</a>, cropped and desaturated.</sub></p>
<!-- /umbrella-banner -->

<!-- /umbrella-banner -->

<!-- /umbrella-banner -->

<!-- /umbrella-banner -->

# leanconjectures

Short notes on open conjectures, with exact checkers and Lean 4 proofs. Each result states what is proved, what is computed and what remains open. **Featured: [a counterexample to Conjecture 4 on Gonchar polynomials](https://github.com/josephreggy23-coder/gonchar-counterexample) (d = 14), fully proved in Lean 4.** Results 1 to 4 below do not fully prove or disprove a conjecture.

| # | Result | Proof status | Lean |
|---|---|---|---|
| 1 | [Turning point for third-order Stirling cycle zeros](results/1-turning-point/paper.pdf) | Closed form proved; convergence of zeros heuristic | Key identities and existence |
| 2 | [Deb–Sokal 7.5 and 7.7 for 2 ≤ n ≤ 120](results/2-half-plane-n-120/paper.pdf) | Exact integer computation | No |
| 3 | [Sun's 12,082 universal sums below 10^8](results/3-universal-sums-1e8/paper.pdf) | Exhaustive computation, one program | No |
| 4 | [A recurrence step that does not preserve stability](results/4-step-counterexample/paper.pdf) | Proved; does not refute 7.5 | All but Routh–Hurwitz |

## Verify

```sh
lake exe cache get
lake env lean results/1-turning-point/StirlingTip.lean
lake env lean results/4-step-counterexample/StepCounterexample.lean
python results/2-half-plane-n-120/verify_hurwitz.py 120
python results/1-turning-point/tip_constants.py       # needs mpmath
python results/1-turning-point/check_tip_numerics.py  # needs python-flint, numpy; slow
```

Result 3 (MSVC): `cl /O2 /EHsc /std:c++17 universal_tuples.cpp`, then `universal_tuples tuples.txt 1e8 0 8`.

Lean 4.36.0 with Mathlib v4.36.0. No `sorry`, no `native_decide`. Axioms: `propext`, `Classical.choice`, `Quot.sound`.

## Status

Not peer reviewed. A bounded prior-art search on 30 November 2026 found no earlier posting of these results. Priority is not asserted; corrections are welcome through issues.

## Sources

- B. Deb and A. D. Sokal, [arXiv:2507.18959](https://arxiv.org/abs/2507.18959)
- Z.-W. Sun, [arXiv:1502.03056](https://arxiv.org/abs/1502.03056) and [OEIS A286944](https://oeis.org/A286944)
