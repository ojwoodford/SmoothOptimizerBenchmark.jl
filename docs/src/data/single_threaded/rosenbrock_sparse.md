# Benchmark Results: Sparse Multi-dimensional Rosenbrock

- **Category**: large_sparse
- **Scaling Metric**: Variables n
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T17:29:09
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
| 100 | JuMP | 10166.0 | 5 | 80 | 24834.0 | 9 | 224 |
| 100 | NLLSModel | 267.7866666666667 | 1 | 16 | 3083.4285714285716 | 1 | 64 |
| 100 | Standalone (Sparse) | 223.2826086956522 | 1 | 16 | 5958.5 | 22 | 18544 |
| 250 | JuMP | 24792.0 | 5 | 80 | 70500.0 | 9 | 224 |
| 250 | NLLSModel | 627.8620689655172 | 1 | 16 | 7500.0 | 1 | 64 |
| 250 | Standalone (Sparse) | 533.5365853658536 | 1 | 16 | 12542.0 | 23 | 43840 |
| 500 | JuMP | 49208.0 | 5 | 80 | 126791.0 | 9 | 224 |
| 500 | NLLSModel | 1263.0 | 1 | 16 | 14958.0 | 1 | 64 |
| 500 | Standalone (Sparse) | 1009.952380952381 | 1 | 16 | 24167.0 | 24 | 87152 |
| 1000 | JuMP | 97333.0 | 5 | 80 | 251875.0 | 9 | 224 |
| 1000 | NLLSModel | 2552.125 | 1 | 16 | 29834.0 | 1 | 64 |
| 1000 | Standalone (Sparse) | 1890.090909090909 | 1 | 16 | 47250.0 | 24 | 173712 |
| 2500 | JuMP | 337583.0 | 5 | 80 | 939833.0 | 9 | 224 |
| 2500 | NLLSModel | 6343.75 | 1 | 16 | 77959.0 | 1 | 64 |
| 2500 | Standalone (Sparse) | 5510.5 | 1 | 16 | 128792.0 | 25 | 466032 |
| 5000 | JuMP | 1.321583e6 | 5 | 80 | 3.761625e6 | 9 | 224 |
| 5000 | NLLSModel | 12250.0 | 1 | 16 | 150334.0 | 1 | 64 |
| 5000 | Standalone (Sparse) | 10709.0 | 1 | 16 | 229917.0 | 25 | 890480 |
| 10000 | JuMP | 3.743416e6 | 5 | 80 | 9.980875e6 | 9 | 224 |
| 10000 | NLLSModel | 24375.0 | 1 | 16 | 301459.0 | 1 | 64 |
| 10000 | Standalone (Sparse) | 22375.0 | 1 | 16 | 456334.0 | 25 | 1731184 |
| 20000 | JuMP | 1.0834625e7 | 5 | 80 | 2.4371667e7 | 9 | 224 |
| 20000 | NLLSModel | 48542.0 | 1 | 16 | 651833.0 | 1 | 64 |
| 20000 | Standalone (Sparse) | 42125.0 | 1 | 16 | 905166.0 | 25 | 3428976 |
| 35000 | JuMP | 2.0562875e7 | 5 | 80 | 5.0377166e7 | 9 | 224 |
| 35000 | NLLSModel | 85750.0 | 1 | 16 | 1.065458e6 | 1 | 64 |
| 35000 | Standalone (Sparse) | 72709.0 | 1 | 16 | 1.550834e6 | 25 | 5964400 |
| 50000 | JuMP | 2.8957958e7 | 5 | 80 | 7.1572625e7 | 9 | 224 |
| 50000 | NLLSModel | 122250.0 | 1 | 16 | 1.543917e6 | 1 | 64 |
| 50000 | Standalone (Sparse) | 104250.0 | 1 | 16 | 2.360917e6 | 25 | 8487536 |
| 75000 | JuMP | 4.6597833e7 | 5 | 80 | 1.07125541e8 | 9 | 224 |
| 75000 | NLLSModel | 181125.0 | 1 | 16 | 2.397208e6 | 1 | 64 |
| 75000 | Standalone (Sparse) | 168792.0 | 1 | 16 | 3.923666e6 | 25 | 12649072 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 100 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 7.3084e-5 |
| 250 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.000179625 |
| 500 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.000212834 |
| 1000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.000388166 |
| 2500 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.001002292 |
| 5000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.001989583 |
| 10000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.003963792 |
| 20000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.007920833 |
| 35000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.014121916 |
| 50000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.020403041 |
| 75000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.030351292 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 100 | CaNNOLeS | 143562.5 | 218 | 177312 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 100 | Ipopt | 1.6213125e6 | 547 | 121552 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 100 | JSOSolvers (tron) | 869146.0 | 421 | 47136 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 100 | JSOSolvers (trunk) | 421125.0 | 426 | 45344 | 7 | 9.2500e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 100 | LeastSquaresOptim (Dogleg) | 137416.5 | 75 | 22064 | 5 | 5.0660e-28 | true | ok | NaN | NaN | converged |
| 100 | LeastSquaresOptim (LM) | 132916.5 | 137 | 19856 | 17 | 1.6425e-15 | true | ok | NaN | NaN | converged |
| 100 | MadNLP | 727958.5 | 674 | 110544 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 100 | NonlinearSolve (LM) | 3.0548875e7 | 810 | 460816 | 120 | 2.5247e-25 | true | ok | NaN | NaN | StalledSuccess |
| 100 | NonlinearSolve (TrustRegion) | 192083.0 | 894 | 223312 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 100 | Optim (Newton) | 218395.5 | 553 | 372912 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 100 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 100 | SecondOrderOptimization | 73562.5 | 233 | 122048 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 250 | CaNNOLeS | 331979.5 | 232 | 403744 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 250 | Ipopt | 2.936521e6 | 558 | 231152 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 250 | JSOSolvers (tron) | 2.2203955e6 | 428 | 85216 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 250 | JSOSolvers (trunk) | 928667.0 | 432 | 72816 | 7 | 1.0154e-16 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 250 | LeastSquaresOptim (Dogleg) | 305333.5 | 78 | 40992 | 5 | 5.7069e-28 | true | ok | NaN | NaN | converged |
| 250 | LeastSquaresOptim (LM) | 308833.5 | 146 | 38128 | 18 | 8.3212e-16 | true | ok | NaN | NaN | converged |
| 250 | MadNLP | 3.5981417e7 | 11812 | 376048 | 51 | 2.0488e-12 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 250 | NonlinearSolve (LM) | 1.793021455e8 | 817 | 2028912 | 120 | 4.4480e-25 | true | ok | NaN | NaN | StalledSuccess |
| 250 | NonlinearSolve (TrustRegion) | 360646.0 | 919 | 500896 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 250 | Optim (Newton) | 389291.5 | 576 | 853216 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 250 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 250 | SecondOrderOptimization | 205312.5 | 242 | 278192 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 500 | CaNNOLeS | 652542.0 | 246 | 795392 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 500 | Ipopt | 5.256625e6 | 589 | 458592 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 500 | JSOSolvers (tron) | 4.4262915e6 | 445 | 151824 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 500 | JSOSolvers (trunk) | 1.749042e6 | 445 | 120480 | 7 | 9.5090e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 500 | LeastSquaresOptim (Dogleg) | 593292.0 | 88 | 74400 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 500 | LeastSquaresOptim (LM) | 601458.0 | 155 | 69856 | 18 | 7.3225e-16 | true | ok | NaN | NaN | converged |
| 500 | MadNLP | 1.882708e6 | 711 | 341328 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 500 | NonlinearSolve (LM) | 5.86286354e8 | 20043 | 133270800 | 120 | 6.9305e-25 | true | ok | NaN | NaN | StalledSuccess |
| 500 | NonlinearSolve (TrustRegion) | 616999.5 | 978 | 976416 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 500 | Optim (Newton) | 673520.5 | 602 | 1691584 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 500 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 500 | SecondOrderOptimization | 272291.5 | 288 | 559008 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 1000 | CaNNOLeS | 1.316417e6 | 250 | 1610560 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 1000 | Ipopt | 1.01885e7 | 593 | 931520 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 1000 | JSOSolvers (tron) | 9.146313e6 | 446 | 283488 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 1000 | JSOSolvers (trunk) | 3.795041e6 | 447 | 214720 | 7 | 8.5552e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 1000 | LeastSquaresOptim (Dogleg) | 1.2735625e6 | 88 | 140256 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 1000 | LeastSquaresOptim (LM) | 1.165271e6 | 149 | 132064 | 17 | 5.7105e-15 | true | ok | NaN | NaN | converged |
| 1000 | MadNLP | 3.350687e6 | 723 | 633200 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1000 | NonlinearSolve (LM) | 2.290515208e9 | 20482 | 253317472 | 119 | 1.0950e-24 | true | ok | NaN | NaN | StalledSuccess |
| 1000 | NonlinearSolve (TrustRegion) | 1.058625e6 | 985 | 1795264 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 1000 | Optim (Newton) | 1.1709165e6 | 622 | 3366336 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 1000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1000 | SecondOrderOptimization | 594396.0 | 293 | 1090688 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 2500 | CaNNOLeS | 4.695625e6 | 252 | 4207456 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 2500 | Ipopt | 2.7142875e7 | 597 | 2350656 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 2500 | JSOSolvers (tron) | 2.3716667e7 | 448 | 735600 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 2500 | JSOSolvers (trunk) | 9.017291e6 | 447 | 546496 | 7 | 7.4927e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 2500 | LeastSquaresOptim (Dogleg) | 3.1445835e6 | 88 | 362480 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 2500 | LeastSquaresOptim (LM) | 3.1401665e6 | 149 | 344496 | 17 | 5.1568e-15 | true | ok | NaN | NaN | converged |
| 2500 | MadNLP | 1.69303416e8 | 5282 | 1665648 | 25 | 1.0882e-12 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 2500 | NonlinearSolve (LM) | 1.46103565e10 | 874 | 163359088 | 119 | 2.5764e-24 | true | ok | NaN | NaN | StalledSuccess |
| 2500 | NonlinearSolve (TrustRegion) | 4.4015205e6 | 7127 | 6603744 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 2500 | Optim (Newton) | 2.8061455e6 | 628 | 8909056 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 2500 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 2500 | SecondOrderOptimization | 1.2639585e6 | 299 | 2840880 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 5000 | CaNNOLeS | 1.17209995e7 | 254 | 8205184 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 5000 | Ipopt | 5.9310042e7 | 601 | 4716192 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 5000 | JSOSolvers (tron) | 6.9239146e7 | 448 | 1483632 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 5000 | JSOSolvers (trunk) | 2.6619333e7 | 447 | 1058496 | 7 | 6.9280e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 5000 | LeastSquaresOptim (Dogleg) | 5.713375e6 | 88 | 749024 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 5000 | LeastSquaresOptim (LM) | 6.1042705e6 | 148 | 705120 | 17 | 3.7472e-15 | true | ok | NaN | NaN | converged |
| 5000 | MadNLP | 2.8358541e7 | 723 | 3222384 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 5000 | NonlinearSolve (LM) | 3.0422966792e10 | 11945 | 708183312 | 67 | 7.1125e-24 | false | timeout | NaN | NaN | MaxTime; cost test passes |
| 5000 | NonlinearSolve (TrustRegion) | 8.556625e6 | 13186 | 13564096 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 5000 | Optim (Newton) | 5.382646e6 | 753 | 18007248 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 5000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 5000 | SecondOrderOptimization | 2.567917e6 | 299 | 5868128 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 10000 | CaNNOLeS | 3.0135791e7 | 256 | 16004000 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 10000 | Ipopt | 1.20612167e8 | 617 | 8799456 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 10000 | JSOSolvers (tron) | 2.63977313e8 | 450 | 2652112 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 10000 | JSOSolvers (trunk) | 9.8556291e7 | 447 | 1910464 | 7 | 6.5636e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 10000 | LeastSquaresOptim (Dogleg) | 1.12443125e7 | 88 | 1325904 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 10000 | LeastSquaresOptim (LM) | 1.1657854e7 | 148 | 1257488 | 17 | 1.2073e-15 | true | ok | NaN | NaN | converged |
| 10000 | MadNLP | 6.73428955e7 | 723 | 5993376 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 10000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 10000 | NonlinearSolve (TrustRegion) | 1.6162979e7 | 25260 | 25365392 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 10000 | Optim (Newton) | 1.06337915e7 | 628 | 33502464 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 10000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 10000 | SecondOrderOptimization | 5.107667e6 | 299 | 10759440 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 20000 | CaNNOLeS | 7.0276917e7 | 258 | 33158080 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 20000 | Ipopt | 2.681409165e8 | 621 | 17588512 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 20000 | JSOSolvers (tron) | 8.24301542e8 | 450 | 5283792 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 20000 | JSOSolvers (trunk) | 2.85840209e8 | 447 | 3794624 | 7 | 6.3519e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 20000 | LeastSquaresOptim (Dogleg) | 2.3135958e7 | 93 | 2642784 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 20000 | LeastSquaresOptim (LM) | 2.2122042e7 | 158 | 2504416 | 16 | 3.3775e-15 | true | ok | NaN | NaN | converged |
| 20000 | MadNLP | 1.60369396e8 | 732 | 11706096 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 20000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 20000 | NonlinearSolve (TrustRegion) | 3.28093335e7 | 49391 | 50483280 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 20000 | Optim (Newton) | 2.2306291e7 | 628 | 66790656 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 20000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 20000 | SecondOrderOptimization | 1.0376375e7 | 300 | 21492192 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 35000 | CaNNOLeS | 1.37226917e8 | 260 | 55915488 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 35000 | Ipopt | 4.86401542e8 | 625 | 31828320 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 35000 | JSOSolvers (tron) | 2.057086958e9 | 450 | 9392080 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 35000 | JSOSolvers (trunk) | 7.17945417e8 | 447 | 6710976 | 7 | 6.2538e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 35000 | LeastSquaresOptim (Dogleg) | 4.03212505e7 | 93 | 4703584 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 35000 | LeastSquaresOptim (LM) | 3.85692915e7 | 158 | 4462304 | 16 | 1.1779e-15 | true | ok | NaN | NaN | converged |
| 35000 | MadNLP | 1.7368779125e10 | 9473 | 20751808 | 48 | 1.6663e-12 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 35000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 35000 | NonlinearSolve (TrustRegion) | 6.2058521e7 | 85575 | 85090112 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 35000 | Optim (Newton) | 4.4121583e7 | 628 | 117114112 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 35000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 35000 | SecondOrderOptimization | 1.820925e7 | 300 | 38845408 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 50000 | CaNNOLeS | 2.059475e8 | 260 | 81130464 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 50000 | Ipopt | 6.99461875e8 | 625 | 43964768 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 50000 | JSOSolvers (tron) | 1.392357833e9 | 285 | 13070560 | 5 | 5.3154e-17 | true | ok | NaN | NaN | small\_residual |
| 50000 | JSOSolvers (trunk) | 1.168198209e9 | 458 | 9349328 | 8 | 5.2000e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 50000 | LeastSquaresOptim (Dogleg) | 5.77005625e7 | 93 | 6548832 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 50000 | LeastSquaresOptim (LM) | 5.5721854e7 | 158 | 6215392 | 16 | 9.2695e-16 | true | ok | NaN | NaN | converged |
| 50000 | MadNLP | 4.52479917e8 | 732 | 28983536 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 50000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 50000 | NonlinearSolve (TrustRegion) | 1.335773335e8 | 121774 | 120671792 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 50000 | Optim (Newton) | 5.9043354e7 | 640 | 165430720 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 50000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 50000 | SecondOrderOptimization | 3.3461271e7 | 300 | 53347296 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 75000 | CaNNOLeS | 3.14831041e8 | 262 | 120845312 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 75000 | Ipopt | 1.064119875e9 | 629 | 64760224 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 75000 | JSOSolvers (tron) | 2.125393166e9 | 291 | 19493376 | 6 | 2.4189e-18 | true | ok | NaN | NaN | small\_residual |
| 75000 | JSOSolvers (trunk) | 1.812293791e9 | 196 | 13950992 | 9 | 6.8484e-20 | true | ok | NaN | NaN | first\_order |
| 75000 | LeastSquaresOptim (Dogleg) | 8.63064375e7 | 92 | 9758176 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 75000 | LeastSquaresOptim (LM) | 8.8158771e7 | 165 | 9273312 | 17 | 1.1132e-15 | true | ok | NaN | NaN | converged |
| 75000 | MadNLP | 7.116743755e8 | 732 | 43117808 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 75000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 75000 | NonlinearSolve (TrustRegion) | 1.88651583e8 | 182080 | 184186432 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 75000 | Optim (Newton) | 9.09648955e7 | 640 | 246613440 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 75000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 75000 | SecondOrderOptimization | 8.813775e7 | 308 | 79810656 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |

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
