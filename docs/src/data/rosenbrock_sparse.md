# Benchmark Results: Sparse Multi-dimensional Rosenbrock

- **Category**: large_sparse
- **Scaling Metric**: Variables n
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T19:10:05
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
| 100 | JuMP | 120.88815789473684 | 1 | 16 | 19250.0 | 1 | 32 |
| 100 | NLLSModel | 220.3855421686747 | 1 | 16 | 3006.0 | 1 | 64 |
| 100 | Standalone (Sparse) | 193.64761904761906 | 1 | 16 | 4933.2 | 22 | 18544 |
| 250 | JuMP | 188.47663551401868 | 1 | 16 | 47291.0 | 1 | 32 |
| 250 | NLLSModel | 361.3636363636364 | 1 | 16 | 7722.333333333333 | 1 | 64 |
| 250 | Standalone (Sparse) | 391.3333333333333 | 1 | 16 | 11166.0 | 23 | 43840 |
| 500 | JuMP | 270.5466666666667 | 1 | 16 | 93500.0 | 1 | 32 |
| 500 | NLLSModel | 990.0952380952381 | 1 | 16 | 15417.0 | 1 | 64 |
| 500 | Standalone (Sparse) | 759.2592592592592 | 1 | 16 | 21167.0 | 24 | 87152 |
| 1000 | JuMP | 424.6595744680851 | 1 | 16 | 186166.0 | 1 | 32 |
| 1000 | NLLSModel | 1159.7222222222222 | 1 | 16 | 29167.0 | 1 | 64 |
| 1000 | Standalone (Sparse) | 1455.357142857143 | 1 | 16 | 40708.0 | 24 | 173712 |
| 2500 | JuMP | 891.304347826087 | 1 | 16 | 465333.0 | 1 | 32 |
| 2500 | NLLSModel | 1413.7142857142858 | 1 | 16 | 31417.0 | 1 | 64 |
| 2500 | Standalone (Sparse) | 4698.0 | 1 | 16 | 99542.0 | 25 | 466032 |
| 5000 | JuMP | 1697.9166666666667 | 1 | 16 | 942917.0 | 1 | 32 |
| 5000 | NLLSModel | 1991.7 | 1 | 16 | 74125.0 | 1 | 64 |
| 5000 | Standalone (Sparse) | 9611.333333333334 | 1 | 16 | 199541.0 | 25 | 890480 |
| 10000 | JuMP | 3368.1666666666665 | 1 | 16 | 1.927709e6 | 1 | 32 |
| 10000 | NLLSModel | 3012.0 | 1 | 16 | 110917.0 | 1 | 64 |
| 10000 | Standalone (Sparse) | 18917.0 | 1 | 16 | 413584.0 | 25 | 1731184 |
| 20000 | JuMP | 6437.5 | 1 | 16 | 3.936375e6 | 1 | 32 |
| 20000 | NLLSModel | 5072.75 | 1 | 16 | 250042.0 | 1 | 64 |
| 20000 | Standalone (Sparse) | 35167.0 | 1 | 16 | 829792.0 | 25 | 3428976 |
| 35000 | JuMP | 11167.0 | 1 | 16 | 7.123958e6 | 1 | 32 |
| 35000 | NLLSModel | 8902.666666666666 | 1 | 16 | 389125.0 | 1 | 64 |
| 35000 | Standalone (Sparse) | 60541.0 | 1 | 16 | 1.41925e6 | 25 | 5964400 |
| 50000 | JuMP | 16000.0 | 1 | 16 | 1.0200375e7 | 1 | 32 |
| 50000 | NLLSModel | 12041.0 | 1 | 16 | 739250.0 | 1 | 64 |
| 50000 | Standalone (Sparse) | 86833.0 | 1 | 16 | 2.037709e6 | 25 | 8487536 |
| 75000 | JuMP | 23958.0 | 1 | 16 | 1.5299792e7 | 1 | 32 |
| 75000 | NLLSModel | 17375.0 | 1 | 16 | 919250.0 | 1 | 64 |
| 75000 | Standalone (Sparse) | 129458.0 | 1 | 16 | 3.176e6 | 25 | 12649072 |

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
| 100 | CaNNOLeS | 97500.0 | 220 | 171744 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 100 | Ipopt | 1.376604e6 | 524 | 122896 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 100 | JSOSolvers | 310250.0 | 686 | 212064 | 7 | 9.2500e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 100 | LeastSquaresOptim | 132937.0 | 75 | 22064 | 5 | 5.0660e-28 | true | ok | NaN | NaN | converged |
| 100 | MadNLP | 554083.5 | 713 | 141952 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 100 | NonlinearSolve | 504917.0 | 1086 | 771472 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 100 | Optim | 207104.5 | 553 | 372912 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 100 | SecondOrderOptimization | 121042.0 | 355 | 247376 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 250 | CaNNOLeS | 228500.0 | 239 | 410656 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 250 | Ipopt | 2.484313e6 | 557 | 260400 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 250 | JSOSolvers | 597667.0 | 792 | 489136 | 7 | 1.0154e-16 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 250 | LeastSquaresOptim | 298895.5 | 78 | 40992 | 5 | 5.7069e-28 | true | ok | NaN | NaN | converged |
| 250 | MadNLP | 912958.0 | 729 | 278816 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 250 | NonlinearSolve | 900374.5 | 1116 | 1762544 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 250 | Optim | 385583.5 | 576 | 853216 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 250 | SecondOrderOptimization | 297437.5 | 370 | 567280 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 500 | CaNNOLeS | 475145.5 | 251 | 798176 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 500 | Ipopt | 4.301396e6 | 563 | 505136 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 500 | JSOSolvers | 1.05725e6 | 805 | 946400 | 7 | 9.5090e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 500 | LeastSquaresOptim | 578396.0 | 88 | 74400 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 500 | MadNLP | 1.5153955e6 | 774 | 517808 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 500 | NonlinearSolve | 1.490688e6 | 1157 | 3472336 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 500 | Optim | 607687.5 | 602 | 1691584 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 500 | SecondOrderOptimization | 419437.0 | 409 | 1126288 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 1000 | CaNNOLeS | 896229.0 | 253 | 1588736 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 1000 | Ipopt | 7.889396e6 | 565 | 998512 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 1000 | JSOSolvers | 1.895333e6 | 807 | 1859840 | 7 | 8.5552e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 1000 | LeastSquaresOptim | 1.2134165e6 | 88 | 140256 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 1000 | MadNLP | 2.7034795e6 | 802 | 994352 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1000 | NonlinearSolve | 2.6494585e6 | 1226 | 6925904 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 1000 | Optim | 1.094333e6 | 622 | 3366336 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 1000 | SecondOrderOptimization | 798167.0 | 426 | 2239792 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 2500 | CaNNOLeS | 2.148021e6 | 253 | 4234752 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 2500 | Ipopt | 1.86586665e7 | 567 | 2741200 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 2500 | JSOSolvers | 4.091542e6 | 807 | 5468416 | 7 | 7.4926e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 2500 | LeastSquaresOptim | 3.0913125e6 | 88 | 362480 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 2500 | MadNLP | 6.2883955e6 | 802 | 2562944 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2500 | NonlinearSolve | 6.2625415e6 | 1549 | 18140608 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 2500 | Optim | 2.608021e6 | 628 | 8909056 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 2500 | SecondOrderOptimization | 1.837354e6 | 564 | 6161680 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 5000 | CaNNOLeS | 4.2695e6 | 253 | 8166912 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 5000 | Ipopt | 3.97348335e7 | 569 | 4938768 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 5000 | JSOSolvers | 8.908417e6 | 807 | 9257216 | 7 | 6.9279e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 5000 | LeastSquaresOptim | 5.956146e6 | 88 | 749024 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 5000 | MadNLP | 1.23455835e7 | 802 | 5262896 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 5000 | NonlinearSolve | 1.2419542e7 | 1242 | 37589648 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 5000 | Optim | 5.189958e6 | 628 | 18005248 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 5000 | SecondOrderOptimization | 3.602062e6 | 564 | 12416576 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 10000 | CaNNOLeS | 9.8759165e6 | 253 | 15785472 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 10000 | Ipopt | 1.754495334e9 | 583 | 9628208 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 10000 | JSOSolvers | 2.75928291e8 | 807 | 18301184 | 7 | 6.5636e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 10000 | LeastSquaresOptim | 1.1883917e7 | 88 | 1325904 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 10000 | MadNLP | 2.4545791e7 | 802 | 9868896 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 10000 | NonlinearSolve | 2.7179292e7 | 1335 | 69036128 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 10000 | Optim | 1.08093745e7 | 628 | 33502464 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 10000 | SecondOrderOptimization | 6.8556875e6 | 564 | 23042288 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 20000 | CaNNOLeS | 2.63180005e7 | 253 | 33005056 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 20000 | Ipopt | 2.007827791e9 | 585 | 19236432 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 20000 | JSOSolvers | 3.22571e8 | 807 | 36569344 | 7 | 6.3519e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 20000 | LeastSquaresOptim | 2.49816455e7 | 93 | 2642784 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 20000 | MadNLP | 5.47770835e7 | 811 | 19071408 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 20000 | NonlinearSolve | 5.3506542e7 | 1291 | 137905568 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 20000 | Optim | 2.3109209e7 | 628 | 66790656 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 20000 | SecondOrderOptimization | 1.8190896e7 | 580 | 46046896 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 35000 | CaNNOLeS | 4.1027583e7 | 253 | 61906432 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 35000 | Ipopt | 2.163347375e9 | 587 | 34082416 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 35000 | JSOSolvers | 3.76935375e8 | 807 | 64061696 | 7 | 6.2538e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 35000 | LeastSquaresOptim | 4.9251167e7 | 93 | 4703584 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 35000 | MadNLP | 9.1420041e7 | 811 | 33856432 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 35000 | NonlinearSolve | 9.3414375e7 | 1317 | 242616128 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 35000 | Optim | 3.7680167e7 | 628 | 117114112 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 35000 | SecondOrderOptimization | 3.3046312e7 | 572 | 80734256 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 50000 | CaNNOLeS | 6.8610542e7 | 253 | 80420352 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 50000 | Ipopt | 2.344584042e9 | 587 | 48627312 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 50000 | JSOSolvers | 5.78610042e8 | 858 | 98469376 | 8 | 5.2000e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 50000 | LeastSquaresOptim | 6.9470625e7 | 93 | 6548832 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 50000 | MadNLP | 1.311835415e8 | 816 | 47539200 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 50000 | NonlinearSolve | 1.33387042e8 | 1309 | 344622784 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 50000 | Optim | 5.481525e7 | 648 | 165250624 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 50000 | SecondOrderOptimization | 3.80490625e7 | 565 | 113782720 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 75000 | CaNNOLeS | 9.8687896e7 | 253 | 128966144 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 75000 | Ipopt | 2.508058125e9 | 589 | 71110288 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 75000 | JSOSolvers | 5.971225625e8 | 613 | 154599024 | 9 | 6.8484e-20 | true | ok | NaN | NaN | first\_order |
| 75000 | LeastSquaresOptim | 1.06114396e8 | 92 | 9758176 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 75000 | MadNLP | 1.96825e8 | 815 | 70635504 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 75000 | NonlinearSolve | 1.98832333e8 | 1352 | 508774768 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 75000 | Optim | 8.31532085e7 | 652 | 246220416 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 75000 | SecondOrderOptimization | 9.2932166e7 | 581 | 169508032 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |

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
