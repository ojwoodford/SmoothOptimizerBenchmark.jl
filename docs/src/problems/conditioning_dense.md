# Dense Conditioning Sweep

- **Category**: `medium_dense`
- **Scaling Metric**: Condition Number κ
- **Problem Sizes Evaluated**: 1.0, 10.0, 100.0, 1000.0, 10000.0, 100000.0, 1.0e6, 1.0e7, 1.0e8, 1.0e9, 1.0e10, 1.0e11, 1.0e12 (13 sizes)
- **Standard Baseline Model for Optimizers**: `Standalone`
- **Derivatives**: analytic

**Derivatives: analytic.** A cost of this problem depends on more than 8 scalar inputs, so each cost has a hand-written Jacobian. NLLSModel calls it through `computeresjac`, and the `Standalone` model fills its residual vector and Jacobian by calling the same function for each cost in a plain single-threaded loop, so the NLLSModel and Standalone models evaluate a cost with the same code. The mode applies to the NLLSModel and Standalone models. The `JuMP` model, the native model of JSOSolvers, Ipopt, MadNLP and CaNNOLeS, is differentiated by JuMP's own automatic differentiation, exactly and with exact second derivatives, whatever the problem's mode: a native model's derivatives are part of the package under test.

---

## The Problem

This problem has one size, and what it sweeps is the condition number ``\kappa`` of the Jacobian, from 1 to ``10^{12}``, so that the effect of ill-conditioning is seen alone. ``\kappa`` is imposed through the spectrum of a matrix ``\mathbf{A}``, so that no rescaling of the unknowns removes it. The measure to read is each row's error in the solution, plotted below beside its iterations: the residuals are zero at the solution, so an error ``e`` along the weakest direction adds only about ``(e/\kappa)^2/2`` to the cost, and every row's final cost is close to zero at every ``\kappa`` whatever its error. The final cost is still in the data file.

With ``N = 100`` unknowns and ``M = 400`` residuals,

```math
f(\mathbf{x}) = \tfrac12 \sum_{i=1}^{M} \Bigl(\sum_{k=1}^{N} A_{ik}\, \varphi(x_k) - b_i\Bigr)^2, \qquad \varphi(x) = x + 0.1 \sin x, \qquad \mathbf{A} = \mathbf{U}\, \operatorname{diag}(\boldsymbol{\sigma})\, \mathbf{V}^T, \qquad \sigma_k = \kappa^{-(k-1)/(N-1)} .
```

``\mathbf{U}`` (``M \times N``) and ``\mathbf{V}`` (``N \times N``) are cosine bases with orthonormal columns, ``U_{ik} \propto \cos\bigl(\pi(i - \tfrac12)(k-1)/M\bigr)`` and likewise for ``\mathbf{V}``, so the singular values of ``\mathbf{A}`` are ``\boldsymbol{\sigma}``, from 1 down to ``1/\kappa``, and ``\operatorname{cond}(\mathbf{A}) = \kappa`` exactly; no random numbers are used. The Jacobian is ``\mathbf{A}\, \operatorname{diag}(1 + 0.1\cos x_k)``, whose condition number is within a factor ``1.1/0.9`` of ``\kappa``: the nonlinearity is mild and the same at every ``\kappa``. The data are ``\mathbf{b} = \mathbf{A}\,\varphi(\mathbf{x}^\star)`` with ``x^\star_j = \sin j``, the stated solution, and the optimizers start from ``\mathbf{x} = \mathbf{0}``. The error in the solution is ``\lVert \mathbf{x} - \mathbf{x}^\star \rVert / \lVert \mathbf{x}^\star \rVert``.

### Where it is used

Ill-conditioned dense least squares is the core of inverse problems and parameter estimation: deblurring and tomography, fitting models whose parameters the data determine only in some combinations, and calibration. Each residual depends on every unknown, as in a dense regression.

### Similar problems

The [ill-conditioned polynomial fit](polynomial_fitting.md) holds the condition number fixed at ``4 \times 10^9`` while its size grows; this problem holds the size fixed and sweeps the condition number. The [sparse conditioning sweep](conditioning_sparse.md) does the same at a large size with a sparse, tridiagonal Jacobian.

### How it scales

The size is fixed: the counts are the same at every ``\kappa``. The work per iteration does not change with ``\kappa``; the number of iterations, and how accurately a solver can resolve the weak directions, may.

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``\kappa`` | 1.0 | 1.0e12 |
| Variables | 1, of size ``N = 100`` | 1 | 1 |
| Unknowns in total | ``N`` | 100 | 100 |
| Costs | ``M = 400``, each one residual depending on the whole variable | 400 | 400 |
| Residuals in total | ``M`` | 400 | 400 |
| Jacobian | ``M \times N``, dense | 400 × 100 | 400 × 100 |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``N \times N``, dense | 100 × 100 | 100 × 100 |

---

## Which model each row runs on, and how it stops

Each row runs on its package's native model, or on the `Standalone` model if its package has none here (see the overview). The criteria are the benchmark's gradient, step and relative cost-change tolerances, as far as the package offers them; the overview's table says what each is called in each package.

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

## What the recommender returned

