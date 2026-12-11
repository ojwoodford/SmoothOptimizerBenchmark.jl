# Benchmark Results: Dense Multi-dimensional Rosenbrock

- **Category**: small_dense
- **Scaling Metric**: Dimension n
- **Optimizer Target Model**: Standalone
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-08T11:17:11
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
| 2 | JuMP | 500.0 | 5 | 80 | 1542.0 | 9 | 224 |
| 2 | NLLSModel | 28.25179856115108 | 1 | 16 | 183.33333333333334 | 1 | 32 |
| 2 | Standalone | 33.497528830313016 | 1 | 16 | 154.26717557251908 | 1 | 32 |
| 3 | JuMP | 474.609756097561 | 5 | 80 | 1451.923076923077 | 9 | 224 |
| 3 | NLLSModel | 25.54155844155844 | 1 | 16 | 185.1818181818182 | 1 | 32 |
| 3 | Standalone | 38.25536062378168 | 1 | 16 | 229.90588235294118 | 1 | 32 |
| 4 | JuMP | 490.07142857142856 | 5 | 80 | 1814.3636363636363 | 9 | 224 |
| 4 | NLLSModel | 29.313286713286715 | 1 | 16 | 227.9655172413793 | 1 | 32 |
| 4 | Standalone | 42.032967032967036 | 1 | 16 | 230.725 | 1 | 32 |
| 5 | JuMP | 445.42857142857144 | 5 | 80 | 2351.8888888888887 | 9 | 224 |
| 5 | NLLSModel | 32.249226006191954 | 1 | 16 | 287.3134328358209 | 1 | 32 |
| 5 | Standalone | 46.660146699266505 | 1 | 16 | 310.78688524590166 | 1 | 32 |
| 6 | JuMP | 430.2325581395349 | 5 | 80 | 3071.4285714285716 | 9 | 224 |
| 6 | NLLSModel | 35.968698517298186 | 1 | 16 | 371.8076923076923 | 1 | 32 |
| 6 | Standalone | 54.43636363636364 | 1 | 16 | 367.78846153846155 | 1 | 32 |
| 8 | JuMP | 448.6511627906977 | 5 | 80 | 5083.25 | 9 | 224 |
| 8 | NLLSModel | 48.899755501222494 | 1 | 16 | 573.8285714285714 | 1 | 32 |
| 8 | Standalone | 62.77272727272727 | 1 | 16 | 531.5405405405405 | 1 | 32 |
| 10 | JuMP | 436.5681818181818 | 5 | 80 | 9375.0 | 9 | 224 |
| 10 | NLLSModel | 64.52922077922078 | 1 | 16 | 810.0 | 1 | 32 |
| 10 | Standalone | 81.38983050847457 | 1 | 16 | 890.1363636363636 | 1 | 32 |
| 14 | JuMP | 476.1904761904762 | 5 | 80 | 33542.0 | 9 | 224 |
| 14 | NLLSModel | 121.6951219512195 | 1 | 16 | 1470.2857142857142 | 1 | 32 |
| 14 | Standalone | 125.79113924050633 | 1 | 16 | 2145.8 | 1 | 32 |
| 18 | JuMP | 472.2142857142857 | 5 | 80 | 55209.0 | 9 | 224 |
| 18 | NLLSModel | 216.31914893617022 | 1 | 16 | 2319.4444444444443 | 1 | 32 |
| 18 | Standalone | 187.6952380952381 | 1 | 16 | 4116.8 | 1 | 32 |
| 22 | JuMP | 503.20512820512823 | 5 | 80 | 122375.0 | 9 | 224 |
| 22 | NLLSModel | 322.74603174603175 | 1 | 16 | 3395.8333333333335 | 1 | 32 |
| 22 | Standalone | 270.8333333333333 | 1 | 16 | 8291.666666666666 | 1 | 32 |
| 26 | JuMP | 527.027027027027 | 5 | 80 | 173750.0 | 9 | 224 |
| 26 | NLLSModel | 450.36170212765956 | 1 | 16 | 4666.8 | 1 | 32 |
| 26 | Standalone | 368.1818181818182 | 1 | 16 | 13583.0 | 1 | 32 |
| 32 | JuMP | 525.4722222222222 | 5 | 80 | 344583.0 | 9 | 224 |
| 32 | NLLSModel | 653.65625 | 1 | 16 | 6916.666666666667 | 1 | 32 |
| 32 | Standalone | 538.2972972972973 | 1 | 16 | 24667.0 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 2 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 4.9167e-5 |
| 3 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 4.775e-5 |
| 4 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 1.3542e-5 |
| 5 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 1.1125e-5 |
| 6 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 1.0209e-5 |
| 8 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 1.3875e-5 |
| 10 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 1.4416e-5 |
| 14 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 2.1375e-5 |
| 18 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 3.375e-5 |
| 22 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 3.7792e-5 |
| 26 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 5.0333e-5 |
| 32 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 0.000134583 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 2 | CaNNOLeS | 11792.0 | 175 | 9088 | 4 | 1.6189e-25 | true | ok | NaN | NaN | first\_order |
| 2 | Ipopt | 598125.0 | 464 | 21136 | 4 | 5.6283e-21 | true | ok | NaN | NaN | first\_order |
| 2 | JSOSolvers (tron) | 18500.0 | 175 | 8880 | 4 | 1.9251e-20 | true | ok | NaN | NaN | first\_order |
| 2 | JSOSolvers (trunk) | 10958.5 | 97 | 4672 | 5 | 5.4531e-18 | true | ok | NaN | NaN | first\_order |
| 2 | LeastSquaresOptim (Dogleg) | 5375.0 | 88 | 3728 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 2 | LeastSquaresOptim (LM) | 3833.5 | 43 | 1824 | 6 | 6.5677e-24 | true | ok | NaN | NaN | converged |
| 2 | MadNLP | 264833.0 | 483 | 30784 | 5 | 2.3252e-19 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2 | NonlinearSolve (LM) | 28250.0 | 247 | 19376 | 9 | 9.5649e-30 | true | ok | NaN | NaN | Success |
| 2 | NonlinearSolve (TrustRegion) | 14521.0 | 143 | 306224 | 6 | 4.9612e-30 | true | ok | NaN | NaN | Success |
| 2 | Optim (Newton) | 8792.0 | 90 | 4144 | 4 | 1.6182e-25 | true | ok | NaN | NaN | converged |
| 2 | Optim (NewtonTrustRegion) | 10167.0 | 142 | 9184 | 4 | 1.6182e-25 | true | ok | NaN | NaN | converged |
| 2 | SecondOrderOptimization | 4875.0 | 146 | 7312 | 4 | 1.6182e-25 | true | ok | NaN | NaN | grad\_tol |
| 3 | CaNNOLeS | 14479.5 | 176 | 11040 | 4 | 3.9658e-21 | true | ok | NaN | NaN | first\_order |
| 3 | Ipopt | 592687.0 | 466 | 22288 | 4 | 5.1672e-21 | true | ok | NaN | NaN | first\_order |
| 3 | JSOSolvers (tron) | 69604.5 | 340 | 17024 | 5 | 3.1245e-17 | true | ok | NaN | NaN | small\_residual |
| 3 | JSOSolvers (trunk) | 16270.5 | 107 | 5344 | 5 | 3.7634e-27 | true | ok | NaN | NaN | first\_order |
| 3 | LeastSquaresOptim (Dogleg) | 6000.0 | 88 | 3904 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 3 | LeastSquaresOptim (LM) | 5458.0 | 47 | 2048 | 7 | 1.4591e-28 | true | ok | NaN | NaN | converged |
| 3 | MadNLP | 269125.0 | 528 | 32016 | 5 | 0.0000e+00 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 3 | NonlinearSolve (LM) | 32479.5 | 247 | 21280 | 9 | 1.7690e-28 | true | ok | NaN | NaN | Success |
| 3 | NonlinearSolve (TrustRegion) | 19062.5 | 163 | 360096 | 7 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 3 | Optim (Newton) | 9584.0 | 90 | 4208 | 4 | 3.9658e-21 | true | ok | NaN | NaN | converged |
| 3 | Optim (NewtonTrustRegion) | 15062.5 | 142 | 10944 | 4 | 3.9658e-21 | true | ok | NaN | NaN | converged |
| 3 | SecondOrderOptimization | 5375.0 | 146 | 8032 | 4 | 3.9658e-21 | true | ok | NaN | NaN | grad\_tol |
| 4 | CaNNOLeS | 16812.5 | 177 | 14096 | 4 | 3.9389e-19 | true | ok | NaN | NaN | first\_order |
| 4 | Ipopt | 615437.5 | 468 | 24576 | 4 | 2.1071e-19 | true | ok | NaN | NaN | first\_order |
| 4 | JSOSolvers (tron) | 36042.0 | 202 | 10912 | 5 | 1.6739e-22 | true | ok | NaN | NaN | first\_order |
| 4 | JSOSolvers (trunk) | 22396.0 | 113 | 6000 | 6 | 4.6487e-19 | true | ok | NaN | NaN | first\_order |
| 4 | LeastSquaresOptim (Dogleg) | 6292.0 | 88 | 4416 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 4 | LeastSquaresOptim (LM) | 5791.0 | 47 | 2208 | 7 | 4.7229e-27 | true | ok | NaN | NaN | converged |
| 4 | MadNLP | 270937.5 | 537 | 33120 | 5 | 1.4348e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4 | NonlinearSolve (LM) | 37250.0 | 247 | 25088 | 9 | 7.4205e-27 | true | ok | NaN | NaN | Success |
| 4 | NonlinearSolve (TrustRegion) | 19375.0 | 163 | 364752 | 7 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 4 | Optim (Newton) | 9792.0 | 90 | 4464 | 4 | 3.9389e-19 | true | ok | NaN | NaN | converged |
| 4 | Optim (NewtonTrustRegion) | 18896.0 | 173 | 15696 | 4 | 1.0934e-19 | true | ok | NaN | NaN | converged |
| 4 | SecondOrderOptimization | 5729.5 | 146 | 9488 | 4 | 3.9389e-19 | true | ok | NaN | NaN | grad\_tol |
| 5 | CaNNOLeS | 20229.5 | 177 | 16864 | 4 | 5.9917e-18 | true | ok | NaN | NaN | first\_order |
| 5 | Ipopt | 610271.0 | 468 | 26080 | 4 | 5.8004e-19 | true | ok | NaN | NaN | first\_order |
| 5 | JSOSolvers (tron) | 57417.0 | 234 | 12672 | 5 | 7.0196e-18 | true | ok | NaN | NaN | small\_residual |
| 5 | JSOSolvers (trunk) | 34395.5 | 126 | 6816 | 6 | 1.2827e-24 | true | ok | NaN | NaN | first\_order |
| 5 | LeastSquaresOptim (Dogleg) | 7458.0 | 88 | 4624 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 5 | LeastSquaresOptim (LM) | 7083.0 | 47 | 2336 | 7 | 5.5611e-26 | true | ok | NaN | NaN | converged |
| 5 | MadNLP | 545833.0 | 1601 | 51200 | 9 | 3.9460e-16 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 5 | NonlinearSolve (LM) | 46479.5 | 256 | 29936 | 10 | 3.3383e-28 | true | ok | NaN | NaN | Success |
| 5 | NonlinearSolve (TrustRegion) | 21562.5 | 163 | 369472 | 7 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 5 | Optim (Newton) | 12459.0 | 103 | 5056 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 5 | Optim (NewtonTrustRegion) | 22542.0 | 183 | 19216 | 4 | 4.0699e-21 | true | ok | NaN | NaN | converged |
| 5 | SecondOrderOptimization | 7333.5 | 146 | 10704 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 6 | CaNNOLeS | 24896.0 | 177 | 20432 | 4 | 3.7251e-17 | true | ok | NaN | NaN | first\_order |
| 6 | Ipopt | 641104.0 | 468 | 27664 | 4 | 2.2659e-18 | true | ok | NaN | NaN | first\_order |
| 6 | JSOSolvers (tron) | 73271.0 | 241 | 13632 | 5 | 1.6782e-18 | true | ok | NaN | NaN | first\_order |
| 6 | JSOSolvers (trunk) | 41375.0 | 125 | 7232 | 6 | 5.4384e-20 | true | ok | NaN | NaN | first\_order |
| 6 | LeastSquaresOptim (Dogleg) | 8291.5 | 88 | 5216 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 6 | LeastSquaresOptim (LM) | 7916.5 | 47 | 2576 | 7 | 3.5728e-25 | true | ok | NaN | NaN | converged |
| 6 | MadNLP | 288313.0 | 564 | 35728 | 5 | 9.8329e-24 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 6 | NonlinearSolve (LM) | 53375.0 | 256 | 35936 | 10 | 4.4207e-28 | true | ok | NaN | NaN | Success |
| 6 | NonlinearSolve (TrustRegion) | 35104.0 | 203 | 482304 | 8 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 6 | Optim (Newton) | 13125.0 | 103 | 5408 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 6 | Optim (NewtonTrustRegion) | 26208.5 | 183 | 23536 | 4 | 3.7581e-19 | true | ok | NaN | NaN | converged |
| 6 | SecondOrderOptimization | 8292.0 | 146 | 12752 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 8 | CaNNOLeS | 41958.0 | 181 | 31888 | 5 | 0.0000e+00 | true | ok | NaN | NaN | first\_order |
| 8 | Ipopt | 795479.0 | 529 | 39760 | 5 | 0.0000e+00 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers (tron) | 106500.5 | 241 | 14928 | 5 | 7.4382e-18 | true | ok | NaN | NaN | small\_residual |
| 8 | JSOSolvers (trunk) | 177541.0 | 413 | 28144 | 6 | 4.1070e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 8 | LeastSquaresOptim (Dogleg) | 10083.0 | 88 | 6176 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 8 | LeastSquaresOptim (LM) | 10000.0 | 47 | 3104 | 7 | 5.1141e-24 | true | ok | NaN | NaN | converged |
| 8 | MadNLP | 304791.5 | 537 | 38080 | 5 | 4.9304e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8 | NonlinearSolve (LM) | 70749.5 | 260 | 51808 | 10 | 6.2136e-28 | true | ok | NaN | NaN | Success |
| 8 | NonlinearSolve (TrustRegion) | 41979.0 | 200 | 449328 | 8 | 1.4794e-28 | true | ok | NaN | NaN | Success |
| 8 | Optim (Newton) | 14937.5 | 103 | 5952 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 8 | Optim (NewtonTrustRegion) | 44021.0 | 215 | 38720 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 8 | SecondOrderOptimization | 10375.0 | 146 | 16832 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 10 | CaNNOLeS | 60333.0 | 181 | 42720 | 5 | 0.0000e+00 | true | ok | NaN | NaN | first\_order |
| 10 | Ipopt | 898479.5 | 529 | 46368 | 5 | 0.0000e+00 | true | ok | NaN | NaN | first\_order |
| 10 | JSOSolvers (tron) | 353979.5 | 420 | 24944 | 6 | 3.6246e-18 | true | ok | NaN | NaN | first\_order |
| 10 | JSOSolvers (trunk) | 216500.0 | 417 | 29472 | 6 | 3.1212e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 10 | LeastSquaresOptim (Dogleg) | 13417.0 | 88 | 7312 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 10 | LeastSquaresOptim (LM) | 14271.0 | 47 | 3808 | 7 | 3.2293e-23 | true | ok | NaN | NaN | converged |
| 10 | MadNLP | 385791.5 | 573 | 42048 | 8 | 5.2546e-25 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 10 | NonlinearSolve (LM) | 99604.0 | 260 | 75296 | 10 | 9.9518e-28 | true | ok | NaN | NaN | Success |
| 10 | NonlinearSolve (TrustRegion) | 56645.5 | 222 | 537856 | 9 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 10 | Optim (Newton) | 18145.5 | 103 | 6864 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 10 | Optim (NewtonTrustRegion) | 60208.5 | 225 | 53792 | 5 | 1.5587e-28 | true | ok | NaN | NaN | converged |
| 10 | SecondOrderOptimization | 13667.0 | 146 | 22848 | 5 | 0.0000e+00 | true | ok | NaN | NaN | step\_size |
| 14 | CaNNOLeS | 112625.0 | 195 | 81632 | 5 | 1.3174e-30 | true | ok | NaN | NaN | first\_order |
| 14 | Ipopt | 1.259584e6 | 549 | 75728 | 5 | 2.4918e-30 | true | ok | NaN | NaN | first\_order |
| 14 | JSOSolvers (tron) | 678375.5 | 427 | 28656 | 6 | 2.0865e-17 | true | ok | NaN | NaN | small\_residual |
| 14 | JSOSolvers (trunk) | 230812.5 | 151 | 13408 | 7 | 6.9868e-19 | true | ok | NaN | NaN | first\_order |
| 14 | LeastSquaresOptim (Dogleg) | 29458.5 | 101 | 10752 | 6 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 14 | LeastSquaresOptim (LM) | 28020.5 | 47 | 5408 | 7 | 3.6854e-22 | true | ok | NaN | NaN | converged |
| 14 | MadNLP | 627041.5 | 573 | 50368 | 8 | 2.5028e-20 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 14 | NonlinearSolve (LM) | 186854.5 | 260 | 135568 | 10 | 2.6611e-27 | true | ok | NaN | NaN | Success |
| 14 | NonlinearSolve (TrustRegion) | 199208.5 | 398 | 1165952 | 15 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 14 | Optim (Newton) | 29083.0 | 103 | 8592 | 5 | 1.3174e-30 | true | ok | NaN | NaN | converged |
| 14 | Optim (NewtonTrustRegion) | 100833.5 | 225 | 80752 | 5 | 6.0723e-24 | true | ok | NaN | NaN | converged |
| 14 | SecondOrderOptimization | 22125.0 | 146 | 35568 | 5 | 1.3174e-30 | true | ok | NaN | NaN | grad\_tol |
| 18 | CaNNOLeS | 179146.0 | 201 | 131504 | 5 | 6.8473e-30 | true | ok | NaN | NaN | first\_order |
| 18 | Ipopt | 1.7117085e6 | 551 | 105184 | 5 | 5.3613e-30 | true | ok | NaN | NaN | first\_order |
| 18 | JSOSolvers (tron) | 743479.5 | 307 | 27616 | 6 | 3.6409e-19 | true | ok | NaN | NaN | first\_order |
| 18 | JSOSolvers (trunk) | 547834.0 | 431 | 36800 | 7 | 3.0513e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 18 | LeastSquaresOptim (Dogleg) | 50479.5 | 102 | 14592 | 6 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 18 | LeastSquaresOptim (LM) | 56417.0 | 52 | 8256 | 8 | 3.1543e-28 | true | ok | NaN | NaN | converged |
| 18 | MadNLP | 946937.5 | 595 | 62224 | 9 | 0.0000e+00 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 18 | NonlinearSolve (LM) | 136854.0 | 263 | 186192 | 11 | 6.1295e-27 | true | ok | NaN | NaN | Success |
| 18 | NonlinearSolve (TrustRegion) | 129521.5 | 253 | 203392 | 8 | 1.7118e-30 | true | ok | NaN | NaN | Success |
| 18 | Optim (Newton) | 47604.5 | 110 | 11936 | 5 | 2.8125e-22 | true | ok | NaN | NaN | converged |
| 18 | Optim (NewtonTrustRegion) | 154250.0 | 251 | 127168 | 5 | 2.7030e-21 | true | ok | NaN | NaN | converged |
| 18 | SecondOrderOptimization | 40666.5 | 164 | 71968 | 6 | 2.1916e-25 | true | ok | NaN | NaN | grad\_tol |
| 22 | CaNNOLeS | 273646.0 | 224 | 170512 | 5 | 2.0693e-29 | true | ok | NaN | NaN | first\_order |
| 22 | Ipopt | 2.3459165e6 | 574 | 133328 | 5 | 3.5223e-29 | true | ok | NaN | NaN | first\_order |
| 22 | JSOSolvers (tron) | 1.8807295e6 | 446 | 38672 | 6 | 2.9533e-17 | true | ok | NaN | NaN | small\_residual |
| 22 | JSOSolvers (trunk) | 760959.0 | 435 | 40608 | 7 | 1.1930e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 22 | LeastSquaresOptim (Dogleg) | 89604.5 | 108 | 18016 | 7 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 22 | LeastSquaresOptim (LM) | 101479.5 | 54 | 10528 | 8 | 1.0407e-27 | true | ok | NaN | NaN | converged |
| 22 | MadNLP | 1.6071665e6 | 636 | 75984 | 8 | 1.5438e-20 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 22 | NonlinearSolve (LM) | 225021.0 | 270 | 276192 | 11 | 9.0110e-27 | true | ok | NaN | NaN | Success |
| 22 | NonlinearSolve (TrustRegion) | 348770.5 | 331 | 369824 | 13 | 1.4772e-28 | true | ok | NaN | NaN | Success |
| 22 | Optim (Newton) | 76833.0 | 110 | 14240 | 5 | 2.1694e-20 | true | ok | NaN | NaN | converged |
| 22 | Optim (NewtonTrustRegion) | 228645.5 | 251 | 161856 | 5 | 1.3762e-19 | true | ok | NaN | NaN | converged |
| 22 | SecondOrderOptimization | 57792.0 | 166 | 93648 | 6 | 5.2314e-24 | true | ok | NaN | NaN | grad\_tol |
| 26 | CaNNOLeS | 379041.5 | 232 | 264592 | 5 | 7.2901e-29 | true | ok | NaN | NaN | first\_order |
| 26 | Ipopt | 3.1695415e6 | 588 | 198192 | 5 | 2.3308e-28 | true | ok | NaN | NaN | first\_order |
| 26 | JSOSolvers (tron) | 1.4165625e6 | 297 | 39280 | 6 | 5.7235e-19 | true | ok | NaN | NaN | first\_order |
| 26 | JSOSolvers (trunk) | 1.183875e6 | 455 | 48064 | 8 | 7.2530e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 26 | LeastSquaresOptim (Dogleg) | 142062.5 | 108 | 23104 | 7 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 26 | LeastSquaresOptim (LM) | 163187.5 | 54 | 14688 | 8 | 2.5016e-27 | true | ok | NaN | NaN | converged |
| 26 | MadNLP | 2.132375e6 | 540 | 90176 | 9 | 1.9990e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 26 | NonlinearSolve (LM) | 333271.0 | 270 | 426848 | 11 | 9.9184e-27 | true | ok | NaN | NaN | Success |
| 26 | NonlinearSolve (TrustRegion) | 536417.0 | 331 | 566272 | 13 | 5.4963e-27 | true | ok | NaN | NaN | Success |
| 26 | Optim (Newton) | 114333.5 | 110 | 18672 | 5 | 5.8386e-19 | true | ok | NaN | NaN | converged |
| 26 | Optim (NewtonTrustRegion) | 332583.0 | 293 | 265232 | 5 | 1.1437e-20 | true | ok | NaN | NaN | converged |
| 26 | SecondOrderOptimization | 77312.5 | 166 | 134784 | 6 | 8.0256e-23 | true | ok | NaN | NaN | grad\_tol |
| 32 | CaNNOLeS | 591750.0 | 237 | 369504 | 5 | 2.2626e-28 | true | ok | NaN | NaN | first\_order |
| 32 | Ipopt | 4.7345e6 | 588 | 258544 | 5 | 8.2823e-28 | true | ok | NaN | NaN | first\_order |
| 32 | JSOSolvers (tron) | 2.3005835e6 | 303 | 54768 | 7 | 4.3948e-19 | true | ok | NaN | NaN | first\_order |
| 32 | JSOSolvers (trunk) | 1.598875e6 | 445 | 60336 | 7 | 7.7107e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 32 | LeastSquaresOptim (Dogleg) | 254187.5 | 108 | 30880 | 7 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 32 | LeastSquaresOptim (LM) | 299375.0 | 54 | 20928 | 8 | 6.1838e-27 | true | ok | NaN | NaN | converged |
| 32 | MadNLP | 1.0494708e7 | 1684 | 140160 | 14 | 9.1250e-17 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 32 | NonlinearSolve (LM) | 658458.5 | 290 | 718944 | 13 | 1.7816e-26 | true | ok | NaN | NaN | Success |
| 32 | NonlinearSolve (TrustRegion) | 972354.0 | 339 | 888304 | 14 | 9.0379e-28 | true | ok | NaN | NaN | Success |
| 32 | Optim (Newton) | 223896.0 | 123 | 23648 | 6 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 32 | Optim (NewtonTrustRegion) | 527958.0 | 305 | 366080 | 5 | 6.7447e-21 | true | ok | NaN | NaN | converged |
| 32 | SecondOrderOptimization | 115042.0 | 166 | 180016 | 6 | 1.8370e-21 | true | ok | NaN | NaN | grad\_tol |

