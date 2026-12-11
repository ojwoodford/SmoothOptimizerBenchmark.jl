# Benchmark Results: Sparse Bundle Adjustment

- **Category**: large_sparse
- **Scaling Metric**: Cameras Ncam
- **Optimizer Target Model**: BundleAdjustmentModels
- **Derivatives**: mixed
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-08T11:33:22
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=1, Julia threads=1, BLAS threads=1
- **Git Commit**: 1dd96bb-dirty
- **Dependency Commits**: BlockLinearSystems f6d1d13, DampedLinearSolve cb402d9, NLLSModel 744a105, OptimizationVariableInterface c2585f4, SecondOrderOptimization 85822ef

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 4 | BundleAdjustmentModels | 5854.25 | 1 | 16 | 70208.0 | 22 | 199440 |
| 4 | NLLSModel | 1939.3636363636363 | 1 | 16 | 26667.0 | 561 | 65536 |
| 8 | BundleAdjustmentModels | 24333.0 | 1 | 16 | 257041.0 | 23 | 729456 |
| 8 | NLLSModel | 7250.0 | 1 | 16 | 103583.0 | 2241 | 261376 |
| 12 | BundleAdjustmentModels | 36791.0 | 1 | 16 | 400667.0 | 24 | 1420704 |
| 12 | NLLSModel | 12125.0 | 1 | 16 | 154750.0 | 3361 | 391936 |
| 16 | BundleAdjustmentModels | 47875.0 | 1 | 16 | 566667.0 | 24 | 2146832 |
| 16 | NLLSModel | 16167.0 | 1 | 16 | 203916.0 | 4481 | 522496 |
| 24 | BundleAdjustmentModels | 105500.0 | 1 | 16 | 1.322625e6 | 24 | 4782272 |
| 24 | NLLSModel | 35125.0 | 1 | 16 | 460500.0 | 10081 | 1175296 |
| 32 | BundleAdjustmentModels | 186083.0 | 1 | 16 | 2.266917e6 | 24 | 8479104 |
| 32 | NLLSModel | 63875.0 | 1 | 16 | 822917.0 | 17921 | 2089216 |
| 48 | BundleAdjustmentModels | 413875.0 | 1 | 16 | 5.0565e6 | 24 | 19050288 |
| 48 | NLLSModel | 140000.0 | 1 | 16 | 1.870708e6 | 40321 | 4700416 |
| 64 | BundleAdjustmentModels | 731917.0 | 1 | 16 | 9.466917e6 | 24 | 33783984 |
| 64 | NLLSModel | 246833.0 | 1 | 16 | 3.400542e6 | 71681 | 8356096 |
| 96 | BundleAdjustmentModels | 1.623917e6 | 1 | 16 | 2.2270459e7 | 25 | 75963504 |
| 96 | NLLSModel | 546875.0 | 1 | 16 | 7.87975e6 | 161281 | 18800896 |
| 128 | BundleAdjustmentModels | 2.900167e6 | 1 | 16 | 4.1068084e7 | 25 | 135020144 |
| 128 | NLLSModel | 958583.0 | 1 | 16 | 1.5333125e7 | 286721 | 33423616 |
| 192 | BundleAdjustmentModels | 6.509792e6 | 1 | 16 | 9.2584084e7 | 25 | 303666800 |
| 192 | NLLSModel | 2.138209e6 | 1 | 16 | 3.5959e7 | 645121 | 75202816 |
| 256 | BundleAdjustmentModels | 1.1493416e7 | 1 | 16 | 1.77886542e8 | 25 | 540138096 |
| 256 | NLLSModel | 3.787084e6 | 1 | 16 | 8.5634375e7 | 1146881 | 162529728 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 4 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.00047075 |
| 8 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.400556875 |
| 12 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.002397125 |
| 16 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.003539417 |
| 24 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.008900708 |
| 32 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.017897791 |
| 48 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.049007834 |
| 64 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.134559084 |
| 96 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.320757333 |
| 128 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 0.665621167 |
| 192 | hessian | eliminate | dense | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 2.25476525 |
| 256 | hessian | eliminate | sparse | cholesky | levenbergmarquardt | Float64 | F\_rankdeficient, RS\_hessian, RS\_hessian, L\_schur, I\_rankdeficient | 11.678985584 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 4 | CaNNOLeS | 684146.0 | 208 | 506240 | 3 | 5.7005e-13 | true | ok | NaN | NaN | first\_order |
| 4 | Ipopt | 1.395458e6 | 306 | 1036736 | 3 | 5.9332e-12 | true | ok | NaN | NaN | first\_order |
| 4 | JSOSolvers (tron) | 2.8023666e7 | 16944 | 73683040 | 10 | 1.6390e-13 | true | ok | NaN | NaN | first\_order |
| 4 | JSOSolvers (trunk) | 1.7487416e7 | 10589 | 46126528 | 6 | 9.0046e-13 | true | ok | NaN | NaN | first\_order |
| 4 | MadNLP | 839833.0 | 541 | 1454432 | 3 | 5.9332e-12 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4 | SecondOrderOptimization | 192291.0 | 2636 | 489312 | 3 | 7.1400e-17 | true | ok | NaN | NaN | grad\_tol |
| 8 | CaNNOLeS | 4.399125e6 | 218 | 1852768 | 3 | 8.4558e-17 | true | ok | NaN | NaN | first\_order |
| 8 | Ipopt | 4.895979e6 | 377 | 4789648 | 4 | 8.1754e-16 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers (tron) | 1.51950667e8 | 24098 | 401308832 | 9 | 8.0596e-14 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers (trunk) | 9.1689667e7 | 14627 | 243793648 | 6 | 2.4846e-13 | true | ok | NaN | NaN | first\_order |
| 8 | MadNLP | 3.1082915e6 | 582 | 6467744 | 4 | 8.1754e-16 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8 | SecondOrderOptimization | 786479.5 | 9515 | 1809984 | 3 | 7.4325e-20 | true | ok | NaN | NaN | grad\_tol |
| 12 | CaNNOLeS | 7.2267915e6 | 226 | 2687840 | 3 | 2.3296e-16 | true | ok | NaN | NaN | first\_order |
| 12 | Ipopt | 7.024083e6 | 397 | 8487504 | 4 | 3.4959e-15 | true | ok | NaN | NaN | first\_order |
| 12 | JSOSolvers (tron) | 2.11164417e8 | 24088 | 560369552 | 10 | 4.9516e-13 | true | ok | NaN | NaN | first\_order |
| 12 | JSOSolvers (trunk) | 1.723175625e8 | 19578 | 456431920 | 6 | 5.4236e-13 | true | ok | NaN | NaN | first\_order |
| 12 | MadNLP | 5.97775e6 | 614 | 11048640 | 4 | 3.4959e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 12 | SecondOrderOptimization | 1.2374585e6 | 14153 | 2840864 | 3 | 8.0532e-20 | true | ok | NaN | NaN | grad\_tol |
| 16 | CaNNOLeS | 1.0444542e7 | 226 | 3599200 | 3 | 5.9657e-16 | true | ok | NaN | NaN | first\_order |
| 16 | Ipopt | 9.3457915e6 | 397 | 12321808 | 4 | 8.7928e-15 | true | ok | NaN | NaN | first\_order |
| 16 | JSOSolvers (tron) | 3.97047583e8 | 33958 | 1056231552 | 11 | 2.3327e-13 | true | ok | NaN | NaN | first\_order |
| 16 | JSOSolvers (trunk) | 2.88058667e8 | 24678 | 768510000 | 6 | 3.9876e-13 | true | ok | NaN | NaN | first\_order |
| 16 | MadNLP | 9.7842705e6 | 614 | 16022416 | 4 | 8.7928e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16 | SecondOrderOptimization | 1.711271e6 | 18777 | 4085280 | 3 | 4.8304e-19 | true | ok | NaN | NaN | grad\_tol |
| 24 | CaNNOLeS | 2.78030625e7 | 228 | 7662464 | 3 | 1.5729e-15 | true | ok | NaN | NaN | first\_order |
| 24 | Ipopt | 2.1689375e7 | 397 | 27086544 | 4 | 1.9937e-14 | true | ok | NaN | NaN | first\_order |
| 24 | JSOSolvers (tron) | 9.18987375e8 | 34648 | 2283195568 | 9 | 4.2689e-13 | true | ok | NaN | NaN | first\_order |
| 24 | JSOSolvers (trunk) | 8.59168375e8 | 32240 | 2128289360 | 6 | 4.4417e-13 | true | ok | NaN | NaN | first\_order |
| 24 | MadNLP | 2.51244165e7 | 625 | 34881888 | 4 | 1.9937e-14 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 24 | SecondOrderOptimization | 4.347312e6 | 41591 | 8804272 | 3 | 6.2124e-18 | true | ok | NaN | NaN | grad\_tol |
| 32 | CaNNOLeS | 5.74918125e7 | 228 | 13409152 | 3 | 1.5106e-17 | true | ok | NaN | NaN | first\_order |
| 32 | Ipopt | 3.7216041e7 | 326 | 43332144 | 3 | 5.6243e-13 | true | ok | NaN | NaN | first\_order |
| 32 | JSOSolvers (tron) | 1.704443625e9 | 36088 | 4197946736 | 14 | 1.3042e-13 | true | ok | NaN | NaN | first\_order |
| 32 | JSOSolvers (trunk) | 1.277531e9 | 27020 | 3146727248 | 6 | 8.0646e-14 | true | ok | NaN | NaN | first\_order |
| 32 | MadNLP | 4.0990917e7 | 584 | 55685824 | 3 | 5.6243e-13 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32 | SecondOrderOptimization | 8.7976255e6 | 73291 | 15513776 | 3 | 1.0214e-19 | true | ok | NaN | NaN | grad\_tol |
| 48 | CaNNOLeS | 1.60347584e8 | 228 | 35347328 | 3 | 2.2426e-18 | true | ok | NaN | NaN | first\_order |
| 48 | Ipopt | 9.5517104e7 | 326 | 80995136 | 3 | 1.2694e-13 | true | ok | NaN | NaN | first\_order |
| 48 | JSOSolvers (tron) | 3.419800333e9 | 32308 | 8489198624 | 9 | 4.0469e-14 | true | ok | NaN | NaN | first\_order |
| 48 | JSOSolvers (trunk) | 2.743875542e9 | 26030 | 6849955024 | 7 | 1.3641e-13 | true | ok | NaN | NaN | first\_order |
| 48 | MadNLP | 1.14725792e8 | 584 | 112432000 | 3 | 1.2694e-13 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 48 | SecondOrderOptimization | 2.441675e7 | 163566 | 34512176 | 3 | 7.1656e-20 | true | ok | NaN | NaN | grad\_tol |
| 64 | CaNNOLeS | 3.37764e8 | 228 | 65362816 | 3 | 1.2884e-18 | true | ok | NaN | NaN | first\_order |
| 64 | Ipopt | 1.95818e8 | 326 | 152188864 | 3 | 7.1581e-14 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers (tron) | 7.372294334e9 | 39268 | 18218318240 | 8 | 1.0309e-14 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers (trunk) | 5.347068375e9 | 28310 | 13146936016 | 7 | 1.0301e-13 | true | ok | NaN | NaN | first\_order |
| 64 | MadNLP | 2.515078125e8 | 584 | 202373552 | 3 | 7.1581e-14 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 64 | SecondOrderOptimization | 5.1884083e7 | 289675 | 60983952 | 3 | 1.3842e-19 | true | ok | NaN | NaN | grad\_tol |
| 96 | CaNNOLeS | 1.119697292e9 | 228 | 130276224 | 3 | 3.4120e-19 | true | ok | NaN | NaN | first\_order |
| 96 | Ipopt | 5.392222085e8 | 329 | 344972032 | 3 | 3.6154e-14 | true | ok | NaN | NaN | first\_order |
| 96 | JSOSolvers (tron) | 1.7810780125e10 | 40502 | 42232431632 | 12 | 1.3421e-14 | true | ok | NaN | NaN | first\_order |
| 96 | JSOSolvers (trunk) | 1.2909450041e10 | 29750 | 31041454800 | 7 | 5.3868e-14 | true | ok | NaN | NaN | first\_order |
| 96 | MadNLP | 8.55965541e8 | 587 | 473971936 | 3 | 3.6154e-14 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 96 | SecondOrderOptimization | 1.5554075e8 | 649871 | 136879872 | 3 | 9.6640e-20 | true | ok | NaN | NaN | grad\_tol |
| 128 | CaNNOLeS | 2.746658e9 | 228 | 244358016 | 3 | 1.1919e-19 | true | ok | NaN | NaN | first\_order |
| 128 | Ipopt | 9.92499709e8 | 329 | 663929088 | 3 | 9.1655e-15 | true | ok | NaN | NaN | first\_order |
| 128 | JSOSolvers (tron) | 2.6717636625e10 | 34709 | 67259081568 | 8 | 1.2683e-14 | true | ok | NaN | NaN | first\_order |
| 128 | JSOSolvers (trunk) | 2.4425129625e10 | 31670 | 61471376080 | 7 | 3.6039e-14 | true | ok | NaN | NaN | first\_order |
| 128 | MadNLP | 1.897452875e9 | 587 | 820119248 | 3 | 9.1655e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 128 | SecondOrderOptimization | 3.340805e8 | 1153107 | 242207696 | 3 | 1.9886e-19 | true | ok | NaN | NaN | grad\_tol |
| 192 | CaNNOLeS | 1.0318534042e10 | 228 | 528243584 | 3 | 1.8793e-19 | true | ok | NaN | NaN | first\_order |
| 192 | Ipopt | 3.073730291e9 | 329 | 1467738368 | 3 | 4.2683e-15 | true | ok | NaN | NaN | first\_order |
| 192 | JSOSolvers (tron) | 3.0396566167e10 | 17669 | 84607786848 | 6 | 4.4981e-11 | false | timeout | NaN | NaN | max\_time; cost test passes |
| 192 | JSOSolvers (trunk) | 3.0181320709e10 | 17480 | 84759770192 | 6 | 2.5501e-11 | false | timeout | NaN | NaN | max\_time; cost test passes |
| 192 | MadNLP | 5.585797958e9 | 587 | 1852419328 | 3 | 4.2683e-15 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 192 | SecondOrderOptimization | 1.05932375e9 | 2589657 | 544716096 | 3 | 4.6601e-19 | true | ok | NaN | NaN | grad\_tol |
| 256 | CaNNOLeS | 2.4948843541e10 | 228 | 972036992 | 3 | 7.7356e-20 | true | ok | NaN | NaN | first\_order |
| 256 | Ipopt | 7.240022166e9 | 329 | 2635494656 | 3 | 8.2424e-16 | true | ok | NaN | NaN | first\_order |
| 256 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 192 |
| 256 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 192 |
| 256 | MadNLP | 1.6167187709e10 | 909 | 7217975712 | 3 | 8.2424e-16 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 256 | SecondOrderOptimization | 3.081036708e9 | 4600084 | 2801367488 | 3 | 2.3940e-19 | true | ok | NaN | NaN | grad\_tol |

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