At each case, before any row runs, the harness asks NLLSModel's `recommendoptimizer` for a configuration, on the model the `SecondOrderOptimization` row runs on and with the table's thread count; that row runs exactly what it returns, and the other rows follow its linear solve where their package offers one (the column "Follows the recommendation" above). The benchmark chooses nothing itself. The recommender's own time, below, is not in any row's time. Its answer depends on timings it takes, so it can differ between the two tables and between runs: this is what each case ran.

| Condition Number κ | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 1.0 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00233 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00773 |
| 10.0 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00231 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00792 |
| 100.0 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00226 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00792 |
| 1000.0 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00226 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00779 |
| 10000.0 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00226 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.0078 |
| 100000.0 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00225 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00771 |
| 1.0e6 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.00227 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.0077 |
| 1.0e7 | `levenbergmarquardt` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.349 | `levenbergmarquardt` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.0514 |
| 1.0e8 | `levenbergmarquardt` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00306 | `levenbergmarquardt` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00858 |
| 1.0e9 | `levenbergmarquardt` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.0313 | `levenbergmarquardt` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.0328 |
| 1.0e10 | `levenbergmarquardt` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00336 | `levenbergmarquardt` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00837 |
| 1.0e11 | `levenbergmarquardt` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00325 | `levenbergmarquardt` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00836 |
| 1.0e12 | `levenbergmarquardt` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00334 | `levenbergmarquardt` · `jacobian` · `none` · `dense` · `qr` · `Float64` | 0.00836 |

Only `SecondOrderOptimization` can follow a `Float32` recommendation: no other package offers single precision as an option on the model it is given.

---


## 1. Model Evaluation Scaling

The plot below shows the log-log scaling of **Pure Cost Evaluation** (dashed/dotted lines) and **Cost + Linear System Assembly** (solid/dash-dot lines) across problem sizes.

![Dense Conditioning Sweep Model Evaluation Scaling](../assets/plots/conditioning_dense_models.png)

---

## 2. Optimizer Evaluation Scaling

The plot below shows the log-log scaling of **Optimizer Runtime to Convergence** across all tested solvers, each on the model given in the table above (its package's native model, or the `Standalone` model). Only `ok` rows are plotted.

![Dense Conditioning Sweep Optimizer Scaling](../assets/plots/conditioning_dense_optimizers.png)

### Error in the solution and iterations

The first plot shows each row's relative error in the solution, ``\lVert \mathbf{x} - \mathbf{x}^\star \rVert / \lVert \mathbf{x}^\star \rVert``, at the point it stopped, against Condition Number κ (an error below 1e-16 is drawn at 1e-16), and the second its iteration count. A row that is not `ok` at a value is missing there.

![Dense Conditioning Sweep Error in the Solution](../assets/plots/conditioning_dense_solution_error.png)

![Dense Conditioning Sweep Iterations](../assets/plots/conditioning_dense_iterations.png)

---

## 3. Single-Threaded Results

The same benchmark with NLLSModel and BLAS on one thread (`set_benchmark_threads!(numthreads = 1, blas_threads = 1)`),
stored separately from the multi-threaded table. Comparing the two shows what threading gains or costs at each size.

![Dense Conditioning Sweep Model Evaluation Scaling, 1 thread](../assets/plots/single_threaded/conditioning_dense_models.png)

![Dense Conditioning Sweep Optimizer Scaling, 1 thread](../assets/plots/single_threaded/conditioning_dense_optimizers.png)

### Error in the solution and iterations, 1 thread

The first plot shows each row's relative error in the solution, ``\lVert \mathbf{x} - \mathbf{x}^\star \rVert / \lVert \mathbf{x}^\star \rVert``, at the point it stopped, against Condition Number κ (an error below 1e-16 is drawn at 1e-16), and the second its iteration count. A row that is not `ok` at a value is missing there.

![Dense Conditioning Sweep Error in the Solution, 1 thread](../assets/plots/single_threaded/conditioning_dense_solution_error.png)

![Dense Conditioning Sweep Iterations, 1 thread](../assets/plots/single_threaded/conditioning_dense_iterations.png)

- [View Single-Threaded Raw Benchmark Results Data (Markdown Table)](../data/single_threaded/conditioning_dense.md)

---

## 4. Raw Data

The full numeric benchmark measurements (cost, linear system assembly times, outer iterations, memory, and convergence status across all sizes) are persisted in the streaming Markdown data file:

- [View Full Raw Benchmark Results Data (Markdown Table)](../data/conditioning_dense.md)

---

## 5. Analysis & Key Takeaways

- **Model Efficiency**: At Condition Number κ = `1.0e12`, **`Standalone`** achieves the fastest Cost + Linear System evaluation at **307.71 μs** (32 B allocated).
- **Top Converged Optimizer**: At Condition Number κ = `1.0e12` (1/12 solvers converged), **`LeastSquaresOptim (Dogleg)`** is fastest at **6.46 ms** (4 iterations, final cost `1.74e-29`).
- **Convergence Filtering**: Only runs satisfying universal convergence tolerances (`gtol = 1.0e-8`, `xtol = 1.0e-8`, `ftol = 1.0e-8`) within `500` iterations and `30.0s` are plotted.
