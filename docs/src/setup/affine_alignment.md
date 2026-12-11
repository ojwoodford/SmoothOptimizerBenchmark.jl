# Dense Affine Alignment: how the rows were run

Back to the problem page: [Dense Affine Alignment](../problems/affine_alignment.md).

---

## What the recommender returned

At each case, before any row runs, the harness asks NLLSModel's `recommendoptimizer` for a configuration, on the model the `SecondOrderOptimization` row runs on and with the table's thread count; that row runs exactly what it returns, and the other rows follow its linear solve where their package offers one (the column "Follows the recommendation" below). The benchmark chooses nothing itself. The recommender's own time, below, is not in any row's time. Its answer depends on timings it takes, so it can differ between the two tables and between runs: this is what each case ran.

| Dimension n | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 1 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 4.61e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 4.87e-05 |
| 2 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 6.03e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000105 |
| 3 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 1.68e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 1.66e-05 |
| 4 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.0303 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.0169 |
| 6 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.000229 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.000197 |
| 8 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.000191 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.000256 |
| 12 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00125 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00176 |
| 16 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.0125 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00886 |
| 20 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.03 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.0291 |
| 24 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.0726 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.105 |
| 28 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.146 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.28 |
| 32 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.283 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.676 |

Only `SecondOrderOptimization` can follow a `Float32` recommendation: no other package offers single precision as an option on the model it is given.

---

## Which model each row runs on, and how it stops

Each row runs on its package's native model, or on the `Standalone` model if its package has none here (see the [overview](../index.md)). The criteria are the benchmark's gradient, step and relative cost-change tolerances, as far as the package offers them; the overview's table says what each is called in each package.

| Row | Model | Stopping criteria given | Follows the recommendation |
|:---|:---|:---|:---|
| `CaNNOLeS` | `JuMP` | gradient | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| `Ipopt` | `JuMP` | gradient, step | no: no counterpart: Ipopt runs its bundled MUMPS only |
| `JSOSolvers (tron)` | `JuMP` | gradient | no: no counterpart: trunk and tron are matrix-free |
| `JSOSolvers (trunk)` | `JuMP` | gradient | no: no counterpart: trunk and tron are matrix-free |
| `LeastSquaresOptim (Dogleg)` | `Standalone` | gradient, step, relative cost change | yes: linear solve |
| `LeastSquaresOptim (LM)` | `Standalone` | gradient, step, relative cost change | yes: linear solve |
| `MadNLP` | `JuMP` | gradient | yes: linear solve |
| `NonlinearSolve (LM)` | `Standalone` | its own defaults | partly: its default at 1, 2, 3 (a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver) |
| `NonlinearSolve (TrustRegion)` | `Standalone` | its own defaults | partly: its default at 1, 2, 3 (a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver) |
| `Optim (Newton)` | `Standalone` | gradient, step, relative cost change | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `Optim (NewtonTrustRegion)` | `Standalone` | gradient, step, relative cost change | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `SecondOrderOptimization` | `NLLSModel` | gradient, step, relative cost change | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each size, exactly what NLLSModel's `recommendoptimizer` returns for that case, on the model above, with the table's thread count; nothing is fixed in the problem's code.

The `JuMP` model is built up to ``n = 16`` and not above: its build took 16 s at ``n = 12``, 189 s at ``n = 16`` and over 300 s at ``n = 20`` (measured 2026-11-19), so at ``n = 20`` and above the rows that run on it (CaNNOLeS, Ipopt, JSOSolvers, MadNLP) are `skipped`, with that reason in the data.

---
