# Benchmark Results: Dense Affine Alignment

- **Category**: small_dense
- **Scaling Metric**: Dimension n
- **Optimizer Target Model**: Standalone
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T20:56:15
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
| 1 | JuMP | 1386.9285714285713 | 2 | 32 | 2677.0 | 5 | 128 |
| 1 | NLLSModel | 102.35269709543569 | 1 | 16 | 487.5744680851064 | 1 | 32 |
| 1 | Standalone | 108.18859649122807 | 1 | 16 | 310.78688524590166 | 1 | 32 |
| 2 | JuMP | 3465.3333333333335 | 2 | 32 | 8458.333333333334 | 5 | 128 |
| 2 | NLLSModel | 159.5207100591716 | 1 | 16 | 1074.111111111111 | 1 | 32 |
| 2 | Standalone | 171.2991452991453 | 1 | 16 | 611.1 | 1 | 32 |
| 3 | JuMP | 9291.666666666666 | 2 | 32 | 38666.0 | 5 | 128 |
| 3 | NLLSModel | 251.28865979381445 | 1 | 16 | 2416.6666666666665 | 1 | 32 |
| 3 | Standalone | 261.4047619047619 | 1 | 16 | 1470.2857142857142 | 1 | 32 |
| 4 | JuMP | 19542.0 | 2 | 32 | 84584.0 | 5 | 128 |
| 4 | NLLSModel | 363.9375 | 1 | 16 | 4239.5 | 1 | 32 |
| 4 | Standalone | 392.63461538461536 | 1 | 16 | 3402.6666666666665 | 1 | 32 |
| 6 | JuMP | 54667.0 | 2 | 32 | 497084.0 | 5 | 128 |
| 6 | NLLSModel | 787.0370370370371 | 1 | 16 | 17666.0 | 1 | 32 |
| 6 | Standalone | 869.5652173913044 | 1 | 16 | 17167.0 | 1 | 32 |
| 8 | JuMP | 138667.0 | 2 | 32 | 1.683042e6 | 5 | 128 |
| 8 | NLLSModel | 1160.2692307692307 | 1 | 16 | 38167.0 | 1 | 32 |
| 8 | Standalone | 1151.9411764705883 | 1 | 16 | 60333.0 | 1 | 32 |
| 12 | JuMP | 420667.0 | 2 | 32 | 1.3991458e7 | 5 | 128 |
| 12 | NLLSModel | 1246.8461538461538 | 1 | 16 | 265791.0 | 1 | 32 |
| 12 | Standalone | 4066.6 | 1 | 16 | 210750.0 | 1 | 32 |
| 16 | JuMP | 1.768584e6 | 2 | 32 | 6.942725e7 | 5 | 128 |
| 16 | NLLSModel | 36529.1 | 1 | 16 | 1.32e6 | 1 | 32 |
| 16 | Standalone | 8458.333333333334 | 1 | 16 | 1.2525e6 | 1 | 32 |
| 20 | NLLSModel | 3542.0 | 1 | 16 | 4.599458e6 | 1 | 32 |
| 20 | Standalone | 17458.0 | 1 | 16 | 2.413709e6 | 1 | 32 |
| 24 | NLLSModel | 4958.0 | 1 | 16 | 1.6821709e7 | 1 | 32 |
| 24 | Standalone | 27916.0 | 1 | 16 | 5.430833e6 | 1 | 32 |
| 28 | NLLSModel | 23209.0 | 1 | 16 | 4.2776584e7 | 1 | 32 |
| 28 | Standalone | 46209.0 | 1 | 16 | 1.2338833e7 | 1 | 32 |
| 32 | NLLSModel | 33083.0 | 1 | 16 | 1.08762792e8 | 1 | 32 |
| 32 | Standalone | 73000.0 | 1 | 16 | 4.2650041e7 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 1 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 4.2375e-5 |
| 2 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 2.9208e-5 |
| 3 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 2.6917e-5 |
| 4 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.202466583 |
| 6 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.00893225 |
| 8 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.000294666 |
| 12 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.016468542 |
| 16 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.042302458 |
| 20 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.047413083 |
| 24 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.080077041 |
| 28 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.216109959 |
| 32 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.383630292 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 1 | CaNNOLeS | 12021.0 | 173 | 10576 | 1 | 2.9582e-31 | true | ok | NaN | NaN | first\_order |
| 1 | Ipopt | 438771.0 | 286 | 14080 | 1 | 2.4652e-32 | true | ok | NaN | NaN | first\_order |
| 1 | JSOSolvers (tron) | 10500.0 | 134 | 7024 | 1 | 2.4652e-32 | true | ok | NaN | NaN | first\_order |
| 1 | JSOSolvers (trunk) | 5729.5 | 68 | 3376 | 1 | 5.9165e-31 | true | ok | NaN | NaN | first\_order |
| 1 | LeastSquaresOptim (Dogleg) | 3375.0 | 49 | 2224 | 2 | 2.4652e-32 | true | ok | NaN | NaN | converged |
| 1 | LeastSquaresOptim (LM) | 5375.0 | 43 | 1824 | 6 | 6.0461e-27 | true | ok | NaN | NaN | converged |
| 1 | MadNLP | 287250.0 | 426 | 29344 | 1 | 2.4652e-32 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1 | NonlinearSolve (LM) | 34042.0 | 238 | 18512 | 8 | 1.4046e-27 | true | ok | NaN | NaN | Success |
| 1 | NonlinearSolve (TrustRegion) | 15271.0 | 83 | 153904 | 3 | 2.9582e-31 | true | ok | NaN | NaN | Success |
| 1 | Optim (Newton) | 4959.0 | 51 | 2672 | 1 | 2.4652e-32 | true | ok | NaN | NaN | converged |
| 1 | Optim (NewtonTrustRegion) | 5354.5 | 61 | 3792 | 1 | 2.4652e-32 | true | ok | NaN | NaN | converged |
| 1 | SecondOrderOptimization | 5125.0 | 65 | 3504 | 1 | 2.4652e-32 | true | ok | NaN | NaN | grad\_tol |
| 2 | CaNNOLeS | 42792.0 | 180 | 33664 | 3 | 1.5681e-21 | true | ok | NaN | NaN | first\_order |
| 2 | Ipopt | 738458.5 | 400 | 26064 | 3 | 1.7745e-21 | true | ok | NaN | NaN | first\_order |
| 2 | JSOSolvers (tron) | 86271.0 | 183 | 10624 | 4 | 3.9099e-17 | true | ok | NaN | NaN | small\_residual |
| 2 | JSOSolvers (trunk) | 75709.0 | 117 | 6656 | 5 | 1.8468e-26 | true | ok | NaN | NaN | first\_order |
| 2 | LeastSquaresOptim (Dogleg) | 8709.0 | 75 | 4448 | 4 | 1.2819e-30 | true | ok | NaN | NaN | converged |
| 2 | LeastSquaresOptim (LM) | 9250.0 | 43 | 2352 | 6 | 7.7875e-26 | true | ok | NaN | NaN | converged |
| 2 | MadNLP | 295896.0 | 442 | 32960 | 3 | 5.1040e-21 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2 | NonlinearSolve (LM) | 57479.5 | 238 | 30384 | 8 | 3.0007e-26 | true | ok | NaN | NaN | Success |
| 2 | NonlinearSolve (TrustRegion) | 33583.5 | 123 | 267440 | 5 | 1.6763e-30 | true | ok | NaN | NaN | Success |
| 2 | Optim (Newton) | 11312.0 | 77 | 4304 | 3 | 1.5681e-21 | true | ok | NaN | NaN | converged |
| 2 | Optim (NewtonTrustRegion) | 24229.5 | 115 | 14832 | 3 | 1.5681e-21 | true | ok | NaN | NaN | converged |
| 2 | SecondOrderOptimization | 9729.0 | 65 | 5248 | 3 | 1.5681e-21 | true | ok | NaN | NaN | grad\_tol |
| 3 | CaNNOLeS | 126771.0 | 199 | 111424 | 3 | 4.0027e-20 | true | ok | NaN | NaN | first\_order |
| 3 | Ipopt | 1.35125e6 | 403 | 44224 | 3 | 2.9303e-19 | true | ok | NaN | NaN | first\_order |
| 3 | JSOSolvers (tron) | 892750.0 | 374 | 21904 | 6 | 1.3728e-17 | true | ok | NaN | NaN | small\_residual |
| 3 | JSOSolvers (trunk) | 600542.0 | 390 | 27392 | 5 | 3.2338e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 3 | LeastSquaresOptim (Dogleg) | 15187.5 | 75 | 6864 | 4 | 4.5360e-30 | true | ok | NaN | NaN | converged |
| 3 | LeastSquaresOptim (LM) | 16916.0 | 43 | 3712 | 6 | 4.6109e-25 | true | ok | NaN | NaN | converged |
| 3 | MadNLP | 393958.0 | 442 | 42304 | 3 | 5.8727e-20 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 3 | NonlinearSolve (LM) | 114062.5 | 251 | 70688 | 9 | 1.0401e-26 | true | ok | NaN | NaN | Success |
| 3 | NonlinearSolve (TrustRegion) | 55562.5 | 134 | 295664 | 5 | 5.4234e-30 | true | ok | NaN | NaN | Success |
| 3 | Optim (Newton) | 16895.5 | 77 | 6560 | 3 | 4.0026e-20 | true | ok | NaN | NaN | converged |
| 3 | Optim (NewtonTrustRegion) | 53708.5 | 118 | 32208 | 3 | 4.0027e-20 | true | ok | NaN | NaN | converged |
| 3 | SecondOrderOptimization | 16583.5 | 65 | 10384 | 3 | 4.0027e-20 | true | ok | NaN | NaN | grad\_tol |
| 4 | CaNNOLeS | 321604.5 | 209 | 296464 | 3 | 1.3283e-17 | true | ok | NaN | NaN | first\_order |
| 4 | Ipopt | 4.3706245e6 | 460 | 80880 | 4 | 2.0539e-27 | true | ok | NaN | NaN | first\_order |
| 4 | JSOSolvers (tron) | 3.381146e6 | 406 | 26048 | 5 | 2.6585e-17 | true | ok | NaN | NaN | small\_residual |
| 4 | JSOSolvers (trunk) | 1.226875e6 | 421 | 30832 | 6 | 5.1931e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 4 | LeastSquaresOptim (Dogleg) | 32438.0 | 76 | 11248 | 4 | 1.2720e-29 | true | ok | NaN | NaN | converged |
| 4 | LeastSquaresOptim (LM) | 42125.0 | 48 | 6752 | 7 | 8.9717e-27 | true | ok | NaN | NaN | converged |
| 4 | MadNLP | 726958.0 | 451 | 63664 | 4 | 1.6731e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4 | NonlinearSolve (LM) | 946687.5 | 1313 | 960048 | 116 | 6.1913e-26 | true | ok | NaN | NaN | StalledSuccess |
| 4 | NonlinearSolve (TrustRegion) | 91146.0 | 221 | 139408 | 11 | 9.9594e-30 | true | ok | NaN | NaN | Success |
| 4 | Optim (Newton) | 34520.5 | 92 | 12240 | 4 | 1.2622e-29 | true | ok | NaN | NaN | converged |
| 4 | Optim (NewtonTrustRegion) | 174146.0 | 159 | 86736 | 4 | 1.0255e-29 | true | ok | NaN | NaN | converged |
| 4 | SecondOrderOptimization | 59250.0 | 744 | 82208 | 4 | 1.4594e-29 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 6 | CaNNOLeS | 1.59625e6 | 213 | 1428240 | 3 | 2.8826e-17 | true | ok | NaN | NaN | first\_order |
| 6 | Ipopt | 3.73179165e7 | 468 | 293840 | 4 | 1.4594e-28 | true | ok | NaN | NaN | first\_order |
| 6 | JSOSolvers (tron) | 4.906875e6 | 231 | 25776 | 4 | 2.4899e-17 | true | ok | NaN | NaN | small\_residual |
| 6 | JSOSolvers (trunk) | 3.721479e6 | 149 | 17888 | 6 | 2.6670e-18 | true | ok | NaN | NaN | first\_order |
| 6 | LeastSquaresOptim (Dogleg) | 122916.5 | 76 | 27696 | 4 | 3.5104e-29 | true | ok | NaN | NaN | converged |
| 6 | LeastSquaresOptim (LM) | 161500.0 | 44 | 19136 | 6 | 8.1515e-24 | true | ok | NaN | NaN | converged |
| 6 | MadNLP | 2.4437085e6 | 473 | 174144 | 4 | 2.2211e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 6 | NonlinearSolve (LM) | 4.233146e6 | 1323 | 3674064 | 117 | 1.9480e-25 | true | ok | NaN | NaN | StalledSuccess |
| 6 | NonlinearSolve (TrustRegion) | 381021.0 | 221 | 527872 | 11 | 3.1554e-29 | true | ok | NaN | NaN | Success |
| 6 | Optim (Newton) | 131062.0 | 92 | 35280 | 4 | 3.7076e-29 | true | ok | NaN | NaN | converged |
| 6 | Optim (NewtonTrustRegion) | 758208.0 | 163 | 263136 | 4 | 3.1160e-29 | true | ok | NaN | NaN | converged |
| 6 | SecondOrderOptimization | 170938.0 | 1024 | 276048 | 4 | 3.1949e-29 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 8 | CaNNOLeS | 7.7777085e6 | 241 | 4084144 | 4 | 9.1902e-29 | true | ok | NaN | NaN | first\_order |
| 8 | Ipopt | 1.83357125e8 | 504 | 1005360 | 4 | 1.2038e-27 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers (tron) | 3.2871417e7 | 424 | 45152 | 5 | 6.8101e-19 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers (trunk) | 1.12492285e7 | 165 | 26176 | 7 | 3.6406e-18 | true | ok | NaN | NaN | first\_order |
| 8 | LeastSquaresOptim (Dogleg) | 401187.5 | 78 | 70384 | 4 | 1.0019e-28 | true | ok | NaN | NaN | converged |
| 8 | LeastSquaresOptim (LM) | 602979.5 | 50 | 56368 | 7 | 1.2047e-26 | true | ok | NaN | NaN | converged |
| 8 | MadNLP | 9.2740415e6 | 481 | 461072 | 5 | 9.1024e-22 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8 | NonlinearSolve (LM) | 1.3745854e7 | 1310 | 12052496 | 115 | 2.8661e-25 | true | ok | NaN | NaN | StalledSuccess |
| 8 | NonlinearSolve (TrustRegion) | 1.241187e6 | 229 | 1669248 | 11 | 1.1360e-28 | true | ok | NaN | NaN | Success |
| 8 | Optim (Newton) | 400500.0 | 92 | 107024 | 4 | 1.0334e-28 | true | ok | NaN | NaN | converged |
| 8 | Optim (NewtonTrustRegion) | 2.138625e6 | 163 | 764640 | 4 | 1.0334e-28 | true | ok | NaN | NaN | converged |
| 8 | SecondOrderOptimization | 1.244458e6 | 1289 | 756976 | 4 | 9.5058e-29 | true | ok | NaN | NaN | step\_size |
| 12 | CaNNOLeS | 5.624175e7 | 250 | 18123072 | 4 | 3.5341e-28 | true | ok | NaN | NaN | first\_order |
| 12 | Ipopt | 2.885977875e9 | 510 | 3814256 | 4 | 9.7005e-23 | true | ok | NaN | NaN | first\_order |
| 12 | JSOSolvers (tron) | 1.664337085e8 | 441 | 80816 | 5 | 4.0091e-17 | true | ok | NaN | NaN | small\_residual |
| 12 | JSOSolvers (trunk) | 6.66549585e7 | 191 | 53888 | 7 | 4.9518e-18 | true | ok | NaN | NaN | first\_order |
| 12 | LeastSquaresOptim (Dogleg) | 1.874417e6 | 82 | 241136 | 4 | 3.2186e-28 | true | ok | NaN | NaN | converged |
| 12 | LeastSquaresOptim (LM) | 2.7298745e6 | 50 | 211440 | 7 | 9.4231e-26 | true | ok | NaN | NaN | converged |
| 12 | MadNLP | 5.5781271e7 | 473 | 1846048 | 4 | 2.0342e-21 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 12 | NonlinearSolve (LM) | 5.73976455e7 | 1330 | 48976016 | 117 | 1.1135e-24 | true | ok | NaN | NaN | StalledSuccess |
| 12 | NonlinearSolve (TrustRegion) | 5.3973745e6 | 229 | 6971488 | 11 | 3.0134e-28 | true | ok | NaN | NaN | Success |
| 12 | Optim (Newton) | 1.569292e6 | 92 | 408208 | 4 | 3.3605e-28 | true | ok | NaN | NaN | converged |
| 12 | Optim (NewtonTrustRegion) | 1.1232521e7 | 167 | 2845440 | 4 | 3.2974e-28 | true | ok | NaN | NaN | converged |
| 12 | SecondOrderOptimization | 7.3504146e7 | 1809 | 3392208 | 4 | 3.3448e-28 | true | ok | NaN | NaN | step\_size |
| 16 | CaNNOLeS | 2.790425e8 | 262 | 55456768 | 4 | 7.8728e-28 | true | ok | NaN | NaN | first\_order |
| 16 | Ipopt | 2.7983125834e10 | 518 | 14112784 | 4 | 8.6456e-24 | true | ok | NaN | NaN | first\_order |
| 16 | JSOSolvers (tron) | 3.24649584e8 | 333 | 118560 | 5 | 8.4470e-18 | true | ok | NaN | NaN | small\_residual |
| 16 | JSOSolvers (trunk) | 2.47014729e8 | 224 | 86928 | 7 | 2.0273e-18 | true | ok | NaN | NaN | first\_order |
| 16 | LeastSquaresOptim (Dogleg) | 7.510021e6 | 115 | 700144 | 5 | 7.3837e-28 | true | ok | NaN | NaN | converged |
| 16 | LeastSquaresOptim (LM) | 7.842875e6 | 52 | 629760 | 7 | 9.4431e-25 | true | ok | NaN | NaN | converged |
| 16 | MadNLP | 3.73416334e8 | 509 | 5479104 | 6 | 7.8413e-28 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16 | NonlinearSolve (LM) | 1.75070875e8 | 1542 | 146843312 | 114 | 3.2142e-23 | true | ok | NaN | NaN | StalledSuccess |
| 16 | NonlinearSolve (TrustRegion) | 1.3462625e7 | 227 | 18267152 | 8 | 2.3110e-26 | true | ok | NaN | NaN | Success |
| 16 | Optim (Newton) | 5.2281665e6 | 100 | 1237712 | 4 | 7.9990e-28 | true | ok | NaN | NaN | converged |
| 16 | Optim (NewtonTrustRegion) | 3.3403875e7 | 182 | 8370992 | 4 | 7.6677e-28 | true | ok | NaN | NaN | converged |
| 16 | SecondOrderOptimization | 8.9808958e7 | 2346 | 11933152 | 4 | 8.1095e-28 | true | ok | NaN | NaN | grad\_tol |
| 20 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | LeastSquaresOptim (Dogleg) | 1.792875e7 | 115 | 1561408 | 5 | 1.3537e-27 | true | ok | NaN | NaN | converged |
| 20 | LeastSquaresOptim (LM) | 1.8423791e7 | 52 | 1463408 | 7 | 6.3410e-24 | true | ok | NaN | NaN | converged |
| 20 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | NonlinearSolve (LM) | 5.511740005e8 | 1542 | 344999600 | 114 | 9.6090e-23 | true | ok | NaN | NaN | StalledSuccess |
| 20 | NonlinearSolve (TrustRegion) | 2.9575958e7 | 236 | 44862192 | 9 | 1.5840e-27 | true | ok | NaN | NaN | Success |
| 20 | Optim (Newton) | 1.27266245e7 | 100 | 2884880 | 4 | 1.5146e-27 | true | ok | NaN | NaN | converged |
| 20 | Optim (NewtonTrustRegion) | 6.7593604e7 | 182 | 19273520 | 4 | 1.4625e-27 | true | ok | NaN | NaN | converged |
| 20 | SecondOrderOptimization | 1.14524666e8 | 2866 | 24647920 | 4 | 1.5288e-27 | true | ok | NaN | NaN | grad\_tol |
| 24 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | LeastSquaresOptim (Dogleg) | 3.4771521e7 | 98 | 3050480 | 4 | 3.4868e-27 | true | ok | NaN | NaN | converged |
| 24 | LeastSquaresOptim (LM) | 4.219175e7 | 52 | 5443920 | 7 | 2.5754e-25 | true | ok | NaN | NaN | converged |
| 24 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | NonlinearSolve (LM) | 1.342860375e9 | 1566 | 902413552 | 116 | 1.1031e-23 | true | ok | NaN | NaN | StalledSuccess |
| 24 | NonlinearSolve (TrustRegion) | 7.3861667e7 | 227 | 85383184 | 8 | 6.3488e-27 | true | ok | NaN | NaN | Success |
| 24 | Optim (Newton) | 3.1313125e7 | 100 | 10827728 | 4 | 3.3811e-27 | true | ok | NaN | NaN | converged |
| 24 | Optim (NewtonTrustRegion) | 1.77803354e8 | 182 | 50995504 | 4 | 3.2943e-27 | true | ok | NaN | NaN | converged |
| 24 | SecondOrderOptimization | 1.360444375e8 | 3384 | 50313696 | 4 | 3.4142e-27 | true | ok | NaN | NaN | step\_size |
| 28 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | LeastSquaresOptim (Dogleg) | 9.109025e7 | 115 | 5659184 | 5 | 5.5015e-27 | true | ok | NaN | NaN | converged |
| 28 | LeastSquaresOptim (LM) | 1.01819792e8 | 52 | 5464512 | 7 | 1.9828e-23 | true | ok | NaN | NaN | converged |
| 28 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | NonlinearSolve (LM) | 1.936882625e9 | 1542 | 1307679408 | 114 | 4.1642e-23 | true | ok | NaN | NaN | StalledSuccess |
| 28 | NonlinearSolve (TrustRegion) | 1.35256875e8 | 236 | 188146928 | 9 | 5.8691e-27 | true | ok | NaN | NaN | Success |
| 28 | Optim (Newton) | 6.7989417e7 | 100 | 10615824 | 4 | 6.5870e-27 | true | ok | NaN | NaN | converged |
| 28 | Optim (NewtonTrustRegion) | 3.12221521e8 | 182 | 69933360 | 4 | 6.5144e-27 | true | ok | NaN | NaN | converged |
| 28 | SecondOrderOptimization | 1.823769375e8 | 3906 | 105652336 | 4 | 6.5018e-27 | true | ok | NaN | NaN | grad\_tol |
| 32 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | LeastSquaresOptim (Dogleg) | 2.89414646e8 | 115 | 9295568 | 5 | 1.0530e-26 | true | ok | NaN | NaN | converged |
| 32 | LeastSquaresOptim (LM) | 3.30394709e8 | 52 | 9018016 | 7 | 9.4135e-23 | true | ok | NaN | NaN | converged |
| 32 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | NonlinearSolve (LM) | 5.212223583e9 | 1542 | 2160329392 | 114 | 1.4662e-22 | true | ok | NaN | NaN | StalledSuccess |
| 32 | NonlinearSolve (TrustRegion) | 3.14702791e8 | 236 | 282953968 | 9 | 1.0664e-26 | true | ok | NaN | NaN | Success |
| 32 | Optim (Newton) | 2.4484925e8 | 100 | 17948432 | 4 | 1.1259e-26 | true | ok | NaN | NaN | converged |
| 32 | Optim (NewtonTrustRegion) | 7.2408225e8 | 182 | 117894448 | 4 | 1.1492e-26 | true | ok | NaN | NaN | converged |
| 32 | SecondOrderOptimization | 2.642040835e8 | 4426 | 156758752 | 4 | 1.1409e-26 | true | ok | NaN | NaN | grad\_tol |

---

## Linear Solve Followed

What each row other than SecondOrderOptimization's ran of the case's recommended linear solve: the package's option where it offers one, else its default.

| Size | Row | Linear Solve |
|:---|:---|:---|
| 1 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 1 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 1 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 1 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 1 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 1 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 2 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 2 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 2 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 2 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 2 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 2 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 2 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 2 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 2 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 3 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 3 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 3 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 3 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 3 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 3 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 3 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 3 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 3 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 4 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 4 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 4 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 4 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 4 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 4 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 4 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 4 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 4 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 6 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 6 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 6 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 6 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 6 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 6 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 6 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 6 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 6 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 6 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 6 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 8 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 8 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 8 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 8 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 8 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 8 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 8 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 8 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 8 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 12 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 12 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 12 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 12 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 12 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 12 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 12 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 12 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 12 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 12 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 12 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 16 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 16 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 16 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 16 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 16 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 16 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 16 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 16 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 16 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 16 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 16 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 20 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 20 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 20 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 20 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 20 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 20 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 24 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 24 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 24 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 24 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 24 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 24 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 28 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 28 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 28 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 28 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 28 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 28 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 32 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 32 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 32 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 32 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
