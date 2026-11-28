# Benchmark Results: Nonlinear 3D Pose Chain

- **Category**: large_sparse
- **Scaling Metric**: Poses N
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T21:59:53
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=1, Julia threads=8, BLAS threads=1
- **Git Commit**: fb3e478
- **Dependency Commits**: BlockLinearSystems f7c3531, DampedLinearSolve 8dee976, NLLSModel a329cad, OptimizationVariableInterface cd7c159, SecondOrderOptimization 259dd69

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 50 | JuMP | 25333.0 | 5 | 80 | 59083.0 | 9 | 224 |
| 50 | NLLSModel (Sparse) | 1002.1 | 1 | 16 | 5583.25 | 1 | 64 |
| 50 | Standalone (Sparse) | 891.304347826087 | 1 | 16 | 18500.0 | 22 | 118000 |
| 100 | JuMP | 51167.0 | 5 | 80 | 120583.0 | 9 | 224 |
| 100 | NLLSModel (Sparse) | 2094.7272727272725 | 1 | 16 | 11459.0 | 1 | 64 |
| 100 | Standalone (Sparse) | 1886.3636363636363 | 1 | 16 | 33917.0 | 24 | 268704 |
| 200 | JuMP | 102750.0 | 5 | 80 | 241083.0 | 9 | 224 |
| 200 | NLLSModel (Sparse) | 4333.2 | 1 | 16 | 23291.0 | 1 | 64 |
| 200 | Standalone (Sparse) | 3840.3333333333335 | 1 | 16 | 70583.0 | 24 | 504000 |
| 400 | JuMP | 204750.0 | 5 | 80 | 489208.0 | 9 | 224 |
| 400 | NLLSModel (Sparse) | 8959.0 | 1 | 16 | 47291.0 | 1 | 64 |
| 400 | Standalone (Sparse) | 7944.666666666667 | 1 | 16 | 145250.0 | 24 | 1007408 |
| 800 | JuMP | 474667.0 | 5 | 80 | 1.266375e6 | 9 | 224 |
| 800 | NLLSModel (Sparse) | 17000.0 | 1 | 16 | 93500.0 | 1 | 64 |
| 800 | Standalone (Sparse) | 15375.0 | 1 | 16 | 310458.0 | 25 | 2014320 |
| 1200 | JuMP | 901958.0 | 5 | 80 | 3.088667e6 | 9 | 224 |
| 1200 | NLLSModel (Sparse) | 26084.0 | 1 | 16 | 139375.0 | 1 | 64 |
| 1200 | Standalone (Sparse) | 23500.0 | 1 | 16 | 435875.0 | 25 | 3019376 |
| 2000 | JuMP | 2.093208e6 | 5 | 80 | 7.475e6 | 9 | 224 |
| 2000 | NLLSModel (Sparse) | 45000.0 | 1 | 16 | 233875.0 | 1 | 64 |
| 2000 | Standalone (Sparse) | 39334.0 | 1 | 16 | 776375.0 | 25 | 5331568 |
| 3500 | JuMP | 5.462875e6 | 5 | 80 | 1.3985708e7 | 9 | 224 |
| 3500 | NLLSModel (Sparse) | 77292.0 | 1 | 16 | 439750.0 | 1 | 64 |
| 3500 | Standalone (Sparse) | 69459.0 | 1 | 16 | 1.261125e6 | 25 | 8794736 |
| 5000 | JuMP | 9.303584e6 | 5 | 80 | 2.6624166e7 | 9 | 224 |
| 5000 | NLLSModel (Sparse) | 111958.0 | 1 | 16 | 587459.0 | 1 | 64 |
| 5000 | Standalone (Sparse) | 101250.0 | 1 | 16 | 1.822958e6 | 25 | 12583536 |
| 7500 | JuMP | 1.5994291e7 | 5 | 80 | 3.9179417e7 | 9 | 224 |
| 7500 | NLLSModel (Sparse) | 165792.0 | 1 | 16 | 880334.0 | 1 | 64 |
| 7500 | Standalone (Sparse) | 151500.0 | 1 | 16 | 2.458708e6 | 25 | 18866800 |
| 10000 | JuMP | 2.142075e7 | 5 | 80 | 5.9875833e7 | 9 | 224 |
| 10000 | NLLSModel (Sparse) | 226542.0 | 1 | 16 | 1.179708e6 | 1 | 64 |
| 10000 | Standalone (Sparse) | 206083.0 | 1 | 16 | 3.269291e6 | 25 | 25133680 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 50 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000108917 |
| 100 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.00021275 |
| 200 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000413875 |
| 400 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000753125 |
| 800 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.001523875 |
| 1200 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.0022705 |
| 2000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.003713542 |
| 3500 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.007114875 |
| 5000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.009416417 |
| 7500 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.014032584 |
| 10000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.020091542 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 50 | CaNNOLeS | 318645.5 | 220 | 185760 | 5 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | Ipopt | 1.2463335e6 | 431 | 100032 | 3 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | JSOSolvers (tron) | 3.060125e6 | 642 | 62224 | 19 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | JSOSolvers (trunk) | 2.7036045e6 | 518 | 45952 | 22 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | LeastSquaresOptim (Dogleg) | 410541.0 | 70 | 29696 | 4 | 1.0114e-01 | true | ok | NaN | NaN | converged |
| 50 | LeastSquaresOptim (LM) | 782229.5 | 102 | 37664 | 8 | 1.0114e-01 | true | ok | NaN | NaN | converged |
| 50 | MadNLP | 788812.5 | 619 | 126368 | 4 | 1.0114e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 50 | NonlinearSolve (LM) | 4.0822583e7 | 808 | 661360 | 124 | 1.0114e-01 | true | ok | NaN | NaN | StalledSuccess |
| 50 | NonlinearSolve (TrustRegion) | 875833.0 | 1047 | 1218320 | 37 | 1.0114e-01 | true | ok | NaN | NaN | StalledSuccess |
| 50 | Optim (Newton) | 452375.0 | 570 | 1528512 | 5 | 1.0114e-01 | true | ok | NaN | NaN | converged |
| 50 | SecondOrderOptimization | 119416.0 | 244 | 208448 | 4 | 1.0114e-01 | true | ok | NaN | NaN | rel\_dcost |
| 100 | CaNNOLeS | 634062.0 | 244 | 378656 | 5 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | Ipopt | 2.3864585e6 | 513 | 203184 | 4 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | JSOSolvers (tron) | 7.8801045e6 | 824 | 106320 | 25 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | JSOSolvers (trunk) | 7.5910205e6 | 712 | 79696 | 34 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | LeastSquaresOptim (Dogleg) | 952624.5 | 86 | 52944 | 4 | 1.0634e-01 | true | ok | NaN | NaN | converged |
| 100 | LeastSquaresOptim (LM) | 1.655438e6 | 117 | 59632 | 8 | 1.0634e-01 | true | ok | NaN | NaN | converged |
| 100 | MadNLP | 1.195896e6 | 654 | 205008 | 4 | 1.0634e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 100 | NonlinearSolve (LM) | 1.585273125e8 | 1665 | 2066368 | 124 | 1.0634e-01 | true | ok | NaN | NaN | StalledSuccess |
| 100 | NonlinearSolve (TrustRegion) | 2.274667e6 | 1210 | 3491792 | 48 | 1.0634e-01 | true | ok | NaN | NaN | StalledSuccess |
| 100 | Optim (Newton) | 804771.5 | 602 | 3324128 | 5 | 1.0634e-01 | true | ok | NaN | NaN | converged |
| 100 | SecondOrderOptimization | 247083.5 | 276 | 418736 | 4 | 1.0634e-01 | true | ok | NaN | NaN | rel\_dcost |
| 200 | CaNNOLeS | 1.266792e6 | 250 | 752512 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | Ipopt | 4.263646e6 | 515 | 353456 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | JSOSolvers (tron) | 1.68154165e7 | 868 | 176304 | 26 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | JSOSolvers (trunk) | 1.7087229e7 | 793 | 130048 | 40 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | LeastSquaresOptim (Dogleg) | 2.160667e6 | 86 | 87952 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 200 | LeastSquaresOptim (LM) | 4.0384585e6 | 124 | 92848 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 200 | MadNLP | 2.4029375e6 | 678 | 362224 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 200 | NonlinearSolve (LM) | 6.25578437e8 | 21477 | 123827056 | 124 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 200 | NonlinearSolve (TrustRegion) | 3.467229e6 | 1176 | 5623568 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 200 | Optim (Newton) | 1.470062e6 | 622 | 6434528 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 200 | SecondOrderOptimization | 468000.0 | 285 | 823888 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 400 | CaNNOLeS | 2.6172495e6 | 252 | 1541024 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | Ipopt | 8.308021e6 | 519 | 694928 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | JSOSolvers (tron) | 3.6474167e7 | 931 | 315120 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | JSOSolvers (trunk) | 3.401325e7 | 791 | 223136 | 37 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | LeastSquaresOptim (Dogleg) | 4.865709e6 | 86 | 157840 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 400 | LeastSquaresOptim (LM) | 9.128292e6 | 126 | 161552 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 400 | MadNLP | 4.504896e6 | 678 | 674608 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 400 | NonlinearSolve (LM) | 5.97565575e9 | 54889 | 661945360 | 323 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 400 | NonlinearSolve (TrustRegion) | 1.210425e7 | 3994 | 12213248 | 49 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 400 | Optim (Newton) | 2.8480205e6 | 622 | 12769664 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 400 | SecondOrderOptimization | 878104.0 | 308 | 1629440 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 800 | CaNNOLeS | 6.239062e6 | 254 | 3208128 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | Ipopt | 1.79368745e7 | 523 | 1488400 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | JSOSolvers (tron) | 7.9591792e7 | 957 | 588000 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | JSOSolvers (trunk) | 8.179875e7 | 869 | 413248 | 44 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | LeastSquaresOptim (Dogleg) | 9.9641875e6 | 86 | 297744 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 800 | LeastSquaresOptim (LM) | 1.8951021e7 | 126 | 292016 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 800 | MadNLP | 1.07312705e7 | 678 | 1348816 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 800 | NonlinearSolve (LM) | 3.0060605167e10 | 870 | 106151568 | 382 | 1.0651e-01 | false | timeout | NaN | NaN | MaxTime; cost test passes |
| 800 | NonlinearSolve (TrustRegion) | 2.2985334e7 | 6798 | 26426464 | 42 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 800 | Optim (Newton) | 5.453875e6 | 628 | 24948992 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 800 | SecondOrderOptimization | 1.738813e6 | 311 | 3247440 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 1200 | CaNNOLeS | 1.1723354e7 | 256 | 4584416 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | Ipopt | 3.0435208e7 | 527 | 2245200 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | JSOSolvers (tron) | 1.51803125e8 | 986 | 869456 | 28 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | JSOSolvers (trunk) | 1.4774175e8 | 843 | 596320 | 42 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | LeastSquaresOptim (Dogleg) | 1.5350646e7 | 86 | 445840 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 1200 | LeastSquaresOptim (LM) | 2.70870415e7 | 126 | 428624 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 1200 | MadNLP | 1.8497292e7 | 678 | 2019952 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1200 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 1200 | NonlinearSolve (TrustRegion) | 3.03714585e7 | 9523 | 36441248 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 1200 | Optim (Newton) | 8.191604e6 | 628 | 37102848 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 1200 | SecondOrderOptimization | 2.599292e6 | 315 | 4794864 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 2000 | CaNNOLeS | 2.387275e7 | 256 | 7369696 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | Ipopt | 5.5934667e7 | 529 | 3791184 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | JSOSolvers (tron) | 4.39257042e8 | 926 | 1392912 | 26 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | JSOSolvers (trunk) | 4.16841167e8 | 802 | 971184 | 38 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | LeastSquaresOptim (Dogleg) | 2.5228125e7 | 85 | 708368 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 2000 | LeastSquaresOptim (LM) | 4.5348292e7 | 126 | 677264 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 2000 | MadNLP | 3.7794333e7 | 678 | 3358128 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 2000 | NonlinearSolve (TrustRegion) | 5.1003792e7 | 15048 | 60565296 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 2000 | Optim (Newton) | 1.38189585e7 | 628 | 61412608 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 2000 | SecondOrderOptimization | 4.3497915e6 | 315 | 7994016 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 3500 | CaNNOLeS | 5.3661125e7 | 258 | 12628992 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | Ipopt | 1.05205959e8 | 537 | 6080976 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | JSOSolvers (tron) | 1.071623208e9 | 961 | 2514848 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | JSOSolvers (trunk) | 9.96724708e8 | 807 | 1708704 | 38 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | LeastSquaresOptim (Dogleg) | 4.4743e7 | 85 | 1300368 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 3500 | LeastSquaresOptim (LM) | 6.918275e7 | 124 | 1219216 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 3500 | MadNLP | 8.6371625e7 | 678 | 5714128 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 3500 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 3500 | NonlinearSolve (TrustRegion) | 1.27770917e8 | 25381 | 106608976 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 3500 | Optim (Newton) | 2.9919959e7 | 628 | 107914496 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 3500 | SecondOrderOptimization | 7.63875e6 | 319 | 13963312 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 5000 | CaNNOLeS | 8.4971375e7 | 260 | 18592800 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | Ipopt | 1.606872085e8 | 547 | 9255920 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | JSOSolvers (tron) | 1.827921166e9 | 964 | 3452976 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | JSOSolvers (trunk) | 1.837912041e9 | 859 | 2366560 | 44 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | LeastSquaresOptim (Dogleg) | 6.36754165e7 | 85 | 1778192 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 5000 | LeastSquaresOptim (LM) | 9.872225e7 | 124 | 1667632 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 5000 | MadNLP | 1.43906083e8 | 678 | 7899248 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 5000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 5000 | NonlinearSolve (TrustRegion) | 1.672409785e8 | 35709 | 150871936 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 5000 | Optim (Newton) | 4.0111041e7 | 664 | 152749888 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 5000 | SecondOrderOptimization | 1.0787708e7 | 319 | 19821792 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 7500 | CaNNOLeS | 1.30035709e8 | 260 | 26735648 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | Ipopt | 2.32418875e8 | 547 | 12846064 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | JSOSolvers (tron) | 3.609803125e9 | 959 | 4804416 | 28 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | JSOSolvers (trunk) | 3.71941675e9 | 896 | 3302224 | 48 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | LeastSquaresOptim (Dogleg) | 9.6248417e7 | 89 | 2470608 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 7500 | LeastSquaresOptim (LM) | 1.51252708e8 | 133 | 2316256 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 7500 | MadNLP | 2.30986625e8 | 687 | 11529760 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 7500 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 7500 | NonlinearSolve (TrustRegion) | 2.40917583e8 | 52902 | 224944672 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 7500 | Optim (Newton) | 6.2783875e7 | 648 | 233211456 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 7500 | SecondOrderOptimization | 1.6302917e7 | 319 | 29453872 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 10000 | CaNNOLeS | 1.744906665e8 | 262 | 36697152 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | Ipopt | 3.24009833e8 | 551 | 17930288 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | JSOSolvers (tron) | 6.083764084e9 | 1065 | 6456096 | 32 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | JSOSolvers (trunk) | 5.235840583e9 | 854 | 4414320 | 44 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | LeastSquaresOptim (Dogleg) | 1.2810275e8 | 89 | 3326672 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 10000 | LeastSquaresOptim (LM) | 2.02485333e8 | 133 | 3111904 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 10000 | MadNLP | 3.43300583e8 | 687 | 15258144 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 10000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 10000 | NonlinearSolve (TrustRegion) | 3.109847705e8 | 70092 | 299466320 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 10000 | Optim (Newton) | 8.5240583e7 | 648 | 304809536 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 10000 | SecondOrderOptimization | 2.2040396e7 | 319 | 40271760 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |

---

## Linear Solve Followed

What each row other than SecondOrderOptimization's ran of the case's recommended linear solve: the package's option where it offers one, else its default.

| Size | Row | Linear Solve |
|:---|:---|:---|
| 50 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 50 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 50 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 50 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 50 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 50 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 50 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 50 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 50 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 50 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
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
| 200 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 200 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 200 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 200 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 200 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 200 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 200 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 200 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 200 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 200 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 400 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 400 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 400 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 400 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 400 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 400 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 400 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 400 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 400 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 400 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 800 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 800 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 800 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 800 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 800 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 800 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 800 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 800 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 800 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 800 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1200 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1200 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1200 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1200 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1200 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 1200 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 1200 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 1200 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 1200 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 1200 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2000 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 2000 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 2000 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 2000 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 2000 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 2000 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 2000 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 2000 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 2000 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 2000 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3500 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 3500 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 3500 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 3500 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 3500 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 3500 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 3500 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 3500 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 3500 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 3500 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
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
| 7500 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 7500 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 7500 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 7500 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 7500 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 7500 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 7500 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 7500 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 7500 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 7500 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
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
