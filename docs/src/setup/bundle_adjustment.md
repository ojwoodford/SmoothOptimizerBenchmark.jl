# Sparse Bundle Adjustment: how the rows were run

Back to the problem page: [Sparse Bundle Adjustment](../problems/bundle_adjustment.md).

---

## What the recommender returned

At each case, before any row runs, the harness asks NLLSModel's `recommendoptimizer` for a configuration, on the model the `SecondOrderOptimization` row runs on and with the table's thread count; that row runs exactly what it returns, and the other rows follow its linear solve where their package offers one (the column "Follows the recommendation" below). The benchmark chooses nothing itself. The recommender's own time, below, is not in any row's time. Its answer depends on timings it takes, so it can differ between the two tables and between runs: this is what each case ran.

| Cameras Ncam | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 4 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.000589 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.000492 |
| 8 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.323 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.00166 |
| 12 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.00223 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.00259 |
| 16 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.00373 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.00397 |
| 24 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.00968 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.00955 |
| 32 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.0352 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.0187 |
| 48 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.228 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.0535 |
| 64 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.332 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.112 |
| 96 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.543 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.437 |
| 128 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.679 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.765 |
| 192 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 1.41 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 2.43 |
| 256 | `levenbergmarquardt` · `hessian` · `eliminate` · `sparse` · `cholesky` · `Float64` | 8.88 | `levenbergmarquardt` · `hessian` · `eliminate` · `sparse` · `cholesky` · `Float64` | 11.8 |

Only `SecondOrderOptimization` can follow a `Float32` recommendation: no other package offers single precision as an option on the model it is given.

---

## Which model each row runs on, and how it stops

Each row runs on its package's native model, or on the `Standalone` model if its package has none here (see the [overview](../index.md)). The criteria are the benchmark's gradient, step and relative cost-change tolerances, as far as the package offers them; the overview's table says what each is called in each package.

| Row | Model | Stopping criteria given | Follows the recommendation |
|:---|:---|:---|:---|
| `CaNNOLeS` | `BundleAdjustmentModels` | gradient | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| `Ipopt` | `BundleAdjustmentModels` | gradient, step | no: no counterpart: Ipopt runs its bundled MUMPS only |
| `JSOSolvers (tron)` | `BundleAdjustmentModels` | gradient | no: no counterpart: trunk and tron are matrix-free |
| `JSOSolvers (trunk)` | `BundleAdjustmentModels` | gradient | no: no counterpart: trunk and tron are matrix-free |
| `MadNLP` | `BundleAdjustmentModels` | gradient | yes: linear solve |
| `SecondOrderOptimization` | `NLLSModel` | gradient, step, relative cost change | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each size, exactly what NLLSModel's `recommendoptimizer` returns for that case, on the model above, with the table's thread count; nothing is fixed in the problem's code.

---
