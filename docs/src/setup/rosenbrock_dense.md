# Dense Multi-dimensional Rosenbrock: how the rows were run

Back to the problem page: [Dense Multi-dimensional Rosenbrock](../problems/rosenbrock_dense.md).

---

## What the recommender returned

At each case the `SecondOrderOptimization` row runs the configuration NLLSModel's `recommendoptimizer` returned for it, on the model that row runs on and with the table's thread count; the other rows follow its iterator and its linear solve where their package offers them (the columns "Follows the recommended iterator" and "Follows the recommended linear solve" below). The benchmark chooses nothing itself. The recommender's answer depends on timings it takes, so it can differ between the two tables and between runs; the recommendations are therefore computed once, before the timing runs (`scripts/pin_recommendations.jl`), and pinned in `data/pinned_recommendations.toml`, so that every run times the same configurations. The recommender's own time, below, is from that computation and is not in any row's time. This is what each case ran.

| Dimension n | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 2 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 5.65e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 6.08e-05 |
| 3 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 8.78e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 9.09e-05 |
| 4 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 1.88e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 2.44e-05 |
| 5 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 1.43e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 1.76e-05 |
| 6 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 1.34e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 5.1e-05 |
| 8 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 3.4e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 5.55e-05 |
| 10 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 7.95e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 2.06e-05 |
| 14 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 3.05e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 2.66e-05 |
| 18 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 6.38e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 5.47e-05 |
| 22 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.0156 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 5.25e-05 |
| 26 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 8.1e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 8.19e-05 |
| 32 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000255 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000238 |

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
| `NonlinearSolve` | `Standalone` | its own defaults | yes: TrustRegion() (dogleg steps) | partly: linsolve = NormalCholeskyFactorization(), and its default at 10, 14, 2, 3, 4, 5, 6, 8 (a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver) |
| `Optim` | `Standalone` | gradient, step, relative cost change | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `SecondOrderOptimization` | `NLLSModel` | gradient, step, relative cost change | yes: it runs the recommendation | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each size, exactly what NLLSModel's `recommendoptimizer` returned for that case, on the model above, with the table's thread count, computed before the timing runs and pinned (`data/pinned_recommendations.toml`); nothing is fixed in the problem's code.

---
