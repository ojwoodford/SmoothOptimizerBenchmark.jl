# Sparse Multi-dimensional Rosenbrock

- **Category**: `large_sparse`
- **Scaling Metric**: Variables n
- **Problem Sizes Evaluated**: 100, 250, 500, 1000, 2500, 5000, 10000, 20000, 35000, 50000, 75000 (11 sizes)
- **Standard Baseline Model for Optimizers**: `Standalone (Sparse)`
- **Derivatives**: autodiff

**Derivatives: automatic.** Every cost of this problem depends on at most 8 scalar inputs, so each cost's Jacobian is computed by forward-mode automatic differentiation, with NLLSModel's `computeresjac`. The `Standalone` model fills its residual vector and Jacobian by calling that same function for each cost in a plain single-threaded loop, so the NLLSModel and Standalone models evaluate a cost with the same code; what differs between their rows is how the linear system is assembled and how the optimizer uses it. The mode applies to the NLLSModel and Standalone models. The `JuMP` model, the native model of JSOSolvers, Ipopt, MadNLP and CaNNOLeS, is differentiated by JuMP's own automatic differentiation, exactly and with exact second derivatives, whatever the problem's mode: a native model's derivatives are part of the package under test.

---

## The Problem

The Rosenbrock function is the classic test of an optimizer: its minimum lies at the bottom of a long, curved valley that is easy to reach and slow to follow. This problem chains ``n`` unknowns together. Each unknown is pulled towards 1, and each neighbouring pair is pulled onto the parabola ``x_{k+1} = x_k^2``:

```math
f(\mathbf{x}) = \tfrac12 \sum_{k=1}^{n} \bigl(10\,(x_k - 1)\bigr)^2 + \tfrac12 \sum_{k=1}^{n-1} \bigl(10\,(x_{k+1} - x_k^2)\bigr)^2 .
```

Every term is zero at ``\mathbf{x} = (1, \dots, 1)``, which is the minimum. The optimizers start from ``x_k = 0.5``.

### Where it is used

Nowhere directly: it is a synthetic test function. It is in the benchmark because it is nonlinear, has a known answer, and can be made as large as wanted with no data to load, so it shows how a package's cost grows with the number of unknowns when the structure is as simple as a sparse problem gets.

### Similar problems

Any problem in which the unknowns form a chain and each is tied only to its neighbours: smoothing or denoising a sampled signal, estimating a scalar state over time (a Kalman smoother), and differential equations discretized on a line, such as this benchmark's [ODE boundary value problem](ode_bvp.md). In all of these the matrix the optimizer factorizes is tridiagonal, and a sparse direct solver handles it in time proportional to ``n``.

### How it scales

The size is the number of unknowns, ``n``. Everything grows in proportion to it.

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``n`` | 100 | 75000 |
| Variables | ``n``, each a scalar | 100 | 75000 |
| Unknowns in total | ``n`` | 100 | 75000 |
| Costs | ``2n - 1``, each one residual: ``n`` depend on one variable, ``n - 1`` on two | 199 | 149999 |
| Residuals in total | ``2n - 1`` | 199 | 149999 |
| Jacobian | ``(2n - 1) \times n``, with ``3n - 2`` non-zeros (two per row at most) | 298 non-zeros | 224998 non-zeros |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``n \times n``, tridiagonal | 298 non-zeros | 224998 non-zeros |

---

## Which model each row runs on, and how it stops

Each row runs on its package's native model, or on the `Standalone` model if its package has none here (see the overview). The criteria are the benchmark's gradient, step and relative cost-change tolerances, as far as the package offers them; the overview's table says what each is called in each package.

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
| `Optim (NewtonTrustRegion)` | `Standalone (Sparse)` | gradient, step, relative cost change | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `SecondOrderOptimization` | `NLLSModel` | gradient, step, relative cost change | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each size, exactly what NLLSModel's `recommendoptimizer` returns for that case, on the model above, with the table's thread count; nothing is fixed in the problem's code.

---

## What the recommender returned

At each case, before any row runs, the harness asks NLLSModel's `recommendoptimizer` for a configuration, on the model the `SecondOrderOptimization` row runs on and with the table's thread count; that row runs exactly what it returns, and the other rows follow its linear solve where their package offers one (the column "Follows the recommendation" above). The benchmark chooses nothing itself. The recommender's own time, below, is not in any row's time. Its answer depends on timings it takes, so it can differ between the two tables and between runs: this is what each case ran.

| Variables n | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 100 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000142 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 7.28e-05 |
| 250 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000299 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000172 |
| 500 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000281 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000225 |
| 1000 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000437 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000396 |
| 2500 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0298 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.000962 |
| 5000 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00191 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00196 |
| 10000 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00368 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0039 |
| 20000 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00723 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.00782 |
| 35000 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0145 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0149 |
| 50000 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0198 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0198 |
| 75000 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0291 | `dogleg` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0305 |

Only `SecondOrderOptimization` can follow a `Float32` recommendation: no other package offers single precision as an option on the model it is given.

---


## 1. Model Evaluation Scaling

The plot below shows the log-log scaling of **Pure Cost Evaluation** (dashed/dotted lines) and **Cost + Linear System Assembly** (solid/dash-dot lines) across problem sizes.

![Sparse Multi-dimensional Rosenbrock Model Evaluation Scaling](../assets/plots/rosenbrock_sparse_models.png)

---

## 2. Optimizer Evaluation Scaling

The plot below shows the log-log scaling of **Optimizer Runtime to Convergence** across all tested solvers, each on the model given in the table above (its package's native model, or the `Standalone` model). Only `ok` rows are plotted.

![Sparse Multi-dimensional Rosenbrock Optimizer Scaling](../assets/plots/rosenbrock_sparse_optimizers.png)

---

## 3. Single-Threaded Results

The same benchmark with NLLSModel and BLAS on one thread (`set_benchmark_threads!(numthreads = 1, blas_threads = 1)`),
stored separately from the multi-threaded table. Comparing the two shows what threading gains or costs at each size.

![Sparse Multi-dimensional Rosenbrock Model Evaluation Scaling, 1 thread](../assets/plots/single_threaded/rosenbrock_sparse_models.png)

![Sparse Multi-dimensional Rosenbrock Optimizer Scaling, 1 thread](../assets/plots/single_threaded/rosenbrock_sparse_optimizers.png)

- [View Single-Threaded Raw Benchmark Results Data (Markdown Table)](../data/single_threaded/rosenbrock_sparse.md)

---

## 4. Raw Data

The full numeric benchmark measurements (cost, linear system assembly times, outer iterations, memory, and convergence status across all sizes) are persisted in the streaming Markdown data file:

- [View Full Raw Benchmark Results Data (Markdown Table)](../data/rosenbrock_sparse.md)

---

## 5. Analysis & Key Takeaways

- **Model Efficiency**: At Variables n = `75000`, **`NLLSModel`** achieves the fastest Cost + Linear System evaluation at **810.96 μs** (64 B allocated).
- **Top Converged Optimizer**: At Variables n = `75000` (10/12 solvers converged), **`SecondOrderOptimization`** is fastest at **82.27 ms** (5 iterations, final cost `0.00e+00`).
- **Convergence Filtering**: Only runs satisfying universal convergence tolerances (`gtol = 1.0e-8`, `xtol = 1.0e-8`, `ftol = 1.0e-8`) within `500` iterations and `30.0s` are plotted.
