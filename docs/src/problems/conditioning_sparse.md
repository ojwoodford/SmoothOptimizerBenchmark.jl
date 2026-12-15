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


## 1. Error in the Solution and Iterations

The first plot shows each row's relative error in the solution, ``\lVert \mathbf{x} - \mathbf{x}^\star \rVert / \lVert \mathbf{x}^\star \rVert``, at the point it stopped, against Condition Number κ (an error below 1e-16 is drawn at 1e-16), and the second its iteration count. A row that is not `ok` at a value is missing there.

![Sparse Conditioning Sweep Error in the Solution](../assets/plots/conditioning_sparse_solution_error.png)

![Sparse Conditioning Sweep Iterations](../assets/plots/conditioning_sparse_iterations.png)

The size is fixed, so this problem has no model-evaluation or runtime plot; the times are in the raw data tables.

---


## 2. Raw Data

The full numeric benchmark measurements (cost, linear system assembly times, outer iterations, memory, and convergence status across all sizes) are persisted in the streaming Markdown data file, and how each row was run is on a page of its own:

- [View Full Raw Benchmark Results Data (Markdown Table)](../data/conditioning_sparse.md)
- [How the rows were run: the recommender's output, the model each row runs on and its stopping criteria](../setup/conditioning_sparse.md)

---

## 3. Analysis & Key Takeaways

The problem's size is fixed and only its condition number κ changes, so what this sweep measures is accuracy: whether each
row still finds the solution as the problem becomes ill-conditioned. A row is `ok` at a case when it reports convergence,
its cost passes the cost test, and its relative error in the solution, `‖x − x*‖ / ‖x*‖`, is at most
`0.0001`; a row that claims convergence at a point further away is `wrong_solution`.
Times are in the raw data tables.

- **Summary**: `NonlinearSolve` solves every case, up to κ = `1e8`.
- **`CaNNOLeS`** solves every case up to κ = `3e6`, then `wrong_solution` at κ = `1e7`. At κ = `1e8`: error in the solution 6.6e-03; 2–3 iterations where `ok`.
- **`Ipopt`** solves every case up to κ = `3e6`, then `wrong_solution` at κ = `1e7`. At κ = `1e8`: error in the solution 5.3e-03; 2–3 iterations where `ok`.
- **`JSOSolvers`** solves every case up to κ = `3e2`, then `timeout` at κ = `1e3`. At κ = `1e8`: error in the solution not recorded; 11–12 iterations where `ok`.
- **`LeastSquaresOptim`** solves every case up to κ = `3e3`, then `wrong_solution` at κ = `1e4`. At κ = `1e8`: error in the solution 8.2e-01; 8 iterations where `ok`.
- **`MadNLP`** solves every case up to κ = `1e6`, then `wrong_solution` at κ = `3e6`. At κ = `1e8`: error in the solution 1.2e-02; 2–3 iterations where `ok`.
- **`NonlinearSolve`** solves every case, up to κ = `1e8`. At κ = `1e8`: error in the solution 2.2e-08; 13–28 iterations where `ok`.
- **`Optim`** solves every case up to κ = `1e6`, then `wrong_solution` at κ = `3e6`. At κ = `1e8`: error in the solution 1.4e-02; 2–3 iterations where `ok`.
- **`SecondOrderOptimization`** solves every case up to κ = `1e6`, then `wrong_solution` at κ = `3e6`. At κ = `1e8`: error in the solution 5.3e-03; 2–3 iterations where `ok`.
