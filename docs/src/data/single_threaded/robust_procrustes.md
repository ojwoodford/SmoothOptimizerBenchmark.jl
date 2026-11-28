# Benchmark Results: Robust Procrustes on SO(d)

- **Category**: manifold
- **Scaling Metric**: Matrix Dimension d
- **Optimizer Target Model**: Manifolds
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T18:20:44
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=1, Julia threads=8, BLAS threads=1
- **Git Commit**: 31c7131
- **Dependency Commits**: BlockLinearSystems f7c3531, DampedLinearSolve 8dee976, NLLSModel a69374d, OptimizationVariableInterface cd7c159, SecondOrderOptimization 259dd69

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 3 | Manifolds | 339.5833333333333 | 1 | 16 | 1259.8235294117646 | 1 | 32 |
| 3 | NLLSModel (ManifoldVar) | 649.71875 | 25 | 976 | 6510.25 | 253 | 13952 |
| 3 | NLLSModel (Specialized) | 71.90635451505017 | 1 | 16 | 213.70967741935485 | 1 | 32 |
| 4 | Manifolds | 405.4423076923077 | 1 | 16 | 3763.8333333333335 | 1 | 32 |
| 4 | NLLSModel (ManifoldVar) | 1201.7894736842106 | 41 | 1936 | 21417.0 | 781 | 60352 |
| 4 | NLLSModel (Specialized) | 96.85526315789474 | 1 | 16 | 559.6756756756756 | 1 | 32 |
| 5 | Manifolds | 666.65625 | 1 | 16 | 8264.0 | 1 | 32 |
| 5 | NLLSModel (ManifoldVar) | 1684.0833333333333 | 61 | 2896 | 51708.0 | 1891 | 183152 |
| 5 | NLLSModel (Specialized) | 152.5639097744361 | 1 | 16 | 1867.4545454545455 | 1 | 32 |
| 6 | Manifolds | 1583.3846153846155 | 1 | 16 | 18000.0 | 1 | 32 |
| 6 | NLLSModel (ManifoldVar) | 2361.1111111111113 | 85 | 4720 | 123291.0 | 3907 | 511760 |
| 6 | NLLSModel (Specialized) | 241.0 | 1 | 16 | 4816.8 | 1 | 32 |
| 8 | Manifolds | 2703.125 | 1 | 16 | 58166.0 | 1 | 32 |
| 8 | NLLSModel (ManifoldVar) | 3966.8 | 145 | 9232 | 415375.0 | 12313 | 2422688 |
| 8 | NLLSModel (Specialized) | 525.6410256410256 | 1 | 16 | 26833.0 | 1 | 32 |
| 10 | Manifolds | 5895.75 | 1 | 16 | 192209.0 | 1 | 32 |
| 10 | NLLSModel (ManifoldVar) | 8167.0 | 221 | 15856 | 1.413917e6 | 30086 | 9036752 |
| 10 | NLLSModel (Specialized) | 1135.9473684210527 | 1 | 16 | 118209.0 | 1 | 32 |
| 13 | Manifolds | 10417.0 | 1 | 16 | 898041.0 | 1 | 32 |
| 13 | NLLSModel (ManifoldVar) | 14667.0 | 365 | 29136 | 8.044791e6 | 85814 | 40757840 |
| 13 | NLLSModel (Specialized) | 3270.8333333333335 | 1 | 16 | 674917.0 | 1 | 32 |
| 16 | Manifolds | 19958.0 | 1 | 16 | 2.747875e6 | 1 | 32 |
| 16 | NLLSModel (ManifoldVar) | 25375.0 | 545 | 52240 | 1.7426166e7 | 245753 | 129717920 |
| 16 | NLLSModel (Specialized) | 6472.333333333333 | 1 | 16 | 3.055416e6 | 1 | 32 |
| 20 | Manifolds | 41833.0 | 1 | 16 | 1.0706708e7 | 1 | 32 |
| 20 | NLLSModel (ManifoldVar) | 56000.0 | 841 | 94096 | 1.09689459e8 | 599971 | 529841792 |
| 20 | NLLSModel (Specialized) | 14708.0 | 1 | 16 | 1.6292583e7 | 1 | 32 |
| 26 | Manifolds | 92041.0 | 1 | 16 | 5.4716584e7 | 1 | 32 |
| 26 | NLLSModel (ManifoldVar) | 111125.0 | 1405 | 190960 | 5.3638875e8 | 1827658 | 2578777376 |
| 26 | NLLSModel (Specialized) | 40542.0 | 1 | 16 | 8.0627125e7 | 1 | 32 |
| 32 | Manifolds | 115708.0 | 1 | 16 | 2.01067208e8 | 1 | 32 |
| 32 | NLLSModel (ManifoldVar) | 144750.0 | 2113 | 337936 | 1.60790425e9 | 4193905 | 7825661216 |
| 32 | NLLSModel (Specialized) | 89250.0 | 1 | 16 | 3.49232083e8 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 3 | hessian | none | dense | cholesky | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_newton | 9.709e-6 |
| 4 | hessian | none | dense | cholesky | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_newton | 0.303254625 |
| 5 | hessian | none | dense | cholesky | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_newton | 0.315202083 |
| 6 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.325576625 |
| 8 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.320068958 |
| 10 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.329365417 |
| 13 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.363448792 |
| 16 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.42046875 |
| 20 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.557182083 |
| 26 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 1.010708167 |
| 32 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 1.975859958 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 3 | Manopt (LevenbergMarquardt) | 411417.0 | 4557 | 257840 | 9 | 9.9994e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 3 | SecondOrderOptimization | 5292.0 | 37 | 2592 | 9 | 9.9994e-07 | true | ok | NaN | NaN | grad\_tol |
| 4 | Manopt (LevenbergMarquardt) | 457791.5 | 4709 | 323392 | 5 | 9.9995e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 4 | SecondOrderOptimization | 7042.0 | 37 | 3616 | 5 | 9.9995e-07 | true | ok | NaN | NaN | grad\_tol |
| 5 | Manopt (LevenbergMarquardt) | 629479.5 | 7314 | 599744 | 8 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 5 | SecondOrderOptimization | 24042.0 | 37 | 5296 | 8 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 6 | Manopt (LevenbergMarquardt) | 749312.5 | 8176 | 856880 | 7 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 6 | SecondOrderOptimization | 75125.5 | 111 | 66736 | 7 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 8 | Manopt (LevenbergMarquardt) | 1.166729e6 | 10563 | 1666336 | 6 | 3.9998e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 8 | SecondOrderOptimization | 245125.0 | 116 | 232384 | 6 | 3.9998e-06 | true | ok | NaN | NaN | grad\_tol |
| 10 | Manopt (LevenbergMarquardt) | 2.5416245e6 | 14625 | 3608128 | 6 | 5.9997e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 10 | SecondOrderOptimization | 717874.5 | 116 | 704976 | 6 | 5.9997e-06 | true | ok | NaN | NaN | grad\_tol |
| 13 | Manopt (LevenbergMarquardt) | 7.869125e6 | 22183 | 9131536 | 6 | 8.9995e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 13 | SecondOrderOptimization | 2.836417e6 | 116 | 2415920 | 6 | 8.9995e-06 | true | ok | NaN | NaN | rel\_dcost |
| 16 | Manopt (LevenbergMarquardt) | 1.8257167e7 | 31792 | 17833168 | 5 | 1.3999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 16 | SecondOrderOptimization | 7.317042e6 | 171 | 6683696 | 5 | 1.3999e-05 | true | ok | NaN | NaN | grad\_tol |
| 20 | Manopt (LevenbergMarquardt) | 6.4266167e7 | 47409 | 46777968 | 5 | 2.0999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 20 | SecondOrderOptimization | 2.97966875e7 | 186 | 20033616 | 5 | 2.0999e-05 | true | ok | NaN | NaN | grad\_tol |
| 26 | Manopt (LevenbergMarquardt) | 3.42813541e8 | 79276 | 148127952 | 5 | 3.4998e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 26 | SecondOrderOptimization | 1.517953545e8 | 200 | 73384656 | 5 | 3.4998e-05 | true | ok | NaN | NaN | grad\_tol |
| 32 | Manopt (LevenbergMarquardt) | 1.131392e9 | 117685 | 319028112 | 5 | 5.2997e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 32 | SecondOrderOptimization | 6.0522575e8 | 200 | 314325952 | 5 | 5.2997e-05 | true | ok | NaN | NaN | grad\_tol |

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
