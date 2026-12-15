# Benchmark Results: Robust Procrustes on SO(d)

- **Category**: manifold
- **Scaling Metric**: Matrix Dimension d
- **Optimizer Target Model**: Manifolds
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-15T00:10:27
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=1, Julia threads=1, BLAS threads=1
- **Git Commit**: 47f0ed1
- **Dependency Commits**: BlockLinearSystems v0.3.9, DampedLinearSolve v0.2.1, NLLSModel v0.3.1, OptimizationVariableInterface v0.3.0, SecondOrderOptimization v0.3.1

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 3 | Manifolds | 324.44262295081967 | 1 | 16 | 980.1428571428571 | 1 | 32 |
| 3 | NLLSModel (ManifoldVar) | 643.21875 | 25 | 976 | 5062.5 | 253 | 13952 |
| 3 | NLLSModel (Specialized) | 83.832 | 1 | 16 | 223.45054945054946 | 1 | 32 |
| 4 | Manifolds | 384.8545454545455 | 1 | 16 | 3479.1666666666665 | 1 | 32 |
| 4 | NLLSModel (ManifoldVar) | 1002.05 | 41 | 1936 | 17667.0 | 781 | 60352 |
| 4 | NLLSModel (Specialized) | 111.55555555555556 | 1 | 16 | 555.1891891891892 | 1 | 32 |
| 5 | Manifolds | 640.1515151515151 | 1 | 16 | 7875.0 | 1 | 32 |
| 5 | NLLSModel (ManifoldVar) | 1653.8461538461538 | 61 | 2896 | 47000.0 | 1891 | 183152 |
| 5 | NLLSModel (Specialized) | 167.04464285714286 | 1 | 16 | 1875.0 | 1 | 32 |
| 6 | Manifolds | 1564.076923076923 | 1 | 16 | 16792.0 | 1 | 32 |
| 6 | NLLSModel (ManifoldVar) | 2467.5555555555557 | 85 | 4720 | 107792.0 | 3907 | 511760 |
| 6 | NLLSModel (Specialized) | 258.03614457831327 | 1 | 16 | 4841.6 | 1 | 32 |
| 8 | Manifolds | 2718.75 | 1 | 16 | 55625.0 | 1 | 32 |
| 8 | NLLSModel (ManifoldVar) | 3972.1666666666665 | 145 | 9232 | 357416.0 | 12313 | 2422688 |
| 8 | NLLSModel (Specialized) | 538.4615384615385 | 1 | 16 | 14916.0 | 1 | 32 |
| 10 | Manifolds | 6000.0 | 1 | 16 | 188583.0 | 1 | 32 |
| 10 | NLLSModel (ManifoldVar) | 8083.0 | 221 | 15856 | 1.259042e6 | 30086 | 9036752 |
| 10 | NLLSModel (Specialized) | 1136.5555555555557 | 1 | 16 | 61250.0 | 1 | 32 |
| 13 | Manifolds | 10375.0 | 1 | 16 | 843917.0 | 1 | 32 |
| 13 | NLLSModel (ManifoldVar) | 15417.0 | 365 | 29136 | 6.415708e6 | 85814 | 40757840 |
| 13 | NLLSModel (Specialized) | 3267.8571428571427 | 1 | 16 | 614375.0 | 1 | 32 |
| 16 | Manifolds | 19500.0 | 1 | 16 | 2.681459e6 | 1 | 32 |
| 16 | NLLSModel (ManifoldVar) | 27084.0 | 545 | 52240 | 1.87965e7 | 245753 | 129717920 |
| 16 | NLLSModel (Specialized) | 6459.0 | 1 | 16 | 1.366375e6 | 1 | 32 |
| 20 | Manifolds | 41416.0 | 1 | 16 | 1.0497583e7 | 1 | 32 |
| 20 | NLLSModel (ManifoldVar) | 54666.0 | 841 | 94096 | 6.2980417e7 | 599971 | 529841792 |
| 20 | NLLSModel (Specialized) | 14792.0 | 1 | 16 | 7.070333e6 | 1 | 32 |
| 26 | Manifolds | 92125.0 | 1 | 16 | 5.3677541e7 | 1 | 32 |
| 26 | NLLSModel (ManifoldVar) | 106916.0 | 1405 | 190960 | 2.42525208e8 | 1827658 | 2578777376 |
| 26 | NLLSModel (Specialized) | 40792.0 | 1 | 16 | 4.2657583e7 | 1 | 32 |
| 32 | Manifolds | 113959.0 | 1 | 16 | 1.97793459e8 | 1 | 32 |
| 32 | NLLSModel (ManifoldVar) | 146166.0 | 2113 | 337936 | 7.37340916e8 | 4193905 | 7825661216 |
| 32 | NLLSModel (Specialized) | 90334.0 | 1 | 16 | 1.71054583e8 | 1 | 32 |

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
| 3 | Manopt | 335500.0 | 4312 | 240080 | 9 | 9.9994e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 3 | SecondOrderOptimization | 3125.0 | 16 | 1216 | 9 | 9.9994e-07 | true | ok | NaN | NaN | grad\_tol |
| 4 | Manopt | 380562.5 | 4464 | 305632 | 5 | 9.9995e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 4 | SecondOrderOptimization | 5333.5 | 16 | 1792 | 5 | 9.9995e-07 | true | ok | NaN | NaN | grad\_tol |
| 5 | Manopt | 544896.0 | 7069 | 581984 | 8 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 5 | SecondOrderOptimization | 21521.0 | 16 | 2944 | 8 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 6 | Manopt | 675750.0 | 7931 | 839120 | 7 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 6 | SecondOrderOptimization | 77083.0 | 115 | 82768 | 7 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 8 | Manopt | 1.032083e6 | 10318 | 1648576 | 6 | 3.9998e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 8 | SecondOrderOptimization | 232916.5 | 122 | 299664 | 6 | 3.9998e-06 | true | ok | NaN | NaN | grad\_tol |
| 10 | Manopt | 2.337042e6 | 14380 | 3590368 | 6 | 5.9997e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 10 | SecondOrderOptimization | 741062.5 | 122 | 923888 | 6 | 5.9997e-06 | true | ok | NaN | NaN | grad\_tol |
| 13 | Manopt | 7.5431665e6 | 21938 | 9113776 | 6 | 8.9995e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 13 | SecondOrderOptimization | 2.9093755e6 | 122 | 3183792 | 6 | 8.9995e-06 | true | ok | NaN | NaN | rel\_dcost |
| 16 | Manopt | 1.80842085e7 | 31547 | 17815408 | 5 | 1.3999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 16 | SecondOrderOptimization | 7.66375e6 | 177 | 8812784 | 5 | 1.3999e-05 | true | ok | NaN | NaN | grad\_tol |
| 20 | Manopt | 6.4187208e7 | 47164 | 46760208 | 5 | 2.0999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 20 | SecondOrderOptimization | 2.989275e7 | 192 | 30604864 | 5 | 2.0999e-05 | true | ok | NaN | NaN | grad\_tol |
| 26 | Manopt | 3.39256166e8 | 79031 | 148110192 | 5 | 3.4998e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 26 | SecondOrderOptimization | 1.622528335e8 | 211 | 97270144 | 5 | 3.4998e-05 | true | ok | NaN | NaN | grad\_tol |
| 32 | Manopt | 1.102428709e9 | 117440 | 319010352 | 5 | 5.2997e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 32 | SecondOrderOptimization | 7.36125812e8 | 211 | 273139056 | 5 | 5.2997e-05 | true | ok | NaN | NaN | grad\_tol |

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
