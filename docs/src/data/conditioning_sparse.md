# Benchmark Results: Sparse Conditioning Sweep

- **Category**: large_sparse
- **Scaling Metric**: Condition Number κ
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T19:11:57
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=8, Julia threads=8, BLAS threads=8
- **Git Commit**: b267f1d-dirty
- **Dependency Commits**: BlockLinearSystems v0.3.9, DampedLinearSolve v0.2.1, NLLSModel v0.3.1, OptimizationVariableInterface v0.3.0, SecondOrderOptimization v0.3.1

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 10.0 | JuMP | 10500.0 | 1 | 16 | 8.89575e6 | 1 | 32 |
| 10.0 | NLLSModel (Sparse) | 10500.0 | 1 | 16 | 475583.0 | 1 | 64 |
| 10.0 | Standalone (Sparse) | 92291.0 | 1 | 16 | 2.087417e6 | 25 | 7897712 |
| 30.0 | JuMP | 10459.0 | 1 | 16 | 8.961125e6 | 1 | 32 |
| 30.0 | NLLSModel (Sparse) | 10500.0 | 1 | 16 | 880375.0 | 1 | 64 |
| 30.0 | Standalone (Sparse) | 91625.0 | 1 | 16 | 2.01725e6 | 25 | 7897712 |
| 100.0 | JuMP | 10500.0 | 1 | 16 | 8.904167e6 | 1 | 32 |
| 100.0 | NLLSModel (Sparse) | 10666.0 | 1 | 16 | 486625.0 | 1 | 64 |
| 100.0 | Standalone (Sparse) | 91917.0 | 1 | 16 | 2.04575e6 | 25 | 7897712 |
| 300.0 | JuMP | 10417.0 | 1 | 16 | 8.844375e6 | 1 | 32 |
| 300.0 | NLLSModel (Sparse) | 10708.0 | 1 | 16 | 465959.0 | 1 | 64 |
| 300.0 | Standalone (Sparse) | 92792.0 | 1 | 16 | 2.050792e6 | 25 | 7897712 |
| 1000.0 | JuMP | 10458.0 | 1 | 16 | 8.927541e6 | 1 | 32 |
| 1000.0 | NLLSModel (Sparse) | 10542.0 | 1 | 16 | 478667.0 | 1 | 64 |
| 1000.0 | Standalone (Sparse) | 90042.0 | 1 | 16 | 2.065083e6 | 25 | 7897712 |
| 3000.0 | JuMP | 10542.0 | 1 | 16 | 8.863209e6 | 1 | 32 |
| 3000.0 | NLLSModel (Sparse) | 10667.0 | 1 | 16 | 591958.0 | 1 | 64 |
| 3000.0 | Standalone (Sparse) | 90291.0 | 1 | 16 | 2.062541e6 | 25 | 7897712 |
| 10000.0 | JuMP | 10583.0 | 1 | 16 | 8.903917e6 | 1 | 32 |
| 10000.0 | NLLSModel (Sparse) | 10750.0 | 1 | 16 | 462959.0 | 1 | 64 |
| 10000.0 | Standalone (Sparse) | 90542.0 | 1 | 16 | 2.022459e6 | 25 | 7897712 |
| 30000.0 | JuMP | 10458.0 | 1 | 16 | 8.886666e6 | 1 | 32 |
| 30000.0 | NLLSModel (Sparse) | 10542.0 | 1 | 16 | 478375.0 | 1 | 64 |
| 30000.0 | Standalone (Sparse) | 94750.0 | 1 | 16 | 2.058875e6 | 25 | 7897712 |
| 100000.0 | JuMP | 10500.0 | 1 | 16 | 8.820458e6 | 1 | 32 |
| 100000.0 | NLLSModel (Sparse) | 10709.0 | 1 | 16 | 454875.0 | 1 | 64 |
| 100000.0 | Standalone (Sparse) | 93042.0 | 1 | 16 | 2.034792e6 | 25 | 7897712 |
| 300000.0 | JuMP | 10541.0 | 1 | 16 | 8.898917e6 | 1 | 32 |
| 300000.0 | NLLSModel (Sparse) | 10917.0 | 1 | 16 | 781792.0 | 1 | 64 |
| 300000.0 | Standalone (Sparse) | 90667.0 | 1 | 16 | 2.052458e6 | 25 | 7897712 |
| 1.0e6 | JuMP | 10541.0 | 1 | 16 | 9.082667e6 | 1 | 32 |
| 1.0e6 | NLLSModel (Sparse) | 10541.0 | 1 | 16 | 479458.0 | 1 | 64 |
| 1.0e6 | Standalone (Sparse) | 94834.0 | 1 | 16 | 2.039041e6 | 25 | 7897712 |
| 3.0e6 | JuMP | 10500.0 | 1 | 16 | 9.080292e6 | 1 | 32 |
| 3.0e6 | NLLSModel (Sparse) | 10584.0 | 1 | 16 | 490958.0 | 1 | 64 |
| 3.0e6 | Standalone (Sparse) | 94458.0 | 1 | 16 | 2.082042e6 | 25 | 7897712 |
| 1.0e7 | JuMP | 10459.0 | 1 | 16 | 8.927875e6 | 1 | 32 |
| 1.0e7 | NLLSModel (Sparse) | 10667.0 | 1 | 16 | 854875.0 | 1 | 64 |
| 1.0e7 | Standalone (Sparse) | 94167.0 | 1 | 16 | 2.0585e6 | 25 | 7897712 |
| 3.0e7 | JuMP | 10459.0 | 1 | 16 | 9.056583e6 | 1 | 32 |
| 3.0e7 | NLLSModel (Sparse) | 10792.0 | 1 | 16 | 754000.0 | 1 | 64 |
| 3.0e7 | Standalone (Sparse) | 90125.0 | 1 | 16 | 2.069083e6 | 25 | 7897712 |
| 1.0e8 | JuMP | 10459.0 | 1 | 16 | 8.997292e6 | 1 | 32 |
| 1.0e8 | NLLSModel (Sparse) | 10625.0 | 1 | 16 | 564000.0 | 1 | 64 |
| 1.0e8 | Standalone (Sparse) | 90750.0 | 1 | 16 | 2.084292e6 | 25 | 7897712 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommendations are pinned: computed before this run (`data/pinned_recommendations.toml`), not asked again. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 10.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.025624125 |
| 30.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.025364375 |
| 100.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.023767458 |
| 300.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.025032916 |
| 1000.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.024754542 |
| 3000.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.02427075 |
| 10000.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.025202041 |
| 30000.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.024449125 |
| 100000.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.024342333 |
| 300000.0 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.025734042 |
| 1.0e6 | hessian | none | sparse | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.024494542 |
| 3.0e6 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 1.167784958 |
| 1.0e7 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.530098834 |
| 3.0e7 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.5529135 |
| 1.0e8 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.551689792 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 10.0 | CaNNOLeS | 1.15422958e8 | 256 | 40214016 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | first\_order |
| 10.0 | Ipopt | 1.541915208e9 | 479 | 17390896 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | first\_order |
| 10.0 | JSOSolvers | 1.719578375e9 | 1406 | 110394768 | 11 | 2.2400e-15 | true | ok | NaN | 3.4975e-09 | first\_order |
| 10.0 | LeastSquaresOptim | 9.9302708e7 | 122 | 3456976 | 8 | 4.1853e-26 | true | ok | NaN | 1.4353e-14 | converged |
| 10.0 | MadNLP | 6.6067646e7 | 726 | 38776128 | 3 | 2.2497e-17 | true | ok | NaN | 3.6137e-10 | SOLVE\_SUCCEEDED |
| 10.0 | NonlinearSolve | 2.86138333e8 | 2942 | 684546096 | 16 | 9.6258e-28 | true | ok | NaN | 1.9492e-15 | Success |
| 10.0 | Optim | 3.31513545e7 | 414 | 95039136 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | converged |
| 10.0 | SecondOrderOptimization | 4.0208209e7 | 516 | 85925616 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | grad\_tol |
| 30.0 | CaNNOLeS | 1.20351792e8 | 256 | 40214016 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | first\_order |
| 30.0 | Ipopt | 1.467924958e9 | 479 | 17390896 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | first\_order |
| 30.0 | JSOSolvers | 3.4145135e9 | 2850 | 226818704 | 12 | 1.3528e-14 | true | ok | NaN | 2.2748e-08 | first\_order |
| 30.0 | LeastSquaresOptim | 2.09357166e8 | 128 | 3467824 | 8 | 8.1400e-25 | true | ok | NaN | 1.7747e-13 | converged |
| 30.0 | MadNLP | 6.60801465e7 | 726 | 38776128 | 3 | 1.7400e-18 | true | ok | NaN | 3.0339e-10 | SOLVE\_SUCCEEDED |
| 30.0 | NonlinearSolve | 2.846306045e8 | 2921 | 682710608 | 17 | 6.7442e-29 | true | ok | NaN | 6.2531e-16 | Success |
| 30.0 | Optim | 3.2167292e7 | 414 | 95039136 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | converged |
| 30.0 | SecondOrderOptimization | 2.50034165e7 | 511 | 85925536 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | grad\_tol |
| 100.0 | CaNNOLeS | 1.18294709e8 | 256 | 40214016 | 3 | 8.7078e-23 | true | ok | NaN | 6.7524e-12 | first\_order |
| 100.0 | Ipopt | 1.578586584e9 | 479 | 17390896 | 3 | 8.7077e-23 | true | ok | NaN | 6.7523e-12 | first\_order |
| 100.0 | JSOSolvers | 7.543804208e9 | 6463 | 518402864 | 11 | 1.8185e-13 | true | ok | NaN | 2.9311e-07 | first\_order |
| 100.0 | LeastSquaresOptim | 4.91329542e8 | 142 | 3525392 | 8 | 2.2951e-22 | true | ok | NaN | 1.0786e-11 | converged |
| 100.0 | MadNLP | 6.6047208e7 | 726 | 38776128 | 3 | 1.3861e-19 | true | ok | NaN | 2.8584e-10 | SOLVE\_SUCCEEDED |
| 100.0 | NonlinearSolve | 2.750351045e8 | 2849 | 658427760 | 16 | 1.6348e-26 | true | ok | NaN | 7.4092e-14 | Success |
| 100.0 | Optim | 3.2582125e7 | 414 | 95039136 | 3 | 8.7076e-23 | true | ok | NaN | 6.7523e-12 | converged |
| 100.0 | SecondOrderOptimization | 2.6026167e7 | 511 | 85925536 | 3 | 8.7077e-23 | true | ok | NaN | 6.7523e-12 | grad\_tol |
| 300.0 | CaNNOLeS | 1.2445525e8 | 256 | 40214016 | 3 | 9.3572e-24 | true | ok | NaN | 6.6523e-12 | first\_order |
| 300.0 | Ipopt | 1.59446975e9 | 479 | 17390896 | 3 | 9.3566e-24 | true | ok | NaN | 6.6523e-12 | first\_order |
| 300.0 | JSOSolvers | 1.9670612709e10 | 15596 | 1255229840 | 12 | 2.2449e-12 | true | ok | NaN | 3.3655e-06 | first\_order |
| 300.0 | LeastSquaresOptim | 1.028138292e9 | 146 | 3623760 | 8 | 2.1497e-19 | true | ok | NaN | 1.0342e-09 | converged |
| 300.0 | MadNLP | 6.54242295e7 | 726 | 38776128 | 3 | 1.4878e-20 | true | ok | NaN | 2.8103e-10 | SOLVE\_SUCCEEDED |
| 300.0 | NonlinearSolve | 2.74836979e8 | 2849 | 658427760 | 16 | 1.7269e-27 | true | ok | NaN | 7.0439e-14 | Success |
| 300.0 | Optim | 3.24174375e7 | 414 | 98758304 | 3 | 9.3571e-24 | true | ok | NaN | 6.6524e-12 | converged |
| 300.0 | SecondOrderOptimization | 2.5444063e7 | 511 | 85925536 | 3 | 9.3577e-24 | true | ok | NaN | 6.6523e-12 | grad\_tol |
| 1000.0 | CaNNOLeS | 1.22333125e8 | 256 | 40214016 | 3 | 8.3261e-25 | true | ok | NaN | 6.6175e-12 | first\_order |
| 1000.0 | Ipopt | 1.615829625e9 | 479 | 17390896 | 3 | 8.3257e-25 | true | ok | NaN | 6.6170e-12 | first\_order |
| 1000.0 | JSOSolvers | 3.0035454208e10 | 25032 | 2016705040 | 10 | 6.5713e-09 | false | timeout | NaN | 6.0463e-04 | max\_time; cost test passes |
| 1000.0 | LeastSquaresOptim | 2.098930625e9 | 162 | 3908688 | 8 | 1.5122e-16 | true | ok | NaN | 6.8224e-08 | converged |
| 1000.0 | MadNLP | 4.821875e7 | 704 | 38775120 | 2 | 3.1538e-11 | true | ok | NaN | 4.3114e-05 | SOLVE\_SUCCEEDED |
| 1000.0 | NonlinearSolve | 2.828099795e8 | 2931 | 676648656 | 16 | 2.0438e-28 | true | ok | NaN | 6.8954e-14 | Success |
| 1000.0 | Optim | 2.2732917e7 | 307 | 68625264 | 2 | 2.5858e-12 | true | ok | NaN | 1.1489e-05 | converged |
| 1000.0 | SecondOrderOptimization | 2.2457791e7 | 496 | 77225168 | 2 | 2.5858e-12 | true | ok | NaN | 1.1489e-05 | grad\_tol |
| 3000.0 | CaNNOLeS | 1.26457896e8 | 256 | 40214016 | 3 | 9.2160e-26 | true | ok | NaN | 6.6025e-12 | first\_order |
| 3000.0 | Ipopt | 1.547758333e9 | 479 | 17390896 | 3 | 9.2121e-26 | true | ok | NaN | 6.6011e-12 | first\_order |
| 3000.0 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3000.0 | LeastSquaresOptim | 4.270875167e9 | 166 | 4154512 | 8 | 4.0231e-13 | true | ok | NaN | 1.1970e-05 | converged |
| 3000.0 | MadNLP | 4.77665625e7 | 704 | 38775120 | 2 | 3.4976e-12 | true | ok | NaN | 4.3075e-05 | SOLVE\_SUCCEEDED |
| 3000.0 | NonlinearSolve | 2.754633545e8 | 2933 | 660264256 | 15 | 9.0972e-27 | true | ok | NaN | 1.6548e-12 | Success |
| 3000.0 | Optim | 2.2703583e7 | 307 | 68625264 | 2 | 2.8663e-13 | true | ok | NaN | 1.1479e-05 | converged |
| 3000.0 | SecondOrderOptimization | 2.6802417e7 | 484 | 77224976 | 2 | 2.8663e-13 | true | ok | NaN | 1.1479e-05 | grad\_tol |
| 10000.0 | CaNNOLeS | 9.2539625e7 | 249 | 39689568 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | first\_order |
| 10000.0 | Ipopt | 1.215686917e9 | 415 | 15815664 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | first\_order |
| 10000.0 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 10000.0 | LeastSquaresOptim | 8.003842458e9 | 178 | 4564304 | 8 | 1.5828e-09 | false | wrong_solution | NaN | 2.9657e-03 | converged; claimed convergence and the cost test passes, but the solution error is 2.97e-03, above 1e-04 |
| 10000.0 | MadNLP | 4.82900415e7 | 704 | 38775120 | 2 | 3.1432e-13 | true | ok | NaN | 4.3033e-05 | SOLVE\_SUCCEEDED |
| 10000.0 | NonlinearSolve | 2.835215e8 | 2929 | 678483776 | 15 | 9.0574e-28 | true | ok | NaN | 1.6469e-12 | Success |
| 10000.0 | Optim | 2.27385e7 | 307 | 69952368 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | converged |
| 10000.0 | SecondOrderOptimization | 2.6645625e7 | 494 | 77225136 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | grad\_tol |
| 30000.0 | CaNNOLeS | 9.7823375e7 | 249 | 39689568 | 2 | 2.8548e-15 | true | ok | NaN | 1.1445e-05 | first\_order |
| 30000.0 | Ipopt | 1.228075583e9 | 415 | 15815664 | 2 | 2.8548e-15 | true | ok | NaN | 1.1445e-05 | first\_order |
| 30000.0 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 30000.0 | LeastSquaresOptim | 7.812424041e9 | 171 | 4819456 | 7 | 7.7972e-07 | false | wrong_solution | NaN | 2.0185e-01 | converged; claimed convergence and the cost test passes, but the solution error is 2.02e-01, above 1e-04 |
| 30000.0 | MadNLP | 4.7692166e7 | 704 | 38775120 | 2 | 3.4830e-14 | true | ok | NaN | 4.2941e-05 | SOLVE\_SUCCEEDED |
| 30000.0 | NonlinearSolve | 2.694475415e8 | 2777 | 648104288 | 15 | 2.1640e-28 | true | ok | NaN | 2.3136e-12 | Success |
| 30000.0 | Optim | 2.275275e7 | 307 | 71279472 | 2 | 2.8546e-15 | true | ok | NaN | 1.1444e-05 | converged |
| 30000.0 | SecondOrderOptimization | 1.9718e7 | 484 | 77224976 | 2 | 2.8546e-15 | true | ok | NaN | 1.1444e-05 | grad\_tol |
| 100000.0 | CaNNOLeS | 9.30336455e7 | 249 | 39689568 | 2 | 2.5488e-16 | true | ok | NaN | 1.1365e-05 | first\_order |
| 100000.0 | Ipopt | 1.142799583e9 | 415 | 15815664 | 2 | 2.5488e-16 | true | ok | NaN | 1.1365e-05 | first\_order |
| 100000.0 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 100000.0 | LeastSquaresOptim | 1.290043667e9 | 126 | 3550288 | 6 | 1.1771e-06 | false | wrong_solution | NaN | 8.1649e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 100000.0 | MadNLP | 4.7810792e7 | 704 | 38775120 | 2 | 3.1065e-15 | true | ok | NaN | 4.2634e-05 | SOLVE\_SUCCEEDED |
| 100000.0 | NonlinearSolve | 2.68350396e8 | 2801 | 649939824 | 14 | 1.5946e-26 | true | ok | NaN | 8.0928e-11 | Success |
| 100000.0 | Optim | 2.2638375e7 | 334 | 71279904 | 2 | 2.5494e-16 | true | ok | NaN | 1.1366e-05 | converged |
| 100000.0 | SecondOrderOptimization | 2.14747705e7 | 484 | 77224976 | 2 | 2.5494e-16 | true | ok | NaN | 1.1366e-05 | grad\_tol |
| 300000.0 | CaNNOLeS | 9.4662417e7 | 249 | 39689568 | 2 | 2.7693e-17 | true | ok | NaN | 1.1147e-05 | first\_order |
| 300000.0 | Ipopt | 1.232962917e9 | 415 | 15815664 | 2 | 2.7693e-17 | true | ok | NaN | 1.1147e-05 | first\_order |
| 300000.0 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 300000.0 | LeastSquaresOptim | 5.12282812e8 | 118 | 3492816 | 6 | 1.3158e-07 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 300000.0 | MadNLP | 4.7629167e7 | 704 | 38775120 | 2 | 3.3745e-16 | true | ok | NaN | 4.1858e-05 | SOLVE\_SUCCEEDED |
| 300000.0 | NonlinearSolve | 2.68400896e8 | 2804 | 649939872 | 14 | 1.6594e-27 | true | ok | NaN | 7.4356e-11 | Success |
| 300000.0 | Optim | 2.2765709e7 | 307 | 68625264 | 2 | 2.7801e-17 | true | ok | NaN | 1.1173e-05 | converged |
| 300000.0 | SecondOrderOptimization | 1.9234334e7 | 484 | 77224976 | 2 | 2.7801e-17 | true | ok | NaN | 1.1173e-05 | grad\_tol |
| 1.0e6 | CaNNOLeS | 9.3400167e7 | 249 | 39689568 | 2 | 2.3132e-18 | true | ok | NaN | 1.0477e-05 | first\_order |
| 1.0e6 | Ipopt | 1.183247458e9 | 415 | 15815664 | 2 | 2.3133e-18 | true | ok | NaN | 1.0478e-05 | first\_order |
| 1.0e6 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e6 | LeastSquaresOptim | 5.77564521e8 | 123 | 3536640 | 7 | 1.2091e-08 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e6 | MadNLP | 4.7813958e7 | 704 | 38775120 | 2 | 2.7025e-17 | true | ok | NaN | 3.8690e-05 | SOLVE\_SUCCEEDED |
| 1.0e6 | NonlinearSolve | 2.776211875e8 | 2885 | 668160752 | 14 | 1.6949e-28 | true | ok | NaN | 5.8536e-11 | Success |
| 1.0e6 | Optim | 2.2768209e7 | 307 | 68625264 | 2 | 2.3210e-18 | true | ok | NaN | 1.0499e-05 | converged |
| 1.0e6 | SecondOrderOptimization | 1.91924165e7 | 484 | 77224976 | 2 | 2.3206e-18 | true | ok | NaN | 1.0499e-05 | grad\_tol |
| 3.0e6 | CaNNOLeS | 9.2742334e7 | 249 | 39689568 | 2 | 2.1261e-19 | true | ok | NaN | 9.0489e-06 | first\_order |
| 3.0e6 | Ipopt | 1.19316525e9 | 415 | 15815664 | 2 | 2.1241e-19 | true | ok | NaN | 9.0447e-06 | first\_order |
| 3.0e6 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e6 | LeastSquaresOptim | 7.16927354e8 | 123 | 3536640 | 7 | 1.4240e-09 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e6 | MadNLP | 3.60654165e7 | 706 | 21671056 | 1 | 1.0417e-12 | false | wrong_solution | NaN | 1.6251e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.63e-02, above 1e-04 |
| 3.0e6 | NonlinearSolve | 2.72901229e8 | 76034 | 144047600 | 13 | 8.0790e-27 | true | ok | NaN | 1.5361e-09 | Success |
| 3.0e6 | Optim | 1.31402715e7 | 200 | 42211392 | 1 | 1.0214e-12 | false | wrong_solution | NaN | 1.5935e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.59e-02, above 1e-04 |
| 3.0e6 | SecondOrderOptimization | 2.44650415e7 | 233 | 51372336 | 1 | 1.0364e-12 | false | wrong_solution | NaN | 1.6170e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.62e-02, above 1e-04 |
| 1.0e7 | CaNNOLeS | 6.848925e7 | 242 | 39165120 | 1 | 9.0793e-14 | false | wrong_solution | NaN | 1.4401e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e7 | Ipopt | 7.259662915e8 | 351 | 14240432 | 1 | 9.1042e-14 | false | wrong_solution | NaN | 1.4437e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e7 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e7 | LeastSquaresOptim | 1.080008375e9 | 123 | 3536640 | 7 | 1.5519e-10 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e7 | MadNLP | 3.62008745e7 | 706 | 21671056 | 1 | 1.4246e-13 | false | wrong_solution | NaN | 2.1004e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 2.10e-02, above 1e-04 |
| 1.0e7 | NonlinearSolve | 6.643215415e8 | 76382 | 265117184 | 27 | 4.9224e-27 | true | ok | NaN | 3.9571e-09 | Success |
| 1.0e7 | Optim | 1.2859479e7 | 200 | 42211392 | 1 | 9.2898e-14 | false | wrong_solution | NaN | 1.4727e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.47e-02, above 1e-04 |
| 1.0e7 | SecondOrderOptimization | 2.8275062e7 | 233 | 47079728 | 1 | 9.1040e-14 | false | wrong_solution | NaN | 1.4437e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 3.0e7 | CaNNOLeS | 6.811625e7 | 242 | 39165120 | 1 | 1.0047e-14 | false | wrong_solution | NaN | 1.1714e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.17e-02, above 1e-04 |
| 3.0e7 | Ipopt | 7.476941665e8 | 351 | 14240432 | 1 | 9.3352e-15 | false | wrong_solution | NaN | 1.0944e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.09e-02, above 1e-04 |
| 3.0e7 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e7 | LeastSquaresOptim | 1.314099708e9 | 125 | 3618592 | 7 | 2.7406e-11 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e7 | MadNLP | 3.61687495e7 | 706 | 21671056 | 1 | 2.2769e-14 | false | wrong_solution | NaN | 2.1356e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 2.14e-02, above 1e-04 |
| 3.0e7 | NonlinearSolve | 1.0566705e9 | 76394 | 270409584 | 27 | 6.1945e-28 | true | ok | NaN | 2.9864e-09 | Success |
| 3.0e7 | Optim | 1.2837396e7 | 200 | 42211392 | 1 | 5.1495e-15 | false | wrong_solution | NaN | 3.4344e-03 | converged; claimed convergence and the cost test passes, but the solution error is 3.43e-03, above 1e-04 |
| 3.0e7 | SecondOrderOptimization | 2.50352915e7 | 233 | 47079728 | 1 | 9.3351e-15 | false | wrong_solution | NaN | 1.0944e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.09e-02, above 1e-04 |
| 1.0e8 | CaNNOLeS | 6.7781958e7 | 242 | 39165120 | 1 | 6.8207e-16 | false | wrong_solution | NaN | 6.5590e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 6.56e-03, above 1e-04 |
| 1.0e8 | Ipopt | 7.77896375e8 | 351 | 14240432 | 1 | 5.8955e-16 | false | wrong_solution | NaN | 5.2870e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 5.29e-03, above 1e-04 |
| 1.0e8 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e8 | LeastSquaresOptim | 1.53136425e9 | 127 | 3667776 | 7 | 7.3287e-12 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e8 | MadNLP | 3.61083955e7 | 706 | 21671056 | 1 | 1.7225e-15 | false | wrong_solution | NaN | 1.1563e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.16e-02, above 1e-04 |
| 1.0e8 | NonlinearSolve | 1.140909084e9 | 76384 | 281222864 | 28 | 2.3827e-27 | true | ok | NaN | 2.2249e-08 | Success |
| 1.0e8 | Optim | 1.2881604e7 | 220 | 42211712 | 1 | 1.9118e-15 | false | wrong_solution | NaN | 1.4440e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e8 | SecondOrderOptimization | 2.46737295e7 | 233 | 47079728 | 1 | 5.8967e-16 | false | wrong_solution | NaN | 5.2870e-03 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 5.29e-03, above 1e-04 |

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
