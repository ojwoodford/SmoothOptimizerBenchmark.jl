# Benchmark Results: Sparse Conditioning Sweep

- **Category**: large_sparse
- **Scaling Metric**: Condition Number κ
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T21:34:27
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
| 10.0 | JuMP | 2.6441208e7 | 2 | 32 | 7.6250791e7 | 5 | 128 |
| 10.0 | NLLSModel (Sparse) | 82125.0 | 1 | 16 | 1.350833e6 | 1 | 64 |
| 10.0 | Standalone (Sparse) | 99250.0 | 1 | 16 | 1.984041e6 | 25 | 7897712 |
| 30.0 | JuMP | 2.6694459e7 | 2 | 32 | 7.5864833e7 | 5 | 128 |
| 30.0 | NLLSModel (Sparse) | 84458.0 | 1 | 16 | 1.368583e6 | 1 | 64 |
| 30.0 | Standalone (Sparse) | 106417.0 | 1 | 16 | 2.01075e6 | 25 | 7897712 |
| 100.0 | JuMP | 3.0071709e7 | 2 | 32 | 8.40625e7 | 5 | 128 |
| 100.0 | NLLSModel (Sparse) | 84417.0 | 1 | 16 | 1.31475e6 | 1 | 64 |
| 100.0 | Standalone (Sparse) | 102292.0 | 1 | 16 | 1.9065e6 | 25 | 7897712 |
| 300.0 | JuMP | 2.9491792e7 | 2 | 32 | 8.2579625e7 | 5 | 128 |
| 300.0 | NLLSModel (Sparse) | 82000.0 | 1 | 16 | 1.310708e6 | 1 | 64 |
| 300.0 | Standalone (Sparse) | 109250.0 | 1 | 16 | 1.947833e6 | 25 | 7897712 |
| 1000.0 | JuMP | 2.5572334e7 | 2 | 32 | 7.7777e7 | 5 | 128 |
| 1000.0 | NLLSModel (Sparse) | 90833.0 | 1 | 16 | 1.316875e6 | 1 | 64 |
| 1000.0 | Standalone (Sparse) | 111125.0 | 1 | 16 | 2.0035e6 | 25 | 7897712 |
| 3000.0 | JuMP | 2.7478875e7 | 2 | 32 | 7.7392334e7 | 5 | 128 |
| 3000.0 | NLLSModel (Sparse) | 84125.0 | 1 | 16 | 1.298167e6 | 1 | 64 |
| 3000.0 | Standalone (Sparse) | 108083.0 | 1 | 16 | 1.922792e6 | 25 | 7897712 |
| 10000.0 | JuMP | 2.8241542e7 | 2 | 32 | 7.8473958e7 | 5 | 128 |
| 10000.0 | NLLSModel (Sparse) | 86916.0 | 1 | 16 | 1.355375e6 | 1 | 64 |
| 10000.0 | Standalone (Sparse) | 160959.0 | 1 | 16 | 2.059291e6 | 25 | 7897712 |
| 30000.0 | JuMP | 2.7951084e7 | 2 | 32 | 7.906625e7 | 5 | 128 |
| 30000.0 | NLLSModel (Sparse) | 86417.0 | 1 | 16 | 1.328458e6 | 1 | 64 |
| 30000.0 | Standalone (Sparse) | 106709.0 | 1 | 16 | 2.120291e6 | 25 | 7897712 |
| 100000.0 | JuMP | 2.6783416e7 | 2 | 32 | 7.6797542e7 | 5 | 128 |
| 100000.0 | NLLSModel (Sparse) | 86417.0 | 1 | 16 | 1.331416e6 | 1 | 64 |
| 100000.0 | Standalone (Sparse) | 108333.0 | 1 | 16 | 1.943875e6 | 25 | 7897712 |
| 300000.0 | JuMP | 2.7276209e7 | 2 | 32 | 7.5601958e7 | 5 | 128 |
| 300000.0 | NLLSModel (Sparse) | 82042.0 | 1 | 16 | 1.316458e6 | 1 | 64 |
| 300000.0 | Standalone (Sparse) | 107167.0 | 1 | 16 | 1.940708e6 | 25 | 7897712 |
| 1.0e6 | JuMP | 2.5987917e7 | 2 | 32 | 7.37835e7 | 5 | 128 |
| 1.0e6 | NLLSModel (Sparse) | 81834.0 | 1 | 16 | 1.309792e6 | 1 | 64 |
| 1.0e6 | Standalone (Sparse) | 102292.0 | 1 | 16 | 1.889542e6 | 25 | 7897712 |
| 3.0e6 | JuMP | 2.6461333e7 | 2 | 32 | 7.3111e7 | 5 | 128 |
| 3.0e6 | NLLSModel (Sparse) | 84916.0 | 1 | 16 | 1.405208e6 | 1 | 64 |
| 3.0e6 | Standalone (Sparse) | 106541.0 | 1 | 16 | 1.894958e6 | 25 | 7897712 |
| 1.0e7 | JuMP | 2.8859625e7 | 2 | 32 | 7.5315834e7 | 5 | 128 |
| 1.0e7 | NLLSModel (Sparse) | 87083.0 | 1 | 16 | 1.333625e6 | 1 | 64 |
| 1.0e7 | Standalone (Sparse) | 109250.0 | 1 | 16 | 1.930833e6 | 25 | 7897712 |
| 3.0e7 | JuMP | 2.7344708e7 | 2 | 32 | 7.7869042e7 | 5 | 128 |
| 3.0e7 | NLLSModel (Sparse) | 82083.0 | 1 | 16 | 1.321875e6 | 1 | 64 |
| 3.0e7 | Standalone (Sparse) | 104500.0 | 1 | 16 | 1.997833e6 | 25 | 7897712 |
| 1.0e8 | JuMP | 2.7235958e7 | 2 | 32 | 7.8115791e7 | 5 | 128 |
| 1.0e8 | NLLSModel (Sparse) | 81917.0 | 1 | 16 | 1.30125e6 | 1 | 64 |
| 1.0e8 | Standalone (Sparse) | 100041.0 | 1 | 16 | 1.877125e6 | 25 | 7897712 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 10.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.016879 |
| 30.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.016860417 |
| 100.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.017249875 |
| 300.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.0170825 |
| 1000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.01827375 |
| 3000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.016728958 |
| 10000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.018215958 |
| 30000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.016877458 |
| 100000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.017187459 |
| 300000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.016737583 |
| 1.0e6 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.016896208 |
| 3.0e6 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.493352084 |
| 1.0e7 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.3098585 |
| 3.0e7 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.248455125 |
| 1.0e8 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.278384416 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 10.0 | CaNNOLeS | 1.434215e8 | 258 | 41497472 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | first\_order |
| 10.0 | Ipopt | 3.14686667e8 | 507 | 17298976 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | first\_order |
| 10.0 | JSOSolvers (tron) | 2.4328985e9 | 435 | 6606080 | 12 | 3.4156e-16 | true | ok | NaN | 1.2673e-09 | first\_order |
| 10.0 | JSOSolvers (trunk) | 1.750888125e9 | 282 | 4468784 | 11 | 2.2400e-15 | true | ok | NaN | 3.4975e-09 | first\_order |
| 10.0 | LeastSquaresOptim (Dogleg) | 9.1221917e7 | 122 | 3456976 | 8 | 4.1853e-26 | true | ok | NaN | 1.4353e-14 | converged |
| 10.0 | LeastSquaresOptim (LM) | 8.9665667e7 | 203 | 3239264 | 20 | 4.8162e-15 | true | ok | NaN | 5.1809e-09 | converged |
| 10.0 | MadNLP | 2.63690709e8 | 646 | 20090480 | 3 | 2.2497e-17 | true | ok | NaN | 3.6137e-10 | SOLVE\_SUCCEEDED |
| 10.0 | NonlinearSolve (LM) | 3.8329815041e10 | 1221 | 204195600 | 3 | 5.1275e+01 | false | timeout | NaN | 5.4203e-01 | MaxTime |
| 10.0 | NonlinearSolve (TrustRegion) | 2.41891375e8 | 76000 | 145619920 | 16 | 9.6934e-28 | true | ok | NaN | 1.9526e-15 | Success |
| 10.0 | Optim (Newton) | 2.9999646e7 | 414 | 95039136 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | converged |
| 10.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 10.0 | SecondOrderOptimization | 5.1482958e7 | 320 | 48904800 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | grad\_tol |
| 30.0 | CaNNOLeS | 1.479124375e8 | 258 | 41497472 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | first\_order |
| 30.0 | Ipopt | 3.2108925e8 | 479 | 17298528 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | first\_order |
| 30.0 | JSOSolvers (tron) | 4.49364475e9 | 673 | 6617504 | 13 | 1.2079e-14 | true | ok | NaN | 2.5108e-08 | first\_order |
| 30.0 | JSOSolvers (trunk) | 3.674196208e9 | 504 | 4479440 | 12 | 1.3528e-14 | true | ok | NaN | 2.2748e-08 | first\_order |
| 30.0 | LeastSquaresOptim (Dogleg) | 1.910852295e8 | 128 | 3467824 | 8 | 8.1400e-25 | true | ok | NaN | 1.7747e-13 | converged |
| 30.0 | LeastSquaresOptim (LM) | 2.03461583e8 | 237 | 3264576 | 22 | 1.1700e-13 | true | ok | NaN | 7.7314e-08 | converged |
| 30.0 | MadNLP | 2.61200792e8 | 646 | 20090480 | 3 | 1.7400e-18 | true | ok | NaN | 3.0339e-10 | SOLVE\_SUCCEEDED |
| 30.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 30.0 | NonlinearSolve (TrustRegion) | 2.01607333e8 | 76000 | 145849296 | 17 | 6.6933e-29 | true | ok | NaN | 6.2378e-16 | Success |
| 30.0 | Optim (Newton) | 2.9343104e7 | 414 | 95039136 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | converged |
| 30.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 30.0 | SecondOrderOptimization | 1.8227541e7 | 320 | 48904800 | 3 | 1.0951e-21 | true | ok | NaN | 7.1312e-12 | grad\_tol |
| 100.0 | CaNNOLeS | 1.49068708e8 | 258 | 41497472 | 3 | 8.7077e-23 | true | ok | NaN | 6.7524e-12 | first\_order |
| 100.0 | Ipopt | 3.2671175e8 | 479 | 17298528 | 3 | 8.7079e-23 | true | ok | NaN | 6.7523e-12 | first\_order |
| 100.0 | JSOSolvers (tron) | 1.2718819417e10 | 1616 | 6662768 | 14 | 2.0915e-14 | true | ok | NaN | 1.0719e-07 | first\_order |
| 100.0 | JSOSolvers (trunk) | 8.530625834e9 | 1060 | 4506128 | 11 | 1.8185e-13 | true | ok | NaN | 2.9311e-07 | first\_order |
| 100.0 | LeastSquaresOptim (Dogleg) | 4.51198334e8 | 142 | 3525392 | 8 | 2.2951e-22 | true | ok | NaN | 1.0786e-11 | converged |
| 100.0 | LeastSquaresOptim (LM) | 4.91814e8 | 260 | 3316944 | 21 | 2.0198e-12 | true | ok | NaN | 1.0749e-06 | converged |
| 100.0 | MadNLP | 2.81855042e8 | 646 | 20090480 | 3 | 1.3861e-19 | true | ok | NaN | 2.8584e-10 | SOLVE\_SUCCEEDED |
| 100.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 100.0 | NonlinearSolve (TrustRegion) | 1.92072666e8 | 75976 | 137263520 | 16 | 1.6352e-26 | true | ok | NaN | 7.4131e-14 | Success |
| 100.0 | Optim (Newton) | 2.9591667e7 | 414 | 95039136 | 3 | 8.7076e-23 | true | ok | NaN | 6.7523e-12 | converged |
| 100.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 100.0 | SecondOrderOptimization | 1.81578335e7 | 320 | 48904800 | 3 | 8.7078e-23 | true | ok | NaN | 6.7524e-12 | grad\_tol |
| 300.0 | CaNNOLeS | 1.403888955e8 | 258 | 41497472 | 3 | 9.3572e-24 | true | ok | NaN | 6.6523e-12 | first\_order |
| 300.0 | Ipopt | 3.003343125e8 | 479 | 17298528 | 3 | 9.3581e-24 | true | ok | NaN | 6.6524e-12 | first\_order |
| 300.0 | JSOSolvers (tron) | 2.7648429041e10 | 3425 | 6749600 | 17 | 9.7207e-13 | true | ok | NaN | 2.1148e-06 | first\_order |
| 300.0 | JSOSolvers (trunk) | 2.0115658833e10 | 2465 | 4573568 | 12 | 2.2449e-12 | true | ok | NaN | 3.3655e-06 | first\_order |
| 300.0 | LeastSquaresOptim (Dogleg) | 9.478986455e8 | 146 | 3623760 | 8 | 2.1497e-19 | true | ok | NaN | 1.0342e-09 | converged |
| 300.0 | LeastSquaresOptim (LM) | 1.114218666e9 | 288 | 3483360 | 21 | 3.0256e-11 | true | ok | NaN | 1.2512e-05 | converged |
| 300.0 | MadNLP | 2.9720275e8 | 646 | 20090480 | 3 | 1.4878e-20 | true | ok | NaN | 2.8103e-10 | SOLVE\_SUCCEEDED |
| 300.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 300.0 | NonlinearSolve (TrustRegion) | 2.02021917e8 | 75976 | 136329632 | 16 | 1.7336e-27 | true | ok | NaN | 7.0465e-14 | Success |
| 300.0 | Optim (Newton) | 3.2923729e7 | 414 | 95039136 | 3 | 9.3571e-24 | true | ok | NaN | 6.6524e-12 | converged |
| 300.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 300.0 | SecondOrderOptimization | 1.8886333e7 | 320 | 48904800 | 3 | 9.3566e-24 | true | ok | NaN | 6.6522e-12 | grad\_tol |
| 1000.0 | CaNNOLeS | 1.393594585e8 | 258 | 41497472 | 3 | 8.3255e-25 | true | ok | NaN | 6.6176e-12 | first\_order |
| 1000.0 | Ipopt | 2.99550104e8 | 479 | 17298528 | 3 | 8.3238e-25 | true | ok | NaN | 6.6173e-12 | first\_order |
| 1000.0 | JSOSolvers (tron) | 3.01233615e10 | 3698 | 6762704 | 8 | 9.1721e-08 | false | timeout | NaN | 2.3295e-03 | max\_time; cost test passes |
| 1000.0 | JSOSolvers (trunk) | 3.00551885e10 | 3571 | 4626656 | 10 | 1.0196e-08 | false | timeout | NaN | 6.7075e-04 | max\_time; cost test passes |
| 1000.0 | LeastSquaresOptim (Dogleg) | 1.990080125e9 | 162 | 3908688 | 8 | 1.5122e-16 | true | ok | NaN | 6.8224e-08 | converged |
| 1000.0 | LeastSquaresOptim (LM) | 2.39862925e9 | 279 | 3477872 | 20 | 6.0209e-10 | false | wrong_solution | NaN | 1.8641e-04 | converged; claimed convergence and the cost test passes, but the solution error is 1.86e-04, above 1e-04 |
| 1000.0 | MadNLP | 1.82778937e8 | 638 | 20090320 | 2 | 3.1538e-11 | true | ok | NaN | 4.3114e-05 | SOLVE\_SUCCEEDED |
| 1000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1000.0 | NonlinearSolve (TrustRegion) | 2.06638208e8 | 75976 | 136100256 | 16 | 2.0699e-28 | true | ok | NaN | 6.9332e-14 | Success |
| 1000.0 | Optim (Newton) | 2.042075e7 | 307 | 68625264 | 2 | 2.5858e-12 | true | ok | NaN | 1.1489e-05 | converged |
| 1000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1000.0 | SecondOrderOptimization | 1.578475e7 | 320 | 48904800 | 2 | 2.5858e-12 | true | ok | NaN | 1.1489e-05 | grad\_tol |
| 3000.0 | CaNNOLeS | 1.47433e8 | 258 | 41497472 | 3 | 9.2141e-26 | true | ok | NaN | 6.6012e-12 | first\_order |
| 3000.0 | Ipopt | 3.20877792e8 | 479 | 17298528 | 3 | 9.2221e-26 | true | ok | NaN | 6.6019e-12 | first\_order |
| 3000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3000.0 | LeastSquaresOptim (Dogleg) | 3.62664325e9 | 166 | 4154512 | 8 | 4.0231e-13 | true | ok | NaN | 1.1970e-05 | converged |
| 3000.0 | LeastSquaresOptim (LM) | 4.676749875e9 | 284 | 3862240 | 19 | 7.6653e-09 | false | wrong_solution | NaN | 2.0043e-03 | converged; claimed convergence and the cost test passes, but the solution error is 2.00e-03, above 1e-04 |
| 3000.0 | MadNLP | 1.81002458e8 | 638 | 20090320 | 2 | 3.4976e-12 | true | ok | NaN | 4.3075e-05 | SOLVE\_SUCCEEDED |
| 3000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 3000.0 | NonlinearSolve (TrustRegion) | 2.03031375e8 | 76000 | 143047456 | 15 | 9.1028e-27 | true | ok | NaN | 1.6561e-12 | Success |
| 3000.0 | Optim (Newton) | 2.0375625e7 | 331 | 68625648 | 2 | 2.8663e-13 | true | ok | NaN | 1.1479e-05 | converged |
| 3000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 3000.0 | SecondOrderOptimization | 1.528625e7 | 320 | 48904800 | 2 | 2.8663e-13 | true | ok | NaN | 1.1479e-05 | grad\_tol |
| 10000.0 | CaNNOLeS | 1.17826875e8 | 256 | 41497376 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | first\_order |
| 10000.0 | Ipopt | 2.50096688e8 | 422 | 16771856 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | first\_order |
| 10000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 10000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 10000.0 | LeastSquaresOptim (Dogleg) | 7.051019125e9 | 178 | 4564304 | 8 | 1.5828e-09 | false | wrong_solution | NaN | 2.9657e-03 | converged; claimed convergence and the cost test passes, but the solution error is 2.97e-03, above 1e-04 |
| 10000.0 | LeastSquaresOptim (LM) | 7.468738292e9 | 276 | 4368320 | 18 | 3.7362e-07 | false | wrong_solution | NaN | 4.6664e-02 | converged; claimed convergence and the cost test passes, but the solution error is 4.67e-02, above 1e-04 |
| 10000.0 | MadNLP | 1.82517375e8 | 638 | 20090320 | 2 | 3.1432e-13 | true | ok | NaN | 4.3033e-05 | SOLVE\_SUCCEEDED |
| 10000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 10000.0 | NonlinearSolve (TrustRegion) | 2.303896875e8 | 75976 | 136100256 | 15 | 9.0353e-28 | true | ok | NaN | 1.6467e-12 | Success |
| 10000.0 | Optim (Newton) | 2.02331875e7 | 307 | 68625264 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | converged |
| 10000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 10000.0 | SecondOrderOptimization | 1.53926455e7 | 320 | 48904800 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | grad\_tol |
| 30000.0 | CaNNOLeS | 1.15785375e8 | 256 | 41497376 | 2 | 2.8548e-15 | true | ok | NaN | 1.1445e-05 | first\_order |
| 30000.0 | Ipopt | 2.469343545e8 | 422 | 16771856 | 2 | 2.8548e-15 | true | ok | NaN | 1.1445e-05 | first\_order |
| 30000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 30000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 30000.0 | LeastSquaresOptim (Dogleg) | 6.902146334e9 | 171 | 4819456 | 7 | 7.7972e-07 | false | wrong_solution | NaN | 2.0185e-01 | converged; claimed convergence and the cost test passes, but the solution error is 2.02e-01, above 1e-04 |
| 30000.0 | LeastSquaresOptim (LM) | 3.91392875e8 | 133 | 3263136 | 9 | 1.3042e-05 | false | wrong_solution | NaN | 8.1619e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 30000.0 | MadNLP | 1.82748875e8 | 638 | 20090320 | 2 | 3.4829e-14 | true | ok | NaN | 4.2940e-05 | SOLVE\_SUCCEEDED |
| 30000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 30000.0 | NonlinearSolve (TrustRegion) | 1.85624458e8 | 76034 | 145997296 | 15 | 2.1352e-28 | true | ok | NaN | 2.3166e-12 | Success |
| 30000.0 | Optim (Newton) | 2.01649585e7 | 307 | 68625264 | 2 | 2.8546e-15 | true | ok | NaN | 1.1444e-05 | converged |
| 30000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 30000.0 | SecondOrderOptimization | 1.5336854e7 | 320 | 48904800 | 2 | 2.8546e-15 | true | ok | NaN | 1.1444e-05 | grad\_tol |
| 100000.0 | CaNNOLeS | 1.15834625e8 | 256 | 41497376 | 2 | 2.5488e-16 | true | ok | NaN | 1.1365e-05 | first\_order |
| 100000.0 | Ipopt | 2.455929375e8 | 422 | 16771856 | 2 | 2.5488e-16 | true | ok | NaN | 1.1365e-05 | first\_order |
| 100000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 100000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 100000.0 | LeastSquaresOptim (Dogleg) | 9.384504165e8 | 126 | 3550288 | 6 | 1.1771e-06 | false | wrong_solution | NaN | 8.1649e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 100000.0 | LeastSquaresOptim (LM) | 3.44278125e8 | 127 | 3244016 | 9 | 1.1772e-06 | false | wrong_solution | NaN | 8.1649e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 100000.0 | MadNLP | 1.784375e8 | 638 | 20090320 | 2 | 3.1067e-15 | true | ok | NaN | 4.2636e-05 | SOLVE\_SUCCEEDED |
| 100000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 100000.0 | NonlinearSolve (TrustRegion) | 2.248330625e8 | 76000 | 143997904 | 14 | 1.5983e-26 | true | ok | NaN | 8.0990e-11 | Success |
| 100000.0 | Optim (Newton) | 2.0129479e7 | 307 | 68625264 | 2 | 2.5494e-16 | true | ok | NaN | 1.1366e-05 | converged |
| 100000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 100000.0 | SecondOrderOptimization | 1.528975e7 | 320 | 48904800 | 2 | 2.5494e-16 | true | ok | NaN | 1.1366e-05 | grad\_tol |
| 300000.0 | CaNNOLeS | 1.19508958e8 | 256 | 41497376 | 2 | 2.7693e-17 | true | ok | NaN | 1.1147e-05 | first\_order |
| 300000.0 | Ipopt | 2.509811665e8 | 422 | 16771856 | 2 | 2.7693e-17 | true | ok | NaN | 1.1147e-05 | first\_order |
| 300000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 300000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 300000.0 | LeastSquaresOptim (Dogleg) | 3.50217291e8 | 118 | 3492816 | 6 | 1.3158e-07 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 300000.0 | LeastSquaresOptim (LM) | 3.98479375e8 | 135 | 3248608 | 10 | 1.3158e-07 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 300000.0 | MadNLP | 1.84158291e8 | 638 | 20090320 | 2 | 3.3688e-16 | true | ok | NaN | 4.1822e-05 | SOLVE\_SUCCEEDED |
| 300000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 300000.0 | NonlinearSolve (TrustRegion) | 2.03445625e8 | 76024 | 148471120 | 14 | 1.6553e-27 | true | ok | NaN | 7.4153e-11 | Success |
| 300000.0 | Optim (Newton) | 2.01842295e7 | 307 | 68625264 | 2 | 2.7801e-17 | true | ok | NaN | 1.1173e-05 | converged |
| 300000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 300000.0 | SecondOrderOptimization | 1.5374958e7 | 320 | 48904800 | 2 | 2.7800e-17 | true | ok | NaN | 1.1172e-05 | grad\_tol |
| 1.0e6 | CaNNOLeS | 1.19516917e8 | 256 | 41497376 | 2 | 2.3132e-18 | true | ok | NaN | 1.0477e-05 | first\_order |
| 1.0e6 | Ipopt | 2.52704667e8 | 422 | 16771856 | 2 | 2.3133e-18 | true | ok | NaN | 1.0478e-05 | first\_order |
| 1.0e6 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e6 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e6 | LeastSquaresOptim (Dogleg) | 4.07395292e8 | 123 | 3536640 | 7 | 1.2091e-08 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e6 | LeastSquaresOptim (LM) | 4.67056041e8 | 141 | 3284400 | 11 | 1.2091e-08 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e6 | MadNLP | 1.80922125e8 | 638 | 20090320 | 2 | 2.7794e-17 | true | ok | NaN | 3.9234e-05 | SOLVE\_SUCCEEDED |
| 1.0e6 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1.0e6 | NonlinearSolve (TrustRegion) | 2.03334875e8 | 76024 | 147995984 | 14 | 1.6785e-28 | true | ok | NaN | 5.8222e-11 | Success |
| 1.0e6 | Optim (Newton) | 2.01577505e7 | 331 | 68625648 | 2 | 2.3210e-18 | true | ok | NaN | 1.0499e-05 | converged |
| 1.0e6 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1.0e6 | SecondOrderOptimization | 1.5328625e7 | 320 | 48904800 | 2 | 2.3202e-18 | true | ok | NaN | 1.0497e-05 | grad\_tol |
| 3.0e6 | CaNNOLeS | 1.18926834e8 | 256 | 41497376 | 2 | 2.1261e-19 | true | ok | NaN | 9.0489e-06 | first\_order |
| 3.0e6 | Ipopt | 2.52368687e8 | 422 | 16771856 | 2 | 2.1241e-19 | true | ok | NaN | 9.0447e-06 | first\_order |
| 3.0e6 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e6 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e6 | LeastSquaresOptim (Dogleg) | 5.41974896e8 | 123 | 3536640 | 7 | 1.4240e-09 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e6 | LeastSquaresOptim (LM) | 6.388242295e8 | 150 | 3289888 | 12 | 1.4240e-09 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e6 | MadNLP | 1.05160854e8 | 630 | 20090160 | 1 | 1.0469e-12 | false | wrong_solution | NaN | 1.6332e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.63e-02, above 1e-04 |
| 3.0e6 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 3.0e6 | NonlinearSolve (TrustRegion) | 4.7207843e10 | 1340 | 359285568 | 2 | 3.8289e+03 | false | timeout | NaN | 9.8908e-01 | MaxTime |
| 3.0e6 | Optim (Newton) | 1.12179375e7 | 200 | 43128896 | 1 | 1.0214e-12 | false | wrong_solution | NaN | 1.5935e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.59e-02, above 1e-04 |
| 3.0e6 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 3.0e6 | SecondOrderOptimization | 2.6145125e7 | 248 | 47081504 | 1 | 1.0364e-12 | false | wrong_solution | NaN | 1.6170e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.62e-02, above 1e-04 |
| 1.0e7 | CaNNOLeS | 8.2262958e7 | 254 | 41497280 | 1 | 9.0793e-14 | false | wrong_solution | NaN | 1.4401e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e7 | Ipopt | 1.72722958e8 | 365 | 16245184 | 1 | 9.1042e-14 | false | wrong_solution | NaN | 1.4437e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e7 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e7 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e7 | LeastSquaresOptim (Dogleg) | 7.45964604e8 | 123 | 3536640 | 7 | 1.5519e-10 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e7 | LeastSquaresOptim (LM) | 9.045635625e8 | 170 | 3304480 | 14 | 1.5519e-10 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e7 | MadNLP | 1.08991167e8 | 630 | 20090160 | 1 | 8.9273e-14 | false | wrong_solution | NaN | 1.4149e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.41e-02, above 1e-04 |
| 1.0e7 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1.0e7 | NonlinearSolve (TrustRegion) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 3.0e6 |
| 1.0e7 | Optim (Newton) | 1.11692915e7 | 200 | 42211392 | 1 | 9.2898e-14 | false | wrong_solution | NaN | 1.4727e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.47e-02, above 1e-04 |
| 1.0e7 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1.0e7 | SecondOrderOptimization | 2.58625e7 | 248 | 47081504 | 1 | 9.1040e-14 | false | wrong_solution | NaN | 1.4437e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 3.0e7 | CaNNOLeS | 8.3767417e7 | 254 | 41497280 | 1 | 1.0047e-14 | false | wrong_solution | NaN | 1.1714e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.17e-02, above 1e-04 |
| 3.0e7 | Ipopt | 1.74310625e8 | 365 | 16245184 | 1 | 9.3352e-15 | false | wrong_solution | NaN | 1.0944e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.09e-02, above 1e-04 |
| 3.0e7 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e7 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e7 | LeastSquaresOptim (Dogleg) | 9.743183125e8 | 125 | 3618592 | 7 | 2.7406e-11 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e7 | LeastSquaresOptim (LM) | 1.126547084e9 | 183 | 3395536 | 15 | 2.7405e-11 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e7 | MadNLP | 1.05743208e8 | 630 | 20090160 | 1 | 1.1873e-14 | false | wrong_solution | NaN | 1.4751e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.48e-02, above 1e-04 |
| 3.0e7 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 3.0e7 | NonlinearSolve (TrustRegion) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 3.0e6 |
| 3.0e7 | Optim (Newton) | 1.12034375e7 | 216 | 42670400 | 1 | 5.1495e-15 | false | wrong_solution | NaN | 3.4344e-03 | converged; claimed convergence and the cost test passes, but the solution error is 3.43e-03, above 1e-04 |
| 3.0e7 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 3.0e7 | SecondOrderOptimization | 2.6000458e7 | 248 | 47081504 | 1 | 9.3351e-15 | false | wrong_solution | NaN | 1.0944e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.09e-02, above 1e-04 |
| 1.0e8 | CaNNOLeS | 8.28503955e7 | 254 | 41497280 | 1 | 6.8207e-16 | false | wrong_solution | NaN | 6.5590e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 6.56e-03, above 1e-04 |
| 1.0e8 | Ipopt | 1.72802083e8 | 365 | 16245184 | 1 | 5.8955e-16 | false | wrong_solution | NaN | 5.2870e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 5.29e-03, above 1e-04 |
| 1.0e8 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e8 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e8 | LeastSquaresOptim (Dogleg) | 1.151767666e9 | 127 | 3667776 | 7 | 7.3287e-12 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e8 | LeastSquaresOptim (LM) | 1.06157925e9 | 181 | 3381168 | 15 | 7.3337e-12 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e8 | MadNLP | 1.04448875e8 | 630 | 20090160 | 1 | 6.3230e-16 | false | wrong_solution | NaN | 6.4770e-03 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 6.48e-03, above 1e-04 |
| 1.0e8 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1.0e8 | NonlinearSolve (TrustRegion) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 3.0e6 |
| 1.0e8 | Optim (Newton) | 1.1208167e7 | 200 | 42211392 | 1 | 1.9118e-15 | false | wrong_solution | NaN | 1.4440e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e8 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1.0e8 | SecondOrderOptimization | 2.629075e7 | 248 | 47081504 | 1 | 5.8967e-16 | false | wrong_solution | NaN | 5.2870e-03 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 5.29e-03, above 1e-04 |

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
