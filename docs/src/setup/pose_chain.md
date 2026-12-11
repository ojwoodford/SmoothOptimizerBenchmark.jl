# Nonlinear 3D Pose Chain: how the rows were run

Back to the problem page: [Nonlinear 3D Pose Chain](../problems/pose_chain.md).

---

## What the recommender returned

At each case, before any row runs, the harness asks NLLSModel's `recommendoptimizer` for a configuration, on the model the `SecondOrderOptimization` row runs on and with the table's thread count; that row runs exactly what it returns, and the other rows follow its linear solve where their package offers one (the column "Follows the recommendation" below). The benchmark chooses nothing itself. The recommender's own time, below, is not in any row's time. Its answer depends on timings it takes, so it can differ between the two tables and between runs: this is what each case ran.

| Poses N | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 50 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000185 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000177 |
| 100 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0274 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000313 |
| 200 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.032 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000421 |
| 400 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000907 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000776 |
| 800 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00146 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00146 |
| 1200 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00217 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00222 |
| 2000 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00357 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00368 |
| 3500 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00623 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00635 |
| 5000 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00887 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00913 |
| 7500 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0133 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0137 |
| 10000 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0177 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0192 |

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
| `LeastSquaresOptim (Dogleg)` | `Standalone (Sparse)` | gradient, step, relative cost change | no: no LDLᵀ option |
| `LeastSquaresOptim (LM)` | `Standalone (Sparse)` | gradient, step, relative cost change | no: no LDLᵀ option |
| `MadNLP` | `JuMP` | gradient | no: no sparse LDLᵀ option other than the default |
| `NonlinearSolve (LM)` | `Standalone (Sparse)` | its own defaults | no: no LDLᵀ option for a least-squares problem |
| `NonlinearSolve (TrustRegion)` | `Standalone (Sparse)` | its own defaults | no: no LDLᵀ option for a least-squares problem |
| `Optim (Newton)` | `Standalone (Sparse)` | gradient, step, relative cost change | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `SecondOrderOptimization` | `NLLSModel (Sparse)` | gradient, step, relative cost change | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each size, exactly what NLLSModel's `recommendoptimizer` returns for that case, on the model above, with the table's thread count; nothing is fixed in the problem's code.

---
