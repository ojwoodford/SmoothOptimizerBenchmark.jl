# Benchmark Results: Sparse Bundle Adjustment

- **Category**: large_sparse
- **Scaling Metric**: Cameras Ncam
- **Optimizer Target Model**: BundleAdjustmentModels
- **Derivatives**: mixed
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-15T00:14:37
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=1, Julia threads=1, BLAS threads=1
- **Git Commit**: 47f0ed1
- **Dependency Commits**: BlockLinearSystems v0.3.9, DampedLinearSolve v0.2.1, NLLSModel v0.3.1, OptimizationVariableInterface v0.3.0, SecondOrderOptimization v0.3.1

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 4 | BundleAdjustmentModels | 5802.0 | 1 | 16 | 65000.0 | 22 | 199440 |
| 4 | NLLSModel | 1856.090909090909 | 1 | 16 | 15584.0 | 1 | 256 |
| 8 | BundleAdjustmentModels | 24166.0 | 1 | 16 | 284833.0 | 23 | 729456 |
| 8 | NLLSModel | 6930.666666666667 | 1 | 16 | 60000.0 | 1 | 256 |
| 12 | BundleAdjustmentModels | 36542.0 | 1 | 16 | 429875.0 | 24 | 1420704 |
| 12 | NLLSModel | 11875.0 | 1 | 16 | 93000.0 | 1 | 256 |
| 16 | BundleAdjustmentModels | 47625.0 | 1 | 16 | 597583.0 | 24 | 2146832 |
| 16 | NLLSModel | 15666.0 | 1 | 16 | 126000.0 | 1 | 256 |
| 24 | BundleAdjustmentModels | 104875.0 | 1 | 16 | 1.240792e6 | 24 | 4782272 |
| 24 | NLLSModel | 33833.0 | 1 | 16 | 286792.0 | 1 | 256 |
| 32 | BundleAdjustmentModels | 185083.0 | 1 | 16 | 2.232542e6 | 24 | 8479104 |
| 32 | NLLSModel | 61458.0 | 1 | 16 | 499666.0 | 1 | 256 |
| 48 | BundleAdjustmentModels | 410459.0 | 1 | 16 | 4.991375e6 | 24 | 19050288 |
| 48 | NLLSModel | 137291.0 | 1 | 16 | 1.144208e6 | 1 | 256 |
| 64 | BundleAdjustmentModels | 725958.0 | 1 | 16 | 9.355666e6 | 24 | 33783984 |
| 64 | NLLSModel | 237167.0 | 1 | 16 | 2.02575e6 | 1 | 256 |
| 96 | BundleAdjustmentModels | 1.612167e6 | 1 | 16 | 2.24535e7 | 25 | 75963504 |
| 96 | NLLSModel | 521916.0 | 1 | 16 | 5.03325e6 | 1 | 256 |
| 128 | BundleAdjustmentModels | 2.910584e6 | 1 | 16 | 4.07055e7 | 25 | 136003184 |
| 128 | NLLSModel | 922916.0 | 1 | 16 | 8.680667e6 | 1 | 256 |
| 192 | BundleAdjustmentModels | 6.58275e6 | 1 | 16 | 9.2292375e7 | 25 | 303666800 |
| 192 | NLLSModel | 2.056125e6 | 1 | 16 | 2.0445e7 | 1 | 256 |
| 256 | BundleAdjustmentModels | 1.1414333e7 | 1 | 16 | 1.74397583e8 | 25 | 539777648 |
| 256 | NLLSModel | 3.643083e6 | 1 | 16 | 5.4089167e7 | 1 | 448 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommendations are pinned: computed before this run (`data/pinned_recommendations.toml`), not asked again. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 4 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.000388875 |
| 8 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.398290084 |
| 12 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.001849792 |
| 16 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.002786292 |
| 24 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.007235583 |
| 32 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.013439958 |
| 48 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.038333125 |
| 64 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.08213475 |
| 96 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.262846375 |
| 128 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.715409416 |
| 192 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 2.105393708 |
| 256 | hessian | eliminate | sparse | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 6.795621917 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 4 | CaNNOLeS | 671208.5 | 208 | 506240 | 3 | 5.7005e-13 | true | ok | NaN | NaN | first\_order |
| 4 | Ipopt | 1.3395e6 | 306 | 1036736 | 3 | 5.9332e-12 | true | ok | NaN | NaN | first\_order |
| 4 | JSOSolvers | 1.71664165e7 | 10589 | 46126528 | 6 | 9.0046e-13 | true | ok | NaN | NaN | first\_order |
| 4 | MadNLP | 845229.5 | 678 | 1476112 | 3 | 5.9332e-12 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4 | SecondOrderOptimization | 143291.0 | 398 | 228496 | 3 | 7.1400e-17 | true | ok | NaN | NaN | grad\_tol |
| 8 | CaNNOLeS | 4.4750415e6 | 218 | 1852768 | 3 | 8.4558e-17 | true | ok | NaN | NaN | first\_order |
| 8 | Ipopt | 4.9153335e6 | 377 | 4789648 | 4 | 8.1754e-16 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers | 9.1281333e7 | 14627 | 243793648 | 6 | 2.4846e-13 | true | ok | NaN | NaN | first\_order |
| 8 | MadNLP | 3.1328125e6 | 744 | 6496352 | 4 | 8.1754e-16 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8 | SecondOrderOptimization | 620583.5 | 557 | 765808 | 3 | 7.4325e-20 | true | ok | NaN | NaN | grad\_tol |
| 12 | CaNNOLeS | 7.2154375e6 | 226 | 2687840 | 3 | 2.3296e-16 | true | ok | NaN | NaN | first\_order |
| 12 | Ipopt | 6.791271e6 | 397 | 8487504 | 4 | 3.4959e-15 | true | ok | NaN | NaN | first\_order |
| 12 | JSOSolvers | 1.72300146e8 | 19578 | 456431920 | 6 | 5.4236e-13 | true | ok | NaN | NaN | first\_order |
| 12 | MadNLP | 5.9422085e6 | 782 | 11083008 | 4 | 3.4959e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 12 | SecondOrderOptimization | 1.002187e6 | 715 | 1274448 | 3 | 8.0532e-20 | true | ok | NaN | NaN | grad\_tol |
| 16 | CaNNOLeS | 1.0523833e7 | 226 | 3599200 | 3 | 5.9657e-16 | true | ok | NaN | NaN | first\_order |
| 16 | Ipopt | 9.127292e6 | 397 | 12321808 | 4 | 8.7928e-15 | true | ok | NaN | NaN | first\_order |
| 16 | JSOSolvers | 2.892078955e8 | 24678 | 768510000 | 6 | 3.9876e-13 | true | ok | NaN | NaN | first\_order |
| 16 | MadNLP | 9.792542e6 | 782 | 16059856 | 4 | 8.7928e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16 | SecondOrderOptimization | 1.4214165e6 | 859 | 1996624 | 3 | 4.8304e-19 | true | ok | NaN | NaN | grad\_tol |
| 24 | CaNNOLeS | 2.7876458e7 | 228 | 7662464 | 3 | 1.5729e-15 | true | ok | NaN | NaN | first\_order |
| 24 | Ipopt | 2.1270854e7 | 397 | 27086544 | 4 | 1.9937e-14 | true | ok | NaN | NaN | first\_order |
| 24 | JSOSolvers | 8.47047938e8 | 32240 | 2128289360 | 6 | 4.4417e-13 | true | ok | NaN | NaN | first\_order |
| 24 | MadNLP | 2.51545e7 | 803 | 37225536 | 4 | 1.9937e-14 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 24 | SecondOrderOptimization | 3.6969795e6 | 1273 | 4104416 | 3 | 6.2124e-18 | true | ok | NaN | NaN | grad\_tol |
| 32 | CaNNOLeS | 5.70715e7 | 228 | 13409152 | 3 | 1.5106e-17 | true | ok | NaN | NaN | first\_order |
| 32 | Ipopt | 3.6184958e7 | 326 | 43332144 | 3 | 5.6243e-13 | true | ok | NaN | NaN | first\_order |
| 32 | JSOSolvers | 1.252577708e9 | 27020 | 3146727248 | 6 | 8.0646e-14 | true | ok | NaN | NaN | first\_order |
| 32 | MadNLP | 4.1005583e7 | 735 | 65930640 | 3 | 5.6243e-13 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32 | SecondOrderOptimization | 7.4991455e6 | 1613 | 7158240 | 3 | 1.0214e-19 | true | ok | NaN | NaN | grad\_tol |
| 48 | CaNNOLeS | 1.59031208e8 | 228 | 35347328 | 3 | 2.2426e-18 | true | ok | NaN | NaN | first\_order |
| 48 | Ipopt | 9.23718955e7 | 326 | 87745344 | 3 | 1.2694e-13 | true | ok | NaN | NaN | first\_order |
| 48 | JSOSolvers | 2.71469425e9 | 26030 | 6849955024 | 7 | 1.3641e-13 | true | ok | NaN | NaN | first\_order |
| 48 | MadNLP | 1.15706292e8 | 735 | 119572048 | 3 | 1.2694e-13 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 48 | SecondOrderOptimization | 2.1115541e7 | 2288 | 15711840 | 3 | 7.1656e-20 | true | ok | NaN | NaN | grad\_tol |
| 64 | CaNNOLeS | 3.37766917e8 | 228 | 57072512 | 3 | 1.2884e-18 | true | ok | NaN | NaN | first\_order |
| 64 | Ipopt | 1.90975e8 | 326 | 154892224 | 3 | 7.1581e-14 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers | 5.258906583e9 | 28310 | 13146936016 | 7 | 1.0301e-13 | true | ok | NaN | NaN | first\_order |
| 64 | MadNLP | 2.499745415e8 | 735 | 204250240 | 3 | 7.1581e-14 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 64 | SecondOrderOptimization | 4.5148125e7 | 2957 | 30133184 | 3 | 1.3842e-19 | true | ok | NaN | NaN | grad\_tol |
| 96 | CaNNOLeS | 1.079004792e9 | 228 | 129850240 | 3 | 3.4120e-19 | true | ok | NaN | NaN | first\_order |
| 96 | Ipopt | 5.37878916e8 | 329 | 367893248 | 3 | 3.6154e-14 | true | ok | NaN | NaN | first\_order |
| 96 | JSOSolvers | 1.2730405959e10 | 29750 | 31081644752 | 7 | 5.3868e-14 | true | ok | NaN | NaN | first\_order |
| 96 | MadNLP | 7.702996665e8 | 738 | 521527216 | 3 | 3.6154e-14 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 96 | SecondOrderOptimization | 1.393263545e8 | 4753 | 61808688 | 3 | 9.6640e-20 | true | ok | NaN | NaN | grad\_tol |
| 128 | CaNNOLeS | 2.697303459e9 | 228 | 230153088 | 3 | 1.1919e-19 | true | ok | NaN | NaN | first\_order |
| 128 | Ipopt | 9.74387333e8 | 329 | 642007296 | 3 | 9.1655e-15 | true | ok | NaN | NaN | first\_order |
| 128 | JSOSolvers | 2.4154525e10 | 31670 | 59341062864 | 7 | 3.6039e-14 | true | ok | NaN | NaN | first\_order |
| 128 | MadNLP | 1.890380458e9 | 738 | 813664672 | 3 | 9.1655e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 128 | SecondOrderOptimization | 3.10852125e8 | 6229 | 108514560 | 3 | 1.9886e-19 | true | ok | NaN | NaN | grad\_tol |
| 192 | CaNNOLeS | 9.685253333e9 | 228 | 499735424 | 3 | 1.8793e-19 | true | ok | NaN | NaN | first\_order |
| 192 | Ipopt | 2.844361084e9 | 329 | 1393682688 | 3 | 4.2683e-15 | true | ok | NaN | NaN | first\_order |
| 192 | JSOSolvers | 3.0127863e10 | 16940 | 71197591376 | 6 | 3.0413e-11 | false | timeout | NaN | NaN | max\_time; cost test passes |
| 192 | MadNLP | 5.571027417e9 | 738 | 1872048080 | 3 | 4.2683e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 192 | SecondOrderOptimization | 1.14821875e9 | 9179 | 308524656 | 3 | 4.6601e-19 | true | ok | NaN | NaN | grad\_tol |
| 256 | CaNNOLeS | 2.380541075e10 | 228 | 984570752 | 3 | 7.7356e-20 | true | ok | NaN | NaN | first\_order |
| 256 | Ipopt | 7.127011875e9 | 329 | 2633643264 | 3 | 8.2424e-16 | true | ok | NaN | NaN | first\_order |
| 256 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 192 |
| 256 | MadNLP | 1.5187764208e10 | 961 | 4380984128 | 3 | 8.2424e-16 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 256 | SecondOrderOptimization | 3.21983825e9 | 12567 | 2131360880 | 3 | 2.3940e-19 | true | ok | NaN | NaN | grad\_tol |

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
