# Benchmark Results: Sparse Multi-dimensional Rosenbrock

- **Category**: large_sparse
- **Scaling Metric**: Variables n
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T22:05:22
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
| 100 | JuMP | 14416.0 | 1 | 16 | 33417.0 | 1 | 32 |
| 100 | NLLSModel | 223.1012658227848 | 1 | 16 | 3035.714285714286 | 1 | 64 |
| 100 | Standalone (Sparse) | 226.59550561797752 | 1 | 16 | 5302.0 | 22 | 18544 |
| 250 | JuMP | 36000.0 | 1 | 16 | 82708.0 | 1 | 32 |
| 250 | NLLSModel | 654.5 | 1 | 16 | 7708.333333333333 | 1 | 64 |
| 250 | Standalone (Sparse) | 435.67391304347825 | 1 | 16 | 11583.0 | 23 | 43840 |
| 500 | JuMP | 73333.0 | 1 | 16 | 164250.0 | 1 | 32 |
| 500 | NLLSModel | 925.0 | 1 | 16 | 15417.0 | 1 | 64 |
| 500 | Standalone (Sparse) | 776.68 | 1 | 16 | 22542.0 | 24 | 87152 |
| 1000 | JuMP | 153584.0 | 1 | 16 | 336709.0 | 1 | 32 |
| 1000 | NLLSModel | 1513.6666666666667 | 1 | 16 | 31083.0 | 1 | 64 |
| 1000 | Standalone (Sparse) | 1691.0 | 1 | 16 | 40917.0 | 24 | 173712 |
| 2500 | JuMP | 375458.0 | 1 | 16 | 872625.0 | 1 | 32 |
| 2500 | NLLSModel | 1459.0 | 1 | 16 | 31334.0 | 1 | 64 |
| 2500 | Standalone (Sparse) | 4925.0 | 1 | 16 | 97375.0 | 25 | 466032 |
| 5000 | JuMP | 712708.0 | 1 | 16 | 1.716834e6 | 1 | 32 |
| 5000 | NLLSModel | 1925.0 | 1 | 16 | 71291.0 | 1 | 64 |
| 5000 | Standalone (Sparse) | 9750.0 | 1 | 16 | 198041.0 | 25 | 890480 |
| 10000 | JuMP | 1.487083e6 | 1 | 16 | 3.419584e6 | 1 | 32 |
| 10000 | NLLSModel | 3033.2 | 1 | 16 | 107542.0 | 1 | 64 |
| 10000 | Standalone (Sparse) | 19000.0 | 1 | 16 | 393167.0 | 25 | 1731184 |
| 20000 | JuMP | 3.015333e6 | 1 | 16 | 7.033333e6 | 1 | 32 |
| 20000 | NLLSModel | 5083.5 | 1 | 16 | 215250.0 | 1 | 64 |
| 20000 | Standalone (Sparse) | 35458.0 | 1 | 16 | 793166.0 | 25 | 3428976 |
| 35000 | JuMP | 4.908916e6 | 1 | 16 | 1.2148e7 | 1 | 32 |
| 35000 | NLLSModel | 8527.666666666666 | 1 | 16 | 371250.0 | 1 | 64 |
| 35000 | Standalone (Sparse) | 61000.0 | 1 | 16 | 1.388667e6 | 25 | 5964400 |
| 50000 | JuMP | 7.04075e6 | 1 | 16 | 1.7311958e7 | 1 | 32 |
| 50000 | NLLSModel | 12000.0 | 1 | 16 | 544459.0 | 1 | 64 |
| 50000 | Standalone (Sparse) | 86667.0 | 1 | 16 | 2.194542e6 | 25 | 8487536 |
| 75000 | JuMP | 1.1477125e7 | 1 | 16 | 2.7180333e7 | 1 | 32 |
| 75000 | NLLSModel | 34875.0 | 1 | 16 | 873375.0 | 1 | 64 |
| 75000 | Standalone (Sparse) | 136417.0 | 1 | 16 | 3.047625e6 | 25 | 12649072 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommendations are pinned: computed before this run (`data/pinned_recommendations.toml`), not asked again. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 100 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000187667 |
| 250 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.015731708 |
| 500 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.018685041 |
| 1000 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000790209 |
| 2500 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 1.30975 |
| 5000 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.0030785 |
| 10000 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.005836875 |
| 20000 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.013008167 |
| 35000 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.01929625 |
| 50000 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.056136708 |
| 75000 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.042533542 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 100 | CaNNOLeS | 103854.0 | 220 | 171744 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 100 | Ipopt | 1.420958e6 | 524 | 122896 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 100 | JSOSolvers | 324791.0 | 686 | 212064 | 7 | 9.2500e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 100 | LeastSquaresOptim | 133333.5 | 75 | 22064 | 5 | 5.0660e-28 | true | ok | NaN | NaN | converged |
| 100 | MadNLP | 558375.0 | 713 | 141952 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 100 | NonlinearSolve | 515604.0 | 1086 | 771472 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 100 | Optim | 213146.0 | 553 | 372912 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 100 | SecondOrderOptimization | 126312.5 | 355 | 247376 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 250 | CaNNOLeS | 244333.0 | 239 | 410656 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 250 | Ipopt | 2.5577295e6 | 557 | 260400 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 250 | JSOSolvers | 603500.0 | 792 | 489136 | 7 | 1.0154e-16 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 250 | LeastSquaresOptim | 299583.0 | 78 | 40992 | 5 | 5.7069e-28 | true | ok | NaN | NaN | converged |
| 250 | MadNLP | 935291.5 | 729 | 278816 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 250 | NonlinearSolve | 917542.0 | 1116 | 1762544 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 250 | Optim | 386187.5 | 576 | 853216 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 250 | SecondOrderOptimization | 296937.5 | 370 | 567280 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 500 | CaNNOLeS | 472312.5 | 251 | 798176 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 500 | Ipopt | 4.4330625e6 | 563 | 505136 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 500 | JSOSolvers | 1.044875e6 | 805 | 946400 | 7 | 9.5090e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 500 | LeastSquaresOptim | 584896.0 | 88 | 74400 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 500 | MadNLP | 1.5450625e6 | 774 | 517808 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 500 | NonlinearSolve | 1.4693745e6 | 1157 | 3472336 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 500 | Optim | 637666.5 | 602 | 1691584 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 500 | SecondOrderOptimization | 418479.5 | 409 | 1126288 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 1000 | CaNNOLeS | 910542.0 | 253 | 1588736 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 1000 | Ipopt | 8.118667e6 | 565 | 998512 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 1000 | JSOSolvers | 1.874792e6 | 807 | 1859840 | 7 | 8.5552e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 1000 | LeastSquaresOptim | 1.1857915e6 | 88 | 140256 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 1000 | MadNLP | 2.7188955e6 | 802 | 994352 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1000 | NonlinearSolve | 2.650042e6 | 1226 | 6925904 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 1000 | Optim | 1.090792e6 | 622 | 3366336 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 1000 | SecondOrderOptimization | 803042.0 | 426 | 2239792 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 2500 | CaNNOLeS | 2.1493335e6 | 253 | 4234752 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 2500 | Ipopt | 1.9401354e7 | 567 | 2741200 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 2500 | JSOSolvers | 4.412542e6 | 807 | 5468416 | 7 | 7.4926e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 2500 | LeastSquaresOptim | 3.085458e6 | 88 | 362480 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 2500 | MadNLP | 6.340271e6 | 802 | 2562944 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2500 | NonlinearSolve | 6.2606875e6 | 1236 | 18135600 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 2500 | Optim | 2.594479e6 | 628 | 8909056 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 2500 | SecondOrderOptimization | 1.8509375e6 | 564 | 6161680 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 5000 | CaNNOLeS | 4.294729e6 | 253 | 8166912 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 5000 | Ipopt | 4.1098792e7 | 569 | 4938768 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 5000 | JSOSolvers | 8.445875e6 | 807 | 9257216 | 7 | 6.9279e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 5000 | LeastSquaresOptim | 5.9469795e6 | 88 | 749024 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 5000 | MadNLP | 1.2423333e7 | 802 | 5262896 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 5000 | NonlinearSolve | 1.2499563e7 | 1400 | 37592176 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 5000 | Optim | 5.191792e6 | 628 | 18005248 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 5000 | SecondOrderOptimization | 3.587979e6 | 618 | 12417440 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 10000 | CaNNOLeS | 1.0043146e7 | 253 | 15785472 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 10000 | Ipopt | 1.749741667e9 | 583 | 9628208 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 10000 | JSOSolvers | 2.80913292e8 | 807 | 18301184 | 7 | 6.5636e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 10000 | LeastSquaresOptim | 1.1906375e7 | 88 | 1325904 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 10000 | MadNLP | 2.4832771e7 | 802 | 9868896 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 10000 | NonlinearSolve | 2.7167625e7 | 1325 | 69035968 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 10000 | Optim | 1.0865417e7 | 628 | 33502464 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 10000 | SecondOrderOptimization | 7.117083e6 | 564 | 23042288 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 20000 | CaNNOLeS | 2.7139125e7 | 253 | 33005056 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 20000 | Ipopt | 1.937273083e9 | 585 | 19236432 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 20000 | JSOSolvers | 3.36164583e8 | 807 | 36569344 | 7 | 6.3519e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 20000 | LeastSquaresOptim | 2.62896665e7 | 93 | 2642784 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 20000 | MadNLP | 5.31720205e7 | 811 | 19071408 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 20000 | NonlinearSolve | 5.3549834e7 | 1294 | 137905616 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 20000 | Optim | 2.285925e7 | 628 | 66790656 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 20000 | SecondOrderOptimization | 2.3019125e7 | 565 | 46046656 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 35000 | CaNNOLeS | 4.1303208e7 | 253 | 61906432 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 35000 | Ipopt | 2.082786667e9 | 587 | 34082416 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 35000 | JSOSolvers | 3.70871708e8 | 807 | 64061696 | 7 | 6.2538e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 35000 | LeastSquaresOptim | 4.4829125e7 | 93 | 4703584 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 35000 | MadNLP | 9.2052875e7 | 811 | 33856432 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 35000 | NonlinearSolve | 9.3621459e7 | 1330 | 242616336 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 35000 | Optim | 3.90641875e7 | 640 | 117114304 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 35000 | SecondOrderOptimization | 3.3016979e7 | 572 | 80734256 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 50000 | CaNNOLeS | 6.00381665e7 | 253 | 78601728 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 50000 | Ipopt | 2.020546417e9 | 587 | 48627312 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 50000 | JSOSolvers | 4.64057334e8 | 858 | 98469376 | 8 | 5.2000e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 50000 | LeastSquaresOptim | 6.4369625e7 | 93 | 6548832 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 50000 | MadNLP | 1.31429979e8 | 816 | 47539200 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 50000 | NonlinearSolve | 1.31974458e8 | 1322 | 340641680 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 50000 | Optim | 5.6546875e7 | 628 | 165283072 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 50000 | SecondOrderOptimization | 5.0958875e7 | 565 | 113782720 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 75000 | CaNNOLeS | 8.1848458e7 | 253 | 128966144 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 75000 | Ipopt | 2.246617833e9 | 589 | 71110288 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 75000 | JSOSolvers | 2.54010583e8 | 613 | 154599024 | 9 | 6.8484e-20 | true | ok | NaN | NaN | first\_order |
| 75000 | LeastSquaresOptim | 1.034638125e8 | 92 | 9758176 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 75000 | MadNLP | 2.00316125e8 | 811 | 70635440 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 75000 | NonlinearSolve | 1.98018666e8 | 1323 | 508774304 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 75000 | Optim | 8.3963333e7 | 648 | 246384192 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 75000 | SecondOrderOptimization | 1.16732333e8 | 585 | 169573632 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |

---

## Recommendation Followed

What each row other than SecondOrderOptimization's ran of the case's recommendation: its package's method for the recommended iterator where it has one, else its nearest, and the package's option for the recommended linear solve where it offers one, else its default.

| Size | Row | Iterator | Linear Solve |
|:---|:---|:---|:---|
| 100 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 100 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 100 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 100 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 100 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 100 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 100 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 250 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 250 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 250 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 250 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 250 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 250 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 250 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 500 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 500 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 500 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 500 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 500 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 500 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 500 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1000 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1000 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1000 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 1000 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 1000 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 1000 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 1000 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2500 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 2500 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 2500 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 2500 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 2500 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 2500 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 2500 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 5000 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 5000 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 5000 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 5000 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 5000 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 5000 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 5000 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10000 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 10000 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 10000 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 10000 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 10000 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 10000 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 10000 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 20000 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 20000 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 20000 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 20000 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 20000 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 20000 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 20000 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 35000 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 35000 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 35000 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 35000 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 35000 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 35000 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 35000 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 50000 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 50000 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 50000 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 50000 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 50000 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 50000 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 50000 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 75000 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 75000 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 75000 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 75000 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 75000 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 75000 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 75000 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
