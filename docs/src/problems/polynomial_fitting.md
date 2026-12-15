# Ill-Conditioned Polynomial Fitting

- **Category**: `medium_dense`
- **Scaling Metric**: Coefficients n
- **Problem Sizes Evaluated**: 4, 5, 7, 10, 14, 19, 25, 35, 47, 64 (10 sizes)
- **Standard Baseline Model for Optimizers**: `Standalone`
- **Derivatives**: analytic

**Derivatives: analytic.** A cost of this problem depends on more than 8 scalar inputs, so each cost has a hand-written Jacobian. NLLSModel calls it through `computeresjac`, and the `Standalone` model fills its residual vector and Jacobian by calling the same function for each cost in a plain single-threaded loop, so the NLLSModel and Standalone models evaluate a cost with the same code. The mode applies to the NLLSModel and Standalone models. The `JuMP` model, the native model of JSOSolvers, Ipopt, MadNLP and CaNNOLeS, is differentiated by JuMP's own automatic differentiation, exactly and with exact second derivatives, whatever the problem's mode: a native model's derivatives are part of the package under test.

---

## The Problem

Fit a polynomial with ``n`` coefficients to ``m = 8n`` samples of a smooth curve, ``y_i = \sin(3t_i) + 0.01\cos(17t_i)``, at evenly spaced points ``t_i`` in ``[-1, 1]``. The polynomial is written in a Chebyshev basis stretched by a factor ``s \ge 1``, ``T_0(t/s), \dots, T_{n-1}(t/s)``, so that the data cover only the middle of the interval on which the basis is well behaved. The polynomial's value ``u_i`` at each point is seen through a mild response ``\psi``, as a calibration fit sees a quantity through a sensor whose response is slightly nonlinear:

```math
f(\mathbf{c}) = \tfrac12 \sum_{i=1}^{m} \Bigl(\sigma \bigl(\psi(u_i) - y_i\bigr)\Bigr)^2, \qquad u_i = \sum_{k=0}^{n-1} c_k\, T_k(t_i / s), \qquad \psi(u) = u + 0.1 \sin u, \qquad \sigma = 10^4 .
```

