# Benchmark Results: 1D ODE Boundary Value Problem

- **Category**: large_sparse
- **Scaling Metric**: Grid Points N
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-15T17:49:03
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=8, Julia threads=8, BLAS threads=8
- **Git Commit**: 2519793
- **Dependency Commits**: BlockLinearSystems v0.3.9, DampedLinearSolve v0.2.1, NLLSModel v0.3.1, OptimizationVariableInterface v0.3.0, SecondOrderOptimization v0.3.1

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 32 | JuMP | 4808.4 | 1 | 16 | 11291.0 | 1 | 32 |
| 32 | NLLSModel (Sparse) | 272.56944444444446 | 1 | 16 | 1413.642857142857 | 1 | 32 |
| 32 | Standalone (Sparse) | 257.57142857142856 | 1 | 16 | 3000.0 | 20 | 7856 |
| 64 | JuMP | 9416.666666666666 | 1 | 16 | 21875.0 | 1 | 32 |
| 64 | NLLSModel (Sparse) | 411.4583333333333 | 1 | 16 | 2934.4285714285716 | 1 | 64 |
| 64 | Standalone (Sparse) | 405.82 | 1 | 16 | 4604.0 | 20 | 17200 |
| 128 | JuMP | 18166.0 | 1 | 16 | 43292.0 | 1 | 32 |
| 128 | NLLSModel (Sparse) | 714.2857142857143 | 1 | 16 | 5573.0 | 1 | 64 |
| 128 | Standalone (Sparse) | 729.1785714285714 | 1 | 16 | 9666.666666666666 | 22 | 33584 |
| 256 | JuMP | 36333.0 | 1 | 16 | 86459.0 | 1 | 32 |
| 256 | NLLSModel (Sparse) | 1156.68 | 1 | 16 | 11208.0 | 1 | 64 |
| 256 | Standalone (Sparse) | 1307.3125 | 1 | 16 | 17083.0 | 24 | 67440 |
| 512 | JuMP | 72542.0 | 1 | 16 | 174625.0 | 1 | 32 |
| 512 | NLLSModel (Sparse) | 887.6521739130435 | 1 | 16 | 23416.0 | 1 | 64 |
| 512 | Standalone (Sparse) | 2510.5 | 1 | 16 | 33000.0 | 24 | 134256 |
| 1024 | JuMP | 149625.0 | 1 | 16 | 350458.0 | 1 | 32 |
| 1024 | NLLSModel (Sparse) | 1550.642857142857 | 1 | 16 | 22000.0 | 1 | 64 |
| 1024 | Standalone (Sparse) | 5145.75 | 1 | 16 | 63750.0 | 24 | 267920 |
| 2048 | JuMP | 289292.0 | 1 | 16 | 694458.0 | 1 | 32 |
| 2048 | NLLSModel (Sparse) | 2195.8 | 1 | 16 | 35791.0 | 1 | 64 |
| 2048 | Standalone (Sparse) | 11125.0 | 1 | 16 | 127209.0 | 25 | 502384 |
| 4096 | JuMP | 600875.0 | 1 | 16 | 1.407458e6 | 1 | 32 |
| 4096 | NLLSModel (Sparse) | 3409.8333333333335 | 1 | 16 | 66459.0 | 1 | 64 |
| 4096 | Standalone (Sparse) | 20584.0 | 1 | 16 | 280291.0 | 25 | 1020528 |
| 8192 | JuMP | 1.195458e6 | 1 | 16 | 2.855459e6 | 1 | 32 |
| 8192 | NLLSModel (Sparse) | 5864.75 | 1 | 16 | 146667.0 | 1 | 64 |
| 8192 | Standalone (Sparse) | 40584.0 | 1 | 16 | 514834.0 | 25 | 2007664 |
| 16384 | JuMP | 2.810583e6 | 1 | 16 | 6.346292e6 | 1 | 32 |
| 16384 | NLLSModel (Sparse) | 10917.0 | 1 | 16 | 255917.0 | 1 | 64 |
| 16384 | Standalone (Sparse) | 81542.0 | 1 | 16 | 1.01775e6 | 25 | 3981936 |
| 32768 | JuMP | 4.84475e6 | 1 | 16 | 1.1983417e7 | 1 | 32 |
| 32768 | NLLSModel (Sparse) | 20750.0 | 1 | 16 | 506583.0 | 1 | 64 |
| 32768 | Standalone (Sparse) | 160500.0 | 1 | 16 | 2.010416e6 | 25 | 7897712 |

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
| 32 | CaNNOLeS | 50396.0 | 186 | 47728 | 3 | 1.8561e-18 | true | ok | NaN | NaN | first\_order |
| 32 | Ipopt | 669208.0 | 402 | 33344 | 3 | 1.8561e-18 | true | ok | NaN | NaN | first\_order |
| 32 | JSOSolvers | 282771.0 | 1046 | 150128 | 4 | 7.5611e-23 | true | ok | NaN | NaN | first\_order |
| 32 | LeastSquaresOptim | 167062.5 | 123 | 20224 | 11 | 5.5649e-16 | true | ok | NaN | NaN | converged |
| 32 | MadNLP | 355312.5 | 538 | 67632 | 4 | 5.9597e-27 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32 | NonlinearSolve | 240166.5 | 956 | 288032 | 10 | 2.1607e-28 | true | ok | NaN | NaN | Success |
| 32 | Optim | 76250.0 | 351 | 103856 | 3 | 1.8561e-18 | true | ok | NaN | NaN | converged |
| 32 | SecondOrderOptimization | 26167.0 | 154 | 73136 | 3 | 1.8561e-18 | true | ok | NaN | NaN | grad\_tol |
| 64 | CaNNOLeS | 111396.0 | 203 | 88816 | 4 | 1.4260e-27 | true | ok | NaN | NaN | first\_order |
| 64 | Ipopt | 814583.5 | 403 | 51056 | 3 | 1.3511e-15 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers | 5.5108166e7 | 40617 | 2973680 | 6 | 1.1657e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 64 | LeastSquaresOptim | 969750.5 | 205 | 93376 | 17 | 3.7648e-16 | true | ok | NaN | NaN | converged |
| 64 | MadNLP | 413916.5 | 651 | 117728 | 4 | 2.0318e-21 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 64 | NonlinearSolve | 382208.5 | 1091 | 636064 | 12 | 4.4087e-28 | true | ok | NaN | NaN | Success |
| 64 | Optim | 131750.0 | 448 | 260528 | 4 | 4.4068e-28 | true | ok | NaN | NaN | converged |
| 64 | SecondOrderOptimization | 115875.0 | 329 | 193472 | 4 | 5.1323e-28 | true | ok | NaN | NaN | step\_size |
| 128 | CaNNOLeS | 211729.0 | 226 | 172192 | 4 | 2.5812e-27 | true | ok | NaN | NaN | first\_order |
| 128 | Ipopt | 1.099208e6 | 417 | 83888 | 3 | 1.0601e-14 | true | ok | NaN | NaN | first\_order |
| 128 | JSOSolvers | 1.0026542e7 | 8873 | 4319360 | 7 | 1.0503e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 128 | LeastSquaresOptim | 3.7220625e6 | 215 | 105744 | 18 | 4.8255e-17 | true | ok | NaN | NaN | converged |
| 128 | MadNLP | 547104.5 | 667 | 194256 | 4 | 6.8707e-20 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 128 | NonlinearSolve | 704708.5 | 1256 | 1380256 | 11 | 2.0635e-26 | true | ok | NaN | NaN | Success |
| 128 | Optim | 229229.0 | 472 | 506576 | 4 | 1.1209e-27 | true | ok | NaN | NaN | converged |
| 128 | SecondOrderOptimization | 155333.5 | 344 | 375504 | 4 | 1.1674e-27 | true | ok | NaN | NaN | step\_size |
| 256 | CaNNOLeS | 424937.5 | 257 | 335424 | 4 | 4.0942e-27 | true | ok | NaN | NaN | first\_order |
| 256 | Ipopt | 1.6824585e6 | 453 | 152240 | 3 | 3.0200e-14 | true | ok | NaN | NaN | first\_order |
| 256 | JSOSolvers | 3.0963791e7 | 19769 | 12721472 | 7 | 4.2969e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 256 | LeastSquaresOptim | 1.0004896e7 | 204 | 280512 | 13 | 2.4570e-18 | true | ok | NaN | NaN | converged |
| 256 | MadNLP | 810916.5 | 712 | 344288 | 4 | 2.4314e-19 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 256 | NonlinearSolve | 1.360188e6 | 1452 | 3066208 | 13 | 2.2340e-27 | true | ok | NaN | NaN | Success |
| 256 | Optim | 380417.0 | 500 | 1005008 | 4 | 1.4044e-27 | true | ok | NaN | NaN | converged |
| 256 | SecondOrderOptimization | 282437.5 | 384 | 744512 | 4 | 1.7842e-27 | true | ok | NaN | NaN | step\_size |
| 512 | CaNNOLeS | 839791.5 | 263 | 663200 | 4 | 1.0546e-26 | true | ok | NaN | NaN | first\_order |
| 512 | Ipopt | 2.8495835e6 | 453 | 280880 | 3 | 6.9397e-14 | true | ok | NaN | NaN | first\_order |
| 512 | JSOSolvers | 9.6087416e7 | 23135 | 28741056 | 7 | 8.5376e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 512 | LeastSquaresOptim | 2.7099e7 | 192 | 288112 | 12 | 3.0784e-23 | true | ok | NaN | NaN | converged |
| 512 | MadNLP | 1.294916e6 | 739 | 651120 | 4 | 5.9222e-19 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 512 | NonlinearSolve | 2.517083e6 | 1633 | 6391616 | 11 | 8.8346e-27 | true | ok | NaN | NaN | Success |
| 512 | Optim | 636771.0 | 516 | 1995728 | 4 | 4.0048e-27 | true | ok | NaN | NaN | converged |
| 512 | SecondOrderOptimization | 485645.5 | 397 | 1477408 | 4 | 4.1734e-27 | true | ok | NaN | NaN | step\_size |
| 1024 | CaNNOLeS | 1.6765e6 | 263 | 1384096 | 4 | 1.9574e-26 | true | ok | NaN | NaN | first\_order |
| 1024 | Ipopt | 5.335292e6 | 457 | 550288 | 3 | 1.4779e-13 | true | ok | NaN | NaN | first\_order |
| 1024 | JSOSolvers | 1.50853e8 | 24907 | 63246128 | 8 | 3.8156e-18 | true | ok | NaN | NaN | first\_order |
| 1024 | LeastSquaresOptim | 5.60579585e7 | 192 | 342128 | 12 | 4.3746e-22 | true | ok | NaN | NaN | converged |
| 1024 | MadNLP | 2.265354e6 | 739 | 1260976 | 4 | 1.2904e-18 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1024 | NonlinearSolve | 5.317208e6 | 1764 | 15136704 | 14 | 3.5481e-27 | true | ok | NaN | NaN | Success |
| 1024 | Optim | 1.2162495e6 | 516 | 4206192 | 4 | 4.5903e-27 | true | ok | NaN | NaN | converged |
| 1024 | SecondOrderOptimization | 937417.0 | 527 | 3270208 | 4 | 4.4216e-27 | true | ok | NaN | NaN | step\_size |
| 2048 | CaNNOLeS | 4.2775625e6 | 263 | 2645664 | 4 | 3.6639e-26 | true | ok | NaN | NaN | first\_order |
| 2048 | Ipopt | 1.1264708e7 | 459 | 1093296 | 3 | 3.0458e-13 | true | ok | NaN | NaN | first\_order |
| 2048 | JSOSolvers | 3.036169585e8 | 25115 | 126992688 | 8 | 4.3022e-18 | true | ok | NaN | NaN | first\_order |
| 2048 | LeastSquaresOptim | 1.24287896e8 | 204 | 469792 | 13 | 2.2806e-24 | true | ok | NaN | NaN | converged |
| 2048 | MadNLP | 4.2027705e6 | 739 | 2488880 | 4 | 2.6868e-18 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2048 | NonlinearSolve | 9.902187e6 | 1734 | 26875808 | 11 | 9.6954e-27 | true | ok | NaN | NaN | Success |
| 2048 | Optim | 2.4042915e6 | 521 | 7774672 | 4 | 4.3074e-27 | true | ok | NaN | NaN | converged |
| 2048 | SecondOrderOptimization | 1.695125e6 | 537 | 6046256 | 4 | 5.0931e-27 | true | ok | NaN | NaN | step\_size |
| 4096 | CaNNOLeS | 1.04460625e7 | 263 | 5168800 | 4 | 7.0768e-26 | true | ok | NaN | NaN | first\_order |
| 4096 | Ipopt | 2.5074667e7 | 461 | 2187664 | 3 | 6.1816e-13 | true | ok | NaN | NaN | first\_order |
| 4096 | JSOSolvers | 8.30865375e8 | 25702 | 256665248 | 8 | 5.0157e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 4096 | LeastSquaresOptim | 2.33392083e8 | 204 | 686112 | 13 | 2.4824e-22 | true | ok | NaN | NaN | converged |
| 4096 | MadNLP | 8.279375e6 | 739 | 4920112 | 4 | 5.4794e-18 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4096 | NonlinearSolve | 2.4069458e7 | 2054 | 62556368 | 15 | 3.9830e-27 | true | ok | NaN | NaN | Success |
| 4096 | Optim | 4.857625e6 | 521 | 15960528 | 4 | 4.9230e-27 | true | ok | NaN | NaN | converged |
| 4096 | SecondOrderOptimization | 3.3499585e6 | 571 | 12367184 | 4 | 5.6690e-27 | true | ok | NaN | NaN | step\_size |
| 8192 | CaNNOLeS | 2.6810625e7 | 263 | 10215072 | 4 | 1.3903e-25 | true | ok | NaN | NaN | first\_order |
| 8192 | Ipopt | 6.0092e7 | 469 | 4359600 | 3 | 1.2453e-12 | true | ok | NaN | NaN | first\_order |
| 8192 | JSOSolvers | 3.289111e9 | 25845 | 515633904 | 8 | 5.0338e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 8192 | LeastSquaresOptim | 4.37733583e8 | 204 | 1119168 | 13 | 2.9846e-21 | true | ok | NaN | NaN | converged |
| 8192 | MadNLP | 1.6587813e7 | 739 | 9946704 | 4 | 1.1064e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8192 | NonlinearSolve | 5.13321045e7 | 2216 | 130463456 | 15 | 3.4608e-27 | true | ok | NaN | NaN | Success |
| 8192 | Optim | 9.5909375e6 | 521 | 31054288 | 4 | 6.4111e-27 | true | ok | NaN | NaN | converged |
| 8192 | SecondOrderOptimization | 6.660625e6 | 537 | 24147280 | 4 | 7.8337e-27 | true | ok | NaN | NaN | step\_size |
| 16384 | CaNNOLeS | 6.6588333e7 | 263 | 20324000 | 4 | 2.7554e-25 | true | ok | NaN | NaN | first\_order |
| 16384 | Ipopt | 1.348852667e9 | 477 | 8703248 | 3 | 2.4996e-12 | true | ok | NaN | NaN | first\_order |
| 16384 | JSOSolvers | 8.830291875e9 | 26027 | 1038025408 | 8 | 4.1979e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 16384 | LeastSquaresOptim | 1.095583916e9 | 230 | 2005456 | 14 | 6.2742e-24 | true | ok | NaN | NaN | converged |
| 16384 | MadNLP | 3.7305041e7 | 748 | 19556656 | 4 | 2.2235e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16384 | NonlinearSolve | 1.11875875e8 | 2275 | 269376752 | 16 | 3.3946e-27 | true | ok | NaN | NaN | Success |
| 16384 | Optim | 2.1527458e7 | 541 | 61242128 | 4 | 8.5227e-27 | true | ok | NaN | NaN | converged |
| 16384 | SecondOrderOptimization | 3.08485625e7 | 549 | 47634912 | 4 | 1.2607e-26 | true | ok | NaN | NaN | step\_size |
| 32768 | CaNNOLeS | 1.357055e8 | 263 | 42720928 | 4 | 5.4858e-25 | true | ok | NaN | NaN | first\_order |
| 32768 | Ipopt | 1.488621708e9 | 479 | 17390896 | 3 | 5.0083e-12 | true | ok | NaN | NaN | first\_order |
| 32768 | JSOSolvers | 2.4819906625e10 | 25520 | 2034554576 | 8 | 1.1804e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 32768 | LeastSquaresOptim | 1.981341417e9 | 230 | 3738064 | 14 | 9.4597e-22 | true | ok | NaN | NaN | converged |
| 32768 | MadNLP | 7.2046292e7 | 748 | 38777136 | 4 | 4.4575e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32768 | NonlinearSolve | 2.37704791e8 | 2432 | 569158320 | 16 | 4.6627e-27 | true | ok | NaN | NaN | Success |
| 32768 | Optim | 4.2437084e7 | 529 | 121453136 | 4 | 1.2826e-26 | true | ok | NaN | NaN | converged |
| 32768 | SecondOrderOptimization | 3.6918792e7 | 541 | 94626144 | 4 | 2.0690e-26 | true | ok | NaN | NaN | step\_size |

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
