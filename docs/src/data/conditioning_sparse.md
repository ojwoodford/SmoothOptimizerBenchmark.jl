# Benchmark Results: Sparse Conditioning Sweep

- **Category**: large_sparse
- **Scaling Metric**: Condition Number κ
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T16:48:23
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
| 10.0 | JuMP | 2.5408166e7 | 2 | 32 | 7.3285375e7 | 5 | 128 |
| 10.0 | NLLSModel (Sparse) | 11833.0 | 1 | 16 | 466084.0 | 1 | 64 |
| 10.0 | Standalone (Sparse) | 105167.0 | 1 | 16 | 2.448542e6 | 25 | 7897712 |
| 30.0 | JuMP | 2.9406834e7 | 2 | 32 | 8.10745e7 | 5 | 128 |
| 30.0 | NLLSModel (Sparse) | 47125.0 | 1 | 16 | 486875.0 | 1 | 64 |
| 30.0 | Standalone (Sparse) | 104834.0 | 1 | 16 | 2.196667e6 | 25 | 7897712 |
| 100.0 | JuMP | 2.5912542e7 | 2 | 32 | 7.7671667e7 | 5 | 128 |
| 100.0 | NLLSModel (Sparse) | 12000.0 | 1 | 16 | 603458.0 | 1 | 64 |
| 100.0 | Standalone (Sparse) | 106834.0 | 1 | 16 | 2.027125e6 | 25 | 7897712 |
| 300.0 | JuMP | 2.4782417e7 | 2 | 32 | 6.9071708e7 | 5 | 128 |
| 300.0 | NLLSModel (Sparse) | 11833.0 | 1 | 16 | 484000.0 | 1 | 64 |
| 300.0 | Standalone (Sparse) | 101750.0 | 1 | 16 | 1.910833e6 | 25 | 7897712 |
| 1000.0 | JuMP | 2.5543417e7 | 2 | 32 | 6.7037625e7 | 5 | 128 |
| 1000.0 | NLLSModel (Sparse) | 12084.0 | 1 | 16 | 559500.0 | 1 | 64 |
| 1000.0 | Standalone (Sparse) | 106041.0 | 1 | 16 | 1.89925e6 | 25 | 7897712 |
| 3000.0 | JuMP | 2.6735708e7 | 2 | 32 | 7.6584666e7 | 5 | 128 |
| 3000.0 | NLLSModel (Sparse) | 11958.0 | 1 | 16 | 488125.0 | 1 | 64 |
| 3000.0 | Standalone (Sparse) | 98791.0 | 1 | 16 | 1.900458e6 | 25 | 7897712 |
| 10000.0 | JuMP | 2.6337375e7 | 2 | 32 | 7.337125e7 | 5 | 128 |
| 10000.0 | NLLSModel (Sparse) | 44375.0 | 1 | 16 | 464041.0 | 1 | 64 |
| 10000.0 | Standalone (Sparse) | 100708.0 | 1 | 16 | 1.888167e6 | 25 | 7897712 |
| 30000.0 | JuMP | 2.5890875e7 | 2 | 32 | 7.230425e7 | 5 | 128 |
| 30000.0 | NLLSModel (Sparse) | 11875.0 | 1 | 16 | 646375.0 | 1 | 64 |
| 30000.0 | Standalone (Sparse) | 100833.0 | 1 | 16 | 1.890958e6 | 25 | 7897712 |
| 100000.0 | JuMP | 2.5836208e7 | 2 | 32 | 7.6044417e7 | 5 | 128 |
| 100000.0 | NLLSModel (Sparse) | 12333.0 | 1 | 16 | 628625.0 | 1 | 64 |
| 100000.0 | Standalone (Sparse) | 101500.0 | 1 | 16 | 1.89575e6 | 25 | 7897712 |
| 300000.0 | JuMP | 2.6986208e7 | 2 | 32 | 6.9593708e7 | 5 | 128 |
| 300000.0 | NLLSModel (Sparse) | 11833.0 | 1 | 16 | 482541.0 | 1 | 64 |
| 300000.0 | Standalone (Sparse) | 100792.0 | 1 | 16 | 1.914083e6 | 25 | 7897712 |
| 1.0e6 | JuMP | 2.6142542e7 | 2 | 32 | 7.145625e7 | 5 | 128 |
| 1.0e6 | NLLSModel (Sparse) | 41917.0 | 1 | 16 | 477375.0 | 1 | 64 |
| 1.0e6 | Standalone (Sparse) | 106959.0 | 1 | 16 | 1.884167e6 | 25 | 7897712 |
| 3.0e6 | JuMP | 2.5494833e7 | 2 | 32 | 6.6382875e7 | 5 | 128 |
| 3.0e6 | NLLSModel (Sparse) | 41917.0 | 1 | 16 | 490375.0 | 1 | 64 |
| 3.0e6 | Standalone (Sparse) | 102750.0 | 1 | 16 | 1.9255e6 | 25 | 7897712 |
| 1.0e7 | JuMP | 2.4794584e7 | 2 | 32 | 6.676775e7 | 5 | 128 |
| 1.0e7 | NLLSModel (Sparse) | 12125.0 | 1 | 16 | 468667.0 | 1 | 64 |
| 1.0e7 | Standalone (Sparse) | 106292.0 | 1 | 16 | 1.89025e6 | 25 | 7897712 |
| 3.0e7 | JuMP | 2.5186792e7 | 2 | 32 | 6.9093875e7 | 5 | 128 |
| 3.0e7 | NLLSModel (Sparse) | 12125.0 | 1 | 16 | 463750.0 | 1 | 64 |
| 3.0e7 | Standalone (Sparse) | 99917.0 | 1 | 16 | 1.88025e6 | 25 | 7897712 |
| 1.0e8 | JuMP | 2.4925167e7 | 2 | 32 | 6.7409292e7 | 5 | 128 |
| 1.0e8 | NLLSModel (Sparse) | 11917.0 | 1 | 16 | 570167.0 | 1 | 64 |
| 1.0e8 | Standalone (Sparse) | 100042.0 | 1 | 16 | 1.868875e6 | 25 | 7897712 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 10.0 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.0187405 |
| 30.0 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.018486042 |
| 100.0 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.020284917 |
| 300.0 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.017489459 |
| 1000.0 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.016198584 |
| 3000.0 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.016107834 |
| 10000.0 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.016502709 |
| 30000.0 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.015835917 |
| 100000.0 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.016231042 |
| 300000.0 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.017630375 |
| 1.0e6 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.01811025 |
| 3.0e6 | jacobian | none | sparse | qr | levenbergmarquardt | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_lm | 1.238110375 |
| 1.0e7 | jacobian | none | sparse | qr | levenbergmarquardt | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_lm | 0.304561625 |
| 3.0e7 | jacobian | none | sparse | qr | levenbergmarquardt | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_lm | 0.291497708 |
| 1.0e8 | jacobian | none | sparse | qr | levenbergmarquardt | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_lm | 0.286243959 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 10.0 | CaNNOLeS | 1.410310835e8 | 258 | 41956224 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | first\_order |
| 10.0 | Ipopt | 1.418949333e9 | 479 | 17298528 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | first\_order |
| 10.0 | JSOSolvers (tron) | 2.6684775e9 | 435 | 6606080 | 12 | 3.4156e-16 | true | ok | NaN | 1.2673e-09 | first\_order |
| 10.0 | JSOSolvers (trunk) | 1.727294e9 | 282 | 4468784 | 11 | 2.2400e-15 | true | ok | NaN | 3.4975e-09 | first\_order |
| 10.0 | LeastSquaresOptim (Dogleg) | 1.03900875e8 | 122 | 3456976 | 8 | 4.1853e-26 | true | ok | NaN | 1.4353e-14 | converged |
| 10.0 | LeastSquaresOptim (LM) | 1.02937375e8 | 203 | 3239264 | 20 | 4.8162e-15 | true | ok | NaN | 5.1809e-09 | converged |
| 10.0 | MadNLP | 2.91354542e8 | 646 | 20090480 | 3 | 2.2497e-17 | true | ok | NaN | 3.6137e-10 | SOLVE\_SUCCEEDED |
| 10.0 | NonlinearSolve (LM) | 3.8271018333e10 | 1221 | 207111952 | 3 | 5.1275e+01 | false | timeout | NaN | 5.4203e-01 | MaxTime |
| 10.0 | NonlinearSolve (TrustRegion) | 2.981849165e8 | 76000 | 144931792 | 16 | 9.6297e-28 | true | ok | NaN | 1.9491e-15 | Success |
| 10.0 | Optim (Newton) | 3.27374585e7 | 414 | 95039136 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | converged |
| 10.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 10.0 | SecondOrderOptimization | 1.454e7 | 429 | 49439088 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | grad\_tol |
| 30.0 | CaNNOLeS | 1.555645205e8 | 258 | 41497472 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | first\_order |
| 30.0 | Ipopt | 1.426354291e9 | 479 | 17298528 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | first\_order |
| 30.0 | JSOSolvers (tron) | 4.68779025e9 | 673 | 6617504 | 13 | 1.2079e-14 | true | ok | NaN | 2.5108e-08 | first\_order |
| 30.0 | JSOSolvers (trunk) | 3.709948167e9 | 504 | 4479440 | 12 | 1.3528e-14 | true | ok | NaN | 2.2748e-08 | first\_order |
| 30.0 | LeastSquaresOptim (Dogleg) | 2.08872375e8 | 128 | 3467824 | 8 | 8.1400e-25 | true | ok | NaN | 1.7747e-13 | converged |
| 30.0 | LeastSquaresOptim (LM) | 2.22268333e8 | 237 | 3264576 | 22 | 1.1700e-13 | true | ok | NaN | 7.7314e-08 | converged |
| 30.0 | MadNLP | 2.848124995e8 | 646 | 20090480 | 3 | 1.7400e-18 | true | ok | NaN | 3.0339e-10 | SOLVE\_SUCCEEDED |
| 30.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 30.0 | NonlinearSolve (TrustRegion) | 3.38427542e8 | 76024 | 143998288 | 17 | 6.6929e-29 | true | ok | NaN | 6.2324e-16 | Success |
| 30.0 | Optim (Newton) | 3.33144585e7 | 446 | 95039648 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | converged |
| 30.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 30.0 | SecondOrderOptimization | 1.7686542e7 | 429 | 49439088 | 3 | 1.0951e-21 | true | ok | NaN | 7.1312e-12 | grad\_tol |
| 100.0 | CaNNOLeS | 1.554436045e8 | 258 | 41497472 | 3 | 8.7077e-23 | true | ok | NaN | 6.7524e-12 | first\_order |
| 100.0 | Ipopt | 1.382790833e9 | 479 | 17298528 | 3 | 8.7079e-23 | true | ok | NaN | 6.7523e-12 | first\_order |
| 100.0 | JSOSolvers (tron) | 1.2984121875e10 | 1616 | 6662768 | 14 | 2.0915e-14 | true | ok | NaN | 1.0719e-07 | first\_order |
| 100.0 | JSOSolvers (trunk) | 8.667356584e9 | 1060 | 4506128 | 11 | 1.8185e-13 | true | ok | NaN | 2.9311e-07 | first\_order |
| 100.0 | LeastSquaresOptim (Dogleg) | 5.269774375e8 | 142 | 3525392 | 8 | 2.2951e-22 | true | ok | NaN | 1.0786e-11 | converged |
| 100.0 | LeastSquaresOptim (LM) | 5.362002495e8 | 260 | 3316944 | 21 | 2.0198e-12 | true | ok | NaN | 1.0749e-06 | converged |
| 100.0 | MadNLP | 2.75320604e8 | 646 | 20090480 | 3 | 1.3861e-19 | true | ok | NaN | 2.8584e-10 | SOLVE\_SUCCEEDED |
| 100.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 100.0 | NonlinearSolve (TrustRegion) | 2.9149325e8 | 75976 | 142768544 | 16 | 1.6345e-26 | true | ok | NaN | 7.4088e-14 | Success |
| 100.0 | Optim (Newton) | 3.2254708e7 | 414 | 95039136 | 3 | 8.7076e-23 | true | ok | NaN | 6.7523e-12 | converged |
| 100.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 100.0 | SecondOrderOptimization | 1.4795208e7 | 429 | 49439088 | 3 | 8.7078e-23 | true | ok | NaN | 6.7524e-12 | grad\_tol |
| 300.0 | CaNNOLeS | 1.56809417e8 | 258 | 41497472 | 3 | 9.3572e-24 | true | ok | NaN | 6.6523e-12 | first\_order |
| 300.0 | Ipopt | 1.47412625e9 | 479 | 17298528 | 3 | 9.3581e-24 | true | ok | NaN | 6.6524e-12 | first\_order |
| 300.0 | JSOSolvers (tron) | 2.8247891083e10 | 3425 | 6749600 | 17 | 9.7207e-13 | true | ok | NaN | 2.1148e-06 | first\_order |
| 300.0 | JSOSolvers (trunk) | 2.02970735e10 | 2465 | 4573568 | 12 | 2.2449e-12 | true | ok | NaN | 3.3655e-06 | first\_order |
| 300.0 | LeastSquaresOptim (Dogleg) | 1.117076333e9 | 146 | 3623760 | 8 | 2.1497e-19 | true | ok | NaN | 1.0342e-09 | converged |
| 300.0 | LeastSquaresOptim (LM) | 1.364937083e9 | 288 | 3483360 | 21 | 3.0256e-11 | true | ok | NaN | 1.2512e-05 | converged |
| 300.0 | MadNLP | 2.816025e8 | 646 | 20090480 | 3 | 1.4878e-20 | true | ok | NaN | 2.8103e-10 | SOLVE\_SUCCEEDED |
| 300.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 300.0 | NonlinearSolve (TrustRegion) | 3.19685375e8 | 76000 | 136100640 | 16 | 1.7266e-27 | true | ok | NaN | 7.0352e-14 | Success |
| 300.0 | Optim (Newton) | 3.3163917e7 | 446 | 95039648 | 3 | 9.3571e-24 | true | ok | NaN | 6.6524e-12 | converged |
| 300.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 300.0 | SecondOrderOptimization | 2.3140625e7 | 429 | 50979184 | 3 | 9.3566e-24 | true | ok | NaN | 6.6522e-12 | grad\_tol |
| 1000.0 | CaNNOLeS | 1.52539125e8 | 258 | 41497472 | 3 | 8.3255e-25 | true | ok | NaN | 6.6176e-12 | first\_order |
| 1000.0 | Ipopt | 1.4239625e9 | 479 | 17298528 | 3 | 8.3238e-25 | true | ok | NaN | 6.6173e-12 | first\_order |
| 1000.0 | JSOSolvers (tron) | 3.0142673083e10 | 3600 | 6758000 | 8 | 1.0621e-07 | false | timeout | NaN | 2.5097e-03 | max\_time; cost test passes |
| 1000.0 | JSOSolvers (trunk) | 3.00436025e10 | 3551 | 4625696 | 10 | 1.0748e-08 | false | timeout | NaN | 6.7812e-04 | max\_time; cost test passes |
| 1000.0 | LeastSquaresOptim (Dogleg) | 2.16440275e9 | 162 | 3908688 | 8 | 1.5122e-16 | true | ok | NaN | 6.8224e-08 | converged |
| 1000.0 | LeastSquaresOptim (LM) | 2.6035095e9 | 279 | 3477872 | 20 | 6.0209e-10 | false | wrong_solution | NaN | 1.8641e-04 | converged; claimed convergence and the cost test passes, but the solution error is 1.86e-04, above 1e-04 |
| 1000.0 | MadNLP | 1.8494525e8 | 638 | 20090320 | 2 | 3.1538e-11 | true | ok | NaN | 4.3114e-05 | SOLVE\_SUCCEEDED |
| 1000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1000.0 | NonlinearSolve (TrustRegion) | 2.772895625e8 | 76000 | 144112416 | 16 | 2.0983e-28 | true | ok | NaN | 7.0077e-14 | Success |
| 1000.0 | Optim (Newton) | 2.2208083e7 | 307 | 68625264 | 2 | 2.5858e-12 | true | ok | NaN | 1.1489e-05 | converged |
| 1000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1000.0 | SecondOrderOptimization | 1.2619792e7 | 429 | 50979184 | 2 | 2.5858e-12 | true | ok | NaN | 1.1489e-05 | grad\_tol |
| 3000.0 | CaNNOLeS | 1.55565875e8 | 258 | 41497472 | 3 | 9.2141e-26 | true | ok | NaN | 6.6012e-12 | first\_order |
| 3000.0 | Ipopt | 1.446471292e9 | 479 | 17298528 | 3 | 9.2221e-26 | true | ok | NaN | 6.6019e-12 | first\_order |
| 3000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3000.0 | LeastSquaresOptim (Dogleg) | 4.402618625e9 | 166 | 4154512 | 8 | 4.0231e-13 | true | ok | NaN | 1.1970e-05 | converged |
| 3000.0 | LeastSquaresOptim (LM) | 5.074630916e9 | 284 | 3862240 | 19 | 7.6653e-09 | false | wrong_solution | NaN | 2.0043e-03 | converged; claimed convergence and the cost test passes, but the solution error is 2.00e-03, above 1e-04 |
| 3000.0 | MadNLP | 2.04122208e8 | 638 | 20090320 | 2 | 3.4976e-12 | true | ok | NaN | 4.3075e-05 | SOLVE\_SUCCEEDED |
| 3000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 3000.0 | NonlinearSolve (TrustRegion) | 3.37628187e8 | 76000 | 144358176 | 15 | 9.1081e-27 | true | ok | NaN | 1.6563e-12 | Success |
| 3000.0 | Optim (Newton) | 2.3125625e7 | 307 | 68625264 | 2 | 2.8663e-13 | true | ok | NaN | 1.1479e-05 | converged |
| 3000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 3000.0 | SecondOrderOptimization | 1.3003041e7 | 429 | 50979184 | 2 | 2.8663e-13 | true | ok | NaN | 1.1479e-05 | grad\_tol |
| 10000.0 | CaNNOLeS | 1.173602705e8 | 256 | 41497376 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | first\_order |
| 10000.0 | Ipopt | 1.052585209e9 | 422 | 16771856 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | first\_order |
| 10000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 10000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 10000.0 | LeastSquaresOptim (Dogleg) | 8.202572917e9 | 178 | 4564304 | 8 | 1.5828e-09 | false | wrong_solution | NaN | 2.9657e-03 | converged; claimed convergence and the cost test passes, but the solution error is 2.97e-03, above 1e-04 |
| 10000.0 | LeastSquaresOptim (LM) | 8.81192675e9 | 276 | 4368320 | 18 | 3.7362e-07 | false | wrong_solution | NaN | 4.6664e-02 | converged; claimed convergence and the cost test passes, but the solution error is 4.67e-02, above 1e-04 |
| 10000.0 | MadNLP | 1.99155458e8 | 638 | 20090320 | 2 | 3.1432e-13 | true | ok | NaN | 4.3033e-05 | SOLVE\_SUCCEEDED |
| 10000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 10000.0 | NonlinearSolve (TrustRegion) | 2.693176665e8 | 75976 | 136149408 | 15 | 9.0180e-28 | true | ok | NaN | 1.6501e-12 | Success |
| 10000.0 | Optim (Newton) | 2.2856834e7 | 307 | 68625264 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | converged |
| 10000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 10000.0 | SecondOrderOptimization | 1.47219165e7 | 429 | 50979184 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | grad\_tol |
| 30000.0 | CaNNOLeS | 1.231218125e8 | 256 | 41497376 | 2 | 2.8548e-15 | true | ok | NaN | 1.1445e-05 | first\_order |
| 30000.0 | Ipopt | 9.91664125e8 | 422 | 16771856 | 2 | 2.8548e-15 | true | ok | NaN | 1.1445e-05 | first\_order |
| 30000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 30000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 30000.0 | LeastSquaresOptim (Dogleg) | 7.935956959e9 | 171 | 4819456 | 7 | 7.7972e-07 | false | wrong_solution | NaN | 2.0185e-01 | converged; claimed convergence and the cost test passes, but the solution error is 2.02e-01, above 1e-04 |
| 30000.0 | LeastSquaresOptim (LM) | 4.31165708e8 | 133 | 3263136 | 9 | 1.3042e-05 | false | wrong_solution | NaN | 8.1619e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 30000.0 | MadNLP | 1.91917959e8 | 638 | 20090320 | 2 | 3.4829e-14 | true | ok | NaN | 4.2940e-05 | SOLVE\_SUCCEEDED |
| 30000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 30000.0 | NonlinearSolve (TrustRegion) | 2.848587295e8 | 76000 | 144047056 | 15 | 2.1528e-28 | true | ok | NaN | 2.3173e-12 | Success |
| 30000.0 | Optim (Newton) | 2.26563125e7 | 307 | 68625264 | 2 | 2.8546e-15 | true | ok | NaN | 1.1444e-05 | converged |
| 30000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 30000.0 | SecondOrderOptimization | 1.62125e7 | 429 | 50979184 | 2 | 2.8546e-15 | true | ok | NaN | 1.1444e-05 | grad\_tol |
| 100000.0 | CaNNOLeS | 1.335846665e8 | 256 | 41497376 | 2 | 2.5488e-16 | true | ok | NaN | 1.1365e-05 | first\_order |
| 100000.0 | Ipopt | 1.105392459e9 | 422 | 16771856 | 2 | 2.5488e-16 | true | ok | NaN | 1.1365e-05 | first\_order |
| 100000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 100000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 100000.0 | LeastSquaresOptim (Dogleg) | 1.317200458e9 | 126 | 3550288 | 6 | 1.1771e-06 | false | wrong_solution | NaN | 8.1649e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 100000.0 | LeastSquaresOptim (LM) | 3.82577792e8 | 127 | 3244016 | 9 | 1.1772e-06 | false | wrong_solution | NaN | 8.1649e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 100000.0 | MadNLP | 1.89831333e8 | 638 | 20090320 | 2 | 3.1067e-15 | true | ok | NaN | 4.2636e-05 | SOLVE\_SUCCEEDED |
| 100000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 100000.0 | NonlinearSolve (TrustRegion) | 3.045612915e8 | 76046 | 143998640 | 14 | 1.5956e-26 | true | ok | NaN | 8.0928e-11 | Success |
| 100000.0 | Optim (Newton) | 2.3052083e7 | 307 | 68625264 | 2 | 2.5494e-16 | true | ok | NaN | 1.1366e-05 | converged |
| 100000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 100000.0 | SecondOrderOptimization | 1.2986167e7 | 429 | 50979184 | 2 | 2.5494e-16 | true | ok | NaN | 1.1366e-05 | grad\_tol |
| 300000.0 | CaNNOLeS | 1.25317709e8 | 256 | 41497376 | 2 | 2.7693e-17 | true | ok | NaN | 1.1147e-05 | first\_order |
| 300000.0 | Ipopt | 1.121563834e9 | 422 | 16771856 | 2 | 2.7693e-17 | true | ok | NaN | 1.1147e-05 | first\_order |
| 300000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 300000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 300000.0 | LeastSquaresOptim (Dogleg) | 5.29493375e8 | 118 | 3492816 | 6 | 1.3158e-07 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 300000.0 | LeastSquaresOptim (LM) | 4.43429667e8 | 135 | 3248608 | 10 | 1.3158e-07 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 300000.0 | MadNLP | 1.95552541e8 | 638 | 20090320 | 2 | 3.3688e-16 | true | ok | NaN | 4.1822e-05 | SOLVE\_SUCCEEDED |
| 300000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 300000.0 | NonlinearSolve (TrustRegion) | 3.10208563e8 | 76024 | 144047440 | 14 | 1.6589e-27 | true | ok | NaN | 7.4350e-11 | Success |
| 300000.0 | Optim (Newton) | 2.2227396e7 | 307 | 68625264 | 2 | 2.7801e-17 | true | ok | NaN | 1.1173e-05 | converged |
| 300000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 300000.0 | SecondOrderOptimization | 1.2693084e7 | 429 | 50979184 | 2 | 2.7802e-17 | true | ok | NaN | 1.1173e-05 | grad\_tol |
| 1.0e6 | CaNNOLeS | 1.258788335e8 | 256 | 41497376 | 2 | 2.3132e-18 | true | ok | NaN | 1.0477e-05 | first\_order |
| 1.0e6 | Ipopt | 1.237735375e9 | 422 | 16771856 | 2 | 2.3133e-18 | true | ok | NaN | 1.0478e-05 | first\_order |
| 1.0e6 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e6 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e6 | LeastSquaresOptim (Dogleg) | 5.973786875e8 | 123 | 3536640 | 7 | 1.2091e-08 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e6 | LeastSquaresOptim (LM) | 5.37318938e8 | 141 | 3284400 | 11 | 1.2091e-08 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e6 | MadNLP | 1.96569333e8 | 638 | 20090320 | 2 | 2.7794e-17 | true | ok | NaN | 3.9234e-05 | SOLVE\_SUCCEEDED |
| 1.0e6 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1.0e6 | NonlinearSolve (TrustRegion) | 2.93992833e8 | 76024 | 144047440 | 14 | 1.6976e-28 | true | ok | NaN | 5.8534e-11 | Success |
| 1.0e6 | Optim (Newton) | 2.2664875e7 | 307 | 68625264 | 2 | 2.3210e-18 | true | ok | NaN | 1.0499e-05 | converged |
| 1.0e6 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1.0e6 | SecondOrderOptimization | 1.2828708e7 | 429 | 50979184 | 2 | 2.3230e-18 | true | ok | NaN | 1.0504e-05 | grad\_tol |
| 3.0e6 | CaNNOLeS | 1.24763792e8 | 256 | 41497376 | 2 | 2.1261e-19 | true | ok | NaN | 9.0489e-06 | first\_order |
| 3.0e6 | Ipopt | 1.136278375e9 | 422 | 16771856 | 2 | 2.1241e-19 | true | ok | NaN | 9.0447e-06 | first\_order |
| 3.0e6 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e6 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e6 | LeastSquaresOptim (Dogleg) | 7.366902085e8 | 123 | 3536640 | 7 | 1.4240e-09 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e6 | LeastSquaresOptim (LM) | 7.49239729e8 | 150 | 3289888 | 12 | 1.4240e-09 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e6 | MadNLP | 1.08892875e8 | 630 | 20090160 | 1 | 1.0469e-12 | false | wrong_solution | NaN | 1.6332e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.63e-02, above 1e-04 |
| 3.0e6 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 3.0e6 | NonlinearSolve (TrustRegion) | 4.8124023208e10 | 1334 | 353845984 | 2 | 3.8289e+03 | false | timeout | NaN | 9.8908e-01 | MaxTime |
| 3.0e6 | Optim (Newton) | 1.27288535e7 | 200 | 42211392 | 1 | 1.0214e-12 | false | wrong_solution | NaN | 1.5935e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.59e-02, above 1e-04 |
| 3.0e6 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 3.0e6 | SecondOrderOptimization | 4.0675583e7 | 278 | 56501328 | 2 | 1.4239e-09 | false | wrong_solution | NaN | 8.1650e-01 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 1.0e7 | CaNNOLeS | 8.3511375e7 | 254 | 41497280 | 1 | 9.0793e-14 | false | wrong_solution | NaN | 1.4401e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e7 | Ipopt | 7.98209375e8 | 365 | 16245184 | 1 | 9.1042e-14 | false | wrong_solution | NaN | 1.4437e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e7 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e7 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e7 | LeastSquaresOptim (Dogleg) | 1.078519041e9 | 123 | 3536640 | 7 | 1.5519e-10 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e7 | LeastSquaresOptim (LM) | 9.55929104e8 | 170 | 3304480 | 14 | 1.5519e-10 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e7 | MadNLP | 1.063405625e8 | 630 | 20090160 | 1 | 8.9273e-14 | false | wrong_solution | NaN | 1.4149e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.41e-02, above 1e-04 |
| 1.0e7 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1.0e7 | NonlinearSolve (TrustRegion) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 3.0e6 |
| 1.0e7 | Optim (Newton) | 1.2696e7 | 200 | 42211392 | 1 | 9.2898e-14 | false | wrong_solution | NaN | 1.4727e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.47e-02, above 1e-04 |
| 1.0e7 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1.0e7 | SecondOrderOptimization | 4.0444792e7 | 278 | 56501328 | 2 | 1.5516e-10 | false | wrong_solution | NaN | 8.1650e-01 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e7 | CaNNOLeS | 8.2338209e7 | 254 | 41497280 | 1 | 1.0047e-14 | false | wrong_solution | NaN | 1.1714e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.17e-02, above 1e-04 |
| 3.0e7 | Ipopt | 7.99238229e8 | 365 | 16245184 | 1 | 9.3352e-15 | false | wrong_solution | NaN | 1.0944e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.09e-02, above 1e-04 |
| 3.0e7 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e7 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e7 | LeastSquaresOptim (Dogleg) | 1.314201167e9 | 125 | 3618592 | 7 | 2.7406e-11 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e7 | LeastSquaresOptim (LM) | 1.268255209e9 | 183 | 3395536 | 15 | 2.7405e-11 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e7 | MadNLP | 1.09980875e8 | 630 | 20090160 | 1 | 1.1873e-14 | false | wrong_solution | NaN | 1.4751e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.48e-02, above 1e-04 |
| 3.0e7 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 3.0e7 | NonlinearSolve (TrustRegion) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 3.0e6 |
| 3.0e7 | Optim (Newton) | 1.2691166e7 | 200 | 42211392 | 1 | 5.1495e-15 | false | wrong_solution | NaN | 3.4344e-03 | converged; claimed convergence and the cost test passes, but the solution error is 3.43e-03, above 1e-04 |
| 3.0e7 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 3.0e7 | SecondOrderOptimization | 5.4508125e7 | 278 | 56501328 | 2 | 2.7397e-11 | false | wrong_solution | NaN | 8.1650e-01 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e8 | CaNNOLeS | 8.3820583e7 | 254 | 41497280 | 1 | 6.8207e-16 | false | wrong_solution | NaN | 6.5590e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 6.56e-03, above 1e-04 |
| 1.0e8 | Ipopt | 8.078532705e8 | 365 | 16245184 | 1 | 5.8955e-16 | false | wrong_solution | NaN | 5.2870e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 5.29e-03, above 1e-04 |
| 1.0e8 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e8 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e8 | LeastSquaresOptim (Dogleg) | 1.765015208e9 | 127 | 3667776 | 7 | 7.3287e-12 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e8 | LeastSquaresOptim (LM) | 1.158529209e9 | 181 | 3381168 | 15 | 7.3337e-12 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e8 | MadNLP | 1.06742375e8 | 630 | 20090160 | 1 | 6.3230e-16 | false | wrong_solution | NaN | 6.4770e-03 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 6.48e-03, above 1e-04 |
| 1.0e8 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1.0e8 | NonlinearSolve (TrustRegion) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 3.0e6 |
| 1.0e8 | Optim (Newton) | 1.2744041e7 | 200 | 42211392 | 1 | 1.9118e-15 | false | wrong_solution | NaN | 1.4440e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e8 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1.0e8 | SecondOrderOptimization | 4.0440458e7 | 278 | 56501328 | 2 | 7.3252e-12 | false | wrong_solution | NaN | 8.1650e-01 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |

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
