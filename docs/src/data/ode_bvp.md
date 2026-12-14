# Benchmark Results: 1D ODE Boundary Value Problem

- **Category**: large_sparse
- **Scaling Metric**: Grid Points N
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T19:19:29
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
| 32 | JuMP | 98.43624161073825 | 1 | 16 | 6542.0 | 1 | 32 |
| 32 | NLLSModel (Sparse) | 268.75 | 1 | 16 | 1404.7142857142858 | 1 | 32 |
| 32 | Standalone (Sparse) | 240.57142857142858 | 1 | 16 | 2851.1428571428573 | 20 | 7856 |
| 64 | JuMP | 110.55681818181819 | 1 | 16 | 12792.0 | 1 | 32 |
| 64 | NLLSModel (Sparse) | 396.63461538461536 | 1 | 16 | 2928.5714285714284 | 1 | 64 |
| 64 | Standalone (Sparse) | 405.4423076923077 | 1 | 16 | 4550.0 | 20 | 17200 |
| 128 | JuMP | 136.65734265734267 | 1 | 16 | 25583.0 | 1 | 32 |
| 128 | NLLSModel (Sparse) | 684.7333333333333 | 1 | 16 | 5687.5 | 1 | 64 |
| 128 | Standalone (Sparse) | 681.9333333333333 | 1 | 16 | 9028.0 | 22 | 33584 |
| 256 | JuMP | 205.47058823529412 | 1 | 16 | 50833.0 | 1 | 32 |
| 256 | NLLSModel (Sparse) | 830.0 | 1 | 16 | 11500.0 | 1 | 64 |
| 256 | Standalone (Sparse) | 1278.6875 | 1 | 16 | 17708.0 | 24 | 67440 |
| 512 | JuMP | 275.23943661971833 | 1 | 16 | 109625.0 | 1 | 32 |
| 512 | NLLSModel (Sparse) | 1313.578947368421 | 1 | 16 | 22208.0 | 1 | 64 |
| 512 | Standalone (Sparse) | 2614.625 | 1 | 16 | 38125.0 | 24 | 134256 |
| 1024 | JuMP | 473.15555555555557 | 1 | 16 | 203375.0 | 1 | 32 |
| 1024 | NLLSModel (Sparse) | 1541.6666666666667 | 1 | 16 | 29875.0 | 1 | 64 |
| 1024 | Standalone (Sparse) | 5291.6 | 1 | 16 | 69916.0 | 24 | 267920 |
| 2048 | JuMP | 769.2307692307693 | 1 | 16 | 444542.0 | 1 | 32 |
| 2048 | NLLSModel (Sparse) | 2112.5 | 1 | 16 | 36333.0 | 1 | 64 |
| 2048 | Standalone (Sparse) | 10459.0 | 1 | 16 | 148542.0 | 25 | 502384 |
| 4096 | JuMP | 1400.0 | 1 | 16 | 821458.0 | 1 | 32 |
| 4096 | NLLSModel (Sparse) | 3416.6666666666665 | 1 | 16 | 79917.0 | 1 | 64 |
| 4096 | Standalone (Sparse) | 21833.0 | 1 | 16 | 283917.0 | 25 | 1020528 |
| 8192 | JuMP | 2805.6666666666665 | 1 | 16 | 1.674417e6 | 1 | 32 |
| 8192 | NLLSModel (Sparse) | 5833.5 | 1 | 16 | 144833.0 | 1 | 64 |
| 8192 | Standalone (Sparse) | 41666.0 | 1 | 16 | 573375.0 | 25 | 2007664 |
| 16384 | JuMP | 5302.0 | 1 | 16 | 3.4365e6 | 1 | 32 |
| 16384 | NLLSModel (Sparse) | 10917.0 | 1 | 16 | 244000.0 | 1 | 64 |
| 16384 | Standalone (Sparse) | 82833.0 | 1 | 16 | 1.096208e6 | 25 | 3981936 |
| 32768 | JuMP | 10458.0 | 1 | 16 | 7.078167e6 | 1 | 32 |
| 32768 | NLLSModel (Sparse) | 20709.0 | 1 | 16 | 826958.0 | 1 | 64 |
| 32768 | Standalone (Sparse) | 165167.0 | 1 | 16 | 2.20325e6 | 25 | 7897712 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommendations are pinned: computed before this run (`data/pinned_recommendations.toml`), not asked again. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 32 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 0.000127083 |
| 64 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.713372625 |
| 128 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.00021475 |
| 256 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.017497625 |
| 512 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000644458 |
| 1024 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 1.137463375 |
| 2048 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 1.17137875 |
| 4096 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.003522292 |
| 8192 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.02376775 |
| 16384 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.013010625 |
| 32768 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.026384917 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 32 | CaNNOLeS | 50375.0 | 186 | 47728 | 3 | 1.8561e-18 | true | ok | NaN | NaN | first\_order |
| 32 | Ipopt | 665292.0 | 402 | 33344 | 3 | 1.8561e-18 | true | ok | NaN | NaN | first\_order |
| 32 | JSOSolvers | 288958.5 | 1046 | 150128 | 4 | 7.5611e-23 | true | ok | NaN | NaN | first\_order |
| 32 | LeastSquaresOptim | 166458.5 | 123 | 20224 | 11 | 5.5649e-16 | true | ok | NaN | NaN | converged |
| 32 | MadNLP | 350750.0 | 538 | 67632 | 4 | 5.9597e-27 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32 | NonlinearSolve | 238937.5 | 956 | 288032 | 10 | 2.1607e-28 | true | ok | NaN | NaN | Success |
| 32 | Optim | 76833.5 | 351 | 103856 | 3 | 1.8561e-18 | true | ok | NaN | NaN | converged |
| 32 | SecondOrderOptimization | 26271.0 | 154 | 73136 | 3 | 1.8561e-18 | true | ok | NaN | NaN | grad\_tol |
| 64 | CaNNOLeS | 111354.5 | 203 | 88816 | 4 | 1.4260e-27 | true | ok | NaN | NaN | first\_order |
| 64 | Ipopt | 812833.5 | 403 | 51056 | 3 | 1.3511e-15 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers | 5.4992042e7 | 40617 | 2973680 | 6 | 1.1657e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 64 | LeastSquaresOptim | 969625.0 | 205 | 93376 | 17 | 3.7648e-16 | true | ok | NaN | NaN | converged |
| 64 | MadNLP | 411688.0 | 651 | 117728 | 4 | 2.0318e-21 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 64 | NonlinearSolve | 379083.0 | 1091 | 636064 | 12 | 4.4087e-28 | true | ok | NaN | NaN | Success |
| 64 | Optim | 132146.0 | 448 | 260528 | 4 | 4.4068e-28 | true | ok | NaN | NaN | converged |
| 64 | SecondOrderOptimization | 112917.0 | 329 | 193472 | 4 | 5.1323e-28 | true | ok | NaN | NaN | step\_size |
| 128 | CaNNOLeS | 211958.0 | 226 | 172192 | 4 | 2.5812e-27 | true | ok | NaN | NaN | first\_order |
| 128 | Ipopt | 1.112292e6 | 417 | 83888 | 3 | 1.0601e-14 | true | ok | NaN | NaN | first\_order |
| 128 | JSOSolvers | 1.0155458e7 | 8873 | 4319360 | 7 | 1.0503e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 128 | LeastSquaresOptim | 3.7865e6 | 215 | 105744 | 18 | 4.8255e-17 | true | ok | NaN | NaN | converged |
| 128 | MadNLP | 543458.5 | 667 | 194256 | 4 | 6.8707e-20 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 128 | NonlinearSolve | 683145.5 | 1256 | 1380256 | 11 | 2.0635e-26 | true | ok | NaN | NaN | Success |
| 128 | Optim | 226666.5 | 472 | 506576 | 4 | 1.1209e-27 | true | ok | NaN | NaN | converged |
| 128 | SecondOrderOptimization | 155437.5 | 344 | 375504 | 4 | 1.1674e-27 | true | ok | NaN | NaN | step\_size |
| 256 | CaNNOLeS | 426396.0 | 257 | 335424 | 4 | 4.0942e-27 | true | ok | NaN | NaN | first\_order |
| 256 | Ipopt | 1.6877085e6 | 453 | 152240 | 3 | 3.0200e-14 | true | ok | NaN | NaN | first\_order |
| 256 | JSOSolvers | 3.1960625e7 | 19769 | 12721472 | 7 | 4.2969e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 256 | LeastSquaresOptim | 1.0017021e7 | 204 | 280512 | 13 | 2.4570e-18 | true | ok | NaN | NaN | converged |
| 256 | MadNLP | 814479.0 | 712 | 344288 | 4 | 2.4314e-19 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 256 | NonlinearSolve | 1.3532295e6 | 1452 | 3066208 | 13 | 2.2340e-27 | true | ok | NaN | NaN | Success |
| 256 | Optim | 389416.5 | 500 | 1005008 | 4 | 1.4044e-27 | true | ok | NaN | NaN | converged |
| 256 | SecondOrderOptimization | 287395.5 | 384 | 744512 | 4 | 1.7842e-27 | true | ok | NaN | NaN | step\_size |
| 512 | CaNNOLeS | 834979.0 | 263 | 663200 | 4 | 1.0546e-26 | true | ok | NaN | NaN | first\_order |
| 512 | Ipopt | 2.8619165e6 | 453 | 280880 | 3 | 6.9397e-14 | true | ok | NaN | NaN | first\_order |
| 512 | JSOSolvers | 9.7099625e7 | 23063 | 28739904 | 7 | 8.5376e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 512 | LeastSquaresOptim | 2.7143e7 | 192 | 288112 | 12 | 3.0784e-23 | true | ok | NaN | NaN | converged |
| 512 | MadNLP | 1.2916245e6 | 739 | 651120 | 4 | 5.9222e-19 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 512 | NonlinearSolve | 2.4556455e6 | 1633 | 6391616 | 11 | 8.8346e-27 | true | ok | NaN | NaN | Success |
| 512 | Optim | 663646.0 | 516 | 1995728 | 4 | 4.0048e-27 | true | ok | NaN | NaN | converged |
| 512 | SecondOrderOptimization | 500687.5 | 397 | 1477408 | 4 | 4.1734e-27 | true | ok | NaN | NaN | step\_size |
| 1024 | CaNNOLeS | 1.681625e6 | 263 | 1384096 | 4 | 1.9574e-26 | true | ok | NaN | NaN | first\_order |
| 1024 | Ipopt | 5.359938e6 | 457 | 550288 | 3 | 1.4779e-13 | true | ok | NaN | NaN | first\_order |
| 1024 | JSOSolvers | 1.52806625e8 | 24907 | 63246128 | 8 | 3.8156e-18 | true | ok | NaN | NaN | first\_order |
| 1024 | LeastSquaresOptim | 5.5845958e7 | 192 | 342128 | 12 | 4.3746e-22 | true | ok | NaN | NaN | converged |
| 1024 | MadNLP | 2.260708e6 | 739 | 1260976 | 4 | 1.2904e-18 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1024 | NonlinearSolve | 5.1729585e6 | 1764 | 15136704 | 14 | 3.5481e-27 | true | ok | NaN | NaN | Success |
| 1024 | Optim | 1.243812e6 | 516 | 4206192 | 4 | 4.5903e-27 | true | ok | NaN | NaN | converged |
| 1024 | SecondOrderOptimization | 918416.0 | 527 | 3270208 | 4 | 4.4216e-27 | true | ok | NaN | NaN | step\_size |
| 2048 | CaNNOLeS | 4.1227085e6 | 263 | 2645664 | 4 | 3.6639e-26 | true | ok | NaN | NaN | first\_order |
| 2048 | Ipopt | 1.13376875e7 | 459 | 1093296 | 3 | 3.0458e-13 | true | ok | NaN | NaN | first\_order |
| 2048 | JSOSolvers | 3.056958965e8 | 25115 | 126992688 | 8 | 4.3022e-18 | true | ok | NaN | NaN | first\_order |
| 2048 | LeastSquaresOptim | 1.25565958e8 | 204 | 469792 | 13 | 2.2806e-24 | true | ok | NaN | NaN | converged |
| 2048 | MadNLP | 4.2130625e6 | 739 | 2488880 | 4 | 2.6868e-18 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2048 | NonlinearSolve | 1.01179165e7 | 1734 | 26875808 | 11 | 9.6954e-27 | true | ok | NaN | NaN | Success |
| 2048 | Optim | 2.4592085e6 | 521 | 7774672 | 4 | 4.3074e-27 | true | ok | NaN | NaN | converged |
| 2048 | SecondOrderOptimization | 1.704646e6 | 539 | 6048336 | 4 | 5.0931e-27 | true | ok | NaN | NaN | step\_size |
| 4096 | CaNNOLeS | 1.0339208e7 | 263 | 5168800 | 4 | 7.0768e-26 | true | ok | NaN | NaN | first\_order |
| 4096 | Ipopt | 2.48720625e7 | 461 | 2187664 | 3 | 6.1816e-13 | true | ok | NaN | NaN | first\_order |
| 4096 | JSOSolvers | 8.19108916e8 | 25702 | 256665248 | 8 | 5.0157e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 4096 | LeastSquaresOptim | 2.33440542e8 | 204 | 686112 | 13 | 2.4824e-22 | true | ok | NaN | NaN | converged |
| 4096 | MadNLP | 8.2299995e6 | 739 | 4920112 | 4 | 5.4794e-18 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4096 | NonlinearSolve | 2.4117042e7 | 2050 | 62556304 | 15 | 3.9830e-27 | true | ok | NaN | NaN | Success |
| 4096 | Optim | 5.024417e6 | 521 | 15960528 | 4 | 4.9230e-27 | true | ok | NaN | NaN | converged |
| 4096 | SecondOrderOptimization | 3.349125e6 | 537 | 12366640 | 4 | 5.6690e-27 | true | ok | NaN | NaN | step\_size |
| 8192 | CaNNOLeS | 2.6447083e7 | 263 | 10215072 | 4 | 1.3903e-25 | true | ok | NaN | NaN | first\_order |
| 8192 | Ipopt | 5.9656875e7 | 469 | 4359600 | 3 | 1.2453e-12 | true | ok | NaN | NaN | first\_order |
| 8192 | JSOSolvers | 3.238780917e9 | 25845 | 515633904 | 8 | 5.0338e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 8192 | LeastSquaresOptim | 4.37143292e8 | 204 | 1119168 | 13 | 2.9846e-21 | true | ok | NaN | NaN | converged |
| 8192 | MadNLP | 1.6273917e7 | 739 | 9946704 | 4 | 1.1064e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8192 | NonlinearSolve | 5.12947085e7 | 2213 | 130463408 | 15 | 3.4608e-27 | true | ok | NaN | NaN | Success |
| 8192 | Optim | 9.9387085e6 | 521 | 31054288 | 4 | 6.4111e-27 | true | ok | NaN | NaN | converged |
| 8192 | SecondOrderOptimization | 6.595417e6 | 537 | 24147280 | 4 | 7.8337e-27 | true | ok | NaN | NaN | step\_size |
| 16384 | CaNNOLeS | 6.62835e7 | 263 | 20324000 | 4 | 2.7554e-25 | true | ok | NaN | NaN | first\_order |
| 16384 | Ipopt | 1.430568584e9 | 477 | 8703248 | 3 | 2.4996e-12 | true | ok | NaN | NaN | first\_order |
| 16384 | JSOSolvers | 8.787453709e9 | 26027 | 1038025408 | 8 | 4.1979e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 16384 | LeastSquaresOptim | 1.092657208e9 | 230 | 2005456 | 14 | 6.2742e-24 | true | ok | NaN | NaN | converged |
| 16384 | MadNLP | 3.6480291e7 | 748 | 19556656 | 4 | 2.2235e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16384 | NonlinearSolve | 1.12056208e8 | 2275 | 269376752 | 16 | 3.3946e-27 | true | ok | NaN | NaN | Success |
| 16384 | Optim | 2.2120166e7 | 521 | 61241808 | 4 | 8.5227e-27 | true | ok | NaN | NaN | converged |
| 16384 | SecondOrderOptimization | 2.622125e7 | 548 | 47634896 | 4 | 1.2607e-26 | true | ok | NaN | NaN | step\_size |
| 32768 | CaNNOLeS | 1.37456e8 | 263 | 41082528 | 4 | 5.4858e-25 | true | ok | NaN | NaN | first\_order |
| 32768 | Ipopt | 1.550724542e9 | 479 | 17390896 | 3 | 5.0083e-12 | true | ok | NaN | NaN | first\_order |
| 32768 | JSOSolvers | 2.5402813416e10 | 25520 | 2034554576 | 8 | 1.1804e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 32768 | LeastSquaresOptim | 2.369517834e9 | 230 | 3738064 | 14 | 9.4597e-22 | true | ok | NaN | NaN | converged |
| 32768 | MadNLP | 7.0656979e7 | 759 | 38777312 | 4 | 4.4575e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32768 | NonlinearSolve | 2.39709792e8 | 2433 | 569158336 | 16 | 4.6627e-27 | true | ok | NaN | NaN | Success |
| 32768 | Optim | 4.3740792e7 | 536 | 121453248 | 4 | 1.2826e-26 | true | ok | NaN | NaN | converged |
| 32768 | SecondOrderOptimization | 3.65908335e7 | 544 | 94628240 | 4 | 2.0690e-26 | true | ok | NaN | NaN | step\_size |

---

## Recommendation Followed

What each row other than SecondOrderOptimization's ran of the case's recommendation: its package's method for the recommended iterator where it has one, else its nearest, and the package's option for the recommended linear solve where it offers one, else its default.

| Size | Row | Iterator | Linear Solve |
|:---|:---|:---|:---|
| 32 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 32 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 32 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 32 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 32 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 32 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 32 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 64 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 64 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 64 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 64 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 64 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 64 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 64 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 128 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 128 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 128 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 128 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 128 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 128 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 128 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 256 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 256 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 256 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 256 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 256 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 256 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 256 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 512 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 512 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 512 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 512 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 512 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 512 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 512 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1024 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1024 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1024 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 1024 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 1024 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 1024 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 1024 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2048 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 2048 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 2048 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 2048 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 2048 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 2048 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 2048 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4096 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 4096 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 4096 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 4096 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 4096 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 4096 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 4096 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8192 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 8192 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 8192 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 8192 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 8192 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 8192 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 8192 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 16384 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 16384 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 16384 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 16384 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 16384 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 16384 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 16384 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32768 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 32768 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 32768 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 32768 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 32768 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 32768 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 32768 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
