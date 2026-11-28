# Sparse Conditioning Sweep

- **Category**: `large_sparse`
- **Scaling Metric**: Condition Number κ
- **Problem Sizes Evaluated**: 10.0, 30.0, 100.0, 300.0, 1000.0, 3000.0, 10000.0, 30000.0, 100000.0, 300000.0, 1.0e6, 3.0e6, 1.0e7, 3.0e7, 1.0e8 (15 sizes)
- **Standard Baseline Model for Optimizers**: `Standalone (Sparse)`
- **Derivatives**: autodiff

**Derivatives: automatic.** Every cost of this problem depends on at most 8 scalar inputs, so each cost's Jacobian is computed by forward-mode automatic differentiation, with NLLSModel's `computeresjac`. The `Standalone` model fills its residual vector and Jacobian by calling that same function for each cost in a plain single-threaded loop, so the NLLSModel and Standalone models evaluate a cost with the same code; what differs between their rows is how the linear system is assembled and how the optimizer uses it. The mode applies to the NLLSModel and Standalone models. The `JuMP` model, the native model of JSOSolvers, Ipopt, MadNLP and CaNNOLeS, is differentiated by JuMP's own automatic differentiation, exactly and with exact second derivatives, whatever the problem's mode: a native model's derivatives are part of the package under test.

---

## The Problem

This problem has one size, and what it sweeps is the condition number ``\kappa`` of the Jacobian, from 10 to ``10^8``, so that the effect of ill-conditioning on a large sparse problem is seen alone. ``\kappa`` is imposed through the spectrum: a diffusion term whose weight grows with ``\kappa``, so that no rescaling of the unknowns removes it. The measure to read is each row's error in the solution, plotted below beside its iterations: the residuals are zero at the solution, so an error ``e`` along the weakest direction adds only about ``(e/\kappa)^2/2`` to the cost, and a row can stop with a cost below the status test's floor while its solution is far from the true one. The final cost is still in the data file.

With ``N = 32768`` unknowns and as many residuals,

```math
f(\mathbf{u}) = \tfrac12 \sum_{i=1}^{N} \Bigl(s\,\bigl[\alpha\,(-u_{i-1} + 2u_i - u_{i+1}) + u_i + 0.1 \sin u_i - f_i\bigr]\Bigr)^2, \qquad u_0 = u_{N+1} = 0 .
```

The Jacobian is ``s\,\bigl(\alpha\,\mathbf{L} + \operatorname{diag}(1 + 0.1\cos u_i)\bigr)``, symmetric and tridiagonal, with ``\mathbf{L}`` the second-difference matrix, whose eigenvalues lie between ``\lambda_1 = 4\sin^2\bigl(\pi/(2(N+1))\bigr)`` and 4. The weight is ``\alpha = (0.9\kappa - 1.1)/(4 - \kappa\lambda_1)`` and the scale ``s = 1/(4\alpha + 1.1)``, so that the Jacobian's eigenvalues lie between ``1/\kappa`` and 1 and its condition number is between ``\kappa/1.25`` and ``\kappa``. The scale keeps the largest singular value at 1, so that the residuals' size does not change along the sweep. The data ``f_i`` are computed from the stated solution ``u^\star_i = \sin\bigl(3\pi i/(N+1)\bigr) + 0.5\,(-1)^i``: its smooth part lies in the Jacobian's weakest directions and its alternating part in the strongest. The optimizers start from ``\mathbf{u} = \mathbf{0}``. The error in the solution is ``\lVert \mathbf{u} - \mathbf{u}^\star \rVert / \lVert \mathbf{u}^\star \rVert``.

### Where it is used

Discretized diffusion problems in which diffusion dominates the local terms: steady heat conduction and reaction–diffusion with a weak reaction, smoothing and regularization with a strong smoothness weight, and the large sparse systems of implicit time stepping. In each, the smooth components of the solution are the ones the data determine least.

### Similar problems

The [ODE boundary value problem](ode_bvp.md) has the same tridiagonal structure and sizes, with its conditioning held fixed while the size grows; this problem holds the size fixed and sweeps the condition number. The [dense conditioning sweep](conditioning_dense.md) does the same on a dense problem of 100 unknowns.

### How it scales

The size is fixed: the counts are the same at every ``\kappa``. The work per iteration of a sparse direct solver does not change with ``\kappa``; the number of iterations, and how accurately a solver can resolve the smooth part of the solution, may.

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``\kappa`` | 10.0 | 1.0e8 |
| Variables | ``N = 32768``, each a scalar | 32768 | 32768 |
| Unknowns in total | ``N`` | 32768 | 32768 |
| Costs | ``N``, each one residual: ``N - 2`` depend on three variables, the 2 at the ends on two | 32768 | 32768 |
| Residuals in total | ``N`` | 32768 | 32768 |
| Jacobian | ``N \times N``, tridiagonal, ``3N - 2`` non-zeros | 98302 non-zeros | 98302 non-zeros |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``N \times N``, pentadiagonal, ``5N - 6`` non-zeros | 163834 non-zeros | 163834 non-zeros |

---

## Which model each row runs on, and how it stops

Each row runs on its package's native model, or on the `Standalone` model if its package has none here (see the overview). The criteria are the benchmark's gradient, step and relative cost-change tolerances, as far as the package offers them; the overview's table says what each is called in each package.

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

