# Benchmark Results: Nonlinear 3D Pose Chain

- **Category**: large_sparse
- **Scaling Metric**: Poses N
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T19:33:45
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
| 50 | JuMP | 153.0 | 1 | 16 | 28667.0 | 1 | 32 |
| 50 | NLLSModel (Sparse) | 960.2272727272727 | 1 | 16 | 5489.75 | 1 | 64 |
| 50 | Standalone (Sparse) | 860.5217391304348 | 1 | 16 | 16792.0 | 22 | 118000 |
| 100 | JuMP | 209.62886597938143 | 1 | 16 | 57917.0 | 1 | 32 |
| 100 | NLLSModel (Sparse) | 1924.2727272727273 | 1 | 16 | 11209.0 | 1 | 64 |
| 100 | Standalone (Sparse) | 1729.1666666666667 | 1 | 16 | 32375.0 | 24 | 268704 |
| 200 | JuMP | 303.030303030303 | 1 | 16 | 114500.0 | 1 | 32 |
| 200 | NLLSModel (Sparse) | 4020.8333333333335 | 1 | 16 | 22792.0 | 1 | 64 |
| 200 | Standalone (Sparse) | 3631.8333333333335 | 1 | 16 | 65417.0 | 24 | 504000 |
| 400 | JuMP | 490.38461538461536 | 1 | 16 | 235083.0 | 1 | 32 |
| 400 | NLLSModel (Sparse) | 8194.333333333334 | 1 | 16 | 46167.0 | 1 | 64 |
| 400 | Standalone (Sparse) | 7347.333333333333 | 1 | 16 | 130750.0 | 24 | 1007408 |
| 800 | JuMP | 862.8333333333334 | 1 | 16 | 465125.0 | 1 | 32 |
| 800 | NLLSModel (Sparse) | 16458.0 | 1 | 16 | 91541.0 | 1 | 64 |
| 800 | Standalone (Sparse) | 14917.0 | 1 | 16 | 276416.0 | 25 | 2014320 |
| 1200 | JuMP | 1240.1764705882354 | 1 | 16 | 717583.0 | 1 | 32 |
| 1200 | NLLSModel (Sparse) | 24750.0 | 1 | 16 | 137000.0 | 1 | 64 |
| 1200 | Standalone (Sparse) | 22584.0 | 1 | 16 | 407291.0 | 25 | 3019376 |
| 2000 | JuMP | 2007.5454545454545 | 1 | 16 | 1.254583e6 | 1 | 32 |
| 2000 | NLLSModel (Sparse) | 41792.0 | 1 | 16 | 228541.0 | 1 | 64 |
| 2000 | Standalone (Sparse) | 37917.0 | 1 | 16 | 692041.0 | 25 | 5069424 |
| 3500 | JuMP | 3479.1666666666665 | 1 | 16 | 2.191625e6 | 1 | 32 |
| 3500 | NLLSModel (Sparse) | 73833.0 | 1 | 16 | 400750.0 | 1 | 64 |
| 3500 | Standalone (Sparse) | 68541.0 | 1 | 16 | 1.122958e6 | 25 | 8794736 |
| 5000 | JuMP | 4875.0 | 1 | 16 | 3.230125e6 | 1 | 32 |
| 5000 | NLLSModel (Sparse) | 106417.0 | 1 | 16 | 576000.0 | 1 | 64 |
| 5000 | Standalone (Sparse) | 97250.0 | 1 | 16 | 1.632041e6 | 25 | 12583536 |
| 7500 | JuMP | 7208.333333333333 | 1 | 16 | 5.070375e6 | 1 | 32 |
| 7500 | NLLSModel (Sparse) | 160875.0 | 1 | 16 | 866917.0 | 1 | 64 |
| 7500 | Standalone (Sparse) | 187750.0 | 1 | 16 | 2.417417e6 | 25 | 18866800 |
| 10000 | JuMP | 9667.0 | 1 | 16 | 7.032083e6 | 1 | 32 |
| 10000 | NLLSModel (Sparse) | 218708.0 | 1 | 16 | 1.164125e6 | 1 | 64 |
| 10000 | Standalone (Sparse) | 200584.0 | 1 | 16 | 3.179125e6 | 25 | 25133680 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommendations are pinned: computed before this run (`data/pinned_recommendations.toml`), not asked again. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 50 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000347708 |
| 100 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000519167 |
| 200 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000830833 |
| 400 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.001612584 |
| 800 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.003087041 |
| 1200 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.004050792 |
| 2000 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.006608666 |
| 3500 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.011503792 |
| 5000 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.016310625 |
| 7500 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.024512208 |
| 10000 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.03472875 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 50 | CaNNOLeS | 315416.0 | 236 | 188640 | 5 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | Ipopt | 1.2338125e6 | 426 | 104544 | 3 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | JSOSolvers | 3.0158955e6 | 2614 | 1332128 | 22 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | LeastSquaresOptim | 402125.0 | 70 | 29696 | 4 | 1.0114e-01 | true | ok | NaN | NaN | converged |
| 50 | MadNLP | 585875.0 | 662 | 190688 | 4 | 1.0114e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 50 | NonlinearSolve | 3.1816875e6 | 3360 | 7925024 | 37 | 1.0114e-01 | true | ok | NaN | NaN | StalledSuccess |
| 50 | Optim | 415292.0 | 570 | 1528512 | 5 | 1.0114e-01 | true | ok | NaN | NaN | converged |
| 50 | SecondOrderOptimization | 209979.5 | 330 | 574144 | 4 | 1.0114e-01 | true | ok | NaN | NaN | rel\_dcost |
| 100 | CaNNOLeS | 635666.5 | 270 | 377856 | 5 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | Ipopt | 2.3357915e6 | 526 | 219744 | 4 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | JSOSolvers | 8.126042e6 | 4894 | 4080400 | 34 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | LeastSquaresOptim | 992749.5 | 86 | 52944 | 4 | 1.0634e-01 | true | ok | NaN | NaN | converged |
| 100 | MadNLP | 857354.5 | 712 | 342880 | 4 | 1.0634e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 100 | NonlinearSolve | 7.3265005e6 | 4503 | 22468672 | 47 | 1.0634e-01 | true | ok | NaN | NaN | StalledSuccess |
| 100 | Optim | 710625.0 | 602 | 3324128 | 5 | 1.0634e-01 | true | ok | NaN | NaN | converged |
| 100 | SecondOrderOptimization | 380354.0 | 352 | 1156272 | 4 | 1.0634e-01 | true | ok | NaN | NaN | rel\_dcost |
| 200 | CaNNOLeS | 1.2706045e6 | 276 | 788576 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | Ipopt | 4.172729e6 | 528 | 425312 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | JSOSolvers | 1.755625e7 | 5484 | 8995872 | 40 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | LeastSquaresOptim | 2.1035415e6 | 86 | 87952 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 200 | MadNLP | 1.66525e6 | 761 | 649712 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 200 | NonlinearSolve | 1.1334479e7 | 3873 | 35475408 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 200 | Optim | 1.366146e6 | 858 | 6438304 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 200 | SecondOrderOptimization | 763750.0 | 371 | 2298352 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 400 | CaNNOLeS | 2.542271e6 | 276 | 1585248 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | Ipopt | 8.1398335e6 | 530 | 811808 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | JSOSolvers | 3.48161455e7 | 5464 | 17800704 | 37 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | LeastSquaresOptim | 4.7688125e6 | 86 | 157840 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 400 | MadNLP | 3.113938e6 | 761 | 1265200 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 400 | NonlinearSolve | 3.2015583e7 | 5569 | 93622384 | 49 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 400 | Optim | 2.680271e6 | 622 | 12769664 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 400 | SecondOrderOptimization | 1.467271e6 | 394 | 4667552 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 800 | CaNNOLeS | 5.8448955e6 | 276 | 3285088 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | Ipopt | 1.72972495e7 | 532 | 1711744 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | JSOSolvers | 8.26273955e7 | 6059 | 39309760 | 44 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | LeastSquaresOptim | 9.7939585e6 | 86 | 297744 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 800 | MadNLP | 5.8983755e6 | 761 | 2586576 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 800 | NonlinearSolve | 4.60174375e7 | 4049 | 133707632 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 800 | Optim | 5.306021e6 | 688 | 24949952 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 800 | SecondOrderOptimization | 2.867604e6 | 397 | 9044208 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 1200 | CaNNOLeS | 1.02312915e7 | 276 | 4530272 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | Ipopt | 2.7568042e7 | 534 | 2386592 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | JSOSolvers | 1.61182292e8 | 5861 | 50712032 | 42 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | LeastSquaresOptim | 1.50809375e7 | 86 | 445840 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 1200 | MadNLP | 8.816146e6 | 761 | 3896688 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1200 | NonlinearSolve | 6.8681959e7 | 4129 | 198726256 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 1200 | Optim | 7.97725e6 | 628 | 37102848 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 1200 | SecondOrderOptimization | 4.2717295e6 | 401 | 13151632 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 2000 | CaNNOLeS | 2.1606542e7 | 276 | 7708768 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | Ipopt | 5.0884208e7 | 536 | 4522400 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | JSOSolvers | 4.4594825e8 | 5547 | 95710800 | 38 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | LeastSquaresOptim | 2.4792354e7 | 85 | 708368 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 2000 | MadNLP | 1.48036875e7 | 761 | 6463664 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2000 | NonlinearSolve | 1.14174166e8 | 4121 | 325736944 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 2000 | Optim | 1.46140835e7 | 660 | 61413120 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 2000 | SecondOrderOptimization | 7.0834585e6 | 401 | 21839424 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 3500 | CaNNOLeS | 5.0411771e7 | 276 | 12918880 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | Ipopt | 9.9219125e7 | 542 | 6959616 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | JSOSolvers | 1.007400458e9 | 5584 | 144749056 | 38 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | LeastSquaresOptim | 4.4141583e7 | 85 | 1300368 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 3500 | MadNLP | 2.5870959e7 | 761 | 11129808 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 3500 | NonlinearSolve | 1.984070415e8 | 4119 | 577597904 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 3500 | Optim | 2.4397083e7 | 640 | 107914688 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 3500 | SecondOrderOptimization | 1.2451167e7 | 405 | 38130640 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 5000 | CaNNOLeS | 7.5434542e7 | 276 | 18653280 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | Ipopt | 1.4638375e8 | 550 | 10118144 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | JSOSolvers | 2.01395525e9 | 5983 | 232217120 | 44 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | LeastSquaresOptim | 6.3724354e7 | 85 | 1778192 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 5000 | MadNLP | 3.8174875e7 | 761 | 15346544 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 5000 | NonlinearSolve | 2.87332e8 | 4143 | 812893008 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 5000 | Optim | 3.4244291e7 | 628 | 152749312 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 5000 | SecondOrderOptimization | 1.79891665e7 | 415 | 53868832 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 7500 | CaNNOLeS | 1.12037209e8 | 276 | 27500640 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | Ipopt | 2.19731917e8 | 550 | 14887936 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | JSOSolvers | 3.823621375e9 | 6266 | 351024784 | 48 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | LeastSquaresOptim | 9.6377375e7 | 89 | 2470608 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 7500 | MadNLP | 5.705625e7 | 770 | 22466848 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 7500 | NonlinearSolve | 4.32014458e8 | 4147 | 1264001936 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 7500 | Optim | 5.3322229e7 | 684 | 233212032 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 7500 | SecondOrderOptimization | 2.6813125e7 | 417 | 80769680 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 10000 | CaNNOLeS | 1.57100583e8 | 276 | 36462688 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | Ipopt | 2.89930396e8 | 552 | 19365920 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | JSOSolvers | 4.862885791e9 | 5945 | 435689040 | 44 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | LeastSquaresOptim | 1.28142417e8 | 89 | 3326672 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 10000 | MadNLP | 7.7271042e7 | 779 | 29816240 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 10000 | NonlinearSolve | 5.788056455e8 | 4153 | 1708098544 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 10000 | Optim | 7.4519166e7 | 628 | 312837376 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 10000 | SecondOrderOptimization | 3.6377875e7 | 416 | 105874400 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |

---

## Recommendation Followed

What each row other than SecondOrderOptimization's ran of the case's recommendation: its package's method for the recommended iterator where it has one, else its nearest, and the package's option for the recommended linear solve where it offers one, else its default.

| Size | Row | Iterator | Linear Solve |
|:---|:---|:---|:---|
| 50 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 50 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 50 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 50 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 50 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 50 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 50 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 100 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 100 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 100 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 100 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 100 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 100 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 100 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 200 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 200 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 200 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 200 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 200 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 200 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 200 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 400 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 400 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 400 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 400 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 400 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 400 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 400 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 800 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 800 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 800 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 800 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 800 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 800 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 800 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1200 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1200 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1200 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 1200 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 1200 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 1200 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 1200 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2000 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 2000 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 2000 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 2000 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 2000 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 2000 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 2000 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3500 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 3500 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 3500 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 3500 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 3500 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 3500 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 3500 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 5000 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 5000 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 5000 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 5000 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 5000 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 5000 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 5000 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 7500 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 7500 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 7500 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 7500 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 7500 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 7500 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 7500 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10000 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 10000 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 10000 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 10000 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 10000 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 10000 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 10000 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
