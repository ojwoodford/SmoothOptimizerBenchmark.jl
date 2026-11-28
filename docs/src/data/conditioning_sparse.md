# Benchmark Results: Sparse Conditioning Sweep

- **Category**: large_sparse
- **Scaling Metric**: Condition Number κ
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T20:46:42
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
| 10.0 | JuMP | 2.6687083e7 | 2 | 32 | 7.2670167e7 | 5 | 128 |
| 10.0 | NLLSModel (Sparse) | 11875.0 | 1 | 16 | 841875.0 | 1 | 64 |
| 10.0 | Standalone (Sparse) | 108458.0 | 1 | 16 | 2.1945e6 | 25 | 7897712 |
| 30.0 | JuMP | 2.6030666e7 | 2 | 32 | 7.3780625e7 | 5 | 128 |
| 30.0 | NLLSModel (Sparse) | 12042.0 | 1 | 16 | 569333.0 | 1 | 64 |
| 30.0 | Standalone (Sparse) | 107166.0 | 1 | 16 | 2.066875e6 | 25 | 7897712 |
| 100.0 | JuMP | 2.5448833e7 | 2 | 32 | 7.0508708e7 | 5 | 128 |
| 100.0 | NLLSModel (Sparse) | 12000.0 | 1 | 16 | 498666.0 | 1 | 64 |
| 100.0 | Standalone (Sparse) | 101375.0 | 1 | 16 | 2.025833e6 | 25 | 7897712 |
| 300.0 | JuMP | 2.6454417e7 | 2 | 32 | 7.0772166e7 | 5 | 128 |
| 300.0 | NLLSModel (Sparse) | 11708.0 | 1 | 16 | 462292.0 | 1 | 64 |
| 300.0 | Standalone (Sparse) | 105625.0 | 1 | 16 | 2.080708e6 | 25 | 7897712 |
| 1000.0 | JuMP | 2.8235917e7 | 2 | 32 | 7.9725208e7 | 5 | 128 |
| 1000.0 | NLLSModel (Sparse) | 11958.0 | 1 | 16 | 630875.0 | 1 | 64 |
| 1000.0 | Standalone (Sparse) | 110833.0 | 1 | 16 | 1.982167e6 | 25 | 7897712 |
| 3000.0 | JuMP | 2.6246666e7 | 2 | 32 | 7.3564083e7 | 5 | 128 |
| 3000.0 | NLLSModel (Sparse) | 12000.0 | 1 | 16 | 486375.0 | 1 | 64 |
| 3000.0 | Standalone (Sparse) | 112417.0 | 1 | 16 | 2.104375e6 | 25 | 7897712 |
| 10000.0 | JuMP | 2.9416916e7 | 2 | 32 | 7.7820291e7 | 5 | 128 |
| 10000.0 | NLLSModel (Sparse) | 11834.0 | 1 | 16 | 481833.0 | 1 | 64 |
| 10000.0 | Standalone (Sparse) | 104542.0 | 1 | 16 | 1.906875e6 | 25 | 7897712 |
| 30000.0 | JuMP | 2.7804666e7 | 2 | 32 | 7.5503125e7 | 5 | 128 |
| 30000.0 | NLLSModel (Sparse) | 12083.0 | 1 | 16 | 481125.0 | 1 | 64 |
| 30000.0 | Standalone (Sparse) | 107041.0 | 1 | 16 | 2.01825e6 | 25 | 7897712 |
| 100000.0 | JuMP | 2.5948916e7 | 2 | 32 | 7.3930791e7 | 5 | 128 |
| 100000.0 | NLLSModel (Sparse) | 11917.0 | 1 | 16 | 484959.0 | 1 | 64 |
| 100000.0 | Standalone (Sparse) | 101625.0 | 1 | 16 | 1.950541e6 | 25 | 7897712 |
| 300000.0 | JuMP | 2.8922459e7 | 2 | 32 | 7.9771458e7 | 5 | 128 |
| 300000.0 | NLLSModel (Sparse) | 11875.0 | 1 | 16 | 478916.0 | 1 | 64 |
| 300000.0 | Standalone (Sparse) | 103000.0 | 1 | 16 | 1.997292e6 | 25 | 7897712 |
| 1.0e6 | JuMP | 2.6103084e7 | 2 | 32 | 7.1303333e7 | 5 | 128 |
| 1.0e6 | NLLSModel (Sparse) | 41667.0 | 1 | 16 | 545000.0 | 1 | 64 |
| 1.0e6 | Standalone (Sparse) | 115292.0 | 1 | 16 | 2.042584e6 | 25 | 7897712 |
| 3.0e6 | JuMP | 2.68555e7 | 2 | 32 | 7.3970667e7 | 5 | 128 |
| 3.0e6 | NLLSModel (Sparse) | 34000.0 | 1 | 16 | 790417.0 | 1 | 64 |
| 3.0e6 | Standalone (Sparse) | 101166.0 | 1 | 16 | 1.925292e6 | 25 | 7897712 |
| 1.0e7 | JuMP | 2.6508458e7 | 2 | 32 | 7.2413959e7 | 5 | 128 |
| 1.0e7 | NLLSModel (Sparse) | 14292.0 | 1 | 16 | 648583.0 | 1 | 64 |
| 1.0e7 | Standalone (Sparse) | 115833.0 | 1 | 16 | 1.969292e6 | 25 | 7897712 |
| 3.0e7 | JuMP | 2.9600125e7 | 2 | 32 | 7.5151e7 | 5 | 128 |
| 3.0e7 | NLLSModel (Sparse) | 12459.0 | 1 | 16 | 799792.0 | 1 | 64 |
| 3.0e7 | Standalone (Sparse) | 104250.0 | 1 | 16 | 1.950708e6 | 25 | 7897712 |
| 1.0e8 | JuMP | 2.9690916e7 | 2 | 32 | 7.4867625e7 | 5 | 128 |
| 1.0e8 | NLLSModel (Sparse) | 11792.0 | 1 | 16 | 479125.0 | 1 | 64 |
| 1.0e8 | Standalone (Sparse) | 104000.0 | 1 | 16 | 2.087125e6 | 25 | 7897712 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 10.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.016614875 |
| 30.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.021506625 |
| 100.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.01986425 |
| 300.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.018633333 |
| 1000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.016769375 |
| 3000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.018510958 |
| 10000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.0159035 |
| 30000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.016409959 |
| 100000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.015754542 |
| 300000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.016977917 |
| 1.0e6 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.016936708 |
| 3.0e6 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 1.239896584 |
| 1.0e7 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.328223125 |
| 3.0e7 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.305598792 |
| 1.0e8 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.303046917 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 10.0 | CaNNOLeS | 1.332264165e8 | 258 | 41497472 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | first\_order |
| 10.0 | Ipopt | 1.53515775e9 | 479 | 17298528 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | first\_order |
| 10.0 | JSOSolvers (tron) | 2.556792042e9 | 435 | 6606080 | 12 | 3.4156e-16 | true | ok | NaN | 1.2673e-09 | first\_order |
| 10.0 | JSOSolvers (trunk) | 1.701694334e9 | 282 | 4468784 | 11 | 2.2400e-15 | true | ok | NaN | 3.4975e-09 | first\_order |
| 10.0 | LeastSquaresOptim (Dogleg) | 1.04047667e8 | 122 | 3456976 | 8 | 4.1853e-26 | true | ok | NaN | 1.4353e-14 | converged |
| 10.0 | LeastSquaresOptim (LM) | 9.720675e7 | 203 | 3239264 | 20 | 4.8162e-15 | true | ok | NaN | 5.1809e-09 | converged |
| 10.0 | MadNLP | 3.14631583e8 | 646 | 20090480 | 3 | 2.2497e-17 | true | ok | NaN | 3.6137e-10 | SOLVE\_SUCCEEDED |
| 10.0 | NonlinearSolve (LM) | 3.8751085709e10 | 1243 | 200444144 | 3 | 5.1275e+01 | false | timeout | NaN | 5.4203e-01 | MaxTime |
| 10.0 | NonlinearSolve (TrustRegion) | 2.913464375e8 | 76000 | 143997904 | 16 | 9.6297e-28 | true | ok | NaN | 1.9491e-15 | Success |
| 10.0 | Optim (Newton) | 3.3810625e7 | 414 | 95039136 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | converged |
| 10.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 10.0 | SecondOrderOptimization | 3.505525e7 | 449 | 52536304 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | grad\_tol |
| 30.0 | CaNNOLeS | 1.42779271e8 | 258 | 41497472 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | first\_order |
| 30.0 | Ipopt | 1.525866458e9 | 479 | 17298528 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | first\_order |
| 30.0 | JSOSolvers (tron) | 4.862537584e9 | 673 | 6617504 | 13 | 1.2079e-14 | true | ok | NaN | 2.5108e-08 | first\_order |
| 30.0 | JSOSolvers (trunk) | 3.718580584e9 | 504 | 4479440 | 12 | 1.3528e-14 | true | ok | NaN | 2.2748e-08 | first\_order |
| 30.0 | LeastSquaresOptim (Dogleg) | 2.3577275e8 | 128 | 3467824 | 8 | 8.1400e-25 | true | ok | NaN | 1.7747e-13 | converged |
| 30.0 | LeastSquaresOptim (LM) | 2.266946875e8 | 237 | 3264576 | 22 | 1.1700e-13 | true | ok | NaN | 7.7314e-08 | converged |
| 30.0 | MadNLP | 2.823470415e8 | 646 | 20090480 | 3 | 1.7400e-18 | true | ok | NaN | 3.0339e-10 | SOLVE\_SUCCEEDED |
| 30.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 30.0 | NonlinearSolve (TrustRegion) | 3.52333417e8 | 76024 | 143998288 | 17 | 6.6929e-29 | true | ok | NaN | 6.2324e-16 | Success |
| 30.0 | Optim (Newton) | 3.3024729e7 | 441 | 95039568 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | converged |
| 30.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 30.0 | SecondOrderOptimization | 1.5484458e7 | 449 | 52536304 | 3 | 1.0951e-21 | true | ok | NaN | 7.1312e-12 | grad\_tol |
| 100.0 | CaNNOLeS | 1.37815125e8 | 258 | 41497472 | 3 | 8.7077e-23 | true | ok | NaN | 6.7524e-12 | first\_order |
| 100.0 | Ipopt | 1.530518e9 | 479 | 17298528 | 3 | 8.7079e-23 | true | ok | NaN | 6.7523e-12 | first\_order |
| 100.0 | JSOSolvers (tron) | 1.2657806416e10 | 1616 | 6662768 | 14 | 2.0915e-14 | true | ok | NaN | 1.0719e-07 | first\_order |
| 100.0 | JSOSolvers (trunk) | 8.381475084e9 | 1060 | 4506128 | 11 | 1.8185e-13 | true | ok | NaN | 2.9311e-07 | first\_order |
| 100.0 | LeastSquaresOptim (Dogleg) | 5.31528979e8 | 142 | 3525392 | 8 | 2.2951e-22 | true | ok | NaN | 1.0786e-11 | converged |
| 100.0 | LeastSquaresOptim (LM) | 5.778321665e8 | 260 | 3316944 | 21 | 2.0198e-12 | true | ok | NaN | 1.0749e-06 | converged |
| 100.0 | MadNLP | 2.63771667e8 | 646 | 20090480 | 3 | 1.3861e-19 | true | ok | NaN | 2.8584e-10 | SOLVE\_SUCCEEDED |
| 100.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 100.0 | NonlinearSolve (TrustRegion) | 2.928442915e8 | 75976 | 136100256 | 16 | 1.6345e-26 | true | ok | NaN | 7.4088e-14 | Success |
| 100.0 | Optim (Newton) | 3.1415896e7 | 414 | 95039136 | 3 | 8.7076e-23 | true | ok | NaN | 6.7523e-12 | converged |
| 100.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 100.0 | SecondOrderOptimization | 1.5365167e7 | 449 | 52536304 | 3 | 8.7078e-23 | true | ok | NaN | 6.7524e-12 | grad\_tol |
| 300.0 | CaNNOLeS | 1.49341958e8 | 258 | 41497472 | 3 | 9.3572e-24 | true | ok | NaN | 6.6523e-12 | first\_order |
| 300.0 | Ipopt | 1.538467417e9 | 479 | 17298528 | 3 | 9.3581e-24 | true | ok | NaN | 6.6524e-12 | first\_order |
| 300.0 | JSOSolvers (tron) | 2.8401137125e10 | 3425 | 6749600 | 17 | 9.7207e-13 | true | ok | NaN | 2.1148e-06 | first\_order |
| 300.0 | JSOSolvers (trunk) | 2.0412277333e10 | 2465 | 4573568 | 12 | 2.2449e-12 | true | ok | NaN | 3.3655e-06 | first\_order |
| 300.0 | LeastSquaresOptim (Dogleg) | 1.096336e9 | 146 | 3623760 | 8 | 2.1497e-19 | true | ok | NaN | 1.0342e-09 | converged |
| 300.0 | LeastSquaresOptim (LM) | 1.334801208e9 | 288 | 3483360 | 21 | 3.0256e-11 | true | ok | NaN | 1.2512e-05 | converged |
| 300.0 | MadNLP | 2.828353125e8 | 646 | 20090480 | 3 | 1.4878e-20 | true | ok | NaN | 2.8103e-10 | SOLVE\_SUCCEEDED |
| 300.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 300.0 | NonlinearSolve (TrustRegion) | 3.15339417e8 | 76000 | 136100640 | 16 | 1.7266e-27 | true | ok | NaN | 7.0352e-14 | Success |
| 300.0 | Optim (Newton) | 3.1703042e7 | 414 | 95039136 | 3 | 9.3571e-24 | true | ok | NaN | 6.6524e-12 | converged |
| 300.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 300.0 | SecondOrderOptimization | 1.5645125e7 | 449 | 52536304 | 3 | 9.3566e-24 | true | ok | NaN | 6.6522e-12 | grad\_tol |
| 1000.0 | CaNNOLeS | 1.46748625e8 | 258 | 41497472 | 3 | 8.3255e-25 | true | ok | NaN | 6.6176e-12 | first\_order |
| 1000.0 | Ipopt | 1.551763459e9 | 479 | 17298528 | 3 | 8.3238e-25 | true | ok | NaN | 6.6173e-12 | first\_order |
| 1000.0 | JSOSolvers (tron) | 3.0143698417e10 | 3488 | 6752624 | 8 | 1.1772e-07 | false | timeout | NaN | 2.6434e-03 | max\_time; cost test passes |
| 1000.0 | JSOSolvers (trunk) | 3.005157625e10 | 3479 | 4622240 | 10 | 1.3514e-08 | false | timeout | NaN | 7.1384e-04 | max\_time; cost test passes |
| 1000.0 | LeastSquaresOptim (Dogleg) | 2.144866916e9 | 162 | 3908688 | 8 | 1.5122e-16 | true | ok | NaN | 6.8224e-08 | converged |
| 1000.0 | LeastSquaresOptim (LM) | 2.938359875e9 | 279 | 3477872 | 20 | 6.0209e-10 | false | wrong_solution | NaN | 1.8641e-04 | converged; claimed convergence and the cost test passes, but the solution error is 1.86e-04, above 1e-04 |
| 1000.0 | MadNLP | 2.12479917e8 | 638 | 20090320 | 2 | 3.1538e-11 | true | ok | NaN | 4.3114e-05 | SOLVE\_SUCCEEDED |
| 1000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1000.0 | NonlinearSolve (TrustRegion) | 3.14105813e8 | 75976 | 136100256 | 16 | 2.0983e-28 | true | ok | NaN | 7.0077e-14 | Success |
| 1000.0 | Optim (Newton) | 2.20805e7 | 307 | 68625264 | 2 | 2.5858e-12 | true | ok | NaN | 1.1489e-05 | converged |
| 1000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1000.0 | SecondOrderOptimization | 1.3430625e7 | 449 | 52536304 | 2 | 2.5858e-12 | true | ok | NaN | 1.1489e-05 | grad\_tol |
| 3000.0 | CaNNOLeS | 1.49963708e8 | 258 | 41497472 | 3 | 9.2141e-26 | true | ok | NaN | 6.6012e-12 | first\_order |
| 3000.0 | Ipopt | 1.484376125e9 | 479 | 17298528 | 3 | 9.2221e-26 | true | ok | NaN | 6.6019e-12 | first\_order |
| 3000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3000.0 | LeastSquaresOptim (Dogleg) | 4.51315175e9 | 166 | 4154512 | 8 | 4.0231e-13 | true | ok | NaN | 1.1970e-05 | converged |
| 3000.0 | LeastSquaresOptim (LM) | 5.361343334e9 | 284 | 3862240 | 19 | 7.6653e-09 | false | wrong_solution | NaN | 2.0043e-03 | converged; claimed convergence and the cost test passes, but the solution error is 2.00e-03, above 1e-04 |
| 3000.0 | MadNLP | 1.97471917e8 | 638 | 20090320 | 2 | 3.4976e-12 | true | ok | NaN | 4.3075e-05 | SOLVE\_SUCCEEDED |
| 3000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 3000.0 | NonlinearSolve (TrustRegion) | 2.717356245e8 | 75976 | 136100256 | 15 | 9.1081e-27 | true | ok | NaN | 1.6563e-12 | Success |
| 3000.0 | Optim (Newton) | 2.3466875e7 | 307 | 68625264 | 2 | 2.8663e-13 | true | ok | NaN | 1.1479e-05 | converged |
| 3000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 3000.0 | SecondOrderOptimization | 1.3275208e7 | 449 | 52536304 | 2 | 2.8663e-13 | true | ok | NaN | 1.1479e-05 | grad\_tol |
| 10000.0 | CaNNOLeS | 1.11247417e8 | 256 | 41497376 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | first\_order |
| 10000.0 | Ipopt | 1.265707833e9 | 422 | 16771856 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | first\_order |
| 10000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 10000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 10000.0 | LeastSquaresOptim (Dogleg) | 8.445511e9 | 178 | 4564304 | 8 | 1.5828e-09 | false | wrong_solution | NaN | 2.9657e-03 | converged; claimed convergence and the cost test passes, but the solution error is 2.97e-03, above 1e-04 |
| 10000.0 | LeastSquaresOptim (LM) | 8.657684042e9 | 276 | 4368320 | 18 | 3.7362e-07 | false | wrong_solution | NaN | 4.6664e-02 | converged; claimed convergence and the cost test passes, but the solution error is 4.67e-02, above 1e-04 |
| 10000.0 | MadNLP | 2.02434291e8 | 638 | 20090320 | 2 | 3.1432e-13 | true | ok | NaN | 4.3033e-05 | SOLVE\_SUCCEEDED |
| 10000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 10000.0 | NonlinearSolve (TrustRegion) | 3.19782791e8 | 75976 | 136100256 | 15 | 9.0180e-28 | true | ok | NaN | 1.6501e-12 | Success |
| 10000.0 | Optim (Newton) | 2.25742295e7 | 307 | 68625264 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | converged |
| 10000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 10000.0 | SecondOrderOptimization | 1.4218167e7 | 449 | 52536304 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | grad\_tol |
| 30000.0 | CaNNOLeS | 1.231266455e8 | 256 | 41497376 | 2 | 2.8548e-15 | true | ok | NaN | 1.1445e-05 | first\_order |
| 30000.0 | Ipopt | 1.188122291e9 | 422 | 16771856 | 2 | 2.8548e-15 | true | ok | NaN | 1.1445e-05 | first\_order |
| 30000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 30000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 30000.0 | LeastSquaresOptim (Dogleg) | 8.491800334e9 | 171 | 4819456 | 7 | 7.7972e-07 | false | wrong_solution | NaN | 2.0185e-01 | converged; claimed convergence and the cost test passes, but the solution error is 2.02e-01, above 1e-04 |
| 30000.0 | LeastSquaresOptim (LM) | 4.47932875e8 | 133 | 3263136 | 9 | 1.3042e-05 | false | wrong_solution | NaN | 8.1619e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 30000.0 | MadNLP | 2.04765209e8 | 638 | 20090320 | 2 | 3.4829e-14 | true | ok | NaN | 4.2940e-05 | SOLVE\_SUCCEEDED |
| 30000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 30000.0 | NonlinearSolve (TrustRegion) | 2.80687479e8 | 76000 | 143997904 | 15 | 2.1528e-28 | true | ok | NaN | 2.3173e-12 | Success |
| 30000.0 | Optim (Newton) | 2.1775792e7 | 307 | 68625264 | 2 | 2.8546e-15 | true | ok | NaN | 1.1444e-05 | converged |
| 30000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 30000.0 | SecondOrderOptimization | 2.8151e7 | 449 | 52536304 | 2 | 2.8546e-15 | true | ok | NaN | 1.1444e-05 | grad\_tol |
| 100000.0 | CaNNOLeS | 1.15769542e8 | 256 | 41497376 | 2 | 2.5488e-16 | true | ok | NaN | 1.1365e-05 | first\_order |
| 100000.0 | Ipopt | 1.098773083e9 | 422 | 16771856 | 2 | 2.5488e-16 | true | ok | NaN | 1.1365e-05 | first\_order |
| 100000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 100000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 100000.0 | LeastSquaresOptim (Dogleg) | 1.37721225e9 | 126 | 3550288 | 6 | 1.1771e-06 | false | wrong_solution | NaN | 8.1649e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 100000.0 | LeastSquaresOptim (LM) | 4.01370416e8 | 127 | 3244016 | 9 | 1.1772e-06 | false | wrong_solution | NaN | 8.1649e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 100000.0 | MadNLP | 1.89179208e8 | 638 | 20090320 | 2 | 3.1067e-15 | true | ok | NaN | 4.2636e-05 | SOLVE\_SUCCEEDED |
| 100000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 100000.0 | NonlinearSolve (TrustRegion) | 2.98365396e8 | 76000 | 143997904 | 14 | 1.5956e-26 | true | ok | NaN | 8.0928e-11 | Success |
| 100000.0 | Optim (Newton) | 2.32327915e7 | 307 | 68625264 | 2 | 2.5494e-16 | true | ok | NaN | 1.1366e-05 | converged |
| 100000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 100000.0 | SecondOrderOptimization | 2.5894834e7 | 449 | 52536304 | 2 | 2.5494e-16 | true | ok | NaN | 1.1366e-05 | grad\_tol |
| 300000.0 | CaNNOLeS | 1.25651875e8 | 256 | 41497376 | 2 | 2.7693e-17 | true | ok | NaN | 1.1147e-05 | first\_order |
| 300000.0 | Ipopt | 1.254557e9 | 422 | 16771856 | 2 | 2.7693e-17 | true | ok | NaN | 1.1147e-05 | first\_order |
| 300000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 300000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 300000.0 | LeastSquaresOptim (Dogleg) | 6.87045187e8 | 118 | 3492816 | 6 | 1.3158e-07 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 300000.0 | LeastSquaresOptim (LM) | 5.37234813e8 | 135 | 3248608 | 10 | 1.3158e-07 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 300000.0 | MadNLP | 2.03394291e8 | 638 | 20090320 | 2 | 3.3688e-16 | true | ok | NaN | 4.1822e-05 | SOLVE\_SUCCEEDED |
| 300000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 300000.0 | NonlinearSolve (TrustRegion) | 2.96970354e8 | 76000 | 143997904 | 14 | 1.6589e-27 | true | ok | NaN | 7.4350e-11 | Success |
| 300000.0 | Optim (Newton) | 2.246725e7 | 331 | 68625648 | 2 | 2.7801e-17 | true | ok | NaN | 1.1173e-05 | converged |
| 300000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 300000.0 | SecondOrderOptimization | 2.571775e7 | 449 | 52536304 | 2 | 2.7802e-17 | true | ok | NaN | 1.1173e-05 | grad\_tol |
| 1.0e6 | CaNNOLeS | 1.19571209e8 | 256 | 41497376 | 2 | 2.3132e-18 | true | ok | NaN | 1.0477e-05 | first\_order |
| 1.0e6 | Ipopt | 1.1689305e9 | 422 | 16771856 | 2 | 2.3133e-18 | true | ok | NaN | 1.0478e-05 | first\_order |
| 1.0e6 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e6 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e6 | LeastSquaresOptim (Dogleg) | 6.861933745e8 | 123 | 3536640 | 7 | 1.2091e-08 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e6 | LeastSquaresOptim (LM) | 5.77511063e8 | 141 | 3284400 | 11 | 1.2091e-08 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e6 | MadNLP | 1.94548459e8 | 638 | 20090320 | 2 | 2.7794e-17 | true | ok | NaN | 3.9234e-05 | SOLVE\_SUCCEEDED |
| 1.0e6 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1.0e6 | NonlinearSolve (TrustRegion) | 3.49823667e8 | 76024 | 146111824 | 14 | 1.6976e-28 | true | ok | NaN | 5.8534e-11 | Success |
| 1.0e6 | Optim (Newton) | 2.1932041e7 | 331 | 68625648 | 2 | 2.3210e-18 | true | ok | NaN | 1.0499e-05 | converged |
| 1.0e6 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1.0e6 | SecondOrderOptimization | 2.1094584e7 | 449 | 52536304 | 2 | 2.3230e-18 | true | ok | NaN | 1.0504e-05 | grad\_tol |
| 3.0e6 | CaNNOLeS | 1.18159167e8 | 256 | 41497376 | 2 | 2.1261e-19 | true | ok | NaN | 9.0489e-06 | first\_order |
| 3.0e6 | Ipopt | 1.268046584e9 | 422 | 16771856 | 2 | 2.1241e-19 | true | ok | NaN | 9.0447e-06 | first\_order |
| 3.0e6 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e6 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e6 | LeastSquaresOptim (Dogleg) | 8.251912915e8 | 123 | 3536640 | 7 | 1.4240e-09 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e6 | LeastSquaresOptim (LM) | 8.728559585e8 | 150 | 3289888 | 12 | 1.4240e-09 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e6 | MadNLP | 1.12991667e8 | 630 | 20090160 | 1 | 1.0469e-12 | false | wrong_solution | NaN | 1.6332e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.63e-02, above 1e-04 |
| 3.0e6 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 3.0e6 | NonlinearSolve (TrustRegion) | 4.8481460458e10 | 1338 | 346522400 | 2 | 3.8289e+03 | false | timeout | NaN | 9.8908e-01 | MaxTime |
| 3.0e6 | Optim (Newton) | 1.22839375e7 | 200 | 42211392 | 1 | 1.0214e-12 | false | wrong_solution | NaN | 1.5935e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.59e-02, above 1e-04 |
| 3.0e6 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 3.0e6 | SecondOrderOptimization | 2.5380667e7 | 248 | 47081728 | 1 | 1.0364e-12 | false | wrong_solution | NaN | 1.6170e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.62e-02, above 1e-04 |
| 1.0e7 | CaNNOLeS | 8.5900291e7 | 254 | 41497280 | 1 | 9.0793e-14 | false | wrong_solution | NaN | 1.4401e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e7 | Ipopt | 8.139843545e8 | 365 | 16245184 | 1 | 9.1042e-14 | false | wrong_solution | NaN | 1.4437e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e7 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e7 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e7 | LeastSquaresOptim (Dogleg) | 1.1660255e9 | 123 | 3536640 | 7 | 1.5519e-10 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e7 | LeastSquaresOptim (LM) | 1.113011458e9 | 170 | 3304480 | 14 | 1.5519e-10 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e7 | MadNLP | 1.15877375e8 | 630 | 20090160 | 1 | 8.9273e-14 | false | wrong_solution | NaN | 1.4149e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.41e-02, above 1e-04 |
| 1.0e7 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1.0e7 | NonlinearSolve (TrustRegion) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 3.0e6 |
| 1.0e7 | Optim (Newton) | 1.23084785e7 | 200 | 42211392 | 1 | 9.2898e-14 | false | wrong_solution | NaN | 1.4727e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.47e-02, above 1e-04 |
| 1.0e7 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1.0e7 | SecondOrderOptimization | 2.4601958e7 | 248 | 47081728 | 1 | 9.1040e-14 | false | wrong_solution | NaN | 1.4437e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 3.0e7 | CaNNOLeS | 8.5216917e7 | 254 | 41497280 | 1 | 1.0047e-14 | false | wrong_solution | NaN | 1.1714e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.17e-02, above 1e-04 |
| 3.0e7 | Ipopt | 8.368330205e8 | 365 | 16245184 | 1 | 9.3352e-15 | false | wrong_solution | NaN | 1.0944e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.09e-02, above 1e-04 |
| 3.0e7 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e7 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e7 | LeastSquaresOptim (Dogleg) | 1.510605292e9 | 125 | 3618592 | 7 | 2.7406e-11 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e7 | LeastSquaresOptim (LM) | 1.395221e9 | 183 | 3395536 | 15 | 2.7405e-11 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e7 | MadNLP | 1.17726541e8 | 630 | 20090160 | 1 | 1.1873e-14 | false | wrong_solution | NaN | 1.4751e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.48e-02, above 1e-04 |
| 3.0e7 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 3.0e7 | NonlinearSolve (TrustRegion) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 3.0e6 |
| 3.0e7 | Optim (Newton) | 1.2354791e7 | 200 | 42211392 | 1 | 5.1495e-15 | false | wrong_solution | NaN | 3.4344e-03 | converged; claimed convergence and the cost test passes, but the solution error is 3.43e-03, above 1e-04 |
| 3.0e7 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 3.0e7 | SecondOrderOptimization | 4.2709667e7 | 248 | 47081728 | 1 | 9.3351e-15 | false | wrong_solution | NaN | 1.0944e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.09e-02, above 1e-04 |
| 1.0e8 | CaNNOLeS | 8.05435835e7 | 254 | 41497280 | 1 | 6.8207e-16 | false | wrong_solution | NaN | 6.5590e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 6.56e-03, above 1e-04 |
| 1.0e8 | Ipopt | 7.765204375e8 | 365 | 16245184 | 1 | 5.8955e-16 | false | wrong_solution | NaN | 5.2870e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 5.29e-03, above 1e-04 |
| 1.0e8 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e8 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e8 | LeastSquaresOptim (Dogleg) | 1.71712675e9 | 127 | 3667776 | 7 | 7.3287e-12 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e8 | LeastSquaresOptim (LM) | 1.37575475e9 | 181 | 3381168 | 15 | 7.3337e-12 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e8 | MadNLP | 1.18277917e8 | 630 | 20090160 | 1 | 6.3230e-16 | false | wrong_solution | NaN | 6.4770e-03 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 6.48e-03, above 1e-04 |
| 1.0e8 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1.0e8 | NonlinearSolve (TrustRegion) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 3.0e6 |
| 1.0e8 | Optim (Newton) | 1.23122915e7 | 200 | 42211392 | 1 | 1.9118e-15 | false | wrong_solution | NaN | 1.4440e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e8 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1.0e8 | SecondOrderOptimization | 4.8841771e7 | 248 | 47081728 | 1 | 5.8967e-16 | false | wrong_solution | NaN | 5.2870e-03 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 5.29e-03, above 1e-04 |

