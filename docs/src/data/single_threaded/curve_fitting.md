# Benchmark Results: Exponential Curve Fitting

- **Category**: medium_dense
- **Scaling Metric**: Data Points m
- **Optimizer Target Model**: Standalone
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T17:42:07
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
| 64 | JuMP | 90.75 | 1 | 16 | 8500.0 | 1 | 32 |
| 64 | NLLSModel (Static) | 314.73846153846154 | 1 | 16 | 1004.15 | 1 | 32 |
| 64 | Standalone | 331.9672131147541 | 1 | 16 | 1363.8666666666666 | 1 | 32 |
| 128 | JuMP | 91.74122807017544 | 1 | 16 | 16875.0 | 1 | 32 |
| 128 | NLLSModel (Static) | 570.2285714285714 | 1 | 16 | 1897.7272727272727 | 1 | 32 |
| 128 | Standalone | 592.8571428571429 | 1 | 16 | 2583.25 | 1 | 32 |
| 256 | JuMP | 91.80932203389831 | 1 | 16 | 33792.0 | 1 | 32 |
| 256 | NLLSModel (Static) | 1083.3157894736842 | 1 | 16 | 3750.0 | 1 | 32 |
| 256 | Standalone | 1115.7222222222222 | 1 | 16 | 5135.5 | 1 | 32 |
| 512 | JuMP | 92.33898305084746 | 1 | 16 | 67542.0 | 1 | 32 |
| 512 | NLLSModel (Static) | 2108.4 | 1 | 16 | 6000.0 | 1 | 32 |
| 512 | Standalone | 2175.0 | 1 | 16 | 10000.0 | 1 | 32 |
| 1024 | JuMP | 90.22033898305085 | 1 | 16 | 135084.0 | 1 | 32 |
| 1024 | NLLSModel (Static) | 4158.2 | 1 | 16 | 11666.0 | 1 | 32 |
| 1024 | Standalone | 4333.4 | 1 | 16 | 20209.0 | 1 | 32 |
| 2048 | JuMP | 92.10526315789474 | 1 | 16 | 271959.0 | 1 | 32 |
| 2048 | NLLSModel (Static) | 8305.666666666666 | 1 | 16 | 23458.0 | 1 | 32 |
| 2048 | Standalone | 8583.333333333334 | 1 | 16 | 52250.0 | 1 | 32 |
| 4096 | JuMP | 91.47727272727273 | 1 | 16 | 536125.0 | 1 | 32 |
| 4096 | NLLSModel (Static) | 16542.0 | 1 | 16 | 58584.0 | 1 | 32 |
| 4096 | Standalone | 17458.0 | 1 | 16 | 81334.0 | 1 | 32 |
| 8192 | JuMP | 90.72272727272727 | 1 | 16 | 1.148041e6 | 1 | 32 |
| 8192 | NLLSModel (Static) | 33417.0 | 1 | 16 | 116416.0 | 1 | 32 |
| 8192 | Standalone | 34417.0 | 1 | 16 | 162667.0 | 1 | 32 |
| 16384 | JuMP | 91.45338983050847 | 1 | 16 | 2.333916e6 | 1 | 32 |
| 16384 | NLLSModel (Static) | 65833.0 | 1 | 16 | 185791.0 | 1 | 32 |
| 16384 | Standalone | 69791.0 | 1 | 16 | 327375.0 | 1 | 32 |
| 32768 | JuMP | 92.86440677966101 | 1 | 16 | 5.240584e6 | 1 | 32 |
| 32768 | NLLSModel (Static) | 131625.0 | 1 | 16 | 446292.0 | 1 | 32 |
| 32768 | Standalone | 138042.0 | 1 | 16 | 654875.0 | 1 | 32 |
| 65536 | JuMP | 91.37719298245614 | 1 | 16 | 1.1327791e7 | 1 | 32 |
| 65536 | NLLSModel (Static) | 263125.0 | 1 | 16 | 744750.0 | 1 | 32 |
| 65536 | Standalone | 275667.0 | 1 | 16 | 1.305833e6 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommendations are pinned: computed before this run (`data/pinned_recommendations.toml`), not asked again. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 64 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 5.5542e-5 |
| 128 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 4.7042e-5 |
| 256 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 4.775e-5 |
| 512 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 5.725e-5 |
| 1024 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 8.5542e-5 |
| 2048 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.000126208 |
| 4096 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.000182958 |
| 8192 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.000291459 |
| 16384 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.000534042 |
| 32768 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.001132375 |
| 65536 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.002075458 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 64 | CaNNOLeS | 119166.5 | 208 | 63824 | 6 | 1.3405e-02 | true | ok | NaN | NaN | first\_order |
| 64 | Ipopt | 1.244979e6 | 519 | 54800 | 5 | 1.3405e-02 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers | 142291.5 | 319 | 71488 | 6 | 1.3405e-02 | true | ok | NaN | NaN | first\_order |
| 64 | LeastSquaresOptim | 12417.0 | 88 | 4784 | 5 | 1.3405e-02 | true | ok | NaN | NaN | converged |
| 64 | MadNLP | 418458.5 | 631 | 43840 | 7 | 1.3405e-02 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 64 | NonlinearSolve | 226333.0 | 1563 | 4094928 | 16 | 1.3405e-02 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 64 | Optim | 27125.0 | 220 | 15632 | 5 | 1.3405e-02 | true | ok | NaN | NaN | converged |
| 64 | SecondOrderOptimization | 4875.0 | 15 | 1136 | 5 | 1.3405e-02 | true | ok | NaN | NaN | rel\_dcost |
| 128 | CaNNOLeS | 191125.0 | 211 | 117536 | 5 | 2.5926e-02 | true | ok | NaN | NaN | first\_order |
| 128 | Ipopt | 1.882396e6 | 521 | 87216 | 5 | 2.5926e-02 | true | ok | NaN | NaN | first\_order |
| 128 | JSOSolvers | 333750.0 | 352 | 151520 | 7 | 2.5926e-02 | true | ok | NaN | NaN | first\_order |
| 128 | LeastSquaresOptim | 19625.0 | 88 | 5872 | 5 | 2.5926e-02 | true | ok | NaN | NaN | converged |
| 128 | MadNLP | 529333.0 | 619 | 43040 | 6 | 2.5926e-02 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 128 | NonlinearSolve | 187708.0 | 885 | 2266704 | 9 | 2.5926e-02 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 128 | Optim | 29125.0 | 193 | 13456 | 4 | 2.5926e-02 | true | ok | NaN | NaN | converged |
| 128 | SecondOrderOptimization | 8292.0 | 15 | 1136 | 5 | 2.5926e-02 | true | ok | NaN | NaN | rel\_dcost |
| 256 | CaNNOLeS | 371417.0 | 252 | 233808 | 5 | 5.5410e-02 | true | ok | NaN | NaN | first\_order |
| 256 | Ipopt | 3.0869375e6 | 579 | 158864 | 5 | 5.5410e-02 | true | ok | NaN | NaN | first\_order |
| 256 | JSOSolvers | 688937.5 | 484 | 282464 | 7 | 5.5410e-02 | true | ok | NaN | NaN | first\_order |
| 256 | LeastSquaresOptim | 35271.0 | 90 | 7856 | 5 | 5.5410e-02 | true | ok | NaN | NaN | converged |
| 256 | MadNLP | 1.364458e6 | 852 | 55536 | 12 | 5.5410e-02 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 256 | NonlinearSolve | 479958.0 | 1587 | 4213872 | 11 | 5.5410e-02 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 256 | Optim | 42167.0 | 193 | 13456 | 4 | 5.5410e-02 | true | ok | NaN | NaN | converged |
| 256 | SecondOrderOptimization | 15083.0 | 15 | 1136 | 5 | 5.5410e-02 | true | ok | NaN | NaN | rel\_dcost |
| 512 | CaNNOLeS | 843667.0 | 264 | 468032 | 6 | 1.0665e-01 | true | ok | NaN | NaN | first\_order |
| 512 | Ipopt | 5.555625e6 | 579 | 289360 | 5 | 1.0665e-01 | true | ok | NaN | NaN | first\_order |
| 512 | JSOSolvers | 1.6640625e6 | 580 | 669632 | 9 | 1.0665e-01 | true | ok | NaN | NaN | first\_order |
| 512 | LeastSquaresOptim | 65458.0 | 90 | 11952 | 5 | 1.0665e-01 | true | ok | NaN | NaN | converged |
| 512 | MadNLP | 2.119042e6 | 792 | 53968 | 11 | 1.0665e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 512 | NonlinearSolve | 2.14175e6 | 3149 | 9589664 | 59 | 1.0665e-01 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 512 | Optim | 80562.5 | 220 | 15632 | 5 | 1.0665e-01 | true | ok | NaN | NaN | converged |
| 512 | SecondOrderOptimization | 28583.0 | 15 | 1136 | 5 | 1.0665e-01 | true | ok | NaN | NaN | rel\_dcost |
| 1024 | CaNNOLeS | 1.487396e6 | 257 | 993184 | 5 | 2.0673e-01 | true | ok | NaN | NaN | first\_order |
| 1024 | Ipopt | 1.0793292e7 | 583 | 562480 | 5 | 2.0673e-01 | true | ok | NaN | NaN | first\_order |
| 1024 | JSOSolvers | 1.28226958e8 | 57134 | 50601456 | 325 | 2.0673e-01 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 1024 | LeastSquaresOptim | 127917.0 | 90 | 20144 | 5 | 2.0673e-01 | true | ok | NaN | NaN | converged |
| 1024 | MadNLP | 2.454875e6 | 629 | 43200 | 6 | 2.0673e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1024 | NonlinearSolve | 1.535e6 | 1543 | 5815760 | 8 | 2.0673e-01 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 1024 | Optim | 119125.0 | 193 | 13456 | 4 | 2.0673e-01 | true | ok | NaN | NaN | converged |
| 1024 | SecondOrderOptimization | 55708.0 | 15 | 1136 | 5 | 2.0673e-01 | true | ok | NaN | NaN | rel\_dcost |
| 2048 | CaNNOLeS | 3.712792e6 | 264 | 1863744 | 6 | 4.1154e-01 | true | ok | NaN | NaN | first\_order |
| 2048 | Ipopt | 2.2205459e7 | 585 | 1112912 | 5 | 4.1154e-01 | true | ok | NaN | NaN | first\_order |
| 2048 | JSOSolvers | 4.216459e6 | 386 | 1681088 | 5 | 4.1154e-01 | true | ok | NaN | NaN | first\_order |
| 2048 | LeastSquaresOptim | 276562.0 | 90 | 36528 | 5 | 4.1154e-01 | true | ok | NaN | NaN | converged |
| 2048 | MadNLP | 4.6432915e6 | 629 | 43200 | 6 | 4.1154e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2048 | NonlinearSolve | 2.948583e6 | 1455 | 7643280 | 9 | 4.1154e-01 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 2048 | Optim | 289396.0 | 220 | 15632 | 5 | 4.1154e-01 | true | ok | NaN | NaN | converged |
| 2048 | SecondOrderOptimization | 110250.0 | 15 | 1136 | 5 | 4.1154e-01 | true | ok | NaN | NaN | rel\_dcost |
| 4096 | CaNNOLeS | 8.189833e6 | 257 | 3596192 | 5 | 8.3061e-01 | true | ok | NaN | NaN | first\_order |
| 4096 | Ipopt | 4.7543708e7 | 587 | 2320240 | 5 | 8.3061e-01 | true | ok | NaN | NaN | first\_order |
| 4096 | JSOSolvers | 3.65525292e8 | 20433 | 195116848 | 330 | 8.3061e-01 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 4096 | LeastSquaresOptim | 518312.5 | 90 | 69296 | 5 | 8.3061e-01 | true | ok | NaN | NaN | converged |
| 4096 | MadNLP | 9.927e6 | 646 | 44080 | 7 | 8.3061e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4096 | NonlinearSolve | 3.266916e6 | 905 | 7416256 | 7 | 8.3061e-01 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 4096 | Optim | 514208.5 | 220 | 15632 | 5 | 8.3061e-01 | true | ok | NaN | NaN | converged |
| 4096 | SecondOrderOptimization | 218187.0 | 15 | 1136 | 5 | 8.3061e-01 | true | ok | NaN | NaN | rel\_dcost |
| 8192 | CaNNOLeS | 2.5996271e7 | 264 | 6840384 | 6 | 1.6555e+00 | true | ok | NaN | NaN | first\_order |
| 8192 | Ipopt | 1.13679583e8 | 589 | 4423952 | 5 | 1.6555e+00 | true | ok | NaN | NaN | first\_order |
| 8192 | JSOSolvers | 1.486262708e9 | 20447 | 390021216 | 331 | 1.6555e+00 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 8192 | LeastSquaresOptim | 1.023521e6 | 90 | 134832 | 5 | 1.6555e+00 | true | ok | NaN | NaN | converged |
| 8192 | MadNLP | 2.0078979e7 | 646 | 44080 | 7 | 1.6555e+00 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8192 | NonlinearSolve | 7.643417e6 | 949 | 13416544 | 8 | 1.6555e+00 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 8192 | Optim | 837354.5 | 193 | 13456 | 4 | 1.6555e+00 | true | ok | NaN | NaN | converged |
| 8192 | SecondOrderOptimization | 554854.0 | 15 | 1136 | 5 | 1.6555e+00 | true | ok | NaN | NaN | rel\_dcost |
| 16384 | CaNNOLeS | 6.5446542e7 | 264 | 13197376 | 6 | 3.3011e+00 | true | ok | NaN | NaN | first\_order |
| 16384 | Ipopt | 2.35500708e8 | 603 | 8633264 | 5 | 3.3011e+00 | true | ok | NaN | NaN | first\_order |
| 16384 | JSOSolvers | 3.6269835e9 | 19976 | 761206544 | 321 | 3.3011e+00 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 16384 | LeastSquaresOptim | 2.048521e6 | 90 | 265904 | 5 | 3.3011e+00 | true | ok | NaN | NaN | converged |
| 16384 | MadNLP | 4.6490916e7 | 696 | 45488 | 8 | 3.3011e+00 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16384 | NonlinearSolve | 1.4963708e7 | 905 | 23538112 | 8 | 3.3011e+00 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 16384 | Optim | 1.6656455e6 | 193 | 13456 | 4 | 3.3011e+00 | true | ok | NaN | NaN | converged |
| 16384 | SecondOrderOptimization | 872083.5 | 15 | 1136 | 5 | 3.3011e+00 | true | ok | NaN | NaN | rel\_dcost |
| 32768 | CaNNOLeS | 1.45601792e8 | 264 | 25911360 | 6 | 6.5496e+00 | true | ok | NaN | NaN | first\_order |
| 32768 | Ipopt | 4.84835792e8 | 605 | 17049552 | 5 | 6.5496e+00 | true | ok | NaN | NaN | first\_order |
| 32768 | JSOSolvers | 1.2074970625e10 | 20057 | 1528241712 | 323 | 6.5496e+00 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 32768 | LeastSquaresOptim | 4.0989995e6 | 90 | 528048 | 5 | 6.5496e+00 | true | ok | NaN | NaN | converged |
| 32768 | MadNLP | 1.0082425e8 | 646 | 44080 | 7 | 6.5496e+00 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32768 | NonlinearSolve | 5.0307917e7 | 1543 | 76922320 | 9 | 6.5496e+00 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 32768 | Optim | 3.3169795e6 | 193 | 13456 | 4 | 6.5496e+00 | true | ok | NaN | NaN | converged |
| 32768 | SecondOrderOptimization | 1.7437505e6 | 15 | 1136 | 5 | 6.5496e+00 | true | ok | NaN | NaN | rel\_dcost |
| 65536 | CaNNOLeS | 3.23040146e8 | 264 | 51339328 | 6 | 1.3174e+01 | true | ok | NaN | NaN | first\_order |
| 65536 | Ipopt | 1.026940125e9 | 607 | 33865712 | 5 | 1.3174e+01 | true | ok | NaN | NaN | first\_order |
| 65536 | JSOSolvers | 2.5358443417e10 | 19984 | 3044480976 | 321 | 1.3174e+01 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 65536 | LeastSquaresOptim | 8.178188e6 | 90 | 1052336 | 5 | 1.3174e+01 | true | ok | NaN | NaN | converged |
| 65536 | MadNLP | 1.48692925e9 | 1881 | 70560 | 15 | 1.3174e+01 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 65536 | NonlinearSolve | 1.1857575e8 | 1719 | 167508048 | 15 | 1.3174e+01 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 65536 | Optim | 6.609521e6 | 193 | 13456 | 4 | 1.3174e+01 | true | ok | NaN | NaN | converged |
| 65536 | SecondOrderOptimization | 4.635479e6 | 15 | 1136 | 5 | 1.3174e+01 | true | ok | NaN | NaN | rel\_dcost |

---

## Recommendation Followed

What each row other than SecondOrderOptimization's ran of the case's recommendation: its package's method for the recommended iterator where it has one, else its nearest, and the package's option for the recommended linear solve where it offers one, else its default.

| Size | Row | Iterator | Linear Solve |
|:---|:---|:---|:---|
| 64 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 64 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 64 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 64 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 64 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 64 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 64 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 128 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 128 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 128 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 128 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 128 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 128 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 128 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 256 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 256 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 256 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 256 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 256 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 256 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 256 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 512 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 512 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 512 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 512 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 512 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 512 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 512 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1024 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1024 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1024 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 1024 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 1024 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 1024 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 1024 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2048 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 2048 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 2048 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 2048 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 2048 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 2048 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 2048 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4096 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 4096 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 4096 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 4096 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 4096 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 4096 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 4096 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8192 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 8192 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 8192 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 8192 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 8192 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 8192 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 8192 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 16384 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 16384 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 16384 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 16384 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 16384 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 16384 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 16384 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32768 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 32768 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 32768 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 32768 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 32768 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 32768 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 32768 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 65536 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 65536 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 65536 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 65536 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 65536 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 65536 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 65536 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
