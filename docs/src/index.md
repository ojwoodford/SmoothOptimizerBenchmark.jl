# SmoothOptimizerBenchmark.jl

**SmoothOptimizerBenchmark.jl** provides systematic, reproducible, multi-scale performance benchmarking across smooth second-order, nonlinear least-squares, and Riemannian manifold optimization packages in Julia:

- **`CaNNOLeS.jl`**: Constrained and nonlinear least-squares solver exploiting equality-constrained KKT structure.
- **`Ipopt.jl`**: Primal-dual interior-point nonlinear programming solver via `NLPModelsIpopt`.
- **`JSOSolvers.jl`**: The matrix-free trust-region solver `trunk` via `NLPModels`.
- **`LeastSquaresOptim.jl`**: Levenberg-Marquardt and Dogleg algorithms for nonlinear least squares.
- **`MadNLP.jl`**: Pure-Julia filter line-search interior-point solver via `NLPModels`.
- **`Manopt.jl`**: Riemannian Levenberg-Marquardt optimization on matrix manifolds (`Manifolds.jl`).
- **`NonlinearSolve.jl`**: SciML nonlinear least-squares solvers (`LevenbergMarquardt`, `TrustRegion` with dogleg steps).
- **`Optim.jl`**: Trust-Region Newton (`NewtonTrustRegion`), or Line-Search Newton (`Newton`) on a sparse Hessian.
- **`SecondOrderOptimization.jl`**: Levenberg-Marquardt and Dogleg trust-region algorithms with zero-allocation static, dense, and sparse linear system solvers.

What each package supports (variables, derivatives, robust kernels, constraints, steps, linear solvers), and how each model in the benchmark reaches each optimizer, is on the [Package Features](features.md) page. It explains why a package is absent from a problem's table.

---

## Speed Scores: the Headline Result

This table is the benchmark's headline result: it summarizes the whole benchmark in one place. For each problem that is
run at a range of sizes, it shows how many times slower each package is than the fastest package on that problem,
averaged over the sizes, both when run on a single thread and when run on several. The problem pages, their plots and
raw data give the detail behind each score. The table is generated from the data files, with the plots and pages, every time they are regenerated.

Each package's speed scores on each size-scaling problem, as *single-threaded / multi-threaded*, to two significant figures. A solver's speed score
is the geometric mean, over all sizes, of its time over the fastest `ok` time at that size, for the solvers `ok` at
every size. Values therefore indicate how many times slower that method is than the fastest, and a value of 1 means
fastest at every size. A hyphen marks a missing score: the package does not converge (`ok`) at every size, or it does not
run on the problem. On robust curve fitting, a package is scored on the fudged model, where it has one.
In bold and underlined, for each problem and each thread count: the lowest score and those within 10% of it. The conditioning
sweeps, whose size is fixed, have no score.

| Problem | CaNNOLeS | Ipopt | JSOSolvers | LeastSquaresOptim | MadNLP | Manopt | NonlinearSolve | Optim | SecondOrderOptimization |
|:---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| [Sparse Multi-dimensional Rosenbrock](problems/rosenbrock_sparse.md) | 1.2 / **1.1** | 10 / 25 | - | 1.4 / 1.4 | 3.5 / 3.3 | - | 3.5 / 3.2 | 1.4 / 1.4 | **1.0** / **1.1** |
| [Exponential Curve Fitting](problems/curve_fitting.md) | 39 / 83 | 220 / 730 | - | 2.3 / 4.8 | - | - | - | 2.4 / 5.2 | **1.0** / **1.0** |
| [Robust Exponential Curve Fitting](problems/curve_fitting_robust.md) | 74 / 150 | 330 / 750 | - | 2.0 / 4.0 | - | - | - | 2.2 / 4.4 | **1.0** / **1.0** |
| [Ill-Conditioned Polynomial Fitting](problems/polynomial_fitting.md) | - | - | - | **1.2** / **1.4** | - | - | - | - | **1.3** / 2.8 |
| [Dense Multi-dimensional Rosenbrock](problems/rosenbrock_dense.md) | 2.7 / 2.7 | 64 / 64 | - | 1.2 / 1.2 | 34 / 34 | - | 4.3 / 4.5 | 3.7 / 3.7 | **1.0** / **1.0** |
| [Multilateration](problems/multilateration.md) | 19 / 19 | 230 / 220 | 30 / 29 | 2.1 / 2.1 | 87 / 85 | - | - | 7.3 / 7.3 | **1.0** / **1.0** |
| [Dense Affine Alignment](problems/affine_alignment.md) | - | - | - | **1.2** / **1.1** | - | - | 2.8 / 2.3 | 3.7 / 4.4 | **1.2** / 2.5 |
| [Nonlinear 3D Pose Chain](problems/pose_chain.md) | 2.5 / 2.2 | 6.7 / 14 | 44 / 40 | 3.1 / 2.8 | 2.2 / 1.9 | - | 17 / 15 | 1.9 / 1.7 | **1.0** / **1.0** |
| [1D ODE Boundary Value Problem](problems/ode_bvp.md) | 2.3 / 2.1 | 7.8 / 11 | - | 37 / 36 | 3.0 / 3.0 | - | 5.8 / 5.7 | 1.5 / 1.4 | **1.0** / **1.0** |
| [Sparse Bundle Adjustment](problems/bundle_adjustment.md) | 7.3 / 7.4 | 4.7 / 4.0 | - | - | 5.6 / 3.1 | - | - | - | **1.0** / **1.1** |
| [Robust Procrustes on SO(d)](problems/robust_procrustes.md) | - | - | - | - | - | 6.6 / 6.4 | - | - | **1.0** / **1.2** |

