# Benchmark Results: Dense Multi-dimensional Rosenbrock

- **Category**: small_dense
- **Scaling Metric**: Dimension n
- **Optimizer Target Model**: Standalone
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T18:35:20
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
| 2 | JuMP | 87.51674641148325 | 1 | 16 | 748.4814814814815 | 1 | 32 |
| 2 | NLLSModel | 61.03896103896104 | 1 | 16 | 211.43617021276594 | 1 | 32 |
| 2 | Standalone | 70.37458193979933 | 1 | 16 | 187.2828282828283 | 1 | 32 |
| 3 | JuMP | 89.1798245614035 | 1 | 16 | 1035.45 | 1 | 32 |
| 3 | NLLSModel | 51.4367816091954 | 1 | 16 | 227.64634146341464 | 1 | 32 |
| 3 | Standalone | 74.88461538461539 | 1 | 16 | 268.19718309859155 | 1 | 32 |
| 4 | JuMP | 90.07883817427386 | 1 | 16 | 1437.5 | 1 | 32 |
| 4 | NLLSModel | 53.789731051344745 | 1 | 16 | 299.09589041095893 | 1 | 32 |
| 4 | Standalone | 78.68705035971223 | 1 | 16 | 277.9850746268657 | 1 | 32 |
| 5 | JuMP | 89.01818181818182 | 1 | 16 | 1973.5454545454545 | 1 | 32 |
| 5 | NLLSModel | 56.82749326145552 | 1 | 16 | 353.1311475409836 | 1 | 32 |
| 5 | Standalone | 84.332 | 1 | 16 | 365.1454545454545 | 1 | 32 |
| 6 | JuMP | 91.66818181818182 | 1 | 16 | 2786.375 | 1 | 32 |
| 6 | NLLSModel | 59.712250712250714 | 1 | 16 | 447.45652173913044 | 1 | 32 |
| 6 | Standalone | 87.82572614107883 | 1 | 16 | 422.8723404255319 | 1 | 32 |
| 8 | JuMP | 89.3640350877193 | 1 | 16 | 4433.4 | 1 | 32 |
| 8 | NLLSModel | 68.70234113712375 | 1 | 16 | 623.6875 | 1 | 32 |
| 8 | Standalone | 92.51271186440678 | 1 | 16 | 561.9142857142857 | 1 | 32 |
| 10 | JuMP | 90.53181818181818 | 1 | 16 | 7638.666666666667 | 1 | 32 |
| 10 | NLLSModel | 85.45338983050847 | 1 | 16 | 855.9166666666666 | 1 | 32 |
| 10 | Standalone | 105.52763819095478 | 1 | 16 | 914.7727272727273 | 1 | 32 |
| 14 | JuMP | 93.17129629629629 | 1 | 16 | 28291.0 | 1 | 32 |
| 14 | NLLSModel | 139.50632911392404 | 1 | 16 | 1476.2142857142858 | 1 | 32 |
| 14 | Standalone | 135.6241610738255 | 1 | 16 | 2166.7 | 1 | 32 |
| 18 | JuMP | 95.48611111111111 | 1 | 16 | 46042.0 | 1 | 32 |
| 18 | NLLSModel | 223.8041237113402 | 1 | 16 | 2333.3333333333335 | 1 | 32 |
| 18 | Standalone | 180.05357142857142 | 1 | 16 | 4191.8 | 1 | 32 |
| 22 | JuMP | 94.69856459330144 | 1 | 16 | 98583.0 | 1 | 32 |
| 22 | NLLSModel | 330.1384615384615 | 1 | 16 | 3395.8333333333335 | 1 | 32 |
| 22 | Standalone | 233.4318181818182 | 1 | 16 | 8319.666666666666 | 1 | 32 |
| 26 | JuMP | 97.29064039408867 | 1 | 16 | 137916.0 | 1 | 32 |
| 26 | NLLSModel | 441.48936170212767 | 1 | 16 | 4616.6 | 1 | 32 |
| 26 | Standalone | 293.4782608695652 | 1 | 16 | 13667.0 | 1 | 32 |
| 32 | JuMP | 99.75369458128078 | 1 | 16 | 273584.0 | 1 | 32 |
| 32 | NLLSModel | 654.5483870967741 | 1 | 16 | 6833.333333333333 | 1 | 32 |
| 32 | Standalone | 421.40909090909093 | 1 | 16 | 24500.0 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommendations are pinned: computed before this run (`data/pinned_recommendations.toml`), not asked again. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 2 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 6.0791e-5 |
| 3 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 9.0875e-5 |
| 4 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 2.4375e-5 |
| 5 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 1.7625e-5 |
| 6 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 5.1e-5 |
| 8 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 5.5458e-5 |
| 10 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 2.0584e-5 |
| 14 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 2.6625e-5 |
| 18 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 5.4667e-5 |
| 22 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 5.2459e-5 |
| 26 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 8.1916e-5 |
| 32 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 0.000237958 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 2 | CaNNOLeS | 10833.0 | 183 | 9216 | 4 | 1.6189e-25 | true | ok | NaN | NaN | first\_order |
| 2 | Ipopt | 572833.0 | 449 | 20192 | 4 | 5.6283e-21 | true | ok | NaN | NaN | first\_order |
| 2 | JSOSolvers | 11083.5 | 199 | 7936 | 5 | 5.4531e-18 | true | ok | NaN | NaN | first\_order |
| 2 | LeastSquaresOptim | 5063.0 | 88 | 3728 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 2 | MadNLP | 287250.5 | 554 | 40992 | 5 | 2.3252e-19 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2 | NonlinearSolve | 8749.5 | 143 | 306224 | 6 | 4.9612e-30 | true | ok | NaN | NaN | Success |
| 2 | Optim | 10375.0 | 142 | 9184 | 4 | 1.6182e-25 | true | ok | NaN | NaN | converged |
| 2 | SecondOrderOptimization | 5541.0 | 147 | 7376 | 4 | 1.6182e-25 | true | ok | NaN | NaN | grad\_tol |
| 3 | CaNNOLeS | 12459.0 | 183 | 11152 | 4 | 3.9658e-21 | true | ok | NaN | NaN | first\_order |
| 3 | Ipopt | 587333.5 | 450 | 21600 | 4 | 5.1672e-21 | true | ok | NaN | NaN | first\_order |
| 3 | JSOSolvers | 14917.0 | 234 | 10944 | 5 | 3.7634e-27 | true | ok | NaN | NaN | first\_order |
| 3 | LeastSquaresOptim | 6000.0 | 88 | 3904 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 3 | MadNLP | 281520.5 | 587 | 41920 | 5 | 0.0000e+00 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 3 | NonlinearSolve | 19312.5 | 163 | 360096 | 7 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 3 | Optim | 15000.0 | 142 | 10944 | 4 | 3.9658e-21 | true | ok | NaN | NaN | converged |
| 3 | SecondOrderOptimization | 5354.5 | 147 | 8096 | 4 | 3.9658e-21 | true | ok | NaN | NaN | grad\_tol |
| 4 | CaNNOLeS | 14125.0 | 183 | 13792 | 4 | 3.9389e-19 | true | ok | NaN | NaN | first\_order |
| 4 | Ipopt | 601979.0 | 451 | 23440 | 4 | 2.1071e-19 | true | ok | NaN | NaN | first\_order |
| 4 | JSOSolvers | 17708.0 | 256 | 14032 | 6 | 4.6487e-19 | true | ok | NaN | NaN | first\_order |
| 4 | LeastSquaresOptim | 6395.5 | 88 | 4416 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 4 | MadNLP | 284500.0 | 592 | 42992 | 5 | 1.4347e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4 | NonlinearSolve | 19771.0 | 163 | 364752 | 7 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 4 | Optim | 18937.5 | 173 | 15696 | 4 | 1.0934e-19 | true | ok | NaN | NaN | converged |
| 4 | SecondOrderOptimization | 5666.0 | 147 | 9552 | 4 | 3.9389e-19 | true | ok | NaN | NaN | grad\_tol |
| 5 | CaNNOLeS | 16083.0 | 183 | 16720 | 4 | 5.9917e-18 | true | ok | NaN | NaN | first\_order |
| 5 | Ipopt | 596000.0 | 451 | 25232 | 4 | 5.8004e-19 | true | ok | NaN | NaN | first\_order |
| 5 | JSOSolvers | 24291.0 | 301 | 18848 | 6 | 1.2827e-24 | true | ok | NaN | NaN | first\_order |
| 5 | LeastSquaresOptim | 7479.5 | 88 | 4624 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 5 | MadNLP | 296125.0 | 609 | 44672 | 6 | 4.2993e-31 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 5 | NonlinearSolve | 24500.0 | 163 | 369472 | 7 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 5 | Optim | 22791.5 | 183 | 19216 | 4 | 4.0699e-21 | true | ok | NaN | NaN | converged |
| 5 | SecondOrderOptimization | 7270.5 | 147 | 10768 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 6 | CaNNOLeS | 18625.0 | 183 | 20528 | 4 | 3.7251e-17 | true | ok | NaN | NaN | first\_order |
| 6 | Ipopt | 624041.5 | 451 | 27232 | 4 | 2.2659e-18 | true | ok | NaN | NaN | first\_order |
| 6 | JSOSolvers | 26562.5 | 298 | 22272 | 6 | 5.4384e-20 | true | ok | NaN | NaN | first\_order |
| 6 | LeastSquaresOptim | 8187.5 | 88 | 5216 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 6 | MadNLP | 303917.0 | 607 | 45328 | 5 | 9.8329e-24 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 6 | NonlinearSolve | 34979.5 | 203 | 482304 | 8 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 6 | Optim | 26208.0 | 183 | 23536 | 4 | 3.7581e-19 | true | ok | NaN | NaN | converged |
| 6 | SecondOrderOptimization | 8270.5 | 147 | 12816 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 8 | CaNNOLeS | 28146.0 | 187 | 30448 | 5 | 0.0000e+00 | true | ok | NaN | NaN | first\_order |
| 8 | Ipopt | 766229.0 | 508 | 38624 | 5 | 0.0000e+00 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers | 163791.0 | 640 | 60464 | 6 | 4.1070e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 8 | LeastSquaresOptim | 9750.0 | 88 | 6176 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 8 | MadNLP | 321416.5 | 616 | 51280 | 5 | 4.9302e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8 | NonlinearSolve | 36729.5 | 200 | 449328 | 8 | 1.4794e-28 | true | ok | NaN | NaN | Success |
| 8 | Optim | 44145.5 | 215 | 38720 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 8 | SecondOrderOptimization | 10812.5 | 147 | 16896 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 10 | CaNNOLeS | 38041.5 | 187 | 42240 | 5 | 0.0000e+00 | true | ok | NaN | NaN | first\_order |
| 10 | Ipopt | 836604.0 | 508 | 46976 | 5 | 0.0000e+00 | true | ok | NaN | NaN | first\_order |
| 10 | JSOSolvers | 172209.0 | 654 | 77824 | 6 | 3.1212e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 10 | LeastSquaresOptim | 13229.0 | 88 | 7312 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 10 | MadNLP | 400208.5 | 691 | 60592 | 8 | 5.2546e-25 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 10 | NonlinearSolve | 58333.5 | 222 | 537856 | 9 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 10 | Optim | 59354.5 | 225 | 53792 | 5 | 1.5587e-28 | true | ok | NaN | NaN | converged |
| 10 | SecondOrderOptimization | 13500.0 | 147 | 22912 | 5 | 0.0000e+00 | true | ok | NaN | NaN | step\_size |
| 14 | CaNNOLeS | 65083.0 | 199 | 73280 | 5 | 1.3174e-30 | true | ok | NaN | NaN | first\_order |
| 14 | Ipopt | 1.155271e6 | 525 | 70560 | 5 | 2.4918e-30 | true | ok | NaN | NaN | first\_order |
| 14 | JSOSolvers | 87583.5 | 390 | 99072 | 7 | 6.9868e-19 | true | ok | NaN | NaN | first\_order |
| 14 | LeastSquaresOptim | 29083.0 | 101 | 10752 | 6 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 14 | MadNLP | 604042.0 | 691 | 68608 | 8 | 2.5028e-20 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 14 | NonlinearSolve | 209479.0 | 398 | 1165952 | 15 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 14 | Optim | 99583.5 | 225 | 80752 | 5 | 6.0723e-24 | true | ok | NaN | NaN | converged |
| 14 | SecondOrderOptimization | 21833.0 | 147 | 35632 | 5 | 1.3174e-30 | true | ok | NaN | NaN | grad\_tol |
| 18 | CaNNOLeS | 104562.5 | 205 | 126704 | 5 | 6.8473e-30 | true | ok | NaN | NaN | first\_order |
| 18 | Ipopt | 1.5412505e6 | 527 | 108592 | 5 | 5.3613e-30 | true | ok | NaN | NaN | first\_order |
| 18 | JSOSolvers | 271375.0 | 704 | 196736 | 7 | 3.0513e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 18 | LeastSquaresOptim | 49896.0 | 102 | 14592 | 6 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 18 | MadNLP | 885333.0 | 747 | 81264 | 9 | 1.9085e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 18 | NonlinearSolve | 130625.0 | 253 | 203392 | 8 | 1.7118e-30 | true | ok | NaN | NaN | Success |
| 18 | Optim | 155687.5 | 251 | 127168 | 5 | 2.7030e-21 | true | ok | NaN | NaN | converged |
| 18 | SecondOrderOptimization | 42562.5 | 165 | 72032 | 6 | 2.1916e-25 | true | ok | NaN | NaN | grad\_tol |
| 22 | CaNNOLeS | 157458.5 | 234 | 169264 | 5 | 2.0693e-29 | true | ok | NaN | NaN | first\_order |
| 22 | Ipopt | 2.112896e6 | 574 | 141088 | 5 | 3.5223e-29 | true | ok | NaN | NaN | first\_order |
| 22 | JSOSolvers | 362333.0 | 806 | 258480 | 7 | 1.1930e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 22 | LeastSquaresOptim | 89187.5 | 108 | 18016 | 7 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 22 | MadNLP | 1.3896455e6 | 730 | 92624 | 8 | 1.5438e-20 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 22 | NonlinearSolve | 355062.5 | 331 | 369824 | 13 | 1.4772e-28 | true | ok | NaN | NaN | Success |
| 22 | Optim | 235208.5 | 251 | 161856 | 5 | 1.3762e-19 | true | ok | NaN | NaN | converged |
| 22 | SecondOrderOptimization | 57250.0 | 167 | 93712 | 6 | 5.2314e-24 | true | ok | NaN | NaN | grad\_tol |
| 26 | CaNNOLeS | 221063.0 | 240 | 244880 | 5 | 7.2901e-29 | true | ok | NaN | NaN | first\_order |
| 26 | Ipopt | 2.802208e6 | 574 | 192608 | 5 | 2.3308e-28 | true | ok | NaN | NaN | first\_order |
| 26 | JSOSolvers | 494167.0 | 897 | 434160 | 8 | 7.2530e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 26 | LeastSquaresOptim | 140250.0 | 108 | 23104 | 7 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 26 | MadNLP | 1.789667e6 | 687 | 109648 | 9 | 1.9990e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 26 | NonlinearSolve | 546271.0 | 331 | 566272 | 13 | 5.4963e-27 | true | ok | NaN | NaN | Success |
| 26 | Optim | 331562.5 | 293 | 265232 | 5 | 1.1437e-20 | true | ok | NaN | NaN | converged |
| 26 | SecondOrderOptimization | 76896.0 | 167 | 134848 | 6 | 8.0256e-23 | true | ok | NaN | NaN | grad\_tol |
| 32 | CaNNOLeS | 342854.5 | 245 | 362080 | 5 | 2.2626e-28 | true | ok | NaN | NaN | first\_order |
| 32 | Ipopt | 4.1819995e6 | 574 | 289152 | 5 | 8.2823e-28 | true | ok | NaN | NaN | first\_order |
| 32 | JSOSolvers | 716458.0 | 844 | 636096 | 7 | 7.7107e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 32 | LeastSquaresOptim | 252792.0 | 108 | 30880 | 7 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 32 | MadNLP | 3.126562e6 | 701 | 144208 | 9 | 0.0000e+00 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32 | NonlinearSolve | 979958.5 | 339 | 888304 | 14 | 9.0379e-28 | true | ok | NaN | NaN | Success |
| 32 | Optim | 523688.0 | 305 | 366080 | 5 | 6.7447e-21 | true | ok | NaN | NaN | converged |
| 32 | SecondOrderOptimization | 114479.0 | 167 | 180080 | 6 | 1.8370e-21 | true | ok | NaN | NaN | grad\_tol |

---

## Recommendation Followed

What each row other than SecondOrderOptimization's ran of the case's recommendation: its package's method for the recommended iterator where it has one, else its nearest, and the package's option for the recommended linear solve where it offers one, else its default.

| Size | Row | Iterator | Linear Solve |
|:---|:---|:---|:---|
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
| 4 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 4 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 5 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 5 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 5 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 5 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 5 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 5 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 5 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 6 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 6 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 6 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 6 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 6 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 6 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 6 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 8 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 8 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 8 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 8 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 8 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 8 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 10 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 10 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 10 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 10 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 10 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 10 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 14 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 14 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 14 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 14 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 14 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 14 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 14 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 18 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 18 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 18 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 18 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 18 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 18 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 18 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 22 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 22 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 22 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 22 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 22 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 22 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 22 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 26 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 26 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 26 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 26 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 26 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 26 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 26 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 32 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 32 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 32 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 32 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 32 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 32 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
