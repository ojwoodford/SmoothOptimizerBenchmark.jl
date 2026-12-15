# Benchmark Results: Multilateration

- **Category**: small_dense
- **Scaling Metric**: Dimension d
- **Optimizer Target Model**: Standalone
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T22:53:33
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=8, Julia threads=8, BLAS threads=8
- **Git Commit**: 47f0ed1
- **Dependency Commits**: BlockLinearSystems v0.3.9, DampedLinearSolve v0.2.1, NLLSModel v0.3.1, OptimizationVariableInterface v0.3.0, SecondOrderOptimization v0.3.1

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 2 | JuMP | 1449.4285714285713 | 1 | 16 | 3267.8571428571427 | 1 | 32 |
| 2 | NLLSModel (Static) | 78.53956834532374 | 1 | 16 | 108.65071770334929 | 1 | 32 |
| 2 | Standalone | 93.94090909090909 | 1 | 16 | 297.8805970149254 | 1 | 32 |
| 3 | JuMP | 2630.25 | 1 | 16 | 5823.0 | 1 | 32 |
| 3 | NLLSModel (Static) | 90.09649122807018 | 1 | 16 | 150.96376811594203 | 1 | 32 |
| 3 | Standalone | 108.16062176165804 | 1 | 16 | 386.45098039215685 | 1 | 32 |
| 4 | JuMP | 3812.5 | 1 | 16 | 8903.0 | 1 | 32 |
| 4 | NLLSModel (Static) | 140.5977653631285 | 1 | 16 | 211.375 | 1 | 32 |
| 4 | Standalone | 132.46896551724137 | 1 | 16 | 471.8837209302326 | 1 | 32 |
| 5 | JuMP | 5614.75 | 1 | 16 | 13333.0 | 1 | 32 |
| 5 | NLLSModel (Static) | 156.52631578947367 | 1 | 16 | 331.98387096774195 | 1 | 32 |
| 5 | Standalone | 153.42635658914728 | 1 | 16 | 603.5454545454545 | 1 | 32 |
| 6 | JuMP | 7680.333333333333 | 1 | 16 | 18917.0 | 1 | 32 |
| 6 | NLLSModel (Static) | 176.38345864661653 | 1 | 16 | 418.3673469387755 | 1 | 32 |
| 6 | Standalone | 180.43478260869566 | 1 | 16 | 720.6666666666666 | 1 | 32 |
| 7 | JuMP | 10146.0 | 1 | 16 | 26875.0 | 1 | 32 |
| 7 | NLLSModel (Static) | 201.69026548672565 | 1 | 16 | 845.0 | 1 | 32 |
| 7 | Standalone | 204.46391752577318 | 1 | 16 | 928.5714285714286 | 1 | 32 |
| 8 | JuMP | 13167.0 | 1 | 16 | 33541.0 | 1 | 32 |
| 8 | NLLSModel (Static) | 226.43434343434345 | 1 | 16 | 1060.4 | 1 | 32 |
| 8 | Standalone | 237.5952380952381 | 1 | 16 | 1039.4736842105262 | 1 | 32 |
| 10 | JuMP | 19417.0 | 1 | 16 | 52958.0 | 1 | 32 |
| 10 | NLLSModel (Static) | 296.6666666666667 | 1 | 16 | 1822.9166666666667 | 1 | 32 |
| 10 | Standalone | 310.9076923076923 | 1 | 16 | 1541.642857142857 | 1 | 32 |
| 12 | JuMP | 24958.0 | 1 | 16 | 117542.0 | 1 | 32 |
| 12 | NLLSModel (Static) | 389.14285714285717 | 1 | 16 | 2328.6666666666665 | 1 | 32 |
| 12 | Standalone | 415.81632653061223 | 1 | 16 | 2220.8 | 1 | 32 |
| 14 | JuMP | 33875.0 | 1 | 16 | 158917.0 | 1 | 32 |
| 14 | NLLSModel (Static) | 494.1860465116279 | 1 | 16 | 2583.375 | 1 | 32 |
| 14 | Standalone | 533.7837837837837 | 1 | 16 | 2827.4285714285716 | 1 | 32 |
| 16 | JuMP | 44375.0 | 1 | 16 | 208334.0 | 1 | 32 |
| 16 | NLLSModel (Static) | 625.0 | 1 | 16 | 3652.777777777778 | 1 | 32 |
| 16 | Standalone | 658.6538461538462 | 1 | 16 | 3472.1666666666665 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommendations are pinned: computed before this run (`data/pinned_recommendations.toml`), not asked again. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 2 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 4.4208e-5 |
| 3 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 1.229162 |
| 4 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 1.385181417 |
| 5 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 1.459382834 |
| 6 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 1.48659575 |
| 7 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 1.589909708 |
| 8 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 1.89585075 |
| 10 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 2.245525833 |
| 12 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 2.733577167 |
| 14 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.42233775 |
| 16 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 1.24257425 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 2 | CaNNOLeS | 20208.0 | 188 | 13040 | 4 | 9.7541e-04 | true | ok | NaN | NaN | first\_order |
| 2 | Ipopt | 617041.5 | 459 | 23120 | 4 | 9.7541e-04 | true | ok | NaN | NaN | first\_order |
| 2 | JSOSolvers | 21167.0 | 209 | 12032 | 4 | 9.7541e-04 | true | ok | NaN | NaN | first\_order |
| 2 | LeastSquaresOptim | 5875.0 | 88 | 3776 | 5 | 9.7541e-04 | true | ok | NaN | NaN | converged |
| 2 | MadNLP | 282250.0 | 537 | 40112 | 4 | 9.7541e-04 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2 | NonlinearSolve | 101792.0 | 1303 | 3260896 | 9 | 9.7541e-04 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 2 | Optim | 12583.0 | 173 | 10448 | 4 | 9.7541e-04 | true | ok | NaN | NaN | converged |
| 2 | SecondOrderOptimization | 1541.0 | 15 | 1056 | 4 | 9.7541e-04 | true | ok | NaN | NaN | rel\_dcost |
| 3 | CaNNOLeS | 35875.0 | 193 | 17808 | 5 | 5.8709e-04 | true | ok | NaN | NaN | first\_order |
| 3 | Ipopt | 645312.5 | 460 | 25312 | 4 | 5.8709e-04 | true | ok | NaN | NaN | first\_order |
| 3 | JSOSolvers | 42563.0 | 273 | 19008 | 5 | 5.8709e-04 | true | ok | NaN | NaN | first\_order |
| 3 | LeastSquaresOptim | 6666.0 | 88 | 3952 | 5 | 5.8709e-04 | true | ok | NaN | NaN | converged |
| 3 | MadNLP | 296208.0 | 537 | 40512 | 4 | 5.8709e-04 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 3 | NonlinearSolve | 226959.0 | 2783 | 7098256 | 57 | 5.8709e-04 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 3 | Optim | 20458.0 | 169 | 12960 | 5 | 5.8709e-04 | true | ok | NaN | NaN | converged |
| 3 | SecondOrderOptimization | 1917.0 | 15 | 1136 | 5 | 5.8709e-04 | true | ok | NaN | NaN | rel\_dcost, abs\_dcost, step\_size |
| 4 | CaNNOLeS | 48979.5 | 193 | 23696 | 5 | 7.3068e-04 | true | ok | NaN | NaN | first\_order |
| 4 | Ipopt | 794708.0 | 518 | 30272 | 5 | 7.3068e-04 | true | ok | NaN | NaN | first\_order |
| 4 | JSOSolvers | 66458.0 | 309 | 25520 | 5 | 7.3068e-04 | true | ok | NaN | NaN | first\_order |
| 4 | LeastSquaresOptim | 7500.0 | 88 | 4464 | 5 | 7.3068e-04 | true | ok | NaN | NaN | converged |
| 4 | MadNLP | 318687.0 | 537 | 41504 | 4 | 7.3068e-04 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4 | NonlinearSolve | 183584.0 | 1623 | 4166000 | 18 | 7.3068e-04 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 4 | Optim | 27458.0 | 210 | 19024 | 5 | 7.3068e-04 | true | ok | NaN | NaN | converged |
| 4 | SecondOrderOptimization | 2500.0 | 15 | 1296 | 5 | 7.3068e-04 | true | ok | NaN | NaN | rel\_dcost |
| 5 | CaNNOLeS | 69229.0 | 193 | 30704 | 5 | 5.3926e-04 | true | ok | NaN | NaN | first\_order |
| 5 | Ipopt | 780729.0 | 460 | 28736 | 4 | 5.3926e-04 | true | ok | NaN | NaN | first\_order |
| 5 | JSOSolvers | 110646.0 | 364 | 34768 | 6 | 5.3926e-04 | true | ok | NaN | NaN | first\_order |
| 5 | LeastSquaresOptim | 8875.0 | 88 | 4672 | 5 | 5.3926e-04 | true | ok | NaN | NaN | converged |
| 5 | MadNLP | 357562.5 | 587 | 43712 | 5 | 5.3926e-04 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 5 | NonlinearSolve | 224084.0 | 1663 | 4329584 | 19 | 5.3926e-04 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 5 | Optim | 31708.0 | 210 | 22400 | 5 | 5.3926e-04 | true | ok | NaN | NaN | converged |
| 5 | SecondOrderOptimization | 3083.0 | 15 | 1440 | 5 | 5.3926e-04 | true | ok | NaN | NaN | rel\_dcost, abs\_dcost, step\_size |
| 6 | CaNNOLeS | 91708.0 | 193 | 38800 | 5 | 5.4518e-04 | true | ok | NaN | NaN | first\_order |
| 6 | Ipopt | 1.0014165e6 | 518 | 34656 | 5 | 5.4518e-04 | true | ok | NaN | NaN | first\_order |
| 6 | JSOSolvers | 143666.5 | 364 | 39360 | 6 | 5.4518e-04 | true | ok | NaN | NaN | first\_order |
| 6 | LeastSquaresOptim | 10417.0 | 88 | 5232 | 5 | 5.4518e-04 | true | ok | NaN | NaN | converged |
| 6 | MadNLP | 362145.5 | 537 | 43600 | 4 | 5.4518e-04 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 6 | NonlinearSolve | 348375.0 | 2023 | 5347216 | 31 | 5.4518e-04 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 6 | Optim | 36416.0 | 169 | 23024 | 5 | 5.4518e-04 | true | ok | NaN | NaN | converged |
| 6 | SecondOrderOptimization | 3917.0 | 15 | 1664 | 5 | 5.4518e-04 | true | ok | NaN | NaN | rel\_dcost, abs\_dcost, step\_size |
| 7 | CaNNOLeS | 100291.5 | 188 | 47888 | 4 | 9.4639e-04 | true | ok | NaN | NaN | first\_order |
| 7 | Ipopt | 1.1338125e6 | 518 | 36448 | 5 | 9.4639e-04 | true | ok | NaN | NaN | first\_order |
| 7 | JSOSolvers | 170083.0 | 337 | 40224 | 6 | 9.4639e-04 | true | ok | NaN | NaN | first\_order |
| 7 | LeastSquaresOptim | 11917.0 | 88 | 5488 | 5 | 9.4639e-04 | true | ok | NaN | NaN | converged |
| 7 | MadNLP | 428041.5 | 587 | 46112 | 5 | 9.4639e-04 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 7 | NonlinearSolve | 629916.0 | 3278 | 8440704 | 69 | 9.4639e-04 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 7 | Optim | 37583.0 | 183 | 27712 | 4 | 9.4639e-04 | true | ok | NaN | NaN | converged |
| 7 | SecondOrderOptimization | 5250.0 | 15 | 1872 | 4 | 9.4639e-04 | true | ok | NaN | NaN | rel\_dcost |
| 8 | CaNNOLeS | 154312.5 | 209 | 58848 | 5 | 1.1478e-03 | true | ok | NaN | NaN | first\_order |
| 8 | Ipopt | 1.2754375e6 | 518 | 38656 | 5 | 1.1478e-03 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers | 224791.5 | 355 | 47056 | 6 | 1.1478e-03 | true | ok | NaN | NaN | first\_order |
| 8 | LeastSquaresOptim | 12792.0 | 88 | 6032 | 5 | 1.1478e-03 | true | ok | NaN | NaN | converged |
| 8 | MadNLP | 458021.5 | 554 | 47216 | 5 | 1.1478e-03 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8 | NonlinearSolve | 245542.0 | 1212 | 2973136 | 11 | 1.1478e-03 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 8 | Optim | 49625.0 | 174 | 32224 | 5 | 1.1478e-03 | true | ok | NaN | NaN | converged |
| 8 | SecondOrderOptimization | 7583.0 | 15 | 2192 | 5 | 1.1478e-03 | true | ok | NaN | NaN | rel\_dcost, abs\_dcost |
| 10 | CaNNOLeS | 226625.0 | 210 | 87232 | 5 | 1.5727e-03 | true | ok | NaN | NaN | first\_order |
| 10 | Ipopt | 1.6399795e6 | 519 | 44336 | 5 | 1.5727e-03 | true | ok | NaN | NaN | first\_order |
| 10 | JSOSolvers | 391187.0 | 415 | 68608 | 7 | 1.5727e-03 | true | ok | NaN | NaN | first\_order |
| 10 | LeastSquaresOptim | 16584.0 | 88 | 7008 | 5 | 1.5727e-03 | true | ok | NaN | NaN | converged |
| 10 | MadNLP | 540583.0 | 554 | 50432 | 5 | 1.5727e-03 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 10 | NonlinearSolve | 923541.0 | 3258 | 8412560 | 62 | 1.5727e-03 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 10 | Optim | 67583.0 | 174 | 41968 | 5 | 1.5727e-03 | true | ok | NaN | NaN | converged |
| 10 | SecondOrderOptimization | 11416.0 | 15 | 2784 | 5 | 1.5727e-03 | true | ok | NaN | NaN | rel\_dcost |
| 12 | CaNNOLeS | 318458.5 | 218 | 111984 | 5 | 2.2976e-03 | true | ok | NaN | NaN | first\_order |
| 12 | Ipopt | 2.6585e6 | 577 | 55120 | 6 | 2.2976e-03 | true | ok | NaN | NaN | first\_order |
| 12 | JSOSolvers | 527750.0 | 409 | 80560 | 6 | 2.2976e-03 | true | ok | NaN | NaN | first\_order |
| 12 | LeastSquaresOptim | 21000.0 | 88 | 7984 | 5 | 2.2976e-03 | true | ok | NaN | NaN | converged |
| 12 | MadNLP | 1.1333335e6 | 612 | 59328 | 7 | 2.2976e-03 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 12 | NonlinearSolve | 2.996416e6 | 7262 | 19548560 | 185 | 2.2976e-03 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 12 | Optim | 88417.0 | 215 | 63472 | 5 | 2.2976e-03 | true | ok | NaN | NaN | converged |
| 12 | SecondOrderOptimization | 14625.0 | 15 | 3536 | 5 | 2.2976e-03 | true | ok | NaN | NaN | rel\_dcost |
| 14 | CaNNOLeS | 416479.0 | 218 | 148592 | 5 | 2.5373e-03 | true | ok | NaN | NaN | first\_order |
| 14 | Ipopt | 3.404667e6 | 577 | 58608 | 6 | 2.5373e-03 | true | ok | NaN | NaN | first\_order |
| 14 | JSOSolvers | 683292.0 | 400 | 86176 | 6 | 2.5373e-03 | true | ok | NaN | NaN | first\_order |
| 14 | LeastSquaresOptim | 31500.0 | 101 | 9904 | 6 | 2.5373e-03 | true | ok | NaN | NaN | converged |
| 14 | MadNLP | 1.291271e6 | 628 | 63312 | 6 | 2.5373e-03 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 14 | NonlinearSolve | 669875.0 | 1498 | 4170544 | 9 | 2.5373e-03 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 14 | Optim | 114792.0 | 215 | 76672 | 5 | 2.5373e-03 | true | ok | NaN | NaN | converged |
| 14 | SecondOrderOptimization | 27083.5 | 115 | 43488 | 5 | 2.5373e-03 | true | ok | NaN | NaN | rel\_dcost |
| 16 | CaNNOLeS | 552937.0 | 218 | 191312 | 5 | 2.7881e-03 | true | ok | NaN | NaN | first\_order |
| 16 | Ipopt | 6.2352295e6 | 757 | 81520 | 8 | 2.7881e-03 | true | ok | NaN | NaN | first\_order |
| 16 | JSOSolvers | 1.030562e6 | 446 | 105456 | 7 | 2.7881e-03 | true | ok | NaN | NaN | first\_order |
| 16 | LeastSquaresOptim | 39999.5 | 102 | 10992 | 6 | 2.7881e-03 | true | ok | NaN | NaN | converged |
| 16 | MadNLP | 1.5741875e6 | 596 | 67584 | 6 | 2.7881e-03 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16 | NonlinearSolve | 1.603667e6 | 2577 | 7466512 | 41 | 2.7881e-03 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 16 | Optim | 143937.5 | 239 | 94128 | 5 | 2.7881e-03 | true | ok | NaN | NaN | converged |
| 16 | SecondOrderOptimization | 31875.0 | 117 | 49184 | 5 | 2.7881e-03 | true | ok | NaN | NaN | rel\_dcost |

---

## Recommendation Followed

What each row other than SecondOrderOptimization's ran of the case's recommendation: its package's method for the recommended iterator where it has one, else its nearest, and the package's option for the recommended linear solve where it offers one, else its default.

| Size | Row | Iterator | Linear Solve |
|:---|:---|:---|:---|
| 2 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 2 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 2 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 2 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 2 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 2 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 2 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 3 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 3 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 3 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 3 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 3 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 3 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 4 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 4 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 4 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 4 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 4 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 4 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 5 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 5 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 5 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 5 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 5 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 5 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 5 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 6 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 6 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 6 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 6 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 6 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 6 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 6 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 7 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 7 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 7 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 7 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 7 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 7 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 7 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 8 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 8 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 8 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 8 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 8 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 8 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 10 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 10 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 10 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 10 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 10 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 10 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 12 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 12 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 12 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 12 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 12 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 12 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 12 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 14 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 14 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 14 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 14 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 14 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 14 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 14 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 16 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 16 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 16 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 16 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 16 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 16 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 16 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