---

## Benchmarking Methodology

### Two-Phase Decoupled Architecture
To separate modeling overhead from solver algorithm efficiency, every problem is benchmarked in two phases:

1. **Phase 1 — Model Evaluation Scaling**:
   Benchmarks pure **Cost Evaluation** ($f(x) = \frac{1}{2}\|r(x)\|_2^2$) and **Cost + Linear System Assembly** ($g = J^T r$ and $H = J^T J$ or exact Hessian) across the problem's model representations (`BundleAdjustmentModels`, `JuMP`, `Manifolds`, `NLLSModel` and the `Standalone` `LeastSquaresProblem`).
2. **Phase 2 — Optimizer Scaling**:
   Each optimizer runs on its package's native model, and on the problem's `Standalone` model if its package has none or the problem has none of them. A row's package is the part of its name before " (". The native models, in order of preference:

| Package | Native model (the first that the problem has) |
|:---|:---|
| CaNNOLeS | `BundleAdjustmentModels`, `JuMP (fudged)`, `JuMP` |
| Ipopt | `BundleAdjustmentModels`, `JuMP (fudged)`, `JuMP` |
| JSOSolvers | `BundleAdjustmentModels`, `JuMP (fudged)`, `JuMP` |
| LeastSquaresOptim | none: the Standalone model |
| MadNLP | `BundleAdjustmentModels`, `JuMP (fudged)`, `JuMP` |
| Manopt | `Manifolds` |
| NonlinearSolve | none: the Standalone model |
| Optim | none: the Standalone model |
| SecondOrderOptimization | `NLLSModel (Specialized)`, `NLLSModel (Static)`, `NLLSModel (Sparse)`, `NLLSModel` |

   So each row measures a package end to end on its own model, with the stopping criteria below, `maxiters = 500` and `maxtime = 30.0s`. Each problem page links, at its foot, to a page of how its rows were run: what the recommender returned at each case, and a table of the rows with the model each runs on, its stopping criteria and whether it follows the recommendation. Each package has one row per problem. SecondOrderOptimization's runs, at each size (or condition number), exactly what NLLSModel's `recommendoptimizer` returned for that case (iterator, linear solver, formulation, reduction, storage and precision), computed before the timing runs and pinned (`data/pinned_recommendations.toml`), so that every run times the same configurations. The other rows follow its iterator, running their package's matching method (a dogleg or other trust region, or Levenberg–Marquardt) or else its nearest, and its linear solve where their package offers it as an option on the model it is given (QR of the Jacobian, Cholesky, LDLᵀ), and otherwise run their defaults; the [Package Features](features.md) page has the mapping, and each problem's page of how its rows were run says which rows follow. The benchmark chooses no configuration itself, and the recommender's own time is reported beside the rows, not inside them.
   - **Stopping criteria.** Every optimizer is given the benchmark's gradient, step and relative cost-change tolerances (`gtol = 1.0e-8`, `xtol = 1.0e-8`, `ftol = 1.0e-8`) wherever it offers that criterion; where it does not, it runs with what it has. The definitions differ between packages (norms, absolute or relative):

