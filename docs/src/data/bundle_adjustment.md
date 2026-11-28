# Benchmark Results: Sparse Bundle Adjustment

- **Category**: large_sparse
- **Scaling Metric**: Cameras Ncam
- **Optimizer Target Model**: BundleAdjustmentModels
- **Derivatives**: mixed
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T17:23:33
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
| 4 | BundleAdjustmentModels | 7917.0 | 1 | 16 | 71292.0 | 22 | 199440 |
| 4 | NLLSModel | 1995.9 | 1 | 16 | 11709.0 | 561 | 65536 |
| 8 | BundleAdjustmentModels | 31500.0 | 1 | 16 | 284375.0 | 23 | 729456 |
| 8 | NLLSModel | 2827.4285714285716 | 1 | 16 | 39208.0 | 2241 | 261376 |
| 12 | BundleAdjustmentModels | 46834.0 | 1 | 16 | 460208.0 | 24 | 1420704 |
| 12 | NLLSModel | 8416.714285714286 | 1 | 16 | 78292.0 | 3361 | 391936 |
| 16 | BundleAdjustmentModels | 61750.0 | 1 | 16 | 657542.0 | 24 | 2146832 |
| 16 | NLLSModel | 4048.5 | 1 | 16 | 90000.0 | 4481 | 522496 |
| 24 | BundleAdjustmentModels | 137334.0 | 1 | 16 | 1.411542e6 | 24 | 4782272 |
| 24 | NLLSModel | 21694.666666666668 | 1 | 16 | 206708.0 | 10081 | 1175296 |
| 32 | BundleAdjustmentModels | 251667.0 | 1 | 16 | 2.582792e6 | 24 | 11526528 |
| 32 | NLLSModel | 10625.0 | 1 | 16 | 335959.0 | 17921 | 2089216 |
| 48 | BundleAdjustmentModels | 594333.0 | 1 | 16 | 5.867375e6 | 24 | 19050288 |
| 48 | NLLSModel | 22083.0 | 1 | 16 | 918833.0 | 40321 | 4700416 |
| 64 | BundleAdjustmentModels | 1.008333e6 | 1 | 16 | 1.1497958e7 | 24 | 33783984 |
| 64 | NLLSModel | 46458.0 | 1 | 16 | 1.4455e6 | 71681 | 8356096 |
| 96 | BundleAdjustmentModels | 2.66975e6 | 1 | 16 | 2.8427416e7 | 25 | 75963504 |
| 96 | NLLSModel | 78917.0 | 1 | 16 | 3.646125e6 | 161281 | 18800896 |
| 128 | BundleAdjustmentModels | 5.217458e6 | 1 | 16 | 4.8327583e7 | 25 | 135020144 |
| 128 | NLLSModel | 138792.0 | 1 | 16 | 6.7005e6 | 286721 | 33423616 |
| 192 | BundleAdjustmentModels | 9.002625e6 | 1 | 16 | 1.11040416e8 | 25 | 303666800 |
| 192 | NLLSModel | 631125.0 | 1 | 16 | 1.5647333e7 | 645121 | 75202816 |
| 256 | BundleAdjustmentModels | 1.8276125e7 | 1 | 16 | 2.16094625e8 | 25 | 541563504 |
| 256 | NLLSModel | 537792.0 | 1 | 16 | 3.1076666e7 | 1146881 | 162529728 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 4 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.000589375 |
| 8 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.323285042 |
| 12 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.002227916 |
| 16 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.003729792 |
| 24 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.009676 |
| 32 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.03516375 |
| 48 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.228378875 |
| 64 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.332324875 |
| 96 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.543205292 |
| 128 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 0.678976625 |
| 192 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 1.409637083 |
| 256 | hessian | eliminate | sparse | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_lm | 8.8825525 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 4 | CaNNOLeS | 729750.0 | 208 | 506240 | 3 | 5.7005e-13 | true | ok | NaN | NaN | first\_order |
| 4 | Ipopt | 1.526646e6 | 306 | 1036736 | 3 | 5.9332e-12 | true | ok | NaN | NaN | first\_order |
| 4 | JSOSolvers (tron) | 3.54607295e7 | 16944 | 73683040 | 10 | 1.6390e-13 | true | ok | NaN | NaN | first\_order |
| 4 | JSOSolvers (trunk) | 1.97561455e7 | 10589 | 46126528 | 6 | 9.0046e-13 | true | ok | NaN | NaN | first\_order |
| 4 | MadNLP | 889125.0 | 541 | 1454432 | 3 | 5.9332e-12 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4 | SecondOrderOptimization | 170417.0 | 2713 | 546752 | 3 | 7.1400e-17 | true | ok | NaN | NaN | grad\_tol |
| 8 | CaNNOLeS | 4.5727295e6 | 218 | 1852768 | 3 | 8.4558e-17 | true | ok | NaN | NaN | first\_order |
| 8 | Ipopt | 5.193813e6 | 377 | 4789648 | 4 | 8.1754e-16 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers (tron) | 1.86603834e8 | 24098 | 401308832 | 9 | 8.0596e-14 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers (trunk) | 1.12712125e8 | 14627 | 243793648 | 6 | 2.4846e-13 | true | ok | NaN | NaN | first\_order |
| 8 | MadNLP | 3.046375e6 | 582 | 6467744 | 4 | 8.1754e-16 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8 | SecondOrderOptimization | 614291.5 | 9596 | 1996352 | 3 | 7.4325e-20 | true | ok | NaN | NaN | grad\_tol |
| 12 | CaNNOLeS | 7.820729e6 | 226 | 2687840 | 3 | 2.3296e-16 | true | ok | NaN | NaN | first\_order |
| 12 | Ipopt | 8.8378545e6 | 397 | 8487504 | 4 | 3.4959e-15 | true | ok | NaN | NaN | first\_order |
| 12 | JSOSolvers (tron) | 2.594133125e8 | 24088 | 560369552 | 10 | 4.9516e-13 | true | ok | NaN | NaN | first\_order |
| 12 | JSOSolvers (trunk) | 2.10084625e8 | 19578 | 456431920 | 6 | 5.4236e-13 | true | ok | NaN | NaN | first\_order |
| 12 | MadNLP | 5.5251665e6 | 614 | 11048640 | 4 | 3.4959e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 12 | SecondOrderOptimization | 977583.0 | 14237 | 3190384 | 3 | 8.0532e-20 | true | ok | NaN | NaN | grad\_tol |
| 16 | CaNNOLeS | 1.0970812e7 | 226 | 3599200 | 3 | 5.9657e-16 | true | ok | NaN | NaN | first\_order |
| 16 | Ipopt | 1.0520458e7 | 397 | 12321808 | 4 | 8.7928e-15 | true | ok | NaN | NaN | first\_order |
| 16 | JSOSolvers (tron) | 4.86600583e8 | 33958 | 1056231552 | 11 | 2.3327e-13 | true | ok | NaN | NaN | first\_order |
| 16 | JSOSolvers (trunk) | 3.52791792e8 | 24678 | 768510000 | 6 | 3.9876e-13 | true | ok | NaN | NaN | first\_order |
| 16 | MadNLP | 7.696e6 | 614 | 16022416 | 4 | 8.7928e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16 | SecondOrderOptimization | 1.4725415e6 | 18861 | 4690672 | 3 | 4.8304e-19 | true | ok | NaN | NaN | grad\_tol |
| 24 | CaNNOLeS | 2.97025415e7 | 228 | 7662464 | 3 | 1.5729e-15 | true | ok | NaN | NaN | first\_order |
| 24 | Ipopt | 2.623275e7 | 397 | 27086544 | 4 | 1.9937e-14 | true | ok | NaN | NaN | first\_order |
| 24 | JSOSolvers (tron) | 1.118793416e9 | 34648 | 2283195568 | 9 | 4.2689e-13 | true | ok | NaN | NaN | first\_order |
| 24 | JSOSolvers (trunk) | 1.03084175e9 | 32240 | 2128289360 | 6 | 4.4417e-13 | true | ok | NaN | NaN | first\_order |
| 24 | MadNLP | 1.7517229e7 | 625 | 37175648 | 4 | 1.9937e-14 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 24 | SecondOrderOptimization | 5.532042e6 | 41675 | 10063984 | 3 | 6.2124e-18 | true | ok | NaN | NaN | grad\_tol |
| 32 | CaNNOLeS | 6.0331667e7 | 228 | 13409152 | 3 | 1.5106e-17 | true | ok | NaN | NaN | first\_order |
| 32 | Ipopt | 4.1657209e7 | 326 | 49869360 | 3 | 5.6243e-13 | true | ok | NaN | NaN | first\_order |
| 32 | JSOSolvers (tron) | 2.035922959e9 | 36088 | 4197946736 | 14 | 1.3042e-13 | true | ok | NaN | NaN | first\_order |
| 32 | JSOSolvers (trunk) | 1.511222209e9 | 27020 | 3146727248 | 6 | 8.0646e-14 | true | ok | NaN | NaN | first\_order |
| 32 | MadNLP | 3.0242625e7 | 584 | 65876672 | 3 | 5.6243e-13 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32 | SecondOrderOptimization | 7.39675e6 | 73375 | 17727888 | 3 | 1.0214e-19 | true | ok | NaN | NaN | grad\_tol |
| 48 | CaNNOLeS | 1.790106875e8 | 228 | 35347328 | 3 | 2.2426e-18 | true | ok | NaN | NaN | first\_order |
| 48 | Ipopt | 1.02399125e8 | 326 | 98345792 | 3 | 1.2694e-13 | true | ok | NaN | NaN | first\_order |
| 48 | JSOSolvers (tron) | 4.406133292e9 | 32308 | 8489198624 | 9 | 4.0469e-14 | true | ok | NaN | NaN | first\_order |
| 48 | JSOSolvers (trunk) | 3.408981875e9 | 26030 | 6849955024 | 7 | 1.3641e-13 | true | ok | NaN | NaN | first\_order |
| 48 | MadNLP | 6.541425e7 | 584 | 124834688 | 3 | 1.2694e-13 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 48 | SecondOrderOptimization | 1.13403375e8 | 163650 | 39476720 | 3 | 7.1656e-20 | true | ok | NaN | NaN | grad\_tol |
| 64 | CaNNOLeS | 3.97339125e8 | 228 | 57662336 | 3 | 1.2884e-18 | true | ok | NaN | NaN | first\_order |
| 64 | Ipopt | 1.94195e8 | 326 | 145389504 | 3 | 7.1581e-14 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers (tron) | 9.188375917e9 | 39268 | 18218318240 | 8 | 1.0309e-14 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers (trunk) | 6.518723666e9 | 28310 | 13146936016 | 7 | 1.0301e-13 | true | ok | NaN | NaN | first\_order |
| 64 | MadNLP | 1.13655729e8 | 584 | 213645744 | 3 | 7.1581e-14 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 64 | SecondOrderOptimization | 1.76981209e8 | 289762 | 69692384 | 3 | 1.3842e-19 | true | ok | NaN | NaN | grad\_tol |
| 96 | CaNNOLeS | 1.245423417e9 | 228 | 131652480 | 3 | 3.4120e-19 | true | ok | NaN | NaN | first\_order |
| 96 | Ipopt | 4.89681187e8 | 329 | 348019456 | 3 | 3.6154e-14 | true | ok | NaN | NaN | first\_order |
| 96 | JSOSolvers (tron) | 2.0830479458e10 | 40499 | 43976721376 | 12 | 1.3421e-14 | true | ok | NaN | NaN | first\_order |
| 96 | JSOSolvers (trunk) | 1.5068386916e10 | 29750 | 32333726416 | 7 | 5.3868e-14 | true | ok | NaN | NaN | first\_order |
| 96 | MadNLP | 3.18580292e8 | 587 | 488635616 | 3 | 3.6154e-14 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 96 | SecondOrderOptimization | 2.07527375e8 | 649958 | 156577872 | 3 | 9.6641e-20 | true | ok | NaN | NaN | grad\_tol |
| 128 | CaNNOLeS | 2.945123125e9 | 228 | 210721664 | 3 | 1.1919e-19 | true | ok | NaN | NaN | first\_order |
| 128 | Ipopt | 8.306890205e8 | 329 | 596050176 | 3 | 9.1655e-15 | true | ok | NaN | NaN | first\_order |
| 128 | JSOSolvers (tron) | 3.0222371875e10 | 33209 | 62775412320 | 8 | 6.7634e-14 | false | timeout | NaN | NaN | max\_time; cost test passes |
| 128 | JSOSolvers (trunk) | 2.8369759458e10 | 31670 | 59702330064 | 7 | 3.6039e-14 | true | ok | NaN | NaN | first\_order |
| 128 | MadNLP | 6.03846604e8 | 587 | 803915472 | 3 | 9.1655e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 128 | SecondOrderOptimization | 3.59780041e8 | 1153194 | 277028128 | 3 | 1.9886e-19 | true | ok | NaN | NaN | grad\_tol |
| 192 | CaNNOLeS | 1.0519158375e10 | 228 | 474569600 | 3 | 1.8793e-19 | true | ok | NaN | NaN | first\_order |
| 192 | Ipopt | 2.060776084e9 | 329 | 1309534464 | 3 | 4.2683e-15 | true | ok | NaN | NaN | first\_order |
| 192 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 128 |
| 192 | JSOSolvers (trunk) | 3.0178905667e10 | 15020 | 65036363600 | 6 | 3.4644e-11 | false | timeout | NaN | NaN | max\_time; cost test passes |
| 192 | MadNLP | 1.707337708e9 | 587 | 1779199232 | 3 | 4.2683e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 192 | SecondOrderOptimization | 5.270368125e8 | 2589744 | 657294992 | 3 | 4.6601e-19 | true | ok | NaN | NaN | grad\_tol |
| 256 | CaNNOLeS | 2.5484117125e10 | 228 | 967646080 | 3 | 7.7356e-20 | true | ok | NaN | NaN | first\_order |
| 256 | Ipopt | 5.085824333e9 | 329 | 2654450944 | 3 | 8.2424e-16 | true | ok | NaN | NaN | first\_order |
| 256 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 128 |
| 256 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 192 |
| 256 | MadNLP | 1.3040316042e10 | 909 | 7166710176 | 3 | 8.2424e-16 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 256 | SecondOrderOptimization | 1.514241125e9 | 4600168 | 2812462416 | 3 | 2.3940e-19 | true | ok | NaN | NaN | grad\_tol |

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
