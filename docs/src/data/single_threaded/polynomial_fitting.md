# Benchmark Results: Ill-Conditioned Polynomial Fitting

- **Category**: medium_dense
- **Scaling Metric**: Coefficients n
- **Optimizer Target Model**: Standalone
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-29T10:15:23
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=1, Julia threads=8, BLAS threads=1
- **Git Commit**: db0b839
- **Dependency Commits**: BlockLinearSystems f7c3531, DampedLinearSolve 8dee976, NLLSModel 168e89b, OptimizationVariableInterface cd7c159, SecondOrderOptimization 259dd69

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 4 | JuMP | 785.2692307692307 | 3 | 48 | 985.45 | 5 | 128 |
| 4 | NLLSModel | 226.1868131868132 | 1 | 16 | 754.15 | 1 | 32 |
| 4 | Standalone | 163.16806722689077 | 1 | 16 | 563.0857142857143 | 1 | 32 |
| 5 | JuMP | 801.2692307692307 | 3 | 48 | 1025.0 | 5 | 128 |
| 5 | NLLSModel | 277.7733333333333 | 1 | 16 | 1035.45 | 1 | 32 |
| 5 | Standalone | 198.63106796116506 | 1 | 16 | 785.2692307692307 | 1 | 32 |
| 7 | JuMP | 801.64 | 3 | 48 | 1054.842105263158 | 5 | 128 |
| 7 | NLLSModel | 396.63461538461536 | 1 | 16 | 1798.6666666666667 | 1 | 32 |
| 7 | Standalone | 284.1388888888889 | 1 | 16 | 1363.9333333333334 | 1 | 32 |
| 10 | JuMP | 859.375 | 3 | 48 | 1180.5333333333333 | 5 | 128 |
| 10 | NLLSModel | 484.1190476190476 | 1 | 16 | 3238.0 | 1 | 32 |
| 10 | Standalone | 338.36206896551727 | 1 | 16 | 1950.7272727272727 | 1 | 32 |
| 14 | JuMP | 1035.4 | 3 | 48 | 1433.3333333333333 | 5 | 128 |
| 14 | NLLSModel | 808.32 | 1 | 16 | 6958.333333333333 | 1 | 32 |
| 14 | Standalone | 573.8 | 1 | 16 | 3944.5 | 1 | 32 |
| 19 | JuMP | 1215.7058823529412 | 3 | 48 | 1894.0 | 5 | 128 |
| 19 | NLLSModel | 1244.8125 | 1 | 16 | 13500.0 | 1 | 32 |
| 19 | Standalone | 845.4583333333334 | 1 | 16 | 7805.666666666667 | 1 | 32 |
| 25 | JuMP | 1571.4285714285713 | 3 | 48 | 2656.25 | 5 | 128 |
| 25 | NLLSModel | 2066.6 | 1 | 16 | 25375.0 | 1 | 32 |
| 25 | Standalone | 1557.6923076923076 | 1 | 16 | 13083.0 | 1 | 32 |
| 35 | JuMP | 2328.777777777778 | 3 | 48 | 4416.8 | 5 | 128 |
| 35 | NLLSModel | 4558.4 | 1 | 16 | 56458.0 | 1 | 32 |
| 35 | Standalone | 3500.0 | 1 | 16 | 27667.0 | 1 | 32 |
| 47 | JuMP | 3569.3333333333335 | 3 | 48 | 7361.333333333333 | 5 | 128 |
| 47 | NLLSModel | 8264.0 | 1 | 16 | 118958.0 | 1 | 32 |
| 47 | Standalone | 6531.25 | 1 | 16 | 56125.0 | 1 | 32 |
| 64 | JuMP | 5927.25 | 3 | 48 | 13000.0 | 5 | 128 |
| 64 | NLLSModel | 15750.0 | 1 | 16 | 257959.0 | 1 | 32 |
| 64 | Standalone | 12958.0 | 1 | 16 | 199084.0 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 4 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 9.8417e-5 |
| 5 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 6.7875e-5 |
| 7 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.023370584 |
| 10 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000146458 |
| 14 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000173417 |
| 19 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000243375 |
| 25 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000338667 |
| 35 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.0005375 |
| 47 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000840625 |
| 64 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.001385125 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 4 | CaNNOLeS | 8.98315e7 | 411970 | 19588352 | 372 | 6.0311e+06 | false | not_converged | 2.0879e-12 | NaN | max\_eval; cost test passes |
| 4 | Ipopt | 2.283e6 | 1738 | 134800 | 12 | 6.0311e+06 | true | ok | 3.5711e-12 | NaN | acceptable |
| 4 | JSOSolvers (tron) | 3.512209e6 | 123 | 8352 | 501 | 2.9556e+08 | false | not_converged | 2.8953e+08 | NaN | max\_iter |
| 4 | JSOSolvers (trunk) | 2.003541e6 | 59 | 4464 | 501 | 2.9556e+08 | false | not_converged | 2.8953e+08 | NaN | max\_iter |
| 4 | LeastSquaresOptim (Dogleg) | 76333.5 | 619 | 1290096 | 61 | 6.0311e+06 | true | ok | 1.3672e-11 | NaN | converged |
| 4 | LeastSquaresOptim (LM) | 11104.5 | 93 | 208272 | 4 | 2.9556e+08 | false | above_reference | 2.8953e+08 | NaN | converged; claimed convergence at cost 2.955578e+08, above the reference 6.031146e+06; predicted reduction / cost 9.80e-01 |
| 4 | MadNLP | 1.46341e8 | 171826 | 2806624 | 500 | 6.0321e+06 | false | not_converged | 9.8314e+02 | NaN | MAXIMUM\_ITERATIONS\_EXCEEDED |
| 4 | NonlinearSolve (LM) | 1.606167e6 | 4666 | 637040 | 500 | 6.0311e+06 | false | not_converged | 1.5399e-07 | NaN | MaxIters; cost test passes |
| 4 | NonlinearSolve (TrustRegion) | 1.418958e6 | 10023 | 26362832 | 501 | 1.2801e+18 | false | not_converged | 1.2801e+18 | NaN | MaxIters |
| 4 | Optim (Newton) | 10625.0 | 77 | 3824 | 3 | 2.9556e+08 | false | above_reference | 2.8952e+08 | NaN | converged; claimed convergence at cost 2.955556e+08, above the reference 6.031146e+06; predicted reduction / cost 9.80e-01 |
| 4 | Optim (NewtonTrustRegion) | 2.1185e6 | 13932 | 1421968 | 500 | 2.9553e+08 | false | not_converged | 2.8950e+08 | NaN | not converged |
| 4 | SecondOrderOptimization | 88624.5 | 986 | 48480 | 2 | 6.0311e+06 | true | ok | 9.4598e-12 | NaN | rel\_dcost |
| 5 | CaNNOLeS | 1.50607041e8 | 409196 | 19528624 | 126 | 7.2531e+06 | false | not_converged | 2.9870e-01 | NaN | max\_eval; cost test passes |
| 5 | Ipopt | 7.2549292e7 | 23749 | 1367808 | 500 | 7.2531e+06 | false | not_converged | 1.7124e+00 | NaN | max\_iter; cost test passes |
| 5 | JSOSolvers (tron) | 4.923583e6 | 123 | 8912 | 501 | 3.5866e+08 | false | not_converged | 3.5140e+08 | NaN | max\_iter |
| 5 | JSOSolvers (trunk) | 2.216625e6 | 326 | 23808 | 338 | 7.2569e+06 | false | not_converged | 3.8453e+03 | NaN | not\_desc |
| 5 | LeastSquaresOptim (Dogleg) | 93229.0 | 589 | 1349376 | 50 | 7.2531e+06 | true | ok | 3.3479e-07 | NaN | converged |
| 5 | LeastSquaresOptim (LM) | 80479.0 | 453 | 1243264 | 24 | 7.2569e+06 | false | above_reference | 3.8457e+03 | NaN | converged; claimed convergence at cost 7.256897e+06, above the reference 7.253051e+06; predicted reduction / cost 5.30e-04 |
| 5 | MadNLP | 853437.5 | 705 | 54064 | 18 | 7.2569e+06 | false | above_reference | 3.8384e+03 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 7.256889e+06, above the reference 7.253051e+06; predicted reduction / cost 5.29e-04 |
| 5 | NonlinearSolve (LM) | 2.088167e6 | 4666 | 768528 | 500 | 7.2531e+06 | false | not_converged | 1.3437e-06 | NaN | MaxIters; cost test passes |
| 5 | NonlinearSolve (TrustRegion) | 1.832334e6 | 10023 | 26843520 | 501 | 3.4970e+18 | false | not_converged | 3.4970e+18 | NaN | MaxIters |
| 5 | Optim (Newton) | 11500.0 | 77 | 3952 | 3 | 7.2569e+06 | false | above_reference | 3.8456e+03 | NaN | converged; claimed convergence at cost 7.256897e+06, above the reference 7.253051e+06; predicted reduction / cost 5.30e-04 |
| 5 | Optim (NewtonTrustRegion) | 3.531833e6 | 29154 | 2948304 | 500 | 3.5411e+08 | false | not_converged | 3.4685e+08 | NaN | not converged |
| 5 | SecondOrderOptimization | 159208.5 | 1728 | 79728 | 3 | 7.2531e+06 | true | ok | 3.1970e-07 | NaN | abs\_dcost |
| 7 | CaNNOLeS | 3.42827083e8 | 412909 | 22875952 | 157 | 1.6095e+05 | false | not_converged | 1.4832e-02 | NaN | max\_eval; cost test passes |
| 7 | Ipopt | 1.75320708e8 | 23797 | 1507040 | 500 | 1.6095e+05 | false | not_converged | 2.7126e+00 | NaN | max\_iter; cost test passes |
| 7 | JSOSolvers (tron) | 1.1530292e7 | 123 | 10096 | 501 | 9.5849e+06 | false | not_converged | 9.4240e+06 | NaN | max\_iter |
| 7 | JSOSolvers (trunk) | 4.753667e6 | 59 | 5888 | 501 | 9.5870e+06 | false | not_converged | 9.4260e+06 | NaN | max\_iter |
| 7 | LeastSquaresOptim (Dogleg) | 143958.0 | 613 | 1321888 | 53 | 1.6095e+05 | true | ok | 2.3840e-10 | NaN | converged |
| 7 | LeastSquaresOptim (LM) | 2.518459e6 | 9522 | 26246112 | 500 | 1.6110e+05 | false | not_converged | 1.5752e+02 | NaN | not converged |
| 7 | MadNLP | 4.3962458e7 | 13693 | 272672 | 287 | 4.9663e+56 | false | not_converged | 4.9663e+56 | NaN | DIVERGING\_ITERATES |
| 7 | NonlinearSolve (LM) | 3.174291e6 | 4670 | 1160592 | 500 | 1.6095e+05 | false | not_converged | 1.5047e-07 | NaN | MaxIters; cost test passes |
| 7 | NonlinearSolve (TrustRegion) | 3.025708e6 | 11024 | 28333968 | 501 | 8.5144e+18 | false | not_converged | 8.5144e+18 | NaN | MaxIters |
| 7 | Optim (Newton) | 1.780542e6 | 6538 | 211280 | 500 | 1.6174e+05 | false | not_converged | 7.9308e+02 | NaN | not converged |
| 7 | Optim (NewtonTrustRegion) | 4.9265e6 | 30378 | 4724880 | 500 | 9.5924e+06 | false | not_converged | 9.4315e+06 | NaN | not converged |
| 7 | SecondOrderOptimization | 228333.5 | 2439 | 116064 | 3 | 1.6095e+05 | true | ok | 3.1351e-10 | NaN | rel\_dcost, step\_size |
| 10 | CaNNOLeS | 5.94108875e8 | 409107 | 29208208 | 149 | 1.7415e+05 | false | not_converged | 3.8856e-04 | NaN | max\_eval; cost test passes |
| 10 | Ipopt | 5.7444625e7 | 5748 | 506992 | 95 | 1.7415e+05 | true | ok | 3.5696e-04 | NaN | acceptable |
| 10 | JSOSolvers (tron) | 2.6715166e7 | 123 | 11920 | 501 | 1.7996e+05 | false | not_converged | 5.8150e+03 | NaN | max\_iter |
| 10 | JSOSolvers (trunk) | 7.71e6 | 59 | 7296 | 501 | 1.7974e+05 | false | not_converged | 5.5876e+03 | NaN | max\_iter |
| 10 | LeastSquaresOptim (Dogleg) | 224667.0 | 614 | 1289264 | 57 | 1.7415e+05 | true | ok | 9.5329e-13 | NaN | converged |
| 10 | LeastSquaresOptim (LM) | 870562.5 | 1922 | 5321808 | 100 | 1.7415e+05 | true | ok | 1.4285e-02 | NaN | converged |
| 10 | MadNLP | 699666.5 | 681 | 60176 | 15 | 1.7960e+05 | false | above_reference | 5.4542e+03 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 1.796033e+05, above the reference 1.741491e+05; predicted reduction / cost 3.04e-02 |
| 10 | NonlinearSolve (LM) | 5.713208e6 | 4670 | 1932176 | 500 | 1.7415e+05 | false | not_converged | 1.6847e-09 | NaN | MaxIters; cost test passes |
| 10 | NonlinearSolve (TrustRegion) | 4.795958e6 | 11024 | 30546400 | 501 | 1.7164e+19 | false | not_converged | 1.7164e+19 | NaN | MaxIters |
| 10 | Optim (Newton) | 651374.5 | 1897 | 66208 | 143 | 1.7415e+05 | true | ok | 2.1953e-02 | NaN | converged |
| 10 | Optim (NewtonTrustRegion) | 760291.5 | 3158 | 794624 | 44 | 1.7960e+05 | false | above_reference | 5.4492e+03 | NaN | converged; claimed convergence at cost 1.795983e+05, above the reference 1.741491e+05; predicted reduction / cost 3.03e-02 |
| 10 | SecondOrderOptimization | 220333.5 | 2307 | 133680 | 2 | 1.7415e+05 | true | ok | 2.4451e-12 | NaN | rel\_dcost, step\_size |
| 14 | CaNNOLeS | 1.135564375e9 | 408899 | 35718992 | 147 | 1.9267e+05 | false | not_converged | 4.3537e-03 | NaN | max\_eval; cost test passes |
| 14 | Ipopt | 5.3828e7 | 4067 | 479632 | 62 | 1.9267e+05 | true | ok | 1.0504e-07 | NaN | acceptable |
| 14 | JSOSolvers (tron) | 1.0902209e7 | 295 | 27984 | 74 | 1.9404e+05 | false | not_converged | 1.3718e+03 | NaN | small\_step |
| 14 | JSOSolvers (trunk) | 1.2355958e7 | 326 | 28528 | 325 | 1.9368e+05 | false | not_converged | 1.0079e+03 | NaN | not\_desc |
| 14 | LeastSquaresOptim (Dogleg) | 387416.5 | 482 | 1320992 | 24 | 1.9267e+05 | true | ok | 2.5091e-11 | NaN | converged |
| 14 | LeastSquaresOptim (LM) | 1.783813e6 | 2074 | 5878208 | 108 | 1.9267e+05 | true | ok | 1.2330e-02 | NaN | converged |
| 14 | MadNLP | 716958.0 | 681 | 67648 | 15 | 1.9368e+05 | false | above_reference | 1.0088e+03 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 1.936806e+05, above the reference 1.926718e+05; predicted reduction / cost 5.21e-03 |
| 14 | NonlinearSolve (LM) | 1.0422083e7 | 4670 | 3000768 | 500 | 1.9267e+05 | false | not_converged | 3.1215e-05 | NaN | MaxIters; cost test passes |
| 14 | NonlinearSolve (TrustRegion) | 3.28835e7 | 11024 | 34898864 | 501 | 1.8354e+19 | false | not_converged | 1.8354e+19 | NaN | MaxIters |
| 14 | Optim (Newton) | 2.3036045e6 | 3860 | 133168 | 294 | 1.9267e+05 | true | ok | 2.1357e-01 | NaN | converged |
| 14 | Optim (NewtonTrustRegion) | 1.3799917e7 | 35534 | 14316288 | 500 | 1.9372e+05 | false | not_converged | 1.0475e+03 | NaN | not converged |
| 14 | SecondOrderOptimization | 307749.5 | 3070 | 205760 | 2 | 1.9267e+05 | true | ok | 3.1467e-12 | NaN | rel\_dcost, step\_size |
| 19 | CaNNOLeS | 2.80437175e9 | 112091 | 10654064 | 119 | 2.1948e+03 | false | not_converged | 1.1166e-01 | NaN | stalled; cost test passes |
| 19 | Ipopt | 6.7096925e8 | 23861 | 2312064 | 500 | 1.1821e+04 | false | not_converged | 9.6265e+03 | NaN | max\_iter |
| 19 | JSOSolvers (tron) | 4.8448208e7 | 295 | 30240 | 151 | 7.4546e+04 | false | not_converged | 7.2351e+04 | NaN | small\_step |
| 19 | JSOSolvers (trunk) | 2.18403167e8 | 59 | 11456 | 501 | 3.3439e+04 | false | not_converged | 3.1244e+04 | NaN | max\_iter |
| 19 | LeastSquaresOptim (Dogleg) | 906437.5 | 743 | 1560560 | 78 | 2.1946e+03 | true | ok | 3.1712e-10 | NaN | converged |
| 19 | LeastSquaresOptim (LM) | 4.1478917e7 | 9522 | 28257840 | 500 | 4.7816e+03 | false | not_converged | 2.5870e+03 | NaN | not converged |
| 19 | MadNLP | 1.183625e6 | 705 | 80768 | 18 | 1.8498e+04 | false | above_reference | 1.6304e+04 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 1.849841e+04, above the reference 2.194639e+03; predicted reduction / cost 8.81e-01 |
| 19 | NonlinearSolve (LM) | 1.7823791e7 | 5653 | 4930000 | 500 | 2.1946e+03 | false | not_converged | 9.9742e-07 | NaN | MaxIters; cost test passes |
| 19 | NonlinearSolve (TrustRegion) | 9.5615835e6 | 3321 | 2991056 | 73 | 2.1946e+03 | true | ok | 5.4298e-10 | NaN | StalledSuccess |
| 19 | Optim (Newton) | 6.606708e6 | 6540 | 225360 | 500 | 1.3697e+04 | false | not_converged | 1.1502e+04 | NaN | not converged |
| 19 | Optim (NewtonTrustRegion) | 1.8376792e7 | 15548 | 8716944 | 500 | 1.7595e+04 | false | not_converged | 1.5400e+04 | NaN | not converged |
| 19 | SecondOrderOptimization | 669500.0 | 6185 | 376384 | 3 | 2.1946e+03 | true | ok | 7.2026e-11 | NaN | step\_size |
| 25 | CaNNOLeS | 4.824575292e9 | 411385 | 52400528 | 132 | 8.9186e-02 | false | not_converged | 5.9717e-07 | NaN | max\_eval; cost test passes |
| 25 | Ipopt | 1.052425292e9 | 23813 | 2705760 | 500 | 9.3375e-01 | false | not_converged | 8.4456e-01 | NaN | max\_iter; cost test passes |
| 25 | JSOSolvers (tron) | 3.03665958e8 | 123 | 20672 | 501 | 1.3862e+01 | false | not_converged | 1.3773e+01 | NaN | max\_iter; cost test passes |
| 25 | JSOSolvers (trunk) | 3.262005e8 | 59 | 14288 | 501 | 1.3840e+01 | false | not_converged | 1.3750e+01 | NaN | max\_iter; cost test passes |
| 25 | LeastSquaresOptim (Dogleg) | 1.5795415e6 | 700 | 1561296 | 71 | 8.9186e-02 | true | ok | 2.4871e-14 | NaN | converged |
| 25 | LeastSquaresOptim (LM) | 2.7640125e7 | 9522 | 28895728 | 500 | 3.1051e-01 | false | not_converged | 2.2132e-01 | NaN | not converged; cost test passes |
| 25 | MadNLP | 755833.5 | 657 | 101072 | 11 | 1.4882e+01 | true | ok | 1.4793e+01 | NaN | SOLVE\_SUCCEEDED |
| 25 | NonlinearSolve (LM) | 2.71942705e7 | 5048 | 6818176 | 445 | 8.9186e-02 | true | ok | 1.1516e-10 | NaN | StalledSuccess |
| 25 | NonlinearSolve (TrustRegion) | 1.18037705e7 | 2345 | 3306928 | 55 | 8.9186e-02 | true | ok | 4.8875e-15 | NaN | StalledSuccess |
| 25 | Optim (Newton) | 1.0392542e7 | 6540 | 237840 | 500 | 9.7398e-02 | false | not_converged | 8.2124e-03 | NaN | not converged; cost test passes |
| 25 | Optim (NewtonTrustRegion) | 3.481175e7 | 32116 | 29505568 | 500 | 9.3398e+01 | false | not_converged | 9.3309e+01 | NaN | not converged |
| 25 | SecondOrderOptimization | 1.2221665e6 | 10657 | 677088 | 4 | 8.9186e-02 | true | ok | 7.2435e-14 | NaN | step\_size |
| 35 | CaNNOLeS | 5.181625e6 | 210 | 1490832 | 4 | 3.4630e-10 | true | ok | 3.4368e-10 | NaN | first\_order |
| 35 | Ipopt | 1.74625625e7 | 450 | 119120 | 4 | 3.6441e-10 | true | ok | 3.6179e-10 | NaN | first\_order |
| 35 | JSOSolvers (tron) | 9.48991875e8 | 130 | 28832 | 501 | 1.4159e-06 | false | not_converged | 1.4159e-06 | NaN | max\_iter; cost test passes |
| 35 | JSOSolvers (trunk) | 1.362032667e9 | 65 | 20928 | 501 | 1.4342e-06 | false | not_converged | 1.4342e-06 | NaN | max\_iter; cost test passes |
| 35 | LeastSquaresOptim (Dogleg) | 1.875688e6 | 376 | 889168 | 38 | 2.6241e-12 | true | ok | 2.2050e-23 | NaN | converged |
| 35 | LeastSquaresOptim (LM) | 8.9736291e7 | 9525 | 30651520 | 500 | 9.1757e-12 | false | not_converged | 6.5517e-12 | NaN | not converged; cost test passes |
| 35 | MadNLP | 703479.0 | 625 | 142128 | 5 | 5.3164e-03 | true | ok | 5.3164e-03 | NaN | SOLVE\_SUCCEEDED |
| 35 | NonlinearSolve (LM) | 2.4971875e7 | 2851 | 5788064 | 207 | 2.6241e-12 | true | ok | 1.7883e-19 | NaN | StalledSuccess |
| 35 | NonlinearSolve (TrustRegion) | 1.66827915e7 | 2027 | 4369344 | 37 | 2.6241e-12 | true | ok | 8.4483e-24 | NaN | StalledSuccess |
| 35 | Optim (Newton) | 2.1922542e7 | 8790 | 712720 | 500 | 2.3971e-08 | false | not_converged | 2.3969e-08 | NaN | not converged; cost test passes |
| 35 | Optim (NewtonTrustRegion) | 9.7114958e7 | 35248 | 58023552 | 500 | 2.3326e-03 | false | not_converged | 2.3326e-03 | NaN | not converged; cost test passes |
| 35 | SecondOrderOptimization | 929146.0 | 7452 | 745936 | 2 | 2.6241e-12 | true | ok | 3.2374e-23 | NaN | abs\_dcost, step\_size |
| 47 | CaNNOLeS | 1.03120835e7 | 210 | 2625680 | 4 | 2.1405e-09 | true | ok | 2.1405e-09 | NaN | first\_order |
| 47 | Ipopt | 3.89905e7 | 450 | 151824 | 4 | 4.3768e-11 | true | ok | 4.3768e-11 | NaN | first\_order |
| 47 | JSOSolvers (tron) | 1.771718375e9 | 130 | 34160 | 501 | 2.3696e-07 | false | not_converged | 2.3696e-07 | NaN | max\_iter; cost test passes |
| 47 | JSOSolvers (trunk) | 1.500533125e9 | 65 | 25056 | 501 | 2.3689e-07 | false | not_converged | 2.3689e-07 | NaN | max\_iter; cost test passes |
| 47 | LeastSquaresOptim (Dogleg) | 3.398354e6 | 276 | 1011664 | 13 | 3.7289e-22 | true | ok | 4.1022e-23 | NaN | converged |
| 47 | LeastSquaresOptim (LM) | 1.6412675e8 | 9525 | 32959296 | 500 | 2.3000e-12 | false | not_converged | 2.3000e-12 | NaN | not converged; cost test passes |
| 47 | MadNLP | 631854.0 | 609 | 221376 | 3 | 1.2168e-02 | true | ok | 1.2168e-02 | NaN | SOLVE\_SUCCEEDED |
| 47 | NonlinearSolve (LM) | 4.5514542e7 | 2773 | 7928768 | 201 | 5.0704e-19 | true | ok | 4.9720e-19 | NaN | StalledSuccess |
| 47 | NonlinearSolve (TrustRegion) | 2.2863584e7 | 1437 | 4485760 | 34 | 2.4019e-22 | true | ok | 1.9697e-23 | NaN | StalledSuccess |
| 47 | Optim (Newton) | 4.3217208e7 | 9030 | 341712 | 500 | 7.5873e-09 | false | not_converged | 7.5873e-09 | NaN | not converged; cost test passes |
| 47 | Optim (NewtonTrustRegion) | 1.58902292e8 | 35394 | 110258832 | 500 | 1.3719e-04 | false | not_converged | 1.3719e-04 | NaN | not converged; cost test passes |
| 47 | SecondOrderOptimization | 1.9095835e6 | 14838 | 1383424 | 2 | 2.9684e-22 | true | ok | 4.4643e-23 | NaN | abs\_dcost |
| 64 | CaNNOLeS | 1.888774585e8 | 215 | 4771680 | 36 | 3.7621e-09 | true | ok | 3.7621e-09 | NaN | first\_order |
| 64 | Ipopt | 7.4028583e7 | 401 | 182032 | 3 | 1.1917e-12 | true | ok | 1.1917e-12 | NaN | first\_order |
| 64 | JSOSolvers (tron) | 3.11177e8 | 302 | 57072 | 56 | 1.1801e-09 | false | not_converged | 1.1801e-09 | NaN | small\_step; cost test passes |
| 64 | JSOSolvers (trunk) | 3.34958042e8 | 334 | 51680 | 314 | 1.1802e-09 | false | not_converged | 1.1802e-09 | NaN | not\_desc; cost test passes |
| 64 | LeastSquaresOptim (Dogleg) | 9.4480835e6 | 276 | 1217152 | 13 | 4.3565e-22 | true | ok | 7.0668e-23 | NaN | converged |
| 64 | LeastSquaresOptim (LM) | 4.04008292e8 | 9525 | 36446240 | 500 | 4.5032e-12 | false | not_converged | 4.5032e-12 | NaN | not converged; cost test passes |
| 64 | MadNLP | 998375.0 | 609 | 388528 | 3 | 8.3922e-03 | true | ok | 8.3922e-03 | NaN | SOLVE\_SUCCEEDED |
| 64 | NonlinearSolve (LM) | 9.93765e7 | 2877 | 11881280 | 209 | 2.6454e-19 | true | ok | 2.6329e-19 | NaN | StalledSuccess |
| 64 | NonlinearSolve (TrustRegion) | 5.0775375e7 | 1519 | 7016256 | 35 | 3.3668e-22 | true | ok | 2.9450e-23 | NaN | StalledSuccess |
| 64 | Optim (Newton) | 1.29974667e8 | 9035 | 375568 | 500 | 5.0628e-10 | false | not_converged | 5.0628e-10 | NaN | not converged; cost test passes |
| 64 | Optim (NewtonTrustRegion) | 3.19792042e8 | 32209 | 160652896 | 500 | 1.8965e-06 | false | not_converged | 1.8965e-06 | NaN | not converged; cost test passes |
| 64 | SecondOrderOptimization | 3.275042e6 | 20145 | 2224112 | 2 | 4.2670e-22 | true | ok | 7.8299e-23 | NaN | abs\_dcost |