| Package | Gradient (`gtol`) | Step (`xtol`) | Relative cost change (`ftol`) | Note |
|:---|:---|:---|:---|:---|
| CaNNOLeS | `atol = gtol`, `rtol = 0` | — | — | Its residual tolerances (`Fatol`, `Frtol`) at their defaults. |
| Ipopt | `tol`, `dual_inf_tol` | `tiny_step_tol` | — | Ipopt tests the cost change only inside its acceptable test, which is off (`acceptable_iter = 0`): with it on, on the ODE BVP Ipopt stopped after 2 iterations and handed back a point other than the one whose objective it reported; the tiny-step stop counts as converged. |
| JSOSolvers | `atol = gtol`, `rtol = 0` | — | — |  |
| LeastSquaresOptim | `g_tol` | `x_tol` | `f_tol` |  |
| MadNLP | `tol` (KKT residual) | — | — |  |
| Manopt | `StopWhenGradientNormLess` | `StopWhenChangeLess` | — | Manopt 1.0.1's cost-change criteria are absolute below a cost of 1 (`StopWhenCostChangeLess`, `StopWhenRelativeAPosterioriCostChangeLessOrEqual`), so neither is given. |
| NonlinearSolve | — | — | — | None of the three: its default termination mode tests the residual norm, and stalls of the residual and of the step against that same tolerance, so it runs on its own defaults. |
| Optim | `g_abstol` | `x_abstol` | `f_reltol` |  |
| SecondOrderOptimization | `gtol` | `dstep` | `reldcost` |  |

   - A row that ends `timeout` at one size is not run at the larger sizes of that table: it is recorded `timeout` there, "timed out at size N". There are no size limits otherwise.
   - Every concrete `(optimizer, model-type)` specialization is pre-warmed prior to timing so LLVM JIT compilation is excluded.
   - Every row's final cost is evaluated by the harness at the point the solver returned, not taken from the solver. A row's status is decided by the harness too: `ok` when the solver reports convergence **and** the final cost is at most ``\max(c_{\text{ref}}(1 + 10^{-4}),\ 10^{-8} c_0)``, with ``c_0`` the row's start cost and ``c_{\text{ref}}`` the problem's known minimum at that size (0 for affine alignment, both Rosenbrocks, the ODE BVP, bundle adjustment and the two conditioning sweeps; the extended-precision minimum for the polynomial fit), or else the lowest final cost of any row at that size in the same table; and, where the problem states its solution (the two conditioning sweeps), when the relative error in the solution ``\lVert \mathbf{x} - \mathbf{x}^* \rVert / \lVert \mathbf{x}^* \rVert`` is at most ``10^{-4}``. A row that passes the cost test with a larger error is `wrong_solution`: the cost cannot tell its point from the solution. A row whose solver claims convergence but fails the cost test is `local_minimum` if the cost reduction the Gauss–Newton model predicts from its point is below ``10^{-8}`` × its cost (a minimum of the Gauss–Newton model: a saddle of the true cost would pass), and `above_reference` otherwise. Rows that stop on the iteration or time limit or stall are `not_converged` or `timeout` (the message says when the cost test passes anyway).
   - Only `ok` rows are plotted (`converged = true` in the raw data tables); every other status is omitted (`NaN`) from the runtime plots, `local_minimum` included, since its time is the time to a different optimum. The conditioning sweeps' solution-error and iteration plots draw `wrong_solution` rows as well, since their error is what those plots show. The conditioning sweeps have no model-evaluation or runtime plots: their size is fixed, so those would show flat lines and times that follow the iteration counts; their pages show the error in the solution and the iterations instead, and their times are in the data tables.
   - Results stream line-by-line directly to Markdown tables in `docs/src/data/` as each model and optimizer measurement completes.

### Derivatives
Each problem has one derivative mode, which its NLLSModel and Standalone models follow, and which its page states. A problem is **automatic** when every cost depends on at most 8 scalar inputs at every size: each cost's Jacobian is then computed by NLLSModel's forward-mode automatic differentiation. Otherwise it is **analytic**, and each cost has a hand-written Jacobian. Either way the `Standalone` model fills its residuals and Jacobian by calling the same per-cost functions in a plain single-threaded loop, so their rows differ by how the linear system is assembled and how it is solved, not by how a cost is differentiated; bundle adjustment, whose two models are separate formulations, is exempt (**mixed**). A package's native model differentiates itself, as part of the package under test: JuMP its own expressions, exactly and with exact second derivatives, on every problem, the analytic ones included; `BundleAdjustmentModels` its own Jacobian; the `Manifolds` model its hand-written blocks.

### Multi-Threaded and Single-Threaded Tables
Every problem but the two conditioning sweeps is run twice. The **multi-threaded** table runs Julia, NLLSModel and BLAS on the thread counts in its data
file's header, BLAS at its own default; the **single-threaded** table runs Julia, NLLSModel and BLAS on one thread
(Julia started with `-t 1`, and `set_benchmark_threads!(numthreads = 1, blas_threads = 1)`), so no package can thread,
and is stored separately, in `docs/src/data/single_threaded/`. Each problem's table is run in its own Julia process.
Each problem page shows both. The conditioning sweeps are run multi-threaded only: their pages show the error in the
solution and the iterations, which do not depend on the thread count.

