# Multilateration

- **Category**: `small_dense`
- **Scaling Metric**: Dimension d
- **Problem Sizes Evaluated**: 2, 3, 4, 5, 6, 7, 8, 10, 12, 14, 16 (11 sizes)
- **Standard Baseline Model for Optimizers**: `Standalone`
- **Derivatives**: analytic

**Derivatives: analytic.** A cost of this problem depends on more than 8 scalar inputs, so each cost has a hand-written Jacobian. NLLSModel calls it through `computeresjac`, and the `Standalone` model fills its residual vector and Jacobian by calling the same function for each cost in a plain single-threaded loop, so the NLLSModel and Standalone models evaluate a cost with the same code. The mode applies to the NLLSModel and Standalone models. The `JuMP` model, the native model of JSOSolvers, Ipopt, MadNLP and CaNNOLeS, is differentiated by JuMP's own automatic differentiation, exactly and with exact second derivatives, whatever the problem's mode: a native model's derivatives are part of the package under test.

---

## The Problem

Find where something is from its distances to known places, as a satellite-navigation receiver does. There are ``m`` anchors at known positions ``\mathbf{a}_i``, and a measured range ``r_i`` to each. The unknown is the position ``\mathbf{x}``, a point in ``d`` dimensions, and the optimizer looks for the point whose distances to the anchors best match the measured ranges:

```math
f(\mathbf{x}) = \tfrac12 \sum_{i=1}^{m} \bigl(\lVert \mathbf{x} - \mathbf{a}_i \rVert - r_i\bigr)^2 .
```

Here there are ``m = 4d`` anchors, placed at random at distance 4 from the origin; the true position is at distance 1; and each range carries Gaussian noise of standard deviation 0.01. The optimizers start from the origin. The problem is well conditioned: the anchors surround the point, so every direction is measured about equally well.

### Where it is used

Satellite positioning (GPS and the other GNSS), indoor positioning from radio beacons (ultra-wideband, Wi-Fi, Bluetooth), locating a sound source from microphones, and locating an earthquake from seismometers. Those are in 2 or 3 dimensions; the higher dimensions here are for sweeping the size, though the same cost appears when points are embedded in a higher-dimensional space from their distances.

### Similar problems

Small, dense, well-conditioned problems with a single block of unknowns: the pose of one camera from known 3D points, the alignment step of point-cloud registration, the calibration of one sensor. Such problems are tiny but are solved again and again, per frame or per measurement, so what matters is overhead: memory allocation, fixed set-up costs, and how well a package handles small fixed-size arrays. The sizes 2 to 16 are those for which SecondOrderOptimization uses a statically sized linear system.

### How it scales

The size is the dimension, ``d``. The number of anchors grows with it (``4d``), so that assembling ``\mathbf{J}^T \mathbf{J}`` (``4d \cdot d^2`` operations) and factorizing it (``d^3``) grow at the same rate, ``d^3``.

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``d`` | 2 | 16 |
| Variables | 1, of size ``d`` | 1 | 1 |
| Unknowns in total | ``d`` | 2 | 16 |
| Costs | ``4d``, each one residual depending on the whole variable | 8 | 64 |
| Residuals in total | ``4d`` | 8 | 64 |
| Jacobian | ``4d \times d``, dense | 8 × 2 | 64 × 16 |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``d \times d``, dense | 2 × 2 | 16 × 16 |

---

## 1. Model Evaluation Scaling

The plot below shows the log-log scaling of **Pure Cost Evaluation** (dashed/dotted lines) and **Cost + Linear System Assembly** (solid/dash-dot lines) across problem sizes.

![Multilateration Model Evaluation Scaling](../assets/plots/multilateration_models.png)

---

## 2. Optimizer Evaluation Scaling

The plot below shows the log-log scaling of **Optimizer Runtime to Convergence** across all tested solvers, each on the model given on [how the rows were run](../setup/multilateration.md) (its package's native model, or the `Standalone` model). Only `ok` rows are plotted. The number at the right of a line is that solver's speed score[^1], for the solvers `ok` at every size.

![Multilateration Optimizer Scaling](../assets/plots/multilateration_optimizers.png)

---

## 3. Single-Threaded Results

The same benchmark with Julia, NLLSModel and BLAS on one thread (Julia started with `-t 1`, and `set_benchmark_threads!(numthreads = 1, blas_threads = 1)`),
stored separately from the multi-threaded table. Comparing the two shows what threading gains or costs at each size. The numbers at the right of the runtime plot's lines are this table's speed scores[^1].

![Multilateration Model Evaluation Scaling, 1 thread](../assets/plots/single_threaded/multilateration_models.png)

![Multilateration Optimizer Scaling, 1 thread](../assets/plots/single_threaded/multilateration_optimizers.png)

- [View Single-Threaded Raw Benchmark Results Data (Markdown Table)](../data/single_threaded/multilateration.md)

---

## 4. Raw Data

The full numeric benchmark measurements (cost, linear system assembly times, outer iterations, memory, and convergence status across all sizes) are persisted in the streaming Markdown data file, and how each row was run is on a page of its own:

- [View Full Raw Benchmark Results Data (Markdown Table)](../data/multilateration.md)
- [How the rows were run: the recommender's output, the model each row runs on and its stopping criteria](../setup/multilateration.md)

---

## 5. Analysis & Key Takeaways

- **Model Efficiency**: At Dimension d = `16`, **`Standalone`** achieves the fastest Cost + Linear System evaluation at **3.47 μs** (32 B allocated).
- **Speed across sizes**[^1]: **`SecondOrderOptimization`** is fastest multi-threaded, with a speed score of **1.00** (7 solvers are `ok` at every size). No other solver is within 10% of it. It is also fastest single-threaded (1.00).
- **Convergence Filtering**: Only runs satisfying universal convergence tolerances (`gtol = 1.0e-8`, `xtol = 1.0e-8`, `ftol = 1.0e-8`) within `500` iterations and `30.0s` are plotted.

[^1]: A solver's speed score is the geometric mean, over all sizes, of its time over the fastest `ok` time at that size, for the solvers `ok` at every size. Values therefore indicate how many times slower that method is than the fastest, and a value of 1 means fastest at every size.
