# Benchmark Results: Sparse Multi-dimensional Rosenbrock

- **Category**: large_sparse
- **Scaling Metric**: Variables n
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-15T08:16:49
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
| 100 | JuMP | 14541.0 | 1 | 16 | 34000.0 | 1 | 32 |
| 100 | NLLSModel | 193.55454545454546 | 1 | 16 | 3000.0 | 1 | 64 |
| 100 | Standalone (Sparse) | 210.16483516483515 | 1 | 16 | 4833.4 | 22 | 18544 |
| 250 | JuMP | 36000.0 | 1 | 16 | 82459.0 | 1 | 32 |
| 250 | NLLSModel | 431.9591836734694 | 1 | 16 | 7166.666666666667 | 1 | 64 |
| 250 | Standalone (Sparse) | 411.4583333333333 | 1 | 16 | 10916.0 | 23 | 43840 |
| 500 | JuMP | 70584.0 | 1 | 16 | 163875.0 | 1 | 32 |
| 500 | NLLSModel | 830.0 | 1 | 16 | 14459.0 | 1 | 64 |
| 500 | Standalone (Sparse) | 778.8461538461538 | 1 | 16 | 20916.0 | 24 | 87152 |
| 1000 | JuMP | 142458.0 | 1 | 16 | 326709.0 | 1 | 32 |
| 1000 | NLLSModel | 1612.1538461538462 | 1 | 16 | 30500.0 | 1 | 64 |
| 1000 | Standalone (Sparse) | 1488.0714285714287 | 1 | 16 | 40791.0 | 24 | 173712 |
| 2500 | JuMP | 356500.0 | 1 | 16 | 820708.0 | 1 | 32 |
| 2500 | NLLSModel | 3986.1666666666665 | 1 | 16 | 72333.0 | 1 | 64 |
| 2500 | Standalone (Sparse) | 4641.6 | 1 | 16 | 107208.0 | 25 | 466032 |
| 5000 | JuMP | 721333.0 | 1 | 16 | 1.659583e6 | 1 | 32 |
| 5000 | NLLSModel | 8319.333333333334 | 1 | 16 | 147500.0 | 1 | 64 |
| 5000 | Standalone (Sparse) | 9083.333333333334 | 1 | 16 | 207958.0 | 25 | 890480 |
| 10000 | JuMP | 1.447917e6 | 1 | 16 | 3.463417e6 | 1 | 32 |
| 10000 | NLLSModel | 16459.0 | 1 | 16 | 290459.0 | 1 | 64 |
| 10000 | Standalone (Sparse) | 17833.0 | 1 | 16 | 441000.0 | 25 | 1731184 |
| 20000 | JuMP | 4.034083e6 | 1 | 16 | 8.063708e6 | 1 | 32 |
| 20000 | NLLSModel | 32709.0 | 1 | 16 | 584875.0 | 1 | 64 |
| 20000 | Standalone (Sparse) | 35208.0 | 1 | 16 | 799625.0 | 25 | 3428976 |
| 35000 | JuMP | 4.9685e6 | 1 | 16 | 1.2193958e7 | 1 | 32 |
| 35000 | NLLSModel | 56958.0 | 1 | 16 | 1.021375e6 | 1 | 64 |
| 35000 | Standalone (Sparse) | 60792.0 | 1 | 16 | 1.456833e6 | 25 | 5964400 |
| 50000 | JuMP | 7.090042e6 | 1 | 16 | 1.729475e7 | 1 | 32 |
| 50000 | NLLSModel | 82042.0 | 1 | 16 | 1.46925e6 | 1 | 64 |
| 50000 | Standalone (Sparse) | 86791.0 | 1 | 16 | 2.076208e6 | 25 | 8487536 |
| 75000 | JuMP | 1.0740792e7 | 1 | 16 | 2.6153292e7 | 1 | 32 |
| 75000 | NLLSModel | 122375.0 | 1 | 16 | 2.211709e6 | 1 | 64 |
| 75000 | Standalone (Sparse) | 131708.0 | 1 | 16 | 3.116584e6 | 25 | 12649072 |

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
| 100 | CaNNOLeS | 97041.0 | 220 | 171744 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 100 | Ipopt | 1.418792e6 | 524 | 122896 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 100 | JSOSolvers | 410708.0 | 686 | 212064 | 7 | 9.2500e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 100 | LeastSquaresOptim | 134042.0 | 75 | 22064 | 5 | 5.0660e-28 | true | ok | NaN | NaN | converged |
| 100 | MadNLP | 582937.5 | 713 | 141952 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 100 | NonlinearSolve | 502625.0 | 1086 | 771472 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 100 | Optim | 214709.0 | 553 | 372912 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 100 | SecondOrderOptimization | 122791.0 | 355 | 247376 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 250 | CaNNOLeS | 224833.5 | 239 | 410656 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 250 | Ipopt | 2.581375e6 | 557 | 260400 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 250 | JSOSolvers | 588083.0 | 792 | 489136 | 7 | 1.0154e-16 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 250 | LeastSquaresOptim | 300208.5 | 78 | 40992 | 5 | 5.7069e-28 | true | ok | NaN | NaN | converged |
| 250 | MadNLP | 944583.5 | 729 | 278816 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 250 | NonlinearSolve | 942625.0 | 1116 | 1762544 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 250 | Optim | 380458.5 | 576 | 853216 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 250 | SecondOrderOptimization | 295374.5 | 370 | 567280 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 500 | CaNNOLeS | 487062.0 | 251 | 798176 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 500 | Ipopt | 4.400854e6 | 563 | 505136 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 500 | JSOSolvers | 1.1355e6 | 805 | 946400 | 7 | 9.5090e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 500 | LeastSquaresOptim | 581916.5 | 88 | 74400 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 500 | MadNLP | 1.544604e6 | 774 | 517808 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 500 | NonlinearSolve | 1.574563e6 | 1157 | 3472336 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 500 | Optim | 662500.0 | 5504 | 1770016 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 500 | SecondOrderOptimization | 438167.0 | 409 | 1126288 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 1000 | CaNNOLeS | 901125.0 | 253 | 1588736 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 1000 | Ipopt | 8.0316665e6 | 565 | 998512 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 1000 | JSOSolvers | 1.972625e6 | 807 | 1859840 | 7 | 8.5552e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 1000 | LeastSquaresOptim | 1.1984375e6 | 88 | 140256 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 1000 | MadNLP | 2.767916e6 | 802 | 994352 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1000 | NonlinearSolve | 2.7392705e6 | 1226 | 6925904 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 1000 | Optim | 1.174354e6 | 622 | 3366336 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 1000 | SecondOrderOptimization | 804667.0 | 426 | 2239792 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 2500 | CaNNOLeS | 2.3245625e6 | 253 | 4234752 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 2500 | Ipopt | 1.91713955e7 | 567 | 2741200 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 2500 | JSOSolvers | 8.165875e6 | 807 | 5468416 | 7 | 7.4926e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 2500 | LeastSquaresOptim | 3.132104e6 | 88 | 362480 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 2500 | MadNLP | 6.3996255e6 | 802 | 2562944 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2500 | NonlinearSolve | 6.3100625e6 | 1236 | 18135600 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 2500 | Optim | 2.6204585e6 | 628 | 8909056 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 2500 | SecondOrderOptimization | 1.9416875e6 | 432 | 5943776 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 5000 | CaNNOLeS | 4.387354e6 | 253 | 8166912 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 5000 | Ipopt | 4.0892875e7 | 569 | 4938768 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 5000 | JSOSolvers | 9.591375e6 | 807 | 9257216 | 7 | 6.9279e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 5000 | LeastSquaresOptim | 5.6719165e6 | 88 | 749024 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 5000 | MadNLP | 1.2535979e7 | 802 | 5262896 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 5000 | NonlinearSolve | 1.27395625e7 | 1374 | 37591760 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 5000 | Optim | 5.2179165e6 | 628 | 18005248 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 5000 | SecondOrderOptimization | 3.8865625e6 | 432 | 12014352 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 10000 | CaNNOLeS | 9.26525e6 | 253 | 15785472 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 10000 | Ipopt | 7.5586167e7 | 583 | 9628208 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 10000 | JSOSolvers | 1.758825e7 | 807 | 18301184 | 7 | 6.5636e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 10000 | LeastSquaresOptim | 1.1253562e7 | 88 | 1325904 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 10000 | MadNLP | 2.5199083e7 | 802 | 9868896 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 10000 | NonlinearSolve | 2.5791833e7 | 1313 | 69035776 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 10000 | Optim | 1.03641875e7 | 628 | 33502464 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 10000 | SecondOrderOptimization | 7.740708e6 | 458 | 22296416 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 20000 | CaNNOLeS | 2.5139792e7 | 253 | 32726528 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 20000 | Ipopt | 1.59587041e8 | 585 | 19236432 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 20000 | JSOSolvers | 8.6646375e7 | 807 | 36569344 | 7 | 6.3519e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 20000 | LeastSquaresOptim | 2.29670415e7 | 93 | 2642784 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 20000 | MadNLP | 5.60905e7 | 811 | 19071408 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 20000 | NonlinearSolve | 5.16123125e7 | 1287 | 137905504 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 20000 | Optim | 2.1886125e7 | 628 | 66790656 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 20000 | SecondOrderOptimization | 1.6661416e7 | 446 | 44563296 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 35000 | CaNNOLeS | 4.3766916e7 | 253 | 61906432 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 35000 | Ipopt | 2.79476354e8 | 587 | 34082416 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 35000 | JSOSolvers | 1.76117416e8 | 807 | 64061696 | 7 | 6.2538e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 35000 | LeastSquaresOptim | 4.0297417e7 | 93 | 4703584 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 35000 | MadNLP | 8.7072584e7 | 811 | 33856432 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 35000 | NonlinearSolve | 8.8287854e7 | 1260 | 242615216 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 35000 | Optim | 3.6883125e7 | 640 | 117114304 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 35000 | SecondOrderOptimization | 2.8299791e7 | 440 | 78120192 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 50000 | CaNNOLeS | 6.1908271e7 | 253 | 81649152 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 50000 | Ipopt | 4.02622625e8 | 587 | 48627312 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 50000 | JSOSolvers | 2.78480833e8 | 858 | 98469376 | 8 | 5.2000e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 50000 | LeastSquaresOptim | 5.7594459e7 | 93 | 6548832 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 50000 | MadNLP | 1.25116271e8 | 811 | 47539120 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 50000 | NonlinearSolve | 1.26787959e8 | 1260 | 340640688 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 50000 | Optim | 5.3336667e7 | 648 | 165234240 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 50000 | SecondOrderOptimization | 4.1038646e7 | 433 | 110136464 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 75000 | CaNNOLeS | 8.36405e7 | 253 | 129228288 | 4 | 3.3466e-17 | true | ok | NaN | NaN | first\_order |
| 75000 | Ipopt | 5.878791875e8 | 589 | 71110288 | 5 | 4.6839e-29 | true | ok | NaN | NaN | first\_order |
| 75000 | JSOSolvers | 2.889189375e8 | 613 | 154599024 | 9 | 6.8484e-20 | true | ok | NaN | NaN | first\_order |
| 75000 | LeastSquaresOptim | 8.6098e7 | 92 | 9758176 | 5 | 5.7562e-28 | true | ok | NaN | NaN | converged |
| 75000 | MadNLP | 1.864763125e8 | 818 | 70635552 | 5 | 3.4060e-26 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 75000 | NonlinearSolve | 1.89789729e8 | 1324 | 508774320 | 13 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 75000 | Optim | 7.8937667e7 | 648 | 246220352 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 75000 | SecondOrderOptimization | 6.1482375e7 | 442 | 164043040 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |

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
