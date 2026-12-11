# Sparse Conditioning Sweep: how the rows were run

Back to the problem page: [Sparse Conditioning Sweep](../problems/conditioning_sparse.md).

---

## What the recommender returned

At each case, before any row runs, the harness asks NLLSModel's `recommendoptimizer` for a configuration, on the model the `SecondOrderOptimization` row runs on and with the table's thread count; that row runs exactly what it returns, and the other rows follow its linear solve where their package offers one (the column "Follows the recommendation" below). The benchmark chooses nothing itself. The recommender's own time, below, is not in any row's time. Its answer depends on timings it takes, so it can differ between the two tables and between runs: this is what each case ran.

| Condition Number κ | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 10.0 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0154 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0178 |
| 30.0 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0152 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0178 |
| 100.0 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0155 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0187 |
| 300.0 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0158 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0179 |
| 1000.0 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0155 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0169 |
| 3000.0 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0159 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0174 |
| 10000.0 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0155 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0172 |
| 30000.0 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0156 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0168 |
| 100000.0 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0156 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0177 |
| 300000.0 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0156 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0183 |
| 1.0e6 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0155 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0169 |
| 3.0e6 | `dogleg` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.925 | `dogleg` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.923 |
| 1.0e7 | `dogleg` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.338 | `dogleg` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.237 |
| 3.0e7 | `dogleg` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.254 | `dogleg` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.246 |
| 1.0e8 | `dogleg` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.254 | `dogleg` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.247 |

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
| `LeastSquaresOptim (Dogleg)` | `Standalone (Sparse)` | gradient, step, relative cost change | no: no LDLᵀ option; LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| `LeastSquaresOptim (LM)` | `Standalone (Sparse)` | gradient, step, relative cost change | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian; no LDLᵀ option |
| `MadNLP` | `JuMP` | gradient | no: no sparse LDLᵀ option other than the default; MadNLP has no QR |
| `NonlinearSolve (LM)` | `Standalone (Sparse)` | its own defaults | partly: its default at 1.0e6, 10.0, 100.0, 1000.0, 10000.0, 100000.0, 30.0, 300.0, 3000.0, 30000.0, 300000.0 (no LDLᵀ option for a least-squares problem) |
| `NonlinearSolve (TrustRegion)` | `Standalone (Sparse)` | its own defaults | partly: its default at 1.0e6, 10.0, 100.0, 1000.0, 10000.0, 100000.0, 30.0, 300.0, 3000.0, 30000.0, 300000.0 (no LDLᵀ option for a least-squares problem) |
| `Optim (Newton)` | `Standalone (Sparse)` | gradient, step, relative cost change | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `Optim (NewtonTrustRegion)` | `Standalone (Sparse)` | gradient, step, relative cost change | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `SecondOrderOptimization` | `NLLSModel (Sparse)` | gradient, step, relative cost change | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each condition number, exactly what NLLSModel's `recommendoptimizer` returns for that case, on the model above, with the table's thread count; nothing is fixed in the problem's code.

---
