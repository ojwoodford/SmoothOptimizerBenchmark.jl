# Benchmark Results: 1D ODE Boundary Value Problem

- **Category**: large_sparse
- **Scaling Metric**: Grid Points N
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T22:58:01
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
| 32 | JuMP | 4675.0 | 1 | 16 | 11291.0 | 1 | 32 |
| 32 | NLLSModel (Sparse) | 282.7733333333333 | 1 | 16 | 1443.4285714285713 | 1 | 32 |
| 32 | Standalone (Sparse) | 266.1066666666667 | 1 | 16 | 2803.5714285714284 | 20 | 7856 |
| 64 | JuMP | 9389.0 | 1 | 16 | 22167.0 | 1 | 32 |
| 64 | NLLSModel (Sparse) | 417.51020408163265 | 1 | 16 | 2845.285714285714 | 1 | 64 |
| 64 | Standalone (Sparse) | 404.4117647058824 | 1 | 16 | 4583.2 | 20 | 17200 |
| 128 | JuMP | 18750.0 | 1 | 16 | 43834.0 | 1 | 32 |
| 128 | NLLSModel (Sparse) | 708.3448275862069 | 1 | 16 | 5531.25 | 1 | 64 |
| 128 | Standalone (Sparse) | 708.3448275862069 | 1 | 16 | 9528.0 | 22 | 33584 |
| 256 | JuMP | 37583.0 | 1 | 16 | 88125.0 | 1 | 32 |
| 256 | NLLSModel (Sparse) | 1158.0 | 1 | 16 | 11000.0 | 1 | 64 |
| 256 | Standalone (Sparse) | 1317.75 | 1 | 16 | 17750.0 | 24 | 67440 |
| 512 | JuMP | 72208.0 | 1 | 16 | 174667.0 | 1 | 32 |
| 512 | NLLSModel (Sparse) | 885.8695652173913 | 1 | 16 | 21917.0 | 1 | 64 |
| 512 | Standalone (Sparse) | 2557.375 | 1 | 16 | 32959.0 | 24 | 134256 |
| 1024 | JuMP | 149916.0 | 1 | 16 | 349291.0 | 1 | 32 |
| 1024 | NLLSModel (Sparse) | 1491.6666666666667 | 1 | 16 | 20334.0 | 1 | 64 |
| 1024 | Standalone (Sparse) | 5166.75 | 1 | 16 | 70417.0 | 24 | 267920 |
| 2048 | JuMP | 300917.0 | 1 | 16 | 717125.0 | 1 | 32 |
| 2048 | NLLSModel (Sparse) | 6395.75 | 1 | 16 | 36042.0 | 1 | 64 |
| 2048 | Standalone (Sparse) | 11166.0 | 1 | 16 | 133875.0 | 25 | 502384 |
| 4096 | JuMP | 580833.0 | 1 | 16 | 1.380334e6 | 1 | 32 |
| 4096 | NLLSModel (Sparse) | 3416.6666666666665 | 1 | 16 | 78375.0 | 1 | 64 |
| 4096 | Standalone (Sparse) | 21667.0 | 1 | 16 | 270458.0 | 25 | 1020528 |
| 8192 | JuMP | 1.188625e6 | 1 | 16 | 2.883625e6 | 1 | 32 |
| 8192 | NLLSModel (Sparse) | 5864.5 | 1 | 16 | 143667.0 | 1 | 64 |
| 8192 | Standalone (Sparse) | 40792.0 | 1 | 16 | 496958.0 | 25 | 2007664 |
| 16384 | JuMP | 2.78325e6 | 1 | 16 | 6.487084e6 | 1 | 32 |
| 16384 | NLLSModel (Sparse) | 10959.0 | 1 | 16 | 279208.0 | 1 | 64 |
| 16384 | Standalone (Sparse) | 81541.0 | 1 | 16 | 1.012667e6 | 25 | 3981936 |
| 32768 | JuMP | 4.793709e6 | 1 | 16 | 1.2098417e7 | 1 | 32 |
| 32768 | NLLSModel (Sparse) | 21416.0 | 1 | 16 | 483375.0 | 1 | 64 |
| 32768 | Standalone (Sparse) | 160458.0 | 1 | 16 | 2.016291e6 | 25 | 7897712 |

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
| 32 | CaNNOLeS | 51791.5 | 186 | 47728 | 3 | 1.8561e-18 | true | ok | NaN | NaN | first\_order |
| 32 | Ipopt | 670709.0 | 402 | 33344 | 3 | 1.8561e-18 | true | ok | NaN | NaN | first\_order |
| 32 | JSOSolvers | 283687.0 | 1046 | 150128 | 4 | 7.5611e-23 | true | ok | NaN | NaN | first\_order |
| 32 | LeastSquaresOptim | 178625.5 | 123 | 20224 | 11 | 5.5649e-16 | true | ok | NaN | NaN | converged |
| 32 | MadNLP | 353646.5 | 538 | 67632 | 4 | 5.9597e-27 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32 | NonlinearSolve | 241396.0 | 956 | 288032 | 10 | 2.1607e-28 | true | ok | NaN | NaN | Success |
| 32 | Optim | 77000.0 | 351 | 103856 | 3 | 1.8561e-18 | true | ok | NaN | NaN | converged |
| 32 | SecondOrderOptimization | 26084.0 | 154 | 73136 | 3 | 1.8561e-18 | true | ok | NaN | NaN | grad\_tol |
| 64 | CaNNOLeS | 112209.0 | 203 | 88816 | 4 | 1.4260e-27 | true | ok | NaN | NaN | first\_order |
| 64 | Ipopt | 829104.5 | 403 | 51056 | 3 | 1.3511e-15 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers | 5.5631042e7 | 40617 | 2973680 | 6 | 1.1657e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 64 | LeastSquaresOptim | 1.0069795e6 | 205 | 93376 | 17 | 3.7648e-16 | true | ok | NaN | NaN | converged |
| 64 | MadNLP | 425250.0 | 651 | 117728 | 4 | 2.0318e-21 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 64 | NonlinearSolve | 381916.5 | 1091 | 636064 | 12 | 4.4087e-28 | true | ok | NaN | NaN | Success |
| 64 | Optim | 134958.5 | 448 | 260528 | 4 | 4.4068e-28 | true | ok | NaN | NaN | converged |
| 64 | SecondOrderOptimization | 114334.0 | 329 | 193472 | 4 | 5.1323e-28 | true | ok | NaN | NaN | step\_size |
| 128 | CaNNOLeS | 217375.0 | 226 | 172192 | 4 | 2.5812e-27 | true | ok | NaN | NaN | first\_order |
| 128 | Ipopt | 1.089771e6 | 417 | 83888 | 3 | 1.0601e-14 | true | ok | NaN | NaN | first\_order |
| 128 | JSOSolvers | 1.0301375e7 | 8873 | 4319360 | 7 | 1.0503e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 128 | LeastSquaresOptim | 3.797229e6 | 215 | 105744 | 18 | 4.8255e-17 | true | ok | NaN | NaN | converged |
| 128 | MadNLP | 540687.5 | 667 | 194256 | 4 | 6.8707e-20 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 128 | NonlinearSolve | 688353.5 | 1256 | 1380256 | 11 | 2.0635e-26 | true | ok | NaN | NaN | Success |
| 128 | Optim | 224708.5 | 472 | 506576 | 4 | 1.1209e-27 | true | ok | NaN | NaN | converged |
| 128 | SecondOrderOptimization | 155062.0 | 344 | 375504 | 4 | 1.1674e-27 | true | ok | NaN | NaN | step\_size |
| 256 | CaNNOLeS | 417271.0 | 257 | 335424 | 4 | 4.0942e-27 | true | ok | NaN | NaN | first\_order |
| 256 | Ipopt | 1.6771665e6 | 453 | 152240 | 3 | 3.0200e-14 | true | ok | NaN | NaN | first\_order |
| 256 | JSOSolvers | 8.0878292e7 | 27200 | 12840368 | 7 | 4.2969e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 256 | LeastSquaresOptim | 1.0131166e7 | 204 | 280512 | 13 | 2.4570e-18 | true | ok | NaN | NaN | converged |
| 256 | MadNLP | 795375.5 | 712 | 344288 | 4 | 2.4314e-19 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 256 | NonlinearSolve | 1.398896e6 | 1452 | 3066208 | 13 | 2.2340e-27 | true | ok | NaN | NaN | Success |
| 256 | Optim | 371729.0 | 500 | 1005008 | 4 | 1.4044e-27 | true | ok | NaN | NaN | converged |
| 256 | SecondOrderOptimization | 303062.5 | 384 | 744512 | 4 | 1.7842e-27 | true | ok | NaN | NaN | step\_size |
| 512 | CaNNOLeS | 844187.0 | 263 | 663200 | 4 | 1.0546e-26 | true | ok | NaN | NaN | first\_order |
| 512 | Ipopt | 2.881938e6 | 453 | 280880 | 3 | 6.9397e-14 | true | ok | NaN | NaN | first\_order |
| 512 | JSOSolvers | 7.0606875e7 | 22691 | 28733952 | 7 | 8.5376e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 512 | LeastSquaresOptim | 2.733375e7 | 192 | 288112 | 12 | 3.0784e-23 | true | ok | NaN | NaN | converged |
| 512 | MadNLP | 1.2956875e6 | 739 | 651120 | 4 | 5.9222e-19 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 512 | NonlinearSolve | 2.462271e6 | 1633 | 6391616 | 11 | 8.8346e-27 | true | ok | NaN | NaN | Success |
| 512 | Optim | 641124.5 | 516 | 1995728 | 4 | 4.0048e-27 | true | ok | NaN | NaN | converged |
| 512 | SecondOrderOptimization | 487187.5 | 397 | 1477408 | 4 | 4.1734e-27 | true | ok | NaN | NaN | step\_size |
| 1024 | CaNNOLeS | 1.673854e6 | 263 | 1384096 | 4 | 1.9574e-26 | true | ok | NaN | NaN | first\_order |
| 1024 | Ipopt | 5.3632915e6 | 457 | 550288 | 3 | 1.4779e-13 | true | ok | NaN | NaN | first\_order |
| 1024 | JSOSolvers | 1.51280917e8 | 24907 | 63246128 | 8 | 3.8156e-18 | true | ok | NaN | NaN | first\_order |
| 1024 | LeastSquaresOptim | 5.6305209e7 | 192 | 342128 | 12 | 4.3746e-22 | true | ok | NaN | NaN | converged |
| 1024 | MadNLP | 2.249917e6 | 739 | 1260976 | 4 | 1.2904e-18 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1024 | NonlinearSolve | 5.255917e6 | 1764 | 15136704 | 14 | 3.5481e-27 | true | ok | NaN | NaN | Success |
| 1024 | Optim | 1.224083e6 | 516 | 4206192 | 4 | 4.5903e-27 | true | ok | NaN | NaN | converged |
| 1024 | SecondOrderOptimization | 3.9145166e7 | 699 | 3272960 | 4 | 4.4216e-27 | true | ok | NaN | NaN | step\_size |
| 2048 | CaNNOLeS | 4.2035205e6 | 263 | 2645664 | 4 | 3.6639e-26 | true | ok | NaN | NaN | first\_order |
| 2048 | Ipopt | 1.14577915e7 | 459 | 1093296 | 3 | 3.0458e-13 | true | ok | NaN | NaN | first\_order |
| 2048 | JSOSolvers | 3.04265604e8 | 25115 | 126992688 | 8 | 4.3022e-18 | true | ok | NaN | NaN | first\_order |
| 2048 | LeastSquaresOptim | 1.24176583e8 | 204 | 469792 | 13 | 2.2806e-24 | true | ok | NaN | NaN | converged |
| 2048 | MadNLP | 4.219375e6 | 739 | 2488880 | 4 | 2.6868e-18 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2048 | NonlinearSolve | 1.00295835e7 | 2001 | 26880080 | 11 | 9.6954e-27 | true | ok | NaN | NaN | Success |
| 2048 | Optim | 2.390292e6 | 521 | 7774672 | 4 | 4.3074e-27 | true | ok | NaN | NaN | converged |
| 2048 | SecondOrderOptimization | 1.716125e6 | 537 | 6046256 | 4 | 5.0931e-27 | true | ok | NaN | NaN | step\_size |
| 4096 | CaNNOLeS | 1.0183479e7 | 263 | 5168800 | 4 | 7.0768e-26 | true | ok | NaN | NaN | first\_order |
| 4096 | Ipopt | 2.4859958e7 | 461 | 2187664 | 3 | 6.1816e-13 | true | ok | NaN | NaN | first\_order |
| 4096 | JSOSolvers | 7.97752375e8 | 25702 | 256665248 | 8 | 5.0157e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 4096 | LeastSquaresOptim | 2.3531075e8 | 204 | 686112 | 13 | 2.4824e-22 | true | ok | NaN | NaN | converged |
| 4096 | MadNLP | 8.279813e6 | 739 | 4920112 | 4 | 5.4794e-18 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4096 | NonlinearSolve | 2.41489995e7 | 2054 | 62556368 | 15 | 3.9830e-27 | true | ok | NaN | NaN | Success |
| 4096 | Optim | 4.825771e6 | 521 | 15960528 | 4 | 4.9230e-27 | true | ok | NaN | NaN | converged |
| 4096 | SecondOrderOptimization | 3.3394995e6 | 537 | 12366640 | 4 | 5.6690e-27 | true | ok | NaN | NaN | step\_size |
| 8192 | CaNNOLeS | 2.6157916e7 | 263 | 10215072 | 4 | 1.3903e-25 | true | ok | NaN | NaN | first\_order |
| 8192 | Ipopt | 5.9824458e7 | 469 | 4359600 | 3 | 1.2453e-12 | true | ok | NaN | NaN | first\_order |
| 8192 | JSOSolvers | 3.202664417e9 | 25845 | 515633904 | 8 | 5.0338e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 8192 | LeastSquaresOptim | 4.40664917e8 | 204 | 1119168 | 13 | 2.9846e-21 | true | ok | NaN | NaN | converged |
| 8192 | MadNLP | 1.65515e7 | 739 | 9946704 | 4 | 1.1064e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8192 | NonlinearSolve | 5.1317729e7 | 2215 | 130463440 | 15 | 3.4608e-27 | true | ok | NaN | NaN | Success |
| 8192 | Optim | 9.6519585e6 | 521 | 31054288 | 4 | 6.4111e-27 | true | ok | NaN | NaN | converged |
| 8192 | SecondOrderOptimization | 6.665708e6 | 537 | 24147280 | 4 | 7.8337e-27 | true | ok | NaN | NaN | step\_size |
| 16384 | CaNNOLeS | 6.5835667e7 | 263 | 20324000 | 4 | 2.7554e-25 | true | ok | NaN | NaN | first\_order |
| 16384 | Ipopt | 1.447456542e9 | 477 | 8703248 | 3 | 2.4996e-12 | true | ok | NaN | NaN | first\_order |
| 16384 | JSOSolvers | 8.846017625e9 | 26027 | 1038025408 | 8 | 4.1979e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 16384 | LeastSquaresOptim | 1.090360833e9 | 230 | 2005456 | 14 | 6.2742e-24 | true | ok | NaN | NaN | converged |
| 16384 | MadNLP | 3.7070459e7 | 764 | 19556912 | 4 | 2.2235e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16384 | NonlinearSolve | 1.11934375e8 | 2275 | 269376752 | 16 | 3.3946e-27 | true | ok | NaN | NaN | Success |
| 16384 | Optim | 2.1549021e7 | 521 | 61241808 | 4 | 8.5227e-27 | true | ok | NaN | NaN | converged |
| 16384 | SecondOrderOptimization | 2.4335021e7 | 548 | 47634896 | 4 | 1.2607e-26 | true | ok | NaN | NaN | step\_size |
| 32768 | CaNNOLeS | 1.35200209e8 | 263 | 42720928 | 4 | 5.4858e-25 | true | ok | NaN | NaN | first\_order |
| 32768 | Ipopt | 1.61290525e9 | 479 | 17390896 | 3 | 5.0083e-12 | true | ok | NaN | NaN | first\_order |
| 32768 | JSOSolvers | 2.4771600042e10 | 25520 | 2034554576 | 8 | 1.1804e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 32768 | LeastSquaresOptim | 1.987295375e9 | 230 | 3738064 | 14 | 9.4597e-22 | true | ok | NaN | NaN | converged |
| 32768 | MadNLP | 7.080775e7 | 748 | 38777136 | 4 | 4.4575e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32768 | NonlinearSolve | 2.40304083e8 | 2433 | 569158336 | 16 | 4.6627e-27 | true | ok | NaN | NaN | Success |
| 32768 | Optim | 4.2583166e7 | 533 | 121453200 | 4 | 1.2826e-26 | true | ok | NaN | NaN | converged |
| 32768 | SecondOrderOptimization | 2.9942417e7 | 544 | 94626192 | 4 | 2.0690e-26 | true | ok | NaN | NaN | step\_size |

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
