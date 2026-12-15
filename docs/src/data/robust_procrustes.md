# Benchmark Results: Robust Procrustes on SO(d)

- **Category**: manifold
- **Scaling Metric**: Matrix Dimension d
- **Optimizer Target Model**: Manifolds
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T23:00:17
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=8, Julia threads=8, BLAS threads=8
- **Git Commit**: 47f0ed1
- **Dependency Commits**: BlockLinearSystems v0.3.9, DampedLinearSolve v0.2.1, NLLSModel v0.3.1, OptimizationVariableInterface v0.3.0, SecondOrderOptimization v0.3.1

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 3 | Manifolds | 319.44444444444446 | 1 | 16 | 1220.5882352941176 | 1 | 32 |
| 3 | NLLSModel (ManifoldVar) | 706.9666666666667 | 25 | 976 | 5135.25 | 253 | 13952 |
| 3 | NLLSModel (Specialized) | 87.04237288135593 | 1 | 16 | 233.71264367816093 | 1 | 32 |
| 4 | Manifolds | 398.4727272727273 | 1 | 16 | 3701.3333333333335 | 1 | 32 |
| 4 | NLLSModel (ManifoldVar) | 1033.7619047619048 | 41 | 1936 | 18042.0 | 781 | 60352 |
| 4 | NLLSModel (Specialized) | 109.15217391304348 | 1 | 16 | 565.9722222222222 | 1 | 32 |
| 5 | Manifolds | 655.3636363636364 | 1 | 16 | 8208.0 | 1 | 32 |
| 5 | NLLSModel (ManifoldVar) | 1711.8333333333333 | 61 | 2896 | 26959.0 | 1891 | 183152 |
| 5 | NLLSModel (Specialized) | 167.3228346456693 | 1 | 16 | 1905.2727272727273 | 1 | 32 |
| 6 | Manifolds | 1615.3846153846155 | 1 | 16 | 17292.0 | 1 | 32 |
| 6 | NLLSModel (ManifoldVar) | 2541.625 | 85 | 4720 | 37125.0 | 3907 | 511760 |
| 6 | NLLSModel (Specialized) | 259.9 | 1 | 16 | 4833.2 | 1 | 32 |
| 8 | Manifolds | 2708.375 | 1 | 16 | 57750.0 | 1 | 32 |
| 8 | NLLSModel (ManifoldVar) | 2296.222222222222 | 145 | 9232 | 111083.0 | 12313 | 2422688 |
| 8 | NLLSModel (Specialized) | 543.8684210526316 | 1 | 16 | 14875.0 | 1 | 32 |
| 10 | Manifolds | 5906.25 | 1 | 16 | 192792.0 | 1 | 32 |
| 10 | NLLSModel (ManifoldVar) | 2609.375 | 221 | 15856 | 443500.0 | 30086 | 9036752 |
| 10 | NLLSModel (Specialized) | 1134.2777777777778 | 1 | 16 | 61125.0 | 1 | 32 |
| 13 | Manifolds | 10292.0 | 1 | 16 | 842291.0 | 1 | 32 |
| 13 | NLLSModel (ManifoldVar) | 3226.285714285714 | 365 | 29136 | 2.308084e6 | 85814 | 40757840 |
| 13 | NLLSModel (Specialized) | 3267.8571428571427 | 1 | 16 | 616625.0 | 1 | 32 |
| 16 | Manifolds | 19958.0 | 1 | 16 | 2.699042e6 | 1 | 32 |
| 16 | NLLSModel (ManifoldVar) | 4875.0 | 545 | 52240 | 1.6507916e7 | 245753 | 129717920 |
| 16 | NLLSModel (Specialized) | 6510.25 | 1 | 16 | 1.379875e6 | 1 | 32 |
| 20 | Manifolds | 41375.0 | 1 | 16 | 1.1558625e7 | 1 | 32 |
| 20 | NLLSModel (ManifoldVar) | 14084.0 | 841 | 94096 | 4.4748708e7 | 599971 | 529841792 |
| 20 | NLLSModel (Specialized) | 15584.0 | 1 | 16 | 7.279167e6 | 1 | 32 |
| 26 | Manifolds | 92000.0 | 1 | 16 | 5.2131208e7 | 1 | 32 |
| 26 | NLLSModel (ManifoldVar) | 17209.0 | 1405 | 190960 | 1.53727542e8 | 1827658 | 2578777376 |
| 26 | NLLSModel (Specialized) | 40625.0 | 1 | 16 | 4.32875e7 | 1 | 32 |
| 32 | Manifolds | 115333.0 | 1 | 16 | 1.4985275e8 | 1 | 32 |
| 32 | NLLSModel (ManifoldVar) | 23834.0 | 2113 | 337936 | 4.09457833e8 | 4193905 | 7825661216 |
| 32 | NLLSModel (Specialized) | 90916.0 | 1 | 16 | 1.74056834e8 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommendations are pinned: computed before this run (`data/pinned_recommendations.toml`), not asked again. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 3 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 4.9625e-5 |
| 4 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 2.646615542 |
| 5 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 4.442454584 |
| 6 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 2.27756475 |
| 8 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 2.025189209 |
| 10 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 2.055483375 |
| 13 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 2.079474209 |
| 16 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 2.266086958 |
| 20 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 2.247721334 |
| 26 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 2.487385042 |
| 32 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 2.722112834 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 3 | Manopt | 339208.5 | 4312 | 240080 | 9 | 9.9994e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 3 | SecondOrderOptimization | 3395.5 | 16 | 1216 | 9 | 9.9994e-07 | true | ok | NaN | NaN | grad\_tol |
| 4 | Manopt | 380437.5 | 4464 | 305632 | 5 | 9.9995e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 4 | SecondOrderOptimization | 5500.0 | 16 | 1792 | 5 | 9.9995e-07 | true | ok | NaN | NaN | grad\_tol |
| 5 | Manopt | 549500.0 | 7069 | 581984 | 8 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 5 | SecondOrderOptimization | 18854.5 | 42 | 5344 | 8 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 6 | Manopt | 698625.0 | 7931 | 839120 | 7 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 6 | SecondOrderOptimization | 76749.5 | 115 | 82960 | 7 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 8 | Manopt | 1.055375e6 | 10318 | 1648576 | 6 | 3.9998e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 8 | SecondOrderOptimization | 173000.0 | 122 | 299888 | 6 | 3.9998e-06 | true | ok | NaN | NaN | grad\_tol |
| 10 | Manopt | 2.358521e6 | 14380 | 3590368 | 6 | 5.9997e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 10 | SecondOrderOptimization | 564020.5 | 122 | 924112 | 6 | 5.9997e-06 | true | ok | NaN | NaN | grad\_tol |
| 13 | Manopt | 7.6401875e6 | 21938 | 9113776 | 6 | 8.9995e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 13 | SecondOrderOptimization | 2.301792e6 | 122 | 3184016 | 6 | 8.9995e-06 | true | ok | NaN | NaN | rel\_dcost |
| 16 | Manopt | 1.8160771e7 | 31547 | 17815408 | 5 | 1.3999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 16 | SecondOrderOptimization | 8.9190875e7 | 177 | 8813008 | 5 | 1.3999e-05 | true | ok | NaN | NaN | grad\_tol |
| 20 | Manopt | 8.392625e7 | 47164 | 46760208 | 5 | 2.0999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 20 | SecondOrderOptimization | 1.474843535e8 | 192 | 30228256 | 5 | 2.0999e-05 | true | ok | NaN | NaN | grad\_tol |
| 26 | Manopt | 3.34188166e8 | 79031 | 148110192 | 5 | 3.4998e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 26 | SecondOrderOptimization | 2.56511834e8 | 211 | 107084384 | 5 | 3.4998e-05 | true | ok | NaN | NaN | grad\_tol |
| 32 | Manopt | 1.39923475e9 | 117440 | 319010352 | 5 | 5.2997e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 32 | SecondOrderOptimization | 3.660396455e8 | 211 | 273139280 | 5 | 5.2997e-05 | true | ok | NaN | NaN | grad\_tol |

