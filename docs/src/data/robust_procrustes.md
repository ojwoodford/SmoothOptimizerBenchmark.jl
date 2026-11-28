# Benchmark Results: Robust Procrustes on SO(d)

- **Category**: manifold
- **Scaling Metric**: Matrix Dimension d
- **Optimizer Target Model**: Manifolds
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T21:16:07
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=8, Julia threads=8, BLAS threads=8
- **Git Commit**: fb3e478
- **Dependency Commits**: BlockLinearSystems f7c3531, DampedLinearSolve 8dee976, NLLSModel a329cad, OptimizationVariableInterface cd7c159, SecondOrderOptimization 259dd69

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 3 | Manifolds | 351.2931034482759 | 1 | 16 | 1317.6875 | 1 | 32 |
| 3 | NLLSModel (ManifoldVar) | 691.0689655172414 | 25 | 976 | 6958.0 | 253 | 13952 |
| 3 | NLLSModel (Specialized) | 76.50501672240803 | 1 | 16 | 217.94505494505495 | 1 | 32 |
| 4 | Manifolds | 401.96078431372547 | 1 | 16 | 3680.5 | 1 | 32 |
| 4 | NLLSModel (ManifoldVar) | 1242.1875 | 41 | 1936 | 20750.0 | 781 | 60352 |
| 4 | NLLSModel (Specialized) | 97.5678391959799 | 1 | 16 | 560.1666666666666 | 1 | 32 |
| 5 | Manifolds | 665.2666666666667 | 1 | 16 | 8667.0 | 1 | 32 |
| 5 | NLLSModel (ManifoldVar) | 1818.1818181818182 | 61 | 2896 | 31084.0 | 1891 | 183152 |
| 5 | NLLSModel (Specialized) | 155.69924812030075 | 1 | 16 | 1893.909090909091 | 1 | 32 |
| 6 | Manifolds | 1602.5384615384614 | 1 | 16 | 17583.0 | 1 | 32 |
| 6 | NLLSModel (ManifoldVar) | 2578.125 | 85 | 4720 | 40209.0 | 3907 | 511760 |
| 6 | NLLSModel (Specialized) | 239.58333333333334 | 1 | 16 | 4941.6 | 1 | 32 |
| 8 | Manifolds | 2864.625 | 1 | 16 | 57417.0 | 1 | 32 |
| 8 | NLLSModel (ManifoldVar) | 2447.875 | 145 | 9232 | 116667.0 | 12313 | 2422688 |
| 8 | NLLSModel (Specialized) | 528.5 | 1 | 16 | 27916.0 | 1 | 32 |
| 10 | Manifolds | 6052.0 | 1 | 16 | 196125.0 | 1 | 32 |
| 10 | NLLSModel (ManifoldVar) | 2458.0 | 221 | 15856 | 405209.0 | 30086 | 9036752 |
| 10 | NLLSModel (Specialized) | 1131.9444444444443 | 1 | 16 | 118666.0 | 1 | 32 |
| 13 | Manifolds | 10458.0 | 1 | 16 | 873167.0 | 1 | 32 |
| 13 | NLLSModel (ManifoldVar) | 3083.0 | 365 | 29136 | 2.82625e6 | 85814 | 40757840 |
| 13 | NLLSModel (Specialized) | 3319.5 | 1 | 16 | 691250.0 | 1 | 32 |
| 16 | Manifolds | 20292.0 | 1 | 16 | 2.753042e6 | 1 | 32 |
| 16 | NLLSModel (ManifoldVar) | 4741.6 | 545 | 52240 | 8.986583e6 | 245753 | 129717920 |
| 16 | NLLSModel (Specialized) | 6479.25 | 1 | 16 | 3.289792e6 | 1 | 32 |
| 20 | Manifolds | 42500.0 | 1 | 16 | 1.3329375e7 | 1 | 32 |
| 20 | NLLSModel (ManifoldVar) | 14750.0 | 841 | 94096 | 7.9699042e7 | 599971 | 529841792 |
| 20 | NLLSModel (Specialized) | 14916.0 | 1 | 16 | 1.6893875e7 | 1 | 32 |
| 26 | Manifolds | 94792.0 | 1 | 16 | 5.3641042e7 | 1 | 32 |
| 26 | NLLSModel (ManifoldVar) | 17417.0 | 1405 | 190960 | 2.13436083e8 | 1827658 | 2578777376 |
| 26 | NLLSModel (Specialized) | 43208.0 | 1 | 16 | 8.1564666e7 | 1 | 32 |
| 32 | Manifolds | 116625.0 | 1 | 16 | 1.56546208e8 | 1 | 32 |
| 32 | NLLSModel (ManifoldVar) | 24333.0 | 2113 | 337936 | 6.86647584e8 | 4193905 | 7825661216 |
| 32 | NLLSModel (Specialized) | 92584.0 | 1 | 16 | 3.79213792e8 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 3 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 1.6e-5 |
| 4 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 1.200695625 |
| 5 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 1.904110959 |
| 6 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.616721333 |
| 8 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.565060417 |
| 10 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.599813625 |
| 13 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.664068959 |
| 16 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.546024375 |
| 20 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.757904917 |
| 26 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 2.14614325 |
| 32 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 2.924519125 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 3 | Manopt (LevenbergMarquardt) | 404291.5 | 4557 | 257840 | 9 | 9.9994e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 3 | SecondOrderOptimization | 5916.5 | 43 | 2912 | 9 | 9.9994e-07 | true | ok | NaN | NaN | grad\_tol |
| 4 | Manopt (LevenbergMarquardt) | 445562.5 | 4709 | 323392 | 5 | 9.9995e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 4 | SecondOrderOptimization | 7750.0 | 43 | 4272 | 5 | 9.9995e-07 | true | ok | NaN | NaN | grad\_tol |
| 5 | Manopt (LevenbergMarquardt) | 621666.5 | 7314 | 599744 | 8 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 5 | SecondOrderOptimization | 21104.0 | 65 | 8560 | 8 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 6 | Manopt (LevenbergMarquardt) | 748062.0 | 8176 | 856880 | 7 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 6 | SecondOrderOptimization | 77354.5 | 131 | 86752 | 7 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 8 | Manopt (LevenbergMarquardt) | 1.200708e6 | 10563 | 1666336 | 6 | 3.9998e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 8 | SecondOrderOptimization | 188417.0 | 138 | 305152 | 6 | 3.9998e-06 | true | ok | NaN | NaN | grad\_tol |
| 10 | Manopt (LevenbergMarquardt) | 2.757896e6 | 14625 | 3608128 | 6 | 5.9997e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 10 | SecondOrderOptimization | 2.6871665e6 | 138 | 931040 | 6 | 5.9997e-06 | true | ok | NaN | NaN | grad\_tol |
| 13 | Manopt (LevenbergMarquardt) | 8.292334e6 | 22183 | 9131536 | 6 | 8.9995e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 13 | SecondOrderOptimization | 2.7073335e6 | 138 | 3194256 | 6 | 8.9995e-06 | true | ok | NaN | NaN | rel\_dcost |
| 16 | Manopt (LevenbergMarquardt) | 1.8563709e7 | 31792 | 17833168 | 5 | 1.3999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 16 | SecondOrderOptimization | 1.11975979e8 | 193 | 8827680 | 5 | 1.3999e-05 | true | ok | NaN | NaN | grad\_tol |
| 20 | Manopt (LevenbergMarquardt) | 7.42395415e7 | 47409 | 46777968 | 5 | 2.0999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 20 | SecondOrderOptimization | 1.33258292e8 | 208 | 36819824 | 5 | 2.0999e-05 | true | ok | NaN | NaN | grad\_tol |
| 26 | Manopt (LevenbergMarquardt) | 3.43529125e8 | 79276 | 148127952 | 5 | 3.4998e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 26 | SecondOrderOptimization | 1.760002085e8 | 227 | 107119280 | 5 | 3.4998e-05 | true | ok | NaN | NaN | grad\_tol |
| 32 | Manopt (LevenbergMarquardt) | 9.213496665e8 | 117685 | 319028112 | 5 | 5.2997e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 32 | SecondOrderOptimization | 3.20220125e8 | 227 | 273190816 | 5 | 5.2997e-05 | true | ok | NaN | NaN | grad\_tol |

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
