# Robust Procrustes on SO(d)

- **Category**: `manifold`
- **Scaling Metric**: Matrix Dimension d
- **Problem Sizes Evaluated**: 3, 4, 5, 6, 8, 10, 13, 16, 20, 26, 32 (11 sizes)
- **Standard Baseline Model for Optimizers**: `Manifolds`
- **Derivatives**: analytic

**Derivatives: analytic.** Each correspondence's residual depends on the rotation, ``d(d-1)/2`` scalar inputs (more than 8 from ``d = 5``), and every model has a hand-written Jacobian. `NLLSModel (ManifoldVar)` computes each correspondence's Jacobian in the orthonormal tangent basis of `Manifolds.jl`, through `computeresjac`; `NLLSModel (Specialized)` does the same for its own rotation type, with a specialized kernel; and the `Manifolds` model's per-correspondence Jacobian blocks, ``-\mathbf{R}\,\mathbf{E}_l \mathbf{b}_i`` with the products ``\mathbf{E}_l \mathbf{b}_i`` precomputed, are hand-written as well (the Manopt row builds the same blocks).

---

## The Problem

Two sets of matching points are given, and one is to be turned so that it lies on top of the other. The unknown is a rotation ``\mathbf{R}``; the points ``\mathbf{a}_i`` and ``\mathbf{b}_i`` come in pairs, and the optimizer looks for the rotation that brings each ``\mathbf{R}\,\mathbf{b}_i`` closest to its ``\mathbf{a}_i``. A few of the pairs are wrong (outliers), so the fit is made robust with a Huber kernel, which counts a small mismatch by its square and a large one only in proportion to its size:

```math
f(\mathbf{R}) = \tfrac12 \sum_{i=1}^{n} \rho\bigl(\lVert \mathbf{a}_i - \mathbf{R}\,\mathbf{b}_i \rVert^2\bigr), \qquad
\rho(s) = \begin{cases} s & s \le w^2 \\ 2w\sqrt{s} - w^2 & s > w^2 \end{cases}
```

The points are in ``d`` dimensions, and there are ``n = d(d+1)/2`` pairs. The points ``\mathbf{a}_i`` are random unit vectors, spread in every direction. The pairs are generated from a known rotation with no noise, apart from one pair in about ten, which is displaced by 0.1; the kernel's width is ``w = 10^{-5}``, so that away from the answer nearly every pair is on the kernel's linear part. The optimizers start from the identity.

A rotation is not a list of freely adjustable numbers: a ``d \times d`` matrix has ``d^2`` entries, but only those matrices with ``\mathbf{R}^T \mathbf{R} = \mathbf{I}`` and determinant 1 are rotations. They form a curved space, the manifold ``SO(d)``, of dimension ``d(d-1)/2``. The optimizers work on that space directly, taking each step in the flat space of small rotations about the current estimate and mapping the result back onto the manifold.

### Where it is used

Aligning one shape or point cloud with another: registering 3D scans, superimposing molecules, finding a spacecraft's attitude from star directions (Wahba's problem), all in 3 dimensions. In high dimensions the same problem aligns two sets of word embeddings (between languages, say) and rotates factors in statistics. Without outliers it has a closed-form solution (orthogonal Procrustes, by a singular value decomposition); with a robust kernel it needs an iterative optimizer.

### Similar problems

Like [multilateration](multilateration.md) and [affine alignment](affine_alignment.md) it has a single block of unknowns on which every residual depends, and a dense linear system. It differs in two ways: the unknown lives on a manifold, as camera and robot orientations do in bundle adjustment and pose-graph optimization, and the cost has a robust kernel, as in [robust curve fitting](curve_fitting_robust.md). It is the benchmark's test of both features together, and the one problem on which a manifold optimization package (Manopt) is compared.

### How it scales

The size is the dimension, ``d``. The rotation's degrees of freedom grow as ``d^2 / 2`` and the residuals as ``d^3 / 2``; the linear system is dense, so factorizing it costs in proportion to ``d^6``.

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``d`` | 3 | 32 |
| Variables | 1: a ``d \times d`` rotation with ``d(d-1)/2`` degrees of freedom | 1 | 1 |
| Unknowns in total | ``d(d-1)/2`` | 3 | 496 |
| Costs | ``d(d+1)/2`` pairs, each of ``d`` residuals with a Huber kernel, depending on the whole variable | 6 | 528 |
| Residuals in total | ``d^2(d+1)/2`` | 18 | 16896 |
| Jacobian | ``d^2(d+1)/2 \times d(d-1)/2``, dense | 18 × 3 | 16896 × 496 |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``d(d-1)/2 \times d(d-1)/2``, dense | 3 × 3 | 496 × 496 |

