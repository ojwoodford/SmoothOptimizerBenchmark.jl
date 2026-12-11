# Benchmark Results: Sparse Multi-dimensional Rosenbrock

- **Category**: large_sparse
- **Scaling Metric**: Variables n
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-08T10:05:05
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
| 100 | JuMP | 792.0 | 5 | 80 | 15041.0 | 9 | 224 |
| 100 | NLLSModel | 228.2159090909091 | 1 | 16 | 3011.8571428571427 | 1 | 64 |
| 100 | Standalone (Sparse) | 205.6195652173913 | 1 | 16 | 5104.0 | 22 | 18544 |
| 250 | JuMP | 1394.4666666666667 | 5 | 80 | 37500.0 | 9 | 224 |
| 250 | NLLSModel | 603.5714285714286 | 1 | 16 | 7277.666666666667 | 1 | 64 |
| 250 | Standalone (Sparse) | 478.1666666666667 | 1 | 16 | 12500.0 | 23 | 43840 |
| 500 | JuMP | 2300.8888888888887 | 5 | 80 | 74667.0 | 9 | 224 |
| 500 | NLLSModel | 1262.2941176470588 | 1 | 16 | 14708.0 | 1 | 64 |
| 500 | Standalone (Sparse) | 937.5 | 1 | 16 | 24834.0 | 24 | 87152 |
| 1000 | JuMP | 4258.4 | 5 | 80 | 150333.0 | 9 | 224 |
| 1000 | NLLSModel | 2476.777777777778 | 1 | 16 | 29667.0 | 1 | 64 |
| 1000 | Standalone (Sparse) | 1818.1818181818182 | 1 | 16 | 44916.0 | 24 | 173712 |
| 2500 | JuMP | 10250.0 | 5 | 80 | 414375.0 | 9 | 224 |
| 2500 | NLLSModel | 6010.5 | 1 | 16 | 73417.0 | 1 | 64 |
| 2500 | Standalone (Sparse) | 5281.25 | 1 | 16 | 110250.0 | 25 | 466032 |
| 5000 | JuMP | 20250.0 | 5 | 80 | 1.51825e6 | 9 | 224 |
| 5000 | NLLSModel | 12000.0 | 1 | 16 | 147542.0 | 1 | 64 |
| 5000 | Standalone (Sparse) | 10583.0 | 1 | 16 | 202875.0 | 25 | 890480 |
| 10000 | JuMP | 40125.0 | 5 | 80 | 4.421834e6 | 9 | 224 |
| 10000 | NLLSModel | 23875.0 | 1 | 16 | 295666.0 | 1 | 64 |
| 10000 | Standalone (Sparse) | 20875.0 | 1 | 16 | 506833.0 | 25 | 1731184 |
| 20000 | JuMP | 80542.0 | 5 | 80 | 1.3834667e7 | 9 | 224 |
| 20000 | NLLSModel | 47625.0 | 1 | 16 | 593625.0 | 1 | 64 |
| 20000 | Standalone (Sparse) | 41333.0 | 1 | 16 | 815250.0 | 25 | 3428976 |
| 35000 | JuMP | 139833.0 | 5 | 80 | 2.6027584e7 | 9 | 224 |
| 35000 | NLLSModel | 82708.0 | 1 | 16 | 1.041917e6 | 1 | 64 |
| 35000 | Standalone (Sparse) | 71417.0 | 1 | 16 | 1.463625e6 | 25 | 5964400 |
| 50000 | JuMP | 199709.0 | 5 | 80 | 3.6065417e7 | 9 | 224 |
| 50000 | NLLSModel | 119916.0 | 1 | 16 | 1.494041e6 | 1 | 64 |
| 50000 | Standalone (Sparse) | 102542.0 | 1 | 16 | 2.070041e6 | 25 | 8487536 |
| 75000 | JuMP | 300625.0 | 5 | 80 | 5.773925e7 | 9 | 224 |
| 75000 | NLLSModel | 177833.0 | 1 | 16 | 2.249458e6 | 1 | 64 |
| 75000 | Standalone (Sparse) | 153292.0 | 1 | 16 | 3.445125e6 | 25 | 12649072 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 100 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.00012775 |
| 250 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000232625 |
| 500 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000235917 |
| 1000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.00042325 |
| 2500 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000930375 |
| 5000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.001897792 |
| 10000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.003766084 |
| 20000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.007582708 |
| 35000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.013291667 |
| 50000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.0192095 |
| 75000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.028823875 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 100 | CaNNOLeS | 134541.5 | 218 | 177312 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 100 | Ipopt | 1.478167e6 | 547 | 121552 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 100 | JSOSolvers (tron) | 816250.0 | 421 | 47136 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 100 | JSOSolvers (trunk) | 412459.0 | 426 | 45344 | 7 | 9.2500e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 100 | LeastSquaresOptim (Dogleg) | 127416.5 | 75 | 22064 | 5 | 5.0660e-28 | true | ok | NaN | NaN | converged |
| 100 | LeastSquaresOptim (LM) | 117875.0 | 137 | 19856 | 17 | 1.6425e-15 | true | ok | NaN | NaN | converged |
| 100 | MadNLP | 681750.0 | 674 | 110544 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 100 | NonlinearSolve (LM) | 2.9434e7 | 811 | 460848 | 120 | 2.5247e-25 | true | ok | NaN | NaN | StalledSuccess |
| 100 | NonlinearSolve (TrustRegion) | 175042.0 | 895 | 223344 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 100 | Optim (Newton) | 199250.0 | 553 | 372912 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 100 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 100 | SecondOrderOptimization | 67270.5 | 232 | 128080 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 250 | CaNNOLeS | 343375.0 | 232 | 403744 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 250 | Ipopt | 2.7237085e6 | 558 | 231152 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 250 | JSOSolvers (tron) | 2.212417e6 | 428 | 85216 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 250 | JSOSolvers (trunk) | 911958.0 | 432 | 72816 | 7 | 1.0154e-16 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 250 | LeastSquaresOptim (Dogleg) | 306083.5 | 78 | 40992 | 5 | 5.7069e-28 | true | ok | NaN | NaN | converged |
| 250 | LeastSquaresOptim (LM) | 292958.5 | 146 | 38128 | 18 | 8.3212e-16 | true | ok | NaN | NaN | converged |
| 250 | MadNLP | 3.45515e7 | 11812 | 376048 | 51 | 2.0488e-12 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 250 | NonlinearSolve (LM) | 1.76026e8 | 818 | 2028944 | 120 | 4.4480e-25 | true | ok | NaN | NaN | StalledSuccess |
| 250 | NonlinearSolve (TrustRegion) | 339854.0 | 920 | 500928 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 250 | Optim (Newton) | 372583.5 | 576 | 853216 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 250 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 250 | SecondOrderOptimization | 198812.5 | 241 | 293488 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 500 | CaNNOLeS | 651687.5 | 246 | 795392 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 500 | Ipopt | 4.832771e6 | 589 | 458592 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 500 | JSOSolvers (tron) | 4.316146e6 | 445 | 151824 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 500 | JSOSolvers (trunk) | 1.683625e6 | 445 | 120480 | 7 | 9.5090e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 500 | LeastSquaresOptim (Dogleg) | 571812.5 | 88 | 74400 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 500 | LeastSquaresOptim (LM) | 574166.5 | 155 | 69856 | 18 | 7.3225e-16 | true | ok | NaN | NaN | converged |
| 500 | MadNLP | 1.786229e6 | 711 | 341328 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 500 | NonlinearSolve (LM) | 6.0145575e8 | 20044 | 133270832 | 120 | 6.9305e-25 | true | ok | NaN | NaN | StalledSuccess |
| 500 | NonlinearSolve (TrustRegion) | 568917.0 | 979 | 976448 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 500 | Optim (Newton) | 616083.0 | 602 | 1691584 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 500 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 500 | SecondOrderOptimization | 283187.5 | 292 | 590928 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 1000 | CaNNOLeS | 1.273709e6 | 250 | 1610560 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 1000 | Ipopt | 9.118521e6 | 593 | 931520 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 1000 | JSOSolvers (tron) | 8.488208e6 | 446 | 283488 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 1000 | JSOSolvers (trunk) | 3.473333e6 | 447 | 214720 | 7 | 8.5552e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 1000 | LeastSquaresOptim (Dogleg) | 1.151313e6 | 88 | 140256 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 1000 | LeastSquaresOptim (LM) | 1.1334795e6 | 149 | 132064 | 17 | 5.7105e-15 | true | ok | NaN | NaN | converged |
| 1000 | MadNLP | 3.1236665e6 | 723 | 633200 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1000 | NonlinearSolve (LM) | 2.210372833e9 | 20463 | 253317184 | 119 | 1.0950e-24 | true | ok | NaN | NaN | StalledSuccess |
| 1000 | NonlinearSolve (TrustRegion) | 1.0255e6 | 986 | 1795296 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 1000 | Optim (Newton) | 1.146416e6 | 622 | 3366336 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 1000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1000 | SecondOrderOptimization | 540166.5 | 297 | 1155376 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 2500 | CaNNOLeS | 3.954771e6 | 252 | 4207456 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 2500 | Ipopt | 2.362775e7 | 597 | 2350656 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 2500 | JSOSolvers (tron) | 2.1139875e7 | 448 | 735600 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 2500 | JSOSolvers (trunk) | 8.327458e6 | 447 | 546496 | 7 | 7.4927e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 2500 | LeastSquaresOptim (Dogleg) | 3.1078335e6 | 88 | 362480 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 2500 | LeastSquaresOptim (LM) | 3.0755415e6 | 149 | 344496 | 17 | 5.1568e-15 | true | ok | NaN | NaN | converged |
| 2500 | MadNLP | 1.45818542e8 | 5282 | 1665648 | 25 | 1.0882e-12 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 2500 | NonlinearSolve (LM) | 1.442134225e10 | 875 | 163359120 | 119 | 2.5764e-24 | true | ok | NaN | NaN | StalledSuccess |
| 2500 | NonlinearSolve (TrustRegion) | 4.180312e6 | 7129 | 6603808 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 2500 | Optim (Newton) | 2.7069795e6 | 628 | 8909056 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 2500 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 2500 | SecondOrderOptimization | 1.382667e6 | 303 | 3007968 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 5000 | CaNNOLeS | 1.0597896e7 | 254 | 8205184 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 5000 | Ipopt | 5.3419375e7 | 601 | 4716192 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 5000 | JSOSolvers (tron) | 5.709475e7 | 448 | 1483632 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 5000 | JSOSolvers (trunk) | 2.6337459e7 | 447 | 1058496 | 7 | 6.9280e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 5000 | LeastSquaresOptim (Dogleg) | 5.661313e6 | 88 | 749024 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 5000 | LeastSquaresOptim (LM) | 6.0793335e6 | 148 | 705120 | 17 | 3.7472e-15 | true | ok | NaN | NaN | converged |
| 5000 | MadNLP | 2.4655792e7 | 723 | 3222384 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 5000 | NonlinearSolve (LM) | 3.0272873542e10 | 11978 | 708183856 | 67 | 7.1125e-24 | false | timeout | NaN | NaN | MaxTime; cost test passes |
| 5000 | NonlinearSolve (TrustRegion) | 7.9960005e6 | 13188 | 13564160 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 5000 | Optim (Newton) | 5.2e6 | 728 | 18006848 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 5000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 5000 | SecondOrderOptimization | 2.7416875e6 | 303 | 6244112 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 10000 | CaNNOLeS | 2.9869542e7 | 256 | 15856544 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 10000 | Ipopt | 1.14835375e8 | 617 | 8799456 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 10000 | JSOSolvers (tron) | 2.611742915e8 | 450 | 2652112 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 10000 | JSOSolvers (trunk) | 1.01302166e8 | 447 | 1910464 | 7 | 6.5636e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 10000 | LeastSquaresOptim (Dogleg) | 1.1210937e7 | 88 | 1325904 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 10000 | LeastSquaresOptim (LM) | 1.1516833e7 | 148 | 1257488 | 17 | 1.2073e-15 | true | ok | NaN | NaN | converged |
| 10000 | MadNLP | 6.4887875e7 | 723 | 5993376 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 10000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 10000 | NonlinearSolve (TrustRegion) | 1.5630791e7 | 25310 | 25366224 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 10000 | Optim (Newton) | 1.05217705e7 | 628 | 33502464 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 10000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 10000 | SecondOrderOptimization | 5.5826665e6 | 303 | 11413952 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 20000 | CaNNOLeS | 7.54515e7 | 258 | 33158080 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 20000 | Ipopt | 2.57639625e8 | 621 | 17588512 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 20000 | JSOSolvers (tron) | 8.205516245e8 | 450 | 5283792 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 20000 | JSOSolvers (trunk) | 2.7771375e8 | 447 | 3794624 | 7 | 6.3519e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 20000 | LeastSquaresOptim (Dogleg) | 2.2868646e7 | 93 | 2642784 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 20000 | LeastSquaresOptim (LM) | 2.2012625e7 | 158 | 2504416 | 16 | 3.3775e-15 | true | ok | NaN | NaN | converged |
| 20000 | MadNLP | 1.53274208e8 | 732 | 11706096 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 20000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 20000 | NonlinearSolve (TrustRegion) | 3.43705e7 | 49417 | 50483728 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 20000 | Optim (Newton) | 2.3271292e7 | 649 | 66790992 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 20000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 20000 | SecondOrderOptimization | 1.1010917e7 | 304 | 22802064 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 35000 | CaNNOLeS | 1.359724785e8 | 260 | 55456736 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 35000 | Ipopt | 4.67012875e8 | 625 | 31828320 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 35000 | JSOSolvers (tron) | 1.869846041e9 | 450 | 9392080 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 35000 | JSOSolvers (trunk) | 6.6162325e8 | 447 | 6710976 | 7 | 6.2538e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 35000 | LeastSquaresOptim (Dogleg) | 4.0172291e7 | 93 | 4703584 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 35000 | LeastSquaresOptim (LM) | 3.8249125e7 | 158 | 4462304 | 16 | 1.1779e-15 | true | ok | NaN | NaN | converged |
| 35000 | MadNLP | 1.702212075e10 | 9473 | 20751808 | 48 | 1.6663e-12 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 35000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 35000 | NonlinearSolve (TrustRegion) | 6.4311166e7 | 85589 | 85090368 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 35000 | Optim (Newton) | 3.87207085e7 | 643 | 117114352 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 35000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 35000 | SecondOrderOptimization | 2.03396045e7 | 304 | 41220240 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 50000 | CaNNOLeS | 1.96434792e8 | 260 | 78607328 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 50000 | Ipopt | 6.629934375e8 | 625 | 43964768 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 50000 | JSOSolvers (tron) | 1.242115583e9 | 285 | 13070560 | 5 | 5.3154e-17 | true | ok | NaN | NaN | small\_residual |
| 50000 | JSOSolvers (trunk) | 1.036328625e9 | 458 | 9349328 | 8 | 5.2000e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 50000 | LeastSquaresOptim (Dogleg) | 5.74585625e7 | 93 | 6548832 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 50000 | LeastSquaresOptim (LM) | 5.5143292e7 | 158 | 6215392 | 16 | 9.2695e-16 | true | ok | NaN | NaN | converged |
| 50000 | MadNLP | 4.25430167e8 | 732 | 28983536 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 50000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 50000 | NonlinearSolve (TrustRegion) | 9.2804583e7 | 121776 | 120671856 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 50000 | Optim (Newton) | 5.5050417e7 | 656 | 165430976 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 50000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 50000 | SecondOrderOptimization | 2.8824896e7 | 304 | 58851472 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 75000 | CaNNOLeS | 2.98946917e8 | 262 | 125957120 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 75000 | Ipopt | 1.031925667e9 | 629 | 64973216 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 75000 | JSOSolvers (tron) | 2.021107916e9 | 291 | 19493376 | 6 | 2.4189e-18 | true | ok | NaN | NaN | small\_residual |
| 75000 | JSOSolvers (trunk) | 1.717284583e9 | 196 | 13950992 | 9 | 6.8484e-20 | true | ok | NaN | NaN | first\_order |
| 75000 | LeastSquaresOptim (Dogleg) | 8.6161604e7 | 92 | 9758176 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 75000 | LeastSquaresOptim (LM) | 8.7607625e7 | 165 | 9273312 | 17 | 1.1132e-15 | true | ok | NaN | NaN | converged |
| 75000 | MadNLP | 6.876588335e8 | 732 | 43117808 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 75000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 75000 | NonlinearSolve (TrustRegion) | 2.14748875e8 | 182088 | 184186592 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 75000 | Optim (Newton) | 8.15685625e7 | 644 | 246547968 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 75000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 75000 | SecondOrderOptimization | 4.2183417e7 | 304 | 84495504 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |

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
