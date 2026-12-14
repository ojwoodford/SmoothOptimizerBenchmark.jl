# Benchmark Results: Sparse Bundle Adjustment

- **Category**: large_sparse
- **Scaling Metric**: Cameras Ncam
- **Optimizer Target Model**: BundleAdjustmentModels
- **Derivatives**: mixed
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T17:30:24
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=8, Julia threads=8, BLAS threads=8
- **Git Commit**: b267f1d-dirty
- **Dependency Commits**: BlockLinearSystems v0.3.9, DampedLinearSolve v0.2.1, NLLSModel v0.3.1, OptimizationVariableInterface v0.3.0, SecondOrderOptimization v0.3.1

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 4 | BundleAdjustmentModels | 5833.5 | 1 | 16 | 66125.0 | 22 | 199440 |
| 4 | NLLSModel | 1856.090909090909 | 1 | 16 | 7750.0 | 1 | 256 |
| 8 | BundleAdjustmentModels | 25708.0 | 1 | 16 | 260041.0 | 23 | 729456 |
| 8 | NLLSModel | 2815.4285714285716 | 1 | 16 | 34167.0 | 1 | 256 |
| 12 | BundleAdjustmentModels | 36542.0 | 1 | 16 | 429500.0 | 24 | 1420704 |
| 12 | NLLSModel | 3089.285714285714 | 1 | 16 | 51750.0 | 1 | 256 |
| 16 | BundleAdjustmentModels | 47667.0 | 1 | 16 | 616209.0 | 24 | 2146832 |
| 16 | NLLSModel | 3826.3333333333335 | 1 | 16 | 77166.0 | 1 | 256 |
| 24 | BundleAdjustmentModels | 104958.0 | 1 | 16 | 1.353583e6 | 24 | 4782272 |
| 24 | NLLSModel | 7027.666666666667 | 1 | 16 | 150583.0 | 1 | 256 |
| 32 | BundleAdjustmentModels | 185166.0 | 1 | 16 | 2.35875e6 | 24 | 8479104 |
| 32 | NLLSModel | 10209.0 | 1 | 16 | 325083.0 | 1 | 256 |
| 48 | BundleAdjustmentModels | 439459.0 | 1 | 16 | 5.808084e6 | 24 | 19050288 |
| 48 | NLLSModel | 22000.0 | 1 | 16 | 504750.0 | 1 | 256 |
| 64 | BundleAdjustmentModels | 770375.0 | 1 | 16 | 1.0336416e7 | 24 | 33783984 |
| 64 | NLLSModel | 111083.0 | 1 | 16 | 1.057042e6 | 1 | 256 |
| 96 | BundleAdjustmentModels | 1.758833e6 | 1 | 16 | 2.4023917e7 | 25 | 75963504 |
| 96 | NLLSModel | 80584.0 | 1 | 16 | 2.179875e6 | 1 | 256 |
| 128 | BundleAdjustmentModels | 5.260292e6 | 1 | 16 | 5.0234792e7 | 25 | 135020144 |
| 128 | NLLSModel | 148542.0 | 1 | 16 | 3.675708e6 | 1 | 256 |
| 192 | BundleAdjustmentModels | 6.831625e6 | 1 | 16 | 1.05314291e8 | 25 | 303666800 |
| 192 | NLLSModel | 294625.0 | 1 | 16 | 9.82875e6 | 1 | 256 |
| 256 | BundleAdjustmentModels | 1.2107625e7 | 1 | 16 | 2.03735875e8 | 25 | 540138096 |
| 256 | NLLSModel | 557000.0 | 1 | 16 | 1.7793834e7 | 1 | 448 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommendations are pinned: computed before this run (`data/pinned_recommendations.toml`), not asked again. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 4 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.000525625 |
| 8 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.450305459 |
| 12 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.001867125 |
| 16 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.003100083 |
| 24 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.026976 |
| 32 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.043802375 |
| 48 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.161128792 |
| 64 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.354929583 |
| 96 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.489089917 |
| 128 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.50188125 |
| 192 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 1.043581458 |
| 256 | hessian | eliminate | sparse | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 4.983075708 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 4 | CaNNOLeS | 682375.5 | 208 | 506240 | 3 | 5.7005e-13 | true | ok | NaN | NaN | first\_order |
| 4 | Ipopt | 1.3745005e6 | 306 | 1036736 | 3 | 5.9332e-12 | true | ok | NaN | NaN | first\_order |
| 4 | JSOSolvers | 2.0942834e7 | 10589 | 46126528 | 6 | 9.0046e-13 | true | ok | NaN | NaN | first\_order |
| 4 | MadNLP | 855583.0 | 678 | 1476112 | 3 | 5.9332e-12 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4 | SecondOrderOptimization | 186167.0 | 466 | 282096 | 3 | 7.1400e-17 | true | ok | NaN | NaN | grad\_tol |
| 8 | CaNNOLeS | 4.355458e6 | 218 | 1852768 | 3 | 8.4558e-17 | true | ok | NaN | NaN | first\_order |
| 8 | Ipopt | 4.6203965e6 | 377 | 4789648 | 4 | 8.1754e-16 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers | 9.5881958e7 | 14627 | 243793648 | 6 | 2.4846e-13 | true | ok | NaN | NaN | first\_order |
| 8 | MadNLP | 3.0981245e6 | 744 | 6496352 | 4 | 8.1754e-16 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8 | SecondOrderOptimization | 532270.5 | 629 | 948336 | 3 | 7.4325e-20 | true | ok | NaN | NaN | grad\_tol |
| 12 | CaNNOLeS | 7.5978335e6 | 226 | 2687840 | 3 | 2.3296e-16 | true | ok | NaN | NaN | first\_order |
| 12 | Ipopt | 7.4904585e6 | 397 | 8487504 | 4 | 3.4959e-15 | true | ok | NaN | NaN | first\_order |
| 12 | JSOSolvers | 1.798043125e8 | 19578 | 456431920 | 6 | 5.4236e-13 | true | ok | NaN | NaN | first\_order |
| 12 | MadNLP | 5.2472915e6 | 782 | 11083008 | 4 | 3.4959e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 12 | SecondOrderOptimization | 835354.5 | 790 | 1620128 | 3 | 8.0532e-20 | true | ok | NaN | NaN | grad\_tol |
| 16 | CaNNOLeS | 1.0697459e7 | 226 | 3599200 | 3 | 5.9657e-16 | true | ok | NaN | NaN | first\_order |
| 16 | Ipopt | 9.8422085e6 | 397 | 12321808 | 4 | 8.7928e-15 | true | ok | NaN | NaN | first\_order |
| 16 | JSOSolvers | 3.1090375e8 | 24678 | 768510000 | 6 | 3.9876e-13 | true | ok | NaN | NaN | first\_order |
| 16 | MadNLP | 7.663396e6 | 782 | 16059856 | 4 | 8.7928e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16 | SecondOrderOptimization | 1.556959e6 | 934 | 2598176 | 3 | 4.8304e-19 | true | ok | NaN | NaN | grad\_tol |
| 24 | CaNNOLeS | 2.85688545e7 | 228 | 7662464 | 3 | 1.5729e-15 | true | ok | NaN | NaN | first\_order |
| 24 | Ipopt | 2.4072917e7 | 397 | 27086544 | 4 | 1.9937e-14 | true | ok | NaN | NaN | first\_order |
| 24 | JSOSolvers | 9.14393666e8 | 32240 | 2128289360 | 6 | 4.4417e-13 | true | ok | NaN | NaN | first\_order |
| 24 | MadNLP | 1.7721271e7 | 803 | 34931776 | 4 | 1.9937e-14 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 24 | SecondOrderOptimization | 3.344896e6 | 1348 | 5360288 | 3 | 6.2124e-18 | true | ok | NaN | NaN | grad\_tol |
| 32 | CaNNOLeS | 5.91956875e7 | 228 | 13409152 | 3 | 1.5106e-17 | true | ok | NaN | NaN | first\_order |
| 32 | Ipopt | 3.4788625e7 | 326 | 38351408 | 3 | 5.6243e-13 | true | ok | NaN | NaN | first\_order |
| 32 | JSOSolvers | 1.518104292e9 | 27020 | 3146727248 | 6 | 8.0646e-14 | true | ok | NaN | NaN | first\_order |
| 32 | MadNLP | 4.0846667e7 | 735 | 60327312 | 3 | 5.6243e-13 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32 | SecondOrderOptimization | 8.1541875e6 | 1688 | 9368512 | 3 | 1.0214e-19 | true | ok | NaN | NaN | grad\_tol |
| 48 | CaNNOLeS | 2.12022292e8 | 228 | 31611776 | 3 | 2.2426e-18 | true | ok | NaN | NaN | first\_order |
| 48 | Ipopt | 1.1553e8 | 326 | 83125056 | 3 | 1.2694e-13 | true | ok | NaN | NaN | first\_order |
| 48 | JSOSolvers | 3.368730709e9 | 26030 | 6849955024 | 7 | 1.3641e-13 | true | ok | NaN | NaN | first\_order |
| 48 | MadNLP | 8.0102583e7 | 735 | 113280592 | 3 | 1.2694e-13 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 48 | SecondOrderOptimization | 1.32427667e8 | 2363 | 20672544 | 3 | 7.1656e-20 | true | ok | NaN | NaN | grad\_tol |
| 64 | CaNNOLeS | 5.987154585e8 | 228 | 59808640 | 3 | 1.2884e-18 | true | ok | NaN | NaN | first\_order |
| 64 | Ipopt | 4.95896729e8 | 326 | 183826368 | 3 | 7.1581e-14 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers | 5.874527833e9 | 28310 | 13146936016 | 7 | 1.0301e-13 | true | ok | NaN | NaN | first\_order |
| 64 | MadNLP | 1.10644875e8 | 735 | 211360896 | 3 | 7.1581e-14 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 64 | SecondOrderOptimization | 1.50610104e8 | 3035 | 36232720 | 3 | 1.3842e-19 | true | ok | NaN | NaN | grad\_tol |
| 96 | CaNNOLeS | 1.212485208e9 | 228 | 127785856 | 3 | 3.4120e-19 | true | ok | NaN | NaN | first\_order |
| 96 | Ipopt | 5.05462521e8 | 329 | 334666496 | 3 | 3.6154e-14 | true | ok | NaN | NaN | first\_order |
| 96 | JSOSolvers | 1.3602571833e10 | 29750 | 31375246032 | 7 | 5.3868e-14 | true | ok | NaN | NaN | first\_order |
| 96 | MadNLP | 2.84252667e8 | 738 | 439967664 | 3 | 3.6154e-14 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 96 | SecondOrderOptimization | 1.79696875e8 | 4831 | 81355392 | 3 | 9.6641e-20 | true | ok | NaN | NaN | grad\_tol |
| 128 | CaNNOLeS | 2.801979667e9 | 228 | 250633088 | 3 | 1.1919e-19 | true | ok | NaN | NaN | first\_order |
| 128 | Ipopt | 7.511515415e8 | 329 | 661324032 | 3 | 9.1655e-15 | true | ok | NaN | NaN | first\_order |
| 128 | JSOSolvers | 2.4871332416e10 | 31670 | 59958805200 | 7 | 3.6039e-14 | true | ok | NaN | NaN | first\_order |
| 128 | MadNLP | 5.905627495e8 | 738 | 793921952 | 3 | 9.1655e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 128 | SecondOrderOptimization | 2.586303545e8 | 6307 | 157585232 | 3 | 1.9886e-19 | true | ok | NaN | NaN | grad\_tol |
| 192 | CaNNOLeS | 9.892105125e9 | 228 | 519592832 | 3 | 1.8793e-19 | true | ok | NaN | NaN | first\_order |
| 192 | Ipopt | 1.925646083e9 | 329 | 1410148608 | 3 | 4.2683e-15 | true | ok | NaN | NaN | first\_order |
| 192 | JSOSolvers | 3.0212414166e10 | 16760 | 70470006864 | 6 | 3.0818e-11 | false | timeout | NaN | NaN | max\_time; cost test passes |
| 192 | MadNLP | 1.705544e9 | 738 | 1912025040 | 3 | 4.2683e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 192 | SecondOrderOptimization | 5.380174375e8 | 9257 | 331446464 | 3 | 4.6601e-19 | true | ok | NaN | NaN | grad\_tol |
| 256 | CaNNOLeS | 2.504060325e10 | 228 | 970464128 | 3 | 7.7356e-20 | true | ok | NaN | NaN | first\_order |
| 256 | Ipopt | 4.453375083e9 | 329 | 2647094528 | 3 | 8.2424e-16 | true | ok | NaN | NaN | first\_order |
| 256 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 192 |
| 256 | MadNLP | 1.2093097417e10 | 962 | 4369744720 | 3 | 8.2424e-16 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 256 | SecondOrderOptimization | 1.179891291e9 | 12644 | 2137831168 | 3 | 2.3940e-19 | true | ok | NaN | NaN | grad\_tol |

