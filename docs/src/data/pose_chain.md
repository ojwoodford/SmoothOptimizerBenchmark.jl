# Benchmark Results: Nonlinear 3D Pose Chain

- **Category**: large_sparse
- **Scaling Metric**: Poses N
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T21:08:33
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
| 50 | JuMP | 24958.0 | 5 | 80 | 57583.0 | 9 | 224 |
| 50 | NLLSModel (Sparse) | 982.4736842105264 | 1 | 16 | 5520.75 | 1 | 64 |
| 50 | Standalone (Sparse) | 902.1739130434783 | 1 | 16 | 18958.0 | 22 | 118000 |
| 100 | JuMP | 50416.0 | 5 | 80 | 117833.0 | 9 | 224 |
| 100 | NLLSModel (Sparse) | 1463.235294117647 | 1 | 16 | 8084.0 | 1 | 64 |
| 100 | Standalone (Sparse) | 1856.090909090909 | 1 | 16 | 32875.0 | 24 | 268704 |
| 200 | JuMP | 100875.0 | 5 | 80 | 237542.0 | 9 | 224 |
| 200 | NLLSModel (Sparse) | 1318.5 | 1 | 16 | 14959.0 | 1 | 64 |
| 200 | Standalone (Sparse) | 4016.8 | 1 | 16 | 63833.0 | 24 | 504000 |
| 400 | JuMP | 205125.0 | 5 | 80 | 494792.0 | 9 | 224 |
| 400 | NLLSModel (Sparse) | 1883.3 | 1 | 16 | 27583.0 | 1 | 64 |
| 400 | Standalone (Sparse) | 8000.0 | 1 | 16 | 141500.0 | 24 | 1007408 |
| 800 | JuMP | 452208.0 | 5 | 80 | 1.198292e6 | 9 | 224 |
| 800 | NLLSModel (Sparse) | 3111.0 | 1 | 16 | 71125.0 | 1 | 64 |
| 800 | Standalone (Sparse) | 16417.0 | 1 | 16 | 276792.0 | 25 | 2014320 |
| 1200 | JuMP | 898250.0 | 5 | 80 | 2.355834e6 | 9 | 224 |
| 1200 | NLLSModel (Sparse) | 10141.8 | 1 | 16 | 96375.0 | 1 | 64 |
| 1200 | Standalone (Sparse) | 23291.0 | 1 | 16 | 399458.0 | 25 | 3019376 |
| 2000 | JuMP | 2.038917e6 | 5 | 80 | 7.494667e6 | 9 | 224 |
| 2000 | NLLSModel (Sparse) | 7708.0 | 1 | 16 | 156209.0 | 1 | 64 |
| 2000 | Standalone (Sparse) | 38375.0 | 1 | 16 | 694625.0 | 25 | 5069424 |
| 3500 | JuMP | 5.537083e6 | 5 | 80 | 1.4512833e7 | 9 | 224 |
| 3500 | NLLSModel (Sparse) | 11916.0 | 1 | 16 | 231916.0 | 1 | 64 |
| 3500 | Standalone (Sparse) | 71166.0 | 1 | 16 | 1.185292e6 | 25 | 8794736 |
| 5000 | JuMP | 9.244084e6 | 5 | 80 | 2.5669667e7 | 9 | 224 |
| 5000 | NLLSModel (Sparse) | 16125.0 | 1 | 16 | 286709.0 | 1 | 64 |
| 5000 | Standalone (Sparse) | 98750.0 | 1 | 16 | 1.733084e6 | 25 | 12583536 |
| 7500 | JuMP | 1.6011375e7 | 5 | 80 | 4.1436709e7 | 9 | 224 |
| 7500 | NLLSModel (Sparse) | 23458.0 | 1 | 16 | 443750.0 | 1 | 64 |
| 7500 | Standalone (Sparse) | 148667.0 | 1 | 16 | 2.633417e6 | 25 | 18866800 |
| 10000 | JuMP | 2.05995e7 | 5 | 80 | 5.7225833e7 | 9 | 224 |
| 10000 | NLLSModel (Sparse) | 31500.0 | 1 | 16 | 1.255417e6 | 1 | 64 |
| 10000 | Standalone (Sparse) | 201416.0 | 1 | 16 | 3.322708e6 | 25 | 25133680 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 50 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000162125 |
| 100 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.025006625 |
| 200 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.029482375 |
| 400 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000988833 |
| 800 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.00145825 |
| 1200 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.002214792 |
| 2000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.003609417 |
| 3500 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.00622475 |
| 5000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.0089665 |
| 7500 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.0134105 |
| 10000 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.018963417 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 50 | CaNNOLeS | 313458.0 | 220 | 185760 | 5 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | Ipopt | 1.2269585e6 | 431 | 100032 | 3 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | JSOSolvers (tron) | 3.0459375e6 | 642 | 62224 | 19 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | JSOSolvers (trunk) | 2.6879995e6 | 518 | 45952 | 22 | 1.0114e-01 | true | ok | NaN | NaN | first\_order |
| 50 | LeastSquaresOptim (Dogleg) | 402042.0 | 70 | 29696 | 4 | 1.0114e-01 | true | ok | NaN | NaN | converged |
| 50 | LeastSquaresOptim (LM) | 767520.5 | 102 | 37664 | 8 | 1.0114e-01 | true | ok | NaN | NaN | converged |
| 50 | MadNLP | 761499.5 | 619 | 126368 | 4 | 1.0114e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 50 | NonlinearSolve (LM) | 4.04218545e7 | 808 | 661360 | 124 | 1.0114e-01 | true | ok | NaN | NaN | StalledSuccess |
| 50 | NonlinearSolve (TrustRegion) | 867604.0 | 1047 | 1218320 | 37 | 1.0114e-01 | true | ok | NaN | NaN | StalledSuccess |
| 50 | Optim (Newton) | 439667.0 | 570 | 1528512 | 5 | 1.0114e-01 | true | ok | NaN | NaN | converged |
| 50 | SecondOrderOptimization | 110250.0 | 244 | 208448 | 4 | 1.0114e-01 | true | ok | NaN | NaN | rel\_dcost |
| 100 | CaNNOLeS | 623875.0 | 244 | 378656 | 5 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | Ipopt | 2.3643745e6 | 513 | 203184 | 4 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | JSOSolvers (tron) | 7.763646e6 | 824 | 106320 | 25 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | JSOSolvers (trunk) | 7.4155415e6 | 712 | 79696 | 34 | 1.0634e-01 | true | ok | NaN | NaN | first\_order |
| 100 | LeastSquaresOptim (Dogleg) | 934145.5 | 86 | 52944 | 4 | 1.0634e-01 | true | ok | NaN | NaN | converged |
| 100 | LeastSquaresOptim (LM) | 1.6255e6 | 117 | 59632 | 8 | 1.0634e-01 | true | ok | NaN | NaN | converged |
| 100 | MadNLP | 1.1668335e6 | 654 | 205008 | 4 | 1.0634e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 100 | NonlinearSolve (LM) | 1.55774041e8 | 859 | 2053472 | 124 | 1.0634e-01 | true | ok | NaN | NaN | StalledSuccess |
| 100 | NonlinearSolve (TrustRegion) | 2.2588545e6 | 1210 | 3491792 | 48 | 1.0634e-01 | true | ok | NaN | NaN | StalledSuccess |
| 100 | Optim (Newton) | 758020.5 | 602 | 3324128 | 5 | 1.0634e-01 | true | ok | NaN | NaN | converged |
| 100 | SecondOrderOptimization | 297375.0 | 398 | 465504 | 4 | 1.0634e-01 | true | ok | NaN | NaN | rel\_dcost |
| 200 | CaNNOLeS | 1.254e6 | 250 | 752512 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | Ipopt | 4.1854795e6 | 515 | 353456 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | JSOSolvers (tron) | 1.6532979e7 | 868 | 176304 | 26 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | JSOSolvers (trunk) | 1.6813375e7 | 793 | 130048 | 40 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 200 | LeastSquaresOptim (Dogleg) | 2.1095415e6 | 86 | 87952 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 200 | LeastSquaresOptim (LM) | 3.9547295e6 | 124 | 92848 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 200 | MadNLP | 2.3887505e6 | 678 | 362224 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 200 | NonlinearSolve (LM) | 6.15795542e8 | 21443 | 123826512 | 124 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 200 | NonlinearSolve (TrustRegion) | 3.3994375e6 | 1176 | 5623568 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 200 | Optim (Newton) | 1.425e6 | 622 | 6434528 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 200 | SecondOrderOptimization | 461916.5 | 413 | 948176 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 400 | CaNNOLeS | 2.6079165e6 | 252 | 1541024 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | Ipopt | 8.3551455e6 | 519 | 694928 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | JSOSolvers (tron) | 3.59103335e7 | 931 | 315120 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | JSOSolvers (trunk) | 3.34193335e7 | 791 | 223136 | 37 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 400 | LeastSquaresOptim (Dogleg) | 4.777729e6 | 86 | 157840 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 400 | LeastSquaresOptim (LM) | 9.182104e6 | 126 | 161552 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 400 | MadNLP | 5.1848335e6 | 678 | 674608 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 400 | NonlinearSolve (LM) | 5.925434875e9 | 54895 | 661945456 | 323 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 400 | NonlinearSolve (TrustRegion) | 1.46926875e7 | 3994 | 12213248 | 49 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 400 | Optim (Newton) | 2.832271e6 | 622 | 12769664 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 400 | SecondOrderOptimization | 953000.0 | 437 | 1867408 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 800 | CaNNOLeS | 6.629396e6 | 254 | 3208128 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | Ipopt | 1.9509792e7 | 523 | 1488400 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | JSOSolvers (tron) | 8.63670625e7 | 957 | 588000 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | JSOSolvers (trunk) | 9.1043375e7 | 869 | 413248 | 44 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 800 | LeastSquaresOptim (Dogleg) | 1.00205835e7 | 86 | 297744 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 800 | LeastSquaresOptim (LM) | 1.8986542e7 | 126 | 292016 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 800 | MadNLP | 1.2017417e7 | 678 | 1348816 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 800 | NonlinearSolve (LM) | 3.0011234209e10 | 870 | 106151568 | 384 | 1.0651e-01 | false | timeout | NaN | NaN | MaxTime; cost test passes |
| 800 | NonlinearSolve (TrustRegion) | 2.6813209e7 | 6858 | 26427424 | 42 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 800 | Optim (Newton) | 5.5496665e6 | 628 | 24948992 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 800 | SecondOrderOptimization | 1.7170625e6 | 440 | 3712736 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 1200 | CaNNOLeS | 1.20912085e7 | 256 | 4584416 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | Ipopt | 3.2036375e7 | 527 | 2245200 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | JSOSolvers (tron) | 1.54392917e8 | 986 | 869456 | 28 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | JSOSolvers (trunk) | 1.55002708e8 | 843 | 596320 | 42 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 1200 | LeastSquaresOptim (Dogleg) | 1.5466646e7 | 86 | 445840 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 1200 | LeastSquaresOptim (LM) | 2.74930005e7 | 126 | 428624 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 1200 | MadNLP | 2.066725e7 | 678 | 2019952 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1200 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 1200 | NonlinearSolve (TrustRegion) | 3.93194585e7 | 9559 | 36441824 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 1200 | Optim (Newton) | 8.388375e6 | 628 | 37102848 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 1200 | SecondOrderOptimization | 2.573292e6 | 444 | 5493632 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 2000 | CaNNOLeS | 2.7796125e7 | 256 | 7369696 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | Ipopt | 6.528175e7 | 529 | 3791184 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | JSOSolvers (tron) | 4.91780458e8 | 926 | 1392912 | 26 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | JSOSolvers (trunk) | 4.7588925e8 | 802 | 971184 | 38 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 2000 | LeastSquaresOptim (Dogleg) | 2.54233955e7 | 85 | 708368 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 2000 | LeastSquaresOptim (LM) | 4.53982505e7 | 126 | 677264 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 2000 | MadNLP | 4.1786417e7 | 678 | 3358128 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 2000 | NonlinearSolve (TrustRegion) | 5.9127e7 | 15048 | 60565296 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 2000 | Optim (Newton) | 1.8966666e7 | 668 | 61413248 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 2000 | SecondOrderOptimization | 4.2383755e6 | 444 | 9086000 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 3500 | CaNNOLeS | 5.9430541e7 | 258 | 12628992 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | Ipopt | 1.472888083e9 | 537 | 6080976 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | JSOSolvers (tron) | 1.402169959e9 | 961 | 2514848 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | JSOSolvers (trunk) | 1.26721675e9 | 807 | 1708704 | 38 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 3500 | LeastSquaresOptim (Dogleg) | 5.37948125e7 | 85 | 1300368 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 3500 | LeastSquaresOptim (LM) | 8.2987375e7 | 124 | 1219216 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 3500 | MadNLP | 1.06374125e8 | 678 | 5714128 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 3500 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 3500 | NonlinearSolve (TrustRegion) | 1.67143146e8 | 25381 | 106608976 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 3500 | Optim (Newton) | 3.2019125e7 | 648 | 107914816 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 3500 | SecondOrderOptimization | 1.4839459e7 | 448 | 15890880 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 5000 | CaNNOLeS | 9.36170625e7 | 260 | 18592800 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | Ipopt | 1.436718125e9 | 547 | 9255920 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | JSOSolvers (tron) | 2.507619583e9 | 964 | 3452976 | 27 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | JSOSolvers (trunk) | 2.213790375e9 | 859 | 2366560 | 44 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 5000 | LeastSquaresOptim (Dogleg) | 7.6510167e7 | 85 | 1778192 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 5000 | LeastSquaresOptim (LM) | 1.13975541e8 | 124 | 1667632 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 5000 | MadNLP | 1.61021375e8 | 678 | 7899248 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 5000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 5000 | NonlinearSolve (TrustRegion) | 2.50602583e8 | 35711 | 150871968 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 5000 | Optim (Newton) | 4.4169375e7 | 640 | 152749504 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 5000 | SecondOrderOptimization | 2.0586146e7 | 448 | 22535792 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 7500 | CaNNOLeS | 1.46906209e8 | 260 | 26735648 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | Ipopt | 1.642565958e9 | 547 | 12846064 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | JSOSolvers (tron) | 4.435502625e9 | 959 | 4804416 | 28 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | JSOSolvers (trunk) | 4.59828025e9 | 896 | 3302224 | 48 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 7500 | LeastSquaresOptim (Dogleg) | 1.06399125e8 | 89 | 2470608 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 7500 | LeastSquaresOptim (LM) | 1.644607085e8 | 133 | 2316256 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 7500 | MadNLP | 2.5133e8 | 687 | 11529760 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 7500 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 7500 | NonlinearSolve (TrustRegion) | 3.134490215e8 | 52900 | 224944640 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 7500 | Optim (Newton) | 6.23e7 | 644 | 227231232 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 7500 | SecondOrderOptimization | 2.8791625e7 | 448 | 33445824 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |
| 10000 | CaNNOLeS | 1.83077292e8 | 262 | 36697152 | 5 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | Ipopt | 1.936829084e9 | 551 | 17930288 | 4 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | JSOSolvers (tron) | 6.426807334e9 | 1065 | 6456096 | 32 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | JSOSolvers (trunk) | 5.313742292e9 | 854 | 4414320 | 44 | 1.0651e-01 | true | ok | NaN | NaN | first\_order |
| 10000 | LeastSquaresOptim (Dogleg) | 1.49047709e8 | 89 | 3326672 | 4 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 10000 | LeastSquaresOptim (LM) | 2.51063396e8 | 133 | 3111904 | 9 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 10000 | MadNLP | 3.50768125e8 | 687 | 15258144 | 5 | 1.0651e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 10000 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 800 |
| 10000 | NonlinearSolve (TrustRegion) | 4.12681416e8 | 70082 | 299761072 | 39 | 1.0651e-01 | true | ok | NaN | NaN | StalledSuccess |
| 10000 | Optim (Newton) | 8.4445479e7 | 640 | 311231936 | 5 | 1.0651e-01 | true | ok | NaN | NaN | converged |
| 10000 | SecondOrderOptimization | 3.7912709e7 | 448 | 43739424 | 4 | 1.0651e-01 | true | ok | NaN | NaN | rel\_dcost |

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
