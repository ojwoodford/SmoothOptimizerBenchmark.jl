# Benchmark Results: 1D ODE Boundary Value Problem

- **Category**: large_sparse
- **Scaling Metric**: Grid Points N
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T17:16:56
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=8, Julia threads=8, BLAS threads=8
- **Git Commit**: 31c7131
- **Dependency Commits**: BlockLinearSystems f7c3531, DampedLinearSolve 8dee976, NLLSModel a69374d, OptimizationVariableInterface cd7c159, SecondOrderOptimization 259dd69

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 32 | JuMP | 6677.25 | 2 | 32 | 15041.0 | 5 | 128 |
| 32 | NLLSModel (Sparse) | 306.31081081081084 | 1 | 16 | 1446.4285714285713 | 1 | 32 |
| 32 | Standalone (Sparse) | 299.02941176470586 | 1 | 16 | 2958.4285714285716 | 20 | 7856 |
| 64 | JuMP | 13125.0 | 2 | 32 | 30000.0 | 5 | 128 |
| 64 | NLLSModel (Sparse) | 439.2291666666667 | 1 | 16 | 3958.3333333333335 | 1 | 64 |
| 64 | Standalone (Sparse) | 450.75 | 1 | 16 | 4833.2 | 20 | 17200 |
| 128 | JuMP | 25042.0 | 2 | 32 | 60500.0 | 5 | 128 |
| 128 | NLLSModel (Sparse) | 739.5714285714286 | 1 | 16 | 7569.666666666667 | 1 | 64 |
| 128 | Standalone (Sparse) | 790.1111111111111 | 1 | 16 | 9458.0 | 22 | 33584 |
| 256 | JuMP | 50500.0 | 2 | 32 | 120875.0 | 5 | 128 |
| 256 | NLLSModel (Sparse) | 833.304347826087 | 1 | 16 | 15875.0 | 1 | 64 |
| 256 | Standalone (Sparse) | 1434.5 | 1 | 16 | 17625.0 | 24 | 67440 |
| 512 | JuMP | 101333.0 | 2 | 32 | 239875.0 | 5 | 128 |
| 512 | NLLSModel (Sparse) | 923.9130434782609 | 1 | 16 | 29875.0 | 1 | 64 |
| 512 | Standalone (Sparse) | 2744.875 | 1 | 16 | 33667.0 | 24 | 134256 |
| 1024 | JuMP | 197791.0 | 2 | 32 | 490667.0 | 5 | 128 |
| 1024 | NLLSModel (Sparse) | 3650.6153846153848 | 1 | 16 | 26167.0 | 1 | 64 |
| 1024 | Standalone (Sparse) | 5541.75 | 1 | 16 | 65834.0 | 24 | 267920 |
| 2048 | JuMP | 432417.0 | 2 | 32 | 1.197583e6 | 5 | 128 |
| 2048 | NLLSModel (Sparse) | 2190.4285714285716 | 1 | 16 | 55125.0 | 1 | 64 |
| 2048 | Standalone (Sparse) | 11042.0 | 1 | 16 | 130916.0 | 25 | 502384 |
| 4096 | JuMP | 1.295292e6 | 2 | 32 | 4.072792e6 | 5 | 128 |
| 4096 | NLLSModel (Sparse) | 12709.0 | 1 | 16 | 84625.0 | 1 | 64 |
| 4096 | Standalone (Sparse) | 22042.0 | 1 | 16 | 259958.0 | 25 | 1020528 |
| 8192 | JuMP | 4.570541e6 | 2 | 32 | 1.484425e7 | 5 | 128 |
| 8192 | NLLSModel (Sparse) | 6083.0 | 1 | 16 | 175209.0 | 1 | 64 |
| 8192 | Standalone (Sparse) | 44625.0 | 1 | 16 | 513458.0 | 25 | 2007664 |
| 16384 | JuMP | 1.1029625e7 | 2 | 32 | 3.1691167e7 | 5 | 128 |
| 16384 | NLLSModel (Sparse) | 11084.0 | 1 | 16 | 312375.0 | 1 | 64 |
| 16384 | Standalone (Sparse) | 89250.0 | 1 | 16 | 1.107041e6 | 25 | 3981936 |
| 32768 | JuMP | 2.5005958e7 | 2 | 32 | 7.513475e7 | 5 | 128 |
| 32768 | NLLSModel (Sparse) | 21583.0 | 1 | 16 | 653959.0 | 1 | 64 |
| 32768 | Standalone (Sparse) | 177709.0 | 1 | 16 | 2.113833e6 | 25 | 7897712 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 32 | hessian | none | dense | cholesky | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_newton | 6.3584e-5 |
| 64 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.02141875 |
| 128 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.000118292 |
| 256 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.000231917 |
| 512 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.000319416 |
| 1024 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.02595775 |
| 2048 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.030460042 |
| 4096 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.002083833 |
| 8192 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.003774458 |
| 16384 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.007527792 |
| 32768 | hessian | none | sparse | ldl | newton | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_newton | 0.016063042 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 32 | CaNNOLeS | 54062.5 | 180 | 48880 | 3 | 1.8561e-18 | true | ok | NaN | NaN | first\_order |
| 32 | Ipopt | 710312.0 | 400 | 33392 | 3 | 1.8561e-18 | true | ok | NaN | NaN | first\_order |
| 32 | JSOSolvers (tron) | 697042.0 | 643 | 37376 | 5 | 1.8772e-17 | true | ok | NaN | NaN | small\_residual |
| 32 | JSOSolvers (trunk) | 289770.5 | 277 | 17392 | 4 | 6.2913e-23 | true | ok | NaN | NaN | first\_order |
| 32 | LeastSquaresOptim (Dogleg) | 170542.0 | 123 | 20224 | 11 | 5.5649e-16 | true | ok | NaN | NaN | converged |
| 32 | LeastSquaresOptim (LM) | 393958.0 | 208 | 34320 | 22 | 2.7791e-15 | true | ok | NaN | NaN | converged |
| 32 | MadNLP | 353479.5 | 451 | 55904 | 4 | 6.1905e-27 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32 | NonlinearSolve (LM) | 5.687792e6 | 12646 | 4220352 | 135 | 1.8657e-24 | true | ok | NaN | NaN | StalledSuccess |
| 32 | NonlinearSolve (TrustRegion) | 484021.0 | 1202 | 405296 | 10 | 3.1256e-28 | true | ok | NaN | NaN | Success |
| 32 | Optim (Newton) | 94875.0 | 351 | 103856 | 3 | 1.8561e-18 | true | ok | NaN | NaN | converged |
| 32 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 32 | SecondOrderOptimization | 27271.0 | 148 | 55632 | 3 | 1.8561e-18 | true | ok | NaN | NaN | grad\_tol |
| 64 | CaNNOLeS | 128708.5 | 196 | 97104 | 4 | 2.3437e-28 | true | ok | NaN | NaN | first\_order |
| 64 | Ipopt | 923562.5 | 403 | 57792 | 3 | 1.3511e-15 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers (tron) | 3.148521e6 | 1469 | 83456 | 5 | 8.8255e-18 | true | ok | NaN | NaN | small\_residual |
| 64 | JSOSolvers (trunk) | 1.790083e6 | 1039 | 64368 | 6 | 7.3635e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 64 | LeastSquaresOptim (Dogleg) | 981604.5 | 205 | 93376 | 17 | 3.7648e-16 | true | ok | NaN | NaN | converged |
| 64 | LeastSquaresOptim (LM) | 1.6580625e6 | 295 | 128416 | 27 | 6.3401e-15 | true | ok | NaN | NaN | converged |
| 64 | MadNLP | 571541.5 | 592 | 88496 | 4 | 2.0323e-21 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 64 | NonlinearSolve (LM) | 9.673437e6 | 792 | 225168 | 132 | 3.3865e-24 | true | ok | NaN | NaN | StalledSuccess |
| 64 | NonlinearSolve (TrustRegion) | 189166.5 | 888 | 267664 | 12 | 3.3840e-28 | true | ok | NaN | NaN | Success |
| 64 | Optim (Newton) | 166063.0 | 448 | 260528 | 4 | 4.4068e-28 | true | ok | NaN | NaN | converged |
| 64 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 64 | SecondOrderOptimization | 58812.0 | 231 | 101968 | 4 | 4.2012e-28 | true | ok | NaN | NaN | step\_size |
| 128 | CaNNOLeS | 252812.5 | 219 | 175040 | 4 | 9.8822e-28 | true | ok | NaN | NaN | first\_order |
| 128 | Ipopt | 1.21425e6 | 417 | 83008 | 3 | 1.0601e-14 | true | ok | NaN | NaN | first\_order |
| 128 | JSOSolvers (tron) | 1.3646396e7 | 2701 | 156256 | 5 | 2.0747e-17 | true | ok | NaN | NaN | small\_residual |
| 128 | JSOSolvers (trunk) | 1.0260459e7 | 2251 | 131792 | 7 | 1.3410e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 128 | LeastSquaresOptim (Dogleg) | 3.801271e6 | 215 | 105744 | 18 | 4.8255e-17 | true | ok | NaN | NaN | converged |
| 128 | LeastSquaresOptim (LM) | 5.147334e6 | 322 | 180496 | 29 | 1.1654e-14 | true | ok | NaN | NaN | converged |
| 128 | MadNLP | 769229.0 | 603 | 128144 | 4 | 6.8709e-20 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 128 | NonlinearSolve (LM) | 3.6361625e7 | 812 | 503760 | 135 | 5.7843e-24 | true | ok | NaN | NaN | StalledSuccess |
| 128 | NonlinearSolve (TrustRegion) | 300125.0 | 904 | 359264 | 11 | 2.0623e-26 | true | ok | NaN | NaN | Success |
| 128 | Optim (Newton) | 251437.5 | 472 | 506576 | 4 | 1.1209e-27 | true | ok | NaN | NaN | converged |
| 128 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 128 | SecondOrderOptimization | 103375.0 | 243 | 193776 | 4 | 1.1282e-27 | true | ok | NaN | NaN | step\_size |
| 256 | CaNNOLeS | 466104.0 | 242 | 352960 | 4 | 1.7645e-27 | true | ok | NaN | NaN | first\_order |
| 256 | Ipopt | 1.868104e6 | 441 | 162080 | 3 | 3.0200e-14 | true | ok | NaN | NaN | first\_order |
| 256 | JSOSolvers (tron) | 3.75103335e7 | 3638 | 224960 | 5 | 5.2804e-17 | true | ok | NaN | NaN | small\_residual |
| 256 | JSOSolvers (trunk) | 3.2793667e7 | 3324 | 199344 | 7 | 4.1998e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 256 | LeastSquaresOptim (Dogleg) | 1.0264333e7 | 204 | 280512 | 13 | 2.4570e-18 | true | ok | NaN | NaN | converged |
| 256 | LeastSquaresOptim (LM) | 1.11308545e7 | 346 | 212272 | 30 | 1.4391e-14 | true | ok | NaN | NaN | converged |
| 256 | MadNLP | 1.228729e6 | 633 | 205088 | 4 | 2.4314e-19 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 256 | NonlinearSolve (LM) | 1.426315e8 | 863 | 1530320 | 135 | 1.4482e-23 | true | ok | NaN | NaN | StalledSuccess |
| 256 | NonlinearSolve (TrustRegion) | 559562.0 | 995 | 705504 | 13 | 2.0210e-27 | true | ok | NaN | NaN | Success |
| 256 | Optim (Newton) | 405583.5 | 500 | 1005008 | 4 | 1.4044e-27 | true | ok | NaN | NaN | converged |
| 256 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 256 | SecondOrderOptimization | 212771.0 | 288 | 383168 | 4 | 1.7321e-27 | true | ok | NaN | NaN | step\_size |
| 512 | CaNNOLeS | 923291.5 | 250 | 725824 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 512 | Ipopt | 3.4397915e6 | 443 | 327616 | 3 | 6.9397e-14 | true | ok | NaN | NaN | first\_order |
| 512 | JSOSolvers (tron) | 8.80324375e7 | 4400 | 312992 | 6 | 2.6432e-18 | true | ok | NaN | NaN | first\_order |
| 512 | JSOSolvers (trunk) | 6.9622458e7 | 3779 | 255872 | 7 | 8.8495e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 512 | LeastSquaresOptim (Dogleg) | 2.78972705e7 | 192 | 288112 | 12 | 3.0784e-23 | true | ok | NaN | NaN | converged |
| 512 | LeastSquaresOptim (LM) | 2.2153833e7 | 344 | 234192 | 30 | 2.1638e-14 | true | ok | NaN | NaN | converged |
| 512 | MadNLP | 1.9680835e6 | 645 | 363344 | 4 | 5.9223e-19 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 512 | NonlinearSolve (LM) | 5.032721045e8 | 23749 | 127759792 | 138 | 2.8773e-23 | true | ok | NaN | NaN | StalledSuccess |
| 512 | NonlinearSolve (TrustRegion) | 1.057729e6 | 1002 | 1379856 | 11 | 8.8263e-27 | true | ok | NaN | NaN | Success |
| 512 | Optim (Newton) | 717791.5 | 516 | 1995728 | 4 | 4.0048e-27 | true | ok | NaN | NaN | converged |
| 512 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 512 | SecondOrderOptimization | 359416.5 | 291 | 755968 | 4 | 3.7192e-27 | true | ok | NaN | NaN | step\_size |
| 1024 | CaNNOLeS | 1.9245e6 | 250 | 1405760 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 1024 | Ipopt | 6.125875e6 | 447 | 539680 | 3 | 1.4779e-13 | true | ok | NaN | NaN | first\_order |
| 1024 | JSOSolvers (tron) | 1.75595583e8 | 4364 | 414208 | 6 | 2.3931e-17 | true | ok | NaN | NaN | small\_residual |
| 1024 | JSOSolvers (trunk) | 1.57055541e8 | 3898 | 325168 | 8 | 3.7719e-18 | true | ok | NaN | NaN | first\_order |
| 1024 | LeastSquaresOptim (Dogleg) | 5.7592625e7 | 192 | 342128 | 12 | 4.3746e-22 | true | ok | NaN | NaN | converged |
| 1024 | LeastSquaresOptim (LM) | 4.4968708e7 | 344 | 285264 | 30 | 4.2366e-14 | true | ok | NaN | NaN | converged |
| 1024 | MadNLP | 3.6508125e6 | 645 | 677776 | 4 | 1.2904e-18 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1024 | NonlinearSolve (LM) | 1.859785667e9 | 23777 | 245170160 | 138 | 4.4891e-23 | true | ok | NaN | NaN | StalledSuccess |
| 1024 | NonlinearSolve (TrustRegion) | 4.4589795e6 | 3459 | 4059392 | 14 | 3.5630e-27 | true | ok | NaN | NaN | Success |
| 1024 | Optim (Newton) | 1.350438e6 | 516 | 4206192 | 4 | 4.5903e-27 | true | ok | NaN | NaN | converged |
| 1024 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1024 | SecondOrderOptimization | 566042.0 | 418 | 1649568 | 4 | 3.9846e-27 | true | ok | NaN | NaN | step\_size |
| 2048 | CaNNOLeS | 5.1094795e6 | 252 | 2700128 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 2048 | Ipopt | 1.32566455e7 | 451 | 1082720 | 3 | 3.0458e-13 | true | ok | NaN | NaN | first\_order |
| 2048 | JSOSolvers (tron) | 3.38848875e8 | 4152 | 609776 | 6 | 6.0630e-18 | true | ok | NaN | NaN | small\_residual |
| 2048 | JSOSolvers (trunk) | 3.19611209e8 | 3930 | 465968 | 8 | 4.3022e-18 | true | ok | NaN | NaN | first\_order |
| 2048 | LeastSquaresOptim (Dogleg) | 1.268021455e8 | 204 | 469792 | 13 | 2.2806e-24 | true | ok | NaN | NaN | converged |
| 2048 | LeastSquaresOptim (LM) | 9.8410625e7 | 343 | 387168 | 30 | 1.5557e-13 | true | ok | NaN | NaN | converged |
| 2048 | MadNLP | 9.125166e6 | 645 | 1306640 | 4 | 2.6868e-18 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2048 | NonlinearSolve (LM) | 7.184205375e9 | 23793 | 495768048 | 138 | 9.5030e-23 | true | ok | NaN | NaN | StalledSuccess |
| 2048 | NonlinearSolve (TrustRegion) | 8.448958e6 | 5814 | 7692944 | 11 | 9.6804e-27 | true | ok | NaN | NaN | Success |
| 2048 | Optim (Newton) | 2.709104e6 | 521 | 7774672 | 4 | 4.3074e-27 | true | ok | NaN | NaN | converged |
| 2048 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 2048 | SecondOrderOptimization | 1.0996665e6 | 428 | 3166832 | 4 | 4.2201e-27 | true | ok | NaN | NaN | step\_size |
| 4096 | CaNNOLeS | 1.351325e7 | 254 | 5288832 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 4096 | Ipopt | 3.2003313e7 | 455 | 2177120 | 3 | 6.1816e-13 | true | ok | NaN | NaN | first\_order |
| 4096 | JSOSolvers (tron) | 1.108927458e9 | 4596 | 1042736 | 6 | 4.4011e-18 | true | ok | NaN | NaN | small\_residual |
| 4096 | JSOSolvers (trunk) | 9.30104834e8 | 4246 | 765712 | 8 | 5.0157e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 4096 | LeastSquaresOptim (Dogleg) | 2.38993084e8 | 204 | 686112 | 13 | 2.4824e-22 | true | ok | NaN | NaN | converged |
| 4096 | LeastSquaresOptim (LM) | 1.935804165e8 | 343 | 591456 | 30 | 2.1620e-13 | true | ok | NaN | NaN | converged |
| 4096 | MadNLP | 2.26815205e7 | 645 | 2564368 | 4 | 5.4795e-18 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4096 | NonlinearSolve (LM) | 3.0046744042e10 | 874 | 291021328 | 129 | 1.8098e-22 | false | timeout | NaN | NaN | MaxTime; cost test passes |
| 4096 | NonlinearSolve (TrustRegion) | 1.8427167e7 | 10524 | 16665504 | 15 | 4.0653e-27 | true | ok | NaN | NaN | Success |
| 4096 | Optim (Newton) | 5.3031665e6 | 521 | 15960528 | 4 | 4.9230e-27 | true | ok | NaN | NaN | converged |
| 4096 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 4096 | SecondOrderOptimization | 2.1322295e6 | 428 | 6452080 | 4 | 3.8670e-27 | true | ok | NaN | NaN | step\_size |
| 8192 | CaNNOLeS | 3.2562542e7 | 256 | 10449824 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 8192 | Ipopt | 7.1804333e7 | 465 | 4332704 | 3 | 1.2453e-12 | true | ok | NaN | NaN | first\_order |
| 8192 | JSOSolvers (tron) | 4.10390025e9 | 4533 | 1863008 | 6 | 4.9132e-17 | true | ok | NaN | NaN | small\_residual |
| 8192 | JSOSolvers (trunk) | 3.711989167e9 | 4268 | 1323824 | 8 | 5.0343e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 8192 | LeastSquaresOptim (Dogleg) | 4.43193667e8 | 204 | 1119168 | 13 | 2.9846e-21 | true | ok | NaN | NaN | converged |
| 8192 | LeastSquaresOptim (LM) | 3.53682167e8 | 353 | 1007056 | 31 | 1.0752e-13 | true | ok | NaN | NaN | converged |
| 8192 | MadNLP | 6.09815625e7 | 645 | 5121072 | 4 | 1.1065e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8192 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 4096 |
| 8192 | NonlinearSolve (TrustRegion) | 4.9152417e7 | 19887 | 32830080 | 15 | 3.4781e-27 | true | ok | NaN | NaN | Success |
| 8192 | Optim (Newton) | 1.0597938e7 | 521 | 31054288 | 4 | 6.4111e-27 | true | ok | NaN | NaN | converged |
| 8192 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 8192 | SecondOrderOptimization | 4.1594165e6 | 428 | 12629392 | 4 | 4.0046e-27 | true | ok | NaN | NaN | step\_size |
| 16384 | CaNNOLeS | 7.76258745e7 | 258 | 20886464 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 16384 | Ipopt | 1.521296875e9 | 475 | 8660000 | 3 | 2.4996e-12 | true | ok | NaN | NaN | first\_order |
| 16384 | JSOSolvers (tron) | 1.344626475e10 | 4205 | 3493856 | 6 | 2.2511e-17 | true | ok | NaN | NaN | small\_residual |
| 16384 | JSOSolvers (trunk) | 1.3065725708e10 | 4296 | 2439280 | 8 | 4.1993e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 16384 | LeastSquaresOptim (Dogleg) | 1.259515959e9 | 230 | 2005456 | 14 | 6.2742e-24 | true | ok | NaN | NaN | converged |
| 16384 | LeastSquaresOptim (LM) | 1.204430125e9 | 382 | 1809872 | 31 | 1.6302e-13 | true | ok | NaN | NaN | converged |
| 16384 | MadNLP | 1.62898521e8 | 654 | 10110736 | 4 | 2.2236e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16384 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 4096 |
| 16384 | NonlinearSolve (TrustRegion) | 1.12918042e8 | 38630 | 69076160 | 16 | 3.3731e-27 | true | ok | NaN | NaN | Success |
| 16384 | Optim (Newton) | 2.7166417e7 | 548 | 61242240 | 4 | 8.5227e-27 | true | ok | NaN | NaN | converged |
| 16384 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 16384 | SecondOrderOptimization | 8.338833e6 | 429 | 24893808 | 4 | 3.9846e-27 | true | ok | NaN | NaN | step\_size |
| 32768 | CaNNOLeS | 1.5774775e8 | 260 | 42038240 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 32768 | Ipopt | 1.617488584e9 | 479 | 17298528 | 3 | 5.0083e-12 | true | ok | NaN | NaN | first\_order |
| 32768 | JSOSolvers (tron) | 3.013776375e10 | 4237 | 6788576 | 7 | 2.1721e-17 | true | ok | NaN | NaN | small\_residual |
| 32768 | JSOSolvers (trunk) | 2.8633031875e10 | 4218 | 4663760 | 8 | 1.1804e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 32768 | LeastSquaresOptim (Dogleg) | 2.620203459e9 | 230 | 3738064 | 14 | 9.4597e-22 | true | ok | NaN | NaN | converged |
| 32768 | LeastSquaresOptim (LM) | 1.610664375e9 | 382 | 3446224 | 31 | 3.0354e-13 | true | ok | NaN | NaN | converged |
| 32768 | MadNLP | 3.81326625e8 | 654 | 20090640 | 4 | 4.4577e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32768 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 4096 |
| 32768 | NonlinearSolve (TrustRegion) | 2.836405415e8 | 75988 | 136100448 | 16 | 4.7571e-27 | true | ok | NaN | NaN | Success |
| 32768 | Optim (Newton) | 4.983475e7 | 533 | 121453200 | 4 | 1.2826e-26 | true | ok | NaN | NaN | converged |
| 32768 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 32768 | SecondOrderOptimization | 2.03761255e7 | 429 | 49439088 | 4 | 4.2201e-27 | true | ok | NaN | NaN | step\_size |

