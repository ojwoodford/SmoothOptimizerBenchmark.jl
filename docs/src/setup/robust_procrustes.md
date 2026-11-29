# Robust Procrustes on SO(d): how the rows were run

Back to the problem page: [Robust Procrustes on SO(d)](../problems/robust_procrustes.md).

---

## What the recommender returned

At each case, before any row runs, the harness asks NLLSModel's `recommendoptimizer` for a configuration, on the model the `SecondOrderOptimization` row runs on and with the table's thread count; that row runs exactly what it returns, and the other rows follow its linear solve where their package offers one (the column "Follows the recommendation" below). The benchmark chooses nothing itself. The recommender's own time, below, is not in any row's time. Its answer depends on timings it takes, so it can differ between the two tables and between runs: this is what each case ran.

| Matrix Dimension d | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 3 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 5.27e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 1.04e-05 |
| 4 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 1.89 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.304 |
| 5 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 4.19 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.467 |
| 6 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.48 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.349 |
| 8 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.47 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.339 |
| 10 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.46 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.349 |
| 13 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.5 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.389 |
| 16 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.59 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.44 |
| 20 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.76 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.562 |
| 26 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 2.12 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.983 |
| 32 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 2.65 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.7 |

Only `SecondOrderOptimization` can follow a `Float32` recommendation: no other package offers single precision as an option on the model it is given.

---

## Which model each row runs on, and how it stops

Each row runs on its package's native model, or on the `Standalone` model if its package has none here (see the [overview](../index.md)). The criteria are the benchmark's gradient, step and relative cost-change tolerances, as far as the package offers them; the overview's table says what each is called in each package.

| Row | Model | Stopping criteria given | Follows the recommendation |
|:---|:---|:---|:---|
| `Manopt (LevenbergMarquardt)` | `Manifolds` | gradient, step | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| `SecondOrderOptimization` | `NLLSModel (Specialized)` | gradient, step, relative cost change | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each size, exactly what NLLSModel's `recommendoptimizer` returns for that case, on the model above, with the table's thread count; nothing is fixed in the problem's code.

---
