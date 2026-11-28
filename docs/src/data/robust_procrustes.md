# Benchmark Results: Robust Procrustes on SO(d)

- **Category**: manifold
- **Scaling Metric**: Matrix Dimension d
- **Optimizer Target Model**: Manifolds
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T17:21:14
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=8, Julia threads=8, BLAS threads=8
- **Git Commit**: 31c7131
- **Dependency Commits**: BlockLinearSystems f7c3531, DampedLinearSolve 8dee976, NLLSModel a69374d, OptimizationVariableInterface cd7c159, SecondOrderOptimization 259dd69

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 3 | Manifolds | 347.82608695652175 | 1 | 16 | 1283.8125 | 1 | 32 |
| 3 | NLLSModel (ManifoldVar) | 658.3333333333334 | 25 | 976 | 6666.0 | 253 | 13952 |
| 3 | NLLSModel (Specialized) | 73.86363636363636 | 1 | 16 | 227.1505376344086 | 1 | 32 |
| 4 | Manifolds | 410.0 | 1 | 16 | 3715.1666666666665 | 1 | 32 |
| 4 | NLLSModel (ManifoldVar) | 1143.5 | 41 | 1936 | 20583.0 | 781 | 60352 |
| 4 | NLLSModel (Specialized) | 100.50462962962963 | 1 | 16 | 601.8611111111111 | 1 | 32 |
| 5 | Manifolds | 686.1 | 1 | 16 | 8250.0 | 1 | 32 |
| 5 | NLLSModel (ManifoldVar) | 1687.5 | 61 | 2896 | 29208.0 | 1891 | 183152 |
| 5 | NLLSModel (Specialized) | 155.0751879699248 | 1 | 16 | 1996.2727272727273 | 1 | 32 |
| 6 | Manifolds | 1614.5833333333333 | 1 | 16 | 17584.0 | 1 | 32 |
| 6 | NLLSModel (ManifoldVar) | 2495.3333333333335 | 85 | 4720 | 40709.0 | 3907 | 511760 |
| 6 | NLLSModel (Specialized) | 262.9836065573771 | 1 | 16 | 5133.4 | 1 | 32 |
| 8 | Manifolds | 2765.625 | 1 | 16 | 57916.0 | 1 | 32 |
| 8 | NLLSModel (ManifoldVar) | 2759.222222222222 | 145 | 9232 | 114000.0 | 12313 | 2422688 |
| 8 | NLLSModel (Specialized) | 539.4736842105264 | 1 | 16 | 27666.0 | 1 | 32 |
| 10 | Manifolds | 5989.5 | 1 | 16 | 200833.0 | 1 | 32 |
| 10 | NLLSModel (ManifoldVar) | 2531.25 | 221 | 15856 | 435500.0 | 30086 | 9036752 |
| 10 | NLLSModel (Specialized) | 1155.0555555555557 | 1 | 16 | 122250.0 | 1 | 32 |
| 13 | Manifolds | 10542.0 | 1 | 16 | 892000.0 | 1 | 32 |
| 13 | NLLSModel (ManifoldVar) | 4964.285714285715 | 365 | 29136 | 2.728959e6 | 85814 | 40757840 |
| 13 | NLLSModel (Specialized) | 3339.285714285714 | 1 | 16 | 739000.0 | 1 | 32 |
| 16 | Manifolds | 20583.0 | 1 | 16 | 2.856167e6 | 1 | 32 |
| 16 | NLLSModel (ManifoldVar) | 4641.6 | 545 | 52240 | 8.454125e6 | 245753 | 129717920 |
| 16 | NLLSModel (Specialized) | 6604.25 | 1 | 16 | 3.348625e6 | 1 | 32 |
| 20 | Manifolds | 42625.0 | 1 | 16 | 1.34325e7 | 1 | 32 |
| 20 | NLLSModel (ManifoldVar) | 9291.0 | 841 | 94096 | 8.3751708e7 | 599971 | 529841792 |
| 20 | NLLSModel (Specialized) | 15833.0 | 1 | 16 | 1.6894291e7 | 1 | 32 |
| 26 | Manifolds | 96666.0 | 1 | 16 | 5.1145584e7 | 1 | 32 |
| 26 | NLLSModel (ManifoldVar) | 17083.0 | 1405 | 190960 | 2.0172975e8 | 1827658 | 2578777376 |
| 26 | NLLSModel (Specialized) | 41584.0 | 1 | 16 | 8.1265791e7 | 1 | 32 |
| 32 | Manifolds | 117333.0 | 1 | 16 | 1.59556625e8 | 1 | 32 |
| 32 | NLLSModel (ManifoldVar) | 22708.0 | 2113 | 337936 | 6.46659042e8 | 4193905 | 7825661216 |
| 32 | NLLSModel (Specialized) | 97292.0 | 1 | 16 | 3.53417375e8 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 3 | hessian | none | dense | cholesky | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_newton | 1.4458e-5 |
| 4 | hessian | none | dense | cholesky | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_newton | 1.07954 |
| 5 | hessian | none | dense | cholesky | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_newton | 1.770534458 |
| 6 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 1.529421333 |
| 8 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 1.476065292 |
| 10 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 1.490828333 |
| 13 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 1.638989667 |
| 16 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 1.630700125 |
| 20 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 1.72585175 |
| 26 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 2.180706042 |
| 32 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 2.74225275 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 3 | Manopt (LevenbergMarquardt) | 403667.0 | 4557 | 257840 | 9 | 9.9994e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 3 | SecondOrderOptimization | 5458.5 | 37 | 2592 | 9 | 9.9994e-07 | true | ok | NaN | NaN | grad\_tol |
| 4 | Manopt (LevenbergMarquardt) | 441708.0 | 4709 | 323392 | 5 | 9.9995e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 4 | SecondOrderOptimization | 7333.0 | 37 | 3616 | 5 | 9.9995e-07 | true | ok | NaN | NaN | grad\_tol |
| 5 | Manopt (LevenbergMarquardt) | 629250.0 | 7314 | 599744 | 8 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 5 | SecondOrderOptimization | 20791.0 | 59 | 7264 | 8 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 6 | Manopt (LevenbergMarquardt) | 778188.0 | 8176 | 856880 | 7 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 6 | SecondOrderOptimization | 72521.0 | 111 | 66928 | 7 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 8 | Manopt (LevenbergMarquardt) | 1.128542e6 | 10563 | 1666336 | 6 | 3.9998e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 8 | SecondOrderOptimization | 162354.0 | 116 | 232608 | 6 | 3.9998e-06 | true | ok | NaN | NaN | grad\_tol |
| 10 | Manopt (LevenbergMarquardt) | 2.4992495e6 | 14625 | 3608128 | 6 | 5.9997e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 10 | SecondOrderOptimization | 678270.5 | 116 | 705200 | 6 | 5.9997e-06 | true | ok | NaN | NaN | grad\_tol |
| 13 | Manopt (LevenbergMarquardt) | 8.115125e6 | 22183 | 9131536 | 6 | 8.9995e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 13 | SecondOrderOptimization | 2.285833e6 | 116 | 2416144 | 6 | 8.9995e-06 | true | ok | NaN | NaN | rel\_dcost |
| 16 | Manopt (LevenbergMarquardt) | 1.9275084e7 | 31792 | 17833168 | 5 | 1.3999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 16 | SecondOrderOptimization | 1.15801542e8 | 171 | 6683920 | 5 | 1.3999e-05 | true | ok | NaN | NaN | grad\_tol |
| 20 | Manopt (LevenbergMarquardt) | 7.6359417e7 | 47409 | 46777968 | 5 | 2.0999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 20 | SecondOrderOptimization | 1.35521667e8 | 186 | 26226992 | 5 | 2.0999e-05 | true | ok | NaN | NaN | grad\_tol |
| 26 | Manopt (LevenbergMarquardt) | 3.65779583e8 | 79276 | 148127952 | 5 | 3.4998e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 26 | SecondOrderOptimization | 1.87621625e8 | 200 | 73384880 | 5 | 3.4998e-05 | true | ok | NaN | NaN | grad\_tol |
| 32 | Manopt (LevenbergMarquardt) | 1.032298375e9 | 117685 | 319028112 | 5 | 5.2997e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 32 | SecondOrderOptimization | 3.62695875e8 | 200 | 205831328 | 5 | 5.2997e-05 | true | ok | NaN | NaN | grad\_tol |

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
