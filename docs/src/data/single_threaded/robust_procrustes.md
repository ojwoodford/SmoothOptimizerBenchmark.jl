# Benchmark Results: Robust Procrustes on SO(d)

- **Category**: manifold
- **Scaling Metric**: Matrix Dimension d
- **Optimizer Target Model**: Manifolds
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T18:46:42
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=1, Julia threads=1, BLAS threads=1
- **Git Commit**: b267f1d-dirty
- **Dependency Commits**: BlockLinearSystems v0.3.9, DampedLinearSolve v0.2.1, NLLSModel v0.3.1, OptimizationVariableInterface v0.3.0, SecondOrderOptimization v0.3.1

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 3 | Manifolds | 319.672131147541 | 1 | 16 | 978.1428571428571 | 1 | 32 |
| 3 | NLLSModel (ManifoldVar) | 623.6875 | 25 | 976 | 5031.25 | 253 | 13952 |
| 3 | NLLSModel (Specialized) | 70.22027972027972 | 1 | 16 | 204.96969696969697 | 1 | 32 |
| 4 | Manifolds | 365.32142857142856 | 1 | 16 | 3458.3333333333335 | 1 | 32 |
| 4 | NLLSModel (ManifoldVar) | 970.2380952380952 | 41 | 1936 | 17833.0 | 781 | 60352 |
| 4 | NLLSModel (Specialized) | 94.71296296296296 | 1 | 16 | 584.421052631579 | 1 | 32 |
| 5 | Manifolds | 617.1875 | 1 | 16 | 7875.0 | 1 | 32 |
| 5 | NLLSModel (ManifoldVar) | 1642.3333333333333 | 61 | 2896 | 46709.0 | 1891 | 183152 |
| 5 | NLLSModel (Specialized) | 150.73529411764707 | 1 | 16 | 1875.0 | 1 | 32 |
| 6 | Manifolds | 1564.076923076923 | 1 | 16 | 16792.0 | 1 | 32 |
| 6 | NLLSModel (ManifoldVar) | 2430.5555555555557 | 85 | 4720 | 107334.0 | 3907 | 511760 |
| 6 | NLLSModel (Specialized) | 239.10227272727272 | 1 | 16 | 4800.0 | 1 | 32 |
| 8 | Manifolds | 2692.625 | 1 | 16 | 55750.0 | 1 | 32 |
| 8 | NLLSModel (ManifoldVar) | 4000.0 | 145 | 9232 | 357041.0 | 12313 | 2422688 |
| 8 | NLLSModel (Specialized) | 522.4358974358975 | 1 | 16 | 14875.0 | 1 | 32 |
| 10 | Manifolds | 5958.25 | 1 | 16 | 188041.0 | 1 | 32 |
| 10 | NLLSModel (ManifoldVar) | 8042.0 | 221 | 15856 | 1.255083e6 | 30086 | 9036752 |
| 10 | NLLSModel (Specialized) | 1120.6315789473683 | 1 | 16 | 61250.0 | 1 | 32 |
| 13 | Manifolds | 10208.0 | 1 | 16 | 850583.0 | 1 | 32 |
| 13 | NLLSModel (ManifoldVar) | 15417.0 | 365 | 29136 | 7.060375e6 | 85814 | 40757840 |
| 13 | NLLSModel (Specialized) | 3256.8333333333335 | 1 | 16 | 618041.0 | 1 | 32 |
| 16 | Manifolds | 20416.0 | 1 | 16 | 2.697959e6 | 1 | 32 |
| 16 | NLLSModel (ManifoldVar) | 26833.0 | 545 | 52240 | 1.892e7 | 245753 | 129717920 |
| 16 | NLLSModel (Specialized) | 6500.0 | 1 | 16 | 1.372791e6 | 1 | 32 |
| 20 | Manifolds | 41792.0 | 1 | 16 | 1.0508834e7 | 1 | 32 |
| 20 | NLLSModel (ManifoldVar) | 55042.0 | 841 | 94096 | 6.7882875e7 | 599971 | 529841792 |
| 20 | NLLSModel (Specialized) | 15084.0 | 1 | 16 | 7.176875e6 | 1 | 32 |
| 26 | Manifolds | 90958.0 | 1 | 16 | 5.3652791e7 | 1 | 32 |
| 26 | NLLSModel (ManifoldVar) | 111458.0 | 1405 | 190960 | 2.51373625e8 | 1827658 | 2578777376 |
| 26 | NLLSModel (Specialized) | 41333.0 | 1 | 16 | 4.2755958e7 | 1 | 32 |
| 32 | Manifolds | 114375.0 | 1 | 16 | 1.97456667e8 | 1 | 32 |
| 32 | NLLSModel (ManifoldVar) | 146459.0 | 2113 | 337936 | 7.64442958e8 | 4193905 | 7825661216 |
| 32 | NLLSModel (Specialized) | 92750.0 | 1 | 16 | 1.71095875e8 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommendations are pinned: computed before this run (`data/pinned_recommendations.toml`), not asked again. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 3 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 5.1542e-5 |
| 4 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 2.126505541 |
| 5 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 3.128273125 |
| 6 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.179592042 |
| 8 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.018663166 |
| 10 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.997471041 |
| 13 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.02552075 |
| 16 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.101708167 |
| 20 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.157994625 |
| 26 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.355515333 |
| 32 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.837488292 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 3 | Manopt | 334416.5 | 4312 | 240080 | 9 | 9.9994e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 3 | SecondOrderOptimization | 3250.5 | 16 | 1216 | 9 | 9.9994e-07 | true | ok | NaN | NaN | grad\_tol |
| 4 | Manopt | 400166.5 | 4464 | 305632 | 5 | 9.9995e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 4 | SecondOrderOptimization | 5250.5 | 16 | 1792 | 5 | 9.9995e-07 | true | ok | NaN | NaN | grad\_tol |
| 5 | Manopt | 547417.0 | 7069 | 581984 | 8 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 5 | SecondOrderOptimization | 21375.0 | 16 | 2944 | 8 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 6 | Manopt | 664208.0 | 7931 | 839120 | 7 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 6 | SecondOrderOptimization | 78167.0 | 115 | 82768 | 7 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 8 | Manopt | 1.0278955e6 | 10318 | 1648576 | 6 | 3.9998e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 8 | SecondOrderOptimization | 234500.0 | 122 | 299664 | 6 | 3.9998e-06 | true | ok | NaN | NaN | grad\_tol |
| 10 | Manopt | 2.5091665e6 | 14380 | 3590368 | 6 | 5.9997e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 10 | SecondOrderOptimization | 737937.5 | 122 | 923888 | 6 | 5.9997e-06 | true | ok | NaN | NaN | grad\_tol |
| 13 | Manopt | 7.773812e6 | 21938 | 9113776 | 6 | 8.9995e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 13 | SecondOrderOptimization | 2.8694795e6 | 122 | 3183792 | 6 | 8.9995e-06 | true | ok | NaN | NaN | rel\_dcost |
| 16 | Manopt | 1.80000835e7 | 31547 | 17815408 | 5 | 1.3999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 16 | SecondOrderOptimization | 8.173e6 | 177 | 8812784 | 5 | 1.3999e-05 | true | ok | NaN | NaN | grad\_tol |
| 20 | Manopt | 6.5051584e7 | 47164 | 46760208 | 5 | 2.0999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 20 | SecondOrderOptimization | 2.974875e7 | 192 | 34324032 | 5 | 2.0999e-05 | true | ok | NaN | NaN | grad\_tol |
| 26 | Manopt | 3.46924167e8 | 79031 | 148110192 | 5 | 3.4998e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 26 | SecondOrderOptimization | 1.66725604e8 | 211 | 97270144 | 5 | 3.4998e-05 | true | ok | NaN | NaN | grad\_tol |
| 32 | Manopt | 1.154447625e9 | 117440 | 319010352 | 5 | 5.2997e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 32 | SecondOrderOptimization | 7.53927812e8 | 211 | 273139056 | 5 | 5.2997e-05 | true | ok | NaN | NaN | grad\_tol |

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
