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

The [ill-conditioned polynomial fit](polynomial_fitting.md) holds the condition number at about ``4 \times 10^9`` while its size grows; this problem holds the size fixed and sweeps the condition number. The [sparse conditioning sweep](conditioning_sparse.md) does the same at a large size with a sparse, tridiagonal Jacobian.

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


## 1. Error in the Solution and Iterations

The first plot shows each row's relative error in the solution, ``\lVert \mathbf{x} - \mathbf{x}^\star \rVert / \lVert \mathbf{x}^\star \rVert``, at the point it stopped, against Condition Number κ (an error below 1e-16 is drawn at 1e-16), and the second its iteration count. A row that is not `ok` at a value is missing there.

![Dense Conditioning Sweep Error in the Solution](../assets/plots/conditioning_dense_solution_error.png)

![Dense Conditioning Sweep Iterations](../assets/plots/conditioning_dense_iterations.png)

The size is fixed, so this problem has no model-evaluation or runtime plot; the times are in the raw data tables.

---


## 2. Raw Data

The full numeric benchmark measurements (cost, linear system assembly times, outer iterations, memory, and convergence status across all sizes) are persisted in the streaming Markdown data file, and how each row was run is on a page of its own:

- [View Full Raw Benchmark Results Data (Markdown Table)](../data/conditioning_dense.md)
- [How the rows were run: the recommender's output, the model each row runs on and its stopping criteria](../setup/conditioning_dense.md)

---

## 3. Analysis & Key Takeaways

The problem's size is fixed and only its condition number κ changes, so what this sweep measures is accuracy: whether each
row still finds the solution as the problem becomes ill-conditioned. A row is `ok` at a case when it reports convergence,
its cost passes the cost test, and its relative error in the solution, `‖x − x*‖ / ‖x*‖`, is at most
`0.0001`; a row that claims convergence at a point further away is `wrong_solution`.
Times are in the raw data tables.

- **Summary**: `LeastSquaresOptim`, `SecondOrderOptimization` solve every case, up to κ = `1e12`.
- **`CaNNOLeS`** solves every case up to κ = `1e7`, then `wrong_solution` at κ = `1e8`. At κ = `1e12`: error in the solution 1.0e-01; 3 iterations where `ok`.
- **`Ipopt`** solves every case up to κ = `1e9`, then `wrong_solution` at κ = `1e10`. At κ = `1e12`: error in the solution 1.3e+00; 3 iterations where `ok`.
- **`JSOSolvers`** solves every case up to κ = `1e2`, then `wrong_solution` at κ = `1e3`. At κ = `1e12`: error in the solution 2.1e-01; 7–9 iterations where `ok`.
- **`LeastSquaresOptim`** solves every case, up to κ = `1e12`. At κ = `1e12`: error in the solution 1.1e-06; 4–6 iterations where `ok`.
- **`MadNLP`** solves every case up to κ = `1e4`, then `wrong_solution` at κ = `1e5`. At κ = `1e12`: error in the solution 1.4e-01; 3–4 iterations where `ok`.
- **`NonlinearSolve`** solves every case up to κ = `1e8`, then `not_converged` at κ = `1e9`. At κ = `1e12`: error in the solution 1.5e-02; 7–191 iterations where `ok`.
- **`Optim`** solves every case up to κ = `1e7`, then `wrong_solution` at κ = `1e8`. At κ = `1e12`: error in the solution 3.2e+00; 5–6 iterations where `ok`.
- **`SecondOrderOptimization`** solves every case, up to κ = `1e12`. At κ = `1e12`: error in the solution 1.2e-06; 3 iterations where `ok`.
