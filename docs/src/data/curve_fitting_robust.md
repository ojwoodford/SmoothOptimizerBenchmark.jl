# Benchmark Results: Robust Exponential Curve Fitting

- **Category**: medium_dense
- **Scaling Metric**: Data Points m
- **Optimizer Target Model**: Standalone (fudged)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T21:02:26
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=8, Julia threads=8, BLAS threads=8
- **Git Commit**: 70ed700
- **Dependency Commits**: BlockLinearSystems v0.3.9, DampedLinearSolve v0.2.1, NLLSModel v0.3.1, OptimizationVariableInterface v0.3.0, SecondOrderOptimization v0.3.1

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 64 | JuMP (fudged) | 90.27631578947368 | 1 | 16 | 23833.0 | 1 | 32 |
| 64 | NLLSModel (Static) | 382.8490566037736 | 1 | 16 | 1037.5 | 1 | 32 |
| 64 | Standalone (fudged) | 491.46153846153845 | 1 | 16 | 1937.5 | 1 | 32 |
| 128 | JuMP (fudged) | 89.63414634146342 | 1 | 16 | 50042.0 | 1 | 32 |
| 128 | NLLSModel (Static) | 702.5862068965517 | 1 | 16 | 2025.0 | 1 | 32 |
| 128 | Standalone (fudged) | 909.4347826086956 | 1 | 16 | 3673.5 | 1 | 32 |
| 256 | JuMP (fudged) | 89.16101694915254 | 1 | 16 | 94584.0 | 1 | 32 |
| 256 | NLLSModel (Static) | 842.0 | 1 | 16 | 3975.0 | 1 | 32 |
| 256 | Standalone (fudged) | 1791.6666666666667 | 1 | 16 | 7319.333333333333 | 1 | 32 |
| 512 | JuMP (fudged) | 88.63135593220339 | 1 | 16 | 190750.0 | 1 | 32 |
| 512 | NLLSModel (Static) | 931.1739130434783 | 1 | 16 | 7903.0 | 1 | 32 |
| 512 | Standalone (fudged) | 3632.0 | 1 | 16 | 14667.0 | 1 | 32 |
| 1024 | JuMP (fudged) | 89.08839779005525 | 1 | 16 | 392291.0 | 1 | 32 |
| 1024 | NLLSModel (Static) | 1705.1538461538462 | 1 | 16 | 11625.0 | 1 | 32 |
| 1024 | Standalone (fudged) | 7403.0 | 1 | 16 | 29417.0 | 1 | 32 |
| 2048 | JuMP (fudged) | 88.6359649122807 | 1 | 16 | 978083.0 | 1 | 32 |
| 2048 | NLLSModel (Static) | 2312.5 | 1 | 16 | 17375.0 | 1 | 32 |
| 2048 | Standalone (fudged) | 16375.0 | 1 | 16 | 82417.0 | 1 | 32 |
| 4096 | JuMP (fudged) | 88.17427385892117 | 1 | 16 | 2.934625e6 | 1 | 32 |
| 4096 | NLLSModel (Static) | 3687.5 | 1 | 16 | 33250.0 | 1 | 32 |
| 4096 | Standalone (fudged) | 30916.0 | 1 | 16 | 119334.0 | 1 | 32 |
| 8192 | JuMP (fudged) | 88.08333333333333 | 1 | 16 | 8.280041e6 | 1 | 32 |
| 8192 | NLLSModel (Static) | 6472.333333333333 | 1 | 16 | 69000.0 | 1 | 32 |
| 8192 | Standalone (fudged) | 60833.0 | 1 | 16 | 239583.0 | 1 | 32 |
| 16384 | JuMP (fudged) | 89.33474576271186 | 1 | 16 | 1.8228958e7 | 1 | 32 |
| 16384 | NLLSModel (Static) | 12000.0 | 1 | 16 | 130834.0 | 1 | 32 |
| 16384 | Standalone (fudged) | 122208.0 | 1 | 16 | 479916.0 | 1 | 32 |
| 32768 | JuMP (fudged) | 88.10169491525424 | 1 | 16 | 3.9295167e7 | 1 | 32 |
| 32768 | NLLSModel (Static) | 22834.0 | 1 | 16 | 257125.0 | 1 | 32 |
| 32768 | Standalone (fudged) | 242666.0 | 1 | 16 | 958250.0 | 1 | 32 |
| 65536 | JuMP (fudged) | 88.09745762711864 | 1 | 16 | 8.3155042e7 | 1 | 32 |
| 65536 | NLLSModel (Static) | 44917.0 | 1 | 16 | 523583.0 | 1 | 32 |
| 65536 | Standalone (fudged) | 487250.0 | 1 | 16 | 1.929875e6 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommendations are pinned: computed before this run (`data/pinned_recommendations.toml`), not asked again. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 64 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 4.8625e-5 |
| 128 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 6.275e-5 |
| 256 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.022937416 |
| 512 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.0001475 |
| 1024 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.396719167 |
| 2048 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.27497225 |
| 4096 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.000170209 |
| 8192 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.000207792 |
| 16384 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.000322625 |
| 32768 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.000571 |
| 65536 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.002113 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 64 | CaNNOLeS (fudged) | 430312.5 | 248 | 73296 | 14 | 9.2008e-01 | true | ok | NaN | NaN | first\_order |
| 64 | Ipopt | 2.224e6 | 693 | 71120 | 8 | 9.2008e-01 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers | 679125.0 | 640 | 152416 | 14 | 9.2008e-01 | true | ok | NaN | NaN | first\_order |
| 64 | LeastSquaresOptim (fudged) | 34083.0 | 144 | 6960 | 10 | 9.2008e-01 | true | ok | NaN | NaN | converged |
| 64 | MadNLP | 852625.0 | 769 | 54432 | 9 | 9.2008e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 64 | NonlinearSolve (fudged) | 280125.0 | 1103 | 2872800 | 21 | 9.2008e-01 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 64 | Optim | 55062.5 | 301 | 22160 | 8 | 9.2008e-01 | true | ok | NaN | NaN | converged |
| 64 | SecondOrderOptimization | 12041.5 | 15 | 1136 | 9 | 9.2008e-01 | true | ok | NaN | NaN | rel\_dcost |
| 128 | CaNNOLeS (fudged) | 8.2212705e6 | 1407 | 492288 | 76 | 1.8517e+00 | true | ok | NaN | NaN | first\_order |
| 128 | Ipopt | 7.213771e6 | 1295 | 230528 | 14 | 1.8517e+00 | true | ok | NaN | NaN | first\_order |
| 128 | JSOSolvers | 1.641271e6 | 796 | 366368 | 19 | 1.8517e+00 | true | ok | NaN | NaN | first\_order |
| 128 | LeastSquaresOptim (fudged) | 67833.5 | 161 | 8688 | 12 | 1.8517e+00 | true | ok | NaN | NaN | converged |
| 128 | MadNLP | 1.5892915e6 | 897 | 55040 | 10 | 1.8517e+00 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 128 | NonlinearSolve (fudged) | 537208.0 | 1725 | 4472784 | 23 | 1.8517e+00 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 128 | Optim | 81917.0 | 301 | 22160 | 8 | 1.8517e+00 | true | ok | NaN | NaN | converged |
| 128 | SecondOrderOptimization | 25167.0 | 15 | 1136 | 9 | 1.8517e+00 | true | ok | NaN | NaN | rel\_dcost |
| 256 | CaNNOLeS (fudged) | 3.531271e6 | 434 | 344464 | 31 | 3.7582e+00 | true | ok | NaN | NaN | first\_order |
| 256 | Ipopt | 1.14239375e7 | 1163 | 303344 | 13 | 3.7582e+00 | true | ok | NaN | NaN | first\_order |
| 256 | JSOSolvers | 9.4013625e7 | 59474 | 16050896 | 367 | 3.7582e+00 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 256 | LeastSquaresOptim (fudged) | 149063.0 | 172 | 11056 | 12 | 3.7582e+00 | true | ok | NaN | NaN | converged |
| 256 | MadNLP | 1.809125e6 | 712 | 51280 | 7 | 3.7582e+00 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 256 | NonlinearSolve (fudged) | 994125.0 | 1455 | 3858576 | 32 | 3.7582e+00 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 256 | Optim | 216125.0 | 436 | 33040 | 13 | 3.7582e+00 | true | ok | NaN | NaN | converged |
| 256 | SecondOrderOptimization | 78249.5 | 15 | 1136 | 14 | 3.7582e+00 | true | ok | NaN | NaN | rel\_dcost |
| 512 | CaNNOLeS (fudged) | 3.7201875e6 | 334 | 551552 | 16 | 7.4865e+00 | true | ok | NaN | NaN | first\_order |
| 512 | Ipopt | 2.00838125e7 | 1175 | 606224 | 11 | 7.4865e+00 | true | ok | NaN | NaN | first\_order |
| 512 | JSOSolvers | 4.855365e8 | 21717 | 26406832 | 355 | 7.4865e+00 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 512 | LeastSquaresOptim (fudged) | 233208.5 | 150 | 14256 | 11 | 7.4865e+00 | true | ok | NaN | NaN | converged |
| 512 | MadNLP | 4.5990205e6 | 778 | 58448 | 12 | 7.4865e+00 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 512 | NonlinearSolve (fudged) | 1.194084e6 | 1125 | 3388128 | 17 | 7.4865e+00 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 512 | Optim | 247145.5 | 301 | 22160 | 8 | 7.4865e+00 | true | ok | NaN | NaN | converged |
| 512 | SecondOrderOptimization | 98625.0 | 15 | 1136 | 9 | 7.4865e+00 | true | ok | NaN | NaN | rel\_dcost |
| 1024 | CaNNOLeS (fudged) | 6.826542e6 | 313 | 1125536 | 13 | 1.4950e+01 | true | ok | NaN | NaN | first\_order |
| 1024 | Ipopt | 3.8031708e7 | 1043 | 972784 | 11 | 1.4950e+01 | true | ok | NaN | NaN | first\_order |
| 1024 | JSOSolvers | 1.32099834e8 | 20651 | 49680944 | 333 | 1.4950e+01 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 1024 | LeastSquaresOptim (fudged) | 356583.5 | 120 | 21296 | 8 | 1.4950e+01 | true | ok | NaN | NaN | converged |
| 1024 | MadNLP | 7.846396e6 | 761 | 54912 | 10 | 1.4950e+01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1024 | NonlinearSolve (fudged) | 2.884416e6 | 1345 | 5061632 | 23 | 1.4950e+01 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 1024 | Optim | 404917.0 | 274 | 19984 | 7 | 1.4950e+01 | true | ok | NaN | NaN | converged |
| 1024 | SecondOrderOptimization | 113270.5 | 41 | 2704 | 8 | 1.4950e+01 | true | ok | NaN | NaN | rel\_dcost |
| 2048 | CaNNOLeS (fudged) | 2.2236e7 | 320 | 2127168 | 14 | 2.9833e+01 | true | ok | NaN | NaN | first\_order |
| 2048 | Ipopt | 1.52152583e8 | 1532 | 2868416 | 16 | 2.9833e+01 | true | ok | NaN | NaN | first\_order |
| 2048 | JSOSolvers | 3.71913333e8 | 21162 | 101383952 | 344 | 2.9833e+01 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 2048 | LeastSquaresOptim (fudged) | 942583.0 | 133 | 38192 | 9 | 2.9833e+01 | true | ok | NaN | NaN | converged |
| 2048 | MadNLP | 1.36535417e8 | 2171 | 85600 | 22 | 2.9833e+01 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 2048 | NonlinearSolve (fudged) | 5.197334e6 | 1433 | 7526720 | 14 | 2.9833e+01 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 2048 | Optim | 903875.0 | 274 | 19984 | 7 | 2.9833e+01 | true | ok | NaN | NaN | converged |
| 2048 | SecondOrderOptimization | 201687.5 | 43 | 2896 | 9 | 2.9833e+01 | true | ok | NaN | NaN | rel\_dcost |
| 4096 | CaNNOLeS (fudged) | 6.1025875e7 | 313 | 4121760 | 13 | 5.9807e+01 | true | ok | NaN | NaN | first\_order |
| 4096 | Ipopt | 2.731087915e8 | 1221 | 4703088 | 12 | 5.9807e+01 | true | ok | NaN | NaN | first\_order |
| 4096 | JSOSolvers | 1.558095583e9 | 21069 | 201357040 | 342 | 5.9807e+01 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 4096 | LeastSquaresOptim (fudged) | 1.6673125e6 | 120 | 70448 | 8 | 5.9807e+01 | true | ok | NaN | NaN | converged |
| 4096 | MadNLP | 4.45322417e8 | 2162 | 85072 | 18 | 5.9807e+01 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 4096 | NonlinearSolve (fudged) | 7.369792e6 | 993 | 8144640 | 12 | 5.9807e+01 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 4096 | Optim | 1.58125e6 | 274 | 19984 | 7 | 5.9807e+01 | true | ok | NaN | NaN | converged |
| 4096 | SecondOrderOptimization | 427833.5 | 43 | 2896 | 9 | 5.9807e+01 | true | ok | NaN | NaN | rel\_dcost |
| 8192 | CaNNOLeS (fudged) | 1.68229042e8 | 313 | 7759008 | 13 | 1.1959e+02 | true | ok | NaN | NaN | first\_order |
| 8192 | Ipopt | 5.84547479e8 | 1170 | 8967392 | 11 | 1.1959e+02 | true | ok | NaN | NaN | first\_order |
| 8192 | JSOSolvers | 4.949556458e9 | 21471 | 410098224 | 351 | 1.1959e+02 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 8192 | LeastSquaresOptim (fudged) | 2.8454795e6 | 120 | 135984 | 8 | 1.1959e+02 | true | ok | NaN | NaN | converged |
| 8192 | MadNLP | 7.52076333e8 | 1601 | 71616 | 14 | 1.1959e+02 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 8192 | NonlinearSolve (fudged) | 2.0031917e7 | 1411 | 19993072 | 12 | 1.1959e+02 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 8192 | Optim | 3.044167e6 | 274 | 19984 | 7 | 1.1959e+02 | true | ok | NaN | NaN | converged |
| 8192 | SecondOrderOptimization | 602438.0 | 43 | 2896 | 8 | 1.1959e+02 | true | ok | NaN | NaN | rel\_dcost |
| 16384 | CaNNOLeS (fudged) | 3.84410958e8 | 313 | 15033504 | 13 | 2.3926e+02 | true | ok | NaN | NaN | first\_order |
| 16384 | Ipopt | 6.039488375e9 | 1169 | 17304976 | 11 | 2.3926e+02 | true | ok | NaN | NaN | first\_order |
| 16384 | JSOSolvers | 1.3376430166e10 | 20633 | 786649328 | 329 | 2.3926e+02 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 16384 | LeastSquaresOptim (fudged) | 6.0664375e6 | 120 | 267056 | 8 | 2.3926e+02 | true | ok | NaN | NaN | converged |
| 16384 | MadNLP | 3.187672792e9 | 2327 | 85664 | 18 | 2.3926e+02 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 16384 | NonlinearSolve (fudged) | 4.7376291e7 | 1565 | 40797472 | 14 | 2.3926e+02 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 16384 | Optim | 6.07225e6 | 274 | 19984 | 7 | 2.3926e+02 | true | ok | NaN | NaN | converged |
| 16384 | SecondOrderOptimization | 1.756875e6 | 43 | 2896 | 9 | 2.3926e+02 | true | ok | NaN | NaN | rel\_dcost |
| 32768 | CaNNOLeS (fudged) | 8.028642295e8 | 326 | 30107168 | 13 | 4.7821e+02 | true | ok | NaN | NaN | first\_order |
| 32768 | Ipopt | 7.927306583e9 | 1280 | 36735328 | 13 | 4.7821e+02 | true | ok | NaN | NaN | first\_order |
| 32768 | JSOSolvers | 2.8005912e10 | 20904 | 1594321040 | 336 | 4.7821e+02 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 32768 | LeastSquaresOptim (fudged) | 1.20910835e7 | 120 | 529200 | 8 | 4.7821e+02 | true | ok | NaN | NaN | converged |
| 32768 | MadNLP | 7.61674792e8 | 803 | 57024 | 9 | 4.7821e+02 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32768 | NonlinearSolve (fudged) | 9.18415e7 | 1543 | 76922320 | 13 | 4.7821e+02 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 32768 | Optim | 1.2065521e7 | 274 | 19984 | 7 | 4.7821e+02 | true | ok | NaN | NaN | converged |
| 32768 | SecondOrderOptimization | 2.5479165e6 | 43 | 2896 | 8 | 4.7821e+02 | true | ok | NaN | NaN | rel\_dcost |
| 65536 | CaNNOLeS (fudged) | 1.75855125e9 | 321 | 59975040 | 14 | 9.5686e+02 | true | ok | NaN | NaN | first\_order |
| 65536 | Ipopt | 1.3922463834e10 | 1629 | 93672368 | 17 | 9.5686e+02 | true | ok | NaN | NaN | first\_order |
| 65536 | JSOSolvers | 3.0140578333e10 | 9654 | 1489196800 | 159 | 9.5686e+02 | false | timeout | NaN | NaN | max\_time; cost test passes |
| 65536 | LeastSquaresOptim (fudged) | 2.40133545e7 | 120 | 1053488 | 8 | 9.5686e+02 | true | ok | NaN | NaN | converged |
| 65536 | MadNLP | 2.063232917e9 | 883 | 63200 | 12 | 9.5686e+02 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 65536 | NonlinearSolve (fudged) | 2.44867167e8 | 1807 | 176100752 | 21 | 9.5686e+02 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 65536 | Optim | 2.4427209e7 | 274 | 19984 | 7 | 9.5686e+02 | true | ok | NaN | NaN | converged |
| 65536 | SecondOrderOptimization | 7.043625e6 | 43 | 2896 | 9 | 9.5686e+02 | true | ok | NaN | NaN | rel\_dcost |

