# Benchmark Results: Robust Procrustes on SO(d)

- **Category**: manifold
- **Scaling Metric**: Matrix Dimension d
- **Optimizer Target Model**: Manifolds
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-29T10:32:12
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=1, Julia threads=8, BLAS threads=1
- **Git Commit**: db0b839
- **Dependency Commits**: BlockLinearSystems f7c3531, DampedLinearSolve 8dee976, NLLSModel 168e89b, OptimizationVariableInterface cd7c159, SecondOrderOptimization 259dd69

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 3 | Manifolds | 346.0508474576271 | 1 | 16 | 1263.0 | 1 | 32 |
| 3 | NLLSModel (ManifoldVar) | 715.2666666666667 | 25 | 976 | 6000.0 | 253 | 13952 |
| 3 | NLLSModel (Specialized) | 70.75324675324676 | 1 | 16 | 240.4891304347826 | 1 | 32 |
| 4 | Manifolds | 395.8269230769231 | 1 | 16 | 3673.6666666666665 | 1 | 32 |
| 4 | NLLSModel (ManifoldVar) | 1215.7058823529412 | 41 | 1936 | 19583.0 | 781 | 60352 |
| 4 | NLLSModel (Specialized) | 96.49122807017544 | 1 | 16 | 558.1052631578947 | 1 | 32 |
| 5 | Manifolds | 649.1935483870968 | 1 | 16 | 8250.0 | 1 | 32 |
| 5 | NLLSModel (ManifoldVar) | 1784.75 | 61 | 2896 | 51042.0 | 1891 | 183152 |
| 5 | NLLSModel (Specialized) | 151.65441176470588 | 1 | 16 | 2041.7 | 1 | 32 |
| 6 | Manifolds | 1605.7692307692307 | 1 | 16 | 17333.0 | 1 | 32 |
| 6 | NLLSModel (ManifoldVar) | 2430.5555555555557 | 85 | 4720 | 116875.0 | 3907 | 511760 |
| 6 | NLLSModel (Specialized) | 231.1046511627907 | 1 | 16 | 4808.4 | 1 | 32 |
| 8 | Manifolds | 2770.75 | 1 | 16 | 57625.0 | 1 | 32 |
| 8 | NLLSModel (ManifoldVar) | 4075.0 | 145 | 9232 | 440625.0 | 12313 | 2422688 |
| 8 | NLLSModel (Specialized) | 513.8717948717949 | 1 | 16 | 14917.0 | 1 | 32 |
| 10 | Manifolds | 6343.75 | 1 | 16 | 212500.0 | 1 | 32 |
| 10 | NLLSModel (ManifoldVar) | 8375.0 | 221 | 15856 | 1.423125e6 | 30086 | 9036752 |
| 10 | NLLSModel (Specialized) | 1138.888888888889 | 1 | 16 | 62042.0 | 1 | 32 |
| 13 | Manifolds | 10334.0 | 1 | 16 | 851417.0 | 1 | 32 |
| 13 | NLLSModel (ManifoldVar) | 15875.0 | 365 | 29136 | 6.868166e6 | 85814 | 40757840 |
| 13 | NLLSModel (Specialized) | 3250.0 | 1 | 16 | 616000.0 | 1 | 32 |
| 16 | Manifolds | 19584.0 | 1 | 16 | 2.7745e6 | 1 | 32 |
| 16 | NLLSModel (ManifoldVar) | 27166.0 | 545 | 52240 | 1.5755459e7 | 245753 | 129717920 |
| 16 | NLLSModel (Specialized) | 6604.25 | 1 | 16 | 1.387625e6 | 1 | 32 |
| 20 | Manifolds | 41792.0 | 1 | 16 | 1.0625e7 | 1 | 32 |
| 20 | NLLSModel (ManifoldVar) | 57750.0 | 841 | 94096 | 9.9717666e7 | 599971 | 529841792 |
| 20 | NLLSModel (Specialized) | 15458.0 | 1 | 16 | 7.435125e6 | 1 | 32 |
| 26 | Manifolds | 94167.0 | 1 | 16 | 5.5678e7 | 1 | 32 |
| 26 | NLLSModel (ManifoldVar) | 114833.0 | 1405 | 190960 | 5.29591792e8 | 1827658 | 2578777376 |
| 26 | NLLSModel (Specialized) | 41125.0 | 1 | 16 | 4.2665041e7 | 1 | 32 |
| 32 | Manifolds | 116292.0 | 1 | 16 | 1.9865025e8 | 1 | 32 |
| 32 | NLLSModel (ManifoldVar) | 157417.0 | 2113 | 337936 | 1.5650567505e9 | 4193905 | 7825661216 |
| 32 | NLLSModel (Specialized) | 89875.0 | 1 | 16 | 1.7088125e8 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 3 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 1.0375e-5 |
| 4 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.304265584 |
| 5 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.466816708 |
| 6 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.3494905 |
| 8 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.339262583 |
| 10 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.349296209 |
| 13 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.388763292 |
| 16 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.439916542 |
| 20 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.562251708 |
| 26 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.983117542 |
| 32 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.702797833 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 3 | Manopt (LevenbergMarquardt) | 387000.0 | 4557 | 257840 | 9 | 9.9994e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 3 | SecondOrderOptimization | 5583.0 | 43 | 2912 | 9 | 9.9994e-07 | true | ok | NaN | NaN | grad\_tol |
| 4 | Manopt (LevenbergMarquardt) | 437208.5 | 4709 | 323392 | 5 | 9.9995e-07 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 4 | SecondOrderOptimization | 7312.5 | 43 | 4272 | 5 | 9.9995e-07 | true | ok | NaN | NaN | grad\_tol |
| 5 | Manopt (LevenbergMarquardt) | 617208.0 | 7314 | 599744 | 8 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 5 | SecondOrderOptimization | 25771.0 | 43 | 6592 | 8 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 6 | Manopt (LevenbergMarquardt) | 764562.5 | 8176 | 856880 | 7 | 1.9999e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 6 | SecondOrderOptimization | 82041.5 | 131 | 86560 | 7 | 1.9999e-06 | true | ok | NaN | NaN | grad\_tol |
| 8 | Manopt (LevenbergMarquardt) | 1.1835205e6 | 10563 | 1666336 | 6 | 3.9998e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 8 | SecondOrderOptimization | 259667.0 | 138 | 304928 | 6 | 3.9998e-06 | true | ok | NaN | NaN | grad\_tol |
| 10 | Manopt (LevenbergMarquardt) | 2.602958e6 | 14625 | 3608128 | 6 | 5.9997e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 10 | SecondOrderOptimization | 780833.0 | 138 | 930816 | 6 | 5.9997e-06 | true | ok | NaN | NaN | grad\_tol |
| 13 | Manopt (LevenbergMarquardt) | 8.3208755e6 | 22183 | 9131536 | 6 | 8.9995e-06 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 13 | SecondOrderOptimization | 2.9952915e6 | 138 | 3194032 | 6 | 8.9995e-06 | true | ok | NaN | NaN | rel\_dcost |
| 16 | Manopt (LevenbergMarquardt) | 1.8466875e7 | 31792 | 17833168 | 5 | 1.3999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 16 | SecondOrderOptimization | 9.147083e6 | 193 | 8827456 | 5 | 1.3999e-05 | true | ok | NaN | NaN | grad\_tol |
| 20 | Manopt (LevenbergMarquardt) | 6.77080625e7 | 47409 | 46777968 | 5 | 2.0999e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 20 | SecondOrderOptimization | 3.1895125e7 | 208 | 26530448 | 5 | 2.0999e-05 | true | ok | NaN | NaN | grad\_tol |
| 26 | Manopt (LevenbergMarquardt) | 3.4264075e8 | 79276 | 148127952 | 5 | 3.4998e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 26 | SecondOrderOptimization | 1.71957625e8 | 227 | 97305040 | 5 | 3.4998e-05 | true | ok | NaN | NaN | grad\_tol |
| 32 | Manopt (LevenbergMarquardt) | 1.142234125e9 | 117685 | 319028112 | 5 | 5.2997e-05 | true | ok | NaN | NaN | StopWhenGradientNormLess |
| 32 | SecondOrderOptimization | 6.05181e8 | 227 | 273190592 | 5 | 5.2997e-05 | true | ok | NaN | NaN | grad\_tol |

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
