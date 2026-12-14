# Dense Conditioning Sweep: how the rows were run

Back to the problem page: [Dense Conditioning Sweep](../problems/conditioning_dense.md).

---

## What the recommender returned

At each case the `SecondOrderOptimization` row runs the configuration NLLSModel's `recommendoptimizer` returned for it, on the model that row runs on and with the table's thread count; the other rows follow its iterator and its linear solve where their package offers them (the columns "Follows the recommended iterator" and "Follows the recommended linear solve" below). The benchmark chooses nothing itself. The recommender's answer depends on timings it takes, so it can differ between the two tables and between runs; the recommendations are therefore computed once, before the timing runs (`scripts/pin_recommendations.jl`), and pinned in `data/pinned_recommendations.toml`, so that every run times the same configurations. The recommender's own time, below, is from that computation and is not in any row's time. This is what each case ran.

| Condition Number κ | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 1.0 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.000768 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00145 |
| 10.0 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00507 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00135 |
| 100.0 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.000657 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00144 |
| 1000.0 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00675 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00146 |
| 10000.0 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00337 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00133 |
| 100000.0 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.000709 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00135 |
| 1.0e6 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00379 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00134 |
| 1.0e7 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.518 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.495 |
| 1.0e8 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.0132 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00203 |
| 1.0e9 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.0409 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.0225 |
| 1.0e10 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00104 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00198 |
| 1.0e11 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00445 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00197 |
| 1.0e12 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00629 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00197 |

Only `SecondOrderOptimization` can follow a `Float32` recommendation: no other package offers single precision as an option on the model it is given.

---

## Which model each row runs on, and how it stops

Each row runs on its package's native model, or on the `Standalone` model if its package has none here (see the [overview](../index.md)). The criteria are the benchmark's gradient, step and relative cost-change tolerances, as far as the package offers them; the overview's table says what each is called in each package.

| Row | Model | Stopping criteria given | Follows the recommended iterator | Follows the recommended linear solve |
|:---|:---|:---|:---|:---|
| `CaNNOLeS` | `JuMP` | gradient | no: runs method = :Newton_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| `Ipopt` | `JuMP` | gradient, step | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| `JSOSolvers` | `JuMP` | gradient | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| `LeastSquaresOptim` | `Standalone` | gradient, step, relative cost change | yes: Dogleg() | yes: LeastSquaresOptim.QR(); LeastSquaresOptim.Cholesky() |
| `MadNLP` | `JuMP` | gradient | no: MadNLP is an interior-point method with a line search, its one method | partly: linear_solver = LapackCPUSolver, lapack_algorithm = CHOLESKY, and its default at 1.0e10, 1.0e11, 1.0e12, 1.0e7, 1.0e8, 1.0e9 (MadNLP has no QR) |
| `NonlinearSolve` | `Standalone` | its own defaults | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization(); linsolve = QRFactorization() |
| `Optim` | `Standalone` | gradient, step, relative cost change | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `SecondOrderOptimization` | `NLLSModel` | gradient, step, relative cost change | yes: it runs the recommendation | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each condition number, exactly what NLLSModel's `recommendoptimizer` returned for that case, on the model above, with the table's thread count, computed before the timing runs and pinned (`data/pinned_recommendations.toml`); nothing is fixed in the problem's code.

---
