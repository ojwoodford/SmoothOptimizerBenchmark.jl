# Robust Procrustes on SO(d): how the rows were run

Back to the problem page: [Robust Procrustes on SO(d)](../problems/robust_procrustes.md).

---

## What the recommender returned

At each case the `SecondOrderOptimization` row runs the configuration NLLSModel's `recommendoptimizer` returned for it, on the model that row runs on and with the table's thread count; the other rows follow its iterator and its linear solve where their package offers them (the columns "Follows the recommended iterator" and "Follows the recommended linear solve" below). The benchmark chooses nothing itself. The recommender's answer depends on timings it takes, so it can differ between the two tables and between runs; the recommendations are therefore computed once, before the timing runs (`scripts/pin_recommendations.jl`), and pinned in `data/pinned_recommendations.toml`, so that every run times the same configurations. The recommender's own time, below, is from that computation and is not in any row's time. This is what each case ran.

| Matrix Dimension d | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 3 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 4.96e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 5.15e-05 |
| 4 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 2.65 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 2.13 |
| 5 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 4.44 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 3.13 |
| 6 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 2.28 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.18 |
| 8 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 2.03 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.02 |
| 10 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 2.06 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.997 |
| 13 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 2.08 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.03 |
| 16 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 2.27 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.1 |
| 20 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 2.25 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.16 |
| 26 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 2.49 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.36 |
| 32 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 2.72 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.84 |

Only `SecondOrderOptimization` can follow a `Float32` recommendation: no other package offers single precision as an option on the model it is given.

---

## Which model each row runs on, and how it stops

Each row runs on its package's native model, or on the `Standalone` model if its package has none here (see the [overview](../index.md)). The criteria are the benchmark's gradient, step and relative cost-change tolerances, as far as the package offers them; the overview's table says what each is called in each package.

| Row | Model | Stopping criteria given | Follows the recommended iterator | Follows the recommended linear solve |
|:---|:---|:---|:---|:---|
| `Manopt` | `Manifolds` | gradient, step | no: runs LevenbergMarquardt: Manopt has no dogleg method for least squares | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| `SecondOrderOptimization` | `NLLSModel (Specialized)` | gradient, step, relative cost change | yes: it runs the recommendation | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each size, exactly what NLLSModel's `recommendoptimizer` returned for that case, on the model above, with the table's thread count, computed before the timing runs and pinned (`data/pinned_recommendations.toml`); nothing is fixed in the problem's code.

---
