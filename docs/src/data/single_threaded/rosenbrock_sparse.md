# Benchmark Results: Sparse Multi-dimensional Rosenbrock

- **Category**: large_sparse
- **Scaling Metric**: Variables n
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T19:21:47
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=1, Julia threads=1, BLAS threads=1
- **Git Commit**: b267f1d-dirty
- **Dependency Commits**: BlockLinearSystems v0.3.9, DampedLinearSolve v0.2.1, NLLSModel v0.3.1, OptimizationVariableInterface v0.3.0, SecondOrderOptimization v0.3.1

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 100 | JuMP | 126.40268456375838 | 1 | 16 | 19291.0 | 1 | 32 |
| 100 | NLLSModel | 177.36283185840708 | 1 | 16 | 2988.0 | 1 | 64 |
| 100 | Standalone (Sparse) | 193.64761904761906 | 1 | 16 | 4766.6 | 22 | 18544 |
| 250 | JuMP | 190.47619047619048 | 1 | 16 | 48584.0 | 1 | 32 |
| 250 | NLLSModel | 414.0625 | 1 | 16 | 7166.666666666667 | 1 | 64 |
| 250 | Standalone (Sparse) | 388.34 | 1 | 16 | 11250.0 | 23 | 43840 |
| 500 | JuMP | 271.9594594594595 | 1 | 16 | 93584.0 | 1 | 32 |
| 500 | NLLSModel | 831.7307692307693 | 1 | 16 | 14417.0 | 1 | 64 |
| 500 | Standalone (Sparse) | 803.32 | 1 | 16 | 21042.0 | 24 | 87152 |
| 1000 | JuMP | 428.1914893617021 | 1 | 16 | 187750.0 | 1 | 32 |
| 1000 | NLLSModel | 1599.3846153846155 | 1 | 16 | 29333.0 | 1 | 64 |
| 1000 | Standalone (Sparse) | 1452.357142857143 | 1 | 16 | 40833.0 | 24 | 173712 |
| 2500 | JuMP | 893.1304347826087 | 1 | 16 | 468958.0 | 1 | 32 |
| 2500 | NLLSModel | 3944.5 | 1 | 16 | 72583.0 | 1 | 64 |
| 2500 | Standalone (Sparse) | 4616.6 | 1 | 16 | 99959.0 | 25 | 466032 |
| 5000 | JuMP | 1697.9166666666667 | 1 | 16 | 945708.0 | 1 | 32 |
| 5000 | NLLSModel | 8236.333333333334 | 1 | 16 | 145167.0 | 1 | 64 |
| 5000 | Standalone (Sparse) | 9111.333333333334 | 1 | 16 | 208833.0 | 25 | 890480 |
| 10000 | JuMP | 3368.0 | 1 | 16 | 1.921541e6 | 1 | 32 |
| 10000 | NLLSModel | 16917.0 | 1 | 16 | 295708.0 | 1 | 64 |
| 10000 | Standalone (Sparse) | 17792.0 | 1 | 16 | 465292.0 | 25 | 1731184 |
| 20000 | JuMP | 6448.0 | 1 | 16 | 3.920792e6 | 1 | 32 |
| 20000 | NLLSModel | 32667.0 | 1 | 16 | 585875.0 | 1 | 64 |
| 20000 | Standalone (Sparse) | 35042.0 | 1 | 16 | 793958.0 | 25 | 3428976 |
| 35000 | JuMP | 11125.0 | 1 | 16 | 7.06325e6 | 1 | 32 |
| 35000 | NLLSModel | 56875.0 | 1 | 16 | 1.022958e6 | 1 | 64 |
| 35000 | Standalone (Sparse) | 60709.0 | 1 | 16 | 1.462958e6 | 25 | 5964400 |
| 50000 | JuMP | 16041.0 | 1 | 16 | 1.0189917e7 | 1 | 32 |
| 50000 | NLLSModel | 82000.0 | 1 | 16 | 1.466541e6 | 1 | 64 |
| 50000 | Standalone (Sparse) | 86666.0 | 1 | 16 | 2.030458e6 | 25 | 8487536 |
| 75000 | JuMP | 23708.0 | 1 | 16 | 1.5256583e7 | 1 | 32 |
| 75000 | NLLSModel | 122416.0 | 1 | 16 | 2.213125e6 | 1 | 64 |
| 75000 | Standalone (Sparse) | 129334.0 | 1 | 16 | 3.043417e6 | 25 | 12649072 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommendations are pinned: computed before this run (`data/pinned_recommendations.toml`), not asked again. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 100 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000203417 |
| 250 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000325584 |
| 500 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000402792 |
| 1000 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000717 |
| 2500 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.001788666 |
| 5000 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.003393167 |
| 10000 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.048945833 |
| 20000 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.011451 |
| 35000 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.020109625 |
| 50000 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.098848125 |
| 75000 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.043384 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 100 | CaNNOLeS | 97854.0 | 220 | 171744 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 100 | Ipopt | 1.364229e6 | 524 | 122896 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 100 | JSOSolvers | 312334.0 | 686 | 212064 | 7 | 9.2500e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 100 | LeastSquaresOptim | 133395.5 | 75 | 22064 | 5 | 5.0660e-28 | true | ok | NaN | NaN | converged |
| 100 | MadNLP | 547458.5 | 713 | 141952 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 100 | NonlinearSolve | 511041.0 | 1086 | 771472 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 100 | Optim | 206208.0 | 553 | 372912 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 100 | SecondOrderOptimization | 118791.5 | 355 | 247376 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 250 | CaNNOLeS | 224062.5 | 239 | 410656 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 250 | Ipopt | 2.5019585e6 | 557 | 260400 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 250 | JSOSolvers | 604958.0 | 792 | 489136 | 7 | 1.0154e-16 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 250 | LeastSquaresOptim | 297020.5 | 78 | 40992 | 5 | 5.7069e-28 | true | ok | NaN | NaN | converged |
| 250 | MadNLP | 899187.5 | 729 | 278816 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 250 | NonlinearSolve | 916396.0 | 1116 | 1762544 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 250 | Optim | 379666.5 | 576 | 853216 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 250 | SecondOrderOptimization | 292791.5 | 370 | 567280 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 500 | CaNNOLeS | 450771.0 | 251 | 798176 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 500 | Ipopt | 4.3318955e6 | 563 | 505136 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 500 | JSOSolvers | 1.0725e6 | 805 | 946400 | 7 | 9.5090e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 500 | LeastSquaresOptim | 579292.0 | 88 | 74400 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 500 | MadNLP | 1.528854e6 | 774 | 517808 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 500 | NonlinearSolve | 1.6109375e6 | 1157 | 3472336 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 500 | Optim | 681270.5 | 602 | 1691584 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 500 | SecondOrderOptimization | 456459.0 | 409 | 1126288 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 1000 | CaNNOLeS | 927271.0 | 253 | 1588736 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 1000 | Ipopt | 7.881646e6 | 565 | 998512 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 1000 | JSOSolvers | 1.881458e6 | 807 | 1859840 | 7 | 8.5552e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 1000 | LeastSquaresOptim | 1.1782085e6 | 88 | 140256 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 1000 | MadNLP | 2.7076045e6 | 802 | 994352 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1000 | NonlinearSolve | 2.888313e6 | 1226 | 6925904 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 1000 | Optim | 1.1283965e6 | 622 | 3366336 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 1000 | SecondOrderOptimization | 809166.5 | 426 | 2239792 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 2500 | CaNNOLeS | 2.2754375e6 | 253 | 4234752 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 2500 | Ipopt | 1.87711665e7 | 567 | 2741200 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 2500 | JSOSolvers | 4.259542e6 | 807 | 5468416 | 7 | 7.4926e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 2500 | LeastSquaresOptim | 3.0829165e6 | 88 | 362480 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 2500 | MadNLP | 6.323563e6 | 802 | 2562944 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2500 | NonlinearSolve | 6.6146875e6 | 1236 | 18135600 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 2500 | Optim | 2.6641875e6 | 628 | 8909056 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 2500 | SecondOrderOptimization | 1.9610625e6 | 432 | 5943776 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 5000 | CaNNOLeS | 4.331729e6 | 253 | 8166912 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 5000 | Ipopt | 3.6651292e7 | 569 | 4938768 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 5000 | JSOSolvers | 7.963417e6 | 807 | 9257216 | 7 | 6.9279e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 5000 | LeastSquaresOptim | 5.602271e6 | 88 | 749024 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 5000 | MadNLP | 1.2385458e7 | 802 | 5262896 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 5000 | NonlinearSolve | 1.27519795e7 | 1382 | 37591888 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 5000 | Optim | 5.290542e6 | 704 | 18006464 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 5000 | SecondOrderOptimization | 3.8940415e6 | 432 | 12014352 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 10000 | CaNNOLeS | 9.1595835e6 | 253 | 15785472 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 10000 | Ipopt | 7.42782705e7 | 583 | 9628208 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 10000 | JSOSolvers | 1.6849375e7 | 807 | 18301184 | 7 | 6.5636e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 10000 | LeastSquaresOptim | 1.11974165e7 | 88 | 1325904 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 10000 | MadNLP | 2.4566667e7 | 802 | 9868896 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 10000 | NonlinearSolve | 2.62001875e7 | 1248 | 69034736 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 10000 | Optim | 1.044125e7 | 628 | 33502464 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 10000 | SecondOrderOptimization | 7.7305415e6 | 460 | 22296448 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 20000 | CaNNOLeS | 2.34270415e7 | 253 | 33005056 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 20000 | Ipopt | 1.57262083e8 | 585 | 19236432 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 20000 | JSOSolvers | 8.1327958e7 | 807 | 36569344 | 7 | 6.3519e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 20000 | LeastSquaresOptim | 2.28106255e7 | 93 | 2642784 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 20000 | MadNLP | 5.3832604e7 | 830 | 19071712 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 20000 | NonlinearSolve | 5.17267705e7 | 1291 | 137905568 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 20000 | Optim | 2.19556875e7 | 652 | 66791040 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 20000 | SecondOrderOptimization | 1.66145e7 | 433 | 44563088 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 35000 | CaNNOLeS | 5.6732209e7 | 253 | 61906432 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 35000 | Ipopt | 2.990339375e8 | 587 | 34082416 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 35000 | JSOSolvers | 3.33547458e8 | 807 | 64061696 | 7 | 6.2538e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 35000 | LeastSquaresOptim | 4.01326045e7 | 93 | 4703584 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 35000 | MadNLP | 8.6160708e7 | 823 | 33856624 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 35000 | NonlinearSolve | 8.80520005e7 | 1324 | 242616240 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 35000 | Optim | 3.69098335e7 | 656 | 117114560 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 35000 | SecondOrderOptimization | 2.8380959e7 | 440 | 78120192 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 50000 | CaNNOLeS | 6.7562708e7 | 253 | 81567232 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 50000 | Ipopt | 4.06351792e8 | 587 | 48627312 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 50000 | JSOSolvers | 3.61247875e8 | 858 | 98469376 | 8 | 5.2000e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 50000 | LeastSquaresOptim | 5.7446979e7 | 93 | 6548832 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 50000 | MadNLP | 1.234471255e8 | 811 | 47539120 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 50000 | NonlinearSolve | 1.27600167e8 | 1284 | 340641072 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 50000 | Optim | 5.2396625e7 | 648 | 165234240 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 50000 | SecondOrderOptimization | 4.0183917e7 | 440 | 110136576 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 75000 | CaNNOLeS | 1.002314785e8 | 253 | 129228288 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 75000 | Ipopt | 6.257115625e8 | 589 | 71110288 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 75000 | JSOSolvers | 7.314002295e8 | 613 | 154599024 | 9 | 6.8484e-20 | true | ok | NaN | NaN | first\_order |
| 75000 | LeastSquaresOptim | 8.58039375e7 | 92 | 9758176 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 75000 | MadNLP | 1.843121665e8 | 827 | 70635696 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 75000 | NonlinearSolve | 1.888759165e8 | 1316 | 508774192 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 75000 | Optim | 7.9145667e7 | 648 | 246220352 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 75000 | SecondOrderOptimization | 5.9652834e7 | 437 | 164042960 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |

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