---

## Benchmark Problem Suite

| Problem | Category | Scaling Metric | Sizes Tested | Models | Baseline Model | Derivatives | Tested Solver Packages |
|:---|:---|:---|:---|:---|:---|:---|:---|
| [Sparse Multi-dimensional Rosenbrock](problems/rosenbrock_sparse.md) | `large_sparse` | Variables n | 11 sizes (100 … 75000) | `JuMP`, `NLLSModel`, `Standalone (Sparse)` | `Standalone (Sparse)` | autodiff | CaNNOLeS, Ipopt, JSOSolvers, LeastSquaresOptim, MadNLP, NonlinearSolve, Optim, SecondOrderOptimization |
| [Exponential Curve Fitting](problems/curve_fitting.md) | `medium_dense` | Data Points m | 11 sizes (64 … 65536) | `JuMP`, `NLLSModel (Static)`, `Standalone` | `Standalone` | autodiff | CaNNOLeS, Ipopt, JSOSolvers, LeastSquaresOptim, MadNLP, NonlinearSolve, Optim, SecondOrderOptimization |
| [Robust Exponential Curve Fitting](problems/curve_fitting_robust.md) | `medium_dense` | Data Points m | 11 sizes (64 … 65536) | `JuMP (fudged)`, `NLLSModel (Static)`, `Standalone (fudged)` | `Standalone (fudged)` | autodiff | CaNNOLeS, Ipopt, JSOSolvers, LeastSquaresOptim, MadNLP, NonlinearSolve, Optim, SecondOrderOptimization |
| [Ill-Conditioned Polynomial Fitting](problems/polynomial_fitting.md) | `medium_dense` | Coefficients n | 10 sizes (4 … 64) | `JuMP`, `NLLSModel`, `Standalone` | `Standalone` | analytic | CaNNOLeS, Ipopt, JSOSolvers, LeastSquaresOptim, MadNLP, NonlinearSolve, Optim, SecondOrderOptimization |
| [Dense Conditioning Sweep](problems/conditioning_dense.md) | `medium_dense` | Condition Number κ | 13 sizes (1.0 … 1.0e12) | `JuMP`, `NLLSModel`, `Standalone` | `Standalone` | analytic | CaNNOLeS, Ipopt, JSOSolvers, LeastSquaresOptim, MadNLP, NonlinearSolve, Optim, SecondOrderOptimization |
| [Sparse Conditioning Sweep](problems/conditioning_sparse.md) | `large_sparse` | Condition Number κ | 15 sizes (10.0 … 1.0e8) | `JuMP`, `NLLSModel (Sparse)`, `Standalone (Sparse)` | `Standalone (Sparse)` | autodiff | CaNNOLeS, Ipopt, JSOSolvers, LeastSquaresOptim, MadNLP, NonlinearSolve, Optim, SecondOrderOptimization |
| [Dense Multi-dimensional Rosenbrock](problems/rosenbrock_dense.md) | `small_dense` | Dimension n | 12 sizes (2 … 32) | `JuMP`, `NLLSModel`, `Standalone` | `Standalone` | autodiff | CaNNOLeS, Ipopt, JSOSolvers, LeastSquaresOptim, MadNLP, NonlinearSolve, Optim, SecondOrderOptimization |
| [Multilateration](problems/multilateration.md) | `small_dense` | Dimension d | 11 sizes (2 … 16) | `JuMP`, `NLLSModel (Static)`, `Standalone` | `Standalone` | analytic | CaNNOLeS, Ipopt, JSOSolvers, LeastSquaresOptim, MadNLP, NonlinearSolve, Optim, SecondOrderOptimization |
| [Dense Affine Alignment](problems/affine_alignment.md) | `small_dense` | Dimension n | 12 sizes (1 … 32) | `JuMP`, `NLLSModel`, `Standalone` | `Standalone` | analytic | CaNNOLeS, Ipopt, JSOSolvers, LeastSquaresOptim, MadNLP, NonlinearSolve, Optim, SecondOrderOptimization |
| [Nonlinear 3D Pose Chain](problems/pose_chain.md) | `large_sparse` | Poses N | 11 sizes (50 … 10000) | `JuMP`, `NLLSModel (Sparse)`, `Standalone (Sparse)` | `Standalone (Sparse)` | autodiff | CaNNOLeS, Ipopt, JSOSolvers, LeastSquaresOptim, MadNLP, NonlinearSolve, Optim, SecondOrderOptimization |
| [1D ODE Boundary Value Problem](problems/ode_bvp.md) | `large_sparse` | Grid Points N | 11 sizes (32 … 32768) | `JuMP`, `NLLSModel (Sparse)`, `Standalone (Sparse)` | `Standalone (Sparse)` | autodiff | CaNNOLeS, Ipopt, JSOSolvers, LeastSquaresOptim, MadNLP, NonlinearSolve, Optim, SecondOrderOptimization |
| [Sparse Bundle Adjustment](problems/bundle_adjustment.md) | `large_sparse` | Cameras Ncam | 12 sizes (4 … 256) | `BundleAdjustmentModels`, `NLLSModel` | `BundleAdjustmentModels` | mixed | CaNNOLeS, Ipopt, JSOSolvers, MadNLP, SecondOrderOptimization |
| [Robust Procrustes on SO(d)](problems/robust_procrustes.md) | `manifold` | Matrix Dimension d | 11 sizes (3 … 32) | `Manifolds`, `NLLSModel (ManifoldVar)`, `NLLSModel (Specialized)` | `Manifolds` | analytic | Manopt, SecondOrderOptimization |

