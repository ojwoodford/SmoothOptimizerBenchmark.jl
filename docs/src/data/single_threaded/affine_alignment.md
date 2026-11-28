# Benchmark Results: Dense Affine Alignment

- **Category**: small_dense
- **Scaling Metric**: Dimension n
- **Optimizer Target Model**: Standalone
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T17:54:25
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
| 1 | JuMP | 1109.6315789473683 | 2 | 32 | 2356.4444444444443 | 5 | 128 |
| 1 | NLLSModel | 78.83812949640287 | 1 | 16 | 423.7659574468085 | 1 | 32 |
| 1 | Standalone | 91.80932203389831 | 1 | 16 | 297.6190476190476 | 1 | 32 |
| 2 | JuMP | 3226.285714285714 | 2 | 32 | 7889.0 | 5 | 128 |
| 2 | NLLSModel | 111.994708994709 | 1 | 16 | 1009.5 | 1 | 32 |
| 2 | Standalone | 139.08275862068965 | 1 | 16 | 614.8787878787879 | 1 | 32 |
| 3 | JuMP | 9013.666666666666 | 2 | 32 | 40708.0 | 5 | 128 |
| 3 | NLLSModel | 199.4949494949495 | 1 | 16 | 2342.5555555555557 | 1 | 32 |
| 3 | Standalone | 229.61702127659575 | 1 | 16 | 1514.9285714285713 | 1 | 32 |
| 4 | JuMP | 20084.0 | 2 | 32 | 84167.0 | 5 | 128 |
| 4 | NLLSModel | 315.75 | 1 | 16 | 5302.0 | 1 | 32 |
| 4 | Standalone | 331.30645161290323 | 1 | 16 | 3321.4285714285716 | 1 | 32 |
| 6 | JuMP | 57750.0 | 2 | 32 | 535958.0 | 5 | 128 |
| 6 | NLLSModel | 753.074074074074 | 1 | 16 | 25375.0 | 1 | 32 |
| 6 | Standalone | 815.6923076923077 | 1 | 16 | 18209.0 | 1 | 32 |
| 8 | JuMP | 133292.0 | 2 | 32 | 1.83075e6 | 5 | 128 |
| 8 | NLLSModel | 1120.388888888889 | 1 | 16 | 102125.0 | 1 | 32 |
| 8 | Standalone | 1144.5882352941176 | 1 | 16 | 60500.0 | 1 | 32 |
| 12 | JuMP | 488667.0 | 2 | 32 | 1.4457375e7 | 5 | 128 |
| 12 | NLLSModel | 3972.1666666666665 | 1 | 16 | 913334.0 | 1 | 32 |
| 12 | Standalone | 3930.5 | 1 | 16 | 430250.0 | 1 | 32 |
| 16 | JuMP | 1.194542e6 | 2 | 32 | 6.1184542e7 | 5 | 128 |
| 16 | NLLSModel | 8416.666666666666 | 1 | 16 | 4.639916e6 | 1 | 32 |
| 16 | Standalone | 8236.0 | 1 | 16 | 2.258584e6 | 1 | 32 |
| 20 | NLLSModel | 16333.0 | 1 | 16 | 1.6571917e7 | 1 | 32 |
| 20 | Standalone | 17875.0 | 1 | 16 | 6.850458e6 | 1 | 32 |
| 24 | NLLSModel | 26708.0 | 1 | 16 | 5.8228125e7 | 1 | 32 |
| 24 | Standalone | 27833.0 | 1 | 16 | 1.9943959e7 | 1 | 32 |
| 28 | NLLSModel | 46292.0 | 1 | 16 | 1.51744e8 | 1 | 32 |
| 28 | Standalone | 45292.0 | 1 | 16 | 4.9757416e7 | 1 | 32 |
| 32 | NLLSModel | 71791.0 | 1 | 16 | 4.17704417e8 | 1 | 32 |
| 32 | Standalone | 69959.0 | 1 | 16 | 1.27448792e8 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 1 | hessian | none | dense | cholesky | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_newton | 3.7042e-5 |
| 2 | hessian | none | dense | cholesky | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_newton | 2.7208e-5 |
| 3 | hessian | none | dense | cholesky | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_newton | 5.6375e-5 |
| 4 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.000142083 |
| 6 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.0003095 |
| 8 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.000384833 |
| 12 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.002710375 |
| 16 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.012277083 |
| 20 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.040956875 |
| 24 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.134018084 |
| 28 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.344350542 |
| 32 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.888393416 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 1 | CaNNOLeS | 12771.0 | 173 | 10576 | 1 | 2.9582e-31 | true | ok | NaN | NaN | first\_order |
| 1 | Ipopt | 492125.0 | 286 | 14080 | 1 | 2.4652e-32 | true | ok | NaN | NaN | first\_order |
| 1 | JSOSolvers (tron) | 9563.0 | 134 | 7024 | 1 | 2.4652e-32 | true | ok | NaN | NaN | first\_order |
| 1 | JSOSolvers (trunk) | 4958.0 | 68 | 3376 | 1 | 5.9165e-31 | true | ok | NaN | NaN | first\_order |
| 1 | LeastSquaresOptim (Dogleg) | 3083.0 | 49 | 2224 | 2 | 2.4652e-32 | true | ok | NaN | NaN | converged |
| 1 | LeastSquaresOptim (LM) | 5417.0 | 43 | 1824 | 6 | 6.0461e-27 | true | ok | NaN | NaN | converged |
| 1 | MadNLP | 278999.5 | 426 | 29344 | 1 | 2.4652e-32 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1 | NonlinearSolve (LM) | 40875.0 | 238 | 18512 | 8 | 1.4046e-27 | true | ok | NaN | NaN | Success |
| 1 | NonlinearSolve (TrustRegion) | 22645.5 | 83 | 153904 | 3 | 2.9582e-31 | true | ok | NaN | NaN | Success |
| 1 | Optim (Newton) | 4500.0 | 51 | 2672 | 1 | 2.4652e-32 | true | ok | NaN | NaN | converged |
| 1 | Optim (NewtonTrustRegion) | 6020.5 | 61 | 3792 | 1 | 2.4652e-32 | true | ok | NaN | NaN | converged |
| 1 | SecondOrderOptimization | 5125.0 | 49 | 2720 | 1 | 2.4652e-32 | true | ok | NaN | NaN | grad\_tol |
| 2 | CaNNOLeS | 52083.5 | 180 | 33664 | 3 | 1.5681e-21 | true | ok | NaN | NaN | first\_order |
| 2 | Ipopt | 809937.5 | 400 | 26064 | 3 | 1.7745e-21 | true | ok | NaN | NaN | first\_order |
| 2 | JSOSolvers (tron) | 86958.5 | 183 | 10624 | 4 | 3.9099e-17 | true | ok | NaN | NaN | small\_residual |
| 2 | JSOSolvers (trunk) | 76604.5 | 117 | 6656 | 5 | 1.8468e-26 | true | ok | NaN | NaN | first\_order |
| 2 | LeastSquaresOptim (Dogleg) | 8541.5 | 75 | 4448 | 4 | 1.2819e-30 | true | ok | NaN | NaN | converged |
| 2 | LeastSquaresOptim (LM) | 9250.0 | 43 | 2352 | 6 | 7.7875e-26 | true | ok | NaN | NaN | converged |
| 2 | MadNLP | 296021.0 | 442 | 32960 | 3 | 5.1040e-21 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2 | NonlinearSolve (LM) | 60374.5 | 238 | 30384 | 8 | 3.0007e-26 | true | ok | NaN | NaN | Success |
| 2 | NonlinearSolve (TrustRegion) | 44333.5 | 123 | 267440 | 5 | 1.6763e-30 | true | ok | NaN | NaN | Success |
| 2 | Optim (Newton) | 9708.0 | 77 | 4304 | 3 | 1.5681e-21 | true | ok | NaN | NaN | converged |
| 2 | Optim (NewtonTrustRegion) | 27021.0 | 115 | 14832 | 3 | 1.5681e-21 | true | ok | NaN | NaN | converged |
| 2 | SecondOrderOptimization | 8708.5 | 49 | 3760 | 3 | 1.5681e-21 | true | ok | NaN | NaN | grad\_tol |
| 3 | CaNNOLeS | 143979.0 | 199 | 111424 | 3 | 4.0027e-20 | true | ok | NaN | NaN | first\_order |
| 3 | Ipopt | 1.4251875e6 | 403 | 44224 | 3 | 2.9303e-19 | true | ok | NaN | NaN | first\_order |
| 3 | JSOSolvers (tron) | 929083.5 | 374 | 21904 | 6 | 1.3728e-17 | true | ok | NaN | NaN | small\_residual |
| 3 | JSOSolvers (trunk) | 1.777375e6 | 390 | 27392 | 5 | 3.2338e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 3 | LeastSquaresOptim (Dogleg) | 15812.0 | 75 | 6864 | 4 | 4.5360e-30 | true | ok | NaN | NaN | converged |
| 3 | LeastSquaresOptim (LM) | 18229.0 | 43 | 3712 | 6 | 4.6109e-25 | true | ok | NaN | NaN | converged |
| 3 | MadNLP | 434896.0 | 442 | 42304 | 3 | 5.8727e-20 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 3 | NonlinearSolve (LM) | 138770.5 | 251 | 70688 | 9 | 1.0401e-26 | true | ok | NaN | NaN | Success |
| 3 | NonlinearSolve (TrustRegion) | 73771.0 | 134 | 295664 | 5 | 5.4234e-30 | true | ok | NaN | NaN | Success |
| 3 | Optim (Newton) | 19875.0 | 77 | 6560 | 3 | 4.0026e-20 | true | ok | NaN | NaN | converged |
| 3 | Optim (NewtonTrustRegion) | 64958.5 | 118 | 32208 | 3 | 4.0027e-20 | true | ok | NaN | NaN | converged |
| 3 | SecondOrderOptimization | 16375.0 | 49 | 6832 | 3 | 4.0027e-20 | true | ok | NaN | NaN | grad\_tol |
| 4 | CaNNOLeS | 355500.0 | 209 | 296464 | 3 | 1.3283e-17 | true | ok | NaN | NaN | first\_order |
| 4 | Ipopt | 4.4349375e6 | 460 | 80880 | 4 | 2.0539e-27 | true | ok | NaN | NaN | first\_order |
| 4 | JSOSolvers (tron) | 2.732521e6 | 406 | 26048 | 5 | 2.6585e-17 | true | ok | NaN | NaN | small\_residual |
| 4 | JSOSolvers (trunk) | 1.224833e6 | 421 | 30832 | 6 | 5.1931e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 4 | LeastSquaresOptim (Dogleg) | 32187.5 | 76 | 11248 | 4 | 1.2720e-29 | true | ok | NaN | NaN | converged |
| 4 | LeastSquaresOptim (LM) | 40520.5 | 48 | 6752 | 7 | 8.9717e-27 | true | ok | NaN | NaN | converged |
| 4 | MadNLP | 666770.5 | 451 | 63664 | 4 | 1.6731e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4 | NonlinearSolve (LM) | 955896.0 | 1313 | 960048 | 116 | 6.1913e-26 | true | ok | NaN | NaN | StalledSuccess |
| 4 | NonlinearSolve (TrustRegion) | 104291.5 | 221 | 139408 | 11 | 9.9594e-30 | true | ok | NaN | NaN | Success |
| 4 | Optim (Newton) | 32624.5 | 92 | 12240 | 4 | 1.2622e-29 | true | ok | NaN | NaN | converged |
| 4 | Optim (NewtonTrustRegion) | 177792.0 | 159 | 86736 | 4 | 1.0255e-29 | true | ok | NaN | NaN | converged |
| 4 | SecondOrderOptimization | 101187.0 | 680 | 68576 | 4 | 1.4594e-29 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 6 | CaNNOLeS | 1.659979e6 | 213 | 1428240 | 3 | 2.8826e-17 | true | ok | NaN | NaN | first\_order |
| 6 | Ipopt | 4.0182417e7 | 468 | 293840 | 4 | 1.4594e-28 | true | ok | NaN | NaN | first\_order |
| 6 | JSOSolvers (tron) | 4.4670835e6 | 231 | 25776 | 4 | 2.4899e-17 | true | ok | NaN | NaN | small\_residual |
| 6 | JSOSolvers (trunk) | 3.643125e6 | 149 | 17888 | 6 | 2.6670e-18 | true | ok | NaN | NaN | first\_order |
| 6 | LeastSquaresOptim (Dogleg) | 126146.0 | 76 | 27696 | 4 | 3.5104e-29 | true | ok | NaN | NaN | converged |
| 6 | LeastSquaresOptim (LM) | 162667.0 | 44 | 19136 | 6 | 8.1515e-24 | true | ok | NaN | NaN | converged |
| 6 | MadNLP | 2.7219165e6 | 473 | 174144 | 4 | 2.2211e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 6 | NonlinearSolve (LM) | 4.236646e6 | 1323 | 3674064 | 117 | 1.9480e-25 | true | ok | NaN | NaN | StalledSuccess |
| 6 | NonlinearSolve (TrustRegion) | 376895.5 | 221 | 527872 | 11 | 3.1554e-29 | true | ok | NaN | NaN | Success |
| 6 | Optim (Newton) | 133312.5 | 92 | 35280 | 4 | 3.7076e-29 | true | ok | NaN | NaN | converged |
| 6 | Optim (NewtonTrustRegion) | 745104.0 | 163 | 263136 | 4 | 3.1160e-29 | true | ok | NaN | NaN | converged |
| 6 | SecondOrderOptimization | 259520.5 | 940 | 220768 | 4 | 3.1949e-29 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 8 | CaNNOLeS | 7.7793335e6 | 241 | 4084144 | 4 | 9.1902e-29 | true | ok | NaN | NaN | first\_order |
| 8 | Ipopt | 1.88096e8 | 504 | 1005360 | 4 | 1.2038e-27 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers (tron) | 3.27914995e7 | 424 | 45152 | 5 | 6.8101e-19 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers (trunk) | 1.11691875e7 | 165 | 26176 | 7 | 3.6406e-18 | true | ok | NaN | NaN | first\_order |
| 8 | LeastSquaresOptim (Dogleg) | 407458.5 | 78 | 70384 | 4 | 1.0019e-28 | true | ok | NaN | NaN | converged |
| 8 | LeastSquaresOptim (LM) | 606104.5 | 50 | 56368 | 7 | 1.2047e-26 | true | ok | NaN | NaN | converged |
| 8 | MadNLP | 9.3747915e6 | 481 | 461072 | 5 | 9.1024e-22 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8 | NonlinearSolve (LM) | 1.3502479e7 | 1310 | 12052496 | 115 | 2.8661e-25 | true | ok | NaN | NaN | StalledSuccess |
| 8 | NonlinearSolve (TrustRegion) | 1.200146e6 | 229 | 1669248 | 11 | 1.1360e-28 | true | ok | NaN | NaN | Success |
| 8 | Optim (Newton) | 393416.5 | 92 | 107024 | 4 | 1.0334e-28 | true | ok | NaN | NaN | converged |
| 8 | Optim (NewtonTrustRegion) | 2.0449795e6 | 163 | 764640 | 4 | 1.0334e-28 | true | ok | NaN | NaN | converged |
| 8 | SecondOrderOptimization | 612750.0 | 1203 | 600448 | 4 | 9.5058e-29 | true | ok | NaN | NaN | step\_size |
| 12 | CaNNOLeS | 6.0378375e7 | 250 | 18123072 | 4 | 3.5341e-28 | true | ok | NaN | NaN | first\_order |
| 12 | Ipopt | 3.344168792e9 | 510 | 3814256 | 4 | 9.7005e-23 | true | ok | NaN | NaN | first\_order |
| 12 | JSOSolvers (tron) | 1.877292915e8 | 441 | 80816 | 5 | 4.0091e-17 | true | ok | NaN | NaN | small\_residual |
| 12 | JSOSolvers (trunk) | 7.2191271e7 | 191 | 53888 | 7 | 4.9518e-18 | true | ok | NaN | NaN | first\_order |
| 12 | LeastSquaresOptim (Dogleg) | 2.7607915e6 | 82 | 241136 | 4 | 3.2186e-28 | true | ok | NaN | NaN | converged |
| 12 | LeastSquaresOptim (LM) | 4.2881665e6 | 50 | 211440 | 7 | 9.4561e-26 | true | ok | NaN | NaN | converged |
| 12 | MadNLP | 6.87570415e7 | 473 | 1846048 | 4 | 2.0342e-21 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 12 | NonlinearSolve (LM) | 9.2202042e7 | 1330 | 48976016 | 117 | 9.6982e-25 | true | ok | NaN | NaN | StalledSuccess |
| 12 | NonlinearSolve (TrustRegion) | 8.207917e6 | 229 | 6971488 | 11 | 3.1397e-28 | true | ok | NaN | NaN | Success |
| 12 | Optim (Newton) | 2.6242295e6 | 92 | 408208 | 4 | 3.3605e-28 | true | ok | NaN | NaN | converged |
| 12 | Optim (NewtonTrustRegion) | 1.19887085e7 | 167 | 2845440 | 4 | 3.2974e-28 | true | ok | NaN | NaN | converged |
| 12 | SecondOrderOptimization | 3.1702705e6 | 1723 | 2652416 | 4 | 3.1554e-28 | true | ok | NaN | NaN | step\_size |
| 16 | CaNNOLeS | 2.94706396e8 | 262 | 58078208 | 4 | 7.8728e-28 | true | ok | NaN | NaN | first\_order |
| 16 | Ipopt | 3.7068394709e10 | 461 | 14094016 | 3 | 1.1174e-11 | false | timeout | NaN | NaN | max\_time; cost test passes |
| 16 | JSOSolvers (tron) | 3.74452542e8 | 333 | 118560 | 5 | 8.4470e-18 | true | ok | NaN | NaN | small\_residual |
| 16 | JSOSolvers (trunk) | 2.90973875e8 | 224 | 86928 | 7 | 2.0273e-18 | true | ok | NaN | NaN | first\_order |
| 16 | LeastSquaresOptim (Dogleg) | 1.44533745e7 | 115 | 700144 | 5 | 7.3837e-28 | true | ok | NaN | NaN | converged |
| 16 | LeastSquaresOptim (LM) | 1.8546792e7 | 52 | 629760 | 7 | 9.4720e-25 | true | ok | NaN | NaN | converged |
| 16 | MadNLP | 4.22830792e8 | 509 | 5479104 | 6 | 7.7624e-28 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16 | NonlinearSolve (LM) | 2.689625167e9 | 1542 | 146843312 | 114 | 3.1155e-23 | true | ok | NaN | NaN | StalledSuccess |
| 16 | NonlinearSolve (TrustRegion) | 3.1254709e7 | 227 | 17742864 | 8 | 2.3006e-26 | true | ok | NaN | NaN | Success |
| 16 | Optim (Newton) | 1.2366125e7 | 100 | 1237712 | 4 | 7.9990e-28 | true | ok | NaN | NaN | converged |
| 16 | Optim (NewtonTrustRegion) | 4.0738209e7 | 182 | 8370992 | 4 | 7.9833e-28 | true | ok | NaN | NaN | converged |
| 16 | SecondOrderOptimization | 1.3175062e7 | 2255 | 8035328 | 4 | 7.7782e-28 | true | ok | NaN | NaN | grad\_tol |
| 20 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 16 |
| 20 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | LeastSquaresOptim (Dogleg) | 4.9109333e7 | 115 | 1561408 | 5 | 1.3537e-27 | true | ok | NaN | NaN | converged |
| 20 | LeastSquaresOptim (LM) | 6.2302292e7 | 52 | 1463408 | 7 | 6.3388e-24 | true | ok | NaN | NaN | converged |
| 20 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | NonlinearSolve (LM) | 1.272441542e9 | 1542 | 345163440 | 114 | 8.9594e-23 | true | ok | NaN | NaN | StalledSuccess |
| 20 | NonlinearSolve (TrustRegion) | 1.00125979e8 | 236 | 44862192 | 9 | 1.4625e-27 | true | ok | NaN | NaN | Success |
| 20 | Optim (Newton) | 4.1167959e7 | 100 | 2884880 | 4 | 1.5146e-27 | true | ok | NaN | NaN | converged |
| 20 | Optim (NewtonTrustRegion) | 1.186385205e8 | 182 | 19273520 | 4 | 1.5367e-27 | true | ok | NaN | NaN | converged |
| 20 | SecondOrderOptimization | 4.2711708e7 | 2775 | 19208976 | 4 | 1.5509e-27 | true | ok | NaN | NaN | grad\_tol |
| 24 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 16 |
| 24 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | LeastSquaresOptim (Dogleg) | 1.00443709e8 | 98 | 5557232 | 4 | 3.4868e-27 | true | ok | NaN | NaN | converged |
| 24 | LeastSquaresOptim (LM) | 1.678005415e8 | 52 | 5443920 | 7 | 2.5782e-25 | true | ok | NaN | NaN | converged |
| 24 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | NonlinearSolve (LM) | 4.552981125e9 | 1566 | 886340848 | 116 | 1.2102e-23 | true | ok | NaN | NaN | StalledSuccess |
| 24 | NonlinearSolve (TrustRegion) | 2.36210041e8 | 227 | 85383184 | 8 | 6.3614e-27 | true | ok | NaN | NaN | Success |
| 24 | Optim (Newton) | 1.075326209e9 | 100 | 5814224 | 4 | 3.3811e-27 | true | ok | NaN | NaN | converged |
| 24 | Optim (NewtonTrustRegion) | 3.127879165e8 | 182 | 69853488 | 4 | 3.4536e-27 | true | ok | NaN | NaN | converged |
| 24 | SecondOrderOptimization | 1.07706833e8 | 3293 | 39185920 | 4 | 3.3195e-27 | true | ok | NaN | NaN | step\_size |
| 28 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 16 |
| 28 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | LeastSquaresOptim (Dogleg) | 3.03064833e8 | 115 | 5659184 | 5 | 5.5015e-27 | true | ok | NaN | NaN | converged |
| 28 | LeastSquaresOptim (LM) | 4.03534583e8 | 52 | 5464512 | 7 | 1.9832e-23 | true | ok | NaN | NaN | converged |
| 28 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | NonlinearSolve (LM) | 8.737540958e9 | 1542 | 1283529392 | 114 | 4.2577e-23 | true | ok | NaN | NaN | StalledSuccess |
| 28 | NonlinearSolve (TrustRegion) | 1.201444291e9 | 236 | 167077104 | 9 | 6.0379e-27 | true | ok | NaN | NaN | Success |
| 28 | Optim (Newton) | 2.81079792e8 | 100 | 10845200 | 4 | 6.5870e-27 | true | ok | NaN | NaN | converged |
| 28 | Optim (NewtonTrustRegion) | 6.87798792e8 | 182 | 71424304 | 4 | 6.3914e-27 | true | ok | NaN | NaN | converged |
| 28 | SecondOrderOptimization | 6.019949585e8 | 3815 | 72002704 | 4 | 6.4750e-27 | true | ok | NaN | NaN | grad\_tol |
| 32 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 16 |
| 32 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | LeastSquaresOptim (Dogleg) | 7.647498745e8 | 115 | 9295568 | 5 | 1.0530e-26 | true | ok | NaN | NaN | converged |
| 32 | LeastSquaresOptim (LM) | 1.06943175e9 | 52 | 9018016 | 7 | 9.4127e-23 | true | ok | NaN | NaN | converged |
| 32 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | NonlinearSolve (LM) | 1.9923778333e10 | 1542 | 2160329392 | 114 | 1.4478e-22 | true | ok | NaN | NaN | StalledSuccess |
| 32 | NonlinearSolve (TrustRegion) | 2.216232833e9 | 236 | 282953968 | 9 | 1.0410e-26 | true | ok | NaN | NaN | Success |
| 32 | Optim (Newton) | 6.865013955e8 | 100 | 17948432 | 4 | 1.1259e-26 | true | ok | NaN | NaN | converged |
| 32 | Optim (NewtonTrustRegion) | 1.498005292e9 | 182 | 117894448 | 4 | 1.1249e-26 | true | ok | NaN | NaN | converged |
| 32 | SecondOrderOptimization | 1.463015833e9 | 4335 | 122036992 | 4 | 1.1667e-26 | true | ok | NaN | NaN | grad\_tol |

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
