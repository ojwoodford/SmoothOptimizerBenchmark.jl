# Benchmark Results: Nonlinear 3D Pose Chain

- **Category**: large_sparse
- **Scaling Metric**: Poses N
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-08T09:47:36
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
| 50 | JuMP | 834.0 | 5 | 80 | 34375.0 | 9 | 224 |
| 50 | NLLSModel (Sparse) | 972.9 | 1 | 16 | 5729.25 | 1 | 64 |
| 50 | Standalone (Sparse) | 935.6363636363636 | 1 | 16 | 17000.0 | 22 | 118000 |
| 100 | JuMP | 856.0454545454545 | 5 | 80 | 69541.0 | 9 | 224 |
| 100 | NLLSModel (Sparse) | 1519.2307692307693 | 1 | 16 | 7792.0 | 1 | 64 |
| 100 | Standalone (Sparse) | 1825.7272727272727 | 1 | 16 | 32583.0 | 24 | 268704 |
| 200 | JuMP | 1081.25 | 5 | 80 | 144667.0 | 9 | 224 |
| 200 | NLLSModel (Sparse) | 1717.2142857142858 | 1 | 16 | 14583.0 | 1 | 64 |
| 200 | Standalone (Sparse) | 3958.4 | 1 | 16 | 64083.0 | 24 | 504000 |
| 400 | JuMP | 1333.357142857143 | 5 | 80 | 323666.0 | 9 | 224 |
| 400 | NLLSModel (Sparse) | 1808.4 | 1 | 16 | 41417.0 | 1 | 64 |
| 400 | Standalone (Sparse) | 8055.333333333333 | 1 | 16 | 153750.0 | 24 | 1007408 |
| 800 | JuMP | 1958.4 | 5 | 80 | 1.04575e6 | 9 | 224 |
| 800 | NLLSModel (Sparse) | 2946.4285714285716 | 1 | 16 | 51000.0 | 1 | 64 |
| 800 | Standalone (Sparse) | 16500.0 | 1 | 16 | 294792.0 | 25 | 2014320 |
| 1200 | JuMP | 2755.25 | 5 | 80 | 1.777083e6 | 9 | 224 |
| 1200 | NLLSModel (Sparse) | 4358.2 | 1 | 16 | 72708.0 | 1 | 64 |
| 1200 | Standalone (Sparse) | 24750.0 | 1 | 16 | 423083.0 | 25 | 3019376 |
| 2000 | JuMP | 4408.4 | 5 | 80 | 4.745958e6 | 9 | 224 |
| 2000 | NLLSModel (Sparse) | 6680.666666666667 | 1 | 16 | 193250.0 | 1 | 64 |
| 2000 | Standalone (Sparse) | 41125.0 | 1 | 16 | 732084.0 | 25 | 5069424 |
| 3500 | JuMP | 6875.0 | 5 | 80 | 8.72025e6 | 9 | 224 |
| 3500 | NLLSModel (Sparse) | 11708.0 | 1 | 16 | 244708.0 | 1 | 64 |
| 3500 | Standalone (Sparse) | 74333.0 | 1 | 16 | 1.135042e6 | 25 | 8794736 |
| 5000 | JuMP | 9417.0 | 5 | 80 | 1.6167708e7 | 9 | 224 |
| 5000 | NLLSModel (Sparse) | 15917.0 | 1 | 16 | 302125.0 | 1 | 64 |
| 5000 | Standalone (Sparse) | 98500.0 | 1 | 16 | 1.675917e6 | 25 | 12583536 |
| 7500 | JuMP | 14583.0 | 5 | 80 | 2.6226083e7 | 9 | 224 |
| 7500 | NLLSModel (Sparse) | 24917.0 | 1 | 16 | 510750.0 | 1 | 64 |
| 7500 | Standalone (Sparse) | 154416.0 | 1 | 16 | 2.496125e6 | 25 | 18866800 |
| 10000 | JuMP | 18042.0 | 5 | 80 | 3.6572417e7 | 9 | 224 |
| 10000 | NLLSModel (Sparse) | 31833.0 | 1 | 16 | 674375.0 | 1 | 64 |
| 10000 | Standalone (Sparse) | 210792.0 | 1 | 16 | 3.265458e6 | 25 | 25133680 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 50 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000184875 |
| 100 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.027368167 |
| 200 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.0319895 |
| 400 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000907041 |
| 800 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.001458583 |
| 1200 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.002174917 |
| 2000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.003565459 |
| 3500 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.00622775 |
| 5000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.008871459 |
| 7500 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.013319208 |
| 10000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.017718 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 50 | CaNNOLeS | 308542.0 | 220 | 185760 | 5 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | Ipopt | 1.221959e6 | 431 | 100032 | 3 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | JSOSolvers (tron) | 3.065875e6 | 642 | 62224 | 19 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | JSOSolvers (trunk) | 2.7894375e6 | 518 | 45952 | 22 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | LeastSquaresOptim (Dogleg) | 418416.5 | 70 | 29696 | 4 | 1.0114e-01 | true | ok | NaN | NaN | converged |
| 50 | LeastSquaresOptim (LM) | 785792.0 | 102 | 37664 | 8 | 1.0114e-01 | true | ok | NaN | NaN | converged |
| 50 | MadNLP | 806916.5 | 619 | 126368 | 4 | 1.0114e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 50 | NonlinearSolve (LM) | 4.0765208e7 | 809 | 661392 | 124 | 1.0114e-01 | true | ok | NaN | NaN | StalledSuccess |
| 50 | NonlinearSolve (TrustRegion) | 865750.0 | 1048 | 1218352 | 37 | 1.0114e-01 | true | ok | NaN | NaN | StalledSuccess |
| 50 | Optim (Newton) | 428833.0 | 570 | 1528512 | 5 | 1.0114e-01 | true | ok | NaN | NaN | converged |
| 50 | SecondOrderOptimization | 115916.0 | 228 | 206960 | 4 | 1.0114e-01 | true | ok | NaN | NaN | rel\_dcost |
| 100 | CaNNOLeS | 633875.0 | 244 | 378656 | 5 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | Ipopt | 2.406875e6 | 513 | 203184 | 4 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | JSOSolvers (tron) | 7.9521245e6 | 824 | 106320 | 25 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | JSOSolvers (trunk) | 7.5525005e6 | 712 | 79696 | 34 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | LeastSquaresOptim (Dogleg) | 937166.5 | 86 | 52944 | 4 | 1.0634e-01 | true | ok | NaN | NaN | converged |
| 100 | LeastSquaresOptim (LM) | 1.6205e6 | 117 | 59632 | 8 | 1.0634e-01 | true | ok | NaN | NaN | converged |
| 100 | MadNLP | 1.190854e6 | 654 | 205008 | 4 | 1.0634e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 100 | NonlinearSolve (LM) | 1.59388417e8 | 860 | 2053504 | 124 | 1.0634e-01 | true | ok | NaN | NaN | StalledSuccess |
| 100 | NonlinearSolve (TrustRegion) | 2.2357705e6 | 1211 | 3491824 | 48 | 1.0634e-01 | true | ok | NaN | NaN | StalledSuccess |
| 100 | Optim (Newton) | 775146.0 | 602 | 3324128 | 5 | 1.0634e-01 | true | ok | NaN | NaN | converged |
| 100 | SecondOrderOptimization | 297125.0 | 382 | 462736 | 4 | 1.0634e-01 | true | ok | NaN | NaN | rel\_dcost |
| 200 | CaNNOLeS | 1.2478545e6 | 250 | 752512 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | Ipopt | 4.1310205e6 | 515 | 353456 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | JSOSolvers (tron) | 1.67084165e7 | 868 | 176304 | 26 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | JSOSolvers (trunk) | 1.70015e7 | 793 | 130048 | 40 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | LeastSquaresOptim (Dogleg) | 2.1106045e6 | 86 | 87952 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 200 | LeastSquaresOptim (LM) | 3.9002295e6 | 124 | 92848 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 200 | MadNLP | 2.3493335e6 | 678 | 362224 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 200 | NonlinearSolve (LM) | 6.157266665e8 | 21518 | 123827728 | 124 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 200 | NonlinearSolve (TrustRegion) | 3.4066665e6 | 1177 | 5623600 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 200 | Optim (Newton) | 1.4221045e6 | 622 | 6434528 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 200 | SecondOrderOptimization | 463666.5 | 397 | 944800 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 400 | CaNNOLeS | 2.683146e6 | 252 | 1541024 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | Ipopt | 8.1311045e6 | 519 | 694928 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | JSOSolvers (tron) | 3.63405e7 | 931 | 315120 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | JSOSolvers (trunk) | 3.38725205e7 | 791 | 223136 | 37 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | LeastSquaresOptim (Dogleg) | 4.8101255e6 | 86 | 157840 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 400 | LeastSquaresOptim (LM) | 9.284667e6 | 126 | 161552 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 400 | MadNLP | 4.5356045e6 | 678 | 674608 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 400 | NonlinearSolve (LM) | 5.983293583e9 | 54962 | 661946544 | 323 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 400 | NonlinearSolve (TrustRegion) | 1.3606083e7 | 3996 | 12213312 | 49 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 400 | Optim (Newton) | 2.885708e6 | 622 | 12769664 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 400 | SecondOrderOptimization | 995083.5 | 421 | 1864032 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 800 | CaNNOLeS | 6.340229e6 | 254 | 3208128 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | Ipopt | 1.8598771e7 | 523 | 1488400 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | JSOSolvers (tron) | 7.9984e7 | 957 | 588000 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | JSOSolvers (trunk) | 8.29819585e7 | 869 | 413248 | 44 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | LeastSquaresOptim (Dogleg) | 9.949375e6 | 86 | 297744 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 800 | LeastSquaresOptim (LM) | 1.90695835e7 | 126 | 292016 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 800 | MadNLP | 1.02858335e7 | 678 | 1348816 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 800 | NonlinearSolve (LM) | 3.0001608041e10 | 871 | 106151600 | 379 | 1.0651e-01 | false | timeout | NaN | NaN | MaxTime; cost test passes |
| 800 | NonlinearSolve (TrustRegion) | 2.5357542e7 | 6800 | 26426528 | 42 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 800 | Optim (Newton) | 5.4880415e6 | 680 | 24949824 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 800 | SecondOrderOptimization | 1.676583e6 | 424 | 3709360 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 1200 | CaNNOLeS | 1.21914585e7 | 256 | 4584416 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | Ipopt | 3.1643833e7 | 527 | 2245200 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | JSOSolvers (tron) | 1.46834146e8 | 986 | 869456 | 28 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | JSOSolvers (trunk) | 1.54543667e8 | 843 | 596320 | 42 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | LeastSquaresOptim (Dogleg) | 1.50603125e7 | 86 | 445840 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 1200 | LeastSquaresOptim (LM) | 2.6579584e7 | 126 | 428624 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 1200 | MadNLP | 1.7942104e7 | 678 | 2019952 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1200 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 1200 | NonlinearSolve (TrustRegion) | 3.3926209e7 | 9549 | 36441696 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 1200 | Optim (Newton) | 9.5233125e6 | 660 | 37103360 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 1200 | SecondOrderOptimization | 2.521958e6 | 428 | 5490256 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 2000 | CaNNOLeS | 2.6392375e7 | 256 | 7369696 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | Ipopt | 6.0101083e7 | 529 | 3791184 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | JSOSolvers (tron) | 4.37658458e8 | 926 | 1392912 | 26 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | JSOSolvers (trunk) | 3.96557667e8 | 802 | 971184 | 38 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | LeastSquaresOptim (Dogleg) | 2.4920542e7 | 85 | 708368 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 2000 | LeastSquaresOptim (LM) | 4.6300042e7 | 126 | 677264 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 2000 | MadNLP | 4.02920625e7 | 678 | 3358128 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 2000 | NonlinearSolve (TrustRegion) | 5.70473335e7 | 15050 | 60565360 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 2000 | Optim (Newton) | 1.48743545e7 | 648 | 61412928 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 2000 | SecondOrderOptimization | 4.0439995e6 | 428 | 9082624 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 3500 | CaNNOLeS | 5.87006665e7 | 258 | 12628992 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | Ipopt | 1.705126709e9 | 537 | 6080976 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | JSOSolvers (tron) | 1.428304125e9 | 961 | 2514848 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | JSOSolvers (trunk) | 1.106598625e9 | 807 | 1708704 | 38 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | LeastSquaresOptim (Dogleg) | 5.2854792e7 | 85 | 1300368 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 3500 | LeastSquaresOptim (LM) | 8.130275e7 | 124 | 1219216 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 3500 | MadNLP | 9.76125415e7 | 678 | 5714128 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 3500 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 3500 | NonlinearSolve (TrustRegion) | 1.363633335e8 | 25383 | 106609040 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 3500 | Optim (Newton) | 2.7457917e7 | 654 | 107914912 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 3500 | SecondOrderOptimization | 8.098375e6 | 432 | 15887504 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 5000 | CaNNOLeS | 8.0207625e7 | 260 | 19788832 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | Ipopt | 1.776025166e9 | 547 | 9255920 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | JSOSolvers (tron) | 2.361496333e9 | 964 | 3452976 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | JSOSolvers (trunk) | 2.030322417e9 | 859 | 2366560 | 44 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | LeastSquaresOptim (Dogleg) | 7.89704585e7 | 85 | 1778192 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 5000 | LeastSquaresOptim (LM) | 1.197517915e8 | 124 | 1667632 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 5000 | MadNLP | 1.46639167e8 | 678 | 7899248 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 5000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 5000 | NonlinearSolve (TrustRegion) | 2.010345e8 | 35711 | 150872000 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 5000 | Optim (Newton) | 3.93320415e7 | 640 | 152749504 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 5000 | SecondOrderOptimization | 1.2100875e7 | 432 | 22532416 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 7500 | CaNNOLeS | 1.31431166e8 | 260 | 26735648 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | Ipopt | 1.767324625e9 | 547 | 12846064 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | JSOSolvers (tron) | 4.241347125e9 | 959 | 4804416 | 28 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | JSOSolvers (trunk) | 4.070403208e9 | 896 | 3302224 | 48 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | LeastSquaresOptim (Dogleg) | 1.13017375e8 | 89 | 2470608 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 7500 | LeastSquaresOptim (LM) | 1.74851271e8 | 133 | 2316256 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 7500 | MadNLP | 2.71123083e8 | 687 | 11529760 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 7500 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 7500 | NonlinearSolve (TrustRegion) | 2.96549771e8 | 52902 | 224944704 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 7500 | Optim (Newton) | 5.80313125e7 | 648 | 233211456 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 7500 | SecondOrderOptimization | 3.5400125e7 | 432 | 33442448 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 10000 | CaNNOLeS | 1.85390875e8 | 262 | 36697152 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | Ipopt | 1.952966375e9 | 551 | 17930288 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | JSOSolvers (tron) | 6.313348e9 | 1065 | 6456096 | 32 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | JSOSolvers (trunk) | 5.458708416e9 | 854 | 4414320 | 44 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | LeastSquaresOptim (Dogleg) | 1.92678916e8 | 89 | 3326672 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 10000 | LeastSquaresOptim (LM) | 2.622389585e8 | 133 | 3111904 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 10000 | MadNLP | 3.63804416e8 | 687 | 15258144 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 10000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 10000 | NonlinearSolve (TrustRegion) | 4.57557042e8 | 70098 | 303726288 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 10000 | Optim (Newton) | 8.1861875e7 | 644 | 341919232 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 10000 | SecondOrderOptimization | 3.5326375e7 | 432 | 50617328 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |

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
