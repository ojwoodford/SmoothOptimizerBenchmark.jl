# Benchmark Results: Robust Procrustes on SO(d)

- **Category**: manifold
- **Scaling Metric**: Matrix Dimension d
- **Optimizer Target Model**: Manifolds
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-08T09:55:42
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=8, Julia threads=8, BLAS threads=8
- **Git Commit**: 1dd96bb-dirty
- **Dependency Commits**: BlockLinearSystems f6d1d13, DampedLinearSolve cb402d9, NLLSModel 744a105, OptimizationVariableInterface c2585f4, SecondOrderOptimization 85822ef

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 3 | Manifolds | 325.68333333333334 | 1 | 16 | 1019.8571428571429 | 1 | 32 |
| 3 | NLLSModel (ManifoldVar) | 489.0952380952381 | 25 | 976 | 5333.0 | 253 | 13952 |
| 3 | NLLSModel (Specialized) | 73.28140703517587 | 1 | 16 | 228.72340425531914 | 1 | 32 |
| 4 | Manifolds | 371.2181818181818 | 1 | 16 | 3715.3333333333335 | 1 | 32 |
| 4 | NLLSModel (ManifoldVar) | 1127.05 | 41 | 1936 | 18250.0 | 781 | 60352 |
| 4 | NLLSModel (Specialized) | 95.89473684210526 | 1 | 16 | 568.7027027027027 | 1 | 32 |
| 5 | Manifolds | 631.7096774193549 | 1 | 16 | 8375.0 | 1 | 32 |
| 5 | NLLSModel (ManifoldVar) | 1708.357142857143 | 61 | 2896 | 27416.0 | 1891 | 183152 |
| 5 | NLLSModel (Specialized) | 155.0751879699248 | 1 | 16 | 1878.7272727272727 | 1 | 32 |
| 6 | Manifolds | 1560.8461538461538 | 1 | 16 | 17500.0 | 1 | 32 |
| 6 | NLLSModel (ManifoldVar) | 2421.875 | 85 | 4720 | 35750.0 | 3907 | 511760 |
| 6 | NLLSModel (Specialized) | 243.29885057471265 | 1 | 16 | 4812.5 | 1 | 32 |
| 8 | Manifolds | 2750.0 | 1 | 16 | 57583.0 | 1 | 32 |
| 8 | NLLSModel (ManifoldVar) | 2226.777777777778 | 145 | 9232 | 103208.0 | 12313 | 2422688 |
| 8 | NLLSModel (Specialized) | 532.8947368421053 | 1 | 16 | 14958.0 | 1 | 32 |
| 10 | Manifolds | 6073.0 | 1 | 16 | 195417.0 | 1 | 32 |
| 10 | NLLSModel (ManifoldVar) | 2567.75 | 221 | 15856 | 392334.0 | 30086 | 9036752 |
| 10 | NLLSModel (Specialized) | 1152.7777777777778 | 1 | 16 | 61167.0 | 1 | 32 |
| 13 | Manifolds | 10500.0 | 1 | 16 | 862000.0 | 1 | 32 |
| 13 | NLLSModel (ManifoldVar) | 2916.0 | 365 | 29136 | 2.417167e6 | 85814 | 40757840 |
| 13 | NLLSModel (Specialized) | 3327.4285714285716 | 1 | 16 | 625792.0 | 1 | 32 |
| 16 | Manifolds | 20000.0 | 1 | 16 | 2.744291e6 | 1 | 32 |
| 16 | NLLSModel (ManifoldVar) | 4625.0 | 545 | 52240 | 1.4751041e7 | 245753 | 129717920 |
| 16 | NLLSModel (Specialized) | 6500.0 | 1 | 16 | 1.393e6 | 1 | 32 |
| 20 | Manifolds | 41667.0 | 1 | 16 | 1.1613625e7 | 1 | 32 |
| 20 | NLLSModel (ManifoldVar) | 9209.0 | 841 | 94096 | 4.7496375e7 | 599971 | 529841792 |
| 20 | NLLSModel (Specialized) | 14791.0 | 1 | 16 | 7.289792e6 | 1 | 32 |
| 26 | Manifolds | 91458.0 | 1 | 16 | 5.2016458e7 | 1 | 32 |
| 26 | NLLSModel (ManifoldVar) | 17042.0 | 1405 | 190960 | 1.42599291e8 | 1827658 | 2578777376 |
| 26 | NLLSModel (Specialized) | 41250.0 | 1 | 16 | 4.5375041e7 | 1 | 32 |
| 32 | Manifolds | 118417.0 | 1 | 16 | 1.49696166e8 | 1 | 32 |
| 32 | NLLSModel (ManifoldVar) | 22167.0 | 2113 | 337936 | 4.03019208e8 | 4193905 | 7825661216 |
| 32 | NLLSModel (Specialized) | 91333.0 | 1 | 16 | 1.742355e8 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 3 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 3.8917e-5 |
| 4 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 1.821753125 |
| 5 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 3.181510292 |
| 6 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.402747416 |
| 8 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.331906667 |
| 10 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.360244 |
| 13 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.349632709 |
| 16 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.364002917 |
| 20 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.352346125 |
| 26 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.396386291 |
| 32 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.512143291 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 3 | Manopt (LevenbergMarquardt) | 335229.0 | 4312 | 240080 | 9 | 9.9994e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 3 | SecondOrderOptimization | 3562.0 | 15 | 1152 | 9 | 9.9994e-07 | true | ok | NaN | NaN | grad\_tol |
| 4 | Manopt (LevenbergMarquardt) | 381750.0 | 4464 | 305632 | 5 | 9.9995e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 4 | SecondOrderOptimization | 5416.5 | 15 | 1728 | 5 | 9.9995e-07 | true | ok | NaN | NaN | grad\_tol |
| 5 | Manopt (LevenbergMarquardt) | 576250.0 | 7069 | 581984 | 8 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 5 | SecondOrderOptimization | 18750.0 | 41 | 5280 | 8 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 6 | Manopt (LevenbergMarquardt) | 675020.5 | 7931 | 839120 | 7 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 6 | SecondOrderOptimization | 70479.0 | 114 | 82880 | 7 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 8 | Manopt (LevenbergMarquardt) | 1.077e6 | 10318 | 1648576 | 6 | 3.9998e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 8 | SecondOrderOptimization | 173792.0 | 121 | 299808 | 6 | 3.9998e-06 | true | ok | NaN | NaN | grad\_tol |
| 10 | Manopt (LevenbergMarquardt) | 2.379583e6 | 14380 | 3590368 | 6 | 5.9997e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 10 | SecondOrderOptimization | 564229.0 | 121 | 924032 | 6 | 5.9997e-06 | true | ok | NaN | NaN | grad\_tol |
| 13 | Manopt (LevenbergMarquardt) | 7.811834e6 | 21938 | 9113776 | 6 | 8.9995e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 13 | SecondOrderOptimization | 2.3165835e6 | 121 | 3183936 | 6 | 8.9995e-06 | true | ok | NaN | NaN | rel\_dcost |
| 16 | Manopt (LevenbergMarquardt) | 1.9055167e7 | 31547 | 17815408 | 5 | 1.3999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 16 | SecondOrderOptimization | 1.0470925e8 | 176 | 8812928 | 5 | 1.3999e-05 | true | ok | NaN | NaN | grad\_tol |
| 20 | Manopt (LevenbergMarquardt) | 8.1921292e7 | 47164 | 46760208 | 5 | 2.0999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 20 | SecondOrderOptimization | 1.424423335e8 | 191 | 26509008 | 5 | 2.0999e-05 | true | ok | NaN | NaN | grad\_tol |
| 26 | Manopt (LevenbergMarquardt) | 3.35554875e8 | 79031 | 148110192 | 5 | 3.4998e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 26 | SecondOrderOptimization | 1.99217604e8 | 210 | 97270288 | 5 | 3.4998e-05 | true | ok | NaN | NaN | grad\_tol |
| 32 | Manopt (LevenbergMarquardt) | 1.067409208e9 | 117440 | 319010352 | 5 | 5.2997e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 32 | SecondOrderOptimization | 3.15108084e8 | 210 | 273139200 | 5 | 5.2997e-05 | true | ok | NaN | NaN | grad\_tol |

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
