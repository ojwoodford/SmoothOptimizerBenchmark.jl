# Benchmark Results: 1D ODE Boundary Value Problem

- **Category**: large_sparse
- **Scaling Metric**: Grid Points N
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T22:03:01
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=1, Julia threads=8, BLAS threads=1
- **Git Commit**: fb3e478
- **Dependency Commits**: BlockLinearSystems f7c3531, DampedLinearSolve 8dee976, NLLSModel a329cad, OptimizationVariableInterface cd7c159, SecondOrderOptimization 259dd69

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 32 | JuMP | 6805.666666666667 | 2 | 32 | 15583.0 | 5 | 128 |
| 32 | NLLSModel (Sparse) | 255.08536585365854 | 1 | 16 | 1452.8 | 1 | 32 |
| 32 | Standalone (Sparse) | 250.0 | 1 | 16 | 3220.285714285714 | 20 | 7856 |
| 64 | JuMP | 12958.0 | 2 | 32 | 30042.0 | 5 | 128 |
| 64 | NLLSModel (Sparse) | 399.68518518518516 | 1 | 16 | 3743.0 | 1 | 64 |
| 64 | Standalone (Sparse) | 404.16 | 1 | 16 | 4641.8 | 20 | 17200 |
| 128 | JuMP | 25208.0 | 2 | 32 | 62333.0 | 5 | 128 |
| 128 | NLLSModel (Sparse) | 712.5 | 1 | 16 | 7389.0 | 1 | 64 |
| 128 | Standalone (Sparse) | 784.2142857142857 | 1 | 16 | 9375.0 | 22 | 33584 |
| 256 | JuMP | 49250.0 | 2 | 32 | 119084.0 | 5 | 128 |
| 256 | NLLSModel (Sparse) | 1286.4375 | 1 | 16 | 14708.0 | 1 | 64 |
| 256 | Standalone (Sparse) | 1369.4666666666667 | 1 | 16 | 17625.0 | 24 | 67440 |
| 512 | JuMP | 98417.0 | 2 | 32 | 237792.0 | 5 | 128 |
| 512 | NLLSModel (Sparse) | 2439.8888888888887 | 1 | 16 | 29208.0 | 1 | 64 |
| 512 | Standalone (Sparse) | 2677.125 | 1 | 16 | 32834.0 | 24 | 134256 |
| 1024 | JuMP | 199792.0 | 2 | 32 | 480083.0 | 5 | 128 |
| 1024 | NLLSModel (Sparse) | 4816.8 | 1 | 16 | 58333.0 | 1 | 64 |
| 1024 | Standalone (Sparse) | 5239.5 | 1 | 16 | 64625.0 | 24 | 267920 |
| 2048 | JuMP | 427834.0 | 2 | 32 | 1.153041e6 | 5 | 128 |
| 2048 | NLLSModel (Sparse) | 9611.333333333334 | 1 | 16 | 116666.0 | 1 | 64 |
| 2048 | Standalone (Sparse) | 10792.0 | 1 | 16 | 129042.0 | 25 | 502384 |
| 4096 | JuMP | 1.564334e6 | 2 | 32 | 4.330625e6 | 5 | 128 |
| 4096 | NLLSModel (Sparse) | 18958.0 | 1 | 16 | 236833.0 | 1 | 64 |
| 4096 | Standalone (Sparse) | 21042.0 | 1 | 16 | 257417.0 | 25 | 1020528 |
| 8192 | JuMP | 3.832417e6 | 2 | 32 | 1.0763584e7 | 5 | 128 |
| 8192 | NLLSModel (Sparse) | 38291.0 | 1 | 16 | 491333.0 | 1 | 64 |
| 8192 | Standalone (Sparse) | 43875.0 | 1 | 16 | 534084.0 | 25 | 2007664 |
| 16384 | JuMP | 1.0356916e7 | 2 | 32 | 2.9577792e7 | 5 | 128 |
| 16384 | NLLSModel (Sparse) | 75583.0 | 1 | 16 | 950208.0 | 1 | 64 |
| 16384 | Standalone (Sparse) | 84333.0 | 1 | 16 | 1.049458e6 | 25 | 3981936 |
| 32768 | JuMP | 2.4421917e7 | 2 | 32 | 7.3194209e7 | 5 | 128 |
| 32768 | NLLSModel (Sparse) | 151792.0 | 1 | 16 | 1.891583e6 | 1 | 64 |
| 32768 | Standalone (Sparse) | 173500.0 | 1 | 16 | 2.084542e6 | 25 | 7897712 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 32 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 3.9459e-5 |
| 64 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000122458 |
| 128 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000103584 |
| 256 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000191958 |
| 512 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.000302667 |
| 1024 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.0005595 |
| 2048 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.001122958 |
| 4096 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.002273583 |
| 8192 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.004333666 |
| 16384 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.008632208 |
| 32768 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.01840075 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 32 | CaNNOLeS | 57583.0 | 180 | 48880 | 3 | 1.8561e-18 | true | ok | NaN | NaN | first\_order |
| 32 | Ipopt | 703791.5 | 400 | 33392 | 3 | 1.8561e-18 | true | ok | NaN | NaN | first\_order |
| 32 | JSOSolvers (tron) | 681166.5 | 643 | 37376 | 5 | 1.8772e-17 | true | ok | NaN | NaN | small\_residual |
| 32 | JSOSolvers (trunk) | 291917.0 | 277 | 17392 | 4 | 6.2913e-23 | true | ok | NaN | NaN | first\_order |
| 32 | LeastSquaresOptim (Dogleg) | 171313.0 | 123 | 20224 | 11 | 5.5649e-16 | true | ok | NaN | NaN | converged |
| 32 | LeastSquaresOptim (LM) | 400750.0 | 208 | 34320 | 22 | 2.7791e-15 | true | ok | NaN | NaN | converged |
| 32 | MadNLP | 346167.0 | 451 | 55904 | 4 | 6.1905e-27 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32 | NonlinearSolve (LM) | 5.522625e6 | 12646 | 4220352 | 135 | 1.8657e-24 | true | ok | NaN | NaN | StalledSuccess |
| 32 | NonlinearSolve (TrustRegion) | 474687.5 | 1202 | 405296 | 10 | 3.1256e-28 | true | ok | NaN | NaN | Success |
| 32 | Optim (Newton) | 88166.5 | 351 | 103856 | 3 | 1.8561e-18 | true | ok | NaN | NaN | converged |
| 32 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 32 | SecondOrderOptimization | 28500.0 | 166 | 73936 | 3 | 1.8561e-18 | true | ok | NaN | NaN | grad\_tol |
| 64 | CaNNOLeS | 126646.0 | 196 | 97104 | 4 | 2.3437e-28 | true | ok | NaN | NaN | first\_order |
| 64 | Ipopt | 821500.0 | 403 | 57792 | 3 | 1.3511e-15 | true | ok | NaN | NaN | first\_order |
| 64 | JSOSolvers (tron) | 3.268396e6 | 1469 | 83456 | 5 | 8.8255e-18 | true | ok | NaN | NaN | small\_residual |
| 64 | JSOSolvers (trunk) | 1.834542e6 | 1039 | 64368 | 6 | 7.3635e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 64 | LeastSquaresOptim (Dogleg) | 989416.5 | 205 | 93376 | 17 | 3.7648e-16 | true | ok | NaN | NaN | converged |
| 64 | LeastSquaresOptim (LM) | 1.6847915e6 | 295 | 128416 | 27 | 6.3401e-15 | true | ok | NaN | NaN | converged |
| 64 | MadNLP | 561959.0 | 592 | 88496 | 4 | 2.0323e-21 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 64 | NonlinearSolve (LM) | 9.583146e6 | 792 | 225168 | 132 | 3.3865e-24 | true | ok | NaN | NaN | StalledSuccess |
| 64 | NonlinearSolve (TrustRegion) | 180146.0 | 888 | 267664 | 12 | 3.3840e-28 | true | ok | NaN | NaN | Success |
| 64 | Optim (Newton) | 157354.0 | 448 | 260528 | 4 | 4.4068e-28 | true | ok | NaN | NaN | converged |
| 64 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 64 | SecondOrderOptimization | 57167.0 | 246 | 107728 | 4 | 4.2012e-28 | true | ok | NaN | NaN | step\_size |
| 128 | CaNNOLeS | 238375.0 | 219 | 175040 | 4 | 9.8822e-28 | true | ok | NaN | NaN | first\_order |
| 128 | Ipopt | 1.154666e6 | 417 | 83008 | 3 | 1.0601e-14 | true | ok | NaN | NaN | first\_order |
| 128 | JSOSolvers (tron) | 1.3709771e7 | 2701 | 156256 | 5 | 2.0747e-17 | true | ok | NaN | NaN | small\_residual |
| 128 | JSOSolvers (trunk) | 1.0351583e7 | 2251 | 131792 | 7 | 1.3410e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 128 | LeastSquaresOptim (Dogleg) | 3.806396e6 | 215 | 105744 | 18 | 4.8255e-17 | true | ok | NaN | NaN | converged |
| 128 | LeastSquaresOptim (LM) | 5.183729e6 | 322 | 180496 | 29 | 1.1654e-14 | true | ok | NaN | NaN | converged |
| 128 | MadNLP | 831083.0 | 603 | 128144 | 4 | 6.8709e-20 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 128 | NonlinearSolve (LM) | 3.6305896e7 | 812 | 503760 | 135 | 5.7843e-24 | true | ok | NaN | NaN | StalledSuccess |
| 128 | NonlinearSolve (TrustRegion) | 304291.5 | 904 | 359264 | 11 | 2.0623e-26 | true | ok | NaN | NaN | Success |
| 128 | Optim (Newton) | 244479.5 | 472 | 506576 | 4 | 1.1209e-27 | true | ok | NaN | NaN | converged |
| 128 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 128 | SecondOrderOptimization | 108166.5 | 258 | 204816 | 4 | 1.1282e-27 | true | ok | NaN | NaN | step\_size |
| 256 | CaNNOLeS | 471084.0 | 242 | 352960 | 4 | 1.7645e-27 | true | ok | NaN | NaN | first\_order |
| 256 | Ipopt | 1.7576045e6 | 441 | 162080 | 3 | 3.0200e-14 | true | ok | NaN | NaN | first\_order |
| 256 | JSOSolvers (tron) | 3.60519795e7 | 3638 | 224960 | 5 | 5.2804e-17 | true | ok | NaN | NaN | small\_residual |
| 256 | JSOSolvers (trunk) | 3.2652084e7 | 3324 | 199344 | 7 | 4.1998e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 256 | LeastSquaresOptim (Dogleg) | 1.0192375e7 | 204 | 280512 | 13 | 2.4570e-18 | true | ok | NaN | NaN | converged |
| 256 | LeastSquaresOptim (LM) | 1.1204188e7 | 346 | 212272 | 30 | 1.4391e-14 | true | ok | NaN | NaN | converged |
| 256 | MadNLP | 1.1570415e6 | 633 | 205088 | 4 | 2.4314e-19 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 256 | NonlinearSolve (LM) | 1.39870562e8 | 863 | 1530320 | 135 | 1.4482e-23 | true | ok | NaN | NaN | StalledSuccess |
| 256 | NonlinearSolve (TrustRegion) | 587583.5 | 995 | 705504 | 13 | 2.0210e-27 | true | ok | NaN | NaN | Success |
| 256 | Optim (Newton) | 406041.5 | 500 | 1005008 | 4 | 1.4044e-27 | true | ok | NaN | NaN | converged |
| 256 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 256 | SecondOrderOptimization | 236396.0 | 308 | 404288 | 4 | 1.7321e-27 | true | ok | NaN | NaN | step\_size |
| 512 | CaNNOLeS | 934979.0 | 250 | 725824 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 512 | Ipopt | 3.049792e6 | 443 | 327616 | 3 | 6.9397e-14 | true | ok | NaN | NaN | first\_order |
| 512 | JSOSolvers (tron) | 8.72892495e7 | 4400 | 312992 | 6 | 2.6432e-18 | true | ok | NaN | NaN | first\_order |
| 512 | JSOSolvers (trunk) | 7.1175042e7 | 3779 | 255872 | 7 | 8.8495e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 512 | LeastSquaresOptim (Dogleg) | 2.7442625e7 | 192 | 288112 | 12 | 3.0784e-23 | true | ok | NaN | NaN | converged |
| 512 | LeastSquaresOptim (LM) | 2.1888666e7 | 344 | 234192 | 30 | 2.1638e-14 | true | ok | NaN | NaN | converged |
| 512 | MadNLP | 1.982375e6 | 645 | 363344 | 4 | 5.9223e-19 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 512 | NonlinearSolve (LM) | 4.78466083e8 | 23217 | 127751280 | 138 | 2.8773e-23 | true | ok | NaN | NaN | StalledSuccess |
| 512 | NonlinearSolve (TrustRegion) | 1.0622285e6 | 1002 | 1379856 | 11 | 8.8263e-27 | true | ok | NaN | NaN | Success |
| 512 | Optim (Newton) | 665208.5 | 516 | 1995728 | 4 | 4.0048e-27 | true | ok | NaN | NaN | converged |
| 512 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 512 | SecondOrderOptimization | 390250.0 | 311 | 797568 | 4 | 3.7192e-27 | true | ok | NaN | NaN | step\_size |
| 1024 | CaNNOLeS | 1.9135835e6 | 250 | 1405760 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 1024 | Ipopt | 5.803875e6 | 447 | 539680 | 3 | 1.4779e-13 | true | ok | NaN | NaN | first\_order |
| 1024 | JSOSolvers (tron) | 1.716298335e8 | 4364 | 414208 | 6 | 2.3931e-17 | true | ok | NaN | NaN | small\_residual |
| 1024 | JSOSolvers (trunk) | 1.5408e8 | 3898 | 325168 | 8 | 3.7719e-18 | true | ok | NaN | NaN | first\_order |
| 1024 | LeastSquaresOptim (Dogleg) | 5.6038021e7 | 192 | 342128 | 12 | 4.3746e-22 | true | ok | NaN | NaN | converged |
| 1024 | LeastSquaresOptim (LM) | 4.4294562e7 | 344 | 285264 | 30 | 4.2366e-14 | true | ok | NaN | NaN | converged |
| 1024 | MadNLP | 3.611562e6 | 645 | 677776 | 4 | 1.2904e-18 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 1024 | NonlinearSolve (LM) | 1.853153958e9 | 24979 | 245189392 | 138 | 4.4891e-23 | true | ok | NaN | NaN | StalledSuccess |
| 1024 | NonlinearSolve (TrustRegion) | 3.980229e6 | 3459 | 4059392 | 14 | 3.5630e-27 | true | ok | NaN | NaN | Success |
| 1024 | Optim (Newton) | 1.247042e6 | 516 | 4206192 | 4 | 4.5903e-27 | true | ok | NaN | NaN | converged |
| 1024 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1024 | SecondOrderOptimization | 735458.5 | 315 | 1665888 | 4 | 3.7319e-27 | true | ok | NaN | NaN | step\_size |
| 2048 | CaNNOLeS | 4.8055415e6 | 252 | 2700128 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 2048 | Ipopt | 1.25985205e7 | 451 | 1082720 | 3 | 3.0458e-13 | true | ok | NaN | NaN | first\_order |
| 2048 | JSOSolvers (tron) | 3.30622542e8 | 4152 | 609776 | 6 | 6.0630e-18 | true | ok | NaN | NaN | small\_residual |
| 2048 | JSOSolvers (trunk) | 3.1643425e8 | 3930 | 465968 | 8 | 4.3022e-18 | true | ok | NaN | NaN | first\_order |
| 2048 | LeastSquaresOptim (Dogleg) | 1.23379208e8 | 204 | 469792 | 13 | 2.2806e-24 | true | ok | NaN | NaN | converged |
| 2048 | LeastSquaresOptim (LM) | 9.7860667e7 | 343 | 387168 | 30 | 1.5557e-13 | true | ok | NaN | NaN | converged |
| 2048 | MadNLP | 8.347229e6 | 645 | 1306640 | 4 | 2.6868e-18 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2048 | NonlinearSolve (LM) | 7.065241e9 | 23817 | 495768432 | 138 | 9.5030e-23 | true | ok | NaN | NaN | StalledSuccess |
| 2048 | NonlinearSolve (TrustRegion) | 7.557687e6 | 5814 | 7692944 | 11 | 9.6804e-27 | true | ok | NaN | NaN | Success |
| 2048 | Optim (Newton) | 2.4788745e6 | 521 | 7774672 | 4 | 4.3074e-27 | true | ok | NaN | NaN | converged |
| 2048 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 2048 | SecondOrderOptimization | 1.540854e6 | 319 | 3124064 | 4 | 3.7571e-27 | true | ok | NaN | NaN | step\_size |
| 4096 | CaNNOLeS | 1.3232104e7 | 254 | 5288832 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 4096 | Ipopt | 3.0055333e7 | 455 | 2177120 | 3 | 6.1816e-13 | true | ok | NaN | NaN | first\_order |
| 4096 | JSOSolvers (tron) | 1.205153667e9 | 4596 | 1042736 | 6 | 4.4011e-18 | true | ok | NaN | NaN | small\_residual |
| 4096 | JSOSolvers (trunk) | 1.030237625e9 | 4246 | 765712 | 8 | 5.0157e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 4096 | LeastSquaresOptim (Dogleg) | 2.38694042e8 | 204 | 686112 | 13 | 2.4824e-22 | true | ok | NaN | NaN | converged |
| 4096 | LeastSquaresOptim (LM) | 1.91739083e8 | 343 | 591456 | 30 | 2.1620e-13 | true | ok | NaN | NaN | converged |
| 4096 | MadNLP | 2.59265835e7 | 645 | 2564368 | 4 | 5.4795e-18 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4096 | NonlinearSolve (LM) | 3.0104158125e10 | 874 | 291021328 | 128 | 1.8098e-22 | false | timeout | NaN | NaN | MaxTime; cost test passes |
| 4096 | NonlinearSolve (TrustRegion) | 1.7612292e7 | 10626 | 16667136 | 15 | 4.0653e-27 | true | ok | NaN | NaN | Success |
| 4096 | Optim (Newton) | 5.077083e6 | 521 | 15960528 | 4 | 4.9230e-27 | true | ok | NaN | NaN | converged |
| 4096 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 4096 | SecondOrderOptimization | 2.884458e6 | 319 | 6376544 | 4 | 3.8076e-27 | true | ok | NaN | NaN | step\_size |
| 8192 | CaNNOLeS | 3.9758813e7 | 256 | 10449824 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 8192 | Ipopt | 6.60138535e7 | 465 | 4332704 | 3 | 1.2453e-12 | true | ok | NaN | NaN | first\_order |
| 8192 | JSOSolvers (tron) | 4.4043575e9 | 4533 | 1863008 | 6 | 4.9132e-17 | true | ok | NaN | NaN | small\_residual |
| 8192 | JSOSolvers (trunk) | 4.031668625e9 | 4268 | 1323824 | 8 | 5.0343e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 8192 | LeastSquaresOptim (Dogleg) | 4.46338584e8 | 204 | 1119168 | 13 | 2.9846e-21 | true | ok | NaN | NaN | converged |
| 8192 | LeastSquaresOptim (LM) | 3.58432875e8 | 353 | 1007056 | 31 | 1.0752e-13 | true | ok | NaN | NaN | converged |
| 8192 | MadNLP | 6.231e7 | 645 | 5121072 | 4 | 1.1065e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8192 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 4096 |
| 8192 | NonlinearSolve (TrustRegion) | 3.6757042e7 | 19887 | 32830080 | 15 | 3.4781e-27 | true | ok | NaN | NaN | Success |
| 8192 | Optim (Newton) | 1.0007042e7 | 521 | 31054288 | 4 | 6.4111e-27 | true | ok | NaN | NaN | converged |
| 8192 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 8192 | SecondOrderOptimization | 5.7833335e6 | 319 | 12488320 | 4 | 3.9086e-27 | true | ok | NaN | NaN | step\_size |
| 16384 | CaNNOLeS | 7.5126104e7 | 258 | 20886464 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 16384 | Ipopt | 1.35008e8 | 475 | 8660000 | 3 | 2.4996e-12 | true | ok | NaN | NaN | first\_order |
| 16384 | JSOSolvers (tron) | 1.3151886458e10 | 4205 | 3493856 | 6 | 2.2511e-17 | true | ok | NaN | NaN | small\_residual |
| 16384 | JSOSolvers (trunk) | 1.1287224542e10 | 4296 | 2439280 | 8 | 4.1993e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 16384 | LeastSquaresOptim (Dogleg) | 9.484641455e8 | 230 | 2005456 | 14 | 6.2742e-24 | true | ok | NaN | NaN | converged |
| 16384 | LeastSquaresOptim (LM) | 7.07666917e8 | 382 | 1809872 | 31 | 1.6302e-13 | true | ok | NaN | NaN | converged |
| 16384 | MadNLP | 1.42277e8 | 654 | 10110736 | 4 | 2.2236e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 16384 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 4096 |
| 16384 | NonlinearSolve (TrustRegion) | 8.2949625e7 | 38608 | 69075808 | 16 | 3.3731e-27 | true | ok | NaN | NaN | Success |
| 16384 | Optim (Newton) | 2.24117915e7 | 545 | 61242192 | 4 | 8.5227e-27 | true | ok | NaN | NaN | converged |
| 16384 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 16384 | SecondOrderOptimization | 1.1529459e7 | 320 | 24621664 | 4 | 4.1105e-27 | true | ok | NaN | NaN | step\_size |
| 32768 | CaNNOLeS | 1.49768021e8 | 260 | 43676640 | 4 | 4.2615e-27 | true | ok | NaN | NaN | first\_order |
| 32768 | Ipopt | 2.677609585e8 | 479 | 17298528 | 3 | 5.0083e-12 | true | ok | NaN | NaN | first\_order |
| 32768 | JSOSolvers (tron) | 3.01425475e10 | 4193 | 6786464 | 7 | 5.1285e-17 | true | ok | NaN | NaN | small\_residual |
| 32768 | JSOSolvers (trunk) | 2.9300442333e10 | 4218 | 4663760 | 8 | 1.1804e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 32768 | LeastSquaresOptim (Dogleg) | 1.805639125e9 | 230 | 3738064 | 14 | 9.4597e-22 | true | ok | NaN | NaN | converged |
| 32768 | LeastSquaresOptim (LM) | 1.397633417e9 | 382 | 3446224 | 31 | 3.0354e-13 | true | ok | NaN | NaN | converged |
| 32768 | MadNLP | 3.38346125e8 | 654 | 20090640 | 4 | 4.4577e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32768 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 4096 |
| 32768 | NonlinearSolve (TrustRegion) | 2.08644417e8 | 75988 | 136329824 | 16 | 4.7843e-27 | true | ok | NaN | NaN | Success |
| 32768 | Optim (Newton) | 4.4482896e7 | 533 | 121453200 | 4 | 1.2826e-26 | true | ok | NaN | NaN | converged |
| 32768 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 32768 | SecondOrderOptimization | 2.6659875e7 | 320 | 48904800 | 4 | 4.5144e-27 | true | ok | NaN | NaN | step\_size |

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
