# Sparse Multi-dimensional Rosenbrock: how the rows were run

Back to the problem page: [Sparse Multi-dimensional Rosenbrock](../problems/rosenbrock_sparse.md).

---

## What the recommender returned

At each case the `SecondOrderOptimization` row runs the configuration NLLSModel's `recommendoptimizer` returned for it, on the model that row runs on and with the table's thread count; the other rows follow its iterator and its linear solve where their package offers them (the columns "Follows the recommended iterator" and "Follows the recommended linear solve" below). The benchmark chooses nothing itself. The recommender's answer depends on timings it takes, so it can differ between the two tables and between runs; the recommendations are therefore computed once, before the timing runs (`scripts/pin_recommendations.jl`), and pinned in `data/pinned_recommendations.toml`, so that every run times the same configurations. The recommender's own time, below, is from that computation and is not in any row's time. This is what each case ran.

| Variables n | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 100 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.000188 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.000203 |
| 250 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0157 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.000326 |
| 500 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0187 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.000403 |
| 1000 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.00079 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.000717 |
| 2500 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 1.31 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.00179 |
| 5000 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.00308 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.00339 |
| 10000 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.00584 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0489 |
| 20000 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.013 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0115 |
| 35000 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0193 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0201 |
| 50000 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0561 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0988 |
| 75000 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0425 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0434 |

Only `SecondOrderOptimization` can follow a `Float32` recommendation: no other package offers single precision as an option on the model it is given.

---

## Which model each row runs on, and how it stops

Each row runs on its package's native model, or on the `Standalone` model if its package has none here (see the [overview](../index.md)). The criteria are the benchmark's gradient, step and relative cost-change tolerances, as far as the package offers them; the overview's table says what each is called in each package.

| Row | Model | Stopping criteria given | Follows the recommended iterator | Follows the recommended linear solve |
|:---|:---|:---|:---|:---|
| `CaNNOLeS` | `JuMP` | gradient | no: runs method = :Newton_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| `Ipopt` | `JuMP` | gradient, step | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| `JSOSolvers` | `JuMP` | gradient | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| `LeastSquaresOptim` | `Standalone (Sparse)` | gradient, step, relative cost change | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| `MadNLP` | `JuMP` | gradient | no: MadNLP is an interior-point method with a line search, its one method | yes: linear_solver = CHOLMODSolver |
| `NonlinearSolve` | `Standalone (Sparse)` | its own defaults | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| `Optim` | `Standalone (Sparse)` | gradient, step, relative cost change | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `SecondOrderOptimization` | `NLLSModel` | gradient, step, relative cost change | yes: it runs the recommendation | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each size, exactly what NLLSModel's `recommendoptimizer` returned for that case, on the model above, with the table's thread count, computed before the timing runs and pinned (`data/pinned_recommendations.toml`); nothing is fixed in the problem's code.

---