The response ``\psi`` is a contrivance, like the stretch. It is there so that the residuals are not affine in the unknowns: with affine residuals this would be linear least squares, which a modelling package can reduce to a fixed quadratic when the model is built, and one step from the start (all coefficients zero) would land on the answer; with ``\psi`` every optimizer has to evaluate the residuals and iterate. It is mild: its slope ``1 + 0.1\cos u`` is between 0.9 and 1.1 everywhere, and between 1.06 and 1.10 over the values the fit takes at the solution (``|u_i| \le 0.93``). The difficulty is still numerical, and the problem is not a test of nonlinearity. The stretch is chosen at each ``n`` so that the scaled basis matrix ``\mathbf{V}`` (``V_{ik} = \sigma T_{k-1}(t_i/s)``) has condition number ``4 \times 10^9`` at every size (``s`` is about 840 at 4 coefficients, 2.9 at 14 and 1.07 at 64). The Jacobian is ``\operatorname{diag}(\psi'(u_i))\, \mathbf{V}``, so its condition number is ``4 \times 10^9`` at the start, where every slope is 1.1, and within a factor ``1.1/0.9 \approx 1.22`` of it everywhere; at the solution it is 3.97 to ``3.99 \times 10^9``. This is the benchmark's one size sweep that is ill-conditioned at every size, and the construction that keeps the condition number fixed is contrived. Below about 14 coefficients much of that ill-conditioning is in the columns' norms, so a scaling of the coefficients would remove part of it there (at 4 coefficients the condition number after scaling the columns to unit norm is about ``4 \times 10^6``). Forming ``\mathbf{J}^T \mathbf{J}`` squares the condition number, to about ``1.6 \times 10^{19}``, which is more than double precision can represent (about ``10^{16}``). An optimizer that forms ``\mathbf{J}^T \mathbf{J}`` therefore loses the answer's accuracy before it starts; one that factorizes ``\mathbf{J}`` itself does not. Because the cost of a computed answer is itself rounded, each row is scored by its excess cost over the true minimum, both computed in extended precision. The minimum is found by Newton's method in extended precision from the linear fit's solution; it is the only minimum, since the cost is strictly convex wherever every residual is below ``8.1\sigma`` and is above ``3.28 \times 10^9`` everywhere else, while the minimum is at most ``7.2 \times 10^6``. From 35 coefficients, where the linear fit's minimum is close to zero, this one is not (``1.5 \times 10^{-3}`` at 35, against ``2.6 \times 10^{-12}`` for the linear fit), since ``\psi`` of a polynomial is not a polynomial.

### Where it is used

Polynomial regression and trend fitting, calibration curves through a sensor with a slightly nonlinear response, and any fit whose basis functions are nearly dependent. It is in the benchmark as a test of numerical accuracy, not of nonlinearity.

### Similar problems

Problems that are poorly conditioned because some combination of unknowns barely changes the residuals: a camera's focal length and its distance to the scene when the scene is nearly flat, parameters that the data only weakly determine, inverse problems in general. In shape it is like the curve fit, fewer unknowns than residuals and a dense system. The [dense conditioning sweep](conditioning_dense.md) holds the size fixed instead, and sweeps the condition number.

### How it scales

The size is the number of coefficients, ``n``, with 8 data points per coefficient. The conditioning is nearly the same at every size. The work per iteration is that of a dense ``8n \times n`` least-squares problem, proportional to ``n^3``, whether the optimizer forms ``\mathbf{J}^T \mathbf{J}`` (``8n^3``) or factorizes ``\mathbf{J}`` (about ``16n^3``).

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``n`` | 4 | 64 |
| Variables | 1, of size ``n`` | 1 | 1 |
| Unknowns in total | ``n`` | 4 | 64 |
| Costs | ``8n``, each one residual depending on the whole variable | 32 | 512 |
| Residuals in total | ``8n`` | 32 | 512 |
| Jacobian | ``8n \times n``, dense | 32 × 4 | 512 × 64 |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``n \times n``, dense | 4 × 4 | 64 × 64 |

---

## 1. Model Evaluation Scaling

The plot below shows the log-log scaling of **Pure Cost Evaluation** (dashed/dotted lines) and **Cost + Linear System Assembly** (solid/dash-dot lines) across problem sizes.

![Ill-Conditioned Polynomial Fitting Model Evaluation Scaling](../assets/plots/polynomial_fitting_models.png)

---

## 2. Optimizer Evaluation Scaling

The plot below shows the log-log scaling of **Optimizer Runtime to Convergence** across all tested solvers, each on the model given on [how the rows were run](../setup/polynomial_fitting.md) (its package's native model, or the `Standalone` model). Only `ok` rows are plotted. The number at the right of a line is that solver's speed score[^1], for the solvers `ok` at every size.

![Ill-Conditioned Polynomial Fitting Optimizer Scaling](../assets/plots/polynomial_fitting_optimizers.png)

---

## 3. Single-Threaded Results

The same benchmark with Julia, NLLSModel and BLAS on one thread (Julia started with `-t 1`, and `set_benchmark_threads!(numthreads = 1, blas_threads = 1)`),
stored separately from the multi-threaded table. Comparing the two shows what threading gains or costs at each size. The numbers at the right of the runtime plot's lines are this table's speed scores[^1].

![Ill-Conditioned Polynomial Fitting Model Evaluation Scaling, 1 thread](../assets/plots/single_threaded/polynomial_fitting_models.png)

![Ill-Conditioned Polynomial Fitting Optimizer Scaling, 1 thread](../assets/plots/single_threaded/polynomial_fitting_optimizers.png)

- [View Single-Threaded Raw Benchmark Results Data (Markdown Table)](../data/single_threaded/polynomial_fitting.md)

---

## 4. Raw Data

The full numeric benchmark measurements (cost, linear system assembly times, outer iterations, memory, and convergence status across all sizes) are persisted in the streaming Markdown data file, and how each row was run is on a page of its own:

- [View Full Raw Benchmark Results Data (Markdown Table)](../data/polynomial_fitting.md)
- [How the rows were run: the recommender's output, the model each row runs on and its stopping criteria](../setup/polynomial_fitting.md)

---

## 5. Analysis & Key Takeaways

- **Model Efficiency**: At Coefficients n = `64`, **`NLLSModel`** achieves the fastest Cost + Linear System evaluation at **81.42 μs** (32 B allocated).
- **Speed across sizes**[^1]: **`LeastSquaresOptim`** is fastest multi-threaded, with a speed score of **1.44** (2 solvers are `ok` at every size). No other solver is within 10% of it. It is also fastest single-threaded (1.17).
- **Convergence Filtering**: Only runs satisfying universal convergence tolerances (`gtol = 1.0e-8`, `xtol = 1.0e-8`, `ftol = 1.0e-8`) within `500` iterations and `30.0s` are plotted.

[^1]: A solver's speed score is the geometric mean, over all sizes, of its time over the fastest `ok` time at that size, for the solvers `ok` at every size. Values therefore indicate how many times slower that method is than the fastest, and a value of 1 means fastest at every size.