---

## Which model each row runs on, and how it stops

Each row runs on its package's native model, or on the `Standalone` model if its package has none here (see the overview). The criteria are the benchmark's gradient, step and relative cost-change tolerances, as far as the package offers them; the overview's table says what each is called in each package.

| Row | Model | Stopping criteria given | Follows the recommendation |
|:---|:---|:---|:---|
| `Manopt (LevenbergMarquardt)` | `Manifolds` | gradient, step | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| `SecondOrderOptimization` | `NLLSModel (Specialized)` | gradient, step, relative cost change | yes: it runs the recommendation |

The `SecondOrderOptimization` row runs, at each size, exactly what NLLSModel's `recommendoptimizer` returns for that case, on the model above, with the table's thread count; nothing is fixed in the problem's code.

---

## What the recommender returned

At each case, before any row runs, the harness asks NLLSModel's `recommendoptimizer` for a configuration, on the model the `SecondOrderOptimization` row runs on and with the table's thread count; that row runs exactly what it returns, and the other rows follow its linear solve where their package offers one (the column "Follows the recommendation" above). The benchmark chooses nothing itself. The recommender's own time, below, is not in any row's time. Its answer depends on timings it takes, so it can differ between the two tables and between runs: this is what each case ran.

| Matrix Dimension d | Multi-threaded: iterator · formulation · reduction · storage · linear solver · precision | Multi-threaded: seconds | Single-threaded: iterator · formulation · reduction · storage · linear solver · precision | Single-threaded: seconds |
|:---|:---|---:|:---|---:|
| 3 | `newton` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 1.45e-05 | `newton` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 9.71e-06 |
| 4 | `newton` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 1.08 | `newton` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.303 |
| 5 | `newton` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 1.77 | `newton` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.315 |
| 6 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.53 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.326 |
| 8 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.48 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.32 |
| 10 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.49 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.329 |
| 13 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.64 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.363 |
| 16 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.63 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.42 |
| 20 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.73 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 0.557 |
| 26 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 2.18 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.01 |
| 32 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 2.74 | `newton` · `jacobian` · `none` · `dense` · `cholesky` · `Float64` | 1.98 |

Only `SecondOrderOptimization` can follow a `Float32` recommendation: no other package offers single precision as an option on the model it is given.

---


## 1. Model Evaluation Scaling

The plot below shows the log-log scaling of **Pure Cost Evaluation** (dashed/dotted lines) and **Cost + Linear System Assembly** (solid/dash-dot lines) across problem sizes.

![Robust Procrustes on SO(d) Model Evaluation Scaling](../assets/plots/robust_procrustes_models.png)

---

## 2. Optimizer Evaluation Scaling

The plot below shows the log-log scaling of **Optimizer Runtime to Convergence** across all tested solvers, each on the model given in the table above (its package's native model, or the `Standalone` model). Only `ok` rows are plotted.

![Robust Procrustes on SO(d) Optimizer Scaling](../assets/plots/robust_procrustes_optimizers.png)

---

## 3. Single-Threaded Results

The same benchmark with NLLSModel and BLAS on one thread (`set_benchmark_threads!(numthreads = 1, blas_threads = 1)`),
stored separately from the multi-threaded table. Comparing the two shows what threading gains or costs at each size.

![Robust Procrustes on SO(d) Model Evaluation Scaling, 1 thread](../assets/plots/single_threaded/robust_procrustes_models.png)

![Robust Procrustes on SO(d) Optimizer Scaling, 1 thread](../assets/plots/single_threaded/robust_procrustes_optimizers.png)

- [View Single-Threaded Raw Benchmark Results Data (Markdown Table)](../data/single_threaded/robust_procrustes.md)

---

## 4. Raw Data

The full numeric benchmark measurements (cost, linear system assembly times, outer iterations, memory, and convergence status across all sizes) are persisted in the streaming Markdown data file:

- [View Full Raw Benchmark Results Data (Markdown Table)](../data/robust_procrustes.md)

---

## 5. Analysis & Key Takeaways

- **Model Efficiency**: At Matrix Dimension d = `32`, **`Manifolds`** achieves the fastest Cost + Linear System evaluation at **159.56 ms** (32 B allocated).
- **Top Converged Optimizer**: At Matrix Dimension d = `32` (2/2 solvers converged), **`SecondOrderOptimization`** is fastest at **362.70 ms** (5 iterations, final cost `5.30e-05`).
- **Convergence Filtering**: Only runs satisfying universal convergence tolerances (`gtol = 1.0e-8`, `xtol = 1.0e-8`, `ftol = 1.0e-8`) within `500` iterations and `30.0s` are plotted.