---

## Linear Solve Followed

What each row other than SecondOrderOptimization's ran of the case's recommended linear solve: the package's option where it offers one, else its default.

| Size | Row | Linear Solve |
|:---|:---|:---|
| 10.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 10.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 10.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 10.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 10.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 10.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 10.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 10.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 10.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 10.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 30.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 30.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 30.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 30.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 30.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 30.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 30.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 30.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 30.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 30.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 30.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 100.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 100.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 100.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 100.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 100.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 100.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 100.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 100.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 100.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 100.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 100.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 300.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 300.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 300.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 300.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 300.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 300.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 300.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 300.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 300.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 300.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 300.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1000.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1000.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1000.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1000.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1000.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 1000.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 1000.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 1000.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 1000.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 1000.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1000.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3000.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 3000.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 3000.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 3000.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 3000.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 3000.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 3000.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 3000.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 3000.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 3000.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3000.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10000.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 10000.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 10000.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 10000.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 10000.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 10000.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 10000.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 10000.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 10000.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 10000.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10000.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 30000.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 30000.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 30000.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 30000.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 30000.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 30000.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 30000.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 30000.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 30000.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 30000.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 30000.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 100000.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 100000.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 100000.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 100000.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 100000.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 100000.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 100000.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 100000.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 100000.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 100000.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 100000.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 300000.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 300000.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 300000.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 300000.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 300000.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 300000.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 300000.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 300000.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 300000.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 300000.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 300000.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e6 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e6 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e6 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e6 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e6 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 1.0e6 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 1.0e6 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 1.0e6 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 1.0e6 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 1.0e6 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e6 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3.0e6 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 3.0e6 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 3.0e6 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 3.0e6 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 3.0e6 | LeastSquaresOptim (Dogleg) | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 3.0e6 | LeastSquaresOptim (LM) | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 3.0e6 | MadNLP | no: MadNLP has no QR |
| 3.0e6 | NonlinearSolve (LM) | yes: linsolve = QRFactorization() |
| 3.0e6 | NonlinearSolve (TrustRegion) | yes: linsolve = QRFactorization() |
| 3.0e6 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3.0e6 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e7 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e7 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e7 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e7 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e7 | LeastSquaresOptim (Dogleg) | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 1.0e7 | LeastSquaresOptim (LM) | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 1.0e7 | MadNLP | no: MadNLP has no QR |
| 1.0e7 | NonlinearSolve (LM) | yes: linsolve = QRFactorization() |
| 1.0e7 | NonlinearSolve (TrustRegion) | yes: linsolve = QRFactorization() |
| 1.0e7 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e7 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3.0e7 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 3.0e7 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 3.0e7 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 3.0e7 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 3.0e7 | LeastSquaresOptim (Dogleg) | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 3.0e7 | LeastSquaresOptim (LM) | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 3.0e7 | MadNLP | no: MadNLP has no QR |
| 3.0e7 | NonlinearSolve (LM) | yes: linsolve = QRFactorization() |
| 3.0e7 | NonlinearSolve (TrustRegion) | yes: linsolve = QRFactorization() |
| 3.0e7 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3.0e7 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e8 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e8 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e8 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e8 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e8 | LeastSquaresOptim (Dogleg) | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 1.0e8 | LeastSquaresOptim (LM) | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 1.0e8 | MadNLP | no: MadNLP has no QR |
| 1.0e8 | NonlinearSolve (LM) | yes: linsolve = QRFactorization() |
| 1.0e8 | NonlinearSolve (TrustRegion) | yes: linsolve = QRFactorization() |
| 1.0e8 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e8 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
