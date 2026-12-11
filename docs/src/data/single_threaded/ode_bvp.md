# Benchmark Results: 1D ODE Boundary Value Problem

- **Category**: large_sparse
- **Scaling Metric**: Grid Points N
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-08T11:24:45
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
| 32 | JuMP | 458.0 | 2 | 32 | 8958.0 | 5 | 128 |
| 32 | NLLSModel (Sparse) | 214.9532710280374 | 1 | 16 | 1358.3333333333333 | 1 | 32 |
| 32 | Standalone (Sparse) | 201.9591836734694 | 1 | 16 | 2738.1428571428573 | 20 | 7856 |
| 64 | JuMP | 396.27659574468083 | 2 | 32 | 17625.0 | 5 | 128 |
| 64 | NLLSModel (Sparse) | 366.6666666666667 | 1 | 16 | 2880.8571428571427 | 1 | 64 |
| 64 | Standalone (Sparse) | 366.6727272727273 | 1 | 16 | 4675.0 | 20 | 17200 |
| 128 | JuMP | 445.42857142857144 | 2 | 32 | 34791.0 | 5 | 128 |
| 128 | NLLSModel (Sparse) | 652.34375 | 1 | 16 | 5572.75 | 1 | 64 |
| 128 | Standalone (Sparse) | 670.8333333333334 | 1 | 16 | 8916.666666666666 | 22 | 33584 |
| 256 | JuMP | 498.9230769230769 | 2 | 32 | 69667.0 | 5 | 128 |
| 256 | NLLSModel (Sparse) | 1232.8823529411766 | 1 | 16 | 11041.0 | 1 | 64 |
| 256 | Standalone (Sparse) | 1352.8 | 1 | 16 | 16917.0 | 24 | 67440 |
| 512 | JuMP | 631.5 | 2 | 32 | 138417.0 | 5 | 128 |
| 512 | NLLSModel (Sparse) | 2425.8888888888887 | 1 | 16 | 22042.0 | 1 | 64 |
| 512 | Standalone (Sparse) | 2661.5 | 1 | 16 | 32417.0 | 24 | 134256 |
| 1024 | JuMP | 893.9545454545455 | 2 | 32 | 278208.0 | 5 | 128 |
| 1024 | NLLSModel (Sparse) | 4766.6 | 1 | 16 | 43875.0 | 1 | 64 |
| 1024 | Standalone (Sparse) | 5146.0 | 1 | 16 | 63750.0 | 24 | 267920 |
| 2048 | JuMP | 1400.0 | 2 | 32 | 647000.0 | 5 | 128 |
| 2048 | NLLSModel (Sparse) | 9694.666666666666 | 1 | 16 | 87791.0 | 1 | 64 |
| 2048 | Standalone (Sparse) | 10709.0 | 1 | 16 | 126667.0 | 25 | 502384 |
| 4096 | JuMP | 2609.375 | 2 | 32 | 2.16825e6 | 5 | 128 |
| 4096 | NLLSModel (Sparse) | 20542.0 | 1 | 16 | 175083.0 | 1 | 64 |
| 4096 | Standalone (Sparse) | 21750.0 | 1 | 16 | 272250.0 | 25 | 1020528 |
| 8192 | JuMP | 5083.25 | 2 | 32 | 7.003e6 | 5 | 128 |
| 8192 | NLLSModel (Sparse) | 37709.0 | 1 | 16 | 349917.0 | 1 | 64 |
| 8192 | Standalone (Sparse) | 41833.0 | 1 | 16 | 504916.0 | 25 | 2007664 |
| 16384 | JuMP | 10083.0 | 2 | 32 | 2.1193083e7 | 5 | 128 |
| 16384 | NLLSModel (Sparse) | 75667.0 | 1 | 16 | 701375.0 | 1 | 64 |
| 16384 | Standalone (Sparse) | 84291.0 | 1 | 16 | 1.001875e6 | 25 | 3981936 |
| 32768 | JuMP | 19916.0 | 2 | 32 | 4.3379083e7 | 5 | 128 |
| 32768 | NLLSModel (Sparse) | 151791.0 | 1 | 16 | 1.397042e6 | 1 | 64 |
| 32768 | Standalone (Sparse) | 168000.0 | 1 | 16 | 2.044667e6 | 25 | 7897712 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 32 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 9.575e-5 |
| 64 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.144891958 |
| 128 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000146 |
| 256 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000180917 |
| 512 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000275166 |
| 1024 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000555291 |
| 2048 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.001017834 |
| 4096 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.002050375 |
| 8192 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.004031166 |
| 16384 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.008068375 |
| 32768 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.017423834 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 32 | CaNNOLeS | 56583.5 | 180 | 48880 | 3 | 1.8561e-18 | true | ok | NaN | NaN | first\_order |
| 32 | Ipopt | 698625.0 | 400 | 33392 | 3 | 1.8561e-18 | true | ok | NaN | NaN | first\_order |
| 32 | JSOSolvers (tron) | 647750.0 | 643 | 37376 | 5 | 1.8772e-17 | true | ok | NaN | NaN | small\_residual |
| 32 | JSOSolvers (trunk) | 275687.5 | 277 | 17392 | 4 | 6.2913e-23 | true | ok | NaN | NaN | first\_order |
| 32 | LeastSquaresOptim (Dogleg) | 168125.0 | 123 | 20224 | 11 | 5.5649e-16 | true | ok | NaN | NaN | converged |
| 32 | LeastSquaresOptim (LM) | 384729.0 | 208 | 34320 | 22 | 2.7791e-15 | true | ok | NaN | NaN | converged |
| 32 | MadNLP | 378500.0 | 451 | 55904 | 4 | 6.1905e-27 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32 | NonlinearSolve (LM) | 4.81325e6 | 12646 | 4220352 | 135 | 1.8657e-24 | true | ok | NaN | NaN | StalledSuccess |
| 32 | NonlinearSolve (TrustRegion) | 383187.5 | 1202 | 405296 | 10 | 3.1256e-28 | true | ok | NaN | NaN | Success |
| 32 | Optim (Newton) | 74375.0 | 351 | 103856 | 3 | 1.8561e-18 | true | ok | NaN | NaN | converged |
| 32 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 32 | SecondOrderOptimization | 26562.5 | 153 | 73072 | 3 | 1.8561e-18 | true | ok | NaN | NaN | grad\_tol |
| 64 | CaNNOLeS | 120854.0 | 196 | 97104 | 4 | 2.3437e-28 | true | ok | NaN | NaN | first\_order |
| 64 | Ipopt | 829104.0 | 403 | 57792 | 3 | 1.3511e-15 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers (tron) | 3.1185205e6 | 1469 | 83456 | 5 | 8.8255e-18 | true | ok | NaN | NaN | small\_residual |
| 64 | JSOSolvers (trunk) | 5.6073292e7 | 37984 | 2141392 | 6 | 7.3635e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 64 | LeastSquaresOptim (Dogleg) | 934291.5 | 205 | 93376 | 17 | 3.7648e-16 | true | ok | NaN | NaN | converged |
| 64 | LeastSquaresOptim (LM) | 1.667125e6 | 295 | 128416 | 27 | 6.3401e-15 | true | ok | NaN | NaN | converged |
| 64 | MadNLP | 570292.0 | 592 | 88496 | 4 | 2.0323e-21 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 64 | NonlinearSolve (LM) | 9.654479e6 | 793 | 225200 | 132 | 3.3865e-24 | true | ok | NaN | NaN | StalledSuccess |
| 64 | NonlinearSolve (TrustRegion) | 152895.5 | 889 | 267696 | 12 | 3.3840e-28 | true | ok | NaN | NaN | Success |
| 64 | Optim (Newton) | 129916.5 | 448 | 260528 | 4 | 4.4068e-28 | true | ok | NaN | NaN | converged |
| 64 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 64 | SecondOrderOptimization | 48145.5 | 230 | 106240 | 4 | 4.2012e-28 | true | ok | NaN | NaN | step\_size |
| 128 | CaNNOLeS | 232625.0 | 219 | 175040 | 4 | 9.8822e-28 | true | ok | NaN | NaN | first\_order |
| 128 | Ipopt | 1.106416e6 | 417 | 83008 | 3 | 1.0601e-14 | true | ok | NaN | NaN | first\_order |
| 128 | JSOSolvers (tron) | 1.32577915e7 | 2701 | 156256 | 5 | 2.0747e-17 | true | ok | NaN | NaN | small\_residual |
| 128 | JSOSolvers (trunk) | 1.0428417e7 | 2251 | 131792 | 7 | 1.3410e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 128 | LeastSquaresOptim (Dogleg) | 3.7409375e6 | 215 | 105744 | 18 | 4.8255e-17 | true | ok | NaN | NaN | converged |
| 128 | LeastSquaresOptim (LM) | 4.912062e6 | 322 | 180496 | 29 | 1.1654e-14 | true | ok | NaN | NaN | converged |
| 128 | MadNLP | 747000.0 | 603 | 128144 | 4 | 6.8709e-20 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 128 | NonlinearSolve (LM) | 3.60138125e7 | 813 | 503792 | 135 | 5.7843e-24 | true | ok | NaN | NaN | StalledSuccess |
| 128 | NonlinearSolve (TrustRegion) | 263187.0 | 905 | 359296 | 11 | 2.0623e-26 | true | ok | NaN | NaN | Success |
| 128 | Optim (Newton) | 217104.0 | 472 | 506576 | 4 | 1.1209e-27 | true | ok | NaN | NaN | converged |
| 128 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 128 | SecondOrderOptimization | 93396.0 | 242 | 203328 | 4 | 1.1282e-27 | true | ok | NaN | NaN | step\_size |
| 256 | CaNNOLeS | 455229.0 | 242 | 352960 | 4 | 1.7645e-27 | true | ok | NaN | NaN | first\_order |
| 256 | Ipopt | 1.716271e6 | 441 | 162080 | 3 | 3.0200e-14 | true | ok | NaN | NaN | first\_order |
| 256 | JSOSolvers (tron) | 3.5079416e7 | 3638 | 224960 | 5 | 5.2804e-17 | true | ok | NaN | NaN | small\_residual |
| 256 | JSOSolvers (trunk) | 2.9857e7 | 3324 | 199344 | 7 | 4.1998e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 256 | LeastSquaresOptim (Dogleg) | 9.8929375e6 | 204 | 280512 | 13 | 2.4570e-18 | true | ok | NaN | NaN | converged |
| 256 | LeastSquaresOptim (LM) | 1.07451665e7 | 346 | 212272 | 30 | 1.4391e-14 | true | ok | NaN | NaN | converged |
| 256 | MadNLP | 1.1726665e6 | 633 | 205088 | 4 | 2.4314e-19 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 256 | NonlinearSolve (LM) | 1.40451396e8 | 3190 | 1567568 | 135 | 1.4482e-23 | true | ok | NaN | NaN | StalledSuccess |
| 256 | NonlinearSolve (TrustRegion) | 534521.0 | 996 | 705536 | 13 | 2.0210e-27 | true | ok | NaN | NaN | Success |
| 256 | Optim (Newton) | 377521.0 | 500 | 1005008 | 4 | 1.4044e-27 | true | ok | NaN | NaN | converged |
| 256 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 256 | SecondOrderOptimization | 210459.0 | 292 | 402800 | 4 | 1.7321e-27 | true | ok | NaN | NaN | step\_size |
| 512 | CaNNOLeS | 980291.5 | 250 | 725824 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 512 | Ipopt | 3.132063e6 | 443 | 327616 | 3 | 6.9397e-14 | true | ok | NaN | NaN | first\_order |
| 512 | JSOSolvers (tron) | 8.66352085e7 | 4400 | 312992 | 6 | 2.6432e-18 | true | ok | NaN | NaN | first\_order |
| 512 | JSOSolvers (trunk) | 7.2759333e7 | 3779 | 255872 | 7 | 8.8495e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 512 | LeastSquaresOptim (Dogleg) | 2.66304375e7 | 192 | 288112 | 12 | 3.0784e-23 | true | ok | NaN | NaN | converged |
| 512 | LeastSquaresOptim (LM) | 2.1251791e7 | 344 | 234192 | 30 | 2.1638e-14 | true | ok | NaN | NaN | converged |
| 512 | MadNLP | 2.1096665e6 | 645 | 363344 | 4 | 5.9223e-19 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 512 | NonlinearSolve (LM) | 4.81948084e8 | 23808 | 127760752 | 138 | 2.8773e-23 | true | ok | NaN | NaN | StalledSuccess |
| 512 | NonlinearSolve (TrustRegion) | 1.0120205e6 | 1003 | 1379888 | 11 | 8.8263e-27 | true | ok | NaN | NaN | Success |
| 512 | Optim (Newton) | 636416.5 | 960 | 2002832 | 4 | 4.0048e-27 | true | ok | NaN | NaN | converged |
| 512 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 512 | SecondOrderOptimization | 329853.5 | 295 | 796080 | 4 | 3.7192e-27 | true | ok | NaN | NaN | step\_size |
| 1024 | CaNNOLeS | 1.848187e6 | 250 | 1405760 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 1024 | Ipopt | 5.560208e6 | 447 | 539680 | 3 | 1.4779e-13 | true | ok | NaN | NaN | first\_order |
| 1024 | JSOSolvers (tron) | 1.698874585e8 | 4364 | 414208 | 6 | 2.3931e-17 | true | ok | NaN | NaN | small\_residual |
| 1024 | JSOSolvers (trunk) | 1.53589292e8 | 3898 | 325168 | 8 | 3.7719e-18 | true | ok | NaN | NaN | first\_order |
| 1024 | LeastSquaresOptim (Dogleg) | 5.51155835e7 | 192 | 342128 | 12 | 4.3746e-22 | true | ok | NaN | NaN | converged |
| 1024 | LeastSquaresOptim (LM) | 4.2956917e7 | 344 | 285264 | 30 | 4.2366e-14 | true | ok | NaN | NaN | converged |
| 1024 | MadNLP | 3.5024585e6 | 645 | 677776 | 4 | 1.2904e-18 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1024 | NonlinearSolve (LM) | 1.805394834e9 | 23830 | 245171024 | 138 | 4.4891e-23 | true | ok | NaN | NaN | StalledSuccess |
| 1024 | NonlinearSolve (TrustRegion) | 3.902146e6 | 3461 | 4059456 | 14 | 3.5630e-27 | true | ok | NaN | NaN | Success |
| 1024 | Optim (Newton) | 1.2118545e6 | 516 | 4206192 | 4 | 4.5903e-27 | true | ok | NaN | NaN | converged |
| 1024 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1024 | SecondOrderOptimization | 644103.5 | 299 | 1664400 | 4 | 3.7319e-27 | true | ok | NaN | NaN | step\_size |
| 2048 | CaNNOLeS | 4.575834e6 | 252 | 2700128 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 2048 | Ipopt | 1.18472085e7 | 451 | 1082720 | 3 | 3.0458e-13 | true | ok | NaN | NaN | first\_order |
| 2048 | JSOSolvers (tron) | 3.198580835e8 | 4152 | 609776 | 6 | 6.0630e-18 | true | ok | NaN | NaN | small\_residual |
| 2048 | JSOSolvers (trunk) | 3.083420005e8 | 3930 | 465968 | 8 | 4.3022e-18 | true | ok | NaN | NaN | first\_order |
| 2048 | LeastSquaresOptim (Dogleg) | 1.25590437e8 | 204 | 469792 | 13 | 2.2806e-24 | true | ok | NaN | NaN | converged |
| 2048 | LeastSquaresOptim (LM) | 9.7359917e7 | 343 | 387168 | 30 | 1.5557e-13 | true | ok | NaN | NaN | converged |
| 2048 | MadNLP | 7.7507085e6 | 645 | 1306640 | 4 | 2.6868e-18 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2048 | NonlinearSolve (LM) | 7.020980792e9 | 23891 | 495769632 | 138 | 9.5030e-23 | true | ok | NaN | NaN | StalledSuccess |
| 2048 | NonlinearSolve (TrustRegion) | 7.4603125e6 | 5816 | 7693008 | 11 | 9.6804e-27 | true | ok | NaN | NaN | Success |
| 2048 | Optim (Newton) | 2.4029585e6 | 521 | 7774672 | 4 | 4.3074e-27 | true | ok | NaN | NaN | converged |
| 2048 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 2048 | SecondOrderOptimization | 1.3491665e6 | 303 | 3122576 | 4 | 3.7571e-27 | true | ok | NaN | NaN | step\_size |
| 4096 | CaNNOLeS | 1.25886245e7 | 254 | 5288832 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 4096 | Ipopt | 2.7998354e7 | 455 | 2177120 | 3 | 6.1816e-13 | true | ok | NaN | NaN | first\_order |
| 4096 | JSOSolvers (tron) | 1.100685417e9 | 4596 | 1042736 | 6 | 4.4011e-18 | true | ok | NaN | NaN | small\_residual |
| 4096 | JSOSolvers (trunk) | 9.79424833e8 | 4246 | 765712 | 8 | 5.0157e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 4096 | LeastSquaresOptim (Dogleg) | 2.36448167e8 | 204 | 686112 | 13 | 2.4824e-22 | true | ok | NaN | NaN | converged |
| 4096 | LeastSquaresOptim (LM) | 1.904479795e8 | 343 | 591456 | 30 | 2.1620e-13 | true | ok | NaN | NaN | converged |
| 4096 | MadNLP | 2.2089458e7 | 645 | 2564368 | 4 | 5.4795e-18 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4096 | NonlinearSolve (LM) | 3.0195329417e10 | 875 | 291021360 | 132 | 1.7955e-22 | false | timeout | NaN | NaN | MaxTime; cost test passes |
| 4096 | NonlinearSolve (TrustRegion) | 1.70213125e7 | 10526 | 16665568 | 15 | 4.0653e-27 | true | ok | NaN | NaN | Success |
| 4096 | Optim (Newton) | 4.8340415e6 | 569 | 15961296 | 4 | 4.9230e-27 | true | ok | NaN | NaN | converged |
| 4096 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 4096 | SecondOrderOptimization | 2.577125e6 | 303 | 6375056 | 4 | 3.8076e-27 | true | ok | NaN | NaN | step\_size |
| 8192 | CaNNOLeS | 3.0444208e7 | 256 | 10449824 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 8192 | Ipopt | 5.9967209e7 | 465 | 4332704 | 3 | 1.2453e-12 | true | ok | NaN | NaN | first\_order |
| 8192 | JSOSolvers (tron) | 4.32185725e9 | 4533 | 1863008 | 6 | 4.9132e-17 | true | ok | NaN | NaN | small\_residual |
| 8192 | JSOSolvers (trunk) | 3.822082416e9 | 4268 | 1323824 | 8 | 5.0343e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 8192 | LeastSquaresOptim (Dogleg) | 4.39101333e8 | 204 | 1119168 | 13 | 2.9846e-21 | true | ok | NaN | NaN | converged |
| 8192 | LeastSquaresOptim (LM) | 3.50400625e8 | 353 | 1007056 | 31 | 1.0752e-13 | true | ok | NaN | NaN | converged |
| 8192 | MadNLP | 5.7077083e7 | 645 | 5121072 | 4 | 1.1065e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8192 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 4096 |
| 8192 | NonlinearSolve (TrustRegion) | 3.7454125e7 | 19903 | 32830368 | 15 | 3.4781e-27 | true | ok | NaN | NaN | Success |
| 8192 | Optim (Newton) | 1.09965835e7 | 521 | 31054288 | 4 | 6.4111e-27 | true | ok | NaN | NaN | converged |
| 8192 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 8192 | SecondOrderOptimization | 5.124542e6 | 303 | 12486832 | 4 | 3.9086e-27 | true | ok | NaN | NaN | step\_size |
| 16384 | CaNNOLeS | 7.0863854e7 | 258 | 20886464 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 16384 | Ipopt | 1.280110415e8 | 475 | 8660000 | 3 | 2.4996e-12 | true | ok | NaN | NaN | first\_order |
| 16384 | JSOSolvers (tron) | 1.2348156834e10 | 4205 | 3493856 | 6 | 2.2511e-17 | true | ok | NaN | NaN | small\_residual |
| 16384 | JSOSolvers (trunk) | 1.1999655708e10 | 4296 | 2439280 | 8 | 4.1993e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 16384 | LeastSquaresOptim (Dogleg) | 9.48774104e8 | 230 | 2005456 | 14 | 6.2742e-24 | true | ok | NaN | NaN | converged |
| 16384 | LeastSquaresOptim (LM) | 7.074009995e8 | 382 | 1809872 | 31 | 1.6302e-13 | true | ok | NaN | NaN | converged |
| 16384 | MadNLP | 1.48534625e8 | 654 | 10110736 | 4 | 2.2236e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16384 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 4096 |
| 16384 | NonlinearSolve (TrustRegion) | 7.7658375e7 | 38622 | 69076064 | 16 | 3.3731e-27 | true | ok | NaN | NaN | Success |
| 16384 | Optim (Newton) | 2.04810415e7 | 533 | 61242000 | 4 | 8.5227e-27 | true | ok | NaN | NaN | converged |
| 16384 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 16384 | SecondOrderOptimization | 1.0837104e7 | 304 | 24620176 | 4 | 4.1105e-27 | true | ok | NaN | NaN | step\_size |
| 32768 | CaNNOLeS | 1.53571709e8 | 260 | 41497568 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 32768 | Ipopt | 2.733858545e8 | 479 | 17298528 | 3 | 5.0083e-12 | true | ok | NaN | NaN | first\_order |
| 32768 | JSOSolvers (tron) | 3.0063408583e10 | 3908 | 6772784 | 6 | 1.0094e-14 | false | timeout | NaN | NaN | max\_time; cost test passes |
| 32768 | JSOSolvers (trunk) | 3.0034255625e10 | 3828 | 4638992 | 8 | 6.3291e-17 | false | timeout | NaN | NaN | max\_time; cost test passes |
| 32768 | LeastSquaresOptim (Dogleg) | 1.794543875e9 | 230 | 3738064 | 14 | 9.4597e-22 | true | ok | NaN | NaN | converged |
| 32768 | LeastSquaresOptim (LM) | 1.402661625e9 | 382 | 3446224 | 31 | 3.0354e-13 | true | ok | NaN | NaN | converged |
| 32768 | MadNLP | 3.20431625e8 | 654 | 20090640 | 4 | 4.4577e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32768 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 4096 |
| 32768 | NonlinearSolve (TrustRegion) | 1.76236583e8 | 75988 | 136149632 | 16 | 4.7843e-27 | true | ok | NaN | NaN | Success |
| 32768 | Optim (Newton) | 4.08003125e7 | 549 | 121453456 | 4 | 1.2826e-26 | true | ok | NaN | NaN | converged |
| 32768 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 32768 | SecondOrderOptimization | 2.2207417e7 | 304 | 50443408 | 4 | 4.5144e-27 | true | ok | NaN | NaN | step\_size |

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
