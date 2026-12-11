# Benchmark Results: Exponential Curve Fitting

- **Category**: medium_dense
- **Scaling Metric**: Data Points m
- **Optimizer Target Model**: Standalone
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-08T09:11:20
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=8, Julia threads=8, BLAS threads=8
- **Git Commit**: 1dd96bb-dirty
- **Dependency Commits**: BlockLinearSystems f6d1d13, DampedLinearSolve cb402d9, NLLSModel 744a105, OptimizationVariableInterface c2585f4, SecondOrderOptimization 85822ef

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 64 | JuMP | 667.0 | 2 | 32 | 12292.0 | 5 | 128 |
| 64 | NLLSModel (Static) | 319.672131147541 | 1 | 16 | 754.9411764705883 | 1 | 32 |
| 64 | Standalone | 341.9655172413793 | 1 | 16 | 1416.6666666666667 | 1 | 32 |
| 128 | JuMP | 631.7096774193549 | 2 | 32 | 23750.0 | 5 | 128 |
| 128 | NLLSModel (Static) | 616.4117647058823 | 1 | 16 | 2306.5714285714284 | 1 | 32 |
| 128 | Standalone | 618.6969696969697 | 1 | 16 | 2755.125 | 1 | 32 |
| 256 | JuMP | 657.258064516129 | 2 | 32 | 46833.0 | 5 | 128 |
| 256 | NLLSModel (Static) | 1068.4642857142858 | 1 | 16 | 4616.6 | 1 | 32 |
| 256 | Standalone | 1164.388888888889 | 1 | 16 | 5437.5 | 1 | 32 |
| 512 | JuMP | 618.0333333333333 | 2 | 32 | 92125.0 | 5 | 128 |
| 512 | NLLSModel (Static) | 790.0769230769231 | 1 | 16 | 5802.0 | 1 | 32 |
| 512 | Standalone | 2301.0 | 1 | 16 | 10750.0 | 1 | 32 |
| 1024 | JuMP | 626.4 | 2 | 32 | 182792.0 | 5 | 128 |
| 1024 | NLLSModel (Static) | 1413.642857142857 | 1 | 16 | 6658.4 | 1 | 32 |
| 1024 | Standalone | 4733.2 | 1 | 16 | 21542.0 | 1 | 32 |
| 2048 | JuMP | 658.6129032258065 | 2 | 32 | 373292.0 | 5 | 128 |
| 2048 | NLLSModel (Static) | 1981.090909090909 | 1 | 16 | 10125.0 | 1 | 32 |
| 2048 | Standalone | 9347.333333333334 | 1 | 16 | 72417.0 | 1 | 32 |
| 4096 | JuMP | 690.8709677419355 | 2 | 32 | 1.407083e6 | 5 | 128 |
| 4096 | NLLSModel (Static) | 3071.4285714285716 | 1 | 16 | 20084.0 | 1 | 32 |
| 4096 | Standalone | 18375.0 | 1 | 16 | 86042.0 | 1 | 32 |
| 8192 | JuMP | 625.0 | 2 | 32 | 4.047459e6 | 5 | 128 |
| 8192 | NLLSModel (Static) | 5281.25 | 1 | 16 | 38917.0 | 1 | 32 |
| 8192 | Standalone | 36000.0 | 1 | 16 | 173084.0 | 1 | 32 |
| 16384 | JuMP | 622.375 | 2 | 32 | 1.2783834e7 | 5 | 128 |
| 16384 | NLLSModel (Static) | 9722.333333333334 | 1 | 16 | 77083.0 | 1 | 32 |
| 16384 | Standalone | 72500.0 | 1 | 16 | 346667.0 | 1 | 32 |
| 32768 | JuMP | 651.03125 | 2 | 32 | 3.0711541e7 | 5 | 128 |
| 32768 | NLLSModel (Static) | 18666.0 | 1 | 16 | 149959.0 | 1 | 32 |
| 32768 | Standalone | 143792.0 | 1 | 16 | 722167.0 | 1 | 32 |
| 65536 | JuMP | 652.34375 | 2 | 32 | 6.7966833e7 | 5 | 128 |
| 65536 | NLLSModel (Static) | 36625.0 | 1 | 16 | 184750.0 | 1 | 32 |
| 65536 | Standalone | 289167.0 | 1 | 16 | 1.450084e6 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 64 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 3.975e-5 |
| 128 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 3.4792e-5 |
| 256 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 5.8125e-5 |
| 512 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 5.0959e-5 |
| 1024 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.019018708 |
| 2048 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.018939083 |
| 4096 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.000122541 |
| 8192 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.000103917 |
| 16384 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.000163666 |
| 32768 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.000318459 |
| 65536 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_static, I\_dogleg | 0.000574667 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 64 | CaNNOLeS | 125458.5 | 195 | 69936 | 6 | 1.3405e-02 | true | ok | NaN | NaN | first\_order |
| 64 | Ipopt | 1.268771e6 | 513 | 57472 | 5 | 1.3405e-02 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers (tron) | 213958.0 | 214 | 14224 | 7 | 1.3405e-02 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers (trunk) | 144020.5 | 115 | 8512 | 6 | 1.3405e-02 | true | ok | NaN | NaN | first\_order |
| 64 | LeastSquaresOptim (Dogleg) | 13375.0 | 88 | 4784 | 5 | 1.3405e-02 | true | ok | NaN | NaN | converged |
| 64 | LeastSquaresOptim (LM) | 15438.0 | 47 | 2944 | 7 | 1.3405e-02 | true | ok | NaN | NaN | converged |
| 64 | MadNLP | 454687.5 | 516 | 31376 | 7 | 1.3405e-02 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 64 | NonlinearSolve (LM) | 413375.0 | 1246 | 210736 | 120 | 1.3405e-02 | true | ok | NaN | NaN | StalledSuccess |
| 64 | NonlinearSolve (TrustRegion) | 220084.0 | 1563 | 4094928 | 16 | 1.3405e-02 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 64 | Optim (Newton) | 22937.5 | 116 | 4816 | 6 | 1.3405e-02 | true | ok | NaN | NaN | converged |
| 64 | Optim (NewtonTrustRegion) | 28166.5 | 220 | 15632 | 5 | 1.3405e-02 | true | ok | NaN | NaN | converged |
| 64 | SecondOrderOptimization | 5291.0 | 14 | 1072 | 5 | 1.3405e-02 | true | ok | NaN | NaN | rel\_dcost |
| 128 | CaNNOLeS | 198437.5 | 202 | 118224 | 5 | 2.5926e-02 | true | ok | NaN | NaN | first\_order |
| 128 | Ipopt | 1.9171875e6 | 515 | 77920 | 5 | 2.5926e-02 | true | ok | NaN | NaN | first\_order |
| 128 | JSOSolvers (tron) | 536583.0 | 232 | 18896 | 7 | 2.5926e-02 | true | ok | NaN | NaN | first\_order |
| 128 | JSOSolvers (trunk) | 345771.0 | 122 | 12112 | 7 | 2.5926e-02 | true | ok | NaN | NaN | first\_order |
| 128 | LeastSquaresOptim (Dogleg) | 23062.5 | 88 | 5872 | 5 | 2.5926e-02 | true | ok | NaN | NaN | converged |
| 128 | LeastSquaresOptim (LM) | 26791.5 | 47 | 4032 | 7 | 2.5926e-02 | true | ok | NaN | NaN | converged |
| 128 | MadNLP | 602834.0 | 514 | 31312 | 6 | 2.5926e-02 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 128 | NonlinearSolve (LM) | 584000.0 | 1223 | 337568 | 117 | 2.5926e-02 | true | ok | NaN | NaN | StalledSuccess |
| 128 | NonlinearSolve (TrustRegion) | 193875.0 | 885 | 2266704 | 9 | 2.5926e-02 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 128 | Optim (Newton) | 29875.0 | 103 | 4400 | 5 | 2.5926e-02 | true | ok | NaN | NaN | converged |
| 128 | Optim (NewtonTrustRegion) | 31625.0 | 193 | 13456 | 4 | 2.5926e-02 | true | ok | NaN | NaN | converged |
| 128 | SecondOrderOptimization | 9270.5 | 14 | 1072 | 5 | 2.5926e-02 | true | ok | NaN | NaN | rel\_dcost |
| 256 | CaNNOLeS | 394833.5 | 232 | 247184 | 5 | 5.5410e-02 | true | ok | NaN | NaN | first\_order |
| 256 | Ipopt | 3.1703125e6 | 553 | 152352 | 5 | 5.5410e-02 | true | ok | NaN | NaN | first\_order |
| 256 | JSOSolvers (tron) | 946875.5 | 227 | 25264 | 6 | 5.5410e-02 | true | ok | NaN | NaN | first\_order |
| 256 | JSOSolvers (trunk) | 684687.5 | 128 | 18064 | 7 | 5.5410e-02 | true | ok | NaN | NaN | first\_order |
| 256 | LeastSquaresOptim (Dogleg) | 38437.0 | 90 | 7856 | 5 | 5.5410e-02 | true | ok | NaN | NaN | converged |
| 256 | LeastSquaresOptim (LM) | 54166.0 | 53 | 6144 | 8 | 5.5410e-02 | true | ok | NaN | NaN | converged |
| 256 | MadNLP | 1.688896e6 | 652 | 33712 | 12 | 5.5410e-02 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 256 | NonlinearSolve (LM) | 1.0063335e6 | 1465 | 712800 | 117 | 5.5410e-02 | true | ok | NaN | NaN | StalledSuccess |
| 256 | NonlinearSolve (TrustRegion) | 493542.0 | 1587 | 4213872 | 11 | 5.5410e-02 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 256 | Optim (Newton) | 49104.0 | 103 | 4400 | 5 | 5.5410e-02 | true | ok | NaN | NaN | converged |
| 256 | Optim (NewtonTrustRegion) | 45416.5 | 193 | 13456 | 4 | 5.5410e-02 | true | ok | NaN | NaN | converged |
| 256 | SecondOrderOptimization | 16333.5 | 14 | 1072 | 5 | 5.5410e-02 | true | ok | NaN | NaN | rel\_dcost |
| 512 | CaNNOLeS | 917396.0 | 241 | 514144 | 6 | 1.0665e-01 | true | ok | NaN | NaN | first\_order |
| 512 | Ipopt | 5.725375e6 | 555 | 303360 | 5 | 1.0665e-01 | true | ok | NaN | NaN | first\_order |
| 512 | JSOSolvers (tron) | 1.5850005e6 | 212 | 38880 | 5 | 1.0665e-01 | true | ok | NaN | NaN | first\_order |
| 512 | JSOSolvers (trunk) | 1.6498125e6 | 144 | 31056 | 9 | 1.0665e-01 | true | ok | NaN | NaN | first\_order |
| 512 | LeastSquaresOptim (Dogleg) | 70625.0 | 90 | 11952 | 5 | 1.0665e-01 | true | ok | NaN | NaN | converged |
| 512 | LeastSquaresOptim (LM) | 90125.0 | 49 | 10112 | 7 | 1.0665e-01 | true | ok | NaN | NaN | converged |
| 512 | MadNLP | 2.6917915e6 | 602 | 32880 | 11 | 1.0665e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 512 | NonlinearSolve (LM) | 1.754875e6 | 1465 | 1357408 | 117 | 1.0665e-01 | true | ok | NaN | NaN | StalledSuccess |
| 512 | NonlinearSolve (TrustRegion) | 2.095584e6 | 3149 | 9589664 | 59 | 1.0665e-01 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 512 | Optim (Newton) | 100416.5 | 116 | 4816 | 6 | 1.0665e-01 | true | ok | NaN | NaN | converged |
| 512 | Optim (NewtonTrustRegion) | 85604.0 | 220 | 15632 | 5 | 1.0665e-01 | true | ok | NaN | NaN | converged |
| 512 | SecondOrderOptimization | 30958.5 | 14 | 1072 | 5 | 1.0665e-01 | true | ok | NaN | NaN | rel\_dcost |
| 1024 | CaNNOLeS | 1.5538545e6 | 239 | 998400 | 5 | 2.0673e-01 | true | ok | NaN | NaN | first\_order |
| 1024 | Ipopt | 1.122175e7 | 559 | 486368 | 5 | 2.0673e-01 | true | ok | NaN | NaN | first\_order |
| 1024 | JSOSolvers (tron) | 3.9334795e6 | 233 | 68560 | 6 | 2.0673e-01 | true | ok | NaN | NaN | first\_order |
| 1024 | JSOSolvers (trunk) | 1.24504209e8 | 40215 | 2288816 | 325 | 2.0673e-01 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 1024 | LeastSquaresOptim (Dogleg) | 136250.0 | 90 | 20144 | 5 | 2.0673e-01 | true | ok | NaN | NaN | converged |
| 1024 | LeastSquaresOptim (LM) | 175958.0 | 49 | 18304 | 7 | 2.0673e-01 | true | ok | NaN | NaN | converged |
| 1024 | MadNLP | 3.143062e6 | 526 | 31504 | 6 | 2.0673e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1024 | NonlinearSolve (LM) | 3.485708e6 | 1465 | 2646624 | 117 | 2.0673e-01 | true | ok | NaN | NaN | StalledSuccess |
| 1024 | NonlinearSolve (TrustRegion) | 1.468375e6 | 1543 | 5815760 | 8 | 2.0673e-01 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 1024 | Optim (Newton) | 159146.0 | 103 | 4400 | 5 | 2.0673e-01 | true | ok | NaN | NaN | converged |
| 1024 | Optim (NewtonTrustRegion) | 124167.0 | 193 | 13456 | 4 | 2.0673e-01 | true | ok | NaN | NaN | converged |
| 1024 | SecondOrderOptimization | 43896.0 | 40 | 2640 | 5 | 2.0673e-01 | true | ok | NaN | NaN | rel\_dcost |
| 2048 | CaNNOLeS | 4.0560625e6 | 243 | 1852544 | 6 | 4.1154e-01 | true | ok | NaN | NaN | first\_order |
| 2048 | Ipopt | 2.3516354e7 | 563 | 971296 | 5 | 4.1154e-01 | true | ok | NaN | NaN | first\_order |
| 2048 | JSOSolvers (tron) | 3.7885959e7 | 782 | 157296 | 24 | 4.1154e-01 | false | not_converged | NaN | NaN | small\_step; cost test passes |
| 2048 | JSOSolvers (trunk) | 4.301479e6 | 115 | 103392 | 5 | 4.1154e-01 | true | ok | NaN | NaN | first\_order |
| 2048 | LeastSquaresOptim (Dogleg) | 414604.0 | 90 | 36528 | 5 | 4.1154e-01 | true | ok | NaN | NaN | converged |
| 2048 | LeastSquaresOptim (LM) | 554854.5 | 49 | 34688 | 7 | 4.1154e-01 | true | ok | NaN | NaN | converged |
| 2048 | MadNLP | 6.278333e6 | 526 | 31504 | 6 | 4.1154e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2048 | NonlinearSolve (LM) | 6.5507915e6 | 1454 | 5208208 | 116 | 4.1154e-01 | true | ok | NaN | NaN | StalledSuccess |
| 2048 | NonlinearSolve (TrustRegion) | 2.7605e6 | 1455 | 7643280 | 9 | 4.1154e-01 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 2048 | Optim (Newton) | 574479.5 | 116 | 4816 | 6 | 4.1154e-01 | true | ok | NaN | NaN | converged |
| 2048 | Optim (NewtonTrustRegion) | 449792.0 | 220 | 15632 | 5 | 4.1154e-01 | true | ok | NaN | NaN | converged |
| 2048 | SecondOrderOptimization | 41833.5 | 42 | 2832 | 5 | 4.1154e-01 | true | ok | NaN | NaN | rel\_dcost |
| 4096 | CaNNOLeS | 9.7132915e6 | 243 | 3650624 | 5 | 8.3061e-01 | true | ok | NaN | NaN | first\_order |
| 4096 | Ipopt | 5.2829917e7 | 567 | 2047584 | 5 | 8.3061e-01 | true | ok | NaN | NaN | first\_order |
| 4096 | JSOSolvers (tron) | 1.3201475e8 | 822 | 273744 | 28 | 8.3061e-01 | false | not_converged | NaN | NaN | small\_step; cost test passes |
| 4096 | JSOSolvers (trunk) | 4.14103333e8 | 3301 | 360672 | 330 | 8.3061e-01 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 4096 | LeastSquaresOptim (Dogleg) | 821104.5 | 90 | 69296 | 5 | 8.3061e-01 | true | ok | NaN | NaN | converged |
| 4096 | LeastSquaresOptim (LM) | 1.1097085e6 | 49 | 67456 | 7 | 8.3061e-01 | true | ok | NaN | NaN | converged |
| 4096 | MadNLP | 2.2254646e7 | 534 | 31664 | 7 | 8.3061e-01 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4096 | NonlinearSolve (LM) | 1.22959375e7 | 1465 | 12323424 | 117 | 8.3061e-01 | true | ok | NaN | NaN | StalledSuccess |
| 4096 | NonlinearSolve (TrustRegion) | 3.323833e6 | 905 | 7416256 | 7 | 8.3061e-01 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 4096 | Optim (Newton) | 963729.0 | 103 | 4400 | 5 | 8.3061e-01 | true | ok | NaN | NaN | converged |
| 4096 | Optim (NewtonTrustRegion) | 880604.0 | 220 | 15632 | 5 | 8.3061e-01 | true | ok | NaN | NaN | converged |
| 4096 | SecondOrderOptimization | 65708.0 | 42 | 2832 | 5 | 8.3061e-01 | true | ok | NaN | NaN | rel\_dcost |
| 8192 | CaNNOLeS | 3.037e7 | 247 | 6812864 | 6 | 1.6555e+00 | true | ok | NaN | NaN | first\_order |
| 8192 | Ipopt | 1.26920083e8 | 571 | 3872800 | 5 | 1.6555e+00 | true | ok | NaN | NaN | first\_order |
| 8192 | JSOSolvers (tron) | 1.055668955e8 | 252 | 470880 | 7 | 1.6555e+00 | true | ok | NaN | NaN | first\_order |
| 8192 | JSOSolvers (trunk) | 1.629169333e9 | 3303 | 557360 | 331 | 1.6555e+00 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 8192 | LeastSquaresOptim (Dogleg) | 1.6148545e6 | 90 | 134832 | 5 | 1.6555e+00 | true | ok | NaN | NaN | converged |
| 8192 | LeastSquaresOptim (LM) | 2.1785835e6 | 49 | 132992 | 7 | 1.6555e+00 | true | ok | NaN | NaN | converged |
| 8192 | MadNLP | 6.6495584e7 | 534 | 31664 | 7 | 1.6555e+00 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8192 | NonlinearSolve (LM) | 2.4150791e7 | 1465 | 20646496 | 117 | 1.6555e+00 | true | ok | NaN | NaN | StalledSuccess |
| 8192 | NonlinearSolve (TrustRegion) | 9.458458e6 | 949 | 13416544 | 8 | 1.6555e+00 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 8192 | Optim (Newton) | 1.436396e6 | 116 | 4816 | 6 | 1.6555e+00 | true | ok | NaN | NaN | converged |
| 8192 | Optim (NewtonTrustRegion) | 885541.5 | 193 | 13456 | 4 | 1.6555e+00 | true | ok | NaN | NaN | converged |
| 8192 | SecondOrderOptimization | 124979.5 | 42 | 2832 | 5 | 1.6555e+00 | true | ok | NaN | NaN | rel\_dcost |
| 16384 | CaNNOLeS | 8.1728791e7 | 249 | 13153504 | 6 | 3.3011e+00 | true | ok | NaN | NaN | first\_order |
| 16384 | Ipopt | 2.03571275e9 | 587 | 7541472 | 5 | 3.3011e+00 | true | ok | NaN | NaN | first\_order |
| 16384 | JSOSolvers (tron) | 1.387706417e9 | 796 | 960624 | 25 | 3.3011e+00 | false | not_converged | NaN | NaN | small\_step; cost test passes |
| 16384 | JSOSolvers (trunk) | 4.256821834e9 | 3226 | 946896 | 320 | 3.3011e+00 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 16384 | LeastSquaresOptim (Dogleg) | 3.460208e6 | 90 | 265904 | 5 | 3.3011e+00 | true | ok | NaN | NaN | converged |
| 16384 | LeastSquaresOptim (LM) | 3.3918955e6 | 49 | 264064 | 7 | 3.3011e+00 | true | ok | NaN | NaN | converged |
| 16384 | MadNLP | 2.29410875e8 | 572 | 32304 | 8 | 3.3011e+00 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16384 | NonlinearSolve (LM) | 5.0423583e7 | 1454 | 36997264 | 116 | 3.3011e+00 | true | ok | NaN | NaN | StalledSuccess |
| 16384 | NonlinearSolve (TrustRegion) | 1.5849792e7 | 905 | 23538112 | 8 | 3.3011e+00 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 16384 | Optim (Newton) | 4.561167e6 | 136 | 5328 | 6 | 3.3011e+00 | true | ok | NaN | NaN | converged |
| 16384 | Optim (NewtonTrustRegion) | 2.437042e6 | 193 | 13456 | 4 | 3.3011e+00 | true | ok | NaN | NaN | converged |
| 16384 | SecondOrderOptimization | 398562.5 | 42 | 2832 | 5 | 3.3011e+00 | true | ok | NaN | NaN | rel\_dcost |
| 32768 | CaNNOLeS | 1.765669785e8 | 251 | 25818368 | 6 | 6.5496e+00 | true | ok | NaN | NaN | first\_order |
| 32768 | Ipopt | 2.422444583e9 | 591 | 14860064 | 5 | 6.5496e+00 | true | ok | NaN | NaN | first\_order |
| 32768 | JSOSolvers (tron) | 3.331810958e9 | 748 | 1875824 | 24 | 6.5496e+00 | false | not_converged | NaN | NaN | small\_step; cost test passes |
| 32768 | JSOSolvers (trunk) | 1.3002431792e10 | 3238 | 1733904 | 321 | 6.5496e+00 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 32768 | LeastSquaresOptim (Dogleg) | 4.860521e6 | 90 | 528048 | 5 | 6.5496e+00 | true | ok | NaN | NaN | converged |
| 32768 | LeastSquaresOptim (LM) | 6.089104e6 | 49 | 526208 | 7 | 6.5496e+00 | true | ok | NaN | NaN | converged |
| 32768 | MadNLP | 4.7820275e8 | 534 | 31664 | 7 | 6.5496e+00 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32768 | NonlinearSolve (LM) | 1.00420479e8 | 1465 | 70584928 | 117 | 6.5496e+00 | true | ok | NaN | NaN | StalledSuccess |
| 32768 | NonlinearSolve (TrustRegion) | 5.2480416e7 | 1543 | 76922320 | 9 | 6.5496e+00 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 32768 | Optim (Newton) | 6.197021e6 | 116 | 4816 | 6 | 6.5496e+00 | true | ok | NaN | NaN | converged |
| 32768 | Optim (NewtonTrustRegion) | 4.916625e6 | 193 | 13456 | 4 | 6.5496e+00 | true | ok | NaN | NaN | converged |
| 32768 | SecondOrderOptimization | 488458.5 | 42 | 2832 | 5 | 6.5496e+00 | true | ok | NaN | NaN | rel\_dcost |
| 65536 | CaNNOLeS | 3.570795e8 | 255 | 56489280 | 6 | 1.3174e+01 | true | ok | NaN | NaN | first\_order |
| 65536 | Ipopt | 2.920246375e9 | 597 | 34822016 | 5 | 1.3174e+01 | true | ok | NaN | NaN | first\_order |
| 65536 | JSOSolvers (tron) | 5.815938e9 | 703 | 3708672 | 20 | 1.3174e+01 | false | not_converged | NaN | NaN | small\_step; cost test passes |
| 65536 | JSOSolvers (trunk) | 2.619534275e10 | 3222 | 3306000 | 317 | 1.3174e+01 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 65536 | LeastSquaresOptim (Dogleg) | 9.3545625e6 | 90 | 1052336 | 5 | 1.3174e+01 | true | ok | NaN | NaN | converged |
| 65536 | LeastSquaresOptim (LM) | 1.26944375e7 | 49 | 1050496 | 7 | 1.3174e+01 | true | ok | NaN | NaN | converged |
| 65536 | MadNLP | 6.017161459e9 | 1302 | 44144 | 12 | 1.3174e+01 | false | not_converged | NaN | NaN | SEARCH\_DIRECTION\_BECOMES\_TOO\_SMALL; cost test passes |
| 65536 | NonlinearSolve (LM) | 2.00531208e8 | 1465 | 137169504 | 117 | 1.3174e+01 | true | ok | NaN | NaN | StalledSuccess |
| 65536 | NonlinearSolve (TrustRegion) | 1.2952e8 | 1719 | 167508048 | 15 | 1.3174e+01 | false | not_converged | NaN | NaN | ShrinkThresholdExceeded; cost test passes |
| 65536 | Optim (Newton) | 1.23804165e7 | 116 | 4816 | 6 | 1.3174e+01 | true | ok | NaN | NaN | converged |
| 65536 | Optim (NewtonTrustRegion) | 7.924917e6 | 193 | 13456 | 4 | 1.3174e+01 | true | ok | NaN | NaN | converged |
| 65536 | SecondOrderOptimization | 961958.0 | 42 | 2832 | 5 | 1.3174e+01 | true | ok | NaN | NaN | rel\_dcost |

