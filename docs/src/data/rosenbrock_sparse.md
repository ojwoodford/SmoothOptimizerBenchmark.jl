# Benchmark Results: Sparse Multi-dimensional Rosenbrock

- **Category**: large_sparse
- **Scaling Metric**: Variables n
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T20:30:44
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=8, Julia threads=8, BLAS threads=8
- **Git Commit**: fb3e478
- **Dependency Commits**: BlockLinearSystems f7c3531, DampedLinearSolve 8dee976, NLLSModel a329cad, OptimizationVariableInterface cd7c159, SecondOrderOptimization 259dd69

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 100 | JuMP | 10208.0 | 5 | 80 | 24666.0 | 9 | 224 |
| 100 | NLLSModel | 280.35714285714283 | 1 | 16 | 3166.5714285714284 | 1 | 64 |
| 100 | Standalone (Sparse) | 272.3536585365854 | 1 | 16 | 5333.25 | 22 | 18544 |
| 250 | JuMP | 26541.0 | 5 | 80 | 61208.0 | 9 | 224 |
| 250 | NLLSModel | 908.4901960784314 | 1 | 16 | 7611.333333333333 | 1 | 64 |
| 250 | Standalone (Sparse) | 503.125 | 1 | 16 | 12875.0 | 23 | 43840 |
| 500 | JuMP | 52583.0 | 5 | 80 | 129542.0 | 9 | 224 |
| 500 | NLLSModel | 1114.1304347826087 | 1 | 16 | 15917.0 | 1 | 64 |
| 500 | Standalone (Sparse) | 1058.35 | 1 | 16 | 22875.0 | 24 | 87152 |
| 1000 | JuMP | 103209.0 | 5 | 80 | 251167.0 | 9 | 224 |
| 1000 | NLLSModel | 1612.0 | 1 | 16 | 30500.0 | 1 | 64 |
| 1000 | Standalone (Sparse) | 1841.7 | 1 | 16 | 46791.0 | 24 | 173712 |
| 2500 | JuMP | 251833.0 | 5 | 80 | 662209.0 | 9 | 224 |
| 2500 | NLLSModel | 1753.0 | 1 | 16 | 38375.0 | 1 | 64 |
| 2500 | Standalone (Sparse) | 5364.75 | 1 | 16 | 106958.0 | 25 | 466032 |
| 5000 | JuMP | 1.07875e6 | 5 | 80 | 2.977209e6 | 9 | 224 |
| 5000 | NLLSModel | 2515.625 | 1 | 16 | 75542.0 | 1 | 64 |
| 5000 | Standalone (Sparse) | 11292.0 | 1 | 16 | 252375.0 | 25 | 890480 |
| 10000 | JuMP | 3.4e6 | 5 | 80 | 1.0961708e7 | 9 | 224 |
| 10000 | NLLSModel | 4250.0 | 1 | 16 | 126875.0 | 1 | 64 |
| 10000 | Standalone (Sparse) | 22167.0 | 1 | 16 | 519333.0 | 25 | 1731184 |
| 20000 | JuMP | 9.963083e6 | 5 | 80 | 2.1794083e7 | 9 | 224 |
| 20000 | NLLSModel | 13000.0 | 1 | 16 | 232042.0 | 1 | 64 |
| 20000 | Standalone (Sparse) | 44042.0 | 1 | 16 | 971708.0 | 25 | 3428976 |
| 35000 | JuMP | 1.9923541e7 | 5 | 80 | 4.3833042e7 | 9 | 224 |
| 35000 | NLLSModel | 12000.0 | 1 | 16 | 387667.0 | 1 | 64 |
| 35000 | Standalone (Sparse) | 71500.0 | 1 | 16 | 1.585917e6 | 25 | 5964400 |
| 50000 | JuMP | 2.91435e7 | 5 | 80 | 6.5186833e7 | 9 | 224 |
| 50000 | NLLSModel | 17083.0 | 1 | 16 | 515333.0 | 1 | 64 |
| 50000 | Standalone (Sparse) | 104000.0 | 1 | 16 | 2.175125e6 | 25 | 8487536 |
| 75000 | JuMP | 4.14645e7 | 5 | 80 | 9.6207625e7 | 9 | 224 |
| 75000 | NLLSModel | 24791.0 | 1 | 16 | 810959.0 | 1 | 64 |
| 75000 | Standalone (Sparse) | 152458.0 | 1 | 16 | 3.606834e6 | 25 | 12649072 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 100 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000141875 |
| 250 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000299334 |
| 500 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000280917 |
| 1000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000436875 |
| 2500 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.029782167 |
| 5000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.001907166 |
| 10000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.003675833 |
| 20000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.007231417 |
| 35000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.014527 |
| 50000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.019843042 |
| 75000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.0291235 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 100 | CaNNOLeS | 139250.0 | 218 | 177312 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 100 | Ipopt | 1.4901665e6 | 547 | 121552 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 100 | JSOSolvers (tron) | 861041.5 | 421 | 47136 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 100 | JSOSolvers (trunk) | 429208.0 | 426 | 45344 | 7 | 9.2500e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 100 | LeastSquaresOptim (Dogleg) | 133979.0 | 75 | 22064 | 5 | 5.0660e-28 | true | ok | NaN | NaN | converged |
| 100 | LeastSquaresOptim (LM) | 123666.5 | 137 | 19856 | 17 | 1.6425e-15 | true | ok | NaN | NaN | converged |
| 100 | MadNLP | 708104.0 | 674 | 110544 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 100 | NonlinearSolve (LM) | 2.993975e7 | 810 | 460816 | 120 | 2.5247e-25 | true | ok | NaN | NaN | StalledSuccess |
| 100 | NonlinearSolve (TrustRegion) | 188020.5 | 894 | 223312 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 100 | Optim (Newton) | 206292.0 | 553 | 372912 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 100 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 100 | SecondOrderOptimization | 72250.0 | 248 | 129568 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 250 | CaNNOLeS | 347250.0 | 232 | 403744 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 250 | Ipopt | 2.8209585e6 | 558 | 231152 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 250 | JSOSolvers (tron) | 2.2386875e6 | 428 | 85216 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 250 | JSOSolvers (trunk) | 917959.0 | 432 | 72816 | 7 | 1.0154e-16 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 250 | LeastSquaresOptim (Dogleg) | 297437.5 | 78 | 40992 | 5 | 5.7069e-28 | true | ok | NaN | NaN | converged |
| 250 | LeastSquaresOptim (LM) | 298333.5 | 146 | 38128 | 18 | 8.3212e-16 | true | ok | NaN | NaN | converged |
| 250 | MadNLP | 3.3275125e7 | 11812 | 376048 | 51 | 2.0488e-12 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 250 | NonlinearSolve (LM) | 1.77048104e8 | 817 | 2028912 | 120 | 4.4480e-25 | true | ok | NaN | NaN | StalledSuccess |
| 250 | NonlinearSolve (TrustRegion) | 350250.0 | 919 | 500896 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 250 | Optim (Newton) | 378854.0 | 576 | 853216 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 250 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 250 | SecondOrderOptimization | 203833.0 | 257 | 294976 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 500 | CaNNOLeS | 660687.5 | 246 | 795392 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 500 | Ipopt | 4.899792e6 | 589 | 458592 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 500 | JSOSolvers (tron) | 4.2834795e6 | 445 | 151824 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 500 | JSOSolvers (trunk) | 1.656417e6 | 445 | 120480 | 7 | 9.5090e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 500 | LeastSquaresOptim (Dogleg) | 598520.5 | 88 | 74400 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 500 | LeastSquaresOptim (LM) | 607208.5 | 155 | 69856 | 18 | 7.3225e-16 | true | ok | NaN | NaN | converged |
| 500 | MadNLP | 1.868125e6 | 711 | 341328 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 500 | NonlinearSolve (LM) | 5.96420354e8 | 20433 | 133277040 | 120 | 6.9305e-25 | true | ok | NaN | NaN | StalledSuccess |
| 500 | NonlinearSolve (TrustRegion) | 578187.0 | 978 | 976416 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 500 | Optim (Newton) | 612979.0 | 602 | 1691584 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 500 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 500 | SecondOrderOptimization | 277604.0 | 308 | 592416 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 1000 | CaNNOLeS | 1.3254375e6 | 250 | 1610560 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 1000 | Ipopt | 9.196125e6 | 593 | 931520 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 1000 | JSOSolvers (tron) | 8.4485205e6 | 446 | 283488 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 1000 | JSOSolvers (trunk) | 3.226834e6 | 447 | 214720 | 7 | 8.5552e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 1000 | LeastSquaresOptim (Dogleg) | 1.1835625e6 | 88 | 140256 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 1000 | LeastSquaresOptim (LM) | 1.1613955e6 | 149 | 132064 | 17 | 5.7105e-15 | true | ok | NaN | NaN | converged |
| 1000 | MadNLP | 3.623312e6 | 723 | 633200 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1000 | NonlinearSolve (LM) | 2.1760065e9 | 20498 | 253317728 | 119 | 1.0950e-24 | true | ok | NaN | NaN | StalledSuccess |
| 1000 | NonlinearSolve (TrustRegion) | 1.048458e6 | 985 | 1795264 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 1000 | Optim (Newton) | 1.1140625e6 | 622 | 3366336 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 1000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1000 | SecondOrderOptimization | 543354.0 | 313 | 1156864 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 2500 | CaNNOLeS | 3.9324375e6 | 252 | 4207456 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 2500 | Ipopt | 2.3732083e7 | 597 | 2350656 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 2500 | JSOSolvers (tron) | 2.15480835e7 | 448 | 735600 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 2500 | JSOSolvers (trunk) | 8.569833e6 | 447 | 546496 | 7 | 7.4927e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 2500 | LeastSquaresOptim (Dogleg) | 3.112854e6 | 88 | 362480 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 2500 | LeastSquaresOptim (LM) | 3.094187e6 | 149 | 344496 | 17 | 5.1568e-15 | true | ok | NaN | NaN | converged |
| 2500 | MadNLP | 1.42052167e8 | 5282 | 1665648 | 25 | 1.0882e-12 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 2500 | NonlinearSolve (LM) | 1.4395752e10 | 874 | 163359088 | 119 | 2.5764e-24 | true | ok | NaN | NaN | StalledSuccess |
| 2500 | NonlinearSolve (TrustRegion) | 4.1760205e6 | 7127 | 6603744 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 2500 | Optim (Newton) | 2.649062e6 | 628 | 8909056 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 2500 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 2500 | SecondOrderOptimization | 1.149333e6 | 448 | 3228992 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 5000 | CaNNOLeS | 1.13355205e7 | 254 | 8205184 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 5000 | Ipopt | 6.3685292e7 | 601 | 4716192 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 5000 | JSOSolvers (tron) | 7.08562915e7 | 448 | 1483632 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 5000 | JSOSolvers (trunk) | 3.9434208e7 | 447 | 1058496 | 7 | 6.9280e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 5000 | LeastSquaresOptim (Dogleg) | 5.6670835e6 | 88 | 749024 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 5000 | LeastSquaresOptim (LM) | 6.059729e6 | 148 | 705120 | 17 | 3.7472e-15 | true | ok | NaN | NaN | converged |
| 5000 | MadNLP | 2.54373545e7 | 723 | 3222384 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 5000 | NonlinearSolve (LM) | 3.0426985e10 | 12121 | 718703120 | 68 | 7.1108e-24 | false | timeout | NaN | NaN | MaxTime; cost test passes |
| 5000 | NonlinearSolve (TrustRegion) | 8.060063e6 | 13186 | 13564096 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 5000 | Optim (Newton) | 5.597417e6 | 728 | 18006848 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 5000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 5000 | SecondOrderOptimization | 2.308833e6 | 448 | 6649456 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 10000 | CaNNOLeS | 3.09992495e7 | 256 | 15856544 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 10000 | Ipopt | 2.016067583e9 | 617 | 8799456 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 10000 | JSOSolvers (tron) | 4.0622725e8 | 450 | 2652112 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 10000 | JSOSolvers (trunk) | 9.7558167e7 | 447 | 1910464 | 7 | 6.5636e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 10000 | LeastSquaresOptim (Dogleg) | 1.201075e7 | 88 | 1325904 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 10000 | LeastSquaresOptim (LM) | 1.23200205e7 | 148 | 1257488 | 17 | 1.2073e-15 | true | ok | NaN | NaN | converged |
| 10000 | MadNLP | 6.89555625e7 | 723 | 5993376 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 10000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 10000 | NonlinearSolve (TrustRegion) | 1.7484875e7 | 25308 | 25366160 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 10000 | Optim (Newton) | 1.10836455e7 | 680 | 33503296 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 10000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 10000 | SecondOrderOptimization | 4.4817915e6 | 448 | 12163360 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 20000 | CaNNOLeS | 7.5254375e7 | 258 | 31552448 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 20000 | Ipopt | 2.035789041e9 | 621 | 17588512 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 20000 | JSOSolvers (tron) | 1.163365292e9 | 450 | 5283792 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 20000 | JSOSolvers (trunk) | 3.27132291e8 | 447 | 3794624 | 7 | 6.3519e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 20000 | LeastSquaresOptim (Dogleg) | 2.9440833e7 | 93 | 2642784 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 20000 | LeastSquaresOptim (LM) | 2.5055125e7 | 158 | 2504416 | 16 | 3.3775e-15 | true | ok | NaN | NaN | converged |
| 20000 | MadNLP | 1.654959165e8 | 732 | 11706096 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 20000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 20000 | NonlinearSolve (TrustRegion) | 3.9130334e7 | 49415 | 50483664 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 20000 | Optim (Newton) | 2.4463729e7 | 628 | 66790656 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 20000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 20000 | SecondOrderOptimization | 1.1598833e7 | 449 | 24288752 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 35000 | CaNNOLeS | 1.45956e8 | 260 | 55456736 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 35000 | Ipopt | 2.320055e9 | 625 | 31828320 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 35000 | JSOSolvers (tron) | 2.133404375e9 | 450 | 9392080 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 35000 | JSOSolvers (trunk) | 7.00264334e8 | 447 | 6710976 | 7 | 6.2538e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 35000 | LeastSquaresOptim (Dogleg) | 5.2287292e7 | 93 | 4703584 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 35000 | LeastSquaresOptim (LM) | 4.62729795e7 | 158 | 4462304 | 16 | 1.1779e-15 | true | ok | NaN | NaN | converged |
| 35000 | MadNLP | 1.7976978625e10 | 9473 | 20751808 | 48 | 1.6663e-12 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 35000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 35000 | NonlinearSolve (TrustRegion) | 8.7572042e7 | 85587 | 85090304 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 35000 | Optim (Newton) | 4.0902833e7 | 643 | 117114352 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 35000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 35000 | SecondOrderOptimization | 1.6622625e7 | 449 | 43870192 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 50000 | CaNNOLeS | 2.03074209e8 | 260 | 77362144 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 50000 | Ipopt | 2.439049334e9 | 625 | 43964768 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 50000 | JSOSolvers (tron) | 1.525524208e9 | 285 | 13070560 | 5 | 5.3154e-17 | true | ok | NaN | NaN | small\_residual |
| 50000 | JSOSolvers (trunk) | 1.104632458e9 | 458 | 9349328 | 8 | 5.2000e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 50000 | LeastSquaresOptim (Dogleg) | 8.2151479e7 | 93 | 6548832 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 50000 | LeastSquaresOptim (LM) | 7.048825e7 | 158 | 6215392 | 16 | 9.2695e-16 | true | ok | NaN | NaN | converged |
| 50000 | MadNLP | 4.69708041e8 | 732 | 28983536 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 50000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 50000 | NonlinearSolve (TrustRegion) | 1.13718458e8 | 121774 | 120671792 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 50000 | Optim (Newton) | 5.9168541e7 | 637 | 165430672 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 50000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 50000 | SecondOrderOptimization | 5.1641979e7 | 449 | 62500848 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 75000 | CaNNOLeS | 3.39234958e8 | 262 | 120730624 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 75000 | Ipopt | 2.884193458e9 | 629 | 65563040 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 75000 | JSOSolvers (tron) | 2.262714709e9 | 291 | 19493376 | 6 | 2.4189e-18 | true | ok | NaN | NaN | small\_residual |
| 75000 | JSOSolvers (trunk) | 1.869873958e9 | 196 | 13950992 | 9 | 6.8484e-20 | true | ok | NaN | NaN | first\_order |
| 75000 | LeastSquaresOptim (Dogleg) | 1.17696625e8 | 92 | 9758176 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 75000 | LeastSquaresOptim (LM) | 1.05254709e8 | 165 | 9273312 | 17 | 1.1132e-15 | true | ok | NaN | NaN | converged |
| 75000 | MadNLP | 6.9551575e8 | 732 | 43117808 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 75000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 75000 | NonlinearSolve (TrustRegion) | 1.6576325e8 | 182078 | 184186400 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 75000 | Optim (Newton) | 8.85519375e7 | 640 | 246613440 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 75000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 75000 | SecondOrderOptimization | 8.2273334e7 | 457 | 89996400 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |

