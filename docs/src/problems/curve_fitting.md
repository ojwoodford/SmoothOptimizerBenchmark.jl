# Exponential Curve Fitting

- **Category**: `medium_dense`
- **Scaling Metric**: Data Points m
- **Problem Sizes Evaluated**: 64, 128, 256, 512, 1024, 2048, 4096, 8192, 16384, 32768, 65536 (11 sizes)
- **Standard Baseline Model for Optimizers**: `Standalone`
- **Derivatives**: autodiff

**Derivatives: automatic.** Every cost of this problem depends on at most 8 scalar inputs, so each cost's Jacobian is computed by forward-mode automatic differentiation, with NLLSModel's `computeresjac`. The `Standalone` model fills its residual vector and Jacobian by calling that same function for each cost in a plain single-threaded loop, so the NLLSModel and Standalone models evaluate a cost with the same code; what differs between their rows is how the linear system is assembled and how the optimizer uses it. The mode applies to the NLLSModel and Standalone models. The `JuMP` model, the native model of JSOSolvers, Ipopt, MadNLP and CaNNOLeS, is differentiated by JuMP's own automatic differentiation, exactly and with exact second derivatives, whatever the problem's mode: a native model's derivatives are part of the package under test.

---

## The Problem

Given ``m`` noisy measurements ``y_i`` taken at times ``t_i``, find the exponential decay curve that passes closest to them. The curve has three unknown numbers: its height ``a``, its decay rate ``b`` and the level ``c`` it settles to. The optimizer minimizes the sum of squared gaps between curve and data:

```math
f(a, b, c) = \tfrac12 \sum_{i=1}^{m} \bigl(a\,e^{-b t_i} + c - y_i\bigr)^2 .
```

The data are generated from ``a = 2``, ``b = 1.5``, ``c = 0.5`` at evenly spaced times in ``[0, 2]``, with Gaussian noise of standard deviation 0.02. The optimizers start from ``(1, 1, 1)``.

### Where it is used

Fitting a decay curve is everyday work in the experimental sciences: radioactive decay, the discharge of a capacitor, a cooling object, the concentration of a drug in the blood, fluorescence lifetimes. More widely, it stands for nonlinear regression: a model with a few parameters fitted to many measurements.

### Similar problems

Any fit of a handful of parameters to a large data set: calibrating a sensor against reference readings, dose–response curves, fitting a peak to a spectrum. The linear system is tiny (3 × 3) and solving it costs nothing; nearly all the time goes into evaluating the model and its derivatives at every data point and summing them. It is the opposite regime to the sparse problems of this benchmark, where the linear solve dominates.

### How it scales

The size is the number of data points, ``m``. The number of unknowns is fixed; only the amount of data grows, so the work per iteration is proportional to ``m``.

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``m`` | 64 | 65536 |
| Variables | 1, of size 3 | 1 | 1 |
| Unknowns in total | 3 | 3 | 3 |
| Costs | ``m``, each one residual depending on the whole variable | 64 | 65536 |
| Residuals in total | ``m`` | 64 | 65536 |
| Jacobian | ``m \times 3``, dense | 64 × 3 | 65536 × 3 |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``3 \times 3``, dense | 3 × 3 | 3 × 3 |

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
| `MadNLP` | `JuMP` | gradient | yes: linear solve |
| `NonlinearSolve (LM)` | `Standalone` | its own defaults | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| `NonlinearSolve (TrustRegion)` | `Standalone` | its own defaults | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| `Optim (Newton)` | `Standalone` | gradient, step, relative cost change | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `Optim (NewtonTrustRegion)` | `Standalone` | gradient, step, relative cost change | no: no counterpart: Optim's Newton methods have no linear-solver option |
| `SecondOrderOptimization` | `NLLSModel (Static)` | gradient, step, relative cost change | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each size, exactly what NLLSModel's `recommendoptimizer` returns for that case, on the model above, with the table's thread count; nothing is fixed in the problem's code.

---

## What the recommender returned

At each case, before any row runs, the harness asks NLLSModel's `recommendoptimizer` for a configuration, on the model the `SecondOrderOptimization` row runs on and with the table's thread count; that row runs exactly what it returns, and the other rows follow its linear solve where their package offers one (the column "Follows the recommendation" above). The benchmark chooses nothing itself. The recommender's own time, below, is not in any row's time. Its answer depends on timings it takes, so it can differ between the two tables and between runs: this is what each case ran.

| Data Points m | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 64 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 4.51e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 1.15e-05 |
| 128 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 1.08e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 8.25e-06 |
| 256 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 4.51e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 1.19e-05 |
| 512 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 6.32e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 2.03e-05 |
| 1024 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.0132 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 3.69e-05 |
| 2048 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.00988 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 7e-05 |
| 4096 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000386 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000137 |
| 8192 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 8.58e-05 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000271 |
| 16384 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000143 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000547 |
| 32768 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000442 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.00107 |
| 65536 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.000674 | `dogleg` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.00219 |

Only `SecondOrderOptimization` can follow a `Float32` recommendation: no other package offers single precision as an option on the model it is given.

---


## 1. Model Evaluation Scaling

The plot below shows the log-log scaling of **Pure Cost Evaluation** (dashed/dotted lines) and **Cost + Linear System Assembly** (solid/dash-dot lines) across problem sizes.

![Exponential Curve Fitting Model Evaluation Scaling](../assets/plots/curve_fitting_models.png)

---

## 2. Optimizer Evaluation Scaling

The plot below shows the log-log scaling of **Optimizer Runtime to Convergence** across all tested solvers, each on the model given in the table above (its package's native model, or the `Standalone` model). Only `ok` rows are plotted.

![Exponential Curve Fitting Optimizer Scaling](../assets/plots/curve_fitting_optimizers.png)

---

## 3. Single-Threaded Results

The same benchmark with NLLSModel and BLAS on one thread (`set_benchmark_threads!(numthreads = 1, blas_threads = 1)`),
stored separately from the multi-threaded table. Comparing the two shows what threading gains or costs at each size.

![Exponential Curve Fitting Model Evaluation Scaling, 1 thread](../assets/plots/single_threaded/curve_fitting_models.png)

![Exponential Curve Fitting Optimizer Scaling, 1 thread](../assets/plots/single_threaded/curve_fitting_optimizers.png)

- [View Single-Threaded Raw Benchmark Results Data (Markdown Table)](../data/single_threaded/curve_fitting.md)

---

## 4. Raw Data

The full numeric benchmark measurements (cost, linear system assembly times, outer iterations, memory, and convergence status across all sizes) are persisted in the streaming Markdown data file:

- [View Full Raw Benchmark Results Data (Markdown Table)](../data/curve_fitting.md)

---

## 5. Analysis & Key Takeaways

- **Model Efficiency**: At Data Points m = `65536`, **`NLLSModel (Static)`** achieves the fastest Cost + Linear System evaluation at **206.00 μs** (32 B allocated).
- **Top Converged Optimizer**: At Data Points m = `65536` (8/12 solvers converged), **`SecondOrderOptimization`** is fastest at **1.17 ms** (5 iterations, final cost `1.32e+01`).
- **Convergence Filtering**: Only runs satisfying universal convergence tolerances (`gtol = 1.0e-8`, `xtol = 1.0e-8`, `ftol = 1.0e-8`) within `500` iterations and `30.0s` are plotted.
