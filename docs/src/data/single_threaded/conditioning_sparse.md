# Benchmark Results: Sparse Conditioning Sweep

- **Category**: large_sparse
- **Scaling Metric**: Condition Number κ
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T19:23:58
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
| 10.0 | JuMP | 10417.0 | 1 | 16 | 9.094125e6 | 1 | 32 |
| 10.0 | NLLSModel (Sparse) | 71958.0 | 1 | 16 | 1.311625e6 | 1 | 64 |
| 10.0 | Standalone (Sparse) | 90667.0 | 1 | 16 | 2.04625e6 | 25 | 7897712 |
| 30.0 | JuMP | 10625.0 | 1 | 16 | 9.094333e6 | 1 | 32 |
| 30.0 | NLLSModel (Sparse) | 71958.0 | 1 | 16 | 1.286541e6 | 1 | 64 |
| 30.0 | Standalone (Sparse) | 92083.0 | 1 | 16 | 2.010042e6 | 25 | 7897712 |
| 100.0 | JuMP | 10458.0 | 1 | 16 | 8.948792e6 | 1 | 32 |
| 100.0 | NLLSModel (Sparse) | 72167.0 | 1 | 16 | 1.2995e6 | 1 | 64 |
| 100.0 | Standalone (Sparse) | 92291.0 | 1 | 16 | 2.045667e6 | 25 | 7897712 |
| 300.0 | JuMP | 10500.0 | 1 | 16 | 9.138083e6 | 1 | 32 |
| 300.0 | NLLSModel (Sparse) | 72000.0 | 1 | 16 | 1.298125e6 | 1 | 64 |
| 300.0 | Standalone (Sparse) | 89917.0 | 1 | 16 | 2.039375e6 | 25 | 7897712 |
| 1000.0 | JuMP | 10542.0 | 1 | 16 | 9.001417e6 | 1 | 32 |
| 1000.0 | NLLSModel (Sparse) | 72250.0 | 1 | 16 | 1.293459e6 | 1 | 64 |
| 1000.0 | Standalone (Sparse) | 92584.0 | 1 | 16 | 2.033375e6 | 25 | 7897712 |
| 3000.0 | JuMP | 10500.0 | 1 | 16 | 8.933458e6 | 1 | 32 |
| 3000.0 | NLLSModel (Sparse) | 72041.0 | 1 | 16 | 1.292917e6 | 1 | 64 |
| 3000.0 | Standalone (Sparse) | 91750.0 | 1 | 16 | 2.053959e6 | 25 | 7897712 |
| 10000.0 | JuMP | 10458.0 | 1 | 16 | 8.990083e6 | 1 | 32 |
| 10000.0 | NLLSModel (Sparse) | 72041.0 | 1 | 16 | 1.299833e6 | 1 | 64 |
| 10000.0 | Standalone (Sparse) | 89917.0 | 1 | 16 | 2.051875e6 | 25 | 7897712 |
| 30000.0 | JuMP | 10458.0 | 1 | 16 | 9.237792e6 | 1 | 32 |
| 30000.0 | NLLSModel (Sparse) | 71959.0 | 1 | 16 | 1.28775e6 | 1 | 64 |
| 30000.0 | Standalone (Sparse) | 93084.0 | 1 | 16 | 2.038e6 | 25 | 7897712 |
| 100000.0 | JuMP | 10459.0 | 1 | 16 | 9.086e6 | 1 | 32 |
| 100000.0 | NLLSModel (Sparse) | 72166.0 | 1 | 16 | 1.302959e6 | 1 | 64 |
| 100000.0 | Standalone (Sparse) | 92875.0 | 1 | 16 | 2.045833e6 | 25 | 7897712 |
| 300000.0 | JuMP | 10417.0 | 1 | 16 | 8.989334e6 | 1 | 32 |
| 300000.0 | NLLSModel (Sparse) | 71959.0 | 1 | 16 | 1.304333e6 | 1 | 64 |
| 300000.0 | Standalone (Sparse) | 90209.0 | 1 | 16 | 2.039583e6 | 25 | 7897712 |
| 1.0e6 | JuMP | 10500.0 | 1 | 16 | 8.93475e6 | 1 | 32 |
| 1.0e6 | NLLSModel (Sparse) | 72000.0 | 1 | 16 | 1.295e6 | 1 | 64 |
| 1.0e6 | Standalone (Sparse) | 90000.0 | 1 | 16 | 2.050708e6 | 25 | 7897712 |
| 3.0e6 | JuMP | 10417.0 | 1 | 16 | 8.922125e6 | 1 | 32 |
| 3.0e6 | NLLSModel (Sparse) | 71959.0 | 1 | 16 | 1.287333e6 | 1 | 64 |
| 3.0e6 | Standalone (Sparse) | 91708.0 | 1 | 16 | 2.06375e6 | 25 | 7897712 |
| 1.0e7 | JuMP | 10458.0 | 1 | 16 | 8.9775e6 | 1 | 32 |
| 1.0e7 | NLLSModel (Sparse) | 71959.0 | 1 | 16 | 1.303667e6 | 1 | 64 |
| 1.0e7 | Standalone (Sparse) | 92792.0 | 1 | 16 | 2.035167e6 | 25 | 7897712 |
| 3.0e7 | JuMP | 10500.0 | 1 | 16 | 8.946208e6 | 1 | 32 |
| 3.0e7 | NLLSModel (Sparse) | 71958.0 | 1 | 16 | 1.287291e6 | 1 | 64 |
| 3.0e7 | Standalone (Sparse) | 89708.0 | 1 | 16 | 2.059083e6 | 25 | 7897712 |
| 1.0e8 | JuMP | 10584.0 | 1 | 16 | 9.04775e6 | 1 | 32 |
| 1.0e8 | NLLSModel (Sparse) | 72042.0 | 1 | 16 | 1.298709e6 | 1 | 64 |
| 1.0e8 | Standalone (Sparse) | 91916.0 | 1 | 16 | 2.036625e6 | 25 | 7897712 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommendations are pinned: computed before this run (`data/pinned_recommendations.toml`), not asked again. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 10.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.024757 |
| 30.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.024589875 |
| 100.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.02470075 |
| 300.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.024244834 |
| 1000.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.028241 |
| 3000.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.024406917 |
| 10000.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.024384083 |
| 30000.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.025124791 |
| 100000.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.024370875 |
| 300000.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.02425025 |
| 1.0e6 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.024350791 |
| 3.0e6 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 1.363680709 |
| 1.0e7 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.746062666 |
| 3.0e7 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.751673542 |
| 1.0e8 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.750710792 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 10.0 | CaNNOLeS | 1.12109333e8 | 276 | 40017856 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | first\_order |
| 10.0 | Ipopt | 2.482789165e8 | 479 | 17390896 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | first\_order |
| 10.0 | JSOSolvers | 1.521459541e9 | 1406 | 110394768 | 11 | 2.2400e-15 | true | ok | NaN | 3.4975e-09 | first\_order |
| 10.0 | LeastSquaresOptim | 9.2959209e7 | 122 | 3456976 | 8 | 4.1853e-26 | true | ok | NaN | 1.4353e-14 | converged |
| 10.0 | MadNLP | 6.20677295e7 | 726 | 38776128 | 3 | 2.2497e-17 | true | ok | NaN | 3.6137e-10 | SOLVE\_SUCCEEDED |
| 10.0 | NonlinearSolve | 2.71076708e8 | 2939 | 684546048 | 16 | 9.5908e-28 | true | ok | NaN | 1.9505e-15 | Success |
| 10.0 | Optim | 3.0343313e7 | 414 | 95039136 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | converged |
| 10.0 | SecondOrderOptimization | 2.5305833e7 | 379 | 82770800 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | grad\_tol |
| 30.0 | CaNNOLeS | 1.244939165e8 | 256 | 40017408 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | first\_order |
| 30.0 | Ipopt | 2.73590542e8 | 479 | 17390896 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | first\_order |
| 30.0 | JSOSolvers | 3.261895416e9 | 2850 | 226818704 | 12 | 1.3528e-14 | true | ok | NaN | 2.2748e-08 | first\_order |
| 30.0 | LeastSquaresOptim | 1.934293125e8 | 128 | 3467824 | 8 | 8.1400e-25 | true | ok | NaN | 1.7747e-13 | converged |
| 30.0 | MadNLP | 6.2318417e7 | 726 | 38776128 | 3 | 1.7400e-18 | true | ok | NaN | 3.0339e-10 | SOLVE\_SUCCEEDED |
| 30.0 | NonlinearSolve | 2.70424458e8 | 2925 | 682710672 | 17 | 6.6121e-29 | true | ok | NaN | 6.2123e-16 | Success |
| 30.0 | Optim | 3.01048335e7 | 446 | 96104608 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | converged |
| 30.0 | SecondOrderOptimization | 2.531325e7 | 379 | 82770800 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | grad\_tol |
| 100.0 | CaNNOLeS | 1.17098083e8 | 256 | 40017408 | 3 | 8.7078e-23 | true | ok | NaN | 6.7524e-12 | first\_order |
| 100.0 | Ipopt | 2.62097042e8 | 479 | 17390896 | 3 | 8.7077e-23 | true | ok | NaN | 6.7523e-12 | first\_order |
| 100.0 | JSOSolvers | 7.757469917e9 | 6463 | 518402864 | 11 | 1.8185e-13 | true | ok | NaN | 2.9311e-07 | first\_order |
| 100.0 | LeastSquaresOptim | 4.53889375e8 | 142 | 3525392 | 8 | 2.2951e-22 | true | ok | NaN | 1.0786e-11 | converged |
| 100.0 | MadNLP | 6.2080666e7 | 726 | 38776128 | 3 | 1.3861e-19 | true | ok | NaN | 2.8584e-10 | SOLVE\_SUCCEEDED |
| 100.0 | NonlinearSolve | 2.610957915e8 | 2849 | 658427760 | 16 | 1.6359e-26 | true | ok | NaN | 7.4148e-14 | Success |
| 100.0 | Optim | 3.0274563e7 | 414 | 96104096 | 3 | 8.7076e-23 | true | ok | NaN | 6.7523e-12 | converged |
| 100.0 | SecondOrderOptimization | 2.5202125e7 | 379 | 82770800 | 3 | 8.7077e-23 | true | ok | NaN | 6.7523e-12 | grad\_tol |
| 300.0 | CaNNOLeS | 1.194382915e8 | 256 | 40017408 | 3 | 9.3572e-24 | true | ok | NaN | 6.6523e-12 | first\_order |
| 300.0 | Ipopt | 2.65195896e8 | 479 | 17390896 | 3 | 9.3566e-24 | true | ok | NaN | 6.6523e-12 | first\_order |
| 300.0 | JSOSolvers | 1.8491066417e10 | 15596 | 1255229840 | 12 | 2.2449e-12 | true | ok | NaN | 3.3655e-06 | first\_order |
| 300.0 | LeastSquaresOptim | 9.452293125e8 | 146 | 3623760 | 8 | 2.1497e-19 | true | ok | NaN | 1.0342e-09 | converged |
| 300.0 | MadNLP | 6.2587229e7 | 726 | 38776128 | 3 | 1.4878e-20 | true | ok | NaN | 2.8103e-10 | SOLVE\_SUCCEEDED |
| 300.0 | NonlinearSolve | 2.604083125e8 | 2850 | 658427776 | 16 | 1.7187e-27 | true | ok | NaN | 7.0113e-14 | Success |
| 300.0 | Optim | 3.02847495e7 | 414 | 95039136 | 3 | 9.3571e-24 | true | ok | NaN | 6.6524e-12 | converged |
| 300.0 | SecondOrderOptimization | 2.5229292e7 | 379 | 82770800 | 3 | 9.3577e-24 | true | ok | NaN | 6.6523e-12 | grad\_tol |
| 1000.0 | CaNNOLeS | 1.18045583e8 | 256 | 40017408 | 3 | 8.3261e-25 | true | ok | NaN | 6.6175e-12 | first\_order |
| 1000.0 | Ipopt | 2.634938755e8 | 479 | 17390896 | 3 | 8.3257e-25 | true | ok | NaN | 6.6170e-12 | first\_order |
| 1000.0 | JSOSolvers | 3.0041359042e10 | 26332 | 2121591440 | 10 | 5.8035e-09 | false | timeout | NaN | 5.7648e-04 | max\_time; cost test passes |
| 1000.0 | LeastSquaresOptim | 1.931825875e9 | 162 | 3908688 | 8 | 1.5122e-16 | true | ok | NaN | 6.8224e-08 | converged |
| 1000.0 | MadNLP | 4.5406125e7 | 704 | 38775120 | 2 | 3.1538e-11 | true | ok | NaN | 4.3114e-05 | SOLVE\_SUCCEEDED |
| 1000.0 | NonlinearSolve | 2.69871e8 | 2931 | 676648656 | 16 | 2.0850e-28 | true | ok | NaN | 6.9501e-14 | Success |
| 1000.0 | Optim | 2.09044795e7 | 307 | 68625264 | 2 | 2.5858e-12 | true | ok | NaN | 1.1489e-05 | converged |
| 1000.0 | SecondOrderOptimization | 2.0882875e7 | 352 | 74070240 | 2 | 2.5858e-12 | true | ok | NaN | 1.1489e-05 | grad\_tol |
| 3000.0 | CaNNOLeS | 1.12965792e8 | 256 | 40214016 | 3 | 9.2160e-26 | true | ok | NaN | 6.6025e-12 | first\_order |
| 3000.0 | Ipopt | 2.55845104e8 | 479 | 17390896 | 3 | 9.2121e-26 | true | ok | NaN | 6.6011e-12 | first\_order |
| 3000.0 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3000.0 | LeastSquaresOptim | 3.6383915e9 | 166 | 4154512 | 8 | 4.0231e-13 | true | ok | NaN | 1.1970e-05 | converged |
| 3000.0 | MadNLP | 4.5351646e7 | 704 | 38775120 | 2 | 3.4976e-12 | true | ok | NaN | 4.3075e-05 | SOLVE\_SUCCEEDED |
| 3000.0 | NonlinearSolve | 2.64320771e8 | 2845 | 660262848 | 15 | 9.1162e-27 | true | ok | NaN | 1.6551e-12 | Success |
| 3000.0 | Optim | 2.06283745e7 | 307 | 68625264 | 2 | 2.8663e-13 | true | ok | NaN | 1.1479e-05 | converged |
| 3000.0 | SecondOrderOptimization | 2.10265e7 | 352 | 74070240 | 2 | 2.8663e-13 | true | ok | NaN | 1.1479e-05 | grad\_tol |
| 10000.0 | CaNNOLeS | 9.6704916e7 | 249 | 39689568 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | first\_order |
| 10000.0 | Ipopt | 2.08174042e8 | 415 | 15815664 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | first\_order |
| 10000.0 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 10000.0 | LeastSquaresOptim | 7.058869125e9 | 178 | 4564304 | 8 | 1.5828e-09 | false | wrong_solution | NaN | 2.9657e-03 | converged; claimed convergence and the cost test passes, but the solution error is 2.97e-03, above 1e-04 |
| 10000.0 | MadNLP | 4.5852e7 | 704 | 38775120 | 2 | 3.1432e-13 | true | ok | NaN | 4.3033e-05 | SOLVE\_SUCCEEDED |
| 10000.0 | NonlinearSolve | 2.711690835e8 | 2929 | 678483776 | 15 | 9.0130e-28 | true | ok | NaN | 1.6467e-12 | Success |
| 10000.0 | Optim | 2.1044396e7 | 307 | 68625264 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | converged |
| 10000.0 | SecondOrderOptimization | 2.083e7 | 352 | 74070240 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | grad\_tol |
| 30000.0 | CaNNOLeS | 9.9175833e7 | 249 | 39689568 | 2 | 2.8548e-15 | true | ok | NaN | 1.1445e-05 | first\_order |
| 30000.0 | Ipopt | 2.17608541e8 | 415 | 15815664 | 2 | 2.8548e-15 | true | ok | NaN | 1.1445e-05 | first\_order |
| 30000.0 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 30000.0 | LeastSquaresOptim | 6.925653583e9 | 171 | 4819456 | 7 | 7.7972e-07 | false | wrong_solution | NaN | 2.0185e-01 | converged; claimed convergence and the cost test passes, but the solution error is 2.02e-01, above 1e-04 |
| 30000.0 | MadNLP | 4.62985e7 | 704 | 38775120 | 2 | 3.4830e-14 | true | ok | NaN | 4.2941e-05 | SOLVE\_SUCCEEDED |
| 30000.0 | NonlinearSolve | 2.571226665e8 | 2779 | 648104320 | 15 | 2.1803e-28 | true | ok | NaN | 2.3320e-12 | Success |
| 30000.0 | Optim | 2.0970083e7 | 307 | 68625264 | 2 | 2.8546e-15 | true | ok | NaN | 1.1444e-05 | converged |
| 30000.0 | SecondOrderOptimization | 2.0854542e7 | 364 | 74070432 | 2 | 2.8546e-15 | true | ok | NaN | 1.1444e-05 | grad\_tol |
| 100000.0 | CaNNOLeS | 9.8365333e7 | 249 | 39689568 | 2 | 2.5488e-16 | true | ok | NaN | 1.1365e-05 | first\_order |
| 100000.0 | Ipopt | 2.17233583e8 | 415 | 15815664 | 2 | 2.5488e-16 | true | ok | NaN | 1.1365e-05 | first\_order |
| 100000.0 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 100000.0 | LeastSquaresOptim | 9.43597625e8 | 126 | 3550288 | 6 | 1.1771e-06 | false | wrong_solution | NaN | 8.1649e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 100000.0 | MadNLP | 4.5741417e7 | 704 | 38775120 | 2 | 3.1065e-15 | true | ok | NaN | 4.2634e-05 | SOLVE\_SUCCEEDED |
| 100000.0 | NonlinearSolve | 2.579029375e8 | 2803 | 649939856 | 14 | 1.5963e-26 | true | ok | NaN | 8.0935e-11 | Success |
| 100000.0 | Optim | 2.084175e7 | 307 | 68625264 | 2 | 2.5494e-16 | true | ok | NaN | 1.1366e-05 | converged |
| 100000.0 | SecondOrderOptimization | 2.0845417e7 | 352 | 74070240 | 2 | 2.5494e-16 | true | ok | NaN | 1.1366e-05 | grad\_tol |
| 300000.0 | CaNNOLeS | 9.7034875e7 | 249 | 39689568 | 2 | 2.7693e-17 | true | ok | NaN | 1.1147e-05 | first\_order |
| 300000.0 | Ipopt | 2.11941625e8 | 415 | 15815664 | 2 | 2.7693e-17 | true | ok | NaN | 1.1147e-05 | first\_order |
| 300000.0 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 300000.0 | LeastSquaresOptim | 3.54588042e8 | 118 | 3492816 | 6 | 1.3158e-07 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 300000.0 | MadNLP | 4.5916104e7 | 704 | 38775120 | 2 | 3.3745e-16 | true | ok | NaN | 4.1858e-05 | SOLVE\_SUCCEEDED |
| 300000.0 | NonlinearSolve | 2.574140205e8 | 2803 | 649939856 | 14 | 1.6555e-27 | true | ok | NaN | 7.4241e-11 | Success |
| 300000.0 | Optim | 2.08242915e7 | 307 | 68625264 | 2 | 2.7801e-17 | true | ok | NaN | 1.1173e-05 | converged |
| 300000.0 | SecondOrderOptimization | 2.0831417e7 | 352 | 74070240 | 2 | 2.7800e-17 | true | ok | NaN | 1.1172e-05 | grad\_tol |
| 1.0e6 | CaNNOLeS | 9.4109208e7 | 249 | 39689568 | 2 | 2.3132e-18 | true | ok | NaN | 1.0477e-05 | first\_order |
| 1.0e6 | Ipopt | 2.10918666e8 | 415 | 15815664 | 2 | 2.3133e-18 | true | ok | NaN | 1.0478e-05 | first\_order |
| 1.0e6 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e6 | LeastSquaresOptim | 4.10563625e8 | 123 | 3536640 | 7 | 1.2091e-08 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e6 | MadNLP | 4.55181875e7 | 704 | 38775120 | 2 | 2.7025e-17 | true | ok | NaN | 3.8690e-05 | SOLVE\_SUCCEEDED |
| 1.0e6 | NonlinearSolve | 2.659196245e8 | 2889 | 668160816 | 14 | 1.7095e-28 | true | ok | NaN | 5.8600e-11 | Success |
| 1.0e6 | Optim | 2.0926458e7 | 307 | 68625264 | 2 | 2.3210e-18 | true | ok | NaN | 1.0499e-05 | converged |
| 1.0e6 | SecondOrderOptimization | 2.0884667e7 | 352 | 74070240 | 2 | 2.3206e-18 | true | ok | NaN | 1.0499e-05 | grad\_tol |
| 3.0e6 | CaNNOLeS | 9.5422625e7 | 249 | 39689568 | 2 | 2.1261e-19 | true | ok | NaN | 9.0489e-06 | first\_order |
| 3.0e6 | Ipopt | 2.12911458e8 | 415 | 15815664 | 2 | 2.1241e-19 | true | ok | NaN | 9.0447e-06 | first\_order |
| 3.0e6 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e6 | LeastSquaresOptim | 5.45732833e8 | 123 | 3536640 | 7 | 1.4240e-09 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e6 | MadNLP | 3.43619585e7 | 706 | 21671056 | 1 | 1.0417e-12 | false | wrong_solution | NaN | 1.6251e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.63e-02, above 1e-04 |
| 3.0e6 | NonlinearSolve | 1.86441083e8 | 76000 | 148421584 | 13 | 8.0828e-27 | true | ok | NaN | 1.5355e-09 | Success |
| 3.0e6 | Optim | 1.1421417e7 | 200 | 42211392 | 1 | 1.0214e-12 | false | wrong_solution | NaN | 1.5935e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.59e-02, above 1e-04 |
| 3.0e6 | SecondOrderOptimization | 2.5737375e7 | 233 | 47079504 | 1 | 1.0364e-12 | false | wrong_solution | NaN | 1.6170e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.62e-02, above 1e-04 |
| 1.0e7 | CaNNOLeS | 5.98675e7 | 242 | 39165120 | 1 | 9.0793e-14 | false | wrong_solution | NaN | 1.4401e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e7 | Ipopt | 1.33754396e8 | 351 | 14240432 | 1 | 9.1042e-14 | false | wrong_solution | NaN | 1.4437e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e7 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e7 | LeastSquaresOptim | 7.45323688e8 | 123 | 3536640 | 7 | 1.5519e-10 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e7 | MadNLP | 3.47404165e7 | 706 | 21671056 | 1 | 1.4246e-13 | false | wrong_solution | NaN | 2.1004e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 2.10e-02, above 1e-04 |
| 1.0e7 | NonlinearSolve | 4.83503542e8 | 76382 | 271310336 | 27 | 5.0785e-27 | true | ok | NaN | 4.0136e-09 | Success |
| 1.0e7 | Optim | 1.1394146e7 | 200 | 42211392 | 1 | 9.2898e-14 | false | wrong_solution | NaN | 1.4727e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.47e-02, above 1e-04 |
| 1.0e7 | SecondOrderOptimization | 2.5766375e7 | 233 | 47079504 | 1 | 9.1040e-14 | false | wrong_solution | NaN | 1.4437e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 3.0e7 | CaNNOLeS | 6.2350687e7 | 242 | 39427264 | 1 | 1.0047e-14 | false | wrong_solution | NaN | 1.1714e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.17e-02, above 1e-04 |
| 3.0e7 | Ipopt | 1.380949995e8 | 351 | 14240432 | 1 | 9.3352e-15 | false | wrong_solution | NaN | 1.0944e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.09e-02, above 1e-04 |
| 3.0e7 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e7 | LeastSquaresOptim | 9.568971665e8 | 125 | 3618592 | 7 | 2.7406e-11 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e7 | MadNLP | 3.4713833e7 | 706 | 21671056 | 1 | 2.2769e-14 | false | wrong_solution | NaN | 2.1356e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 2.14e-02, above 1e-04 |
| 3.0e7 | NonlinearSolve | 6.46863667e8 | 76384 | 290496208 | 27 | 4.6879e-28 | true | ok | NaN | 2.1643e-09 | Success |
| 3.0e7 | Optim | 1.1361333e7 | 200 | 42211392 | 1 | 5.1495e-15 | false | wrong_solution | NaN | 3.4344e-03 | converged; claimed convergence and the cost test passes, but the solution error is 3.43e-03, above 1e-04 |
| 3.0e7 | SecondOrderOptimization | 2.5624125e7 | 233 | 47079504 | 1 | 9.3351e-15 | false | wrong_solution | NaN | 1.0944e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.09e-02, above 1e-04 |
| 1.0e8 | CaNNOLeS | 6.2884834e7 | 242 | 39427264 | 1 | 6.8207e-16 | false | wrong_solution | NaN | 6.5590e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 6.56e-03, above 1e-04 |
| 1.0e8 | Ipopt | 1.39714583e8 | 351 | 14240432 | 1 | 5.8955e-16 | false | wrong_solution | NaN | 5.2870e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 5.29e-03, above 1e-04 |
| 1.0e8 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e8 | LeastSquaresOptim | 1.165859084e9 | 127 | 3667776 | 7 | 7.3287e-12 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e8 | MadNLP | 3.4967084e7 | 706 | 21671056 | 1 | 1.7225e-15 | false | wrong_solution | NaN | 1.1563e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.16e-02, above 1e-04 |
| 1.0e8 | NonlinearSolve | 7.500041875e8 | 76396 | 288726928 | 28 | 5.0510e-27 | true | ok | NaN | 4.6371e-08 | Success |
| 1.0e8 | Optim | 1.1443271e7 | 200 | 42211392 | 1 | 1.9118e-15 | false | wrong_solution | NaN | 1.4440e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e8 | SecondOrderOptimization | 2.5778625e7 | 233 | 47079504 | 1 | 5.8967e-16 | false | wrong_solution | NaN | 5.2870e-03 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 5.29e-03, above 1e-04 |

