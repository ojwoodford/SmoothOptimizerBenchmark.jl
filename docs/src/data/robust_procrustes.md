# Benchmark Results: Robust Procrustes on SO(d)

- **Category**: manifold
- **Scaling Metric**: Matrix Dimension d
- **Optimizer Target Model**: Manifolds
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-29T10:13:03
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=8, Julia threads=8, BLAS threads=8
- **Git Commit**: db0b839
- **Dependency Commits**: BlockLinearSystems f7c3531, DampedLinearSolve 8dee976, NLLSModel 168e89b, OptimizationVariableInterface cd7c159, SecondOrderOptimization 259dd69

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 3 | Manifolds | 346.0508474576271 | 1 | 16 | 1257.8125 | 1 | 32 |
| 3 | NLLSModel (ManifoldVar) | 688.8666666666667 | 25 | 976 | 6416.0 | 253 | 13952 |
| 3 | NLLSModel (Specialized) | 72.88294314381271 | 1 | 16 | 235.5108695652174 | 1 | 32 |
| 4 | Manifolds | 395.03846153846155 | 1 | 16 | 3687.5 | 1 | 32 |
| 4 | NLLSModel (ManifoldVar) | 1235.142857142857 | 41 | 1936 | 20333.0 | 781 | 60352 |
| 4 | NLLSModel (Specialized) | 95.73170731707317 | 1 | 16 | 552.6315789473684 | 1 | 32 |
| 5 | Manifolds | 652.34375 | 1 | 16 | 8208.0 | 1 | 32 |
| 5 | NLLSModel (ManifoldVar) | 1799.2727272727273 | 61 | 2896 | 28875.0 | 1891 | 183152 |
| 5 | NLLSModel (Specialized) | 153.07971014492753 | 1 | 16 | 2007.5454545454545 | 1 | 32 |
| 6 | Manifolds | 1570.5384615384614 | 1 | 16 | 17375.0 | 1 | 32 |
| 6 | NLLSModel (ManifoldVar) | 2472.222222222222 | 85 | 4720 | 39667.0 | 3907 | 511760 |
| 6 | NLLSModel (Specialized) | 241.15 | 1 | 16 | 4791.8 | 1 | 32 |
| 8 | Manifolds | 2739.625 | 1 | 16 | 56584.0 | 1 | 32 |
| 8 | NLLSModel (ManifoldVar) | 2666.6666666666665 | 145 | 9232 | 121416.0 | 12313 | 2422688 |
| 8 | NLLSModel (Specialized) | 525.0 | 1 | 16 | 14917.0 | 1 | 32 |
| 10 | Manifolds | 5958.25 | 1 | 16 | 193208.0 | 1 | 32 |
| 10 | NLLSModel (ManifoldVar) | 3005.25 | 221 | 15856 | 672042.0 | 30086 | 9036752 |
| 10 | NLLSModel (Specialized) | 1138.888888888889 | 1 | 16 | 62083.0 | 1 | 32 |
| 13 | Manifolds | 10292.0 | 1 | 16 | 848750.0 | 1 | 32 |
| 13 | NLLSModel (ManifoldVar) | 3190.5714285714284 | 365 | 29136 | 2.877209e6 | 85814 | 40757840 |
| 13 | NLLSModel (Specialized) | 3267.8571428571427 | 1 | 16 | 614500.0 | 1 | 32 |
| 16 | Manifolds | 19833.0 | 1 | 16 | 2.747625e6 | 1 | 32 |
| 16 | NLLSModel (ManifoldVar) | 4916.6 | 545 | 52240 | 1.0915541e7 | 245753 | 129717920 |
| 16 | NLLSModel (Specialized) | 6437.5 | 1 | 16 | 1.384125e6 | 1 | 32 |
| 20 | Manifolds | 41750.0 | 1 | 16 | 1.1641e7 | 1 | 32 |
| 20 | NLLSModel (ManifoldVar) | 9375.0 | 841 | 94096 | 6.701225e7 | 599971 | 529841792 |
| 20 | NLLSModel (Specialized) | 14750.0 | 1 | 16 | 7.295375e6 | 1 | 32 |
| 26 | Manifolds | 94625.0 | 1 | 16 | 5.4860125e7 | 1 | 32 |
| 26 | NLLSModel (ManifoldVar) | 16917.0 | 1405 | 190960 | 1.64872958e8 | 1827658 | 2578777376 |
| 26 | NLLSModel (Specialized) | 40792.0 | 1 | 16 | 4.3315459e7 | 1 | 32 |
| 32 | Manifolds | 112500.0 | 1 | 16 | 1.51338125e8 | 1 | 32 |
| 32 | NLLSModel (ManifoldVar) | 24250.0 | 2113 | 337936 | 4.62845375e8 | 4193905 | 7825661216 |
| 32 | NLLSModel (Specialized) | 90417.0 | 1 | 16 | 1.74304083e8 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 3 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 5.2709e-5 |
| 4 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 1.885717667 |
| 5 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 4.186401875 |
| 6 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.477876958 |
| 8 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.472737292 |
| 10 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.460629084 |
| 13 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.501790666 |
| 16 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.590914875 |
| 20 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.757850459 |
| 26 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 2.122717292 |
| 32 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 2.650343667 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 3 | Manopt (LevenbergMarquardt) | 401375.0 | 4557 | 257840 | 9 | 9.9994e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 3 | SecondOrderOptimization | 5791.5 | 43 | 2912 | 9 | 9.9994e-07 | true | ok | NaN | NaN | grad\_tol |
| 4 | Manopt (LevenbergMarquardt) | 449250.0 | 4709 | 323392 | 5 | 9.9995e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 4 | SecondOrderOptimization | 7625.0 | 43 | 4272 | 5 | 9.9995e-07 | true | ok | NaN | NaN | grad\_tol |
| 5 | Manopt (LevenbergMarquardt) | 604000.0 | 7314 | 599744 | 8 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 5 | SecondOrderOptimization | 21521.0 | 65 | 8560 | 8 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 6 | Manopt (LevenbergMarquardt) | 750395.5 | 8176 | 856880 | 7 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 6 | SecondOrderOptimization | 75937.5 | 131 | 86752 | 7 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 8 | Manopt (LevenbergMarquardt) | 1.247937e6 | 10563 | 1666336 | 6 | 3.9998e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 8 | SecondOrderOptimization | 181770.5 | 138 | 305152 | 6 | 3.9998e-06 | true | ok | NaN | NaN | grad\_tol |
| 10 | Manopt (LevenbergMarquardt) | 2.437833e6 | 14625 | 3608128 | 6 | 5.9997e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 10 | SecondOrderOptimization | 575604.5 | 138 | 931040 | 6 | 5.9997e-06 | true | ok | NaN | NaN | grad\_tol |
| 13 | Manopt (LevenbergMarquardt) | 7.739792e6 | 22183 | 9131536 | 6 | 8.9995e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 13 | SecondOrderOptimization | 2.430604e6 | 138 | 3194256 | 6 | 8.9995e-06 | true | ok | NaN | NaN | rel\_dcost |
| 16 | Manopt (LevenbergMarquardt) | 1.8598979e7 | 31792 | 17833168 | 5 | 1.3999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 16 | SecondOrderOptimization | 1.108673335e8 | 193 | 8827680 | 5 | 1.3999e-05 | true | ok | NaN | NaN | grad\_tol |
| 20 | Manopt (LevenbergMarquardt) | 8.61319585e7 | 47409 | 46777968 | 5 | 2.0999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 20 | SecondOrderOptimization | 1.272076875e8 | 208 | 30626672 | 5 | 2.0999e-05 | true | ok | NaN | NaN | grad\_tol |
| 26 | Manopt (LevenbergMarquardt) | 6.578757705e8 | 79276 | 148127952 | 5 | 3.4998e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 26 | SecondOrderOptimization | 1.83319458e8 | 227 | 97305264 | 5 | 3.4998e-05 | true | ok | NaN | NaN | grad\_tol |
| 32 | Manopt (LevenbergMarquardt) | 1.034908333e9 | 117685 | 319028112 | 5 | 5.2997e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 32 | SecondOrderOptimization | 2.99660791e8 | 227 | 273190816 | 5 | 5.2997e-05 | true | ok | NaN | NaN | grad\_tol |

---

## Linear Solve Followed

What each row other than SecondOrderOptimization's ran of the case's recommended linear solve: the package's option where it offers one, else its default.

| Size | Row | Linear Solve |
|:---|:---|:---|
| 3 | Manopt (LevenbergMarquardt) | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 4 | Manopt (LevenbergMarquardt) | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 5 | Manopt (LevenbergMarquardt) | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 6 | Manopt (LevenbergMarquardt) | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 8 | Manopt (LevenbergMarquardt) | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 10 | Manopt (LevenbergMarquardt) | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 13 | Manopt (LevenbergMarquardt) | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 16 | Manopt (LevenbergMarquardt) | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 20 | Manopt (LevenbergMarquardt) | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 26 | Manopt (LevenbergMarquardt) | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 32 | Manopt (LevenbergMarquardt) | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