---

## Linear Solve Followed

What each row other than SecondOrderOptimization's ran of the case's recommended linear solve: the package's option where it offers one, else its default.

| Size | Row | Linear Solve |
|:---|:---|:---|
| 64 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 64 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 64 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 64 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 64 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 64 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 64 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 64 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 64 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 64 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 64 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 128 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 128 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 128 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 128 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 128 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 128 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 128 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 128 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 128 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 128 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 128 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 256 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 256 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 256 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 256 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 256 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 256 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 256 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 256 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 256 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 256 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 256 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 512 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 512 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 512 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 512 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 512 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 512 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 512 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 512 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 512 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 512 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 512 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1024 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1024 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1024 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1024 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1024 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 1024 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 1024 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 1024 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 1024 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 1024 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1024 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2048 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 2048 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 2048 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 2048 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 2048 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 2048 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 2048 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 2048 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 2048 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 2048 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2048 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4096 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 4096 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 4096 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 4096 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 4096 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 4096 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 4096 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 4096 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 4096 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 4096 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4096 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8192 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 8192 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 8192 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 8192 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 8192 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 8192 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 8192 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 8192 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 8192 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 8192 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8192 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 16384 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 16384 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 16384 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 16384 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 16384 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 16384 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 16384 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 16384 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 16384 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 16384 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 16384 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32768 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 32768 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 32768 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 32768 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 32768 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 32768 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 32768 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 32768 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 32768 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 32768 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32768 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 65536 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 65536 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 65536 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 65536 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 65536 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 65536 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 65536 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 65536 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 65536 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 65536 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 65536 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
