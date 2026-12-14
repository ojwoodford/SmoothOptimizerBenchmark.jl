# Ill-Conditioned Polynomial Fitting: how the rows were run

Back to the problem page: [Ill-Conditioned Polynomial Fitting](../problems/polynomial_fitting.md).

---

## What the recommender returned

At each case the `SecondOrderOptimization` row runs the configuration NLLSModel's `recommendoptimizer` returned for it, on the model that row runs on and with the table's thread count; the other rows follow its iterator and its linear solve where their package offers them (the columns "Follows the recommended iterator" and "Follows the recommended linear solve" below). The benchmark chooses nothing itself. The recommender's answer depends on timings it takes, so it can differ between the two tables and between runs; the recommendations are therefore computed once, before the timing runs (`scripts/pin_recommendations.jl`), and pinned in `data/pinned_recommendations.toml`, so that every run times the same configurations. The recommender's own time, below, is from that computation and is not in any row's time. This is what each case ran.

| Coefficients n | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 4 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000155 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000164 |
| 5 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.0214 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.0203 |
| 7 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000154 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000113 |
| 10 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.511 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000122 |
| 14 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.297 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000204 |
| 19 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000309 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000264 |
| 25 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000349 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000371 |
| 35 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.0182 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000546 |
| 47 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000544 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000838 |
| 64 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000616 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00141 |

Only `SecondOrderOptimization` can follow a `Float32` recommendation: no other package offers single precision as an option on the model it is given.

---

## Which model each row runs on, and how it stops

Each row runs on its package's native model, or on the `Standalone` model if its package has none here (see the [overview](../index.md)). The criteria are the benchmark's gradient, step and relative cost-change tolerances, as far as the package offers them; the overview's table says what each is called in each package.

| Row | Model | Stopping criteria given | Follows the recommended iterator | Follows the recommended linear solve |
|:---|:---|:---|:---|:---|
| `CaNNOLeS` | `JuMP` | gradient | no: runs method = :Newton_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| `Ipopt` | `JuMP` | gradient, step | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| `JSOSolvers` | `JuMP` | gradient | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| `LeastSquaresOptim` | `Standalone` | gradient, step, relative cost change | yes: Dogleg() | yes: LeastSquaresOptim.QR() |
| `MadNLP` | `JuMP` | gradient | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| `NonlinearSolve` | `Standalone` | its own defaults | yes: TrustRegion() (dogleg steps) | partly: linsolve = QRFactorization(), and its default at 10, 14, 4, 5, 7 (a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver) |
| `Optim` | `Standalone` | gradient, step, relative cost change | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `SecondOrderOptimization` | `NLLSModel` | gradient, step, relative cost change | yes: it runs the recommendation | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each size, exactly what NLLSModel's `recommendoptimizer` returned for that case, on the model above, with the table's thread count, computed before the timing runs and pinned (`data/pinned_recommendations.toml`); nothing is fixed in the problem's code.

---
