# Benchmark Results: Robust Exponential Curve Fitting

- **Category**: medium_dense
- **Scaling Metric**: Data Points m
- **Optimizer Target Model**: Standalone (fudged)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T21:25:47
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
| 64 | JuMP (fudged) | 26416.0 | 2 | 32 | 60459.0 | 5 | 128 |
| 64 | NLLSModel (Static) | 428.8333333333333 | 1 | 16 | 1212.6842105263158 | 1 | 32 |
| 64 | Standalone (fudged) | 601.2 | 1 | 16 | 2212.5 | 1 | 32 |
| 128 | JuMP (fudged) | 52583.0 | 2 | 32 | 119333.0 | 5 | 128 |
| 128 | NLLSModel (Static) | 809.3076923076923 | 1 | 16 | 2092.6666666666665 | 1 | 32 |
| 128 | Standalone (fudged) | 1047.9 | 1 | 16 | 4025.0 | 1 | 32 |
| 256 | JuMP (fudged) | 102166.0 | 2 | 32 | 225459.0 | 5 | 128 |
| 256 | NLLSModel (Static) | 1467.2142857142858 | 1 | 16 | 4433.4 | 1 | 32 |
| 256 | Standalone (fudged) | 2050.0 | 1 | 16 | 7569.666666666667 | 1 | 32 |
| 512 | JuMP (fudged) | 273875.0 | 2 | 32 | 503542.0 | 5 | 128 |
| 512 | NLLSModel (Static) | 2940.5714285714284 | 1 | 16 | 8278.0 | 1 | 32 |
| 512 | Standalone (fudged) | 4125.0 | 1 | 16 | 16000.0 | 1 | 32 |
| 1024 | JuMP (fudged) | 541125.0 | 2 | 32 | 1.589959e6 | 5 | 128 |
| 1024 | NLLSModel (Static) | 5666.666666666667 | 1 | 16 | 17459.0 | 1 | 32 |
| 1024 | Standalone (fudged) | 8722.333333333334 | 1 | 16 | 32083.0 | 1 | 32 |
| 2048 | JuMP (fudged) | 1.681e6 | 2 | 32 | 4.131042e6 | 5 | 128 |
| 2048 | NLLSModel (Static) | 11209.0 | 1 | 16 | 36083.0 | 1 | 32 |
| 2048 | Standalone (fudged) | 20209.0 | 1 | 16 | 78041.0 | 1 | 32 |
| 4096 | JuMP (fudged) | 4.970917e6 | 2 | 32 | 1.3097125e7 | 5 | 128 |
| 4096 | NLLSModel (Static) | 22375.0 | 1 | 16 | 69458.0 | 1 | 32 |
| 4096 | Standalone (fudged) | 38250.0 | 1 | 16 | 126125.0 | 1 | 32 |
| 8192 | JuMP (fudged) | 1.1410417e7 | 2 | 32 | 3.0621792e7 | 5 | 128 |
| 8192 | NLLSModel (Static) | 45041.0 | 1 | 16 | 142042.0 | 1 | 32 |
| 8192 | Standalone (fudged) | 68000.0 | 1 | 16 | 281042.0 | 1 | 32 |
| 16384 | JuMP (fudged) | 2.85965e7 | 2 | 32 | 6.7904625e7 | 5 | 128 |
| 16384 | NLLSModel (Static) | 99834.0 | 1 | 16 | 273583.0 | 1 | 32 |
| 16384 | Standalone (fudged) | 134833.0 | 1 | 16 | 566625.0 | 1 | 32 |
| 32768 | JuMP (fudged) | 5.2716416e7 | 2 | 32 | 1.3789475e8 | 5 | 128 |
| 32768 | NLLSModel (Static) | 183833.0 | 1 | 16 | 550667.0 | 1 | 32 |
| 32768 | Standalone (fudged) | 270959.0 | 1 | 16 | 1.033584e6 | 1 | 32 |
| 65536 | JuMP (fudged) | 1.13729833e8 | 2 | 32 | 3.00508917e8 | 5 | 128 |
| 65536 | NLLSModel (Static) | 367750.0 | 1 | 16 | 1.0875e6 | 1 | 32 |
| 65536 | Standalone (fudged) | 564292.0 | 1 | 16 | 2.002917e6 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 64 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 1.525e-5 |
| 128 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 1.0792e-5 |
| 256 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 1.5375e-5 |
| 512 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 2.8166e-5 |
| 1024 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 5.125e-5 |
| 2048 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 9.95e-5 |
| 4096 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.000220958 |
| 8192 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.000390459 |
| 16384 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.000772667 |
| 32768 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.001547417 |
| 65536 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.0030985 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 64 | CaNNOLeS (fudged) | 494645.5 | 214 | 80176 | 14 | 9.2008e-01 | true | ok | NaN | NaN | first\_order |
| 64 | Ipopt | 2.4169995e6 | 678 | 67696 | 8 | 9.2008e-01 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers (tron) | 1.658146e6 | 453 | 25696 | 23 | 9.2008e-01 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers (trunk) | 728417.0 | 184 | 11824 | 14 | 9.2008e-01 | true | ok | NaN | NaN | first\_order |
| 64 | LeastSquaresOptim (Dogleg, fudged) | 33396.0 | 144 | 6960 | 10 | 9.2008e-01 | true | ok | NaN | NaN | converged |
| 64 | LeastSquaresOptim (LM, fudged) | 33708.5 | 47 | 2944 | 7 | 9.2008e-01 | true | ok | NaN | NaN | converged |
| 64 | MadNLP | 961291.5 | 580 | 32464 | 9 | 9.2008e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 64 | NonlinearSolve (LM, fudged) | 625041.5 | 1453 | 246432 | 143 | 9.2008e-01 | true | ok | NaN | NaN | StalledSuccess |
| 64 | NonlinearSolve (TrustRegion, fudged) | 246833.0 | 1103 | 2872800 | 21 | 9.2008e-01 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 64 | Optim (Newton) | 59979.5 | 191 | 7152 | 11 | 9.2008e-01 | true | ok | NaN | NaN | converged |
| 64 | Optim (NewtonTrustRegion) | 51583.0 | 301 | 22160 | 8 | 9.2008e-01 | true | ok | NaN | NaN | converged |
| 64 | SecondOrderOptimization | 16000.0 | 42 | 2528 | 9 | 9.2008e-01 | true | ok | NaN | NaN | rel\_dcost |
| 128 | CaNNOLeS (fudged) | 9.097583e6 | 869 | 165328 | 76 | 1.8517e+00 | true | ok | NaN | NaN | first\_order |
| 128 | Ipopt | 7.5776875e6 | 1211 | 146368 | 14 | 1.8517e+00 | true | ok | NaN | NaN | first\_order |
| 128 | JSOSolvers (tron) | 2.352458e6 | 367 | 25376 | 15 | 1.8517e+00 | true | ok | NaN | NaN | first\_order |
| 128 | JSOSolvers (trunk) | 1.8044585e6 | 217 | 16672 | 19 | 1.8517e+00 | true | ok | NaN | NaN | first\_order |
| 128 | LeastSquaresOptim (Dogleg, fudged) | 68646.0 | 161 | 8688 | 12 | 1.8517e+00 | true | ok | NaN | NaN | converged |
| 128 | LeastSquaresOptim (LM, fudged) | 86625.0 | 55 | 4288 | 9 | 1.8517e+00 | true | ok | NaN | NaN | converged |
| 128 | MadNLP | 2.074104e6 | 702 | 34448 | 10 | 1.8517e+00 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 128 | NonlinearSolve (LM, fudged) | 1.057771e6 | 1412 | 391664 | 138 | 1.8517e+00 | true | ok | NaN | NaN | StalledSuccess |
| 128 | NonlinearSolve (TrustRegion, fudged) | 643667.0 | 1725 | 4472784 | 23 | 1.8517e+00 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 128 | Optim (Newton) | 127874.5 | 227 | 8240 | 13 | 1.8517e+00 | true | ok | NaN | NaN | converged |
| 128 | Optim (NewtonTrustRegion) | 84687.5 | 301 | 22160 | 8 | 1.8517e+00 | true | ok | NaN | NaN | converged |
| 128 | SecondOrderOptimization | 32395.5 | 42 | 2528 | 9 | 1.8517e+00 | true | ok | NaN | NaN | rel\_dcost |
| 256 | CaNNOLeS (fudged) | 3.994771e6 | 287 | 287568 | 31 | 3.7582e+00 | true | ok | NaN | NaN | first\_order |
| 256 | Ipopt | 1.1582479e7 | 1061 | 214784 | 13 | 3.7582e+00 | true | ok | NaN | NaN | first\_order |
| 256 | JSOSolvers (tron) | 1.8746875e7 | 1237 | 78624 | 57 | 3.7582e+00 | false | not_converged | NaN | NaN | small\_step; cost test passes |
| 256 | JSOSolvers (trunk) | 4.1410667e7 | 3613 | 191392 | 367 | 3.7582e+00 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 256 | LeastSquaresOptim (Dogleg, fudged) | 155729.5 | 172 | 11056 | 12 | 3.7582e+00 | true | ok | NaN | NaN | converged |
| 256 | LeastSquaresOptim (LM, fudged) | 228854.5 | 69 | 6656 | 12 | 3.7582e+00 | true | ok | NaN | NaN | converged |
| 256 | MadNLP | 2.352563e6 | 546 | 31856 | 7 | 3.7582e+00 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 256 | NonlinearSolve (LM, fudged) | 2.770479e6 | 2290 | 1131600 | 192 | 3.7582e+00 | true | ok | NaN | NaN | StalledSuccess |
| 256 | NonlinearSolve (TrustRegion, fudged) | 1.117833e6 | 1455 | 3858576 | 32 | 3.7582e+00 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 256 | Optim (Newton) | 285062.5 | 225 | 8272 | 14 | 3.7582e+00 | true | ok | NaN | NaN | converged |
| 256 | Optim (NewtonTrustRegion) | 226208.5 | 436 | 33040 | 13 | 3.7582e+00 | true | ok | NaN | NaN | converged |
| 256 | SecondOrderOptimization | 107250.0 | 42 | 2528 | 14 | 3.7582e+00 | true | ok | NaN | NaN | rel\_dcost |
| 512 | CaNNOLeS (fudged) | 4.38975e6 | 264 | 590880 | 16 | 7.4865e+00 | true | ok | NaN | NaN | first\_order |
| 512 | Ipopt | 2.19923125e7 | 1049 | 422944 | 11 | 7.4865e+00 | true | ok | NaN | NaN | first\_order |
| 512 | JSOSolvers (tron) | 1.34835415e7 | 481 | 51792 | 22 | 7.4865e+00 | true | ok | NaN | NaN | first\_order |
| 512 | JSOSolvers (trunk) | 7.900625e7 | 3493 | 197856 | 355 | 7.4865e+00 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 512 | LeastSquaresOptim (Dogleg, fudged) | 245875.0 | 150 | 14256 | 11 | 7.4865e+00 | true | ok | NaN | NaN | converged |
| 512 | LeastSquaresOptim (LM, fudged) | 306791.5 | 53 | 10240 | 8 | 7.4865e+00 | true | ok | NaN | NaN | converged |
| 512 | MadNLP | 6.2812085e6 | 544 | 31984 | 12 | 7.4865e+00 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 512 | NonlinearSolve (LM, fudged) | 3.6722915e6 | 1696 | 1582192 | 138 | 7.4865e+00 | true | ok | NaN | NaN | StalledSuccess |
| 512 | NonlinearSolve (TrustRegion, fudged) | 1.272458e6 | 1125 | 3388128 | 17 | 7.4865e+00 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 512 | Optim (Newton) | 379875.0 | 196 | 7280 | 11 | 7.4865e+00 | true | ok | NaN | NaN | converged |
| 512 | Optim (NewtonTrustRegion) | 247749.5 | 301 | 22160 | 8 | 7.4865e+00 | true | ok | NaN | NaN | converged |
| 512 | SecondOrderOptimization | 120437.5 | 42 | 2528 | 9 | 7.4865e+00 | true | ok | NaN | NaN | rel\_dcost |
| 1024 | CaNNOLeS (fudged) | 9.0304375e6 | 258 | 1150720 | 13 | 1.4950e+01 | true | ok | NaN | NaN | first\_order |
| 1024 | Ipopt | 4.65461665e7 | 957 | 634368 | 11 | 1.4950e+01 | true | ok | NaN | NaN | first\_order |
| 1024 | JSOSolvers (tron) | 7.1337791e7 | 987 | 109632 | 42 | 1.4950e+01 | false | not_converged | NaN | NaN | small\_step; cost test passes |
| 1024 | JSOSolvers (trunk) | 1.51502792e8 | 3334 | 214800 | 333 | 1.4950e+01 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 1024 | LeastSquaresOptim (Dogleg, fudged) | 368271.0 | 120 | 21296 | 8 | 1.4950e+01 | true | ok | NaN | NaN | converged |
| 1024 | LeastSquaresOptim (LM, fudged) | 603750.0 | 53 | 18432 | 8 | 1.4950e+01 | true | ok | NaN | NaN | converged |
| 1024 | MadNLP | 1.20729375e7 | 558 | 32144 | 10 | 1.4950e+01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1024 | NonlinearSolve (LM, fudged) | 7.376062e6 | 1663 | 3023616 | 135 | 1.4950e+01 | true | ok | NaN | NaN | StalledSuccess |
| 1024 | NonlinearSolve (TrustRegion, fudged) | 2.859042e6 | 1345 | 5061632 | 23 | 1.4950e+01 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 1024 | Optim (Newton) | 491604.0 | 134 | 5360 | 7 | 1.4950e+01 | true | ok | NaN | NaN | converged |
| 1024 | Optim (NewtonTrustRegion) | 410916.5 | 274 | 19984 | 7 | 1.4950e+01 | true | ok | NaN | NaN | converged |
| 1024 | SecondOrderOptimization | 188916.5 | 42 | 2528 | 8 | 1.4950e+01 | true | ok | NaN | NaN | rel\_dcost |
| 2048 | CaNNOLeS (fudged) | 3.045925e7 | 262 | 2140032 | 14 | 2.9833e+01 | true | ok | NaN | NaN | first\_order |
| 2048 | Ipopt | 1.723733335e8 | 1368 | 1579264 | 16 | 2.9833e+01 | true | ok | NaN | NaN | first\_order |
| 2048 | JSOSolvers (tron) | 2.005965e8 | 938 | 164624 | 38 | 2.9833e+01 | false | not_converged | NaN | NaN | small\_step; cost test passes |
| 2048 | JSOSolvers (trunk) | 4.50360042e8 | 3410 | 267600 | 344 | 2.9833e+01 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 2048 | LeastSquaresOptim (Dogleg, fudged) | 914937.5 | 133 | 38192 | 9 | 2.9833e+01 | true | ok | NaN | NaN | converged |
| 2048 | LeastSquaresOptim (LM, fudged) | 1.2188545e6 | 53 | 34816 | 8 | 2.9833e+01 | true | ok | NaN | NaN | converged |
| 2048 | MadNLP | 2.27266834e8 | 1502 | 47568 | 19 | 2.9833e+01 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 2048 | NonlinearSolve (LM, fudged) | 1.44642705e7 | 1663 | 5995264 | 135 | 2.9833e+01 | true | ok | NaN | NaN | StalledSuccess |
| 2048 | NonlinearSolve (TrustRegion, fudged) | 5.171417e6 | 1433 | 7526720 | 14 | 2.9833e+01 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 2048 | Optim (Newton) | 1.336604e6 | 160 | 6192 | 9 | 2.9833e+01 | true | ok | NaN | NaN | converged |
| 2048 | Optim (NewtonTrustRegion) | 918125.0 | 274 | 19984 | 7 | 2.9833e+01 | true | ok | NaN | NaN | converged |
| 2048 | SecondOrderOptimization | 537416.5 | 42 | 2528 | 9 | 2.9833e+01 | true | ok | NaN | NaN | rel\_dcost |
| 4096 | CaNNOLeS (fudged) | 8.2106e7 | 262 | 4224832 | 13 | 5.9807e+01 | true | ok | NaN | NaN | first\_order |
| 4096 | Ipopt | 2.931606875e8 | 1102 | 2857040 | 12 | 5.9807e+01 | true | ok | NaN | NaN | first\_order |
| 4096 | JSOSolvers (tron) | 9.06734708e8 | 1062 | 285264 | 48 | 5.9807e+01 | false | not_converged | NaN | NaN | small\_step; cost test passes |
| 4096 | JSOSolvers (trunk) | 1.987023959e9 | 3396 | 365232 | 342 | 5.9807e+01 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 4096 | LeastSquaresOptim (Dogleg, fudged) | 1.6317295e6 | 120 | 70448 | 8 | 5.9807e+01 | true | ok | NaN | NaN | converged |
| 4096 | LeastSquaresOptim (LM, fudged) | 2.400375e6 | 53 | 67584 | 8 | 5.9807e+01 | true | ok | NaN | NaN | converged |
| 4096 | MadNLP | 6.175925e8 | 1452 | 46640 | 15 | 5.9807e+01 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 4096 | NonlinearSolve (LM, fudged) | 2.69464375e7 | 1641 | 13903712 | 133 | 5.9807e+01 | true | ok | NaN | NaN | StalledSuccess |
| 4096 | NonlinearSolve (TrustRegion, fudged) | 7.522375e6 | 993 | 8144640 | 12 | 5.9807e+01 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 4096 | Optim (Newton) | 2.4169375e6 | 147 | 5776 | 8 | 5.9807e+01 | true | ok | NaN | NaN | converged |
| 4096 | Optim (NewtonTrustRegion) | 1.7875e6 | 274 | 19984 | 7 | 5.9807e+01 | true | ok | NaN | NaN | converged |
| 4096 | SecondOrderOptimization | 1.0289375e6 | 42 | 2528 | 9 | 5.9807e+01 | true | ok | NaN | NaN | rel\_dcost |
| 8192 | CaNNOLeS (fudged) | 1.850296665e8 | 264 | 7911264 | 13 | 1.1959e+02 | true | ok | NaN | NaN | first\_order |
| 8192 | Ipopt | 5.903672295e8 | 1055 | 5400976 | 11 | 1.1959e+02 | true | ok | NaN | NaN | first\_order |
| 8192 | JSOSolvers (tron) | 2.185728291e9 | 1023 | 512768 | 44 | 1.1959e+02 | false | not_converged | NaN | NaN | small\_step; cost test passes |
| 8192 | JSOSolvers (trunk) | 5.906611917e9 | 3456 | 564720 | 351 | 1.1959e+02 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 8192 | LeastSquaresOptim (Dogleg, fudged) | 3.267271e6 | 120 | 135984 | 8 | 1.1959e+02 | true | ok | NaN | NaN | converged |
| 8192 | LeastSquaresOptim (LM, fudged) | 4.806917e6 | 53 | 133120 | 8 | 1.1959e+02 | true | ok | NaN | NaN | converged |
| 8192 | MadNLP | 1.041872375e9 | 1030 | 39760 | 11 | 1.1959e+02 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 8192 | NonlinearSolve (LM, fudged) | 5.34933955e7 | 1641 | 23275360 | 133 | 1.1959e+02 | true | ok | NaN | NaN | StalledSuccess |
| 8192 | NonlinearSolve (TrustRegion, fudged) | 2.0733125e7 | 1411 | 19993072 | 12 | 1.1959e+02 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 8192 | Optim (Newton) | 3.8909795e6 | 134 | 5360 | 7 | 1.1959e+02 | true | ok | NaN | NaN | converged |
| 8192 | Optim (NewtonTrustRegion) | 3.2321045e6 | 274 | 19984 | 7 | 1.1959e+02 | true | ok | NaN | NaN | converged |
| 8192 | SecondOrderOptimization | 1.4821245e6 | 42 | 2528 | 8 | 1.1959e+02 | true | ok | NaN | NaN | rel\_dcost |
| 16384 | CaNNOLeS (fudged) | 4.02337125e8 | 266 | 15316864 | 13 | 2.3926e+02 | true | ok | NaN | NaN | first\_order |
| 16384 | Ipopt | 1.20648925e9 | 1061 | 10445472 | 11 | 2.3926e+02 | true | ok | NaN | NaN | first\_order |
| 16384 | JSOSolvers (tron) | 4.935044667e9 | 934 | 967248 | 36 | 2.3926e+02 | false | not_converged | NaN | NaN | small\_step; cost test passes |
| 16384 | JSOSolvers (trunk) | 1.511153475e10 | 3339 | 952320 | 334 | 2.3926e+02 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 16384 | LeastSquaresOptim (Dogleg, fudged) | 5.998125e6 | 120 | 267056 | 8 | 2.3926e+02 | true | ok | NaN | NaN | converged |
| 16384 | LeastSquaresOptim (LM, fudged) | 9.7276045e6 | 53 | 264192 | 8 | 2.3926e+02 | true | ok | NaN | NaN | converged |
| 16384 | MadNLP | 4.844834791e9 | 1632 | 49520 | 15 | 2.3926e+02 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 16384 | NonlinearSolve (LM, fudged) | 1.08967917e8 | 1641 | 42018656 | 133 | 2.3926e+02 | true | ok | NaN | NaN | StalledSuccess |
| 16384 | NonlinearSolve (TrustRegion, fudged) | 5.71335e7 | 1565 | 40797472 | 14 | 2.3926e+02 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 16384 | Optim (Newton) | 8.9542295e6 | 147 | 5776 | 8 | 2.3926e+02 | true | ok | NaN | NaN | converged |
| 16384 | Optim (NewtonTrustRegion) | 6.6533335e6 | 274 | 19984 | 7 | 2.3926e+02 | true | ok | NaN | NaN | converged |
| 16384 | SecondOrderOptimization | 4.1368125e6 | 42 | 2528 | 9 | 2.3926e+02 | true | ok | NaN | NaN | rel\_dcost |
| 32768 | CaNNOLeS (fudged) | 9.54042833e8 | 277 | 31095072 | 13 | 4.7821e+02 | true | ok | NaN | NaN | first\_order |
| 32768 | Ipopt | 2.783750833e9 | 1165 | 21438192 | 13 | 4.7821e+02 | true | ok | NaN | NaN | first\_order |
| 32768 | JSOSolvers (tron) | 1.1432133375e10 | 1035 | 1889600 | 45 | 4.7821e+02 | false | not_converged | NaN | NaN | small\_step; cost test passes |
| 32768 | JSOSolvers (trunk) | 2.9294324e10 | 3376 | 1740528 | 338 | 4.7821e+02 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 32768 | LeastSquaresOptim (Dogleg, fudged) | 1.18220835e7 | 120 | 529200 | 8 | 4.7821e+02 | true | ok | NaN | NaN | converged |
| 32768 | LeastSquaresOptim (LM, fudged) | 1.9201833e7 | 53 | 526336 | 8 | 4.7821e+02 | true | ok | NaN | NaN | converged |
| 32768 | MadNLP | 1.42841775e9 | 592 | 32656 | 9 | 4.7821e+02 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32768 | NonlinearSolve (LM, fudged) | 2.19204875e8 | 1641 | 79505248 | 133 | 4.7821e+02 | true | ok | NaN | NaN | StalledSuccess |
| 32768 | NonlinearSolve (TrustRegion, fudged) | 9.1096583e7 | 1543 | 76922320 | 13 | 4.7821e+02 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 32768 | Optim (Newton) | 1.52378545e7 | 134 | 5360 | 7 | 4.7821e+02 | true | ok | NaN | NaN | converged |
| 32768 | Optim (NewtonTrustRegion) | 1.25555e7 | 274 | 19984 | 7 | 4.7821e+02 | true | ok | NaN | NaN | converged |
| 32768 | SecondOrderOptimization | 5.7661455e6 | 42 | 2528 | 8 | 4.7821e+02 | true | ok | NaN | NaN | rel\_dcost |
| 65536 | CaNNOLeS (fudged) | 1.878811875e9 | 275 | 72611968 | 14 | 9.5686e+02 | true | ok | NaN | NaN | first\_order |
| 65536 | Ipopt | 7.801102125e9 | 1465 | 53487744 | 17 | 9.5686e+02 | true | ok | NaN | NaN | first\_order |
| 65536 | JSOSolvers (tron) | 2.2407348167e10 | 997 | 3722784 | 40 | 9.5686e+02 | false | not_converged | NaN | NaN | small\_step; cost test passes |
| 65536 | JSOSolvers (trunk) | 3.0038159875e10 | 1335 | 3209376 | 142 | 9.5686e+02 | false | timeout | NaN | NaN | max\_time; cost test passes |
| 65536 | LeastSquaresOptim (Dogleg, fudged) | 2.3612209e7 | 120 | 1053488 | 8 | 9.5686e+02 | true | ok | NaN | NaN | converged |
| 65536 | LeastSquaresOptim (LM, fudged) | 3.8755083e7 | 53 | 1050624 | 8 | 9.5686e+02 | true | ok | NaN | NaN | converged |
| 65536 | MadNLP | 4.197804542e9 | 622 | 33232 | 12 | 9.5686e+02 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 65536 | NonlinearSolve (LM, fudged) | 4.51935083e8 | 1641 | 154478432 | 133 | 9.5686e+02 | true | ok | NaN | NaN | StalledSuccess |
| 65536 | NonlinearSolve (TrustRegion, fudged) | 2.46849167e8 | 1807 | 176100752 | 21 | 9.5686e+02 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 65536 | Optim (Newton) | 3.5782333e7 | 147 | 5776 | 8 | 9.5686e+02 | true | ok | NaN | NaN | converged |
| 65536 | Optim (NewtonTrustRegion) | 2.52998335e7 | 274 | 19984 | 7 | 9.5686e+02 | true | ok | NaN | NaN | converged |
| 65536 | SecondOrderOptimization | 1.69592705e7 | 42 | 2528 | 9 | 9.5686e+02 | true | ok | NaN | NaN | rel\_dcost |