---

## Recommendation Followed

What each row other than SecondOrderOptimization's ran of the case's recommendation: its package's method for the recommended iterator where it has one, else its nearest, and the package's option for the recommended linear solve where it offers one, else its default.

| Size | Row | Iterator | Linear Solve |
|:---|:---|:---|:---|
| 4 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS's :LM method is not implemented (0.8.0) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 4 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 4 | JSOSolvers | no: runs trunk: JSOSolvers has no Levenberg–Marquardt | no: no counterpart: trunk and tron are matrix-free |
| 4 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 8 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS's :LM method is not implemented (0.8.0) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 8 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 8 | JSOSolvers | no: runs trunk: JSOSolvers has no Levenberg–Marquardt | no: no counterpart: trunk and tron are matrix-free |
| 8 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 12 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS's :LM method is not implemented (0.8.0) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 12 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 12 | JSOSolvers | no: runs trunk: JSOSolvers has no Levenberg–Marquardt | no: no counterpart: trunk and tron are matrix-free |
| 12 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 16 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS's :LM method is not implemented (0.8.0) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 16 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 16 | JSOSolvers | no: runs trunk: JSOSolvers has no Levenberg–Marquardt | no: no counterpart: trunk and tron are matrix-free |
| 16 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 24 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS's :LM method is not implemented (0.8.0) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 24 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 24 | JSOSolvers | no: runs trunk: JSOSolvers has no Levenberg–Marquardt | no: no counterpart: trunk and tron are matrix-free |
| 24 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 32 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS's :LM method is not implemented (0.8.0) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 32 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 32 | JSOSolvers | no: runs trunk: JSOSolvers has no Levenberg–Marquardt | no: no counterpart: trunk and tron are matrix-free |
| 32 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 48 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS's :LM method is not implemented (0.8.0) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 48 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 48 | JSOSolvers | no: runs trunk: JSOSolvers has no Levenberg–Marquardt | no: no counterpart: trunk and tron are matrix-free |
| 48 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 64 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS's :LM method is not implemented (0.8.0) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 64 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 64 | JSOSolvers | no: runs trunk: JSOSolvers has no Levenberg–Marquardt | no: no counterpart: trunk and tron are matrix-free |
| 64 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 96 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS's :LM method is not implemented (0.8.0) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 96 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 96 | JSOSolvers | no: runs trunk: JSOSolvers has no Levenberg–Marquardt | no: no counterpart: trunk and tron are matrix-free |
| 96 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 128 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS's :LM method is not implemented (0.8.0) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 128 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 128 | JSOSolvers | no: runs trunk: JSOSolvers has no Levenberg–Marquardt | no: no counterpart: trunk and tron are matrix-free |
| 128 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 192 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS's :LM method is not implemented (0.8.0) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 192 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 192 | JSOSolvers | no: runs trunk: JSOSolvers has no Levenberg–Marquardt | no: no counterpart: trunk and tron are matrix-free |
| 192 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 256 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS's :LM method is not implemented (0.8.0) | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 256 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 256 | JSOSolvers | no: runs trunk: JSOSolvers has no Levenberg–Marquardt | no: no counterpart: trunk and tron are matrix-free |
| 256 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
