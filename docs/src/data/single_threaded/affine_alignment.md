# Benchmark Results: Dense Affine Alignment

- **Category**: small_dense
- **Scaling Metric**: Dimension n
- **Optimizer Target Model**: Standalone
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-08T10:39:40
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
| 1 | JuMP | 709.0 | 2 | 32 | 2084.0 | 5 | 128 |
| 1 | NLLSModel | 87.22568093385215 | 1 | 16 | 147.92142857142858 | 1 | 32 |
| 1 | Standalone | 86.336 | 1 | 16 | 294.265625 | 1 | 32 |
| 2 | JuMP | 662.5 | 2 | 32 | 5343.75 | 5 | 128 |
| 2 | NLLSModel | 130.73544973544975 | 1 | 16 | 377.27272727272725 | 1 | 32 |
| 2 | Standalone | 132.03125 | 1 | 16 | 594.3529411764706 | 1 | 32 |
| 3 | JuMP | 683.3333333333334 | 2 | 32 | 30458.0 | 5 | 128 |
| 3 | NLLSModel | 206.35238095238094 | 1 | 16 | 1116.2105263157894 | 1 | 32 |
| 3 | Standalone | 214.35051546391753 | 1 | 16 | 1425.5714285714287 | 1 | 32 |
| 4 | JuMP | 676.4 | 2 | 32 | 64083.0 | 5 | 128 |
| 4 | NLLSModel | 314.3939393939394 | 1 | 16 | 2970.285714285714 | 1 | 32 |
| 4 | Standalone | 323.0983606557377 | 1 | 16 | 3238.0 | 1 | 32 |
| 6 | JuMP | 732.1428571428571 | 2 | 32 | 441917.0 | 5 | 128 |
| 6 | NLLSModel | 744.0357142857143 | 1 | 16 | 16583.0 | 1 | 32 |
| 6 | Standalone | 757.7037037037037 | 1 | 16 | 16459.0 | 1 | 32 |
| 8 | JuMP | 708.3333333333334 | 2 | 32 | 1.553375e6 | 5 | 128 |
| 8 | NLLSModel | 1131.578947368421 | 1 | 16 | 69958.0 | 1 | 32 |
| 8 | Standalone | 1103.0526315789473 | 1 | 16 | 56667.0 | 1 | 32 |
| 12 | JuMP | 731.4814814814815 | 2 | 32 | 1.1684208e7 | 5 | 128 |
| 12 | NLLSModel | 3757.0 | 1 | 16 | 608875.0 | 1 | 32 |
| 12 | Standalone | 3770.8333333333335 | 1 | 16 | 418334.0 | 1 | 32 |
| 16 | JuMP | 836.68 | 2 | 32 | 5.7011542e7 | 5 | 128 |
| 16 | NLLSModel | 7805.666666666667 | 1 | 16 | 3.219834e6 | 1 | 32 |
| 16 | Standalone | 7902.666666666667 | 1 | 16 | 1.9485e6 | 1 | 32 |
| 20 | NLLSModel | 15959.0 | 1 | 16 | 1.0679208e7 | 1 | 32 |
| 20 | Standalone | 16167.0 | 1 | 16 | 6.697333e6 | 1 | 32 |
| 24 | NLLSModel | 27750.0 | 1 | 16 | 4.3332416e7 | 1 | 32 |
| 24 | Standalone | 27708.0 | 1 | 16 | 1.9343583e7 | 1 | 32 |
| 28 | NLLSModel | 48834.0 | 1 | 16 | 1.1590125e8 | 1 | 32 |
| 28 | Standalone | 48292.0 | 1 | 16 | 4.7283583e7 | 1 | 32 |
| 32 | NLLSModel | 66417.0 | 1 | 16 | 2.96991125e8 | 1 | 32 |
| 32 | Standalone | 67416.0 | 1 | 16 | 1.30005292e8 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 1 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 4.8667e-5 |
| 2 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 0.000105166 |
| 3 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 1.6583e-5 |
| 4 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.016852583 |
| 6 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.000197458 |
| 8 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.000256458 |
| 12 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.001758375 |
| 16 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.008857708 |
| 20 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.029067042 |
| 24 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.104507792 |
| 28 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.279978958 |
| 32 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.675830875 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 1 | CaNNOLeS | 16146.0 | 170 | 9968 | 1 | 2.9582e-31 | true | ok | NaN | NaN | first\_order |
| 1 | Ipopt | 440541.0 | 286 | 14080 | 1 | 2.4652e-32 | true | ok | NaN | NaN | first\_order |
| 1 | JSOSolvers (tron) | 10500.0 | 134 | 7024 | 1 | 2.4652e-32 | true | ok | NaN | NaN | first\_order |
| 1 | JSOSolvers (trunk) | 5542.0 | 68 | 3376 | 1 | 5.9165e-31 | true | ok | NaN | NaN | first\_order |
| 1 | LeastSquaresOptim (Dogleg) | 3084.0 | 49 | 2224 | 2 | 2.4652e-32 | true | ok | NaN | NaN | converged |
| 1 | LeastSquaresOptim (LM) | 5000.0 | 43 | 1824 | 6 | 6.0461e-27 | true | ok | NaN | NaN | converged |
| 1 | MadNLP | 256979.0 | 426 | 29344 | 1 | 2.4652e-32 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1 | NonlinearSolve (LM) | 30958.0 | 238 | 18512 | 8 | 1.4046e-27 | true | ok | NaN | NaN | Success |
| 1 | NonlinearSolve (TrustRegion) | 19375.0 | 83 | 153904 | 3 | 2.9582e-31 | true | ok | NaN | NaN | Success |
| 1 | Optim (Newton) | 4729.5 | 51 | 2672 | 1 | 2.4652e-32 | true | ok | NaN | NaN | converged |
| 1 | Optim (NewtonTrustRegion) | 5000.0 | 61 | 3792 | 1 | 2.4652e-32 | true | ok | NaN | NaN | converged |
| 1 | SecondOrderOptimization | 2021.0 | 47 | 2576 | 1 | 2.4652e-32 | true | ok | NaN | NaN | grad\_tol |
| 2 | CaNNOLeS | 41458.5 | 177 | 30208 | 3 | 1.5681e-21 | true | ok | NaN | NaN | first\_order |
| 2 | Ipopt | 735187.5 | 400 | 26064 | 3 | 1.7745e-21 | true | ok | NaN | NaN | first\_order |
| 2 | JSOSolvers (tron) | 82521.0 | 183 | 10624 | 4 | 3.9099e-17 | true | ok | NaN | NaN | small\_residual |
| 2 | JSOSolvers (trunk) | 74896.0 | 117 | 6656 | 5 | 1.8468e-26 | true | ok | NaN | NaN | first\_order |
| 2 | LeastSquaresOptim (Dogleg) | 8083.0 | 75 | 4448 | 4 | 1.2819e-30 | true | ok | NaN | NaN | converged |
| 2 | LeastSquaresOptim (LM) | 8542.0 | 43 | 2352 | 6 | 7.7875e-26 | true | ok | NaN | NaN | converged |
| 2 | MadNLP | 287896.5 | 442 | 32960 | 3 | 5.1040e-21 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2 | NonlinearSolve (LM) | 50000.5 | 238 | 30384 | 8 | 3.0007e-26 | true | ok | NaN | NaN | Success |
| 2 | NonlinearSolve (TrustRegion) | 29666.5 | 123 | 267440 | 5 | 1.6763e-30 | true | ok | NaN | NaN | Success |
| 2 | Optim (Newton) | 10562.0 | 77 | 4304 | 3 | 1.5681e-21 | true | ok | NaN | NaN | converged |
| 2 | Optim (NewtonTrustRegion) | 22542.0 | 115 | 14832 | 3 | 1.5681e-21 | true | ok | NaN | NaN | converged |
| 2 | SecondOrderOptimization | 4583.5 | 47 | 4320 | 3 | 1.5681e-21 | true | ok | NaN | NaN | grad\_tol |
| 3 | CaNNOLeS | 123521.0 | 196 | 98368 | 3 | 4.0027e-20 | true | ok | NaN | NaN | first\_order |
| 3 | Ipopt | 1.292479e6 | 403 | 44224 | 3 | 2.9303e-19 | true | ok | NaN | NaN | first\_order |
| 3 | JSOSolvers (tron) | 870062.5 | 374 | 21904 | 6 | 1.3728e-17 | true | ok | NaN | NaN | small\_residual |
| 3 | JSOSolvers (trunk) | 5.6077875e7 | 37337 | 2104576 | 5 | 3.2338e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 3 | LeastSquaresOptim (Dogleg) | 14542.0 | 75 | 6864 | 4 | 4.5360e-30 | true | ok | NaN | NaN | converged |
| 3 | LeastSquaresOptim (LM) | 16291.5 | 43 | 3712 | 6 | 4.6109e-25 | true | ok | NaN | NaN | converged |
| 3 | MadNLP | 372416.5 | 442 | 42304 | 3 | 5.8727e-20 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 3 | NonlinearSolve (LM) | 103938.0 | 251 | 70688 | 9 | 1.0401e-26 | true | ok | NaN | NaN | Success |
| 3 | NonlinearSolve (TrustRegion) | 53000.0 | 134 | 295664 | 5 | 5.4234e-30 | true | ok | NaN | NaN | Success |
| 3 | Optim (Newton) | 15604.0 | 77 | 6560 | 3 | 4.0026e-20 | true | ok | NaN | NaN | converged |
| 3 | Optim (NewtonTrustRegion) | 52146.0 | 118 | 32208 | 3 | 4.0027e-20 | true | ok | NaN | NaN | converged |
| 3 | SecondOrderOptimization | 9708.5 | 47 | 9456 | 3 | 4.0027e-20 | true | ok | NaN | NaN | grad\_tol |
| 4 | CaNNOLeS | 303520.5 | 206 | 262160 | 3 | 1.3283e-17 | true | ok | NaN | NaN | first\_order |
| 4 | Ipopt | 4.0506665e6 | 460 | 80880 | 4 | 2.0539e-27 | true | ok | NaN | NaN | first\_order |
| 4 | JSOSolvers (tron) | 2.6593535e6 | 406 | 26048 | 5 | 2.6585e-17 | true | ok | NaN | NaN | small\_residual |
| 4 | JSOSolvers (trunk) | 1.0365e6 | 421 | 30832 | 6 | 5.1931e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 4 | LeastSquaresOptim (Dogleg) | 29542.0 | 76 | 11248 | 4 | 1.2720e-29 | true | ok | NaN | NaN | converged |
| 4 | LeastSquaresOptim (LM) | 40125.0 | 48 | 6752 | 7 | 8.9717e-27 | true | ok | NaN | NaN | converged |
| 4 | MadNLP | 641750.0 | 451 | 63664 | 4 | 1.6731e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4 | NonlinearSolve (LM) | 889000.0 | 1313 | 960048 | 116 | 6.1913e-26 | true | ok | NaN | NaN | StalledSuccess |
| 4 | NonlinearSolve (TrustRegion) | 84708.5 | 221 | 139408 | 11 | 9.9594e-30 | true | ok | NaN | NaN | Success |
| 4 | Optim (Newton) | 34458.0 | 92 | 12240 | 4 | 1.2622e-29 | true | ok | NaN | NaN | converged |
| 4 | Optim (NewtonTrustRegion) | 159958.5 | 159 | 86736 | 4 | 1.0255e-29 | true | ok | NaN | NaN | converged |
| 4 | SecondOrderOptimization | 83791.5 | 760 | 82400 | 4 | 1.4594e-29 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 6 | CaNNOLeS | 1.579292e6 | 210 | 1294096 | 3 | 2.8826e-17 | true | ok | NaN | NaN | first\_order |
| 6 | Ipopt | 3.64939795e7 | 468 | 293840 | 4 | 1.4594e-28 | true | ok | NaN | NaN | first\_order |
| 6 | JSOSolvers (tron) | 4.563146e6 | 231 | 25776 | 4 | 2.4899e-17 | true | ok | NaN | NaN | small\_residual |
| 6 | JSOSolvers (trunk) | 3.7296255e6 | 149 | 17888 | 6 | 2.6670e-18 | true | ok | NaN | NaN | first\_order |
| 6 | LeastSquaresOptim (Dogleg) | 119333.5 | 76 | 27696 | 4 | 3.5104e-29 | true | ok | NaN | NaN | converged |
| 6 | LeastSquaresOptim (LM) | 153749.5 | 44 | 19136 | 6 | 8.1515e-24 | true | ok | NaN | NaN | converged |
| 6 | MadNLP | 2.430729e6 | 473 | 174144 | 4 | 2.2211e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 6 | NonlinearSolve (LM) | 4.1053545e6 | 1323 | 3674064 | 117 | 1.9480e-25 | true | ok | NaN | NaN | StalledSuccess |
| 6 | NonlinearSolve (TrustRegion) | 393479.0 | 221 | 527872 | 11 | 3.1554e-29 | true | ok | NaN | NaN | Success |
| 6 | Optim (Newton) | 126458.0 | 92 | 35280 | 4 | 3.7076e-29 | true | ok | NaN | NaN | converged |
| 6 | Optim (NewtonTrustRegion) | 738020.5 | 163 | 263136 | 4 | 3.1160e-29 | true | ok | NaN | NaN | converged |
| 6 | SecondOrderOptimization | 228645.5 | 1020 | 275792 | 4 | 3.1949e-29 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 8 | CaNNOLeS | 7.298417e6 | 238 | 3701168 | 4 | 9.1902e-29 | true | ok | NaN | NaN | first\_order |
| 8 | Ipopt | 1.97922375e8 | 504 | 1005360 | 4 | 1.2038e-27 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers (tron) | 3.2204916e7 | 424 | 45152 | 5 | 6.8101e-19 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers (trunk) | 1.09558955e7 | 165 | 26176 | 7 | 3.6406e-18 | true | ok | NaN | NaN | first\_order |
| 8 | LeastSquaresOptim (Dogleg) | 389583.0 | 78 | 70384 | 4 | 1.0019e-28 | true | ok | NaN | NaN | converged |
| 8 | LeastSquaresOptim (LM) | 592166.5 | 50 | 56368 | 7 | 1.2047e-26 | true | ok | NaN | NaN | converged |
| 8 | MadNLP | 9.0891665e6 | 481 | 461072 | 5 | 9.1024e-22 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8 | NonlinearSolve (LM) | 1.32190625e7 | 1310 | 12052496 | 115 | 2.8661e-25 | true | ok | NaN | NaN | StalledSuccess |
| 8 | NonlinearSolve (TrustRegion) | 1.154521e6 | 229 | 1669248 | 11 | 1.1360e-28 | true | ok | NaN | NaN | Success |
| 8 | Optim (Newton) | 384833.5 | 92 | 107024 | 4 | 1.0334e-28 | true | ok | NaN | NaN | converged |
| 8 | Optim (NewtonTrustRegion) | 2.0020205e6 | 163 | 764640 | 4 | 1.0334e-28 | true | ok | NaN | NaN | converged |
| 8 | SecondOrderOptimization | 644270.5 | 1285 | 756720 | 4 | 9.5058e-29 | true | ok | NaN | NaN | step\_size |
| 12 | CaNNOLeS | 5.2734396e7 | 247 | 16341312 | 4 | 3.5341e-28 | true | ok | NaN | NaN | first\_order |
| 12 | Ipopt | 2.496619542e9 | 510 | 3814256 | 4 | 9.7005e-23 | true | ok | NaN | NaN | first\_order |
| 12 | JSOSolvers (tron) | 1.58063958e8 | 441 | 80816 | 5 | 4.0091e-17 | true | ok | NaN | NaN | small\_residual |
| 12 | JSOSolvers (trunk) | 6.25590625e7 | 191 | 53888 | 7 | 4.9518e-18 | true | ok | NaN | NaN | first\_order |
| 12 | LeastSquaresOptim (Dogleg) | 2.4739375e6 | 82 | 241136 | 4 | 3.2186e-28 | true | ok | NaN | NaN | converged |
| 12 | LeastSquaresOptim (LM) | 3.9598755e6 | 50 | 211440 | 7 | 9.4561e-26 | true | ok | NaN | NaN | converged |
| 12 | MadNLP | 5.0423042e7 | 473 | 1846048 | 4 | 2.0342e-21 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 12 | NonlinearSolve (LM) | 8.431975e7 | 1380 | 48978464 | 117 | 9.6982e-25 | true | ok | NaN | NaN | StalledSuccess |
| 12 | NonlinearSolve (TrustRegion) | 7.845167e6 | 229 | 6971488 | 11 | 3.1397e-28 | true | ok | NaN | NaN | Success |
| 12 | Optim (Newton) | 2.557875e6 | 92 | 408208 | 4 | 3.3605e-28 | true | ok | NaN | NaN | converged |
| 12 | Optim (NewtonTrustRegion) | 1.1809917e7 | 167 | 2845440 | 4 | 3.2974e-28 | true | ok | NaN | NaN | converged |
| 12 | SecondOrderOptimization | 3.3470205e6 | 1805 | 3391952 | 4 | 3.1554e-28 | true | ok | NaN | NaN | step\_size |
| 16 | CaNNOLeS | 2.50688417e8 | 259 | 53597184 | 4 | 7.8728e-28 | true | ok | NaN | NaN | first\_order |
| 16 | Ipopt | 1.738917025e10 | 518 | 15079440 | 4 | 8.6456e-24 | true | ok | NaN | NaN | first\_order |
| 16 | JSOSolvers (tron) | 3.078150205e8 | 333 | 118560 | 5 | 8.4470e-18 | true | ok | NaN | NaN | small\_residual |
| 16 | JSOSolvers (trunk) | 2.40296667e8 | 224 | 86928 | 7 | 2.0273e-18 | true | ok | NaN | NaN | first\_order |
| 16 | LeastSquaresOptim (Dogleg) | 1.34965835e7 | 115 | 700144 | 5 | 7.3837e-28 | true | ok | NaN | NaN | converged |
| 16 | LeastSquaresOptim (LM) | 1.69063125e7 | 52 | 629760 | 7 | 9.4720e-25 | true | ok | NaN | NaN | converged |
| 16 | MadNLP | 3.76043916e8 | 509 | 5479104 | 6 | 7.7624e-28 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16 | NonlinearSolve (LM) | 3.55017625e8 | 1542 | 146843312 | 114 | 3.1155e-23 | true | ok | NaN | NaN | StalledSuccess |
| 16 | NonlinearSolve (TrustRegion) | 2.5628084e7 | 227 | 17742864 | 8 | 2.3006e-26 | true | ok | NaN | NaN | Success |
| 16 | Optim (Newton) | 1.1991521e7 | 100 | 1237712 | 4 | 7.9990e-28 | true | ok | NaN | NaN | converged |
| 16 | Optim (NewtonTrustRegion) | 3.8401208e7 | 182 | 8370992 | 4 | 7.9833e-28 | true | ok | NaN | NaN | converged |
| 16 | SecondOrderOptimization | 1.33775e7 | 2342 | 10294496 | 4 | 7.7782e-28 | true | ok | NaN | NaN | grad\_tol |
| 20 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | LeastSquaresOptim (Dogleg) | 4.39324165e7 | 115 | 1561408 | 5 | 1.3537e-27 | true | ok | NaN | NaN | converged |
| 20 | LeastSquaresOptim (LM) | 5.74277085e7 | 52 | 1463408 | 7 | 6.3388e-24 | true | ok | NaN | NaN | converged |
| 20 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 20: its build takes over 300 s from n = 20 (decision 18) |
| 20 | NonlinearSolve (LM) | 1.174737083e9 | 1542 | 344999600 | 114 | 8.9594e-23 | true | ok | NaN | NaN | StalledSuccess |
| 20 | NonlinearSolve (TrustRegion) | 9.1869125e7 | 236 | 44862192 | 9 | 1.4625e-27 | true | ok | NaN | NaN | Success |
| 20 | Optim (Newton) | 3.74886665e7 | 100 | 2884880 | 4 | 1.5146e-27 | true | ok | NaN | NaN | converged |
| 20 | Optim (NewtonTrustRegion) | 1.0398875e8 | 182 | 19273520 | 4 | 1.5367e-27 | true | ok | NaN | NaN | converged |
| 20 | SecondOrderOptimization | 3.9141542e7 | 2862 | 24647664 | 4 | 1.5509e-27 | true | ok | NaN | NaN | grad\_tol |
| 24 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | LeastSquaresOptim (Dogleg) | 9.4623042e7 | 98 | 5557232 | 4 | 3.4868e-27 | true | ok | NaN | NaN | converged |
| 24 | LeastSquaresOptim (LM) | 1.57515417e8 | 52 | 5443920 | 7 | 2.5782e-25 | true | ok | NaN | NaN | converged |
| 24 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 24: its build takes over 300 s from n = 20 (decision 18) |
| 24 | NonlinearSolve (LM) | 3.44107525e9 | 1566 | 919960816 | 116 | 1.2102e-23 | true | ok | NaN | NaN | StalledSuccess |
| 24 | NonlinearSolve (TrustRegion) | 2.280541875e8 | 227 | 85383184 | 8 | 6.3614e-27 | true | ok | NaN | NaN | Success |
| 24 | Optim (Newton) | 1.062448755e8 | 100 | 10827728 | 4 | 3.3811e-27 | true | ok | NaN | NaN | converged |
| 24 | Optim (NewtonTrustRegion) | 2.935817085e8 | 182 | 38461744 | 4 | 3.4536e-27 | true | ok | NaN | NaN | converged |
| 24 | SecondOrderOptimization | 1.052840625e8 | 3380 | 55326944 | 4 | 3.3195e-27 | true | ok | NaN | NaN | step\_size |
| 28 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | LeastSquaresOptim (Dogleg) | 2.86542042e8 | 115 | 5659184 | 5 | 5.5015e-27 | true | ok | NaN | NaN | converged |
| 28 | LeastSquaresOptim (LM) | 3.80395542e8 | 52 | 5464512 | 7 | 1.9832e-23 | true | ok | NaN | NaN | converged |
| 28 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 28: its build takes over 300 s from n = 20 (decision 18) |
| 28 | NonlinearSolve (LM) | 7.780717e9 | 1542 | 1278597808 | 114 | 4.2577e-23 | true | ok | NaN | NaN | StalledSuccess |
| 28 | NonlinearSolve (TrustRegion) | 6.001362915e8 | 236 | 167077104 | 9 | 6.0379e-27 | true | ok | NaN | NaN | Success |
| 28 | Optim (Newton) | 2.71301625e8 | 100 | 10615824 | 4 | 6.5870e-27 | true | ok | NaN | NaN | converged |
| 28 | Optim (NewtonTrustRegion) | 6.29284875e8 | 182 | 71194928 | 4 | 6.3914e-27 | true | ok | NaN | NaN | converged |
| 28 | SecondOrderOptimization | 2.506233335e8 | 3902 | 92479344 | 4 | 6.4750e-27 | true | ok | NaN | NaN | grad\_tol |
| 32 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | Ipopt | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | LeastSquaresOptim (Dogleg) | 7.17826146e8 | 115 | 9295568 | 5 | 1.0530e-26 | true | ok | NaN | NaN | converged |
| 32 | LeastSquaresOptim (LM) | 9.515384165e8 | 52 | 9018016 | 7 | 9.4127e-23 | true | ok | NaN | NaN | converged |
| 32 | MadNLP | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | the JuMP model is not built at n = 32: its build takes over 300 s from n = 20 (decision 18) |
| 32 | NonlinearSolve (LM) | 1.7295829958e10 | 1542 | 2160329392 | 114 | 1.4478e-22 | true | ok | NaN | NaN | StalledSuccess |
| 32 | NonlinearSolve (TrustRegion) | 1.2970445e9 | 236 | 282953968 | 9 | 1.0410e-26 | true | ok | NaN | NaN | Success |
| 32 | Optim (Newton) | 6.63522083e8 | 100 | 17948432 | 4 | 1.1259e-26 | true | ok | NaN | NaN | converged |
| 32 | Optim (NewtonTrustRegion) | 1.458995958e9 | 182 | 117894448 | 4 | 1.1249e-26 | true | ok | NaN | NaN | converged |
| 32 | SecondOrderOptimization | 5.940143125e8 | 4422 | 165687776 | 4 | 1.1667e-26 | true | ok | NaN | NaN | grad\_tol |

---

## Linear Solve Followed

What each row other than SecondOrderOptimization's ran of the case's recommended linear solve: the package's option where it offers one, else its default.

| Size | Row | Linear Solve |
|:---|:---|:---|
| 1 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 1 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 1 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 1 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 1 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 1 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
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
| 4 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 4 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 4 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 6 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 6 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 6 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 6 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 6 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 6 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 6 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 6 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 6 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 6 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 6 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 8 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 8 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 8 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 8 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 8 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 8 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 8 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 8 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 8 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 12 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 12 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 12 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 12 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 12 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 12 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 12 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 12 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 12 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 12 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 12 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 16 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 16 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 16 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 16 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 16 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 16 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 16 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 16 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 16 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 16 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 16 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 20 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 20 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 20 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 20 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 20 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 20 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 24 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 24 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 24 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 24 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 24 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 24 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 28 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 28 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 28 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 28 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 28 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 28 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 32 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 32 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 32 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 32 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
