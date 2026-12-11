# Benchmark Results: Dense Affine Alignment

- **Category**: small_dense
- **Scaling Metric**: Dimension n
- **Optimizer Target Model**: Standalone
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-08T09:35:09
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
| 1 | JuMP | 750.0 | 2 | 32 | 2083.0 | 5 | 128 |
| 1 | NLLSModel | 112.20746887966806 | 1 | 16 | 153.49264705882354 | 1 | 32 |
| 1 | Standalone | 87.13692946058092 | 1 | 16 | 293.6507936507937 | 1 | 32 |
| 2 | JuMP | 690.8709677419355 | 2 | 32 | 5302.0 | 5 | 128 |
| 2 | NLLSModel | 151.7709497206704 | 1 | 16 | 380.4074074074074 | 1 | 32 |
| 2 | Standalone | 137.9240506329114 | 1 | 16 | 613.9705882352941 | 1 | 32 |
| 3 | JuMP | 708.3225806451613 | 2 | 32 | 30834.0 | 5 | 128 |
| 3 | NLLSModel | 232.5 | 1 | 16 | 1118.421052631579 | 1 | 32 |
| 3 | Standalone | 216.14583333333334 | 1 | 16 | 1461.357142857143 | 1 | 32 |
| 4 | JuMP | 669.3548387096774 | 2 | 32 | 64208.0 | 5 | 128 |
| 4 | NLLSModel | 359.27868852459017 | 1 | 16 | 2923.5 | 1 | 32 |
| 4 | Standalone | 326.1551724137931 | 1 | 16 | 3220.285714285714 | 1 | 32 |
| 6 | JuMP | 675.0 | 2 | 32 | 441125.0 | 5 | 128 |
| 6 | NLLSModel | 775.6538461538462 | 1 | 16 | 9834.0 | 1 | 32 |
| 6 | Standalone | 808.32 | 1 | 16 | 16500.0 | 1 | 32 |
| 8 | JuMP | 697.2333333333333 | 2 | 32 | 1.6075e6 | 5 | 128 |
| 8 | NLLSModel | 1055.0714285714287 | 1 | 16 | 30375.0 | 1 | 32 |
| 8 | Standalone | 1100.8947368421052 | 1 | 16 | 56833.0 | 1 | 32 |
| 12 | JuMP | 728.4074074074074 | 2 | 32 | 1.1000625e7 | 5 | 128 |
| 12 | NLLSModel | 1230.4117647058824 | 1 | 16 | 194000.0 | 1 | 32 |
| 12 | Standalone | 4033.4 | 1 | 16 | 201792.0 | 1 | 32 |
| 16 | JuMP | 917.0 | 2 | 32 | 5.773775e7 | 5 | 128 |
| 16 | NLLSModel | 1893.909090909091 | 1 | 16 | 938250.0 | 1 | 32 |
| 16 | Standalone | 8138.666666666667 | 1 | 16 | 672166.0 | 1 | 32 |
| 20 | NLLSModel | 3375.0 | 1 | 16 | 3.257666e6 | 1 | 32 |
| 20 | Standalone | 17458.0 | 1 | 16 | 5.707583e6 | 1 | 32 |
| 24 | NLLSModel | 22958.0 | 1 | 16 | 1.3628125e7 | 1 | 32 |
| 24 | Standalone | 27375.0 | 1 | 16 | 4.768125e6 | 1 | 32 |
| 28 | NLLSModel | 7167.0 | 1 | 16 | 3.3443083e7 | 1 | 32 |
| 28 | Standalone | 46375.0 | 1 | 16 | 1.057425e7 | 1 | 32 |
| 32 | NLLSModel | 10291.0 | 1 | 16 | 8.3491916e7 | 1 | 32 |
| 32 | Standalone | 68333.0 | 1 | 16 | 4.1005333e7 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 1 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 4.6084e-5 |
| 2 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 6.025e-5 |
| 3 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 1.6833e-5 |
| 4 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.030286375 |
| 6 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.000228917 |
| 8 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.000191459 |
| 12 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.001249708 |
| 16 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.012476584 |
| 20 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.03004025 |
| 24 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.072561625 |
| 28 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.146433375 |
| 32 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.282588 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 1 | CaNNOLeS | 11458.0 | 170 | 9968 | 1 | 2.9582e-31 | true | ok | NaN | NaN | first\_order |
| 1 | Ipopt | 456167.0 | 286 | 14080 | 1 | 2.4652e-32 | true | ok | NaN | NaN | first\_order |
| 1 | JSOSolvers (tron) | 10750.0 | 134 | 7024 | 1 | 2.4652e-32 | true | ok | NaN | NaN | first\_order |
| 1 | JSOSolvers (trunk) | 5708.0 | 68 | 3376 | 1 | 5.9165e-31 | true | ok | NaN | NaN | first\_order |
| 1 | LeastSquaresOptim (Dogleg) | 3084.0 | 49 | 2224 | 2 | 2.4652e-32 | true | ok | NaN | NaN | converged |
| 1 | LeastSquaresOptim (LM) | 5167.0 | 43 | 1824 | 6 | 6.0461e-27 | true | ok | NaN | NaN | converged |
| 1 | MadNLP | 253937.5 | 426 | 29344 | 1 | 2.4652e-32 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1 | NonlinearSolve (LM) | 29750.0 | 238 | 18512 | 8 | 1.4046e-27 | true | ok | NaN | NaN | Success |
| 1 | NonlinearSolve (TrustRegion) | 13583.0 | 83 | 153904 | 3 | 2.9582e-31 | true | ok | NaN | NaN | Success |
| 1 | Optim (Newton) | 4875.0 | 51 | 2672 | 1 | 2.4652e-32 | true | ok | NaN | NaN | converged |
| 1 | Optim (NewtonTrustRegion) | 5146.0 | 61 | 3792 | 1 | 2.4652e-32 | true | ok | NaN | NaN | converged |
| 1 | SecondOrderOptimization | 2375.0 | 47 | 2576 | 1 | 2.4652e-32 | true | ok | NaN | NaN | grad\_tol |
| 2 | CaNNOLeS | 38125.0 | 177 | 30208 | 3 | 1.5681e-21 | true | ok | NaN | NaN | first\_order |
| 2 | Ipopt | 696396.0 | 400 | 26064 | 3 | 1.7745e-21 | true | ok | NaN | NaN | first\_order |
| 2 | JSOSolvers (tron) | 81729.0 | 183 | 10624 | 4 | 3.9099e-17 | true | ok | NaN | NaN | small\_residual |
| 2 | JSOSolvers (trunk) | 74645.5 | 117 | 6656 | 5 | 1.8468e-26 | true | ok | NaN | NaN | first\_order |
| 2 | LeastSquaresOptim (Dogleg) | 8146.0 | 75 | 4448 | 4 | 1.2819e-30 | true | ok | NaN | NaN | converged |
| 2 | LeastSquaresOptim (LM) | 8792.0 | 43 | 2352 | 6 | 7.7875e-26 | true | ok | NaN | NaN | converged |
| 2 | MadNLP | 283083.5 | 442 | 32960 | 3 | 5.1040e-21 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2 | NonlinearSolve (LM) | 49083.0 | 238 | 30384 | 8 | 3.0007e-26 | true | ok | NaN | NaN | Success |
| 2 | NonlinearSolve (TrustRegion) | 31604.5 | 123 | 267440 | 5 | 1.6763e-30 | true | ok | NaN | NaN | Success |
| 2 | Optim (Newton) | 10625.0 | 77 | 4304 | 3 | 1.5681e-21 | true | ok | NaN | NaN | converged |
| 2 | Optim (NewtonTrustRegion) | 22459.0 | 115 | 14832 | 3 | 1.5681e-21 | true | ok | NaN | NaN | converged |
| 2 | SecondOrderOptimization | 4708.5 | 47 | 4320 | 3 | 1.5681e-21 | true | ok | NaN | NaN | grad\_tol |
| 3 | CaNNOLeS | 121354.5 | 196 | 98368 | 3 | 4.0027e-20 | true | ok | NaN | NaN | first\_order |
| 3 | Ipopt | 1.3107505e6 | 403 | 44224 | 3 | 2.9303e-19 | true | ok | NaN | NaN | first\_order |
| 3 | JSOSolvers (tron) | 888895.5 | 374 | 21904 | 6 | 1.3728e-17 | true | ok | NaN | NaN | small\_residual |
| 3 | JSOSolvers (trunk) | 5.5344084e7 | 37341 | 2104768 | 5 | 3.2338e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 3 | LeastSquaresOptim (Dogleg) | 15271.0 | 75 | 6864 | 4 | 4.5360e-30 | true | ok | NaN | NaN | converged |
| 3 | LeastSquaresOptim (LM) | 16875.0 | 43 | 3712 | 6 | 4.6109e-25 | true | ok | NaN | NaN | converged |
| 3 | MadNLP | 379271.0 | 442 | 42304 | 3 | 5.8727e-20 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 3 | NonlinearSolve (LM) | 103979.0 | 251 | 70688 | 9 | 1.0401e-26 | true | ok | NaN | NaN | Success |
| 3 | NonlinearSolve (TrustRegion) | 47666.5 | 134 | 295664 | 5 | 5.4234e-30 | true | ok | NaN | NaN | Success |
| 3 | Optim (Newton) | 15813.0 | 77 | 6560 | 3 | 4.0026e-20 | true | ok | NaN | NaN | converged |
| 3 | Optim (NewtonTrustRegion) | 52791.5 | 118 | 32208 | 3 | 4.0027e-20 | true | ok | NaN | NaN | converged |
| 3 | SecondOrderOptimization | 9062.5 | 47 | 9456 | 3 | 4.0027e-20 | true | ok | NaN | NaN | grad\_tol |
| 4 | CaNNOLeS | 309166.0 | 206 | 262160 | 3 | 1.3283e-17 | true | ok | NaN | NaN | first\_order |
| 4 | Ipopt | 4.121771e6 | 460 | 80880 | 4 | 2.0539e-27 | true | ok | NaN | NaN | first\_order |
| 4 | JSOSolvers (tron) | 3.268937e6 | 406 | 26048 | 5 | 2.6585e-17 | true | ok | NaN | NaN | small\_residual |
| 4 | JSOSolvers (trunk) | 1.227709e6 | 421 | 30832 | 6 | 5.1931e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 4 | LeastSquaresOptim (Dogleg) | 30250.0 | 76 | 11248 | 4 | 1.2720e-29 | true | ok | NaN | NaN | converged |
| 4 | LeastSquaresOptim (LM) | 41812.5 | 48 | 6752 | 7 | 8.9717e-27 | true | ok | NaN | NaN | converged |
| 4 | MadNLP | 686666.5 | 451 | 63664 | 4 | 1.6731e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4 | NonlinearSolve (LM) | 940521.0 | 1313 | 960048 | 116 | 6.1913e-26 | true | ok | NaN | NaN | StalledSuccess |
| 4 | NonlinearSolve (TrustRegion) | 85625.5 | 221 | 139408 | 11 | 9.9594e-30 | true | ok | NaN | NaN | Success |
| 4 | Optim (Newton) | 33520.5 | 92 | 12240 | 4 | 1.2622e-29 | true | ok | NaN | NaN | converged |
| 4 | Optim (NewtonTrustRegion) | 164916.5 | 159 | 86736 | 4 | 1.0255e-29 | true | ok | NaN | NaN | converged |
| 4 | SecondOrderOptimization | 54271.0 | 780 | 82816 | 4 | 1.4594e-29 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 6 | CaNNOLeS | 1.4965625e6 | 210 | 1294096 | 3 | 2.8826e-17 | true | ok | NaN | NaN | first\_order |
| 6 | Ipopt | 3.71600205e7 | 468 | 293840 | 4 | 1.4594e-28 | true | ok | NaN | NaN | first\_order |
| 6 | JSOSolvers (tron) | 4.6892915e6 | 231 | 25776 | 4 | 2.4899e-17 | true | ok | NaN | NaN | small\_residual |
| 6 | JSOSolvers (trunk) | 3.6310835e6 | 149 | 17888 | 6 | 2.6670e-18 | true | ok | NaN | NaN | first\_order |
| 6 | LeastSquaresOptim (Dogleg) | 119354.0 | 76 | 27696 | 4 | 3.5104e-29 | true | ok | NaN | NaN | converged |
| 6 | LeastSquaresOptim (LM) | 156396.0 | 44 | 19136 | 6 | 8.1515e-24 | true | ok | NaN | NaN | converged |
| 6 | MadNLP | 2.3944585e6 | 473 | 174144 | 4 | 2.2211e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 6 | NonlinearSolve (LM) | 4.0633335e6 | 1323 | 3674064 | 117 | 1.9480e-25 | true | ok | NaN | NaN | StalledSuccess |
| 6 | NonlinearSolve (TrustRegion) | 357875.0 | 221 | 527872 | 11 | 3.1554e-29 | true | ok | NaN | NaN | Success |
| 6 | Optim (Newton) | 128437.5 | 92 | 35280 | 4 | 3.7076e-29 | true | ok | NaN | NaN | converged |
| 6 | Optim (NewtonTrustRegion) | 745250.5 | 163 | 263136 | 4 | 3.1160e-29 | true | ok | NaN | NaN | converged |
| 6 | SecondOrderOptimization | 162125.0 | 1060 | 276656 | 4 | 3.1949e-29 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 8 | CaNNOLeS | 7.155e6 | 238 | 3701168 | 4 | 9.1902e-29 | true | ok | NaN | NaN | first\_order |
| 8 | Ipopt | 2.04201729e8 | 504 | 1005360 | 4 | 1.2038e-27 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers (tron) | 3.2740584e7 | 424 | 45152 | 5 | 6.8101e-19 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers (trunk) | 1.1146417e7 | 165 | 26176 | 7 | 3.6406e-18 | true | ok | NaN | NaN | first\_order |
| 8 | LeastSquaresOptim (Dogleg) | 393291.5 | 78 | 70384 | 4 | 1.0019e-28 | true | ok | NaN | NaN | converged |
| 8 | LeastSquaresOptim (LM) | 595083.0 | 50 | 56368 | 7 | 1.2047e-26 | true | ok | NaN | NaN | converged |
| 8 | MadNLP | 9.186792e6 | 481 | 461072 | 5 | 9.1024e-22 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8 | NonlinearSolve (LM) | 1.3049104e7 | 1310 | 12052496 | 115 | 2.8661e-25 | true | ok | NaN | NaN | StalledSuccess |
| 8 | NonlinearSolve (TrustRegion) | 1.196375e6 | 229 | 1669248 | 11 | 1.1360e-28 | true | ok | NaN | NaN | Success |
| 8 | Optim (Newton) | 392916.5 | 92 | 107024 | 4 | 1.0334e-28 | true | ok | NaN | NaN | converged |
| 8 | Optim (NewtonTrustRegion) | 2.0860625e6 | 163 | 764640 | 4 | 1.0334e-28 | true | ok | NaN | NaN | converged |
| 8 | SecondOrderOptimization | 1.147e6 | 1325 | 757584 | 4 | 9.5058e-29 | true | ok | NaN | NaN | step\_size |
| 12 | CaNNOLeS | 5.2192958e7 | 247 | 16341312 | 4 | 3.5341e-28 | true | ok | NaN | NaN | first\_order |
| 12 | Ipopt | 2.442670916e9 | 510 | 3814256 | 4 | 9.7005e-23 | true | ok | NaN | NaN | first\_order |
| 12 | JSOSolvers (tron) | 1.60317896e8 | 441 | 80816 | 5 | 4.0091e-17 | true | ok | NaN | NaN | small\_residual |
| 12 | JSOSolvers (trunk) | 6.33416245e7 | 191 | 53888 | 7 | 4.9518e-18 | true | ok | NaN | NaN | first\_order |
| 12 | LeastSquaresOptim (Dogleg) | 1.64525e6 | 82 | 241136 | 4 | 3.2186e-28 | true | ok | NaN | NaN | converged |
| 12 | LeastSquaresOptim (LM) | 2.684021e6 | 50 | 211440 | 7 | 9.4231e-26 | true | ok | NaN | NaN | converged |
| 12 | MadNLP | 4.9398083e7 | 473 | 1846048 | 4 | 2.0342e-21 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 12 | NonlinearSolve (LM) | 5.5598042e7 | 1330 | 48976016 | 117 | 1.1135e-24 | true | ok | NaN | NaN | StalledSuccess |
| 12 | NonlinearSolve (TrustRegion) | 5.061646e6 | 229 | 6971488 | 11 | 3.0134e-28 | true | ok | NaN | NaN | Success |
| 12 | Optim (Newton) | 1.54675e6 | 92 | 408208 | 4 | 3.3605e-28 | true | ok | NaN | NaN | converged |
| 12 | Optim (NewtonTrustRegion) | 1.10331045e7 | 167 | 2845440 | 4 | 3.2974e-28 | true | ok | NaN | NaN | converged |
| 12 | SecondOrderOptimization | 7.11721875e7 | 1845 | 3392816 | 4 | 3.3448e-28 | true | ok | NaN | NaN | step\_size |
| 16 | CaNNOLeS | 2.469532915e8 | 259 | 52630528 | 4 | 7.8728e-28 | true | ok | NaN | NaN | first\_order |
| 16 | Ipopt | 1.5373277875e10 | 518 | 14112784 | 4 | 8.6456e-24 | true | ok | NaN | NaN | first\_order |
| 16 | JSOSolvers (tron) | 3.073080205e8 | 333 | 118560 | 5 | 8.4470e-18 | true | ok | NaN | NaN | small\_residual |
| 16 | JSOSolvers (trunk) | 2.35867e8 | 224 | 86928 | 7 | 2.0273e-18 | true | ok | NaN | NaN | first\_order |
| 16 | LeastSquaresOptim (Dogleg) | 7.591375e6 | 115 | 700144 | 5 | 7.3837e-28 | true | ok | NaN | NaN | converged |
| 16 | LeastSquaresOptim (LM) | 7.6726045e6 | 52 | 629760 | 7 | 9.4431e-25 | true | ok | NaN | NaN | converged |
| 16 | MadNLP | 3.69480958e8 | 509 | 5479104 | 6 | 7.8413e-28 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16 | NonlinearSolve (LM) | 1.886358125e8 | 1542 | 146843312 | 114 | 3.2142e-23 | true | ok | NaN | NaN | StalledSuccess |
| 16 | NonlinearSolve (TrustRegion) | 1.04274795e7 | 227 | 17742864 | 8 | 2.3110e-26 | true | ok | NaN | NaN | Success |
| 16 | Optim (Newton) | 4.722729e6 | 100 | 1237712 | 4 | 7.9990e-28 | true | ok | NaN | NaN | converged |
| 16 | Optim (NewtonTrustRegion) | 3.0144792e7 | 182 | 8370992 | 4 | 7.6677e-28 | true | ok | NaN | NaN | converged |
| 16 | SecondOrderOptimization | 7.6252292e7 | 2382 | 10295360 | 4 | 8.1095e-28 | true | ok | NaN | NaN | grad\_tol |
| 20 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | LeastSquaresOptim (Dogleg) | 1.7396625e7 | 115 | 1561408 | 5 | 1.3537e-27 | true | ok | NaN | NaN | converged |
| 20 | LeastSquaresOptim (LM) | 1.78608125e7 | 52 | 1463408 | 7 | 6.3410e-24 | true | ok | NaN | NaN | converged |
| 20 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | NonlinearSolve (LM) | 3.59544917e8 | 1542 | 344999600 | 114 | 9.6090e-23 | true | ok | NaN | NaN | StalledSuccess |
| 20 | NonlinearSolve (TrustRegion) | 2.6605291e7 | 236 | 44862192 | 9 | 1.5840e-27 | true | ok | NaN | NaN | Success |
| 20 | Optim (Newton) | 1.2891333e7 | 100 | 2884880 | 4 | 1.5146e-27 | true | ok | NaN | NaN | converged |
| 20 | Optim (NewtonTrustRegion) | 6.7174166e7 | 182 | 19273520 | 4 | 1.4625e-27 | true | ok | NaN | NaN | converged |
| 20 | SecondOrderOptimization | 9.8893333e7 | 2902 | 24648528 | 4 | 1.5288e-27 | true | ok | NaN | NaN | grad\_tol |
| 24 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | LeastSquaresOptim (Dogleg) | 3.28590205e7 | 98 | 3050480 | 4 | 3.4868e-27 | true | ok | NaN | NaN | converged |
| 24 | LeastSquaresOptim (LM) | 4.1600416e7 | 52 | 2937168 | 7 | 2.5754e-25 | true | ok | NaN | NaN | converged |
| 24 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | NonlinearSolve (LM) | 9.36396209e8 | 1566 | 759528688 | 116 | 1.1031e-23 | true | ok | NaN | NaN | StalledSuccess |
| 24 | NonlinearSolve (TrustRegion) | 6.0960834e7 | 227 | 85383184 | 8 | 6.3488e-27 | true | ok | NaN | NaN | Success |
| 24 | Optim (Newton) | 3.0919125e7 | 100 | 5814224 | 4 | 3.3811e-27 | true | ok | NaN | NaN | converged |
| 24 | Optim (NewtonTrustRegion) | 1.71956896e8 | 182 | 38461744 | 4 | 3.2943e-27 | true | ok | NaN | NaN | converged |
| 24 | SecondOrderOptimization | 1.26647166e8 | 3420 | 50314304 | 4 | 3.4142e-27 | true | ok | NaN | NaN | step\_size |
| 28 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | LeastSquaresOptim (Dogleg) | 8.9116375e7 | 115 | 5544496 | 5 | 5.5015e-27 | true | ok | NaN | NaN | converged |
| 28 | LeastSquaresOptim (LM) | 9.0718312e7 | 52 | 5349824 | 7 | 1.9828e-23 | true | ok | NaN | NaN | converged |
| 28 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | NonlinearSolve (LM) | 1.989858291e9 | 1542 | 1297603248 | 114 | 4.1642e-23 | true | ok | NaN | NaN | StalledSuccess |
| 28 | NonlinearSolve (TrustRegion) | 1.33164292e8 | 236 | 167077104 | 9 | 5.8691e-27 | true | ok | NaN | NaN | Success |
| 28 | Optim (Newton) | 6.6766459e7 | 100 | 10615824 | 4 | 6.5870e-27 | true | ok | NaN | NaN | converged |
| 28 | Optim (NewtonTrustRegion) | 3.108724585e8 | 182 | 69933360 | 4 | 6.5144e-27 | true | ok | NaN | NaN | converged |
| 28 | SecondOrderOptimization | 1.591287495e8 | 3942 | 92480208 | 4 | 6.5018e-27 | true | ok | NaN | NaN | grad\_tol |
| 32 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | LeastSquaresOptim (Dogleg) | 2.715412085e8 | 115 | 9295568 | 5 | 1.0530e-26 | true | ok | NaN | NaN | converged |
| 32 | LeastSquaresOptim (LM) | 3.209978335e8 | 52 | 9018016 | 7 | 9.4135e-23 | true | ok | NaN | NaN | converged |
| 32 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | NonlinearSolve (LM) | 4.408590291e9 | 1542 | 2160329392 | 114 | 1.4662e-22 | true | ok | NaN | NaN | StalledSuccess |
| 32 | NonlinearSolve (TrustRegion) | 2.94629354e8 | 236 | 282953968 | 9 | 1.0664e-26 | true | ok | NaN | NaN | Success |
| 32 | Optim (Newton) | 2.28823916e8 | 100 | 17948432 | 4 | 1.1259e-26 | true | ok | NaN | NaN | converged |
| 32 | Optim (NewtonTrustRegion) | 6.98765375e8 | 182 | 117894448 | 4 | 1.1492e-26 | true | ok | NaN | NaN | converged |
| 32 | SecondOrderOptimization | 2.61274958e8 | 4462 | 156759360 | 4 | 1.1409e-26 | true | ok | NaN | NaN | grad\_tol |

---

## Linear Solve Followed

What each row other than SecondOrderOptimization's ran of the case's recommended linear solve: the package's option where it offers one, else its default.

| Size | Row | Linear Solve |
|:---|:---|:---|
| 1 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 1 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 1 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 1 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 1 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 1 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 2 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 2 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 2 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 2 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 2 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 2 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 2 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 2 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 2 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 3 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 3 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 3 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 3 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 3 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 3 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 3 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 3 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 3 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 4 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 4 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 4 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 4 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 4 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 4 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 4 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 4 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 4 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 6 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 6 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 6 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 6 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 6 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 6 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 6 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 6 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 6 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 6 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 6 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 8 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 8 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 8 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 8 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 8 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 8 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 8 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 8 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 8 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 12 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 12 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 12 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 12 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 12 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 12 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 12 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 12 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 12 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 12 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 12 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 16 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 16 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 16 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 16 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 16 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 16 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 16 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 16 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 16 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 16 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 16 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 20 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 20 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 20 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 20 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 20 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 20 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 24 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 24 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 24 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 24 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 24 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 24 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 28 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 28 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 28 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 28 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 28 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 28 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 32 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 32 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 32 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 32 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
