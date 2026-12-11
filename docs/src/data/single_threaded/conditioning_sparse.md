# Benchmark Results: Sparse Conditioning Sweep

- **Category**: large_sparse
- **Scaling Metric**: Condition Number κ
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-08T10:26:07
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=1, Julia threads=1, BLAS threads=1
- **Git Commit**: 1dd96bb-dirty
- **Dependency Commits**: BlockLinearSystems f6d1d13, DampedLinearSolve cb402d9, NLLSModel 744a105, OptimizationVariableInterface c2585f4, SecondOrderOptimization 85822ef

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 10.0 | JuMP | 19166.0 | 2 | 32 | 4.4159667e7 | 5 | 128 |
| 10.0 | NLLSModel (Sparse) | 81791.0 | 1 | 16 | 1.291958e6 | 1 | 64 |
| 10.0 | Standalone (Sparse) | 101291.0 | 1 | 16 | 1.844792e6 | 25 | 7897712 |
| 30.0 | JuMP | 19500.0 | 2 | 32 | 4.4109292e7 | 5 | 128 |
| 30.0 | NLLSModel (Sparse) | 81750.0 | 1 | 16 | 1.297916e6 | 1 | 64 |
| 30.0 | Standalone (Sparse) | 100459.0 | 1 | 16 | 1.873375e6 | 25 | 7897712 |
| 100.0 | JuMP | 19166.0 | 2 | 32 | 4.3907084e7 | 5 | 128 |
| 100.0 | NLLSModel (Sparse) | 81833.0 | 1 | 16 | 1.288e6 | 1 | 64 |
| 100.0 | Standalone (Sparse) | 101542.0 | 1 | 16 | 1.853083e6 | 25 | 7897712 |
| 300.0 | JuMP | 19333.0 | 2 | 32 | 4.3345375e7 | 5 | 128 |
| 300.0 | NLLSModel (Sparse) | 81917.0 | 1 | 16 | 1.3155e6 | 1 | 64 |
| 300.0 | Standalone (Sparse) | 99750.0 | 1 | 16 | 1.892625e6 | 25 | 7897712 |
| 1000.0 | JuMP | 19125.0 | 2 | 32 | 4.1441834e7 | 5 | 128 |
| 1000.0 | NLLSModel (Sparse) | 81750.0 | 1 | 16 | 1.282125e6 | 1 | 64 |
| 1000.0 | Standalone (Sparse) | 99542.0 | 1 | 16 | 1.864041e6 | 25 | 7897712 |
| 3000.0 | JuMP | 19167.0 | 2 | 32 | 4.1541667e7 | 5 | 128 |
| 3000.0 | NLLSModel (Sparse) | 81791.0 | 1 | 16 | 1.284709e6 | 1 | 64 |
| 3000.0 | Standalone (Sparse) | 103625.0 | 1 | 16 | 1.858333e6 | 25 | 7897712 |
| 10000.0 | JuMP | 19250.0 | 2 | 32 | 4.1590375e7 | 5 | 128 |
| 10000.0 | NLLSModel (Sparse) | 81750.0 | 1 | 16 | 1.290042e6 | 1 | 64 |
| 10000.0 | Standalone (Sparse) | 99875.0 | 1 | 16 | 1.837041e6 | 25 | 7897712 |
| 30000.0 | JuMP | 20959.0 | 2 | 32 | 4.3165583e7 | 5 | 128 |
| 30000.0 | NLLSModel (Sparse) | 81834.0 | 1 | 16 | 1.2825e6 | 1 | 64 |
| 30000.0 | Standalone (Sparse) | 99000.0 | 1 | 16 | 1.866417e6 | 25 | 7897712 |
| 100000.0 | JuMP | 19250.0 | 2 | 32 | 4.5503334e7 | 5 | 128 |
| 100000.0 | NLLSModel (Sparse) | 81750.0 | 1 | 16 | 1.293084e6 | 1 | 64 |
| 100000.0 | Standalone (Sparse) | 101917.0 | 1 | 16 | 1.848958e6 | 25 | 7897712 |
| 300000.0 | JuMP | 19250.0 | 2 | 32 | 4.1708333e7 | 5 | 128 |
| 300000.0 | NLLSModel (Sparse) | 81958.0 | 1 | 16 | 1.282e6 | 1 | 64 |
| 300000.0 | Standalone (Sparse) | 102041.0 | 1 | 16 | 1.848042e6 | 25 | 7897712 |
| 1.0e6 | JuMP | 19208.0 | 2 | 32 | 4.2031042e7 | 5 | 128 |
| 1.0e6 | NLLSModel (Sparse) | 81792.0 | 1 | 16 | 1.286416e6 | 1 | 64 |
| 1.0e6 | Standalone (Sparse) | 104250.0 | 1 | 16 | 1.877042e6 | 25 | 7897712 |
| 3.0e6 | JuMP | 19166.0 | 2 | 32 | 4.1886375e7 | 5 | 128 |
| 3.0e6 | NLLSModel (Sparse) | 81792.0 | 1 | 16 | 1.286208e6 | 1 | 64 |
| 3.0e6 | Standalone (Sparse) | 102250.0 | 1 | 16 | 1.861292e6 | 25 | 7897712 |
| 1.0e7 | JuMP | 19208.0 | 2 | 32 | 4.1961333e7 | 5 | 128 |
| 1.0e7 | NLLSModel (Sparse) | 81791.0 | 1 | 16 | 1.282708e6 | 1 | 64 |
| 1.0e7 | Standalone (Sparse) | 101250.0 | 1 | 16 | 1.867541e6 | 25 | 7897712 |
| 3.0e7 | JuMP | 19167.0 | 2 | 32 | 4.2343e7 | 5 | 128 |
| 3.0e7 | NLLSModel (Sparse) | 81833.0 | 1 | 16 | 1.331209e6 | 1 | 64 |
| 3.0e7 | Standalone (Sparse) | 103375.0 | 1 | 16 | 1.848375e6 | 25 | 7897712 |
| 1.0e8 | JuMP | 19083.0 | 2 | 32 | 4.4084417e7 | 5 | 128 |
| 1.0e8 | NLLSModel (Sparse) | 81875.0 | 1 | 16 | 1.525459e6 | 1 | 64 |
| 1.0e8 | Standalone (Sparse) | 101291.0 | 1 | 16 | 1.891917e6 | 25 | 7897712 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 10.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.017828458 |
| 30.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.017832792 |
| 100.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.018748041 |
| 300.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.017922167 |
| 1000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.016930083 |
| 3000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.017385167 |
| 10000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.017206375 |
| 30000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.016790958 |
| 100000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.017735875 |
| 300000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.018343792 |
| 1.0e6 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.016905584 |
| 3.0e6 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.922941875 |
| 1.0e7 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.236537708 |
| 3.0e7 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.246144709 |
| 1.0e8 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.247397375 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 10.0 | CaNNOLeS | 1.36976771e8 | 262 | 41497664 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | first\_order |
| 10.0 | Ipopt | 2.994085e8 | 479 | 17298528 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | first\_order |
| 10.0 | JSOSolvers (tron) | 2.392240417e9 | 435 | 6606080 | 12 | 3.4156e-16 | true | ok | NaN | 1.2673e-09 | first\_order |
| 10.0 | JSOSolvers (trunk) | 1.720168166e9 | 282 | 4468784 | 11 | 2.2400e-15 | true | ok | NaN | 3.4975e-09 | first\_order |
| 10.0 | LeastSquaresOptim (Dogleg) | 8.9907167e7 | 122 | 3456976 | 8 | 4.1853e-26 | true | ok | NaN | 1.4353e-14 | converged |
| 10.0 | LeastSquaresOptim (LM) | 9.0971354e7 | 203 | 3239264 | 20 | 4.8162e-15 | true | ok | NaN | 5.1809e-09 | converged |
| 10.0 | MadNLP | 2.646256875e8 | 646 | 20090480 | 3 | 2.2497e-17 | true | ok | NaN | 3.6137e-10 | SOLVE\_SUCCEEDED |
| 10.0 | NonlinearSolve (LM) | 3.780859e10 | 1222 | 191711024 | 3 | 5.1275e+01 | false | timeout | NaN | 5.4203e-01 | MaxTime |
| 10.0 | NonlinearSolve (TrustRegion) | 1.92112375e8 | 76002 | 151665680 | 16 | 9.6934e-28 | true | ok | NaN | 1.9526e-15 | Success |
| 10.0 | Optim (Newton) | 2.9680208e7 | 414 | 95039136 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | converged |
| 10.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 10.0 | SecondOrderOptimization | 1.8578041e7 | 304 | 49378448 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | grad\_tol |
| 30.0 | CaNNOLeS | 1.40941166e8 | 258 | 41497472 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | first\_order |
| 30.0 | Ipopt | 3.08919875e8 | 479 | 17298528 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | first\_order |
| 30.0 | JSOSolvers (tron) | 4.478595917e9 | 673 | 6617504 | 13 | 1.2079e-14 | true | ok | NaN | 2.5108e-08 | first\_order |
| 30.0 | JSOSolvers (trunk) | 3.635362625e9 | 504 | 4479440 | 12 | 1.3528e-14 | true | ok | NaN | 2.2748e-08 | first\_order |
| 30.0 | LeastSquaresOptim (Dogleg) | 1.92057625e8 | 128 | 3467824 | 8 | 8.1400e-25 | true | ok | NaN | 1.7747e-13 | converged |
| 30.0 | LeastSquaresOptim (LM) | 2.03873583e8 | 237 | 3264576 | 22 | 1.1700e-13 | true | ok | NaN | 7.7314e-08 | converged |
| 30.0 | MadNLP | 2.58611562e8 | 646 | 20090480 | 3 | 1.7400e-18 | true | ok | NaN | 3.0339e-10 | SOLVE\_SUCCEEDED |
| 30.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 30.0 | NonlinearSolve (TrustRegion) | 2.004775e8 | 76016 | 143998192 | 17 | 6.6933e-29 | true | ok | NaN | 6.2378e-16 | Success |
| 30.0 | Optim (Newton) | 2.95467705e7 | 442 | 95039584 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | converged |
| 30.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 30.0 | SecondOrderOptimization | 1.84826875e7 | 304 | 49378448 | 3 | 1.0951e-21 | true | ok | NaN | 7.1312e-12 | grad\_tol |
| 100.0 | CaNNOLeS | 1.355722915e8 | 258 | 41497472 | 3 | 8.7077e-23 | true | ok | NaN | 6.7524e-12 | first\_order |
| 100.0 | Ipopt | 2.938827705e8 | 479 | 17298528 | 3 | 8.7079e-23 | true | ok | NaN | 6.7523e-12 | first\_order |
| 100.0 | JSOSolvers (tron) | 1.1989943333e10 | 1616 | 6662768 | 14 | 2.0915e-14 | true | ok | NaN | 1.0719e-07 | first\_order |
| 100.0 | JSOSolvers (trunk) | 7.967389166e9 | 1060 | 4506128 | 11 | 1.8185e-13 | true | ok | NaN | 2.9311e-07 | first\_order |
| 100.0 | LeastSquaresOptim (Dogleg) | 4.51297375e8 | 142 | 3525392 | 8 | 2.2951e-22 | true | ok | NaN | 1.0786e-11 | converged |
| 100.0 | LeastSquaresOptim (LM) | 4.971034995e8 | 260 | 3316944 | 21 | 2.0198e-12 | true | ok | NaN | 1.0749e-06 | converged |
| 100.0 | MadNLP | 2.57677875e8 | 646 | 20090480 | 3 | 1.3861e-19 | true | ok | NaN | 2.8584e-10 | SOLVE\_SUCCEEDED |
| 100.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 100.0 | NonlinearSolve (TrustRegion) | 1.93894584e8 | 76002 | 143768416 | 16 | 1.6352e-26 | true | ok | NaN | 7.4131e-14 | Success |
| 100.0 | Optim (Newton) | 2.9305875e7 | 414 | 95039136 | 3 | 8.7076e-23 | true | ok | NaN | 6.7523e-12 | converged |
| 100.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 100.0 | SecondOrderOptimization | 1.82146875e7 | 304 | 49378448 | 3 | 8.7078e-23 | true | ok | NaN | 6.7524e-12 | grad\_tol |
| 300.0 | CaNNOLeS | 1.372720625e8 | 258 | 41497472 | 3 | 9.3572e-24 | true | ok | NaN | 6.6523e-12 | first\_order |
| 300.0 | Ipopt | 2.99213229e8 | 479 | 17298528 | 3 | 9.3581e-24 | true | ok | NaN | 6.6524e-12 | first\_order |
| 300.0 | JSOSolvers (tron) | 2.7310465959e10 | 3425 | 6749600 | 17 | 9.7207e-13 | true | ok | NaN | 2.1148e-06 | first\_order |
| 300.0 | JSOSolvers (trunk) | 1.9852438625e10 | 2465 | 4573568 | 12 | 2.2449e-12 | true | ok | NaN | 3.3655e-06 | first\_order |
| 300.0 | LeastSquaresOptim (Dogleg) | 9.461131875e8 | 146 | 3623760 | 8 | 2.1497e-19 | true | ok | NaN | 1.0342e-09 | converged |
| 300.0 | LeastSquaresOptim (LM) | 1.119563167e9 | 288 | 3483360 | 21 | 3.0256e-11 | true | ok | NaN | 1.2512e-05 | converged |
| 300.0 | MadNLP | 2.56222167e8 | 646 | 20090480 | 3 | 1.4878e-20 | true | ok | NaN | 2.8103e-10 | SOLVE\_SUCCEEDED |
| 300.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 300.0 | NonlinearSolve (TrustRegion) | 1.93314562e8 | 76002 | 146668384 | 16 | 1.7336e-27 | true | ok | NaN | 7.0465e-14 | Success |
| 300.0 | Optim (Newton) | 2.9229021e7 | 414 | 95039136 | 3 | 9.3571e-24 | true | ok | NaN | 6.6524e-12 | converged |
| 300.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 300.0 | SecondOrderOptimization | 1.8387021e7 | 304 | 49378448 | 3 | 9.3566e-24 | true | ok | NaN | 6.6522e-12 | grad\_tol |
| 1000.0 | CaNNOLeS | 1.38447771e8 | 258 | 41497472 | 3 | 8.3255e-25 | true | ok | NaN | 6.6176e-12 | first\_order |
| 1000.0 | Ipopt | 3.006773955e8 | 479 | 17298528 | 3 | 8.3238e-25 | true | ok | NaN | 6.6173e-12 | first\_order |
| 1000.0 | JSOSolvers (tron) | 3.0122360375e10 | 3728 | 6764144 | 8 | 8.6571e-08 | false | timeout | NaN | 2.2619e-03 | max\_time; cost test passes |
| 1000.0 | JSOSolvers (trunk) | 3.0046778167e10 | 3655 | 4630688 | 10 | 8.6601e-09 | false | timeout | NaN | 6.4833e-04 | max\_time; cost test passes |
| 1000.0 | LeastSquaresOptim (Dogleg) | 1.942083667e9 | 162 | 3908688 | 8 | 1.5122e-16 | true | ok | NaN | 6.8224e-08 | converged |
| 1000.0 | LeastSquaresOptim (LM) | 2.410209041e9 | 279 | 3477872 | 20 | 6.0209e-10 | false | wrong_solution | NaN | 1.8641e-04 | converged; claimed convergence and the cost test passes, but the solution error is 1.86e-04, above 1e-04 |
| 1000.0 | MadNLP | 1.788513125e8 | 638 | 20090320 | 2 | 3.1538e-11 | true | ok | NaN | 4.3114e-05 | SOLVE\_SUCCEEDED |
| 1000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1000.0 | NonlinearSolve (TrustRegion) | 1.970397085e8 | 76002 | 142359392 | 16 | 2.0699e-28 | true | ok | NaN | 6.9332e-14 | Success |
| 1000.0 | Optim (Newton) | 2.01313125e7 | 307 | 69329776 | 2 | 2.5858e-12 | true | ok | NaN | 1.1489e-05 | converged |
| 1000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1000.0 | SecondOrderOptimization | 1.5243583e7 | 304 | 49378448 | 2 | 2.5858e-12 | true | ok | NaN | 1.1489e-05 | grad\_tol |
| 3000.0 | CaNNOLeS | 1.4293325e8 | 258 | 41497472 | 3 | 9.2141e-26 | true | ok | NaN | 6.6012e-12 | first\_order |
| 3000.0 | Ipopt | 3.04526375e8 | 479 | 17298528 | 3 | 9.2221e-26 | true | ok | NaN | 6.6019e-12 | first\_order |
| 3000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3000.0 | LeastSquaresOptim (Dogleg) | 3.635085875e9 | 166 | 4154512 | 8 | 4.0231e-13 | true | ok | NaN | 1.1970e-05 | converged |
| 3000.0 | LeastSquaresOptim (LM) | 4.685806833e9 | 284 | 3862240 | 19 | 7.6653e-09 | false | wrong_solution | NaN | 2.0043e-03 | converged; claimed convergence and the cost test passes, but the solution error is 2.00e-03, above 1e-04 |
| 3000.0 | MadNLP | 1.778417705e8 | 638 | 20090320 | 2 | 3.4976e-12 | true | ok | NaN | 4.3075e-05 | SOLVE\_SUCCEEDED |
| 3000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 3000.0 | NonlinearSolve (TrustRegion) | 1.9214025e8 | 76002 | 141032288 | 15 | 9.1028e-27 | true | ok | NaN | 1.6561e-12 | Success |
| 3000.0 | Optim (Newton) | 2.00781045e7 | 307 | 68625264 | 2 | 2.8663e-13 | true | ok | NaN | 1.1479e-05 | converged |
| 3000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 3000.0 | SecondOrderOptimization | 1.5232e7 | 304 | 49378448 | 2 | 2.8663e-13 | true | ok | NaN | 1.1479e-05 | grad\_tol |
| 10000.0 | CaNNOLeS | 1.10294334e8 | 256 | 41497376 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | first\_order |
| 10000.0 | Ipopt | 2.35604333e8 | 422 | 16771856 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | first\_order |
| 10000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 10000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 10000.0 | LeastSquaresOptim (Dogleg) | 7.062236875e9 | 178 | 4564304 | 8 | 1.5828e-09 | false | wrong_solution | NaN | 2.9657e-03 | converged; claimed convergence and the cost test passes, but the solution error is 2.97e-03, above 1e-04 |
| 10000.0 | LeastSquaresOptim (LM) | 7.495843125e9 | 276 | 4368320 | 18 | 3.7362e-07 | false | wrong_solution | NaN | 4.6664e-02 | converged; claimed convergence and the cost test passes, but the solution error is 4.67e-02, above 1e-04 |
| 10000.0 | MadNLP | 1.77912333e8 | 638 | 20090320 | 2 | 3.1432e-13 | true | ok | NaN | 4.3033e-05 | SOLVE\_SUCCEEDED |
| 10000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 10000.0 | NonlinearSolve (TrustRegion) | 1.94872083e8 | 75978 | 139622880 | 15 | 9.0353e-28 | true | ok | NaN | 1.6467e-12 | Success |
| 10000.0 | Optim (Newton) | 2.0183625e7 | 307 | 68625264 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | converged |
| 10000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 10000.0 | SecondOrderOptimization | 1.52189585e7 | 304 | 49378448 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | grad\_tol |
| 30000.0 | CaNNOLeS | 1.06949875e8 | 256 | 41497376 | 2 | 2.8548e-15 | true | ok | NaN | 1.1445e-05 | first\_order |
| 30000.0 | Ipopt | 2.3116425e8 | 422 | 16771856 | 2 | 2.8548e-15 | true | ok | NaN | 1.1445e-05 | first\_order |
| 30000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 30000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 30000.0 | LeastSquaresOptim (Dogleg) | 6.912064625e9 | 171 | 4819456 | 7 | 7.7972e-07 | false | wrong_solution | NaN | 2.0185e-01 | converged; claimed convergence and the cost test passes, but the solution error is 2.02e-01, above 1e-04 |
| 30000.0 | LeastSquaresOptim (LM) | 3.96719541e8 | 133 | 3263136 | 9 | 1.3042e-05 | false | wrong_solution | NaN | 8.1619e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 30000.0 | MadNLP | 1.82317333e8 | 638 | 20090320 | 2 | 3.4829e-14 | true | ok | NaN | 4.2940e-05 | SOLVE\_SUCCEEDED |
| 30000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 30000.0 | NonlinearSolve (TrustRegion) | 1.816553335e8 | 76002 | 143997968 | 15 | 2.1352e-28 | true | ok | NaN | 2.3166e-12 | Success |
| 30000.0 | Optim (Newton) | 2.01019795e7 | 307 | 68625264 | 2 | 2.8546e-15 | true | ok | NaN | 1.1444e-05 | converged |
| 30000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 30000.0 | SecondOrderOptimization | 1.51768955e7 | 304 | 49378448 | 2 | 2.8546e-15 | true | ok | NaN | 1.1444e-05 | grad\_tol |
| 100000.0 | CaNNOLeS | 1.081588125e8 | 256 | 41497376 | 2 | 2.5488e-16 | true | ok | NaN | 1.1365e-05 | first\_order |
| 100000.0 | Ipopt | 2.30509042e8 | 422 | 16771856 | 2 | 2.5488e-16 | true | ok | NaN | 1.1365e-05 | first\_order |
| 100000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 100000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 100000.0 | LeastSquaresOptim (Dogleg) | 9.421332915e8 | 126 | 3550288 | 6 | 1.1771e-06 | false | wrong_solution | NaN | 8.1649e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 100000.0 | LeastSquaresOptim (LM) | 3.43830167e8 | 127 | 3244016 | 9 | 1.1772e-06 | false | wrong_solution | NaN | 8.1649e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 100000.0 | MadNLP | 1.87562625e8 | 638 | 20090320 | 2 | 3.1067e-15 | true | ok | NaN | 4.2636e-05 | SOLVE\_SUCCEEDED |
| 100000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 100000.0 | NonlinearSolve (TrustRegion) | 1.865854795e8 | 76026 | 151747984 | 14 | 1.5983e-26 | true | ok | NaN | 8.0990e-11 | Success |
| 100000.0 | Optim (Newton) | 2.02309585e7 | 307 | 68625264 | 2 | 2.5494e-16 | true | ok | NaN | 1.1366e-05 | converged |
| 100000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 100000.0 | SecondOrderOptimization | 1.81708125e7 | 304 | 49378448 | 2 | 2.5494e-16 | true | ok | NaN | 1.1366e-05 | grad\_tol |
| 300000.0 | CaNNOLeS | 1.045732705e8 | 256 | 41497376 | 2 | 2.7693e-17 | true | ok | NaN | 1.1147e-05 | first\_order |
| 300000.0 | Ipopt | 2.27028917e8 | 422 | 16771856 | 2 | 2.7693e-17 | true | ok | NaN | 1.1147e-05 | first\_order |
| 300000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 300000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 300000.0 | LeastSquaresOptim (Dogleg) | 3.55494208e8 | 118 | 3492816 | 6 | 1.3158e-07 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 300000.0 | LeastSquaresOptim (LM) | 3.99350625e8 | 135 | 3248608 | 10 | 1.3158e-07 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 300000.0 | MadNLP | 1.78376792e8 | 638 | 20090320 | 2 | 3.3688e-16 | true | ok | NaN | 4.1822e-05 | SOLVE\_SUCCEEDED |
| 300000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 300000.0 | NonlinearSolve (TrustRegion) | 1.88203771e8 | 76002 | 148225040 | 14 | 1.6553e-27 | true | ok | NaN | 7.4153e-11 | Success |
| 300000.0 | Optim (Newton) | 2.0125375e7 | 307 | 68625264 | 2 | 2.7801e-17 | true | ok | NaN | 1.1173e-05 | converged |
| 300000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 300000.0 | SecondOrderOptimization | 1.5291271e7 | 304 | 49378448 | 2 | 2.7800e-17 | true | ok | NaN | 1.1172e-05 | grad\_tol |
| 1.0e6 | CaNNOLeS | 1.089315625e8 | 256 | 41497376 | 2 | 2.3132e-18 | true | ok | NaN | 1.0477e-05 | first\_order |
| 1.0e6 | Ipopt | 2.3074575e8 | 422 | 16771856 | 2 | 2.3133e-18 | true | ok | NaN | 1.0478e-05 | first\_order |
| 1.0e6 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e6 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e6 | LeastSquaresOptim (Dogleg) | 4.09559583e8 | 123 | 3536640 | 7 | 1.2091e-08 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e6 | LeastSquaresOptim (LM) | 4.68103542e8 | 141 | 3284400 | 11 | 1.2091e-08 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e6 | MadNLP | 1.81093667e8 | 638 | 20090320 | 2 | 2.7794e-17 | true | ok | NaN | 3.9234e-05 | SOLVE\_SUCCEEDED |
| 1.0e6 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1.0e6 | NonlinearSolve (TrustRegion) | 1.93195083e8 | 76026 | 148929936 | 14 | 1.6785e-28 | true | ok | NaN | 5.8222e-11 | Success |
| 1.0e6 | Optim (Newton) | 2.01440625e7 | 307 | 68625264 | 2 | 2.3210e-18 | true | ok | NaN | 1.0499e-05 | converged |
| 1.0e6 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1.0e6 | SecondOrderOptimization | 1.5242396e7 | 304 | 49378448 | 2 | 2.3202e-18 | true | ok | NaN | 1.0497e-05 | grad\_tol |
| 3.0e6 | CaNNOLeS | 1.12273417e8 | 256 | 41497376 | 2 | 2.1261e-19 | true | ok | NaN | 9.0489e-06 | first\_order |
| 3.0e6 | Ipopt | 2.39845458e8 | 422 | 16771856 | 2 | 2.1241e-19 | true | ok | NaN | 9.0447e-06 | first\_order |
| 3.0e6 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e6 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e6 | LeastSquaresOptim (Dogleg) | 5.462524585e8 | 123 | 3536640 | 7 | 1.4240e-09 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e6 | LeastSquaresOptim (LM) | 6.44224437e8 | 150 | 3289888 | 12 | 1.4240e-09 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e6 | MadNLP | 1.03609875e8 | 630 | 20090160 | 1 | 1.0469e-12 | false | wrong_solution | NaN | 1.6332e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.63e-02, above 1e-04 |
| 3.0e6 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 3.0e6 | NonlinearSolve (TrustRegion) | 4.7509571416e10 | 1326 | 339116640 | 2 | 3.8289e+03 | false | timeout | NaN | 9.8908e-01 | MaxTime |
| 3.0e6 | Optim (Newton) | 1.1273083e7 | 200 | 42211392 | 1 | 1.0214e-12 | false | wrong_solution | NaN | 1.5935e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.59e-02, above 1e-04 |
| 3.0e6 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 3.0e6 | SecondOrderOptimization | 2.5856396e7 | 230 | 47079280 | 1 | 1.0364e-12 | false | wrong_solution | NaN | 1.6170e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.62e-02, above 1e-04 |
| 1.0e7 | CaNNOLeS | 7.9250792e7 | 254 | 41497280 | 1 | 9.0793e-14 | false | wrong_solution | NaN | 1.4401e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e7 | Ipopt | 1.66814021e8 | 365 | 16245184 | 1 | 9.1042e-14 | false | wrong_solution | NaN | 1.4437e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e7 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e7 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e7 | LeastSquaresOptim (Dogleg) | 7.424259165e8 | 123 | 3536640 | 7 | 1.5519e-10 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e7 | LeastSquaresOptim (LM) | 8.771062915e8 | 170 | 3304480 | 14 | 1.5519e-10 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e7 | MadNLP | 1.0253975e8 | 630 | 20090160 | 1 | 8.9273e-14 | false | wrong_solution | NaN | 1.4149e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.41e-02, above 1e-04 |
| 1.0e7 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1.0e7 | NonlinearSolve (TrustRegion) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 3.0e6 |
| 1.0e7 | Optim (Newton) | 1.1119104e7 | 200 | 42211392 | 1 | 9.2898e-14 | false | wrong_solution | NaN | 1.4727e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.47e-02, above 1e-04 |
| 1.0e7 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1.0e7 | SecondOrderOptimization | 2.5620021e7 | 230 | 47079280 | 1 | 9.1040e-14 | false | wrong_solution | NaN | 1.4437e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 3.0e7 | CaNNOLeS | 7.8733e7 | 254 | 41497280 | 1 | 1.0047e-14 | false | wrong_solution | NaN | 1.1714e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.17e-02, above 1e-04 |
| 3.0e7 | Ipopt | 1.66061333e8 | 365 | 16245184 | 1 | 9.3352e-15 | false | wrong_solution | NaN | 1.0944e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.09e-02, above 1e-04 |
| 3.0e7 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e7 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e7 | LeastSquaresOptim (Dogleg) | 9.54329208e8 | 125 | 3618592 | 7 | 2.7406e-11 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e7 | LeastSquaresOptim (LM) | 1.145672667e9 | 183 | 3395536 | 15 | 2.7405e-11 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e7 | MadNLP | 1.044348125e8 | 630 | 20090160 | 1 | 1.1873e-14 | false | wrong_solution | NaN | 1.4751e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.48e-02, above 1e-04 |
| 3.0e7 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 3.0e7 | NonlinearSolve (TrustRegion) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 3.0e6 |
| 3.0e7 | Optim (Newton) | 1.1077938e7 | 200 | 42211392 | 1 | 5.1495e-15 | false | wrong_solution | NaN | 3.4344e-03 | converged; claimed convergence and the cost test passes, but the solution error is 3.43e-03, above 1e-04 |
| 3.0e7 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 3.0e7 | SecondOrderOptimization | 2.5735979e7 | 230 | 47079280 | 1 | 9.3351e-15 | false | wrong_solution | NaN | 1.0944e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.09e-02, above 1e-04 |
| 1.0e8 | CaNNOLeS | 7.8110166e7 | 254 | 41497280 | 1 | 6.8207e-16 | false | wrong_solution | NaN | 6.5590e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 6.56e-03, above 1e-04 |
| 1.0e8 | Ipopt | 1.64729416e8 | 365 | 16245184 | 1 | 5.8955e-16 | false | wrong_solution | NaN | 5.2870e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 5.29e-03, above 1e-04 |
| 1.0e8 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e8 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e8 | LeastSquaresOptim (Dogleg) | 1.157699833e9 | 127 | 3667776 | 7 | 7.3287e-12 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e8 | LeastSquaresOptim (LM) | 1.076378209e9 | 181 | 3381168 | 15 | 7.3337e-12 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e8 | MadNLP | 1.04993021e8 | 630 | 20090160 | 1 | 6.3230e-16 | false | wrong_solution | NaN | 6.4770e-03 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 6.48e-03, above 1e-04 |
| 1.0e8 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1.0e8 | NonlinearSolve (TrustRegion) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 3.0e6 |
| 1.0e8 | Optim (Newton) | 1.1160979e7 | 200 | 42211392 | 1 | 1.9118e-15 | false | wrong_solution | NaN | 1.4440e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e8 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1.0e8 | SecondOrderOptimization | 2.56745e7 | 230 | 47079280 | 1 | 5.8967e-16 | false | wrong_solution | NaN | 5.2870e-03 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 5.29e-03, above 1e-04 |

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
