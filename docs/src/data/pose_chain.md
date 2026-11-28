# Benchmark Results: Nonlinear 3D Pose Chain

- **Category**: large_sparse
- **Scaling Metric**: Poses N
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T17:13:40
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
| 50 | JuMP | 24791.0 | 5 | 80 | 57334.0 | 9 | 224 |
| 50 | NLLSModel (Sparse) | 1009.9047619047619 | 1 | 16 | 5709.0 | 1 | 64 |
| 50 | Standalone (Sparse) | 871.2272727272727 | 1 | 16 | 17000.0 | 22 | 118000 |
| 100 | JuMP | 50000.0 | 5 | 80 | 117500.0 | 9 | 224 |
| 100 | NLLSModel (Sparse) | 1144.2307692307693 | 1 | 16 | 8000.0 | 1 | 64 |
| 100 | Standalone (Sparse) | 1935.6363636363637 | 1 | 16 | 32708.0 | 24 | 268704 |
| 200 | JuMP | 100583.0 | 5 | 80 | 256041.0 | 9 | 224 |
| 200 | NLLSModel (Sparse) | 1375.0 | 1 | 16 | 14625.0 | 1 | 64 |
| 200 | Standalone (Sparse) | 4025.0 | 1 | 16 | 63708.0 | 24 | 504000 |
| 400 | JuMP | 202542.0 | 5 | 80 | 545583.0 | 9 | 224 |
| 400 | NLLSModel (Sparse) | 2083.0 | 1 | 16 | 39083.0 | 1 | 64 |
| 400 | Standalone (Sparse) | 8125.0 | 1 | 16 | 125208.0 | 24 | 1007408 |
| 800 | JuMP | 474750.0 | 5 | 80 | 1.622458e6 | 9 | 224 |
| 800 | NLLSModel (Sparse) | 3178.5714285714284 | 1 | 16 | 72791.0 | 1 | 64 |
| 800 | Standalone (Sparse) | 16292.0 | 1 | 16 | 249084.0 | 25 | 2014320 |
| 1200 | JuMP | 887833.0 | 5 | 80 | 2.572625e6 | 9 | 224 |
| 1200 | NLLSModel (Sparse) | 4291.6 | 1 | 16 | 76084.0 | 1 | 64 |
| 1200 | Standalone (Sparse) | 25125.0 | 1 | 16 | 439334.0 | 25 | 3019376 |
| 2000 | JuMP | 2.454083e6 | 5 | 80 | 7.96825e6 | 9 | 224 |
| 2000 | NLLSModel (Sparse) | 7208.0 | 1 | 16 | 116916.0 | 1 | 64 |
| 2000 | Standalone (Sparse) | 40792.0 | 1 | 16 | 668041.0 | 25 | 5331568 |
| 3500 | JuMP | 6.881875e6 | 5 | 80 | 1.8017e7 | 9 | 224 |
| 3500 | NLLSModel (Sparse) | 11125.0 | 1 | 16 | 246500.0 | 1 | 64 |
| 3500 | Standalone (Sparse) | 71208.0 | 1 | 16 | 1.275584e6 | 25 | 8794736 |
| 5000 | JuMP | 1.0990375e7 | 5 | 80 | 2.6193792e7 | 9 | 224 |
| 5000 | NLLSModel (Sparse) | 26750.0 | 1 | 16 | 355958.0 | 1 | 64 |
| 5000 | Standalone (Sparse) | 98417.0 | 1 | 16 | 1.976e6 | 25 | 12583536 |
| 7500 | JuMP | 1.7705125e7 | 5 | 80 | 4.2586208e7 | 9 | 224 |
| 7500 | NLLSModel (Sparse) | 26333.0 | 1 | 16 | 427875.0 | 1 | 64 |
| 7500 | Standalone (Sparse) | 155166.0 | 1 | 16 | 2.823291e6 | 25 | 18866800 |
| 10000 | JuMP | 2.1099e7 | 5 | 80 | 5.7861208e7 | 9 | 224 |
| 10000 | NLLSModel (Sparse) | 94125.0 | 1 | 16 | 540750.0 | 1 | 64 |
| 10000 | Standalone (Sparse) | 208917.0 | 1 | 16 | 3.598708e6 | 25 | 25133680 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 50 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.000144208 |
| 100 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.024553625 |
| 200 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.029415542 |
| 400 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.0008665 |
| 800 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.001486416 |
| 1200 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.002160125 |
| 2000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.003549291 |
| 3500 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.00666425 |
| 5000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.011813042 |
| 7500 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.017416417 |
| 10000 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.0204195 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 50 | CaNNOLeS | 312646.0 | 220 | 185760 | 5 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | Ipopt | 1.447938e6 | 431 | 100032 | 3 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | JSOSolvers (tron) | 3.145021e6 | 642 | 62224 | 19 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | JSOSolvers (trunk) | 2.6692915e6 | 518 | 45952 | 22 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | LeastSquaresOptim (Dogleg) | 400041.5 | 70 | 29696 | 4 | 1.0114e-01 | true | ok | NaN | NaN | converged |
| 50 | LeastSquaresOptim (LM) | 755979.5 | 102 | 37664 | 8 | 1.0114e-01 | true | ok | NaN | NaN | converged |
| 50 | MadNLP | 775021.0 | 619 | 126368 | 4 | 1.0114e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 50 | NonlinearSolve (LM) | 4.093075e7 | 808 | 661360 | 124 | 1.0114e-01 | true | ok | NaN | NaN | StalledSuccess |
| 50 | NonlinearSolve (TrustRegion) | 874062.5 | 1047 | 1218320 | 37 | 1.0114e-01 | true | ok | NaN | NaN | StalledSuccess |
| 50 | Optim (Newton) | 471000.0 | 570 | 1528512 | 5 | 1.0114e-01 | true | ok | NaN | NaN | converged |
| 50 | SecondOrderOptimization | 107083.5 | 229 | 189440 | 4 | 1.0114e-01 | true | ok | NaN | NaN | rel\_dcost |
| 100 | CaNNOLeS | 669062.5 | 244 | 378656 | 5 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | Ipopt | 2.588333e6 | 513 | 203184 | 4 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | JSOSolvers (tron) | 7.891271e6 | 824 | 106320 | 25 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | JSOSolvers (trunk) | 7.557771e6 | 712 | 79696 | 34 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | LeastSquaresOptim (Dogleg) | 961979.0 | 86 | 52944 | 4 | 1.0634e-01 | true | ok | NaN | NaN | converged |
| 100 | LeastSquaresOptim (LM) | 1.695354e6 | 117 | 59632 | 8 | 1.0634e-01 | true | ok | NaN | NaN | converged |
| 100 | MadNLP | 1.284896e6 | 654 | 205008 | 4 | 1.0634e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 100 | NonlinearSolve (LM) | 1.57861375e8 | 859 | 2053472 | 124 | 1.0634e-01 | true | ok | NaN | NaN | StalledSuccess |
| 100 | NonlinearSolve (TrustRegion) | 2.245354e6 | 1210 | 3491792 | 48 | 1.0634e-01 | true | ok | NaN | NaN | StalledSuccess |
| 100 | Optim (Newton) | 805666.5 | 602 | 3324128 | 5 | 1.0634e-01 | true | ok | NaN | NaN | converged |
| 100 | SecondOrderOptimization | 228042.0 | 378 | 427488 | 4 | 1.0634e-01 | true | ok | NaN | NaN | rel\_dcost |
| 200 | CaNNOLeS | 1.263021e6 | 250 | 752512 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | Ipopt | 4.672396e6 | 515 | 353456 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | JSOSolvers (tron) | 1.68647705e7 | 868 | 176304 | 26 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | JSOSolvers (trunk) | 1.71652495e7 | 793 | 130048 | 40 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | LeastSquaresOptim (Dogleg) | 2.1013335e6 | 86 | 87952 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 200 | LeastSquaresOptim (LM) | 3.9593125e6 | 124 | 92848 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 200 | MadNLP | 2.4951455e6 | 678 | 362224 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 200 | NonlinearSolve (LM) | 6.25003938e8 | 21447 | 123826576 | 124 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 200 | NonlinearSolve (TrustRegion) | 3.5306455e6 | 1176 | 5623568 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 200 | Optim (Newton) | 1.4484165e6 | 622 | 6434528 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 200 | SecondOrderOptimization | 445562.5 | 393 | 872784 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 400 | CaNNOLeS | 2.5829795e6 | 252 | 1541024 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | Ipopt | 8.853583e6 | 519 | 694928 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | JSOSolvers (tron) | 3.72784375e7 | 931 | 315120 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | JSOSolvers (trunk) | 3.3852208e7 | 791 | 223136 | 37 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | LeastSquaresOptim (Dogleg) | 5.0676665e6 | 86 | 157840 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 400 | LeastSquaresOptim (LM) | 9.026854e6 | 126 | 161552 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 400 | MadNLP | 4.5473125e6 | 678 | 674608 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 400 | NonlinearSolve (LM) | 6.035685834e9 | 54965 | 661946576 | 323 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 400 | NonlinearSolve (TrustRegion) | 1.30454585e7 | 3994 | 12213248 | 49 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 400 | Optim (Newton) | 2.8275415e6 | 790 | 12772352 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 400 | SecondOrderOptimization | 799604.5 | 417 | 1717264 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 800 | CaNNOLeS | 6.4355e6 | 254 | 3208128 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | Ipopt | 2.0842083e7 | 523 | 1488400 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | JSOSolvers (tron) | 8.1791542e7 | 957 | 588000 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | JSOSolvers (trunk) | 8.3890125e7 | 869 | 413248 | 44 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | LeastSquaresOptim (Dogleg) | 1.0002146e7 | 86 | 297744 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 800 | LeastSquaresOptim (LM) | 1.9498604e7 | 126 | 292016 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 800 | MadNLP | 1.0951229e7 | 678 | 1348816 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 800 | NonlinearSolve (LM) | 3.0001271917e10 | 870 | 106151568 | 380 | 1.0651e-01 | false | timeout | NaN | NaN | MaxTime; cost test passes |
| 800 | NonlinearSolve (TrustRegion) | 2.4826396e7 | 6798 | 26426464 | 42 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 800 | Optim (Newton) | 5.597417e6 | 628 | 24948992 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 800 | SecondOrderOptimization | 1.588417e6 | 420 | 3413088 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 1200 | CaNNOLeS | 1.13695625e7 | 256 | 4584416 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | Ipopt | 3.27969795e7 | 527 | 2245200 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | JSOSolvers (tron) | 1.616570625e8 | 986 | 869456 | 28 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | JSOSolvers (trunk) | 1.54981375e8 | 843 | 596320 | 42 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | LeastSquaresOptim (Dogleg) | 1.53789585e7 | 86 | 445840 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 1200 | LeastSquaresOptim (LM) | 2.79828125e7 | 126 | 428624 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 1200 | MadNLP | 2.0249208e7 | 678 | 2019952 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1200 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 1200 | NonlinearSolve (TrustRegion) | 3.3944083e7 | 9559 | 36441824 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 1200 | Optim (Newton) | 8.5345415e6 | 628 | 37102848 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 1200 | SecondOrderOptimization | 2.3486875e6 | 424 | 5050624 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 2000 | CaNNOLeS | 2.81683745e7 | 256 | 7369696 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | Ipopt | 6.4688333e7 | 529 | 3791184 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | JSOSolvers (tron) | 4.91914666e8 | 926 | 1392912 | 26 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | JSOSolvers (trunk) | 4.64290209e8 | 802 | 971184 | 38 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | LeastSquaresOptim (Dogleg) | 2.5056875e7 | 85 | 708368 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 2000 | LeastSquaresOptim (LM) | 4.7067875e7 | 126 | 677264 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 2000 | MadNLP | 4.464475e7 | 678 | 3358128 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 2000 | NonlinearSolve (TrustRegion) | 5.4674375e7 | 15048 | 60565296 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 2000 | Optim (Newton) | 1.4164542e7 | 660 | 61413120 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 2000 | SecondOrderOptimization | 3.979583e6 | 424 | 8364464 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 3500 | CaNNOLeS | 6.1482125e7 | 258 | 12628992 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | Ipopt | 1.696129959e9 | 537 | 6080976 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | JSOSolvers (tron) | 1.540365916e9 | 961 | 2514848 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | JSOSolvers (trunk) | 1.188802583e9 | 807 | 1708704 | 38 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | LeastSquaresOptim (Dogleg) | 5.4840146e7 | 85 | 1300368 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 3500 | LeastSquaresOptim (LM) | 7.9572083e7 | 124 | 1219216 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 3500 | MadNLP | 1.005544375e8 | 678 | 5714128 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 3500 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 3500 | NonlinearSolve (TrustRegion) | 1.50580417e8 | 25381 | 106608976 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 3500 | Optim (Newton) | 3.1318792e7 | 648 | 107914816 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 3500 | SecondOrderOptimization | 8.708709e6 | 428 | 14579520 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 5000 | CaNNOLeS | 8.0539417e7 | 260 | 18592800 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | Ipopt | 1.771898833e9 | 547 | 9255920 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | JSOSolvers (tron) | 2.115090583e9 | 964 | 3452976 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | JSOSolvers (trunk) | 1.763812375e9 | 859 | 2366560 | 44 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | LeastSquaresOptim (Dogleg) | 7.4737667e7 | 85 | 1778192 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 5000 | LeastSquaresOptim (LM) | 1.19311125e8 | 124 | 1667632 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 5000 | MadNLP | 1.640731045e8 | 678 | 7899248 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 5000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 5000 | NonlinearSolve (TrustRegion) | 2.16412416e8 | 35711 | 150871968 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 5000 | Optim (Newton) | 4.2211833e7 | 660 | 152749824 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 5000 | SecondOrderOptimization | 1.13155e7 | 428 | 20716528 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 7500 | CaNNOLeS | 1.37631e8 | 260 | 26735648 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | Ipopt | 1.640103333e9 | 547 | 12846064 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | JSOSolvers (tron) | 4.226295458e9 | 959 | 4804416 | 28 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | JSOSolvers (trunk) | 4.150486541e9 | 896 | 3302224 | 48 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | LeastSquaresOptim (Dogleg) | 1.18680792e8 | 89 | 2470608 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 7500 | LeastSquaresOptim (LM) | 1.81616667e8 | 133 | 2316256 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 7500 | MadNLP | 2.55397708e8 | 687 | 11529760 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 7500 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 7500 | NonlinearSolve (TrustRegion) | 3.13696312e8 | 52890 | 224944480 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 7500 | Optim (Newton) | 6.5811208e7 | 644 | 230180352 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 7500 | SecondOrderOptimization | 1.7214709e7 | 428 | 30201152 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 10000 | CaNNOLeS | 1.70635875e8 | 262 | 36697152 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | Ipopt | 1.838717667e9 | 551 | 17930288 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | JSOSolvers (tron) | 5.695657417e9 | 1065 | 6456096 | 32 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | JSOSolvers (trunk) | 4.686041208e9 | 854 | 4414320 | 44 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | LeastSquaresOptim (Dogleg) | 1.60587209e8 | 89 | 3326672 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 10000 | LeastSquaresOptim (LM) | 2.350807085e8 | 133 | 3111904 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 10000 | MadNLP | 3.5504225e8 | 687 | 15258144 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 10000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 10000 | NonlinearSolve (TrustRegion) | 4.01956208e8 | 70082 | 299466160 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 10000 | Optim (Newton) | 8.6571771e7 | 648 | 304809536 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 10000 | SecondOrderOptimization | 2.3157146e7 | 428 | 40199840 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |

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
