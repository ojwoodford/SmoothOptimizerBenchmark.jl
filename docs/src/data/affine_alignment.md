# Benchmark Results: Dense Affine Alignment

- **Category**: small_dense
- **Scaling Metric**: Dimension n
- **Optimizer Target Model**: Standalone
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T22:51:05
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
| 1 | JuMP | 1059.2105263157894 | 1 | 16 | 2370.3333333333335 | 1 | 32 |
| 1 | NLLSModel | 136.18048780487806 | 1 | 16 | 169.4214876033058 | 1 | 32 |
| 1 | Standalone | 104.05820105820106 | 1 | 16 | 324.56140350877195 | 1 | 32 |
| 2 | JuMP | 5677.0 | 1 | 16 | 13125.0 | 1 | 32 |
| 2 | NLLSModel | 169.13815789473685 | 1 | 16 | 396.2352941176471 | 1 | 32 |
| 2 | Standalone | 151.96323529411765 | 1 | 16 | 633.0645161290323 | 1 | 32 |
| 3 | JuMP | 16750.0 | 1 | 16 | 41833.0 | 1 | 32 |
| 3 | NLLSModel | 270.15384615384613 | 1 | 16 | 1138.888888888889 | 1 | 32 |
| 3 | Standalone | 239.82558139534885 | 1 | 16 | 1482.142857142857 | 1 | 32 |
| 4 | JuMP | 37417.0 | 1 | 16 | 98875.0 | 1 | 32 |
| 4 | NLLSModel | 395.4561403508772 | 1 | 16 | 1920.4545454545455 | 1 | 32 |
| 4 | Standalone | 346.49122807017545 | 1 | 16 | 3291.6666666666665 | 1 | 32 |
| 6 | JuMP | 117125.0 | 1 | 16 | 554791.0 | 1 | 32 |
| 6 | NLLSModel | 804.0 | 1 | 16 | 9597.333333333334 | 1 | 32 |
| 6 | Standalone | 794.8461538461538 | 1 | 16 | 16959.0 | 1 | 32 |
| 8 | JuMP | 272959.0 | 1 | 16 | 1.333375e6 | 1 | 32 |
| 8 | NLLSModel | 756.9166666666666 | 1 | 16 | 30208.0 | 1 | 32 |
| 8 | Standalone | 1175.888888888889 | 1 | 16 | 57916.0 | 1 | 32 |
| 12 | JuMP | 929875.0 | 1 | 16 | 6.228458e6 | 1 | 32 |
| 12 | NLLSModel | 1235.142857142857 | 1 | 16 | 194333.0 | 1 | 32 |
| 12 | Standalone | 3875.0 | 1 | 16 | 210459.0 | 1 | 32 |
| 16 | JuMP | 2.215708e6 | 1 | 16 | 1.9031167e7 | 1 | 32 |
| 16 | NLLSModel | 1962.090909090909 | 1 | 16 | 1.242792e6 | 1 | 32 |
| 16 | Standalone | 8138.666666666667 | 1 | 16 | 667333.0 | 1 | 32 |
| 20 | NLLSModel | 3417.0 | 1 | 16 | 3.018542e6 | 1 | 32 |
| 20 | Standalone | 16291.0 | 1 | 16 | 1.852666e6 | 1 | 32 |
| 24 | NLLSModel | 4583.0 | 1 | 16 | 1.200675e7 | 1 | 32 |
| 24 | Standalone | 27750.0 | 1 | 16 | 4.545625e6 | 1 | 32 |
| 28 | NLLSModel | 7500.0 | 1 | 16 | 3.2124333e7 | 1 | 32 |
| 28 | Standalone | 46167.0 | 1 | 16 | 1.0714166e7 | 1 | 32 |
| 32 | NLLSModel | 9792.0 | 1 | 16 | 8.1116583e7 | 1 | 32 |
| 32 | Standalone | 68334.0 | 1 | 16 | 4.108975e7 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommendations are pinned: computed before this run (`data/pinned_recommendations.toml`), not asked again. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 1 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 5.7625e-5 |
| 2 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 7.5542e-5 |
| 3 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 2.8833e-5 |
| 4 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.501080792 |
| 6 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.000300208 |
| 8 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.018543417 |
| 12 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.001354375 |
| 16 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.012744833 |
| 20 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.020008375 |
| 24 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.058115833 |
| 28 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.13859025 |
| 32 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.229628208 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 1 | CaNNOLeS | 11000.0 | 173 | 9936 | 1 | 2.9582e-31 | true | ok | NaN | NaN | first\_order |
| 1 | Ipopt | 453833.0 | 285 | 13840 | 1 | 2.4652e-32 | true | ok | NaN | NaN | first\_order |
| 1 | JSOSolvers | 6604.5 | 102 | 4896 | 1 | 5.9165e-31 | true | ok | NaN | NaN | first\_order |
| 1 | LeastSquaresOptim | 3083.0 | 49 | 2224 | 2 | 2.4652e-32 | true | ok | NaN | NaN | converged |
| 1 | MadNLP | 288604.5 | 486 | 37472 | 1 | 2.4652e-32 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1 | NonlinearSolve | 6125.0 | 83 | 153904 | 3 | 2.9582e-31 | true | ok | NaN | NaN | Success |
| 1 | Optim | 5271.0 | 61 | 3792 | 1 | 2.4652e-32 | true | ok | NaN | NaN | converged |
| 1 | SecondOrderOptimization | 2312.5 | 48 | 2640 | 1 | 2.4652e-32 | true | ok | NaN | NaN | grad\_tol |
| 2 | CaNNOLeS | 42729.5 | 183 | 23264 | 3 | 1.5681e-21 | true | ok | NaN | NaN | first\_order |
| 2 | Ipopt | 642771.0 | 402 | 24224 | 3 | 1.7746e-21 | true | ok | NaN | NaN | first\_order |
| 2 | JSOSolvers | 90125.0 | 327 | 27296 | 5 | 1.8465e-26 | true | ok | NaN | NaN | first\_order |
| 2 | LeastSquaresOptim | 7791.0 | 75 | 4448 | 4 | 1.2819e-30 | true | ok | NaN | NaN | converged |
| 2 | MadNLP | 316771.0 | 520 | 42240 | 3 | 5.1040e-21 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2 | NonlinearSolve | 17521.0 | 123 | 267440 | 5 | 1.6763e-30 | true | ok | NaN | NaN | Success |
| 2 | Optim | 21854.5 | 115 | 14832 | 3 | 1.5681e-21 | true | ok | NaN | NaN | converged |
| 2 | SecondOrderOptimization | 4792.0 | 48 | 4384 | 3 | 1.5681e-21 | true | ok | NaN | NaN | grad\_tol |
| 3 | CaNNOLeS | 116166.0 | 195 | 58512 | 3 | 4.0027e-20 | true | ok | NaN | NaN | first\_order |
| 3 | Ipopt | 914375.0 | 403 | 34576 | 3 | 2.9303e-19 | true | ok | NaN | NaN | first\_order |
| 3 | JSOSolvers | 5.4629292e7 | 37570 | 2149984 | 5 | 3.2338e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 3 | LeastSquaresOptim | 14459.0 | 75 | 6864 | 4 | 4.5360e-30 | true | ok | NaN | NaN | converged |
| 3 | MadNLP | 407208.5 | 520 | 49040 | 3 | 5.8727e-20 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 3 | NonlinearSolve | 46042.0 | 134 | 295664 | 5 | 5.4234e-30 | true | ok | NaN | NaN | Success |
| 3 | Optim | 50041.5 | 118 | 32208 | 3 | 4.0027e-20 | true | ok | NaN | NaN | converged |
| 3 | SecondOrderOptimization | 9333.5 | 48 | 9520 | 3 | 4.0027e-20 | true | ok | NaN | NaN | grad\_tol |
| 4 | CaNNOLeS | 251812.5 | 208 | 110928 | 3 | 1.3283e-17 | true | ok | NaN | NaN | first\_order |
| 4 | Ipopt | 1.7402915e6 | 461 | 51568 | 4 | 2.0897e-27 | true | ok | NaN | NaN | first\_order |
| 4 | JSOSolvers | 895208.0 | 763 | 137536 | 6 | 5.1930e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 4 | LeastSquaresOptim | 28291.5 | 76 | 11248 | 4 | 1.2720e-29 | true | ok | NaN | NaN | converged |
| 4 | MadNLP | 689833.5 | 538 | 62528 | 4 | 1.6717e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4 | NonlinearSolve | 76562.5 | 221 | 139408 | 11 | 9.9594e-30 | true | ok | NaN | NaN | Success |
| 4 | Optim | 155812.5 | 159 | 86736 | 4 | 1.0255e-29 | true | ok | NaN | NaN | converged |
| 4 | SecondOrderOptimization | 49541.5 | 781 | 82944 | 4 | 1.4594e-29 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 6 | CaNNOLeS | 813396.0 | 208 | 327696 | 3 | 2.8826e-17 | true | ok | NaN | NaN | first\_order |
| 6 | Ipopt | 6.0724995e6 | 465 | 96912 | 4 | 1.2503e-28 | true | ok | NaN | NaN | first\_order |
| 6 | JSOSolvers | 2.6567295e6 | 472 | 245664 | 6 | 2.6670e-18 | true | ok | NaN | NaN | first\_order |
| 6 | LeastSquaresOptim | 123354.0 | 76 | 27696 | 4 | 3.5104e-29 | true | ok | NaN | NaN | converged |
| 6 | MadNLP | 2.6533955e6 | 546 | 111056 | 4 | 2.2206e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 6 | NonlinearSolve | 352937.5 | 221 | 527872 | 11 | 3.1554e-29 | true | ok | NaN | NaN | Success |
| 6 | Optim | 749812.0 | 163 | 263136 | 4 | 3.1160e-29 | true | ok | NaN | NaN | converged |
| 6 | SecondOrderOptimization | 151354.0 | 1061 | 276784 | 4 | 3.1949e-29 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 8 | CaNNOLeS | 2.423208e6 | 245 | 844976 | 4 | 9.1113e-29 | true | ok | NaN | NaN | first\_order |
| 8 | Ipopt | 1.5934354e7 | 515 | 151600 | 4 | 1.2614e-27 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers | 6.8310415e6 | 724 | 445664 | 7 | 3.6406e-18 | true | ok | NaN | NaN | first\_order |
| 8 | LeastSquaresOptim | 393479.5 | 78 | 70384 | 4 | 1.0019e-28 | true | ok | NaN | NaN | converged |
| 8 | MadNLP | 7.068875e6 | 577 | 219024 | 5 | 9.1025e-22 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8 | NonlinearSolve | 1.145229e6 | 229 | 1669248 | 11 | 1.1360e-28 | true | ok | NaN | NaN | Success |
| 8 | Optim | 2.026479e6 | 163 | 764640 | 4 | 1.0334e-28 | true | ok | NaN | NaN | converged |
| 8 | SecondOrderOptimization | 462229.5 | 1326 | 757712 | 4 | 9.5058e-29 | true | ok | NaN | NaN | step\_size |
| 12 | CaNNOLeS | 9.033146e6 | 250 | 2395136 | 4 | 3.7392e-28 | true | ok | NaN | NaN | first\_order |
| 12 | Ipopt | 7.4520458e7 | 517 | 328752 | 4 | 9.6960e-23 | true | ok | NaN | NaN | first\_order |
| 12 | JSOSolvers | 2.6527833e7 | 882 | 1335840 | 7 | 4.9518e-18 | true | ok | NaN | NaN | first\_order |
| 12 | LeastSquaresOptim | 1.62525e6 | 82 | 241136 | 4 | 3.2186e-28 | true | ok | NaN | NaN | converged |
| 12 | MadNLP | 2.6144292e7 | 560 | 643600 | 4 | 2.0341e-21 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 12 | NonlinearSolve | 4.1097495e6 | 229 | 6971488 | 11 | 3.0134e-28 | true | ok | NaN | NaN | Success |
| 12 | Optim | 1.0842542e7 | 167 | 2845440 | 4 | 3.2974e-28 | true | ok | NaN | NaN | converged |
| 12 | SecondOrderOptimization | 7.4504562e7 | 1846 | 3392944 | 4 | 3.3448e-28 | true | ok | NaN | NaN | step\_size |
| 16 | CaNNOLeS | 2.3564875e7 | 258 | 5160576 | 4 | 8.5197e-28 | true | ok | NaN | NaN | first\_order |
| 16 | Ipopt | 2.25306209e8 | 521 | 540816 | 4 | 8.6479e-24 | true | ok | NaN | NaN | first\_order |
| 16 | JSOSolvers | 9.0670875e7 | 1036 | 2493296 | 7 | 2.0272e-18 | true | ok | NaN | NaN | first\_order |
| 16 | LeastSquaresOptim | 7.117937e6 | 115 | 700144 | 5 | 7.3837e-28 | true | ok | NaN | NaN | converged |
| 16 | MadNLP | 1.172255e8 | 620 | 1647664 | 6 | 8.4408e-28 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16 | NonlinearSolve | 9.5302705e6 | 227 | 19971088 | 8 | 2.3110e-26 | true | ok | NaN | NaN | Success |
| 16 | Optim | 2.99058335e7 | 182 | 8370992 | 4 | 7.6677e-28 | true | ok | NaN | NaN | converged |
| 16 | SecondOrderOptimization | 7.5657958e7 | 2383 | 14883008 | 4 | 8.1095e-28 | true | ok | NaN | NaN | grad\_tol |
| 20 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | LeastSquaresOptim | 1.7351208e7 | 115 | 1561408 | 5 | 1.3537e-27 | true | ok | NaN | NaN | converged |
| 20 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | NonlinearSolve | 2.68108745e7 | 236 | 48876272 | 9 | 1.5840e-27 | true | ok | NaN | NaN | Success |
| 20 | Optim | 6.692375e7 | 182 | 19273520 | 4 | 1.4625e-27 | true | ok | NaN | NaN | converged |
| 20 | SecondOrderOptimization | 9.9147792e7 | 2903 | 33758160 | 4 | 1.5288e-27 | true | ok | NaN | NaN | grad\_tol |
| 24 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | LeastSquaresOptim | 3.21475e7 | 98 | 3542000 | 4 | 3.4868e-27 | true | ok | NaN | NaN | converged |
| 24 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | NonlinearSolve | 5.9393292e7 | 227 | 93247504 | 8 | 6.3488e-27 | true | ok | NaN | NaN | Success |
| 24 | Optim | 1.733471245e8 | 182 | 44851504 | 4 | 3.2943e-27 | true | ok | NaN | NaN | converged |
| 24 | SecondOrderOptimization | 1.57886709e8 | 3421 | 59948224 | 4 | 3.4142e-27 | true | ok | NaN | NaN | step\_size |
| 28 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | LeastSquaresOptim | 9.3877209e7 | 115 | 7936560 | 5 | 5.5015e-27 | true | ok | NaN | NaN | converged |
| 28 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | NonlinearSolve | 1.33249e8 | 236 | 204891376 | 9 | 5.8691e-27 | true | ok | NaN | NaN | Success |
| 28 | Optim | 3.18085313e8 | 182 | 81893680 | 4 | 6.5144e-27 | true | ok | NaN | NaN | converged |
| 28 | SecondOrderOptimization | 1.81633313e8 | 3943 | 147268432 | 4 | 6.5018e-27 | true | ok | NaN | NaN | grad\_tol |
| 32 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | LeastSquaresOptim | 2.75586854e8 | 115 | 9295568 | 5 | 1.0530e-26 | true | ok | NaN | NaN | converged |
| 32 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | NonlinearSolve | 3.12541417e8 | 236 | 318310640 | 9 | 1.0664e-26 | true | ok | NaN | NaN | Success |
| 32 | Optim | 7.032992915e8 | 182 | 138210608 | 4 | 1.1492e-26 | true | ok | NaN | NaN | converged |
| 32 | SecondOrderOptimization | 2.59305667e8 | 4463 | 156759488 | 4 | 1.1409e-26 | true | ok | NaN | NaN | grad\_tol |

---

## Recommendation Followed

What each row other than SecondOrderOptimization's ran of the case's recommendation: its package's method for the recommended iterator where it has one, else its nearest, and the package's option for the recommended linear solve where it offers one, else its default.

| Size | Row | Iterator | Linear Solve |
|:---|:---|:---|:---|
| 1 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 1 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 1 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 1 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 1 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 2 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 2 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 2 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 2 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 2 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 2 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 3 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 3 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 3 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 3 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 3 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 3 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 4 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 4 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 4 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 4 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 4 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 4 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 6 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 6 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 6 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 6 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 6 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 6 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 6 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 8 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 8 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 8 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 8 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 8 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 8 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 12 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 12 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 12 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 12 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 12 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 12 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 12 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 16 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 16 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 16 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 16 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 16 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 16 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 16 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 20 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 20 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 20 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 24 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 24 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 24 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 28 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 28 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 28 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 32 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 32 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