---

## Linear Solve Followed

What each row other than SecondOrderOptimization's ran of the case's recommended linear solve: the package's option where it offers one, else its default.

| Size | Row | Linear Solve |
|:---|:---|:---|
| 64 | CaNNOLeS (fudged) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 64 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 64 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 64 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 64 | LeastSquaresOptim (Dogleg, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 64 | LeastSquaresOptim (LM, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 64 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 64 | NonlinearSolve (LM, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 64 | NonlinearSolve (TrustRegion, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 64 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 64 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 128 | CaNNOLeS (fudged) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 128 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 128 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 128 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 128 | LeastSquaresOptim (Dogleg, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 128 | LeastSquaresOptim (LM, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 128 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 128 | NonlinearSolve (LM, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 128 | NonlinearSolve (TrustRegion, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 128 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 128 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 256 | CaNNOLeS (fudged) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 256 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 256 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 256 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 256 | LeastSquaresOptim (Dogleg, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 256 | LeastSquaresOptim (LM, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 256 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 256 | NonlinearSolve (LM, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 256 | NonlinearSolve (TrustRegion, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 256 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 256 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 512 | CaNNOLeS (fudged) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 512 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 512 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 512 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 512 | LeastSquaresOptim (Dogleg, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 512 | LeastSquaresOptim (LM, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 512 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 512 | NonlinearSolve (LM, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 512 | NonlinearSolve (TrustRegion, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 512 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 512 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1024 | CaNNOLeS (fudged) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1024 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1024 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1024 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1024 | LeastSquaresOptim (Dogleg, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 1024 | LeastSquaresOptim (LM, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 1024 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 1024 | NonlinearSolve (LM, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 1024 | NonlinearSolve (TrustRegion, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 1024 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1024 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2048 | CaNNOLeS (fudged) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 2048 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 2048 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 2048 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 2048 | LeastSquaresOptim (Dogleg, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 2048 | LeastSquaresOptim (LM, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 2048 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 2048 | NonlinearSolve (LM, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 2048 | NonlinearSolve (TrustRegion, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 2048 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2048 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4096 | CaNNOLeS (fudged) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 4096 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 4096 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 4096 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 4096 | LeastSquaresOptim (Dogleg, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 4096 | LeastSquaresOptim (LM, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 4096 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 4096 | NonlinearSolve (LM, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 4096 | NonlinearSolve (TrustRegion, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 4096 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4096 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8192 | CaNNOLeS (fudged) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 8192 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 8192 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 8192 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 8192 | LeastSquaresOptim (Dogleg, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 8192 | LeastSquaresOptim (LM, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 8192 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 8192 | NonlinearSolve (LM, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 8192 | NonlinearSolve (TrustRegion, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 8192 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8192 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 16384 | CaNNOLeS (fudged) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 16384 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 16384 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 16384 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 16384 | LeastSquaresOptim (Dogleg, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 16384 | LeastSquaresOptim (LM, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 16384 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 16384 | NonlinearSolve (LM, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 16384 | NonlinearSolve (TrustRegion, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 16384 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 16384 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32768 | CaNNOLeS (fudged) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 32768 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 32768 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 32768 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 32768 | LeastSquaresOptim (Dogleg, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 32768 | LeastSquaresOptim (LM, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 32768 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 32768 | NonlinearSolve (LM, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 32768 | NonlinearSolve (TrustRegion, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 32768 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32768 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 65536 | CaNNOLeS (fudged) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 65536 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 65536 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 65536 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 65536 | LeastSquaresOptim (Dogleg, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 65536 | LeastSquaresOptim (LM, fudged) | yes: LeastSquaresOptim.Cholesky() |
| 65536 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 65536 | NonlinearSolve (LM, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 65536 | NonlinearSolve (TrustRegion, fudged) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 65536 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 65536 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
