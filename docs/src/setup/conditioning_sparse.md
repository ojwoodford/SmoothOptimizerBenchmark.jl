# Sparse Conditioning Sweep: how the rows were run

Back to the problem page: [Sparse Conditioning Sweep](../problems/conditioning_sparse.md).

---

## What the recommender returned

At each case the `SecondOrderOptimization` row runs the configuration NLLSModel's `recommendoptimizer` returned for it, on the model that row runs on and with the table's thread count; the other rows follow its iterator and its linear solve where their package offers them (the columns "Follows the recommended iterator" and "Follows the recommended linear solve" below). The benchmark chooses nothing itself. The recommender's answer depends on timings it takes, so it can differ between the two tables and between runs; the recommendations are therefore computed once, before the timing runs (`scripts/pin_recommendations.jl`), and pinned in `data/pinned_recommendations.toml`, so that every run times the same configurations. The recommender's own time, below, is from that computation and is not in any row's time. This is what each case ran.

| Condition Number κ | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 10.0 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0256 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0248 |
| 30.0 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0254 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0246 |
| 100.0 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0238 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0247 |
| 300.0 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.025 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0242 |
| 1000.0 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0248 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0282 |
| 3000.0 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0243 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0244 |
| 10000.0 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0252 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0244 |
| 30000.0 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0244 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0251 |
| 100000.0 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0243 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0244 |
| 300000.0 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0257 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0243 |
| 1.0e6 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0245 | `dogleg` · `hessian` · `none` · `sparse` · `cholesky` · `Float64` | 0.0244 |
| 3.0e6 | `dogleg` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 1.17 | `dogleg` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 1.36 |
| 1.0e7 | `dogleg` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.53 | `dogleg` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.746 |
| 3.0e7 | `dogleg` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.553 | `dogleg` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.752 |
| 1.0e8 | `dogleg` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.552 | `dogleg` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.751 |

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
| `MadNLP` | `JuMP` | gradient | no: MadNLP is an interior-point method with a line search, its one method | partly: linear_solver = CHOLMODSolver, and its default at 1.0e7, 1.0e8, 3.0e6, 3.0e7 (MadNLP has no QR) |
| `NonlinearSolve` | `Standalone (Sparse)` | its own defaults | yes: TrustRegion() (dogleg steps) | partly: linsolve = CHOLMODFactorization(), and its default at 1.0e7, 1.0e8, 3.0e6, 3.0e7 (LinearSolve's QRFactorization is far slower than the default on a sparse Jacobian (no sparse QR option)) |
| `Optim` | `Standalone (Sparse)` | gradient, step, relative cost change | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `SecondOrderOptimization` | `NLLSModel (Sparse)` | gradient, step, relative cost change | yes: it runs the recommendation | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each condition number, exactly what NLLSModel's `recommendoptimizer` returned for that case, on the model above, with the table's thread count, computed before the timing runs and pinned (`data/pinned_recommendations.toml`); nothing is fixed in the problem's code.

---
