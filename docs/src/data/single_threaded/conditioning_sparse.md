# Benchmark Results: Sparse Conditioning Sweep

- **Category**: large_sparse
- **Scaling Metric**: Condition Number κ
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T23:49:54
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=1, Julia threads=1, BLAS threads=1
- **Git Commit**: 47f0ed1
- **Dependency Commits**: BlockLinearSystems v0.3.9, DampedLinearSolve v0.2.1, NLLSModel v0.3.1, OptimizationVariableInterface v0.3.0, SecondOrderOptimization v0.3.1

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 10.0 | JuMP | 5.81875e6 | 1 | 16 | 1.4655875e7 | 1 | 32 |
| 10.0 | NLLSModel (Sparse) | 71875.0 | 1 | 16 | 1.286917e6 | 1 | 64 |
| 10.0 | Standalone (Sparse) | 93417.0 | 1 | 16 | 1.953625e6 | 25 | 7897712 |
| 30.0 | JuMP | 5.9355e6 | 1 | 16 | 1.4704125e7 | 1 | 32 |
| 30.0 | NLLSModel (Sparse) | 71917.0 | 1 | 16 | 1.285167e6 | 1 | 64 |
| 30.0 | Standalone (Sparse) | 91833.0 | 1 | 16 | 2.00975e6 | 25 | 7897712 |
| 100.0 | JuMP | 5.979708e6 | 1 | 16 | 1.481075e7 | 1 | 32 |
| 100.0 | NLLSModel (Sparse) | 71916.0 | 1 | 16 | 1.299416e6 | 1 | 64 |
| 100.0 | Standalone (Sparse) | 91792.0 | 1 | 16 | 2.052958e6 | 25 | 7897712 |
| 300.0 | JuMP | 5.804625e6 | 1 | 16 | 1.4710708e7 | 1 | 32 |
| 300.0 | NLLSModel (Sparse) | 71958.0 | 1 | 16 | 1.285375e6 | 1 | 64 |
| 300.0 | Standalone (Sparse) | 91916.0 | 1 | 16 | 2.057125e6 | 25 | 7897712 |
| 1000.0 | JuMP | 5.829459e6 | 1 | 16 | 1.4740875e7 | 1 | 32 |
| 1000.0 | NLLSModel (Sparse) | 71916.0 | 1 | 16 | 1.288792e6 | 1 | 64 |
| 1000.0 | Standalone (Sparse) | 91667.0 | 1 | 16 | 1.989958e6 | 25 | 7897712 |
| 3000.0 | JuMP | 5.764875e6 | 1 | 16 | 1.4674042e7 | 1 | 32 |
| 3000.0 | NLLSModel (Sparse) | 71875.0 | 1 | 16 | 1.280792e6 | 1 | 64 |
| 3000.0 | Standalone (Sparse) | 91958.0 | 1 | 16 | 1.993583e6 | 25 | 7897712 |
| 10000.0 | JuMP | 5.934083e6 | 1 | 16 | 1.5065834e7 | 1 | 32 |
| 10000.0 | NLLSModel (Sparse) | 72000.0 | 1 | 16 | 1.290875e6 | 1 | 64 |
| 10000.0 | Standalone (Sparse) | 93208.0 | 1 | 16 | 2.1175e6 | 25 | 7897712 |
| 30000.0 | JuMP | 5.773792e6 | 1 | 16 | 1.4797542e7 | 1 | 32 |
| 30000.0 | NLLSModel (Sparse) | 71875.0 | 1 | 16 | 1.286e6 | 1 | 64 |
| 30000.0 | Standalone (Sparse) | 91959.0 | 1 | 16 | 2.049917e6 | 25 | 7897712 |
| 100000.0 | JuMP | 5.925208e6 | 1 | 16 | 1.5045375e7 | 1 | 32 |
| 100000.0 | NLLSModel (Sparse) | 71917.0 | 1 | 16 | 1.28725e6 | 1 | 64 |
| 100000.0 | Standalone (Sparse) | 94667.0 | 1 | 16 | 2.060792e6 | 25 | 7897712 |
| 300000.0 | JuMP | 6.004667e6 | 1 | 16 | 1.4818458e7 | 1 | 32 |
| 300000.0 | NLLSModel (Sparse) | 71875.0 | 1 | 16 | 1.283334e6 | 1 | 64 |
| 300000.0 | Standalone (Sparse) | 102000.0 | 1 | 16 | 2.088917e6 | 25 | 7897712 |
| 1.0e6 | JuMP | 5.785042e6 | 1 | 16 | 1.4676e7 | 1 | 32 |
| 1.0e6 | NLLSModel (Sparse) | 72166.0 | 1 | 16 | 1.285208e6 | 1 | 64 |
| 1.0e6 | Standalone (Sparse) | 92542.0 | 1 | 16 | 2.053333e6 | 25 | 7897712 |
| 3.0e6 | JuMP | 5.825833e6 | 1 | 16 | 1.4667708e7 | 1 | 32 |
| 3.0e6 | NLLSModel (Sparse) | 71959.0 | 1 | 16 | 1.2815e6 | 1 | 64 |
| 3.0e6 | Standalone (Sparse) | 92709.0 | 1 | 16 | 2.036708e6 | 25 | 7897712 |
| 1.0e7 | JuMP | 5.897208e6 | 1 | 16 | 1.4604833e7 | 1 | 32 |
| 1.0e7 | NLLSModel (Sparse) | 71959.0 | 1 | 16 | 1.291125e6 | 1 | 64 |
| 1.0e7 | Standalone (Sparse) | 91875.0 | 1 | 16 | 2.078042e6 | 25 | 7897712 |
| 3.0e7 | JuMP | 5.889167e6 | 1 | 16 | 1.4822625e7 | 1 | 32 |
| 3.0e7 | NLLSModel (Sparse) | 71917.0 | 1 | 16 | 1.291e6 | 1 | 64 |
| 3.0e7 | Standalone (Sparse) | 92625.0 | 1 | 16 | 2.06275e6 | 25 | 7897712 |
| 1.0e8 | JuMP | 5.953375e6 | 1 | 16 | 1.4949625e7 | 1 | 32 |
| 1.0e8 | NLLSModel (Sparse) | 71916.0 | 1 | 16 | 1.292708e6 | 1 | 64 |
| 1.0e8 | Standalone (Sparse) | 92583.0 | 1 | 16 | 2.0675e6 | 25 | 7897712 |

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
| 10.0 | CaNNOLeS | 1.1242375e8 | 281 | 40018096 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | first\_order |
| 10.0 | Ipopt | 2.513765835e8 | 479 | 17390896 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | first\_order |
| 10.0 | JSOSolvers | 1.554649125e9 | 1406 | 110394768 | 11 | 2.2400e-15 | true | ok | NaN | 3.4975e-09 | first\_order |
| 10.0 | LeastSquaresOptim | 9.15685e7 | 122 | 3456976 | 8 | 4.1853e-26 | true | ok | NaN | 1.4353e-14 | converged |
| 10.0 | MadNLP | 6.0909229e7 | 759 | 38776656 | 3 | 2.2497e-17 | true | ok | NaN | 3.6137e-10 | SOLVE\_SUCCEEDED |
| 10.0 | NonlinearSolve | 2.69187208e8 | 2937 | 684546016 | 16 | 9.5908e-28 | true | ok | NaN | 1.9505e-15 | Success |
| 10.0 | Optim | 3.1043e7 | 414 | 95039136 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | converged |
| 10.0 | SecondOrderOptimization | 3.0876958e7 | 379 | 82770800 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | grad\_tol |
| 30.0 | CaNNOLeS | 1.142814795e8 | 256 | 40017408 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | first\_order |
| 30.0 | Ipopt | 2.54466458e8 | 479 | 17390896 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | first\_order |
| 30.0 | JSOSolvers | 3.109625917e9 | 2850 | 226818704 | 12 | 1.3528e-14 | true | ok | NaN | 2.2748e-08 | first\_order |
| 30.0 | LeastSquaresOptim | 1.918943125e8 | 128 | 3467824 | 8 | 8.1400e-25 | true | ok | NaN | 1.7747e-13 | converged |
| 30.0 | MadNLP | 6.1374584e7 | 726 | 38776128 | 3 | 1.7400e-18 | true | ok | NaN | 3.0339e-10 | SOLVE\_SUCCEEDED |
| 30.0 | NonlinearSolve | 2.65852458e8 | 2835 | 682709232 | 17 | 6.6121e-29 | true | ok | NaN | 6.2123e-16 | Success |
| 30.0 | Optim | 3.09720625e7 | 446 | 95039648 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | converged |
| 30.0 | SecondOrderOptimization | 2.5126708e7 | 379 | 82770800 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | grad\_tol |
| 100.0 | CaNNOLeS | 1.209904585e8 | 256 | 40017408 | 3 | 8.7078e-23 | true | ok | NaN | 6.7524e-12 | first\_order |
| 100.0 | Ipopt | 2.698504165e8 | 479 | 17390896 | 3 | 8.7077e-23 | true | ok | NaN | 6.7523e-12 | first\_order |
| 100.0 | JSOSolvers | 7.862111792e9 | 6463 | 518402864 | 11 | 1.8185e-13 | true | ok | NaN | 2.9311e-07 | first\_order |
| 100.0 | LeastSquaresOptim | 4.50468959e8 | 142 | 3525392 | 8 | 2.2951e-22 | true | ok | NaN | 1.0786e-11 | converged |
| 100.0 | MadNLP | 6.189325e7 | 726 | 38776128 | 3 | 1.3861e-19 | true | ok | NaN | 2.8584e-10 | SOLVE\_SUCCEEDED |
| 100.0 | NonlinearSolve | 2.591149375e8 | 2751 | 658426192 | 16 | 1.6359e-26 | true | ok | NaN | 7.4148e-14 | Success |
| 100.0 | Optim | 3.084225e7 | 414 | 96366240 | 3 | 8.7076e-23 | true | ok | NaN | 6.7523e-12 | converged |
| 100.0 | SecondOrderOptimization | 2.5184625e7 | 394 | 82771040 | 3 | 8.7077e-23 | true | ok | NaN | 6.7523e-12 | grad\_tol |
| 300.0 | CaNNOLeS | 1.222778125e8 | 256 | 40017408 | 3 | 9.3572e-24 | true | ok | NaN | 6.6523e-12 | first\_order |
| 300.0 | Ipopt | 2.741184585e8 | 479 | 17390896 | 3 | 9.3566e-24 | true | ok | NaN | 6.6523e-12 | first\_order |
| 300.0 | JSOSolvers | 1.9533096375e10 | 15596 | 1255229840 | 12 | 2.2449e-12 | true | ok | NaN | 3.3655e-06 | first\_order |
| 300.0 | LeastSquaresOptim | 9.445766665e8 | 146 | 3623760 | 8 | 2.1497e-19 | true | ok | NaN | 1.0342e-09 | converged |
| 300.0 | MadNLP | 6.1053021e7 | 726 | 38776128 | 3 | 1.4878e-20 | true | ok | NaN | 2.8103e-10 | SOLVE\_SUCCEEDED |
| 300.0 | NonlinearSolve | 2.58505604e8 | 2845 | 658427696 | 16 | 1.7187e-27 | true | ok | NaN | 7.0113e-14 | Success |
| 300.0 | Optim | 3.1081229e7 | 414 | 95039136 | 3 | 9.3571e-24 | true | ok | NaN | 6.6524e-12 | converged |
| 300.0 | SecondOrderOptimization | 2.5359417e7 | 396 | 82771072 | 3 | 9.3577e-24 | true | ok | NaN | 6.6523e-12 | grad\_tol |
| 1000.0 | CaNNOLeS | 1.20061104e8 | 256 | 40017408 | 3 | 8.3261e-25 | true | ok | NaN | 6.6175e-12 | first\_order |
| 1000.0 | Ipopt | 2.730860215e8 | 479 | 17390896 | 3 | 8.3257e-25 | true | ok | NaN | 6.6170e-12 | first\_order |
| 1000.0 | JSOSolvers | 3.0042674083e10 | 24928 | 2008314128 | 10 | 6.6662e-09 | false | timeout | NaN | 6.0744e-04 | max\_time; cost test passes |
| 1000.0 | LeastSquaresOptim | 1.92707575e9 | 162 | 3908688 | 8 | 1.5122e-16 | true | ok | NaN | 6.8224e-08 | converged |
| 1000.0 | MadNLP | 4.4795042e7 | 704 | 38775120 | 2 | 3.1538e-11 | true | ok | NaN | 4.3114e-05 | SOLVE\_SUCCEEDED |
| 1000.0 | NonlinearSolve | 2.657915835e8 | 2927 | 676648592 | 16 | 2.0850e-28 | true | ok | NaN | 6.9501e-14 | Success |
| 1000.0 | Optim | 2.162325e7 | 307 | 68625264 | 2 | 2.5858e-12 | true | ok | NaN | 1.1489e-05 | converged |
| 1000.0 | SecondOrderOptimization | 2.0763667e7 | 352 | 74070240 | 2 | 2.5858e-12 | true | ok | NaN | 1.1489e-05 | grad\_tol |
| 3000.0 | CaNNOLeS | 1.19277729e8 | 256 | 40017408 | 3 | 9.2160e-26 | true | ok | NaN | 6.6025e-12 | first\_order |
| 3000.0 | Ipopt | 2.68868208e8 | 479 | 17390896 | 3 | 9.2121e-26 | true | ok | NaN | 6.6011e-12 | first\_order |
| 3000.0 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3000.0 | LeastSquaresOptim | 3.619567791e9 | 166 | 4154512 | 8 | 4.0231e-13 | true | ok | NaN | 1.1970e-05 | converged |
| 3000.0 | MadNLP | 4.47006665e7 | 704 | 38775120 | 2 | 3.4976e-12 | true | ok | NaN | 4.3075e-05 | SOLVE\_SUCCEEDED |
| 3000.0 | NonlinearSolve | 2.59418104e8 | 2771 | 660261664 | 15 | 9.1162e-27 | true | ok | NaN | 1.6551e-12 | Success |
| 3000.0 | Optim | 2.1737146e7 | 339 | 72148336 | 2 | 2.8663e-13 | true | ok | NaN | 1.1479e-05 | converged |
| 3000.0 | SecondOrderOptimization | 2.0808292e7 | 352 | 74070240 | 2 | 2.8663e-13 | true | ok | NaN | 1.1479e-05 | grad\_tol |
| 10000.0 | CaNNOLeS | 8.6713583e7 | 249 | 39492960 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | first\_order |
| 10000.0 | Ipopt | 1.920670835e8 | 415 | 15815664 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | first\_order |
| 10000.0 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 10000.0 | LeastSquaresOptim | 7.038654667e9 | 178 | 4564304 | 8 | 1.5828e-09 | false | wrong_solution | NaN | 2.9657e-03 | converged; claimed convergence and the cost test passes, but the solution error is 2.97e-03, above 1e-04 |
| 10000.0 | MadNLP | 4.4879583e7 | 704 | 38775120 | 2 | 3.1432e-13 | true | ok | NaN | 4.3033e-05 | SOLVE\_SUCCEEDED |
| 10000.0 | NonlinearSolve | 2.68068667e8 | 2970 | 678484432 | 15 | 9.0130e-28 | true | ok | NaN | 1.6467e-12 | Success |
| 10000.0 | Optim | 2.1575479e7 | 307 | 68625264 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | converged |
| 10000.0 | SecondOrderOptimization | 2.0748875e7 | 352 | 74070240 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | grad\_tol |
| 30000.0 | CaNNOLeS | 9.4890875e7 | 249 | 39492960 | 2 | 2.8548e-15 | true | ok | NaN | 1.1445e-05 | first\_order |
| 30000.0 | Ipopt | 2.08825041e8 | 415 | 15815664 | 2 | 2.8548e-15 | true | ok | NaN | 1.1445e-05 | first\_order |
| 30000.0 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 30000.0 | LeastSquaresOptim | 6.885165584e9 | 171 | 4819456 | 7 | 7.7972e-07 | false | wrong_solution | NaN | 2.0185e-01 | converged; claimed convergence and the cost test passes, but the solution error is 2.02e-01, above 1e-04 |
| 30000.0 | MadNLP | 4.46212085e7 | 704 | 38775120 | 2 | 3.4830e-14 | true | ok | NaN | 4.2941e-05 | SOLVE\_SUCCEEDED |
| 30000.0 | NonlinearSolve | 2.53699687e8 | 2767 | 648104128 | 15 | 2.1803e-28 | true | ok | NaN | 2.3320e-12 | Success |
| 30000.0 | Optim | 2.1680292e7 | 307 | 68625264 | 2 | 2.8546e-15 | true | ok | NaN | 1.1444e-05 | converged |
| 30000.0 | SecondOrderOptimization | 2.0915334e7 | 364 | 74070432 | 2 | 2.8546e-15 | true | ok | NaN | 1.1444e-05 | grad\_tol |
| 100000.0 | CaNNOLeS | 9.46521455e7 | 249 | 39492960 | 2 | 2.5488e-16 | true | ok | NaN | 1.1365e-05 | first\_order |
| 100000.0 | Ipopt | 2.10439625e8 | 415 | 15815664 | 2 | 2.5488e-16 | true | ok | NaN | 1.1365e-05 | first\_order |
| 100000.0 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 100000.0 | LeastSquaresOptim | 9.441243335e8 | 126 | 3550288 | 6 | 1.1771e-06 | false | wrong_solution | NaN | 8.1649e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 100000.0 | MadNLP | 4.50835e7 | 704 | 38775120 | 2 | 3.1065e-15 | true | ok | NaN | 4.2634e-05 | SOLVE\_SUCCEEDED |
| 100000.0 | NonlinearSolve | 2.549818125e8 | 2791 | 649939664 | 14 | 1.5963e-26 | true | ok | NaN | 8.0935e-11 | Success |
| 100000.0 | Optim | 2.1596375e7 | 332 | 68625664 | 2 | 2.5494e-16 | true | ok | NaN | 1.1366e-05 | converged |
| 100000.0 | SecondOrderOptimization | 2.0732125e7 | 352 | 74070240 | 2 | 2.5494e-16 | true | ok | NaN | 1.1366e-05 | grad\_tol |
| 300000.0 | CaNNOLeS | 9.42567295e7 | 249 | 39492960 | 2 | 2.7693e-17 | true | ok | NaN | 1.1147e-05 | first\_order |
| 300000.0 | Ipopt | 2.08827875e8 | 415 | 15815664 | 2 | 2.7693e-17 | true | ok | NaN | 1.1147e-05 | first\_order |
| 300000.0 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 300000.0 | LeastSquaresOptim | 3.51694084e8 | 118 | 3492816 | 6 | 1.3158e-07 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 300000.0 | MadNLP | 4.4896667e7 | 704 | 38775120 | 2 | 3.3745e-16 | true | ok | NaN | 4.1858e-05 | SOLVE\_SUCCEEDED |
| 300000.0 | NonlinearSolve | 2.543707295e8 | 2794 | 649939712 | 14 | 1.6555e-27 | true | ok | NaN | 7.4241e-11 | Success |
| 300000.0 | Optim | 2.1618146e7 | 307 | 68625264 | 2 | 2.7801e-17 | true | ok | NaN | 1.1173e-05 | converged |
| 300000.0 | SecondOrderOptimization | 2.0784125e7 | 352 | 74070240 | 2 | 2.7800e-17 | true | ok | NaN | 1.1172e-05 | grad\_tol |
| 1.0e6 | CaNNOLeS | 9.2403917e7 | 249 | 39492960 | 2 | 2.3132e-18 | true | ok | NaN | 1.0477e-05 | first\_order |
| 1.0e6 | Ipopt | 2.0756175e8 | 415 | 15815664 | 2 | 2.3133e-18 | true | ok | NaN | 1.0478e-05 | first\_order |
| 1.0e6 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e6 | LeastSquaresOptim | 4.08756917e8 | 123 | 3536640 | 7 | 1.2091e-08 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e6 | MadNLP | 4.4600187e7 | 704 | 38775120 | 2 | 2.7025e-17 | true | ok | NaN | 3.8690e-05 | SOLVE\_SUCCEEDED |
| 1.0e6 | NonlinearSolve | 2.61954938e8 | 2875 | 668160592 | 14 | 1.7095e-28 | true | ok | NaN | 5.8600e-11 | Success |
| 1.0e6 | Optim | 2.17431455e7 | 307 | 68625264 | 2 | 2.3210e-18 | true | ok | NaN | 1.0499e-05 | converged |
| 1.0e6 | SecondOrderOptimization | 2.0845333e7 | 352 | 74070240 | 2 | 2.3206e-18 | true | ok | NaN | 1.0499e-05 | grad\_tol |
| 3.0e6 | CaNNOLeS | 9.1275125e7 | 249 | 39492960 | 2 | 2.1261e-19 | true | ok | NaN | 9.0489e-06 | first\_order |
| 3.0e6 | Ipopt | 2.06943958e8 | 415 | 15815664 | 2 | 2.1241e-19 | true | ok | NaN | 9.0447e-06 | first\_order |
| 3.0e6 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e6 | LeastSquaresOptim | 5.44150729e8 | 123 | 3536640 | 7 | 1.4240e-09 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e6 | MadNLP | 3.411775e7 | 706 | 21671056 | 1 | 1.0417e-12 | false | wrong_solution | NaN | 1.6251e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.63e-02, above 1e-04 |
| 3.0e6 | NonlinearSolve | 1.82406458e8 | 76000 | 144047056 | 13 | 8.0828e-27 | true | ok | NaN | 1.5355e-09 | Success |
| 3.0e6 | Optim | 1.22210005e7 | 200 | 42211392 | 1 | 1.0214e-12 | false | wrong_solution | NaN | 1.5935e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.59e-02, above 1e-04 |
| 3.0e6 | SecondOrderOptimization | 2.61825e7 | 233 | 47079504 | 1 | 1.0364e-12 | false | wrong_solution | NaN | 1.6170e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.62e-02, above 1e-04 |
| 1.0e7 | CaNNOLeS | 5.82068545e7 | 242 | 38968512 | 1 | 9.0793e-14 | false | wrong_solution | NaN | 1.4401e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e7 | Ipopt | 1.312560205e8 | 351 | 14240432 | 1 | 9.1042e-14 | false | wrong_solution | NaN | 1.4437e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e7 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e7 | LeastSquaresOptim | 7.414027915e8 | 123 | 3536640 | 7 | 1.5519e-10 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e7 | MadNLP | 3.3675375e7 | 706 | 21671056 | 1 | 1.4246e-13 | false | wrong_solution | NaN | 2.1004e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 2.10e-02, above 1e-04 |
| 1.0e7 | NonlinearSolve | 4.72027875e8 | 76382 | 270523904 | 27 | 5.0785e-27 | true | ok | NaN | 4.0136e-09 | Success |
| 1.0e7 | Optim | 1.2197229e7 | 220 | 42211712 | 1 | 9.2898e-14 | false | wrong_solution | NaN | 1.4727e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.47e-02, above 1e-04 |
| 1.0e7 | SecondOrderOptimization | 2.583e7 | 233 | 47079504 | 1 | 9.1040e-14 | false | wrong_solution | NaN | 1.4437e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 3.0e7 | CaNNOLeS | 6.1419667e7 | 242 | 38968512 | 1 | 1.0047e-14 | false | wrong_solution | NaN | 1.1714e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.17e-02, above 1e-04 |
| 3.0e7 | Ipopt | 1.3674575e8 | 351 | 14240432 | 1 | 9.3352e-15 | false | wrong_solution | NaN | 1.0944e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.09e-02, above 1e-04 |
| 3.0e7 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e7 | LeastSquaresOptim | 9.52462e8 | 125 | 3618592 | 7 | 2.7406e-11 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e7 | MadNLP | 3.3913792e7 | 706 | 21671056 | 1 | 2.2769e-14 | false | wrong_solution | NaN | 2.1356e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 2.14e-02, above 1e-04 |
| 3.0e7 | NonlinearSolve | 6.33674396e8 | 76384 | 289038032 | 27 | 4.6879e-28 | true | ok | NaN | 2.1643e-09 | Success |
| 3.0e7 | Optim | 1.22059375e7 | 200 | 42211392 | 1 | 5.1495e-15 | false | wrong_solution | NaN | 3.4344e-03 | converged; claimed convergence and the cost test passes, but the solution error is 3.43e-03, above 1e-04 |
| 3.0e7 | SecondOrderOptimization | 2.565525e7 | 233 | 47079504 | 1 | 9.3351e-15 | false | wrong_solution | NaN | 1.0944e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.09e-02, above 1e-04 |
| 1.0e8 | CaNNOLeS | 6.28338125e7 | 242 | 38968512 | 1 | 6.8207e-16 | false | wrong_solution | NaN | 6.5590e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 6.56e-03, above 1e-04 |
| 1.0e8 | Ipopt | 1.3927125e8 | 351 | 14240432 | 1 | 5.8955e-16 | false | wrong_solution | NaN | 5.2870e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 5.29e-03, above 1e-04 |
| 1.0e8 | JSOSolvers | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e8 | LeastSquaresOptim | 1.149944042e9 | 127 | 3667776 | 7 | 7.3287e-12 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e8 | MadNLP | 3.43435835e7 | 706 | 21671056 | 1 | 1.7225e-15 | false | wrong_solution | NaN | 1.1563e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.16e-02, above 1e-04 |
| 1.0e8 | NonlinearSolve | 7.316492495e8 | 76396 | 287268752 | 28 | 5.0510e-27 | true | ok | NaN | 4.6371e-08 | Success |
| 1.0e8 | Optim | 1.22316045e7 | 200 | 42211392 | 1 | 1.9118e-15 | false | wrong_solution | NaN | 1.4440e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e8 | SecondOrderOptimization | 2.5697292e7 | 233 | 47079504 | 1 | 5.8967e-16 | false | wrong_solution | NaN | 5.2870e-03 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 5.29e-03, above 1e-04 |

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