---

## Recommendation Followed

What each row other than SecondOrderOptimization's ran of the case's recommendation: its package's method for the recommended iterator where it has one, else its nearest, and the package's option for the recommended linear solve where it offers one, else its default.

| Size | Row | Iterator | Linear Solve |
|:---|:---|:---|:---|
| 64 | CaNNOLeS (fudged) | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 64 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 64 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 64 | LeastSquaresOptim (fudged) | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 64 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 64 | NonlinearSolve (fudged) | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 64 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 128 | CaNNOLeS (fudged) | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 128 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 128 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 128 | LeastSquaresOptim (fudged) | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 128 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 128 | NonlinearSolve (fudged) | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 128 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 256 | CaNNOLeS (fudged) | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 256 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 256 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 256 | LeastSquaresOptim (fudged) | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 256 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 256 | NonlinearSolve (fudged) | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 256 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 512 | CaNNOLeS (fudged) | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 512 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 512 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 512 | LeastSquaresOptim (fudged) | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 512 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 512 | NonlinearSolve (fudged) | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 512 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1024 | CaNNOLeS (fudged) | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1024 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1024 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 1024 | LeastSquaresOptim (fudged) | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 1024 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 1024 | NonlinearSolve (fudged) | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 1024 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2048 | CaNNOLeS (fudged) | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 2048 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 2048 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 2048 | LeastSquaresOptim (fudged) | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 2048 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 2048 | NonlinearSolve (fudged) | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 2048 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4096 | CaNNOLeS (fudged) | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 4096 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 4096 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 4096 | LeastSquaresOptim (fudged) | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 4096 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 4096 | NonlinearSolve (fudged) | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 4096 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8192 | CaNNOLeS (fudged) | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 8192 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 8192 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 8192 | LeastSquaresOptim (fudged) | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 8192 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 8192 | NonlinearSolve (fudged) | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 8192 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 16384 | CaNNOLeS (fudged) | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 16384 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 16384 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 16384 | LeastSquaresOptim (fudged) | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 16384 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 16384 | NonlinearSolve (fudged) | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 16384 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32768 | CaNNOLeS (fudged) | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 32768 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 32768 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 32768 | LeastSquaresOptim (fudged) | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 32768 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 32768 | NonlinearSolve (fudged) | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 32768 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 65536 | CaNNOLeS (fudged) | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 65536 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 65536 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 65536 | LeastSquaresOptim (fudged) | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 65536 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 65536 | NonlinearSolve (fudged) | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 65536 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