## What the recommender returned

At each case, before any row runs, the harness asks NLLSModel's `recommendoptimizer` for a configuration, on the model the `SecondOrderOptimization` row runs on and with the table's thread count; that row runs exactly what it returns, and the other rows follow its linear solve where their package offers one (the column "Follows the recommendation" above). The benchmark chooses nothing itself. The recommender's own time, below, is not in any row's time. Its answer depends on timings it takes, so it can differ between the two tables and between runs: this is what each case ran.

| Condition Number κ | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 10.0 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0187 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0201 |
| 30.0 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0185 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0225 |
| 100.0 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0203 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0211 |
| 300.0 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0175 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0207 |
| 1000.0 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0162 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0213 |
| 3000.0 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0161 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0203 |
| 10000.0 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0165 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.021 |
| 30000.0 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0158 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.02 |
| 100000.0 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0162 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0191 |
| 300000.0 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0176 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0206 |
| 1.0e6 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0181 | `newton` · `hessian` · `none` · `sparse` · `ldl` · `Float64` | 0.0214 |
| 3.0e6 | `levenbergmarquardt` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 1.24 | `levenbergmarquardt` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.612 |
| 1.0e7 | `levenbergmarquardt` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.305 | `levenbergmarquardt` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.306 |
| 3.0e7 | `levenbergmarquardt` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.291 | `levenbergmarquardt` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.299 |
| 1.0e8 | `levenbergmarquardt` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.286 | `levenbergmarquardt` · `jacobian` · `none` · `sparse` · `qr` · `Float64` | 0.405 |

Only `SecondOrderOptimization` can follow a `Float32` recommendation: no other package offers single precision as an option on the model it is given.

---


## 1. Model Evaluation Scaling

The plot below shows the log-log scaling of **Pure Cost Evaluation** (dashed/dotted lines) and **Cost + Linear System Assembly** (solid/dash-dot lines) across problem sizes.

![Sparse Conditioning Sweep Model Evaluation Scaling](../assets/plots/conditioning_sparse_models.png)

---

## 2. Optimizer Evaluation Scaling

The plot below shows the log-log scaling of **Optimizer Runtime to Convergence** across all tested solvers, each on the model given in the table above (its package's native model, or the `Standalone` model). Only `ok` rows are plotted.

![Sparse Conditioning Sweep Optimizer Scaling](../assets/plots/conditioning_sparse_optimizers.png)

### Error in the solution and iterations

The first plot shows each row's relative error in the solution, ``\lVert \mathbf{x} - \mathbf{x}^\star \rVert / \lVert \mathbf{x}^\star \rVert``, at the point it stopped, against Condition Number κ (an error below 1e-16 is drawn at 1e-16), and the second its iteration count. A row that is not `ok` at a value is missing there.

![Sparse Conditioning Sweep Error in the Solution](../assets/plots/conditioning_sparse_solution_error.png)

![Sparse Conditioning Sweep Iterations](../assets/plots/conditioning_sparse_iterations.png)

---

## 3. Single-Threaded Results

The same benchmark with NLLSModel and BLAS on one thread (`set_benchmark_threads!(numthreads = 1, blas_threads = 1)`),
stored separately from the multi-threaded table. Comparing the two shows what threading gains or costs at each size.

![Sparse Conditioning Sweep Model Evaluation Scaling, 1 thread](../assets/plots/single_threaded/conditioning_sparse_models.png)

![Sparse Conditioning Sweep Optimizer Scaling, 1 thread](../assets/plots/single_threaded/conditioning_sparse_optimizers.png)

### Error in the solution and iterations, 1 thread

The first plot shows each row's relative error in the solution, ``\lVert \mathbf{x} - \mathbf{x}^\star \rVert / \lVert \mathbf{x}^\star \rVert``, at the point it stopped, against Condition Number κ (an error below 1e-16 is drawn at 1e-16), and the second its iteration count. A row that is not `ok` at a value is missing there.

![Sparse Conditioning Sweep Error in the Solution, 1 thread](../assets/plots/single_threaded/conditioning_sparse_solution_error.png)

![Sparse Conditioning Sweep Iterations, 1 thread](../assets/plots/single_threaded/conditioning_sparse_iterations.png)

- [View Single-Threaded Raw Benchmark Results Data (Markdown Table)](../data/single_threaded/conditioning_sparse.md)

---

## 4. Raw Data

The full numeric benchmark measurements (cost, linear system assembly times, outer iterations, memory, and convergence status across all sizes) are persisted in the streaming Markdown data file:

- [View Full Raw Benchmark Results Data (Markdown Table)](../data/conditioning_sparse.md)

---

## 5. Analysis & Key Takeaways

- **Model Efficiency**: At Condition Number κ = `1.0e8`, **`NLLSModel (Sparse)`** achieves the fastest Cost + Linear System evaluation at **570.17 μs** (64 B allocated).
- **Top Converged Optimizer**: At Condition Number κ = `3.0e6` (2/12 solvers converged), **`CaNNOLeS`** is fastest at **124.76 ms** (2 iterations, final cost `2.13e-19`).
- **Convergence Filtering**: Only runs satisfying universal convergence tolerances (`gtol = 1.0e-8`, `xtol = 1.0e-8`, `ftol = 1.0e-8`) within `500` iterations and `30.0s` are plotted.