---

## Recommendation Followed

What each row other than SecondOrderOptimization's ran of the case's recommendation: its package's method for the recommended iterator where it has one, else its nearest, and the package's option for the recommended linear solve where it offers one, else its default.

| Size | Row | Iterator | Linear Solve |
|:---|:---|:---|:---|
| 10.0 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 10.0 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 10.0 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 10.0 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 10.0 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 10.0 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 10.0 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 30.0 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 30.0 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 30.0 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 30.0 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 30.0 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 30.0 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 30.0 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 100.0 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 100.0 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 100.0 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 100.0 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 100.0 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 100.0 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 100.0 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 300.0 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 300.0 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 300.0 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 300.0 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 300.0 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 300.0 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 300.0 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1000.0 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1000.0 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1000.0 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 1000.0 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 1000.0 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 1000.0 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 1000.0 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3000.0 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 3000.0 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 3000.0 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 3000.0 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 3000.0 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 3000.0 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 3000.0 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10000.0 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 10000.0 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 10000.0 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 10000.0 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 10000.0 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 10000.0 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 10000.0 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 30000.0 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 30000.0 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 30000.0 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 30000.0 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 30000.0 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 30000.0 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 30000.0 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 100000.0 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 100000.0 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 100000.0 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 100000.0 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 100000.0 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 100000.0 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 100000.0 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 300000.0 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 300000.0 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 300000.0 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 300000.0 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 300000.0 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 300000.0 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 300000.0 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e6 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e6 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e6 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e6 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 1.0e6 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = CHOLMODSolver |
| 1.0e6 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = CHOLMODFactorization() |
| 1.0e6 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3.0e6 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 3.0e6 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 3.0e6 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 3.0e6 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 3.0e6 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 3.0e6 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: LinearSolve's QRFactorization is far slower than the default on a sparse Jacobian (no sparse QR option) |
| 3.0e6 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e7 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e7 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e7 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e7 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 1.0e7 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 1.0e7 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: LinearSolve's QRFactorization is far slower than the default on a sparse Jacobian (no sparse QR option) |
| 1.0e7 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3.0e7 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 3.0e7 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 3.0e7 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 3.0e7 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 3.0e7 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 3.0e7 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: LinearSolve's QRFactorization is far slower than the default on a sparse Jacobian (no sparse QR option) |
| 3.0e7 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e8 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e8 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e8 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e8 | LeastSquaresOptim | yes: Dogleg() | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 1.0e8 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 1.0e8 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: LinearSolve's QRFactorization is far slower than the default on a sparse Jacobian (no sparse QR option) |
| 1.0e8 | Optim | no: runs Newton() (backtracking line search): Optim's NewtonTrustRegion needs a dense Hessian | no: no counterpart: Optim's Newton methods have no linear-solver option |
