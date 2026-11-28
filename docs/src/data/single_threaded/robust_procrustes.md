# Benchmark Results: Robust Procrustes on SO(d)

- **Category**: manifold
- **Scaling Metric**: Matrix Dimension d
- **Optimizer Target Model**: Manifolds
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T22:07:07
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=1, Julia threads=8, BLAS threads=1
- **Git Commit**: fb3e478
- **Dependency Commits**: BlockLinearSystems f7c3531, DampedLinearSolve 8dee976, NLLSModel a329cad, OptimizationVariableInterface cd7c159, SecondOrderOptimization 259dd69

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 3 | Manifolds | 347.21666666666664 | 1 | 16 | 1252.4705882352941 | 1 | 32 |
| 3 | NLLSModel (ManifoldVar) | 689.6551724137931 | 25 | 976 | 6722.333333333333 | 253 | 13952 |
| 3 | NLLSModel (Specialized) | 73.43812709030101 | 1 | 16 | 228.24444444444444 | 1 | 32 |
| 4 | Manifolds | 393.7843137254902 | 1 | 16 | 3625.0 | 1 | 32 |
| 4 | NLLSModel (ManifoldVar) | 1205.75 | 41 | 1936 | 20083.0 | 781 | 60352 |
| 4 | NLLSModel (Specialized) | 94.13425925925925 | 1 | 16 | 564.1891891891892 | 1 | 32 |
| 5 | Manifolds | 656.25 | 1 | 16 | 8138.666666666667 | 1 | 32 |
| 5 | NLLSModel (ManifoldVar) | 1739.5833333333333 | 61 | 2896 | 51250.0 | 1891 | 183152 |
| 5 | NLLSModel (Specialized) | 151.0441176470588 | 1 | 16 | 1875.0 | 1 | 32 |
| 6 | Manifolds | 1604.1666666666667 | 1 | 16 | 17500.0 | 1 | 32 |
| 6 | NLLSModel (ManifoldVar) | 2444.4444444444443 | 85 | 4720 | 122917.0 | 3907 | 511760 |
| 6 | NLLSModel (Specialized) | 241.95454545454547 | 1 | 16 | 5020.75 | 1 | 32 |
| 8 | Manifolds | 2739.625 | 1 | 16 | 59958.0 | 1 | 32 |
| 8 | NLLSModel (ManifoldVar) | 4050.0 | 145 | 9232 | 407041.0 | 12313 | 2422688 |
| 8 | NLLSModel (Specialized) | 526.05 | 1 | 16 | 27500.0 | 1 | 32 |
| 10 | Manifolds | 5948.0 | 1 | 16 | 203250.0 | 1 | 32 |
| 10 | NLLSModel (ManifoldVar) | 8209.0 | 221 | 15856 | 1.43075e6 | 30086 | 9036752 |
| 10 | NLLSModel (Specialized) | 1125.0 | 1 | 16 | 115167.0 | 1 | 32 |
| 13 | Manifolds | 10292.0 | 1 | 16 | 895875.0 | 1 | 32 |
| 13 | NLLSModel (ManifoldVar) | 15625.0 | 365 | 29136 | 7.641125e6 | 85814 | 40757840 |
| 13 | NLLSModel (Specialized) | 3267.8571428571427 | 1 | 16 | 678875.0 | 1 | 32 |
| 16 | Manifolds | 19875.0 | 1 | 16 | 2.918125e6 | 1 | 32 |
| 16 | NLLSModel (ManifoldVar) | 28708.0 | 545 | 52240 | 1.7396125e7 | 245753 | 129717920 |
| 16 | NLLSModel (Specialized) | 6486.0 | 1 | 16 | 3.096875e6 | 1 | 32 |
| 20 | Manifolds | 41750.0 | 1 | 16 | 1.0779083e7 | 1 | 32 |
| 20 | NLLSModel (ManifoldVar) | 57125.0 | 841 | 94096 | 1.03184125e8 | 599971 | 529841792 |
| 20 | NLLSModel (Specialized) | 14583.0 | 1 | 16 | 1.6319916e7 | 1 | 32 |
| 26 | Manifolds | 92167.0 | 1 | 16 | 5.4783375e7 | 1 | 32 |
| 26 | NLLSModel (ManifoldVar) | 114792.0 | 1405 | 190960 | 5.31625333e8 | 1827658 | 2578777376 |
| 26 | NLLSModel (Specialized) | 41875.0 | 1 | 16 | 8.0674041e7 | 1 | 32 |
| 32 | Manifolds | 114709.0 | 1 | 16 | 2.00527917e8 | 1 | 32 |
| 32 | NLLSModel (ManifoldVar) | 154458.0 | 2113 | 337936 | 1.648972083e9 | 4193905 | 7825661216 |
| 32 | NLLSModel (Specialized) | 89334.0 | 1 | 16 | 3.51328458e8 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 3 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 1.0375e-5 |
| 4 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.310886333 |
| 5 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.322507584 |
| 6 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.332312667 |
| 8 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.335143125 |
| 10 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.344848042 |
| 13 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.377896458 |
| 16 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.435559166 |
| 20 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.606343375 |
| 26 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.082849 |
| 32 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 2.043557333 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 3 | Manopt (LevenbergMarquardt) | 394270.5 | 4557 | 257840 | 9 | 9.9994e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 3 | SecondOrderOptimization | 5604.5 | 43 | 2912 | 9 | 9.9994e-07 | true | ok | NaN | NaN | grad\_tol |
| 4 | Manopt (LevenbergMarquardt) | 442292.0 | 4709 | 323392 | 5 | 9.9995e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 4 | SecondOrderOptimization | 7500.0 | 43 | 4272 | 5 | 9.9995e-07 | true | ok | NaN | NaN | grad\_tol |
| 5 | Manopt (LevenbergMarquardt) | 605479.0 | 7314 | 599744 | 8 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 5 | SecondOrderOptimization | 24375.0 | 43 | 6592 | 8 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 6 | Manopt (LevenbergMarquardt) | 737958.5 | 8176 | 856880 | 7 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 6 | SecondOrderOptimization | 81625.0 | 131 | 86560 | 7 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 8 | Manopt (LevenbergMarquardt) | 1.139021e6 | 10563 | 1666336 | 6 | 3.9998e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 8 | SecondOrderOptimization | 255000.0 | 138 | 304928 | 6 | 3.9998e-06 | true | ok | NaN | NaN | grad\_tol |
| 10 | Manopt (LevenbergMarquardt) | 2.589146e6 | 14625 | 3608128 | 6 | 5.9997e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 10 | SecondOrderOptimization | 781854.5 | 138 | 930816 | 6 | 5.9997e-06 | true | ok | NaN | NaN | grad\_tol |
| 13 | Manopt (LevenbergMarquardt) | 8.0342085e6 | 22183 | 9131536 | 6 | 8.9995e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 13 | SecondOrderOptimization | 2.90025e6 | 138 | 3194032 | 6 | 8.9995e-06 | true | ok | NaN | NaN | rel\_dcost |
| 16 | Manopt (LevenbergMarquardt) | 1.8194917e7 | 31792 | 17833168 | 5 | 1.3999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 16 | SecondOrderOptimization | 8.299083e6 | 193 | 8827456 | 5 | 1.3999e-05 | true | ok | NaN | NaN | grad\_tol |
| 20 | Manopt (LevenbergMarquardt) | 6.7685708e7 | 47409 | 46777968 | 5 | 2.0999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 20 | SecondOrderOptimization | 3.31808955e7 | 208 | 27890320 | 5 | 2.0999e-05 | true | ok | NaN | NaN | grad\_tol |
| 26 | Manopt (LevenbergMarquardt) | 3.42010625e8 | 79276 | 148127952 | 5 | 3.4998e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 26 | SecondOrderOptimization | 1.63625208e8 | 227 | 97305040 | 5 | 3.4998e-05 | true | ok | NaN | NaN | grad\_tol |
| 32 | Manopt (LevenbergMarquardt) | 1.169682791e9 | 117685 | 319028112 | 5 | 5.2997e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 32 | SecondOrderOptimization | 7.61883354e8 | 227 | 327438016 | 5 | 5.2997e-05 | true | ok | NaN | NaN | grad\_tol |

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
