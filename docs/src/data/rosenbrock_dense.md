# Benchmark Results: Dense Multi-dimensional Rosenbrock

- **Category**: small_dense
- **Scaling Metric**: Dimension n
- **Optimizer Target Model**: Standalone
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T16:31:02
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=8, Julia threads=8, BLAS threads=8
- **Git Commit**: b267f1d
- **Dependency Commits**: BlockLinearSystems v0.3.9, DampedLinearSolve v0.2.1, NLLSModel v0.3.1, OptimizationVariableInterface v0.3.0, SecondOrderOptimization v0.3.1

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 2 | JuMP | 92.33668341708542 | 1 | 16 | 778.8461538461538 | 1 | 32 |
| 2 | NLLSModel | 52.82336182336182 | 1 | 16 | 203.91764705882352 | 1 | 32 |
| 2 | Standalone | 69.39568345323741 | 1 | 16 | 203.60824742268042 | 1 | 32 |
| 3 | JuMP | 90.64035087719299 | 1 | 16 | 1118.75 | 1 | 32 |
| 3 | NLLSModel | 52.922077922077925 | 1 | 16 | 234.2439024390244 | 1 | 32 |
| 3 | Standalone | 73.57342657342657 | 1 | 16 | 291.09589041095893 | 1 | 32 |
| 4 | JuMP | 95.94298245614036 | 1 | 16 | 1395.7857142857142 | 1 | 32 |
| 4 | NLLSModel | 56.3800539083558 | 1 | 16 | 293.4782608695652 | 1 | 32 |
| 4 | Standalone | 77.64028776978417 | 1 | 16 | 315.2173913043478 | 1 | 32 |
| 5 | JuMP | 93.04663212435233 | 1 | 16 | 1931.8181818181818 | 1 | 32 |
| 5 | NLLSModel | 58.84905660377358 | 1 | 16 | 340.51724137931035 | 1 | 32 |
| 5 | Standalone | 83.17602996254682 | 1 | 16 | 372.72727272727275 | 1 | 32 |
| 6 | JuMP | 95.29665071770334 | 1 | 16 | 2724.0 | 1 | 32 |
| 6 | NLLSModel | 62.43952802359882 | 1 | 16 | 421.7755102040816 | 1 | 32 |
| 6 | Standalone | 85.832 | 1 | 16 | 446.42857142857144 | 1 | 32 |
| 8 | JuMP | 93.55555555555556 | 1 | 16 | 4458.4 | 1 | 32 |
| 8 | NLLSModel | 93.96853146853147 | 1 | 16 | 621.3235294117648 | 1 | 32 |
| 8 | Standalone | 91.63135593220339 | 1 | 16 | 577.3714285714286 | 1 | 32 |
| 10 | JuMP | 93.75 | 1 | 16 | 8028.0 | 1 | 32 |
| 10 | NLLSModel | 101.31120331950207 | 1 | 16 | 854.1666666666666 | 1 | 32 |
| 10 | Standalone | 104.92227979274611 | 1 | 16 | 945.0909090909091 | 1 | 32 |
| 14 | JuMP | 98.95833333333333 | 1 | 16 | 28542.0 | 1 | 32 |
| 14 | NLLSModel | 168.58552631578948 | 1 | 16 | 1495.9 | 1 | 32 |
| 14 | Standalone | 139.54362416107384 | 1 | 16 | 2158.3 | 1 | 32 |
| 18 | JuMP | 98.28708133971291 | 1 | 16 | 47291.0 | 1 | 32 |
| 18 | NLLSModel | 257.4871794871795 | 1 | 16 | 2351.777777777778 | 1 | 32 |
| 18 | Standalone | 179.93805309734512 | 1 | 16 | 4158.4 | 1 | 32 |
| 22 | JuMP | 100.91959798994975 | 1 | 16 | 99208.0 | 1 | 32 |
| 22 | NLLSModel | 347.9166666666667 | 1 | 16 | 3500.0 | 1 | 32 |
| 22 | Standalone | 232.5581395348837 | 1 | 16 | 8264.0 | 1 | 32 |
| 26 | JuMP | 100.81463414634146 | 1 | 16 | 137500.0 | 1 | 32 |
| 26 | NLLSModel | 731.68 | 1 | 16 | 4783.4 | 1 | 32 |
| 26 | Standalone | 293.5223880597015 | 1 | 16 | 13667.0 | 1 | 32 |
| 32 | JuMP | 101.27751196172248 | 1 | 16 | 281000.0 | 1 | 32 |
| 32 | NLLSModel | 399.03846153846155 | 1 | 16 | 6902.666666666667 | 1 | 32 |
| 32 | Standalone | 429.0851063829787 | 1 | 16 | 24875.0 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommendations are pinned: computed before this run (`data/pinned_recommendations.toml`), not asked again. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 2 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 5.65e-5 |
| 3 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 8.7834e-5 |
| 4 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 1.8792e-5 |
| 5 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 1.4333e-5 |
| 6 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 1.3375e-5 |
| 8 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 3.4042e-5 |
| 10 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 7.9458e-5 |
| 14 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 3.05e-5 |
| 18 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 6.375e-5 |
| 22 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 0.015596542 |
| 26 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 8.1e-5 |
| 32 | hessian | none | dense | cholesky | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_dense, I\_dogleg | 0.000255417 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 2 | CaNNOLeS | 11792.0 | 183 | 9216 | 4 | 1.6189e-25 | true | ok | NaN | NaN | first\_order |
| 2 | Ipopt | 577792.0 | 449 | 20192 | 4 | 5.6283e-21 | true | ok | NaN | NaN | first\_order |
| 2 | JSOSolvers | 11645.5 | 199 | 7936 | 5 | 5.4531e-18 | true | ok | NaN | NaN | first\_order |
| 2 | LeastSquaresOptim | 5250.5 | 88 | 3728 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 2 | MadNLP | 286500.0 | 554 | 40992 | 5 | 2.3252e-19 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 2 | NonlinearSolve | 14583.5 | 143 | 306224 | 6 | 4.9612e-30 | true | ok | NaN | NaN | Success |
| 2 | Optim | 11084.0 | 142 | 9184 | 4 | 1.6182e-25 | true | ok | NaN | NaN | converged |
| 2 | SecondOrderOptimization | 4938.0 | 147 | 7376 | 4 | 1.6182e-25 | true | ok | NaN | NaN | grad\_tol |
| 3 | CaNNOLeS | 12604.5 | 183 | 11152 | 4 | 3.9658e-21 | true | ok | NaN | NaN | first\_order |
| 3 | Ipopt | 579167.0 | 450 | 21600 | 4 | 5.1672e-21 | true | ok | NaN | NaN | first\_order |
| 3 | JSOSolvers | 15500.0 | 234 | 10944 | 5 | 3.7634e-27 | true | ok | NaN | NaN | first\_order |
| 3 | LeastSquaresOptim | 5958.0 | 88 | 3904 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 3 | MadNLP | 294417.0 | 587 | 41920 | 5 | 0.0000e+00 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 3 | NonlinearSolve | 19104.5 | 163 | 360096 | 7 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 3 | Optim | 16041.0 | 142 | 10944 | 4 | 3.9658e-21 | true | ok | NaN | NaN | converged |
| 3 | SecondOrderOptimization | 5500.0 | 147 | 8096 | 4 | 3.9658e-21 | true | ok | NaN | NaN | grad\_tol |
| 4 | CaNNOLeS | 14583.0 | 183 | 13792 | 4 | 3.9389e-19 | true | ok | NaN | NaN | first\_order |
| 4 | Ipopt | 605000.0 | 451 | 23440 | 4 | 2.1071e-19 | true | ok | NaN | NaN | first\_order |
| 4 | JSOSolvers | 19208.0 | 256 | 14032 | 6 | 4.6487e-19 | true | ok | NaN | NaN | first\_order |
| 4 | LeastSquaresOptim | 6520.5 | 88 | 4416 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 4 | MadNLP | 296833.5 | 592 | 42992 | 5 | 1.4347e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 4 | NonlinearSolve | 20916.5 | 163 | 364752 | 7 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 4 | Optim | 20500.0 | 173 | 15696 | 4 | 1.0934e-19 | true | ok | NaN | NaN | converged |
| 4 | SecondOrderOptimization | 6000.0 | 147 | 9552 | 4 | 3.9389e-19 | true | ok | NaN | NaN | grad\_tol |
| 5 | CaNNOLeS | 17750.0 | 183 | 16720 | 4 | 5.9917e-18 | true | ok | NaN | NaN | first\_order |
| 5 | Ipopt | 629437.0 | 451 | 25232 | 4 | 5.8004e-19 | true | ok | NaN | NaN | first\_order |
| 5 | JSOSolvers | 26270.5 | 301 | 18848 | 6 | 1.2827e-24 | true | ok | NaN | NaN | first\_order |
| 5 | LeastSquaresOptim | 7541.0 | 88 | 4624 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 5 | MadNLP | 318562.5 | 609 | 44672 | 6 | 4.2993e-31 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 5 | NonlinearSolve | 23166.5 | 163 | 369472 | 7 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 5 | Optim | 23854.0 | 183 | 19216 | 4 | 4.0699e-21 | true | ok | NaN | NaN | converged |
| 5 | SecondOrderOptimization | 7916.5 | 147 | 10768 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 6 | CaNNOLeS | 20937.5 | 183 | 20528 | 4 | 3.7251e-17 | true | ok | NaN | NaN | first\_order |
| 6 | Ipopt | 643395.5 | 451 | 27232 | 4 | 2.2659e-18 | true | ok | NaN | NaN | first\_order |
| 6 | JSOSolvers | 29375.5 | 298 | 22272 | 6 | 5.4384e-20 | true | ok | NaN | NaN | first\_order |
| 6 | LeastSquaresOptim | 8500.0 | 88 | 5216 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 6 | MadNLP | 310833.0 | 607 | 45328 | 5 | 9.8329e-24 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 6 | NonlinearSolve | 28250.0 | 203 | 482304 | 8 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 6 | Optim | 28062.5 | 183 | 23536 | 4 | 3.7581e-19 | true | ok | NaN | NaN | converged |
| 6 | SecondOrderOptimization | 8584.0 | 147 | 12816 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 8 | CaNNOLeS | 30542.0 | 187 | 30448 | 5 | 0.0000e+00 | true | ok | NaN | NaN | first\_order |
| 8 | Ipopt | 812229.0 | 508 | 38624 | 5 | 0.0000e+00 | true | ok | NaN | NaN | first\_order |
| 8 | JSOSolvers | 188417.0 | 640 | 60464 | 6 | 4.1070e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 8 | LeastSquaresOptim | 10125.0 | 88 | 6176 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 8 | MadNLP | 334667.0 | 616 | 51280 | 5 | 4.9302e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 8 | NonlinearSolve | 36375.0 | 200 | 449328 | 8 | 1.4794e-28 | true | ok | NaN | NaN | Success |
| 8 | Optim | 46937.5 | 215 | 38720 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 8 | SecondOrderOptimization | 11270.5 | 147 | 16896 | 5 | 0.0000e+00 | true | ok | NaN | NaN | abs\_dcost, step\_size |
| 10 | CaNNOLeS | 41354.5 | 187 | 42240 | 5 | 0.0000e+00 | true | ok | NaN | NaN | first\_order |
| 10 | Ipopt | 877020.5 | 508 | 46976 | 5 | 0.0000e+00 | true | ok | NaN | NaN | first\_order |
| 10 | JSOSolvers | 196083.0 | 654 | 77824 | 6 | 3.1212e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 10 | LeastSquaresOptim | 13645.5 | 88 | 7312 | 5 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 10 | MadNLP | 408437.5 | 691 | 60592 | 8 | 5.2546e-25 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 10 | NonlinearSolve | 57250.0 | 222 | 537856 | 9 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 10 | Optim | 63687.5 | 225 | 53792 | 5 | 1.5587e-28 | true | ok | NaN | NaN | converged |
| 10 | SecondOrderOptimization | 14083.0 | 147 | 22912 | 5 | 0.0000e+00 | true | ok | NaN | NaN | step\_size |
| 14 | CaNNOLeS | 73103.5 | 199 | 73280 | 5 | 1.3174e-30 | true | ok | NaN | NaN | first\_order |
| 14 | Ipopt | 1.29e6 | 525 | 70560 | 5 | 2.4918e-30 | true | ok | NaN | NaN | first\_order |
| 14 | JSOSolvers | 93229.0 | 390 | 99072 | 7 | 6.9868e-19 | true | ok | NaN | NaN | first\_order |
| 14 | LeastSquaresOptim | 29062.0 | 101 | 10752 | 6 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 14 | MadNLP | 613125.5 | 691 | 68608 | 8 | 2.5028e-20 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 14 | NonlinearSolve | 190854.0 | 398 | 1165952 | 15 | 0.0000e+00 | true | ok | NaN | NaN | Success |
| 14 | Optim | 106666.5 | 225 | 80752 | 5 | 6.0723e-24 | true | ok | NaN | NaN | converged |
| 14 | SecondOrderOptimization | 22458.5 | 147 | 35632 | 5 | 1.3174e-30 | true | ok | NaN | NaN | grad\_tol |
| 18 | CaNNOLeS | 113229.5 | 205 | 126704 | 5 | 6.8473e-30 | true | ok | NaN | NaN | first\_order |
| 18 | Ipopt | 1.5911665e6 | 527 | 108592 | 5 | 5.3613e-30 | true | ok | NaN | NaN | first\_order |
| 18 | JSOSolvers | 291083.0 | 704 | 196736 | 7 | 3.0513e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 18 | LeastSquaresOptim | 50291.0 | 102 | 14592 | 6 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 18 | MadNLP | 897687.5 | 747 | 81264 | 9 | 1.9085e-17 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 18 | NonlinearSolve | 138021.0 | 253 | 203392 | 8 | 1.7118e-30 | true | ok | NaN | NaN | Success |
| 18 | Optim | 161104.0 | 251 | 127168 | 5 | 2.7030e-21 | true | ok | NaN | NaN | converged |
| 18 | SecondOrderOptimization | 41291.5 | 165 | 72032 | 6 | 2.1916e-25 | true | ok | NaN | NaN | grad\_tol |
| 22 | CaNNOLeS | 164521.0 | 234 | 169264 | 5 | 2.0693e-29 | true | ok | NaN | NaN | first\_order |
| 22 | Ipopt | 2.1819165e6 | 574 | 141088 | 5 | 3.5223e-29 | true | ok | NaN | NaN | first\_order |
| 22 | JSOSolvers | 372917.0 | 806 | 258480 | 7 | 1.1930e-17 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 22 | LeastSquaresOptim | 91750.0 | 108 | 18016 | 7 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 22 | MadNLP | 1.411875e6 | 730 | 92624 | 8 | 1.5438e-20 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 22 | NonlinearSolve | 359958.5 | 331 | 369824 | 13 | 1.4772e-28 | true | ok | NaN | NaN | Success |
| 22 | Optim | 242375.0 | 251 | 161856 | 5 | 1.3762e-19 | true | ok | NaN | NaN | converged |
| 22 | SecondOrderOptimization | 63937.5 | 167 | 93712 | 6 | 5.2314e-24 | true | ok | NaN | NaN | grad\_tol |
| 26 | CaNNOLeS | 234979.0 | 240 | 244880 | 5 | 7.2901e-29 | true | ok | NaN | NaN | first\_order |
| 26 | Ipopt | 2.8916665e6 | 574 | 192608 | 5 | 2.3308e-28 | true | ok | NaN | NaN | first\_order |
| 26 | JSOSolvers | 519792.0 | 897 | 434160 | 8 | 7.2530e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 26 | LeastSquaresOptim | 140729.0 | 108 | 23104 | 7 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 26 | MadNLP | 1.8103125e6 | 687 | 109648 | 9 | 1.9990e-23 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 26 | NonlinearSolve | 552291.5 | 331 | 566272 | 13 | 5.4963e-27 | true | ok | NaN | NaN | Success |
| 26 | Optim | 338854.5 | 293 | 265232 | 5 | 1.1437e-20 | true | ok | NaN | NaN | converged |
| 26 | SecondOrderOptimization | 79146.0 | 167 | 134848 | 6 | 8.0256e-23 | true | ok | NaN | NaN | grad\_tol |
| 32 | CaNNOLeS | 356208.0 | 245 | 362080 | 5 | 2.2626e-28 | true | ok | NaN | NaN | first\_order |
| 32 | Ipopt | 4.2805e6 | 574 | 289152 | 5 | 8.2823e-28 | true | ok | NaN | NaN | first\_order |
| 32 | JSOSolvers | 724000.0 | 844 | 636096 | 7 | 7.7107e-18 | false | not_converged | NaN | NaN | not\_desc; cost test passes |
| 32 | LeastSquaresOptim | 256041.0 | 108 | 30880 | 7 | 0.0000e+00 | true | ok | NaN | NaN | converged |
| 32 | MadNLP | 3.1337295e6 | 701 | 144208 | 9 | 0.0000e+00 | true | ok | NaN | NaN | SOLVE\_SUCCEEDED |
| 32 | NonlinearSolve | 1.01725e6 | 339 | 888304 | 14 | 9.0379e-28 | true | ok | NaN | NaN | Success |
| 32 | Optim | 527854.5 | 305 | 366080 | 5 | 6.7447e-21 | true | ok | NaN | NaN | converged |
| 32 | SecondOrderOptimization | 123104.5 | 167 | 180080 | 6 | 1.8370e-21 | true | ok | NaN | NaN | grad\_tol |

---

## Recommendation Followed

What each row other than SecondOrderOptimization's ran of the case's recommendation: its package's method for the recommended iterator where it has one, else its nearest, and the package's option for the recommended linear solve where it offers one, else its default.

| Size | Row | Iterator | Linear Solve |
|:---|:---|:---|:---|
| 2 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 2 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 2 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 2 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 2 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 2 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 2 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 3 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 3 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 3 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 3 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 3 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 3 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 4 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 4 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 4 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 4 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 4 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 4 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 5 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 5 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 5 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 5 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 5 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 5 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 5 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 6 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 6 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 6 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 6 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 6 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 6 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 6 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 8 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 8 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 8 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 8 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 8 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 8 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 8 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 10 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 10 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 10 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 10 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 10 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 10 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 14 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 14 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 14 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 14 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 14 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 14 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 14 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 18 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 18 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 18 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 18 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 18 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 18 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 18 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 22 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 22 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 22 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 22 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 22 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 22 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 22 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 26 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 26 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 26 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 26 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 26 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 26 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 26 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 32 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 32 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 32 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 32 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 32 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 32 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 32 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
