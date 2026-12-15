# Sparse Bundle Adjustment: how the rows were run

Back to the problem page: [Sparse Bundle Adjustment](../problems/bundle_adjustment.md).

---

## What the recommender returned

At each case the `SecondOrderOptimization` row runs the configuration NLLSModel's `recommendoptimizer` returned for it, on the model that row runs on and with the table's thread count; the other rows follow its iterator and its linear solve where their package offers them (the columns "Follows the recommended iterator" and "Follows the recommended linear solve" below). The benchmark chooses nothing itself. The recommender's answer depends on timings it takes, so it can differ between the two tables and between runs; the recommendations are therefore computed once, before the timing runs (`scripts/pin_recommendations.jl`), and pinned in `data/pinned_recommendations.toml`, so that every run times the same configurations. The recommender's own time, below, is from that computation and is not in any row's time. This is what each case ran.

| Cameras Ncam | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 4 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.000526 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.000389 |
| 8 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.45 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.398 |
| 12 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.00187 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.00185 |
| 16 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.0031 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.00279 |
| 24 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.027 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.00724 |
| 32 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.0438 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.0134 |
| 48 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.161 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.0383 |
| 64 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.355 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.0821 |
| 96 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.489 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.263 |
| 128 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.502 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 0.715 |
| 192 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 1.04 | `levenbergmarquardt` · `hessian` · `eliminate` · `dense` · `cholesky` · `Float64` | 2.11 |
| 256 | `levenbergmarquardt` · `hessian` · `eliminate` · `sparse` · `cholesky` · `Float64` | 4.98 | `levenbergmarquardt` · `hessian` · `eliminate` · `sparse` · `cholesky` · `Float64` | 6.8 |

Only `SecondOrderOptimization` can follow a `Float32` recommendation: no other package offers single precision as an option on the model it is given.

---

## Which model each row runs on, and how it stops

Each row runs on its package's native model, or on the `Standalone` model if its package has none here (see the [overview](../index.md)). The criteria are the benchmark's gradient, step and relative cost-change tolerances, as far as the package offers them; the overview's table says what each is called in each package.

| Row | Model | Stopping criteria given | Follows the recommended iterator | Follows the recommended linear solve |
|:---|:---|:---|:---|:---|
| `CaNNOLeS` | `BundleAdjustmentModels` | gradient | no: runs method = :Newton_noFHess: CaNNOLeS's :LM method is not implemented (0.8.0) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| `Ipopt` | `BundleAdjustmentModels` | gradient, step | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| `JSOSolvers` | `BundleAdjustmentModels` | gradient | no: runs trunk: JSOSolvers has no Levenberg–Marquardt | no: no counterpart: trunk and tron are matrix-free |
| `MadNLP` | `BundleAdjustmentModels` | gradient | no: MadNLP is an interior-point method with a line search, its one method | yes: linear_solver = LapackCPUSolver, lapack_algorithm = CHOLESKY; linear_solver = CHOLMODSolver |
| `SecondOrderOptimization` | `NLLSModel` | gradient, step, relative cost change | yes: it runs the recommendation | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each size, exactly what NLLSModel's `recommendoptimizer` returned for that case, on the model above, with the table's thread count, computed before the timing runs and pinned (`data/pinned_recommendations.toml`); nothing is fixed in the problem's code.

---