---

## Recommendation Followed

What each row other than SecondOrderOptimization's ran of the case's recommendation: its package's method for the recommended iterator where it has one, else its nearest, and the package's option for the recommended linear solve where it offers one, else its default.

| Size | Row | Iterator | Linear Solve |
|:---|:---|:---|:---|
| 3 | Manopt | no: runs LevenbergMarquardt: Manopt has no dogleg method for least squares | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 4 | Manopt | no: runs LevenbergMarquardt: Manopt has no dogleg method for least squares | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 5 | Manopt | no: runs LevenbergMarquardt: Manopt has no dogleg method for least squares | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 6 | Manopt | no: runs LevenbergMarquardt: Manopt has no dogleg method for least squares | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 8 | Manopt | no: runs LevenbergMarquardt: Manopt has no dogleg method for least squares | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 10 | Manopt | no: runs LevenbergMarquardt: Manopt has no dogleg method for least squares | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 13 | Manopt | no: runs LevenbergMarquardt: Manopt has no dogleg method for least squares | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 16 | Manopt | no: runs LevenbergMarquardt: Manopt has no dogleg method for least squares | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 20 | Manopt | no: runs LevenbergMarquardt: Manopt has no dogleg method for least squares | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 26 | Manopt | no: runs LevenbergMarquardt: Manopt has no dogleg method for least squares | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
| 32 | Manopt | no: runs LevenbergMarquardt: Manopt has no dogleg method for least squares | no: no counterpart: the row's subsolver is already a direct normal-equations solve |
