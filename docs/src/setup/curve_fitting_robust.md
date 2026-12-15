# Robust Exponential Curve Fitting: how the rows were run

Back to the problem page: [Robust Exponential Curve Fitting](../problems/curve_fitting_robust.md).

---

## What the recommender returned

At each case the `SecondOrderOptimization` row runs the configuration NLLSModel's `recommendoptimizer` returned for it, on the model that row runs on and with the table's thread count; the other rows follow its iterator and its linear solve where their package offers them (the columns "Follows the recommended iterator" and "Follows the recommended linear solve" below). The benchmark chooses nothing itself. The recommender's answer depends on timings it takes, so it can differ between the two tables and between runs; the recommendations are therefore computed once, before the timing runs (`scripts/pin_recommendations.jl`), and pinned in `data/pinned_recommendations.toml`, so that every run times the same configurations. The recommender's own time, below, is from that computation and is not in any row's time. This is what each case ran.

| Data Points m | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 64 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 4.86e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 5.2e-05 |
| 128 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 6.27e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 5.53e-05 |
| 256 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.0229 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 5.75e-05 |
| 512 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000148 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 6.53e-05 |
| 1024 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.397 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 8.74e-05 |
| 2048 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.275 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000129 |
| 4096 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.00017 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000215 |
| 8192 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000208 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000396 |
| 16384 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000323 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000747 |
| 32768 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000571 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.00149 |
| 65536 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.00211 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.00286 |

Only `SecondOrderOptimization` can follow a `Float32` recommendation: no other package offers single precision as an option on the model it is given.

---

## Which model each row runs on, and how it stops

Each row runs on its package's native model, or on the `Standalone` model if its package has none here (see the [overview](../index.md)). The criteria are the benchmark's gradient, step and relative cost-change tolerances, as far as the package offers them; the overview's table says what each is called in each package.

| Row | Model | Stopping criteria given | Follows the recommended iterator | Follows the recommended linear solve |
|:---|:---|:---|:---|:---|
| `CaNNOLeS (fudged)`[^1] | `JuMP (fudged)`[^1] | gradient | no: runs method = :Newton_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| `Ipopt` | `JuMP (fudged)`[^1] | gradient, step | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| `JSOSolvers` | `JuMP (fudged)`[^1] | gradient | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| `LeastSquaresOptim (fudged)`[^1] | `Standalone (fudged)`[^1] | gradient, step, relative cost change | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| `MadNLP` | `JuMP (fudged)`[^1] | gradient | no: MadNLP is an interior-point method with a line search, its one method | yes: linear_solver = LapackCPUSolver, lapack_algorithm = CHOLESKY |
| `NonlinearSolve (fudged)`[^1] | `Standalone (fudged)`[^1] | its own defaults | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| `Optim` | `Standalone (fudged)`[^1] | gradient, step, relative cost change | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `SecondOrderOptimization` | `NLLSModel (Static)` | gradient, step, relative cost change | yes: it runs the recommendation | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each size, exactly what NLLSModel's `recommendoptimizer` returned for that case, on the model above, with the table's thread count, computed before the timing runs and pinned (`data/pinned_recommendations.toml`); nothing is fixed in the problem's code.

---

[^1]: A fudged model rewrites each residual so that the sum of the residuals' squares is the robust cost, for solvers that do not support robust costs and assume the cost is a sum of squared residuals. See [How each row gets the robust cost](../problems/curve_fitting_robust.md#How-each-row-gets-the-robust-cost).
