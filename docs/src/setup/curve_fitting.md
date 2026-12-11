# Exponential Curve Fitting: how the rows were run

Back to the problem page: [Exponential Curve Fitting](../problems/curve_fitting.md).

---

## What the recommender returned

At each case, before any row runs, the harness asks NLLSModel's `recommendoptimizer` for a configuration, on the model the `SecondOrderOptimization` row runs on and with the table's thread count; that row runs exactly what it returns, and the other rows follow its linear solve where their package offers one (the column "Follows the recommendation" below). The benchmark chooses nothing itself. The recommender's own time, below, is not in any row's time. Its answer depends on timings it takes, so it can differ between the two tables and between runs: this is what each case ran.

| Data Points m | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 64 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 3.97e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 4.22e-05 |
| 128 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 3.48e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 4.94e-05 |
| 256 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 5.81e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 1.31e-05 |
| 512 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 5.1e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 2.32e-05 |
| 1024 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.019 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 3.42e-05 |
| 2048 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.0189 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 6.47e-05 |
| 4096 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000123 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000127 |
| 8192 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000104 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000251 |
| 16384 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000164 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000496 |
| 32768 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000318 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.00146 |
| 65536 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000575 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.00202 |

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
| `MadNLP` | `JuMP` | gradient | yes: linear solve |
| `NonlinearSolve (LM)` | `Standalone` | its own defaults | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| `NonlinearSolve (TrustRegion)` | `Standalone` | its own defaults | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| `Optim (Newton)` | `Standalone` | gradient, step, relative cost change | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `Optim (NewtonTrustRegion)` | `Standalone` | gradient, step, relative cost change | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `SecondOrderOptimization` | `NLLSModel (Static)` | gradient, step, relative cost change | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each size, exactly what NLLSModel's `recommendoptimizer` returns for that case, on the model above, with the table's thread count; nothing is fixed in the problem's code.

---
