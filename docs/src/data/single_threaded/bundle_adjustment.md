# Benchmark Results: Sparse Bundle Adjustment

- **Category**: large_sparse
- **Scaling Metric**: Cameras Ncam
- **Optimizer Target Model**: BundleAdjustmentModels
- **Derivatives**: mixed
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T18:22:02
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
| 4 | BundleAdjustmentModels | 7653.0 | 1 | 16 | 71542.0 | 22 | 199440 |
| 4 | NLLSModel | 1962.090909090909 | 1 | 16 | 28791.0 | 561 | 65536 |
| 8 | BundleAdjustmentModels | 30500.0 | 1 | 16 | 281750.0 | 23 | 729456 |
| 8 | NLLSModel | 7291.666666666667 | 1 | 16 | 118958.0 | 2241 | 261376 |
| 12 | BundleAdjustmentModels | 46042.0 | 1 | 16 | 435458.0 | 24 | 1420704 |
| 12 | NLLSModel | 12833.0 | 1 | 16 | 170875.0 | 3361 | 391936 |
| 16 | BundleAdjustmentModels | 64416.0 | 1 | 16 | 688791.0 | 24 | 2146832 |
| 16 | NLLSModel | 16625.0 | 1 | 16 | 228875.0 | 4481 | 522496 |
| 24 | BundleAdjustmentModels | 134833.0 | 1 | 16 | 1.34425e6 | 24 | 4782272 |
| 24 | NLLSModel | 35334.0 | 1 | 16 | 527958.0 | 10081 | 1175296 |
| 32 | BundleAdjustmentModels | 238916.0 | 1 | 16 | 2.523417e6 | 24 | 10117504 |
| 32 | NLLSModel | 63958.0 | 1 | 16 | 934750.0 | 17921 | 2089216 |
| 48 | BundleAdjustmentModels | 534166.0 | 1 | 16 | 5.918583e6 | 24 | 19050288 |
| 48 | NLLSModel | 141292.0 | 1 | 16 | 2.207042e6 | 40321 | 4700416 |
| 64 | BundleAdjustmentModels | 945500.0 | 1 | 16 | 1.03905e7 | 24 | 33783984 |
| 64 | NLLSModel | 246500.0 | 1 | 16 | 3.847042e6 | 71681 | 8356096 |
| 96 | BundleAdjustmentModels | 2.116041e6 | 1 | 16 | 2.6523208e7 | 25 | 78847088 |
| 96 | NLLSModel | 544458.0 | 1 | 16 | 9.226334e6 | 161281 | 18800896 |
| 128 | BundleAdjustmentModels | 3.817292e6 | 1 | 16 | 4.6644792e7 | 25 | 135020144 |
| 128 | NLLSModel | 966417.0 | 1 | 16 | 1.6249125e7 | 286721 | 33423616 |
| 192 | BundleAdjustmentModels | 8.616042e6 | 1 | 16 | 1.06922458e8 | 25 | 303666800 |
| 192 | NLLSModel | 2.166125e6 | 1 | 16 | 4.2335333e7 | 645121 | 75202816 |
| 256 | BundleAdjustmentModels | 1.5295625e7 | 1 | 16 | 2.00417208e8 | 25 | 541678192 |
| 256 | NLLSModel | 3.794625e6 | 1 | 16 | 9.5751125e7 | 1146881 | 162529728 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 4 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.000491542 |
| 8 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.001658042 |
| 12 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.002589792 |
| 16 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.003972084 |
| 24 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.009553458 |
| 32 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.018666583 |
| 48 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.053525416 |
| 64 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.111777458 |
| 96 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.437307542 |
| 128 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.764721833 |
| 192 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 2.430161667 |
| 256 | hessian | eliminate | sparse | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 11.806245625 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 4 | CaNNOLeS | 750958.5 | 208 | 506240 | 3 | 5.7005e-13 | true | ok | NaN | NaN | first\_order |
| 4 | Ipopt | 1.5238125e6 | 306 | 1036736 | 3 | 5.9332e-12 | true | ok | NaN | NaN | first\_order |
| 4 | JSOSolvers (tron) | 3.5582958e7 | 16944 | 73683040 | 10 | 1.6390e-13 | true | ok | NaN | NaN | first\_order |
| 4 | JSOSolvers (trunk) | 1.9483167e7 | 10589 | 46126528 | 6 | 9.0046e-13 | true | ok | NaN | NaN | first\_order |
| 4 | MadNLP | 894584.0 | 541 | 1454432 | 3 | 5.9332e-12 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4 | SecondOrderOptimization | 219291.0 | 2652 | 492448 | 3 | 7.1400e-17 | true | ok | NaN | NaN | grad\_tol |
| 8 | CaNNOLeS | 4.4041245e6 | 218 | 1852768 | 3 | 8.4558e-17 | true | ok | NaN | NaN | first\_order |
| 8 | Ipopt | 4.9366665e6 | 377 | 4789648 | 4 | 8.1754e-16 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers (tron) | 2.11458917e8 | 24098 | 401308832 | 9 | 8.0596e-14 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers (trunk) | 1.1227425e8 | 14627 | 243793648 | 6 | 2.4846e-13 | true | ok | NaN | NaN | first\_order |
| 8 | MadNLP | 3.296771e6 | 582 | 6467744 | 4 | 8.1754e-16 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8 | SecondOrderOptimization | 905833.5 | 9531 | 1813120 | 3 | 7.4325e-20 | true | ok | NaN | NaN | grad\_tol |
| 12 | CaNNOLeS | 7.3408955e6 | 226 | 2687840 | 3 | 2.3296e-16 | true | ok | NaN | NaN | first\_order |
| 12 | Ipopt | 7.3371875e6 | 397 | 8487504 | 4 | 3.4959e-15 | true | ok | NaN | NaN | first\_order |
| 12 | JSOSolvers (tron) | 2.3977475e8 | 24088 | 560369552 | 10 | 4.9516e-13 | true | ok | NaN | NaN | first\_order |
| 12 | JSOSolvers (trunk) | 1.974908955e8 | 19578 | 456431920 | 6 | 5.4236e-13 | true | ok | NaN | NaN | first\_order |
| 12 | MadNLP | 6.019396e6 | 614 | 11048640 | 4 | 3.4959e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 12 | SecondOrderOptimization | 1.3343125e6 | 14169 | 2844000 | 3 | 8.0532e-20 | true | ok | NaN | NaN | grad\_tol |
| 16 | CaNNOLeS | 1.06411875e7 | 226 | 3599200 | 3 | 5.9657e-16 | true | ok | NaN | NaN | first\_order |
| 16 | Ipopt | 9.7537085e6 | 397 | 12321808 | 4 | 8.7928e-15 | true | ok | NaN | NaN | first\_order |
| 16 | JSOSolvers (tron) | 4.55726083e8 | 33958 | 1056231552 | 11 | 2.3327e-13 | true | ok | NaN | NaN | first\_order |
| 16 | JSOSolvers (trunk) | 3.284318745e8 | 24678 | 768510000 | 6 | 3.9876e-13 | true | ok | NaN | NaN | first\_order |
| 16 | MadNLP | 1.0081042e7 | 614 | 16022416 | 4 | 8.7928e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16 | SecondOrderOptimization | 1.8549165e6 | 18793 | 4088416 | 3 | 4.8304e-19 | true | ok | NaN | NaN | grad\_tol |
| 24 | CaNNOLeS | 2.8329646e7 | 228 | 7662464 | 3 | 1.5729e-15 | true | ok | NaN | NaN | first\_order |
| 24 | Ipopt | 2.2285083e7 | 397 | 27086544 | 4 | 1.9937e-14 | true | ok | NaN | NaN | first\_order |
| 24 | JSOSolvers (tron) | 1.0554025e9 | 34648 | 2283195568 | 9 | 4.2689e-13 | true | ok | NaN | NaN | first\_order |
| 24 | JSOSolvers (trunk) | 9.71700708e8 | 32240 | 2128289360 | 6 | 4.4417e-13 | true | ok | NaN | NaN | first\_order |
| 24 | MadNLP | 2.5884625e7 | 625 | 34881888 | 4 | 1.9937e-14 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 24 | SecondOrderOptimization | 4.7371875e6 | 41607 | 8807408 | 3 | 6.2124e-18 | true | ok | NaN | NaN | grad\_tol |
| 32 | CaNNOLeS | 5.8780833e7 | 228 | 13409152 | 3 | 1.5106e-17 | true | ok | NaN | NaN | first\_order |
| 32 | Ipopt | 3.8201875e7 | 326 | 43332144 | 3 | 5.6243e-13 | true | ok | NaN | NaN | first\_order |
| 32 | JSOSolvers (tron) | 1.922857833e9 | 36088 | 4197946736 | 14 | 1.3042e-13 | true | ok | NaN | NaN | first\_order |
| 32 | JSOSolvers (trunk) | 1.4435825e9 | 27020 | 3146727248 | 6 | 8.0646e-14 | true | ok | NaN | NaN | first\_order |
| 32 | MadNLP | 4.2199625e7 | 584 | 57160384 | 3 | 5.6243e-13 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32 | SecondOrderOptimization | 9.381271e6 | 73307 | 15516912 | 3 | 1.0214e-19 | true | ok | NaN | NaN | grad\_tol |
| 48 | CaNNOLeS | 1.63249625e8 | 228 | 30317440 | 3 | 2.2426e-18 | true | ok | NaN | NaN | first\_order |
| 48 | Ipopt | 9.841175e7 | 326 | 81699648 | 3 | 1.2694e-13 | true | ok | NaN | NaN | first\_order |
| 48 | JSOSolvers (tron) | 3.89190325e9 | 32308 | 8489198624 | 9 | 4.0469e-14 | true | ok | NaN | NaN | first\_order |
| 48 | JSOSolvers (trunk) | 3.119867e9 | 26030 | 6849955024 | 7 | 1.3641e-13 | true | ok | NaN | NaN | first\_order |
| 48 | MadNLP | 1.24020938e8 | 584 | 123065216 | 3 | 1.2694e-13 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 48 | SecondOrderOptimization | 2.6027166e7 | 163582 | 34515312 | 3 | 7.1656e-20 | true | ok | NaN | NaN | grad\_tol |
| 64 | CaNNOLeS | 3.48312625e8 | 228 | 60709760 | 3 | 1.2884e-18 | true | ok | NaN | NaN | first\_order |
| 64 | Ipopt | 2.05963167e8 | 326 | 166541248 | 3 | 7.1581e-14 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers (tron) | 8.388443916e9 | 39268 | 18218318240 | 8 | 1.0309e-14 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers (trunk) | 6.062005958e9 | 28310 | 13146936016 | 7 | 1.0301e-13 | true | ok | NaN | NaN | first\_order |
| 64 | MadNLP | 2.593859165e8 | 584 | 202488240 | 3 | 7.1581e-14 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 64 | SecondOrderOptimization | 5.4252875e7 | 289691 | 60839632 | 3 | 1.3842e-19 | true | ok | NaN | NaN | grad\_tol |
| 96 | CaNNOLeS | 1.168705834e9 | 228 | 124296064 | 3 | 3.4120e-19 | true | ok | NaN | NaN | first\_order |
| 96 | Ipopt | 5.66949521e8 | 329 | 329161472 | 3 | 3.6154e-14 | true | ok | NaN | NaN | first\_order |
| 96 | JSOSolvers (tron) | 1.9522408625e10 | 40499 | 43541038048 | 12 | 1.3421e-14 | true | ok | NaN | NaN | first\_order |
| 96 | JSOSolvers (trunk) | 1.4338688208e10 | 29750 | 32013042384 | 7 | 5.3868e-14 | true | ok | NaN | NaN | first\_order |
| 96 | MadNLP | 8.794680415e8 | 590 | 497843472 | 3 | 3.6154e-14 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 96 | SecondOrderOptimization | 1.773080005e8 | 649887 | 145730368 | 3 | 9.6640e-20 | true | ok | NaN | NaN | grad\_tol |
| 128 | CaNNOLeS | 2.846330625e9 | 228 | 222829440 | 3 | 1.1919e-19 | true | ok | NaN | NaN | first\_order |
| 128 | Ipopt | 1.035794333e9 | 329 | 694124800 | 3 | 9.1655e-15 | true | ok | NaN | NaN | first\_order |
| 128 | JSOSolvers (tron) | 3.0229161709e10 | 33569 | 62846264416 | 8 | 6.1494e-14 | false | timeout | NaN | NaN | max\_time; cost test passes |
| 128 | JSOSolvers (trunk) | 2.8116720667e10 | 31670 | 59396735696 | 7 | 3.6039e-14 | true | ok | NaN | NaN | first\_order |
| 128 | MadNLP | 1.752000666e9 | 587 | 869418704 | 3 | 9.1655e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 128 | SecondOrderOptimization | 3.80991958e8 | 1153123 | 242292752 | 3 | 1.9886e-19 | true | ok | NaN | NaN | grad\_tol |
| 192 | CaNNOLeS | 1.0065032875e10 | 228 | 546626432 | 3 | 1.8793e-19 | true | ok | NaN | NaN | first\_order |
| 192 | Ipopt | 3.01834475e9 | 329 | 1316727040 | 3 | 4.2683e-15 | true | ok | NaN | NaN | first\_order |
| 192 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 128 |
| 192 | JSOSolvers (trunk) | 3.0174670417e10 | 14900 | 64703470928 | 6 | 3.5785e-11 | false | timeout | NaN | NaN | max\_time; cost test passes |
| 192 | MadNLP | 5.678594541e9 | 587 | 1865248000 | 3 | 4.2683e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 192 | SecondOrderOptimization | 1.150570917e9 | 2589673 | 563036544 | 3 | 4.6601e-19 | true | ok | NaN | NaN | grad\_tol |
| 256 | CaNNOLeS | 2.4080129041e10 | 228 | 994810752 | 3 | 7.7356e-20 | true | ok | NaN | NaN | first\_order |
| 256 | Ipopt | 7.299941042e9 | 329 | 2288284928 | 3 | 8.2424e-16 | true | ok | NaN | NaN | first\_order |
| 256 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 128 |
| 256 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 192 |
| 256 | MadNLP | 1.5865554333e10 | 909 | 6526898592 | 3 | 8.2424e-16 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 256 | SecondOrderOptimization | 3.162261416e9 | 4600096 | 2762410048 | 3 | 2.3940e-19 | true | ok | NaN | NaN | grad\_tol |

---

## Linear Solve Followed

What each row other than SecondOrderOptimization's ran of the case's recommended linear solve: the package's option where it offers one, else its default.

| Size | Row | Linear Solve |
|:---|:---|:---|
| 4 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 4 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 4 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 4 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 4 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 8 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 8 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 8 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 8 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 8 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 12 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 12 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 12 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 12 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 12 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 16 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 16 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 16 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 16 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 16 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 24 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 24 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 24 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 24 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 24 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 32 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 32 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 32 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 32 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 32 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 48 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 48 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 48 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 48 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 48 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 64 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 64 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 64 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 64 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 64 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 96 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 96 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 96 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 96 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 96 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 128 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 128 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 128 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 128 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 128 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 192 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 192 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 192 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 192 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 192 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 256 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 256 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 256 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 256 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 256 | MadNLP | yes: linear\_solver = CHOLMODSolver |