---

## Linear Solve Followed

What each row other than SecondOrderOptimization's ran of the case's recommended linear solve: the package's option where it offers one, else its default.

| Size | Row | Linear Solve |
|:---|:---|:---|
| 32 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 32 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 32 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 32 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 32 | LeastSquaresOptim (Dogleg) | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 32 | LeastSquaresOptim (LM) | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 32 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 32 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 32 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 32 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 64 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 64 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 64 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 64 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 64 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 64 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 64 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 64 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 64 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 64 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 64 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 128 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 128 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 128 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 128 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 128 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 128 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 128 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 128 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 128 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 128 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 128 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 256 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 256 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 256 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 256 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 256 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 256 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 256 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 256 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 256 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 256 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 256 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 512 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 512 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 512 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 512 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 512 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 512 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 512 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 512 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 512 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 512 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 512 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1024 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1024 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1024 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1024 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1024 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 1024 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 1024 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 1024 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 1024 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 1024 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1024 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2048 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 2048 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 2048 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 2048 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 2048 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 2048 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 2048 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 2048 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 2048 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 2048 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 2048 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4096 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 4096 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 4096 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 4096 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 4096 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 4096 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 4096 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 4096 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 4096 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 4096 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4096 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8192 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 8192 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 8192 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 8192 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 8192 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 8192 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 8192 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 8192 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 8192 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 8192 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8192 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 16384 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 16384 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 16384 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 16384 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 16384 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 16384 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 16384 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 16384 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 16384 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 16384 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 16384 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32768 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 32768 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 32768 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 32768 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 32768 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 32768 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 32768 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 32768 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 32768 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 32768 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32768 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
