# Benchmark Results: Dense Affine Alignment

- **Category**: small_dense
- **Scaling Metric**: Dimension n
- **Optimizer Target Model**: Standalone
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-29T10:19:23
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=1, Julia threads=8, BLAS threads=1
- **Git Commit**: db0b839
- **Dependency Commits**: BlockLinearSystems f7c3531, DampedLinearSolve 8dee976, NLLSModel 168e89b, OptimizationVariableInterface cd7c159, SecondOrderOptimization 259dd69

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 1 | JuMP | 1363.0714285714287 | 2 | 32 | 2682.25 | 5 | 128 |
| 1 | NLLSModel | 78.80898876404494 | 1 | 16 | 225.26041666666666 | 1 | 32 |
| 1 | Standalone | 95.17120622568093 | 1 | 16 | 292.95384615384614 | 1 | 32 |
| 2 | JuMP | 3486.0 | 2 | 32 | 8097.333333333333 | 5 | 128 |
| 2 | NLLSModel | 114.64021164021165 | 1 | 16 | 498.06976744186045 | 1 | 32 |
| 2 | Standalone | 160.2093023255814 | 1 | 16 | 649.1935483870968 | 1 | 32 |
| 3 | JuMP | 9430.666666666666 | 2 | 32 | 38750.0 | 5 | 128 |
| 3 | NLLSModel | 203.84313725490196 | 1 | 16 | 1216.125 | 1 | 32 |
| 3 | Standalone | 233.54320987654322 | 1 | 16 | 1476.142857142857 | 1 | 32 |
| 4 | JuMP | 19084.0 | 2 | 32 | 82250.0 | 5 | 128 |
| 4 | NLLSModel | 315.38461538461536 | 1 | 16 | 3095.285714285714 | 1 | 32 |
| 4 | Standalone | 366.2280701754386 | 1 | 16 | 3321.4285714285716 | 1 | 32 |
| 6 | JuMP | 54916.0 | 2 | 32 | 489542.0 | 5 | 128 |
| 6 | NLLSModel | 739.1851851851852 | 1 | 16 | 16792.0 | 1 | 32 |
| 6 | Standalone | 791.6666666666666 | 1 | 16 | 16917.0 | 1 | 32 |
| 8 | JuMP | 122500.0 | 2 | 32 | 1.694625e6 | 5 | 128 |
| 8 | NLLSModel | 1103.1052631578948 | 1 | 16 | 75333.0 | 1 | 32 |
| 8 | Standalone | 1142.1764705882354 | 1 | 16 | 57042.0 | 1 | 32 |
| 12 | JuMP | 401583.0 | 2 | 32 | 1.2020416e7 | 5 | 128 |
| 12 | NLLSModel | 3743.1666666666665 | 1 | 16 | 649541.0 | 1 | 32 |
| 12 | Standalone | 3854.1666666666665 | 1 | 16 | 424750.0 | 1 | 32 |
| 16 | JuMP | 1.371916e6 | 2 | 32 | 5.8597875e7 | 5 | 128 |
| 16 | NLLSModel | 8694.666666666666 | 1 | 16 | 3.460125e6 | 1 | 32 |
| 16 | Standalone | 8805.666666666666 | 1 | 16 | 1.991125e6 | 1 | 32 |
| 20 | NLLSModel | 17458.0 | 1 | 16 | 1.1393666e7 | 1 | 32 |
| 20 | Standalone | 16167.0 | 1 | 16 | 6.807375e6 | 1 | 32 |
| 24 | NLLSModel | 29292.0 | 1 | 16 | 4.4358458e7 | 1 | 32 |
| 24 | Standalone | 30000.0 | 1 | 16 | 2.0048958e7 | 1 | 32 |
| 28 | NLLSModel | 45916.0 | 1 | 16 | 1.18321667e8 | 1 | 32 |
| 28 | Standalone | 47916.0 | 1 | 16 | 4.8769583e7 | 1 | 32 |
| 32 | NLLSModel | 70959.0 | 1 | 16 | 3.0213275e8 | 1 | 32 |
| 32 | Standalone | 73250.0 | 1 | 16 | 1.23175083e8 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 1 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 2.8458e-5 |
| 2 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 1.6583e-5 |
| 3 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 2.4833e-5 |
| 4 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.000115 |
| 6 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.000109584 |
| 8 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.000284542 |
| 12 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.002042541 |
| 16 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.009001834 |
| 20 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.030707666 |
| 24 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.107202958 |
| 28 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.269743375 |
| 32 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.687264958 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 1 | CaNNOLeS | 17291.5 | 170 | 9968 | 1 | 2.9582e-31 | true | ok | NaN | NaN | first\_order |
| 1 | Ipopt | 454958.0 | 286 | 14080 | 1 | 2.4652e-32 | true | ok | NaN | NaN | first\_order |
| 1 | JSOSolvers (tron) | 13917.0 | 134 | 7024 | 1 | 2.4652e-32 | true | ok | NaN | NaN | first\_order |
| 1 | JSOSolvers (trunk) | 5584.0 | 68 | 3376 | 1 | 5.9165e-31 | true | ok | NaN | NaN | first\_order |
| 1 | LeastSquaresOptim (Dogleg) | 3104.0 | 49 | 2224 | 2 | 2.4652e-32 | true | ok | NaN | NaN | converged |
| 1 | LeastSquaresOptim (LM) | 4917.0 | 43 | 1824 | 6 | 6.0461e-27 | true | ok | NaN | NaN | converged |
| 1 | MadNLP | 277292.0 | 426 | 29344 | 1 | 2.4652e-32 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1 | NonlinearSolve (LM) | 42729.0 | 238 | 18512 | 8 | 1.4046e-27 | true | ok | NaN | NaN | Success |
| 1 | NonlinearSolve (TrustRegion) | 22458.0 | 83 | 153904 | 3 | 2.9582e-31 | true | ok | NaN | NaN | Success |
| 1 | Optim (Newton) | 4979.5 | 51 | 2672 | 1 | 2.4652e-32 | true | ok | NaN | NaN | converged |
| 1 | Optim (NewtonTrustRegion) | 5291.5 | 61 | 3792 | 1 | 2.4652e-32 | true | ok | NaN | NaN | converged |
| 1 | SecondOrderOptimization | 4209.0 | 65 | 3504 | 1 | 2.4652e-32 | true | ok | NaN | NaN | grad\_tol |
| 2 | CaNNOLeS | 50166.5 | 177 | 30208 | 3 | 1.5681e-21 | true | ok | NaN | NaN | first\_order |
| 2 | Ipopt | 742146.0 | 400 | 26064 | 3 | 1.7745e-21 | true | ok | NaN | NaN | first\_order |
| 2 | JSOSolvers (tron) | 88250.0 | 183 | 10624 | 4 | 3.9099e-17 | true | ok | NaN | NaN | small\_residual |
| 2 | JSOSolvers (trunk) | 79666.5 | 117 | 6656 | 5 | 1.8468e-26 | true | ok | NaN | NaN | first\_order |
| 2 | LeastSquaresOptim (Dogleg) | 8208.5 | 75 | 4448 | 4 | 1.2819e-30 | true | ok | NaN | NaN | converged |
| 2 | LeastSquaresOptim (LM) | 8479.5 | 43 | 2352 | 6 | 7.7875e-26 | true | ok | NaN | NaN | converged |
| 2 | MadNLP | 294895.5 | 442 | 32960 | 3 | 5.1040e-21 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2 | NonlinearSolve (LM) | 64104.0 | 238 | 30384 | 8 | 3.0007e-26 | true | ok | NaN | NaN | Success |
| 2 | NonlinearSolve (TrustRegion) | 48583.0 | 123 | 267440 | 5 | 1.6763e-30 | true | ok | NaN | NaN | Success |
| 2 | Optim (Newton) | 11125.0 | 77 | 4304 | 3 | 1.5681e-21 | true | ok | NaN | NaN | converged |
| 2 | Optim (NewtonTrustRegion) | 30563.0 | 115 | 14832 | 3 | 1.5681e-21 | true | ok | NaN | NaN | converged |
| 2 | SecondOrderOptimization | 7729.0 | 65 | 5248 | 3 | 1.5681e-21 | true | ok | NaN | NaN | grad\_tol |
| 3 | CaNNOLeS | 133979.0 | 196 | 98368 | 3 | 4.0027e-20 | true | ok | NaN | NaN | first\_order |
| 3 | Ipopt | 1.386458e6 | 403 | 44224 | 3 | 2.9303e-19 | true | ok | NaN | NaN | first\_order |
| 3 | JSOSolvers (tron) | 879687.5 | 374 | 21904 | 6 | 1.3728e-17 | true | ok | NaN | NaN | small\_residual |
| 3 | JSOSolvers (trunk) | 766458.0 | 390 | 27392 | 5 | 3.2338e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 3 | LeastSquaresOptim (Dogleg) | 15146.0 | 75 | 6864 | 4 | 4.5360e-30 | true | ok | NaN | NaN | converged |
| 3 | LeastSquaresOptim (LM) | 16438.0 | 43 | 3712 | 6 | 4.6109e-25 | true | ok | NaN | NaN | converged |
| 3 | MadNLP | 401083.0 | 442 | 42304 | 3 | 5.8727e-20 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 3 | NonlinearSolve (LM) | 119916.5 | 251 | 70688 | 9 | 1.0401e-26 | true | ok | NaN | NaN | Success |
| 3 | NonlinearSolve (TrustRegion) | 62771.0 | 134 | 295664 | 5 | 5.4234e-30 | true | ok | NaN | NaN | Success |
| 3 | Optim (Newton) | 16833.0 | 77 | 6560 | 3 | 4.0026e-20 | true | ok | NaN | NaN | converged |
| 3 | Optim (NewtonTrustRegion) | 57917.0 | 118 | 32208 | 3 | 4.0027e-20 | true | ok | NaN | NaN | converged |
| 3 | SecondOrderOptimization | 13354.0 | 65 | 10384 | 3 | 4.0027e-20 | true | ok | NaN | NaN | grad\_tol |
| 4 | CaNNOLeS | 351562.5 | 206 | 262160 | 3 | 1.3283e-17 | true | ok | NaN | NaN | first\_order |
| 4 | Ipopt | 4.222063e6 | 460 | 80880 | 4 | 2.0539e-27 | true | ok | NaN | NaN | first\_order |
| 4 | JSOSolvers (tron) | 2.6820415e6 | 406 | 26048 | 5 | 2.6585e-17 | true | ok | NaN | NaN | small\_residual |
| 4 | JSOSolvers (trunk) | 1.160292e6 | 421 | 30832 | 6 | 5.1931e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 4 | LeastSquaresOptim (Dogleg) | 29625.0 | 76 | 11248 | 4 | 1.2720e-29 | true | ok | NaN | NaN | converged |
| 4 | LeastSquaresOptim (LM) | 38833.0 | 48 | 6752 | 7 | 8.9717e-27 | true | ok | NaN | NaN | converged |
| 4 | MadNLP | 648791.5 | 451 | 63664 | 4 | 1.6731e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4 | NonlinearSolve (LM) | 957291.5 | 1313 | 960048 | 116 | 6.1913e-26 | true | ok | NaN | NaN | StalledSuccess |
| 4 | NonlinearSolve (TrustRegion) | 100791.5 | 221 | 139408 | 11 | 9.9594e-30 | true | ok | NaN | NaN | Success |
| 4 | Optim (Newton) | 37562.5 | 92 | 12240 | 4 | 1.2622e-29 | true | ok | NaN | NaN | converged |
| 4 | Optim (NewtonTrustRegion) | 173645.5 | 159 | 86736 | 4 | 1.0255e-29 | true | ok | NaN | NaN | converged |
| 4 | SecondOrderOptimization | 110313.0 | 724 | 81792 | 4 | 1.4594e-29 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 6 | CaNNOLeS | 1.657e6 | 210 | 1294096 | 3 | 2.8826e-17 | true | ok | NaN | NaN | first\_order |
| 6 | Ipopt | 3.65359375e7 | 468 | 293840 | 4 | 1.4594e-28 | true | ok | NaN | NaN | first\_order |
| 6 | JSOSolvers (tron) | 4.380979e6 | 231 | 25776 | 4 | 2.4899e-17 | true | ok | NaN | NaN | small\_residual |
| 6 | JSOSolvers (trunk) | 3.5900835e6 | 149 | 17888 | 6 | 2.6670e-18 | true | ok | NaN | NaN | first\_order |
| 6 | LeastSquaresOptim (Dogleg) | 138708.0 | 76 | 27696 | 4 | 3.5104e-29 | true | ok | NaN | NaN | converged |
| 6 | LeastSquaresOptim (LM) | 161062.5 | 44 | 19136 | 6 | 8.1515e-24 | true | ok | NaN | NaN | converged |
| 6 | MadNLP | 2.6558125e6 | 473 | 174144 | 4 | 2.2211e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 6 | NonlinearSolve (LM) | 4.132979e6 | 1323 | 3674064 | 117 | 1.9480e-25 | true | ok | NaN | NaN | StalledSuccess |
| 6 | NonlinearSolve (TrustRegion) | 380750.5 | 221 | 527872 | 11 | 3.1554e-29 | true | ok | NaN | NaN | Success |
| 6 | Optim (Newton) | 130521.0 | 92 | 35280 | 4 | 3.7076e-29 | true | ok | NaN | NaN | converged |
| 6 | Optim (NewtonTrustRegion) | 756187.0 | 163 | 263136 | 4 | 3.1160e-29 | true | ok | NaN | NaN | converged |
| 6 | SecondOrderOptimization | 277479.5 | 984 | 275184 | 4 | 3.1949e-29 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 8 | CaNNOLeS | 7.5760835e6 | 238 | 3701168 | 4 | 9.1902e-29 | true | ok | NaN | NaN | first\_order |
| 8 | Ipopt | 1.822727915e8 | 504 | 1005360 | 4 | 1.2038e-27 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers (tron) | 3.2081083e7 | 424 | 45152 | 5 | 6.8101e-19 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers (trunk) | 1.0904875e7 | 165 | 26176 | 7 | 3.6406e-18 | true | ok | NaN | NaN | first\_order |
| 8 | LeastSquaresOptim (Dogleg) | 395312.5 | 78 | 70384 | 4 | 1.0019e-28 | true | ok | NaN | NaN | converged |
| 8 | LeastSquaresOptim (LM) | 587563.0 | 50 | 56368 | 7 | 1.2047e-26 | true | ok | NaN | NaN | converged |
| 8 | MadNLP | 8.9909165e6 | 481 | 461072 | 5 | 9.1024e-22 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8 | NonlinearSolve (LM) | 1.35562085e7 | 1310 | 12052496 | 115 | 2.8661e-25 | true | ok | NaN | NaN | StalledSuccess |
| 8 | NonlinearSolve (TrustRegion) | 1.188604e6 | 229 | 1669248 | 11 | 1.1360e-28 | true | ok | NaN | NaN | Success |
| 8 | Optim (Newton) | 390083.5 | 92 | 107024 | 4 | 1.0334e-28 | true | ok | NaN | NaN | converged |
| 8 | Optim (NewtonTrustRegion) | 1.977125e6 | 163 | 764640 | 4 | 1.0334e-28 | true | ok | NaN | NaN | converged |
| 8 | SecondOrderOptimization | 668333.0 | 1249 | 756112 | 4 | 9.5058e-29 | true | ok | NaN | NaN | step\_size |
| 12 | CaNNOLeS | 5.3034083e7 | 247 | 16341312 | 4 | 3.5341e-28 | true | ok | NaN | NaN | first\_order |
| 12 | Ipopt | 2.722049e9 | 510 | 3814256 | 4 | 9.7005e-23 | true | ok | NaN | NaN | first\_order |
| 12 | JSOSolvers (tron) | 1.57420125e8 | 441 | 80816 | 5 | 4.0091e-17 | true | ok | NaN | NaN | small\_residual |
| 12 | JSOSolvers (trunk) | 6.2449e7 | 191 | 53888 | 7 | 4.9518e-18 | true | ok | NaN | NaN | first\_order |
| 12 | LeastSquaresOptim (Dogleg) | 2.477792e6 | 82 | 241136 | 4 | 3.2186e-28 | true | ok | NaN | NaN | converged |
| 12 | LeastSquaresOptim (LM) | 3.888042e6 | 50 | 211440 | 7 | 9.4561e-26 | true | ok | NaN | NaN | converged |
| 12 | MadNLP | 4.94009795e7 | 473 | 1846048 | 4 | 2.0342e-21 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 12 | NonlinearSolve (LM) | 8.40912085e7 | 1330 | 48976016 | 117 | 9.6982e-25 | true | ok | NaN | NaN | StalledSuccess |
| 12 | NonlinearSolve (TrustRegion) | 8.0153125e6 | 229 | 6971488 | 11 | 3.1397e-28 | true | ok | NaN | NaN | Success |
| 12 | Optim (Newton) | 2.936958e6 | 92 | 408208 | 4 | 3.3605e-28 | true | ok | NaN | NaN | converged |
| 12 | Optim (NewtonTrustRegion) | 1.22309165e7 | 167 | 2845440 | 4 | 3.2974e-28 | true | ok | NaN | NaN | converged |
| 12 | SecondOrderOptimization | 3.316646e6 | 1769 | 3391344 | 4 | 3.1554e-28 | true | ok | NaN | NaN | step\_size |
| 16 | CaNNOLeS | 2.6052025e8 | 259 | 53597184 | 4 | 7.8728e-28 | true | ok | NaN | NaN | first\_order |
| 16 | Ipopt | 3.1533766583e10 | 518 | 15079440 | 4 | 8.6456e-24 | true | ok | NaN | NaN | first\_order |
| 16 | JSOSolvers (tron) | 3.14506542e8 | 333 | 118560 | 5 | 8.4470e-18 | true | ok | NaN | NaN | small\_residual |
| 16 | JSOSolvers (trunk) | 2.32540333e8 | 224 | 86928 | 7 | 2.0273e-18 | true | ok | NaN | NaN | first\_order |
| 16 | LeastSquaresOptim (Dogleg) | 1.3471562e7 | 115 | 700144 | 5 | 7.3837e-28 | true | ok | NaN | NaN | converged |
| 16 | LeastSquaresOptim (LM) | 1.6891583e7 | 52 | 629760 | 7 | 9.4720e-25 | true | ok | NaN | NaN | converged |
| 16 | MadNLP | 3.55110875e8 | 509 | 5479104 | 6 | 7.7624e-28 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16 | NonlinearSolve (LM) | 3.55542833e8 | 1542 | 146843312 | 114 | 3.1155e-23 | true | ok | NaN | NaN | StalledSuccess |
| 16 | NonlinearSolve (TrustRegion) | 1.112562542e9 | 227 | 17742864 | 8 | 2.3006e-26 | true | ok | NaN | NaN | Success |
| 16 | Optim (Newton) | 1.1648604e7 | 100 | 1237712 | 4 | 7.9990e-28 | true | ok | NaN | NaN | converged |
| 16 | Optim (NewtonTrustRegion) | 3.8389541e7 | 182 | 8370992 | 4 | 7.9833e-28 | true | ok | NaN | NaN | converged |
| 16 | SecondOrderOptimization | 1.32256875e7 | 2306 | 10293888 | 4 | 7.7782e-28 | true | ok | NaN | NaN | grad\_tol |
| 20 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | LeastSquaresOptim (Dogleg) | 4.3583625e7 | 115 | 1561408 | 5 | 1.3537e-27 | true | ok | NaN | NaN | converged |
| 20 | LeastSquaresOptim (LM) | 5.8119791e7 | 52 | 1463408 | 7 | 6.3388e-24 | true | ok | NaN | NaN | converged |
| 20 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | NonlinearSolve (LM) | 1.835286708e9 | 1542 | 344999600 | 114 | 8.9594e-23 | true | ok | NaN | NaN | StalledSuccess |
| 20 | NonlinearSolve (TrustRegion) | 9.4922833e7 | 236 | 44862192 | 9 | 1.4625e-27 | true | ok | NaN | NaN | Success |
| 20 | Optim (Newton) | 3.7781791e7 | 100 | 2884880 | 4 | 1.5146e-27 | true | ok | NaN | NaN | converged |
| 20 | Optim (NewtonTrustRegion) | 1.051998335e8 | 182 | 19273520 | 4 | 1.5367e-27 | true | ok | NaN | NaN | converged |
| 20 | SecondOrderOptimization | 3.7041e7 | 2826 | 24647056 | 4 | 1.5509e-27 | true | ok | NaN | NaN | grad\_tol |
| 24 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | LeastSquaresOptim (Dogleg) | 9.6409959e7 | 98 | 3050480 | 4 | 3.4868e-27 | true | ok | NaN | NaN | converged |
| 24 | LeastSquaresOptim (LM) | 1.62162584e8 | 52 | 5443920 | 7 | 2.5782e-25 | true | ok | NaN | NaN | converged |
| 24 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | NonlinearSolve (LM) | 3.465633209e9 | 1566 | 824704240 | 116 | 1.2102e-23 | true | ok | NaN | NaN | StalledSuccess |
| 24 | NonlinearSolve (TrustRegion) | 2.28428625e8 | 227 | 85383184 | 8 | 6.3614e-27 | true | ok | NaN | NaN | Success |
| 24 | Optim (Newton) | 1.075555625e8 | 100 | 10827728 | 4 | 3.3811e-27 | true | ok | NaN | NaN | converged |
| 24 | Optim (NewtonTrustRegion) | 2.89199271e8 | 182 | 38461744 | 4 | 3.4536e-27 | true | ok | NaN | NaN | converged |
| 24 | SecondOrderOptimization | 1.045787085e8 | 3344 | 50312832 | 4 | 3.3195e-27 | true | ok | NaN | NaN | step\_size |
| 28 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | LeastSquaresOptim (Dogleg) | 2.92095042e8 | 115 | 5659184 | 5 | 5.5015e-27 | true | ok | NaN | NaN | converged |
| 28 | LeastSquaresOptim (LM) | 3.78147042e8 | 52 | 5464512 | 7 | 1.9832e-23 | true | ok | NaN | NaN | converged |
| 28 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | NonlinearSolve (LM) | 7.937677084e9 | 1542 | 1280203440 | 114 | 4.2577e-23 | true | ok | NaN | NaN | StalledSuccess |
| 28 | NonlinearSolve (TrustRegion) | 5.895840005e8 | 236 | 167077104 | 9 | 6.0379e-27 | true | ok | NaN | NaN | Success |
| 28 | Optim (Newton) | 2.58339729e8 | 100 | 10615824 | 4 | 6.5870e-27 | true | ok | NaN | NaN | converged |
| 28 | Optim (NewtonTrustRegion) | 6.19532813e8 | 182 | 69933360 | 4 | 6.3914e-27 | true | ok | NaN | NaN | converged |
| 28 | SecondOrderOptimization | 2.452294585e8 | 3866 | 92478736 | 4 | 6.4750e-27 | true | ok | NaN | NaN | grad\_tol |
| 32 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | LeastSquaresOptim (Dogleg) | 7.1417625e8 | 115 | 9295568 | 5 | 1.0530e-26 | true | ok | NaN | NaN | converged |
| 32 | LeastSquaresOptim (LM) | 9.448034165e8 | 52 | 9018016 | 7 | 9.4127e-23 | true | ok | NaN | NaN | converged |
| 32 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | NonlinearSolve (LM) | 1.7188146958e10 | 1542 | 2160329392 | 114 | 1.4478e-22 | true | ok | NaN | NaN | StalledSuccess |
| 32 | NonlinearSolve (TrustRegion) | 1.298429042e9 | 236 | 282953968 | 9 | 1.0410e-26 | true | ok | NaN | NaN | Success |
| 32 | Optim (Newton) | 6.6303825e8 | 100 | 17948432 | 4 | 1.1259e-26 | true | ok | NaN | NaN | converged |
| 32 | Optim (NewtonTrustRegion) | 1.425680541e9 | 182 | 117894448 | 4 | 1.1249e-26 | true | ok | NaN | NaN | converged |
| 32 | SecondOrderOptimization | 5.95755479e8 | 4386 | 165687168 | 4 | 1.1667e-26 | true | ok | NaN | NaN | grad\_tol |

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
