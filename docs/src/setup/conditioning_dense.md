# Dense Conditioning Sweep: how the rows were run

Back to the problem page: [Dense Conditioning Sweep](../problems/conditioning_dense.md).

---

## What the recommender returned

At each case, before any row runs, the harness asks NLLSModel's `recommendoptimizer` for a configuration, on the model the `SecondOrderOptimization` row runs on and with the table's thread count; that row runs exactly what it returns, and the other rows follow its linear solve where their package offers one (the column "Follows the recommendation" below). The benchmark chooses nothing itself. The recommender's own time, below, is not in any row's time. Its answer depends on timings it takes, so it can differ between the two tables and between runs: this is what each case ran.

| Condition Number κ | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 1.0 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.000714 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00131 |
| 10.0 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.000712 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00135 |
| 100.0 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.000644 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00133 |
| 1000.0 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.000593 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00134 |
| 10000.0 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.000618 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00137 |
| 100000.0 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.000585 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00134 |
| 1.0e6 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.000602 | `dogleg` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00133 |
| 1.0e7 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.507 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.481 |
| 1.0e8 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000986 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00198 |
| 1.0e9 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.0217 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.0219 |
| 1.0e10 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000764 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.002 |
| 1.0e11 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000797 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00197 |
| 1.0e12 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.000736 | `dogleg` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00193 |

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
| `MadNLP` | `JuMP` | gradient | partly: its default at 1.0e10, 1.0e11, 1.0e12, 1.0e7, 1.0e8, 1.0e9 (MadNLP has no QR) |
| `NonlinearSolve (LM)` | `Standalone` | its own defaults | yes: linear solve |
| `NonlinearSolve (TrustRegion)` | `Standalone` | its own defaults | yes: linear solve |
| `Optim (Newton)` | `Standalone` | gradient, step, relative cost change | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `Optim (NewtonTrustRegion)` | `Standalone` | gradient, step, relative cost change | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `SecondOrderOptimization` | `NLLSModel` | gradient, step, relative cost change | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each condition number, exactly what NLLSModel's `recommendoptimizer` returns for that case, on the model above, with the table's thread count; nothing is fixed in the problem's code.

---
