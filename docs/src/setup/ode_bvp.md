# 1D ODE Boundary Value Problem: how the rows were run

Back to the problem page: [1D ODE Boundary Value Problem](../problems/ode_bvp.md).

---

## What the recommender returned

At each case, before any row runs, the harness asks NLLSModel's `recommendoptimizer` for a configuration, on the model the `SecondOrderOptimization` row runs on and with the table's thread count; that row runs exactly what it returns, and the other rows follow its linear solve where their package offers one (the column "Follows the recommendation" below). The benchmark chooses nothing itself. The recommender's own time, below, is not in any row's time. Its answer depends on timings it takes, so it can differ between the two tables and between runs: this is what each case ran.

| Grid Points N | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 32 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 5.98e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 3.95e-05 |
| 64 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0214 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000122 |
| 128 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000122 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000104 |
| 256 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000228 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000192 |
| 512 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000357 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000303 |
| 1024 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0255 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000559 |
| 2048 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0301 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00112 |
| 4096 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00213 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00227 |
| 8192 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00377 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00433 |
| 16384 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00862 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00863 |
| 32768 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0154 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0184 |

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
| `LeastSquaresOptim (Dogleg)` | `Standalone (Sparse)` | gradient, step, relative cost change | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian; no LDLᵀ option |
| `LeastSquaresOptim (LM)` | `Standalone (Sparse)` | gradient, step, relative cost change | no: no LDLᵀ option; LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| `MadNLP` | `JuMP` | gradient | partly: its default at 1024, 128, 16384, 2048, 256, 32768, 4096, 512, 64, 8192 (no sparse LDLᵀ option other than the default) |
| `NonlinearSolve (LM)` | `Standalone (Sparse)` | its own defaults | partly: its default at 1024, 128, 16384, 2048, 256, 32768, 4096, 512, 64, 8192 (no LDLᵀ option for a least-squares problem) |
| `NonlinearSolve (TrustRegion)` | `Standalone (Sparse)` | its own defaults | partly: its default at 1024, 128, 16384, 2048, 256, 32768, 4096, 512, 64, 8192 (no LDLᵀ option for a least-squares problem) |
| `Optim (Newton)` | `Standalone (Sparse)` | gradient, step, relative cost change | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `Optim (NewtonTrustRegion)` | `Standalone (Sparse)` | gradient, step, relative cost change | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `SecondOrderOptimization` | `NLLSModel (Sparse)` | gradient, step, relative cost change | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each size, exactly what NLLSModel's `recommendoptimizer` returns for that case, on the model above, with the table's thread count; nothing is fixed in the problem's code.

---