---

## Linear Solve Followed

What each row other than SecondOrderOptimization's ran of the case's recommended linear solve: the package's option where it offers one, else its default.

| Size | Row | Linear Solve |
|:---|:---|:---|
| 100 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 100 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 100 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 100 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 100 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 100 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 100 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 100 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 100 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 100 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 100 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 250 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 250 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 250 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 250 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 250 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 250 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 250 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 250 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 250 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 250 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 250 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 500 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 500 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 500 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 500 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 500 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 500 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 500 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 500 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 500 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 500 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 500 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1000 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1000 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1000 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1000 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1000 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 1000 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 1000 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 1000 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 1000 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 1000 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1000 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2500 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 2500 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 2500 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 2500 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 2500 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 2500 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 2500 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 2500 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 2500 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 2500 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2500 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 5000 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 5000 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 5000 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 5000 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 5000 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 5000 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 5000 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 5000 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 5000 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 5000 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 5000 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10000 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 10000 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 10000 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 10000 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 10000 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 10000 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 10000 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 10000 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 10000 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 10000 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10000 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 20000 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 20000 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 20000 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 20000 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 20000 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 20000 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 20000 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 20000 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 20000 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 20000 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 20000 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 35000 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 35000 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 35000 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 35000 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 35000 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 35000 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 35000 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 35000 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 35000 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 35000 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 35000 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 50000 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 50000 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 50000 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 50000 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 50000 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 50000 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 50000 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 50000 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 50000 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 50000 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 50000 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 75000 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 75000 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 75000 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 75000 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 75000 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 75000 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 75000 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 75000 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 75000 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 75000 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 75000 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