---

## Linear Solve Followed

What each row other than SecondOrderOptimization's ran of the case's recommended linear solve: the package's option where it offers one, else its default.

| Size | Row | Linear Solve |
|:---|:---|:---|
| 2 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 2 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 2 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 2 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 2 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 2 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 2 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 2 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 2 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 2 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 3 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 3 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 3 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 3 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 3 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 3 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 3 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 3 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 3 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 4 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 4 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 4 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 4 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 4 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 4 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 4 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 4 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 4 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 5 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 5 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 5 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 5 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 5 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 5 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 5 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 5 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 5 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 5 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 5 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 6 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 6 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 6 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 6 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 6 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 6 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 6 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 6 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 6 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 6 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 6 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 8 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 8 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 8 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 8 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 8 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 8 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 8 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 8 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 8 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 10 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 10 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 10 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 10 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 10 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 10 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 10 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 10 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 10 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 14 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 14 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 14 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 14 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 14 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 14 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 14 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 14 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 14 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 14 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 14 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 18 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 18 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 18 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 18 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 18 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 18 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 18 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 18 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 18 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 18 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 18 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 22 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 22 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 22 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 22 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 22 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 22 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 22 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 22 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 22 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 22 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 22 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 26 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 26 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 26 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 26 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 26 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 26 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 26 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 26 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 26 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 26 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 26 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 32 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 32 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 32 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 32 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 32 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 32 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 32 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 32 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 32 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
