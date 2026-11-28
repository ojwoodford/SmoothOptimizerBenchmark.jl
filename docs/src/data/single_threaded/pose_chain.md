# Benchmark Results: Nonlinear 3D Pose Chain

- **Category**: large_sparse
- **Scaling Metric**: Poses N
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T18:13:11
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
| 50 | JuMP | 25250.0 | 5 | 80 | 59042.0 | 9 | 224 |
| 50 | NLLSModel (Sparse) | 956.3333333333334 | 1 | 16 | 5625.0 | 1 | 64 |
| 50 | Standalone (Sparse) | 914.8695652173913 | 1 | 16 | 20750.0 | 22 | 118000 |
| 100 | JuMP | 50959.0 | 5 | 80 | 122000.0 | 9 | 224 |
| 100 | NLLSModel (Sparse) | 1979.2 | 1 | 16 | 11667.0 | 1 | 64 |
| 100 | Standalone (Sparse) | 1833.3333333333333 | 1 | 16 | 33375.0 | 24 | 268704 |
| 200 | JuMP | 104833.0 | 5 | 80 | 240833.0 | 9 | 224 |
| 200 | NLLSModel (Sparse) | 4366.8 | 1 | 16 | 24625.0 | 1 | 64 |
| 200 | Standalone (Sparse) | 3800.0 | 1 | 16 | 68292.0 | 24 | 504000 |
| 400 | JuMP | 225167.0 | 5 | 80 | 500084.0 | 9 | 224 |
| 400 | NLLSModel (Sparse) | 8666.0 | 1 | 16 | 47209.0 | 1 | 64 |
| 400 | Standalone (Sparse) | 8000.0 | 1 | 16 | 164542.0 | 24 | 1007408 |
| 800 | JuMP | 485833.0 | 5 | 80 | 1.831542e6 | 9 | 224 |
| 800 | NLLSModel (Sparse) | 17208.0 | 1 | 16 | 93334.0 | 1 | 64 |
| 800 | Standalone (Sparse) | 16000.0 | 1 | 16 | 305459.0 | 25 | 2014320 |
| 1200 | JuMP | 1.387042e6 | 5 | 80 | 4.123292e6 | 9 | 224 |
| 1200 | NLLSModel (Sparse) | 26583.0 | 1 | 16 | 154458.0 | 1 | 64 |
| 1200 | Standalone (Sparse) | 23583.0 | 1 | 16 | 466625.0 | 25 | 3019376 |
| 2000 | JuMP | 4.105208e6 | 5 | 80 | 9.665958e6 | 9 | 224 |
| 2000 | NLLSModel (Sparse) | 44166.0 | 1 | 16 | 233375.0 | 1 | 64 |
| 2000 | Standalone (Sparse) | 38875.0 | 1 | 16 | 819875.0 | 25 | 5331568 |
| 3500 | JuMP | 6.38375e6 | 5 | 80 | 1.7197458e7 | 9 | 224 |
| 3500 | NLLSModel (Sparse) | 77625.0 | 1 | 16 | 421083.0 | 1 | 64 |
| 3500 | Standalone (Sparse) | 69750.0 | 1 | 16 | 1.287208e6 | 25 | 8794736 |
| 5000 | JuMP | 1.083875e7 | 5 | 80 | 2.8507542e7 | 9 | 224 |
| 5000 | NLLSModel (Sparse) | 110584.0 | 1 | 16 | 617167.0 | 1 | 64 |
| 5000 | Standalone (Sparse) | 100167.0 | 1 | 16 | 1.7825e6 | 25 | 12583536 |
| 7500 | JuMP | 1.8770208e7 | 5 | 80 | 4.5375166e7 | 9 | 224 |
| 7500 | NLLSModel (Sparse) | 173083.0 | 1 | 16 | 912292.0 | 1 | 64 |
| 7500 | Standalone (Sparse) | 161750.0 | 1 | 16 | 2.932959e6 | 25 | 18866800 |
| 10000 | JuMP | 2.5788416e7 | 5 | 80 | 6.0604291e7 | 9 | 224 |
| 10000 | NLLSModel (Sparse) | 232750.0 | 1 | 16 | 1.197583e6 | 1 | 64 |
| 10000 | Standalone (Sparse) | 215167.0 | 1 | 16 | 3.647334e6 | 25 | 25133680 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 50 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.000116 |
| 100 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.000228791 |
| 200 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.00042225 |
| 400 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.000872709 |
| 800 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.001513375 |
| 1200 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.002204375 |
| 2000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.003686792 |
| 3500 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.006748583 |
| 5000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.009638 |
| 7500 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.014295875 |
| 10000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.02058175 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 50 | CaNNOLeS | 317146.0 | 220 | 185760 | 5 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | Ipopt | 1.380334e6 | 431 | 100032 | 3 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | JSOSolvers (tron) | 3.042875e6 | 642 | 62224 | 19 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | JSOSolvers (trunk) | 2.6727085e6 | 518 | 45952 | 22 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | LeastSquaresOptim (Dogleg) | 402396.0 | 70 | 29696 | 4 | 1.0114e-01 | true | ok | NaN | NaN | converged |
| 50 | LeastSquaresOptim (LM) | 771437.0 | 102 | 37664 | 8 | 1.0114e-01 | true | ok | NaN | NaN | converged |
| 50 | MadNLP | 786583.0 | 619 | 126368 | 4 | 1.0114e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 50 | NonlinearSolve (LM) | 4.11229375e7 | 808 | 661360 | 124 | 1.0114e-01 | true | ok | NaN | NaN | StalledSuccess |
| 50 | NonlinearSolve (TrustRegion) | 884625.0 | 1047 | 1218320 | 37 | 1.0114e-01 | true | ok | NaN | NaN | StalledSuccess |
| 50 | Optim (Newton) | 447812.0 | 570 | 1528512 | 5 | 1.0114e-01 | true | ok | NaN | NaN | converged |
| 50 | SecondOrderOptimization | 112417.0 | 229 | 189440 | 4 | 1.0114e-01 | true | ok | NaN | NaN | rel\_dcost |
| 100 | CaNNOLeS | 631458.5 | 244 | 378656 | 5 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | Ipopt | 2.650334e6 | 513 | 203184 | 4 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | JSOSolvers (tron) | 8.041292e6 | 824 | 106320 | 25 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | JSOSolvers (trunk) | 7.656063e6 | 712 | 79696 | 34 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | LeastSquaresOptim (Dogleg) | 962291.5 | 86 | 52944 | 4 | 1.0634e-01 | true | ok | NaN | NaN | converged |
| 100 | LeastSquaresOptim (LM) | 1.6470625e6 | 117 | 59632 | 8 | 1.0634e-01 | true | ok | NaN | NaN | converged |
| 100 | MadNLP | 1.262333e6 | 654 | 205008 | 4 | 1.0634e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 100 | NonlinearSolve (LM) | 1.61940458e8 | 859 | 2053472 | 124 | 1.0634e-01 | true | ok | NaN | NaN | StalledSuccess |
| 100 | NonlinearSolve (TrustRegion) | 2.3587505e6 | 1210 | 3491792 | 48 | 1.0634e-01 | true | ok | NaN | NaN | StalledSuccess |
| 100 | Optim (Newton) | 795625.5 | 602 | 3324128 | 5 | 1.0634e-01 | true | ok | NaN | NaN | converged |
| 100 | SecondOrderOptimization | 226854.5 | 256 | 380720 | 4 | 1.0634e-01 | true | ok | NaN | NaN | rel\_dcost |
| 200 | CaNNOLeS | 1.325979e6 | 250 | 752512 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | Ipopt | 4.672271e6 | 515 | 353456 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | JSOSolvers (tron) | 1.7605625e7 | 868 | 176304 | 26 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | JSOSolvers (trunk) | 1.77529585e7 | 793 | 130048 | 40 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | LeastSquaresOptim (Dogleg) | 2.1978955e6 | 86 | 87952 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 200 | LeastSquaresOptim (LM) | 4.0571665e6 | 124 | 92848 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 200 | MadNLP | 2.5328335e6 | 678 | 362224 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 200 | NonlinearSolve (LM) | 6.380868745e8 | 21479 | 123827088 | 124 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 200 | NonlinearSolve (TrustRegion) | 3.566e6 | 1176 | 5623568 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 200 | Optim (Newton) | 1.4959585e6 | 622 | 6434528 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 200 | SecondOrderOptimization | 458333.5 | 265 | 748496 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 400 | CaNNOLeS | 2.697833e6 | 252 | 1541024 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | Ipopt | 8.870708e6 | 519 | 694928 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | JSOSolvers (tron) | 3.7138875e7 | 931 | 315120 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | JSOSolvers (trunk) | 3.45962085e7 | 791 | 223136 | 37 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | LeastSquaresOptim (Dogleg) | 4.8847705e6 | 86 | 157840 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 400 | LeastSquaresOptim (LM) | 9.251771e6 | 126 | 161552 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 400 | MadNLP | 4.6111455e6 | 678 | 674608 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 400 | NonlinearSolve (LM) | 6.101984625e9 | 54979 | 661946800 | 323 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 400 | NonlinearSolve (TrustRegion) | 1.35468545e7 | 3994 | 12213248 | 49 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 400 | Optim (Newton) | 3.026375e6 | 622 | 12769664 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 400 | SecondOrderOptimization | 908520.5 | 288 | 1479296 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 800 | CaNNOLeS | 8.308687e6 | 254 | 3208128 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | Ipopt | 2.55166455e7 | 523 | 1488400 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | JSOSolvers (tron) | 9.1696375e7 | 957 | 588000 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | JSOSolvers (trunk) | 9.5379e7 | 869 | 413248 | 44 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | LeastSquaresOptim (Dogleg) | 1.044125e7 | 86 | 297744 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 800 | LeastSquaresOptim (LM) | 1.9725958e7 | 126 | 292016 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 800 | MadNLP | 1.35720415e7 | 678 | 1348816 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 800 | NonlinearSolve (LM) | 3.0077447958e10 | 870 | 106151568 | 371 | 1.0651e-01 | false | timeout | NaN | NaN | MaxTime; cost test passes |
| 800 | NonlinearSolve (TrustRegion) | 2.3791791e7 | 6798 | 26426464 | 42 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 800 | Optim (Newton) | 5.5664375e6 | 628 | 24948992 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 800 | SecondOrderOptimization | 1.745292e6 | 291 | 2947792 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 1200 | CaNNOLeS | 1.40354165e7 | 256 | 4584416 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | Ipopt | 3.52574375e7 | 527 | 2245200 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | JSOSolvers (tron) | 1.708193545e8 | 986 | 869456 | 28 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | JSOSolvers (trunk) | 2.37562458e8 | 843 | 596320 | 42 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | LeastSquaresOptim (Dogleg) | 1.56325215e7 | 86 | 445840 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 1200 | LeastSquaresOptim (LM) | 2.9361333e7 | 126 | 428624 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 1200 | MadNLP | 1.8970917e7 | 678 | 2019952 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1200 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 1200 | NonlinearSolve (TrustRegion) | 2.99535835e7 | 9523 | 36441248 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 1200 | Optim (Newton) | 8.485604e6 | 628 | 37102848 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 1200 | SecondOrderOptimization | 2.640125e6 | 295 | 4351856 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 2000 | CaNNOLeS | 3.7407e7 | 256 | 7369696 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | Ipopt | 7.2512625e7 | 529 | 3791184 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | JSOSolvers (tron) | 4.552885e8 | 926 | 1392912 | 26 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | JSOSolvers (trunk) | 5.16525562e8 | 802 | 971184 | 38 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | LeastSquaresOptim (Dogleg) | 2.64347295e7 | 85 | 708368 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 2000 | LeastSquaresOptim (LM) | 4.6935125e7 | 126 | 677264 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 2000 | MadNLP | 3.9317792e7 | 678 | 3358128 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 2000 | NonlinearSolve (TrustRegion) | 5.2385375e7 | 15048 | 60565296 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 2000 | Optim (Newton) | 1.3431667e7 | 664 | 61413184 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 2000 | SecondOrderOptimization | 4.210042e6 | 295 | 7272480 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 3500 | CaNNOLeS | 5.4516167e7 | 258 | 12628992 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | Ipopt | 1.08408667e8 | 537 | 6080976 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | JSOSolvers (tron) | 1.09350175e9 | 961 | 2514848 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | JSOSolvers (trunk) | 1.024004416e9 | 807 | 1708704 | 38 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | LeastSquaresOptim (Dogleg) | 4.43145835e7 | 85 | 1300368 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 3500 | LeastSquaresOptim (LM) | 6.7914042e7 | 124 | 1219216 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 3500 | MadNLP | 8.7302583e7 | 678 | 5714128 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 3500 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 3500 | NonlinearSolve (TrustRegion) | 9.6657416e7 | 25369 | 106608784 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 3500 | Optim (Newton) | 2.9864646e7 | 628 | 107914496 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 3500 | SecondOrderOptimization | 7.3601665e6 | 299 | 12651952 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 5000 | CaNNOLeS | 8.51527085e7 | 260 | 18592800 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | Ipopt | 1.646930415e8 | 547 | 9255920 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | JSOSolvers (tron) | 1.854745084e9 | 964 | 3452976 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | JSOSolvers (trunk) | 2.044181667e9 | 859 | 2366560 | 44 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | LeastSquaresOptim (Dogleg) | 6.5492542e7 | 85 | 1778192 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 5000 | LeastSquaresOptim (LM) | 9.8750834e7 | 124 | 1667632 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 5000 | MadNLP | 1.42641167e8 | 678 | 7899248 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 5000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 5000 | NonlinearSolve (TrustRegion) | 1.774871245e8 | 35711 | 150871968 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 5000 | Optim (Newton) | 4.0358416e7 | 640 | 152749504 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 5000 | SecondOrderOptimization | 1.0603812e7 | 299 | 18002528 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 7500 | CaNNOLeS | 1.31326958e8 | 260 | 26735648 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | Ipopt | 2.615673955e8 | 547 | 12846064 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | JSOSolvers (tron) | 4.083571e9 | 959 | 4804416 | 28 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | JSOSolvers (trunk) | 4.010798041e9 | 896 | 3302224 | 48 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | LeastSquaresOptim (Dogleg) | 9.6400292e7 | 89 | 2470608 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 7500 | LeastSquaresOptim (LM) | 1.53974541e8 | 133 | 2316256 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 7500 | MadNLP | 2.89400583e8 | 687 | 11529760 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 7500 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 7500 | NonlinearSolve (TrustRegion) | 2.80118354e8 | 52902 | 224944672 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 7500 | Optim (Newton) | 5.8777021e7 | 648 | 227067456 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 7500 | SecondOrderOptimization | 1.74295625e7 | 299 | 28421040 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 10000 | CaNNOLeS | 1.77785958e8 | 262 | 36697152 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | Ipopt | 3.35890375e8 | 551 | 17930288 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | JSOSolvers (tron) | 6.450268959e9 | 1065 | 6456096 | 32 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | JSOSolvers (trunk) | 5.709252625e9 | 854 | 4414320 | 44 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | LeastSquaresOptim (Dogleg) | 1.283066665e8 | 89 | 3326672 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 10000 | LeastSquaresOptim (LM) | 2.06851708e8 | 133 | 3111904 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 10000 | MadNLP | 3.82229708e8 | 687 | 15258144 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 10000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 10000 | NonlinearSolve (TrustRegion) | 3.1801925e8 | 70092 | 299400784 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 10000 | Optim (Newton) | 8.1330542e7 | 648 | 302843456 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 10000 | SecondOrderOptimization | 2.15905e7 | 299 | 34880784 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |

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
