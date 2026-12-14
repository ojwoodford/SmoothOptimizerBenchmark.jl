# Exponential Curve Fitting: how the rows were run

Back to the problem page: [Exponential Curve Fitting](../problems/curve_fitting.md).

---

## What the recommender returned

At each case the `SecondOrderOptimization` row runs the configuration NLLSModel's `recommendoptimizer` returned for it, on the model that row runs on and with the table's thread count; the other rows follow its iterator and its linear solve where their package offers them (the columns "Follows the recommended iterator" and "Follows the recommended linear solve" below). The benchmark chooses nothing itself. The recommender's answer depends on timings it takes, so it can differ between the two tables and between runs; the recommendations are therefore computed once, before the timing runs (`scripts/pin_recommendations.jl`), and pinned in `data/pinned_recommendations.toml`, so that every run times the same configurations. The recommender's own time, below, is from that computation and is not in any row's time. This is what each case ran.

| Data Points m | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 64 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 4.71e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 5.55e-05 |
| 128 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 5.47e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 4.7e-05 |
| 256 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.0243 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 4.78e-05 |
| 512 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000115 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 5.73e-05 |
| 1024 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.387 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 8.55e-05 |
| 2048 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.281 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000126 |
| 4096 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000166 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000183 |
| 8192 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000215 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000291 |
| 16384 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000374 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000534 |
| 32768 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000496 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.00113 |
| 65536 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000736 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.00208 |

Only `SecondOrderOptimization` can follow a `Float32` recommendation: no other package offers single precision as an option on the model it is given.

---

## Which model each row runs on, and how it stops

Each row runs on its package's native model, or on the `Standalone` model if its package has none here (see the [overview](../index.md)). The criteria are the benchmark's gradient, step and relative cost-change tolerances, as far as the package offers them; the overview's table says what each is called in each package.

| Row | Model | Stopping criteria given | Follows the recommended iterator | Follows the recommended linear solve |
|:---|:---|:---|:---|:---|
| `CaNNOLeS` | `JuMP` | gradient | no: runs method = :Newton_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| `Ipopt` | `JuMP` | gradient, step | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| `JSOSolvers` | `JuMP` | gradient | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| `LeastSquaresOptim` | `Standalone` | gradient, step, relative cost change | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| `MadNLP` | `JuMP` | gradient | no: MadNLP is an interior-point method with a line search, its one method | yes: linear_solver = LapackCPUSolver, lapack_algorithm = CHOLESKY |
| `NonlinearSolve` | `Standalone` | its own defaults | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| `Optim` | `Standalone` | gradient, step, relative cost change | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `SecondOrderOptimization` | `NLLSModel (Static)` | gradient, step, relative cost change | yes: it runs the recommendation | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each size, exactly what NLLSModel's `recommendoptimizer` returned for that case, on the model above, with the table's thread count, computed before the timing runs and pinned (`data/pinned_recommendations.toml`); nothing is fixed in the problem's code.

---