### What each problem holds fixed

Each problem shows how performance changes with one thing, its size (or, for the two conditioning sweeps, the condition number at one size), with its other traits held fixed, conditioning among them; cond(J) is the Jacobian's condition number at the solution, at three of its sizes, as measured on 2026-11-20 (bundle adjustment without its 7 gauge directions, robust Procrustes with the kernel's weights).

| Problem | What is swept | What stays fixed | cond(J) at the sizes checked |
|:---|:---|:---|:---|
| Sparse Multi-dimensional Rosenbrock | variables ``n`` | each unknown coupled to its neighbour; the start, 0.5 | 3.16, 3.16, 3.16 (``n`` = 100, 500, 1000) |
| Exponential Curve Fitting | data points ``m`` | 3 unknowns; the model and the noise | 10.5, 10.8, 10.8 (``m`` = 64, 1024, 65536) |
| Robust Exponential Curve Fitting | data points ``m`` | 3 unknowns; 30 % outliers; the Huber kernel | 10.6, 10.9, 10.8 (``m`` = 64, 1024, 65536) |
| Ill-Conditioned Polynomial Fitting | coefficients ``n`` | ``4 \times 10^9`` at the start and within a factor 1.22 everywhere, by a Chebyshev basis stretched at each ``n``; 8 points per coefficient; the mild response ``\psi`` | ``4.0 \times 10^9`` at the start and 3.97 to ``3.99 \times 10^9`` at the solution, at all ten sizes (measured 2026-11-29) |
| Dense Conditioning Sweep | condition number ``\kappa``, 1 to ``10^{12}`` | 100 unknowns, 400 residuals; the nonlinearity; the solution | ``\kappa`` (1.04 at ``\kappa = 1``) |
| Sparse Conditioning Sweep | condition number ``\kappa``, 10 to ``10^8`` | 32768 unknowns, tridiagonal; the nonlinearity; the solution | ``\kappa/1.18`` to ``\kappa/1.14`` |
| Dense Multi-dimensional Rosenbrock | dimension ``n`` | every pair coupled; the start, 0.5 | 2.12, 3.82, 4.86 (``n`` = 2, 8, 32) |
| Multilateration | dimension ``d`` | ``4d`` anchors at distance 4; the noise | 1.17, 1.75, 2.58 (``d`` = 2, 7, 16) |
| Dense Affine Alignment | dimension ``n`` | sources at ``\pm\sqrt{n}`` on each axis, targets on a sphere of radius ``3\sqrt{n}``; the start's distance from the solution | 2.08, 3.20, 7.42 (``n`` = 2, 8, 32): grows about as ``\sqrt{n}`` |
| Nonlinear 3D Pose Chain | poses ``N`` | links, a loop closure every 10 poses, the self-term | 17.0, 21.4, 22.2 (``N`` = 50, 200, 400) |
| 1D ODE Boundary Value Problem | grid points ``N`` | the spacing, 0.1; the reaction term | 112, 156, 157 (``N`` = 32, 256, 2048) |
| Sparse Bundle Adjustment | cameras ``N_{cam}`` | a ring of cameras around a ball of points; focal length 1; each point seen by half the cameras | 856, 398, 275 (``N_{cam}`` = 4, 16, 32) |
| Robust Procrustes on SO(d) | dimension ``d`` | random unit points, spread in every direction; one outlier in about ten | 1.43, 1.99, 1.72 (``d`` = 3, 8, 20) |

