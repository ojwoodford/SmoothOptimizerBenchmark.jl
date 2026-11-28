# Benchmark Results: Sparse Multi-dimensional Rosenbrock

- **Category**: large_sparse
- **Scaling Metric**: Variables n
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T16:32:38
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
| 100 | JuMP | 10041.0 | 5 | 80 | 23875.0 | 9 | 224 |
| 100 | NLLSModel | 258.6463414634146 | 1 | 16 | 2982.1428571428573 | 1 | 64 |
| 100 | Standalone (Sparse) | 233.14893617021278 | 1 | 16 | 5416.0 | 22 | 18544 |
| 250 | JuMP | 24084.0 | 5 | 80 | 60250.0 | 9 | 224 |
| 250 | NLLSModel | 870.2830188679245 | 1 | 16 | 7722.333333333333 | 1 | 64 |
| 250 | Standalone (Sparse) | 499.0 | 1 | 16 | 11125.0 | 23 | 43840 |
| 500 | JuMP | 47334.0 | 5 | 80 | 119166.0 | 9 | 224 |
| 500 | NLLSModel | 1019.7368421052631 | 1 | 16 | 15584.0 | 1 | 64 |
| 500 | Standalone (Sparse) | 950.3809523809524 | 1 | 16 | 22583.0 | 24 | 87152 |
| 1000 | JuMP | 94459.0 | 5 | 80 | 240416.0 | 9 | 224 |
| 1000 | NLLSModel | 1218.1176470588234 | 1 | 16 | 31041.0 | 1 | 64 |
| 1000 | Standalone (Sparse) | 1822.0 | 1 | 16 | 52459.0 | 24 | 173712 |
| 2500 | JuMP | 341250.0 | 5 | 80 | 693542.0 | 9 | 224 |
| 2500 | NLLSModel | 1718.75 | 1 | 16 | 31000.0 | 1 | 64 |
| 2500 | Standalone (Sparse) | 5666.5 | 1 | 16 | 131208.0 | 25 | 466032 |
| 5000 | JuMP | 1.037208e6 | 5 | 80 | 2.498917e6 | 9 | 224 |
| 5000 | NLLSModel | 2536.375 | 1 | 16 | 61041.0 | 1 | 64 |
| 5000 | Standalone (Sparse) | 10542.0 | 1 | 16 | 235084.0 | 25 | 890480 |
| 10000 | JuMP | 2.747583e6 | 5 | 80 | 7.078459e6 | 9 | 224 |
| 10000 | NLLSModel | 4133.4 | 1 | 16 | 124334.0 | 1 | 64 |
| 10000 | Standalone (Sparse) | 22167.0 | 1 | 16 | 500167.0 | 25 | 1731184 |
| 20000 | JuMP | 9.594625e6 | 5 | 80 | 2.5181125e7 | 9 | 224 |
| 20000 | NLLSModel | 7291.0 | 1 | 16 | 250417.0 | 1 | 64 |
| 20000 | Standalone (Sparse) | 41250.0 | 1 | 16 | 858084.0 | 25 | 3428976 |
| 35000 | JuMP | 2.0896583e7 | 5 | 80 | 4.3869583e7 | 9 | 224 |
| 35000 | NLLSModel | 12000.0 | 1 | 16 | 373875.0 | 1 | 64 |
| 35000 | Standalone (Sparse) | 71333.0 | 1 | 16 | 1.519417e6 | 25 | 5964400 |
| 50000 | JuMP | 2.6336459e7 | 5 | 80 | 6.1076834e7 | 9 | 224 |
| 50000 | NLLSModel | 16750.0 | 1 | 16 | 652250.0 | 1 | 64 |
| 50000 | Standalone (Sparse) | 102458.0 | 1 | 16 | 2.295917e6 | 25 | 8487536 |
| 75000 | JuMP | 4.1146292e7 | 5 | 80 | 9.5176125e7 | 9 | 224 |
| 75000 | NLLSModel | 24667.0 | 1 | 16 | 831792.0 | 1 | 64 |
| 75000 | Standalone (Sparse) | 154125.0 | 1 | 16 | 3.305375e6 | 25 | 12649072 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 100 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.000133458 |
| 250 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.000281333 |
| 500 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.000280542 |
| 1000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.000432375 |
| 2500 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.02973875 |
| 5000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.001904917 |
| 10000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.003595584 |
| 20000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.007192875 |
| 35000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.013905209 |
| 50000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.021511083 |
| 75000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.030067375 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 100 | CaNNOLeS | 135770.5 | 218 | 177312 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 100 | Ipopt | 1.596333e6 | 547 | 121552 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 100 | JSOSolvers (tron) | 836646.0 | 421 | 47136 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 100 | JSOSolvers (trunk) | 434291.0 | 426 | 45344 | 7 | 9.2500e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 100 | LeastSquaresOptim (Dogleg) | 134270.5 | 75 | 22064 | 5 | 5.0660e-28 | true | ok | NaN | NaN | converged |
| 100 | LeastSquaresOptim (LM) | 120875.5 | 137 | 19856 | 17 | 1.6425e-15 | true | ok | NaN | NaN | converged |
| 100 | MadNLP | 701208.5 | 674 | 110544 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 100 | NonlinearSolve (LM) | 2.9665292e7 | 810 | 460816 | 120 | 2.5247e-25 | true | ok | NaN | NaN | StalledSuccess |
| 100 | NonlinearSolve (TrustRegion) | 192875.0 | 894 | 223312 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 100 | Optim (Newton) | 212834.0 | 553 | 372912 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 100 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 100 | SecondOrderOptimization | 66646.0 | 233 | 122048 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 250 | CaNNOLeS | 347021.0 | 232 | 403744 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 250 | Ipopt | 2.925e6 | 558 | 231152 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 250 | JSOSolvers (tron) | 2.2060835e6 | 428 | 85216 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 250 | JSOSolvers (trunk) | 911375.0 | 432 | 72816 | 7 | 1.0154e-16 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 250 | LeastSquaresOptim (Dogleg) | 303000.5 | 78 | 40992 | 5 | 5.7069e-28 | true | ok | NaN | NaN | converged |
| 250 | LeastSquaresOptim (LM) | 300208.5 | 146 | 38128 | 18 | 8.3212e-16 | true | ok | NaN | NaN | converged |
| 250 | MadNLP | 3.4345041e7 | 11812 | 376048 | 51 | 2.0488e-12 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 250 | NonlinearSolve (LM) | 1.74019791e8 | 817 | 2028912 | 120 | 4.4480e-25 | true | ok | NaN | NaN | StalledSuccess |
| 250 | NonlinearSolve (TrustRegion) | 354791.5 | 919 | 500896 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 250 | Optim (Newton) | 381312.5 | 576 | 853216 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 250 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 250 | SecondOrderOptimization | 193771.0 | 242 | 278192 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 500 | CaNNOLeS | 678729.0 | 246 | 795392 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 500 | Ipopt | 5.1241665e6 | 589 | 458592 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 500 | JSOSolvers (tron) | 4.2571455e6 | 445 | 151824 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 500 | JSOSolvers (trunk) | 1.660791e6 | 445 | 120480 | 7 | 9.5090e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 500 | LeastSquaresOptim (Dogleg) | 585187.5 | 88 | 74400 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 500 | LeastSquaresOptim (LM) | 592458.0 | 155 | 69856 | 18 | 7.3225e-16 | true | ok | NaN | NaN | converged |
| 500 | MadNLP | 1.825e6 | 711 | 341328 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 500 | NonlinearSolve (LM) | 6.938340625e8 | 20433 | 133277040 | 120 | 6.9305e-25 | true | ok | NaN | NaN | StalledSuccess |
| 500 | NonlinearSolve (TrustRegion) | 593333.0 | 978 | 976416 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 500 | Optim (Newton) | 630604.5 | 602 | 1691584 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 500 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 500 | SecondOrderOptimization | 258624.5 | 288 | 559008 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 1000 | CaNNOLeS | 1.321417e6 | 250 | 1610560 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 1000 | Ipopt | 9.7609375e6 | 593 | 931520 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 1000 | JSOSolvers (tron) | 8.407125e6 | 446 | 283488 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 1000 | JSOSolvers (trunk) | 3.225e6 | 447 | 214720 | 7 | 8.5552e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 1000 | LeastSquaresOptim (Dogleg) | 1.1937085e6 | 88 | 140256 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 1000 | LeastSquaresOptim (LM) | 1.167979e6 | 149 | 132064 | 17 | 5.7105e-15 | true | ok | NaN | NaN | converged |
| 1000 | MadNLP | 3.3544375e6 | 723 | 633200 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1000 | NonlinearSolve (LM) | 2.219233584e9 | 20526 | 253318176 | 119 | 1.0950e-24 | true | ok | NaN | NaN | StalledSuccess |
| 1000 | NonlinearSolve (TrustRegion) | 1.034833e6 | 985 | 1795264 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 1000 | Optim (Newton) | 1.1446665e6 | 622 | 3366336 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 1000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1000 | SecondOrderOptimization | 508229.5 | 293 | 1090688 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 2500 | CaNNOLeS | 3.948583e6 | 252 | 4207456 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 2500 | Ipopt | 2.4877459e7 | 597 | 2350656 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 2500 | JSOSolvers (tron) | 2.1422709e7 | 448 | 735600 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 2500 | JSOSolvers (trunk) | 8.380792e6 | 447 | 546496 | 7 | 7.4927e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 2500 | LeastSquaresOptim (Dogleg) | 3.0955005e6 | 88 | 362480 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 2500 | LeastSquaresOptim (LM) | 3.072541e6 | 149 | 344496 | 17 | 5.1568e-15 | true | ok | NaN | NaN | converged |
| 2500 | MadNLP | 1.52901e8 | 5282 | 1665648 | 25 | 1.0882e-12 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 2500 | NonlinearSolve (LM) | 1.4220474542e10 | 874 | 163359088 | 119 | 2.5764e-24 | true | ok | NaN | NaN | StalledSuccess |
| 2500 | NonlinearSolve (TrustRegion) | 4.121729e6 | 7127 | 6603744 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 2500 | Optim (Newton) | 2.6637705e6 | 628 | 8909056 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 2500 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 2500 | SecondOrderOptimization | 1.075062e6 | 428 | 3060416 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 5000 | CaNNOLeS | 9.949604e6 | 254 | 8205184 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 5000 | Ipopt | 5.84608955e7 | 601 | 4716192 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 5000 | JSOSolvers (tron) | 6.3856167e7 | 448 | 1483632 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 5000 | JSOSolvers (trunk) | 2.3903167e7 | 447 | 1058496 | 7 | 6.9280e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 5000 | LeastSquaresOptim (Dogleg) | 5.6623955e6 | 88 | 749024 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 5000 | LeastSquaresOptim (LM) | 5.954375e6 | 148 | 705120 | 17 | 3.7472e-15 | true | ok | NaN | NaN | converged |
| 5000 | MadNLP | 2.2394125e7 | 723 | 3222384 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 5000 | NonlinearSolve (LM) | 3.004635e10 | 12133 | 718703312 | 68 | 7.1108e-24 | false | timeout | NaN | NaN | MaxTime; cost test passes |
| 5000 | NonlinearSolve (TrustRegion) | 7.9470205e6 | 13186 | 13564096 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 5000 | Optim (Newton) | 5.3187085e6 | 628 | 18005248 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 5000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 5000 | SecondOrderOptimization | 2.125812e6 | 428 | 6271984 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 10000 | CaNNOLeS | 2.7439333e7 | 256 | 15856544 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 10000 | Ipopt | 2.0117485e9 | 617 | 8799456 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 10000 | JSOSolvers (tron) | 3.946635205e8 | 450 | 2652112 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 10000 | JSOSolvers (trunk) | 9.3960917e7 | 447 | 1910464 | 7 | 6.5636e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 10000 | LeastSquaresOptim (Dogleg) | 1.19450625e7 | 88 | 1325904 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 10000 | LeastSquaresOptim (LM) | 1.22713535e7 | 148 | 1257488 | 17 | 1.2073e-15 | true | ok | NaN | NaN | converged |
| 10000 | MadNLP | 5.91777505e7 | 723 | 5993376 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 10000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 10000 | NonlinearSolve (TrustRegion) | 1.64035625e7 | 25260 | 25365392 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 10000 | Optim (Newton) | 1.10384585e7 | 628 | 33502464 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 10000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 10000 | SecondOrderOptimization | 4.196125e6 | 428 | 11507360 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 20000 | CaNNOLeS | 6.87234165e7 | 258 | 33158080 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 20000 | Ipopt | 2.048289667e9 | 621 | 17588512 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 20000 | JSOSolvers (tron) | 8.17359e8 | 450 | 5283792 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 20000 | JSOSolvers (trunk) | 2.54750209e8 | 447 | 3794624 | 7 | 6.3519e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 20000 | LeastSquaresOptim (Dogleg) | 2.5102208e7 | 93 | 2642784 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 20000 | LeastSquaresOptim (LM) | 2.453875e7 | 158 | 2504416 | 16 | 3.3775e-15 | true | ok | NaN | NaN | converged |
| 20000 | MadNLP | 1.611863125e8 | 732 | 11706096 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 20000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 20000 | NonlinearSolve (TrustRegion) | 3.589125e7 | 49413 | 50483632 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 20000 | Optim (Newton) | 2.4177396e7 | 628 | 66790656 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 20000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 20000 | SecondOrderOptimization | 1.71078335e7 | 429 | 22977392 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 35000 | CaNNOLeS | 1.3322025e8 | 260 | 55456736 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 35000 | Ipopt | 2.207126708e9 | 625 | 31828320 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 35000 | JSOSolvers (tron) | 2.068532375e9 | 450 | 9392080 | 6 | 5.1615e-17 | true | ok | NaN | NaN | small\_residual |
| 35000 | JSOSolvers (trunk) | 6.57048084e8 | 447 | 6710976 | 7 | 6.2538e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 35000 | LeastSquaresOptim (Dogleg) | 4.6985209e7 | 93 | 4703584 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 35000 | LeastSquaresOptim (LM) | 4.4775e7 | 158 | 4462304 | 16 | 1.1779e-15 | true | ok | NaN | NaN | converged |
| 35000 | MadNLP | 1.7280147333e10 | 9473 | 20751808 | 48 | 1.6663e-12 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 35000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 35000 | NonlinearSolve (TrustRegion) | 7.8062125e7 | 85597 | 85090464 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 35000 | Optim (Newton) | 4.2600833e7 | 640 | 117114304 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 35000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 35000 | SecondOrderOptimization | 2.3642334e7 | 429 | 40494448 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 50000 | CaNNOLeS | 2.02903625e8 | 260 | 77788128 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 50000 | Ipopt | 2.520838416e9 | 625 | 43964768 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 50000 | JSOSolvers (tron) | 1.502593291e9 | 285 | 13070560 | 5 | 5.3154e-17 | true | ok | NaN | NaN | small\_residual |
| 50000 | JSOSolvers (trunk) | 1.10778525e9 | 458 | 9349328 | 8 | 5.2000e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 50000 | LeastSquaresOptim (Dogleg) | 7.8045209e7 | 93 | 6548832 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 50000 | LeastSquaresOptim (LM) | 6.8168646e7 | 158 | 6215392 | 16 | 9.2695e-16 | true | ok | NaN | NaN | converged |
| 50000 | MadNLP | 4.44466209e8 | 732 | 28983536 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 50000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 50000 | NonlinearSolve (TrustRegion) | 1.088865e8 | 121772 | 120671760 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 50000 | Optim (Newton) | 6.0557667e7 | 628 | 165332224 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 50000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 50000 | SecondOrderOptimization | 3.2064062e7 | 429 | 59321712 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 75000 | CaNNOLeS | 3.10380333e8 | 262 | 120763392 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 75000 | Ipopt | 2.855855958e9 | 629 | 64973216 | 5 | 1.8489e-29 | true | ok | NaN | NaN | first\_order |
| 75000 | JSOSolvers (tron) | 2.176328333e9 | 291 | 19493376 | 6 | 2.4189e-18 | true | ok | NaN | NaN | small\_residual |
| 75000 | JSOSolvers (trunk) | 1.7553525e9 | 196 | 13950992 | 9 | 6.8484e-20 | true | ok | NaN | NaN | first\_order |
| 75000 | LeastSquaresOptim (Dogleg) | 1.04682375e8 | 92 | 9758176 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 75000 | LeastSquaresOptim (LM) | 1.028604785e8 | 165 | 9273312 | 17 | 1.1132e-15 | true | ok | NaN | NaN | converged |
| 75000 | MadNLP | 6.904350835e8 | 732 | 43117808 | 5 | 3.4126e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 75000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 5000 |
| 75000 | NonlinearSolve (TrustRegion) | 1.39892667e8 | 182078 | 184137248 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 75000 | Optim (Newton) | 8.7061417e7 | 648 | 246220352 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 75000 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 75000 | SecondOrderOptimization | 8.9734709e7 | 429 | 86456688 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |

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