---

## Linear Solve Followed

What each row other than SecondOrderOptimization's ran of the case's recommended linear solve: the package's option where it offers one, else its default.

| Size | Row | Linear Solve |
|:---|:---|:---|
| 4 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 4 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 4 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 4 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 4 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.QR() |
| 4 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.QR() |
| 4 | MadNLP | no: MadNLP has no QR |
| 4 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 4 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 4 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 4 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 5 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 5 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 5 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 5 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 5 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.QR() |
| 5 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.QR() |
| 5 | MadNLP | no: MadNLP has no QR |
| 5 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 5 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 5 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 5 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 7 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 7 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 7 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 7 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 7 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.QR() |
| 7 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.QR() |
| 7 | MadNLP | no: MadNLP has no QR |
| 7 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 7 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 7 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 7 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 10 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 10 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 10 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 10 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.QR() |
| 10 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.QR() |
| 10 | MadNLP | no: MadNLP has no QR |
| 10 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 10 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 10 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 14 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 14 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 14 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 14 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 14 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.QR() |
| 14 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.QR() |
| 14 | MadNLP | no: MadNLP has no QR |
| 14 | NonlinearSolve (LM) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 14 | NonlinearSolve (TrustRegion) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 14 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 14 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 19 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 19 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 19 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 19 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 19 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.QR() |
| 19 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.QR() |
| 19 | MadNLP | no: MadNLP has no QR |
| 19 | NonlinearSolve (LM) | yes: linsolve = QRFactorization() |
| 19 | NonlinearSolve (TrustRegion) | yes: linsolve = QRFactorization() |
| 19 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 19 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 25 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 25 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 25 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 25 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 25 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.QR() |
| 25 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.QR() |
| 25 | MadNLP | no: MadNLP has no QR |
| 25 | NonlinearSolve (LM) | yes: linsolve = QRFactorization() |
| 25 | NonlinearSolve (TrustRegion) | yes: linsolve = QRFactorization() |
| 25 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 25 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 35 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 35 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 35 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 35 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 35 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.QR() |
| 35 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.QR() |
| 35 | MadNLP | no: MadNLP has no QR |
| 35 | NonlinearSolve (LM) | yes: linsolve = QRFactorization() |
| 35 | NonlinearSolve (TrustRegion) | yes: linsolve = QRFactorization() |
| 35 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 35 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 47 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 47 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 47 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 47 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 47 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.QR() |
| 47 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.QR() |
| 47 | MadNLP | no: MadNLP has no QR |
| 47 | NonlinearSolve (LM) | yes: linsolve = QRFactorization() |
| 47 | NonlinearSolve (TrustRegion) | yes: linsolve = QRFactorization() |
| 47 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 47 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 64 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 64 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 64 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 64 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 64 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.QR() |
| 64 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.QR() |
| 64 | MadNLP | no: MadNLP has no QR |
| 64 | NonlinearSolve (LM) | yes: linsolve = QRFactorization() |
| 64 | NonlinearSolve (TrustRegion) | yes: linsolve = QRFactorization() |
| 64 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 64 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
