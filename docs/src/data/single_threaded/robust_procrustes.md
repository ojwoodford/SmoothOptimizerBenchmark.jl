# Benchmark Results: Robust Procrustes on SO(d)

- **Category**: manifold
- **Scaling Metric**: Matrix Dimension d
- **Optimizer Target Model**: Manifolds
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-08T11:29:37
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=1, Julia threads=1, BLAS threads=1
- **Git Commit**: 1dd96bb-dirty
- **Dependency Commits**: BlockLinearSystems f6d1d13, DampedLinearSolve cb402d9, NLLSModel 744a105, OptimizationVariableInterface c2585f4, SecondOrderOptimization 85822ef

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 3 | Manifolds | 319.2258064516129 | 1 | 16 | 988.0952380952381 | 1 | 32 |
| 3 | NLLSModel (ManifoldVar) | 435.27659574468083 | 25 | 976 | 4033.4 | 253 | 13952 |
| 3 | NLLSModel (Specialized) | 43.23719676549865 | 1 | 16 | 179.16363636363636 | 1 | 32 |
| 4 | Manifolds | 366.6545454545454 | 1 | 16 | 3506.8333333333335 | 1 | 32 |
| 4 | NLLSModel (ManifoldVar) | 1031.25 | 41 | 1936 | 16084.0 | 781 | 60352 |
| 4 | NLLSModel (Specialized) | 94.50909090909092 | 1 | 16 | 555.921052631579 | 1 | 32 |
| 5 | Manifolds | 619.6129032258065 | 1 | 16 | 7917.0 | 1 | 32 |
| 5 | NLLSModel (ManifoldVar) | 1573.6923076923076 | 61 | 2896 | 42834.0 | 1891 | 183152 |
| 5 | NLLSModel (Specialized) | 151.96323529411765 | 1 | 16 | 1852.2727272727273 | 1 | 32 |
| 6 | Manifolds | 1573.6923076923076 | 1 | 16 | 16791.0 | 1 | 32 |
| 6 | NLLSModel (ManifoldVar) | 2319.4444444444443 | 85 | 4720 | 100375.0 | 3907 | 511760 |
| 6 | NLLSModel (Specialized) | 231.58139534883722 | 1 | 16 | 4833.4 | 1 | 32 |
| 8 | Manifolds | 2937.5 | 1 | 16 | 55750.0 | 1 | 32 |
| 8 | NLLSModel (ManifoldVar) | 3950.0 | 145 | 9232 | 377917.0 | 12313 | 2422688 |
| 8 | NLLSModel (Specialized) | 518.5 | 1 | 16 | 14958.0 | 1 | 32 |
| 10 | Manifolds | 5948.0 | 1 | 16 | 192000.0 | 1 | 32 |
| 10 | NLLSModel (ManifoldVar) | 8042.0 | 221 | 15856 | 1.231292e6 | 30086 | 9036752 |
| 10 | NLLSModel (Specialized) | 1105.2631578947369 | 1 | 16 | 61292.0 | 1 | 32 |
| 13 | Manifolds | 10292.0 | 1 | 16 | 843875.0 | 1 | 32 |
| 13 | NLLSModel (ManifoldVar) | 14875.0 | 365 | 29136 | 6.313666e6 | 85814 | 40757840 |
| 13 | NLLSModel (Specialized) | 3261.8571428571427 | 1 | 16 | 616958.0 | 1 | 32 |
| 16 | Manifolds | 19875.0 | 1 | 16 | 2.690708e6 | 1 | 32 |
| 16 | NLLSModel (ManifoldVar) | 25917.0 | 545 | 52240 | 1.90805e7 | 245753 | 129717920 |
| 16 | NLLSModel (Specialized) | 6406.25 | 1 | 16 | 1.358208e6 | 1 | 32 |
| 20 | Manifolds | 41792.0 | 1 | 16 | 1.0505708e7 | 1 | 32 |
| 20 | NLLSModel (ManifoldVar) | 56333.0 | 841 | 94096 | 6.2509292e7 | 599971 | 529841792 |
| 20 | NLLSModel (Specialized) | 14833.0 | 1 | 16 | 7.180583e6 | 1 | 32 |
| 26 | Manifolds | 91250.0 | 1 | 16 | 5.37005e7 | 1 | 32 |
| 26 | NLLSModel (ManifoldVar) | 111292.0 | 1405 | 190960 | 2.49539416e8 | 1827658 | 2578777376 |
| 26 | NLLSModel (Specialized) | 40875.0 | 1 | 16 | 4.3010958e7 | 1 | 32 |
| 32 | Manifolds | 114208.0 | 1 | 16 | 1.98024416e8 | 1 | 32 |
| 32 | NLLSModel (ManifoldVar) | 143625.0 | 2113 | 337936 | 7.53746708e8 | 4193905 | 7825661216 |
| 32 | NLLSModel (Specialized) | 92542.0 | 1 | 16 | 1.71260083e8 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 3 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 4.2167e-5 |
| 4 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 1.600289292 |
| 5 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 2.351828917 |
| 6 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.931619708 |
| 8 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.860424167 |
| 10 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.919645292 |
| 13 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.864361833 |
| 16 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.921086042 |
| 20 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.879914875 |
| 26 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.02126575 |
| 32 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.453008875 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 3 | Manopt (LevenbergMarquardt) | 337520.5 | 4312 | 240080 | 9 | 9.9994e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 3 | SecondOrderOptimization | 3229.0 | 15 | 1152 | 9 | 9.9994e-07 | true | ok | NaN | NaN | grad\_tol |
| 4 | Manopt (LevenbergMarquardt) | 405542.0 | 4464 | 305632 | 5 | 9.9995e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 4 | SecondOrderOptimization | 5875.0 | 15 | 1728 | 5 | 9.9995e-07 | true | ok | NaN | NaN | grad\_tol |
| 5 | Manopt (LevenbergMarquardt) | 573667.0 | 7069 | 581984 | 8 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 5 | SecondOrderOptimization | 21417.0 | 15 | 2880 | 8 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 6 | Manopt (LevenbergMarquardt) | 669125.0 | 7931 | 839120 | 7 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 6 | SecondOrderOptimization | 78167.0 | 114 | 82688 | 7 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 8 | Manopt (LevenbergMarquardt) | 1.124042e6 | 10318 | 1648576 | 6 | 3.9998e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 8 | SecondOrderOptimization | 232625.0 | 121 | 299584 | 6 | 3.9998e-06 | true | ok | NaN | NaN | grad\_tol |
| 10 | Manopt (LevenbergMarquardt) | 2.535583e6 | 14380 | 3590368 | 6 | 5.9997e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 10 | SecondOrderOptimization | 753708.0 | 121 | 923808 | 6 | 5.9997e-06 | true | ok | NaN | NaN | grad\_tol |
| 13 | Manopt (LevenbergMarquardt) | 7.7392295e6 | 21938 | 9113776 | 6 | 8.9995e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 13 | SecondOrderOptimization | 2.884916e6 | 121 | 3183712 | 6 | 8.9995e-06 | true | ok | NaN | NaN | rel\_dcost |
| 16 | Manopt (LevenbergMarquardt) | 1.9017729e7 | 31547 | 17815408 | 5 | 1.3999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 16 | SecondOrderOptimization | 7.9241245e6 | 176 | 8812704 | 5 | 1.3999e-05 | true | ok | NaN | NaN | grad\_tol |
| 20 | Manopt (LevenbergMarquardt) | 6.7458312e7 | 47164 | 46760208 | 5 | 2.0999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 20 | SecondOrderOptimization | 3.10860415e7 | 191 | 26508784 | 5 | 2.0999e-05 | true | ok | NaN | NaN | grad\_tol |
| 26 | Manopt (LevenbergMarquardt) | 3.21840667e8 | 79031 | 148110192 | 5 | 3.4998e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 26 | SecondOrderOptimization | 1.692060625e8 | 210 | 97270064 | 5 | 3.4998e-05 | true | ok | NaN | NaN | grad\_tol |
| 32 | Manopt (LevenbergMarquardt) | 1.353043916e9 | 117440 | 319010352 | 5 | 5.2997e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 32 | SecondOrderOptimization | 6.168249585e8 | 210 | 273138976 | 5 | 5.2997e-05 | true | ok | NaN | NaN | grad\_tol |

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
