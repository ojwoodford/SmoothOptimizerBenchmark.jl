# Ill-Conditioned Polynomial Fitting: how the rows were run

Back to the problem page: [Ill-Conditioned Polynomial Fitting](../problems/polynomial_fitting.md).

---

## What the recommender returned

At each case, before any row runs, the harness asks NLLSModel's `recommendoptimizer` for a configuration, on the model the `SecondOrderOptimization` row runs on and with the table's thread count; that row runs exactly what it returns, and the other rows follow its linear solve where their package offers one (the column "Follows the recommendation" below). The benchmark chooses nothing itself. The recommender's own time, below, is not in any row's time. Its answer depends on timings it takes, so it can differ between the two tables and between runs: this is what each case ran.

| Coefficients n | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 4 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000132 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 9.84e-05 |
| 5 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000158 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 6.79e-05 |
| 7 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.0236 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.0234 |
| 10 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.0274 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000146 |
| 14 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.0146 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000173 |
| 19 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000224 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000243 |
| 25 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000135 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000339 |
| 35 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000181 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000538 |
| 47 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000274 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000841 |
| 64 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000434 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00139 |

Only `SecondOrderOptimization` can follow a `Float32` recommendation: no other package offers single precision as an option on the model it is given.

---

## Which model each row runs on, and how it stops

Each row runs on its package's native model, or on the `Standalone` model if its package has none here (see the [overview](../index.md)). The criteria are the benchmark's gradient, step and relative cost-change tolerances, as far as the package offers them; the overview's table says what each is called in each package.

| Row | Model | Stopping criteria given | Follows the recommendation |
|:---|:---|:---|:---|
| `CaNNOLeS` | `JuMP` | gradient | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| `Ipopt` | `JuMP` | gradient, step | no: no counterpart: Ipopt runs its bundled MUMPS only |
| `JSOSolvers (tron)` | `JuMP` | gradient | no: no counterpart: trunk and tron are matrix-free |
| `JSOSolvers (trunk)` | `JuMP` | gradient | no: no counterpart: trunk and tron are matrix-free |
| `LeastSquaresOptim (Dogleg)` | `Standalone` | gradient, step, relative cost change | yes: linear solve |
| `LeastSquaresOptim (LM)` | `Standalone` | gradient, step, relative cost change | yes: linear solve |
| `MadNLP` | `JuMP` | gradient | no: MadNLP has no QR |
| `NonlinearSolve (LM)` | `Standalone` | its own defaults | partly: its default at 10, 14, 4, 5, 7 (a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver) |
| `NonlinearSolve (TrustRegion)` | `Standalone` | its own defaults | partly: its default at 10, 14, 4, 5, 7 (a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver) |
| `Optim (Newton)` | `Standalone` | gradient, step, relative cost change | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `Optim (NewtonTrustRegion)` | `Standalone` | gradient, step, relative cost change | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `SecondOrderOptimization` | `NLLSModel` | gradient, step, relative cost change | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each size, exactly what NLLSModel's `recommendoptimizer` returns for that case, on the model above, with the table's thread count; nothing is fixed in the problem's code.

---
