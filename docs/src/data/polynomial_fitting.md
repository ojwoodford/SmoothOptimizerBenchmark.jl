# Benchmark Results: Ill-Conditioned Polynomial Fitting

- **Category**: medium_dense
- **Scaling Metric**: Coefficients n
- **Optimizer Target Model**: Standalone
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T16:15:56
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
| 4 | JuMP | 90.44878048780488 | 1 | 16 | 10083.0 | 1 | 32 |
| 4 | NLLSModel | 357.91803278688525 | 1 | 16 | 1366.6666666666667 | 1 | 32 |
| 4 | Standalone | 283.4507042253521 | 1 | 16 | 890.1363636363636 | 1 | 32 |
| 5 | JuMP | 91.45338983050847 | 1 | 16 | 16416.0 | 1 | 32 |
| 5 | NLLSModel | 446.68 | 1 | 16 | 1822.9166666666667 | 1 | 32 |
| 5 | Standalone | 353.8070175438597 | 1 | 16 | 1213.235294117647 | 1 | 32 |
| 7 | JuMP | 90.46052631578948 | 1 | 16 | 34750.0 | 1 | 32 |
| 7 | NLLSModel | 609.5142857142857 | 1 | 16 | 2934.5714285714284 | 1 | 32 |
| 7 | Standalone | 508.53846153846155 | 1 | 16 | 1991.7 | 1 | 32 |
| 10 | JuMP | 91.85454545454546 | 1 | 16 | 68084.0 | 1 | 32 |
| 10 | NLLSModel | 835.0 | 1 | 16 | 3012.0 | 1 | 32 |
| 10 | Standalone | 770.074074074074 | 1 | 16 | 3017.8571428571427 | 1 | 32 |
| 14 | JuMP | 95.10185185185185 | 1 | 16 | 254209.0 | 1 | 32 |
| 14 | NLLSModel | 1385.375 | 1 | 16 | 3334.0 | 1 | 32 |
| 14 | Standalone | 1265.625 | 1 | 16 | 5708.25 | 1 | 32 |
| 19 | JuMP | 100.36945812807882 | 1 | 16 | 468458.0 | 1 | 32 |
| 19 | NLLSModel | 2158.3 | 1 | 16 | 9385.25 | 1 | 32 |
| 19 | Standalone | 2045.4545454545455 | 1 | 16 | 10834.0 | 1 | 32 |
| 25 | JuMP | 97.88516746411483 | 1 | 16 | 1.264375e6 | 1 | 32 |
| 25 | NLLSModel | 3345.285714285714 | 1 | 16 | 9250.0 | 1 | 32 |
| 25 | Standalone | 3361.1666666666665 | 1 | 16 | 17875.0 | 1 | 32 |
| 35 | JuMP | 109.0 | 1 | 16 | 3.083208e6 | 1 | 32 |
| 35 | NLLSModel | 3083.4285714285716 | 1 | 16 | 23667.0 | 1 | 32 |
| 35 | Standalone | 5687.5 | 1 | 16 | 38458.0 | 1 | 32 |
| 47 | JuMP | 105.56994818652849 | 1 | 16 | 6.854458e6 | 1 | 32 |
| 47 | NLLSModel | 4516.6 | 1 | 16 | 36875.0 | 1 | 32 |
| 47 | Standalone | 9833.0 | 1 | 16 | 72291.0 | 1 | 32 |
| 64 | JuMP | 114.80978260869566 | 1 | 16 | 1.7921542e7 | 1 | 32 |
| 64 | NLLSModel | 6000.0 | 1 | 16 | 87375.0 | 1 | 32 |
| 64 | Standalone | 18500.0 | 1 | 16 | 205959.0 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommendations are pinned: computed before this run (`data/pinned_recommendations.toml`), not asked again. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 4 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000155459 |
| 5 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.021351583 |
| 7 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000153834 |
| 10 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.511125667 |
| 14 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.296848917 |
| 19 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000309417 |
| 25 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000348709 |
| 35 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.018233084 |
| 47 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000544084 |
| 64 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000616083 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 4 | CaNNOLeS | 8.73255458e8 | 912922 | 86834304 | 145 | 5.9208e+06 | false | not_converged | 4.2113e-11 | NaN | max\_eval; cost test passes |
| 4 | Ipopt | 2.939479e6 | 1747 | 142640 | 11 | 5.9208e+06 | true | ok | 3.6091e-12 | NaN | acceptable |
| 4 | JSOSolvers | 1.0051958e7 | 19567 | 2775536 | 501 | 2.9315e+08 | false | not_converged | 2.8723e+08 | NaN | max\_iter |
| 4 | LeastSquaresOptim | 124166.5 | 593 | 1339984 | 51 | 5.9208e+06 | true | ok | 1.1050e-06 | NaN | converged |
| 4 | MadNLP | 1.4929375e8 | 88142 | 1786096 | 500 | 5.9208e+06 | false | not_converged | 5.1845e-07 | NaN | MAXIMUM\_ITERATIONS\_EXCEEDED; cost test passes |
| 4 | NonlinearSolve | 2.285708e6 | 10023 | 26362832 | 501 | 1.2801e+18 | false | not_converged | 1.2801e+18 | NaN | MaxIters |
| 4 | Optim | 136729.5 | 1118 | 98000 | 21 | 2.9315e+08 | false | above_reference | 2.8723e+08 | NaN | converged; claimed convergence at cost 2.931509e+08, above the reference 5.920848e+06; predicted reduction / cost 9.82e-01 |
| 4 | SecondOrderOptimization | 248541.5 | 3332 | 130272 | 7 | 5.9208e+06 | true | ok | 1.1075e-07 | NaN | rel\_dcost, step\_size, stalled |
| 5 | CaNNOLeS | 1.267744417e9 | 911092 | 102804208 | 102 | 7.1093e+06 | false | not_converged | 1.9512e+00 | NaN | max\_eval; cost test passes |
| 5 | Ipopt | 1.42807209e8 | 29549 | 2248304 | 500 | 7.1093e+06 | false | not_converged | 6.9284e+00 | NaN | max\_iter; cost test passes |
| 5 | JSOSolvers | 1.1209708e7 | 21236 | 3685104 | 501 | 7.1131e+06 | false | not_converged | 3.7973e+03 | NaN | max\_iter |
| 5 | LeastSquaresOptim | 128938.0 | 587 | 1400368 | 46 | 7.1093e+06 | true | ok | 2.9461e-06 | NaN | converged |
| 5 | MadNLP | 2.7375209e7 | 30351 | 1615840 | 98 | 7.1123e+06 | false | not_converged | 3.0192e+03 | NaN | INFEASIBLE\_PROBLEM\_DETECTED |
| 5 | NonlinearSolve | 3.0335e6 | 10023 | 26843520 | 501 | 3.4970e+18 | false | not_converged | 3.4970e+18 | NaN | MaxIters |
| 5 | Optim | 107646.5 | 704 | 72080 | 13 | 3.5840e+08 | false | above_reference | 3.5129e+08 | NaN | converged; claimed convergence at cost 3.583998e+08, above the reference 7.109298e+06; predicted reduction / cost 9.82e-01 |
| 5 | SecondOrderOptimization | 166916.5 | 2307 | 100000 | 4 | 7.1093e+06 | true | ok | 1.4534e-07 | NaN | rel\_dcost |
| 7 | CaNNOLeS | 2.373248333e9 | 910813 | 131622192 | 124 | 1.3840e+05 | false | not_converged | 1.0469e-01 | NaN | max\_eval; cost test passes |
| 7 | Ipopt | 2.11803458e8 | 29501 | 2638416 | 500 | 1.3843e+05 | false | not_converged | 3.4687e+01 | NaN | max\_iter |
| 7 | JSOSolvers | 2.4729958e7 | 20999 | 4845472 | 501 | 9.3770e+06 | false | not_converged | 9.2386e+06 | NaN | max\_iter |
| 7 | LeastSquaresOptim | 187750.0 | 584 | 1372832 | 42 | 1.3840e+05 | true | ok | 6.5593e-06 | NaN | converged |
| 7 | MadNLP | 1.0742292e7 | 2649 | 113072 | 26 | 1.4437e+05 | false | not_converged | 5.9723e+03 | NaN | INFEASIBLE\_PROBLEM\_DETECTED |
| 7 | NonlinearSolve | 5.766541e6 | 11024 | 28333968 | 501 | 8.4348e+18 | false | not_converged | 8.4348e+18 | NaN | MaxIters |
| 7 | Optim | 581583.5 | 2850 | 439840 | 46 | 9.3794e+06 | false | above_reference | 9.2410e+06 | NaN | converged; claimed convergence at cost 9.379389e+06, above the reference 1.383973e+05; predicted reduction / cost 9.85e-01 |
| 7 | SecondOrderOptimization | 238833.0 | 3145 | 142640 | 4 | 1.3840e+05 | true | ok | 6.2901e-11 | NaN | rel\_dcost |
| 10 | CaNNOLeS | 4.63331575e9 | 909888 | 173241360 | 113 | 1.7405e+05 | false | not_converged | 1.8284e-03 | NaN | max\_eval; cost test passes |
| 10 | Ipopt | 8.2075208e7 | 6650 | 760336 | 98 | 1.7405e+05 | true | ok | 2.5136e-04 | NaN | acceptable |
| 10 | JSOSolvers | 5.1943709e7 | 24615 | 7565568 | 501 | 1.8320e+05 | false | not_converged | 9.1446e+03 | NaN | max\_iter |
| 10 | LeastSquaresOptim | 332062.5 | 617 | 1341856 | 54 | 1.7405e+05 | true | ok | 1.3905e-05 | NaN | converged |
| 10 | MadNLP | 2.576375e6 | 1108 | 100880 | 16 | 1.8290e+05 | false | above_reference | 8.8446e+03 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 1.828979e+05, above the reference 1.740532e+05; predicted reduction / cost 4.84e-02 |
| 10 | NonlinearSolve | 9.006583e6 | 11024 | 30546400 | 500 | 3.7936e+19 | false | not_converged | 3.7936e+19 | NaN | MaxIters |
| 10 | Optim | 713271.0 | 1831 | 485984 | 45 | 1.8488e+05 | false | above_reference | 1.0822e+04 | NaN | converged; claimed convergence at cost 1.848753e+05, above the reference 1.740532e+05; predicted reduction / cost 5.85e-02 |
| 10 | SecondOrderOptimization | 311125.0 | 8800 | 369152 | 8 | 1.7405e+05 | true | ok | 1.0499e-04 | NaN | rel\_dcost, step\_size, stalled |
| 14 | CaNNOLeS | 8.299441875e9 | 909624 | 246957776 | 121 | 1.9383e+05 | false | not_converged | 1.5130e-02 | NaN | max\_eval; cost test passes |
| 14 | Ipopt | 7.310859585e8 | 24638 | 3649344 | 391 | 1.9383e+05 | true | ok | 4.7369e-02 | NaN | acceptable |
| 14 | JSOSolvers | 9.2740709e7 | 18588 | 8311040 | 501 | 1.9500e+05 | false | not_converged | 1.1679e+03 | NaN | max\_iter |
| 14 | LeastSquaresOptim | 542625.5 | 482 | 1320992 | 24 | 1.9383e+05 | true | ok | 1.9190e-11 | NaN | converged |
| 14 | MadNLP | 1.9026875e6 | 725 | 80608 | 4 | 1.9451e+05 | false | above_reference | 6.8398e+02 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 1.945131e+05, above the reference 1.938291e+05; predicted reduction / cost 3.52e-03 |
| 14 | NonlinearSolve | 1.6902708e7 | 11024 | 34898864 | 497 | 6.5456e+18 | false | not_converged | 6.5456e+18 | NaN | MaxIters |
| 14 | Optim | 1.1785625e6 | 1909 | 767424 | 42 | 2.3555e+05 | false | above_reference | 4.1719e+04 | NaN | converged; claimed convergence at cost 2.355482e+05, above the reference 1.938291e+05; predicted reduction / cost 1.77e-01 |
| 14 | SecondOrderOptimization | 250895.5 | 9139 | 425280 | 6 | 1.9383e+05 | true | ok | 5.2844e-10 | NaN | rel\_dcost, step\_size |
| 19 | CaNNOLeS | 1.4938774333e10 | 914352 | 301712752 | 93 | 1.8697e+03 | false | not_converged | 8.6753e-02 | NaN | max\_eval; cost test passes |
| 19 | Ipopt | 1.723081042e9 | 29345 | 4918720 | 500 | 4.9805e+03 | false | not_converged | 3.1109e+03 | NaN | max\_iter |
| 19 | JSOSolvers | 9.62947334e8 | 150659 | 85950016 | 501 | 3.8745e+04 | false | not_converged | 3.6875e+04 | NaN | max\_iter |
| 19 | LeastSquaresOptim | 1.230271e6 | 754 | 1616752 | 77 | 1.8696e+03 | true | ok | 1.6294e-10 | NaN | converged |
| 19 | MadNLP | 3.555438e6 | 756 | 95664 | 5 | 1.6776e+04 | false | above_reference | 1.4906e+04 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 1.677554e+04, above the reference 1.869606e+03; predicted reduction / cost 8.89e-01 |
| 19 | NonlinearSolve | 1.13852915e7 | 3882 | 3493392 | 80 | 1.8696e+03 | true | ok | 3.2197e-09 | NaN | StalledSuccess |
| 19 | Optim | 5.5967375e7 | 29163 | 16864448 | 500 | 8.7277e+04 | false | not_converged | 8.5408e+04 | NaN | not converged |
| 19 | SecondOrderOptimization | 440750.0 | 16283 | 745840 | 8 | 1.8696e+03 | true | ok | 8.6830e-11 | NaN | step\_size |
| 25 | CaNNOLeS | 2.5818268542e10 | 914186 | 388495536 | 183 | 7.8599e-02 | false | not_converged | 8.0043e-07 | NaN | max\_eval; cost test passes |
| 25 | Ipopt | 4.228395833e9 | 29921 | 6294304 | 500 | 7.8891e-02 | false | not_converged | 2.9220e-04 | NaN | max\_iter; cost test passes |
| 25 | JSOSolvers | 1.383095958e9 | 130931 | 96909392 | 501 | 2.3808e+00 | false | not_converged | 2.3022e+00 | NaN | max\_iter; cost test passes |
| 25 | LeastSquaresOptim | 1.4946875e6 | 554 | 1214192 | 57 | 7.8598e-02 | true | ok | 4.5297e-17 | NaN | converged |
| 25 | MadNLP | 8.2586875e6 | 764 | 117376 | 5 | 8.2681e-02 | true | ok | 4.0823e-03 | NaN | SOLVE\_SUCCEEDED |
| 25 | NonlinearSolve | 1.41665835e7 | 2746 | 3854688 | 57 | 7.8598e-02 | true | ok | 2.9487e-16 | NaN | StalledSuccess |
| 25 | Optim | 2.20027915e7 | 15686 | 14080400 | 298 | 2.8221e+00 | true | ok | 2.7435e+00 | NaN | converged |
| 25 | SecondOrderOptimization | 294791.5 | 10666 | 677360 | 4 | 7.8598e-02 | true | ok | 1.0790e-16 | NaN | rel\_dcost |
| 35 | CaNNOLeS | 3.0006600667e10 | 652437 | 351297184 | 180 | 1.5474e-03 | false | timeout | 3.6545e-08 | NaN | max\_time; cost test passes |
| 35 | Ipopt | 1.0880082833e10 | 33190 | 9368864 | 500 | 1.5623e-03 | false | not_converged | 1.4934e-05 | NaN | max\_iter; cost test passes |
| 35 | JSOSolvers | 2.690299417e9 | 188801 | 152477184 | 501 | 2.3085e-03 | false | not_converged | 7.6109e-04 | NaN | max\_iter; cost test passes |
| 35 | LeastSquaresOptim | 3.5319585e6 | 390 | 1252496 | 19 | 1.5474e-03 | true | ok | 4.2776e-18 | NaN | converged |
| 35 | MadNLP | 1.2095833e7 | 707 | 154176 | 3 | 2.1035e-03 | true | ok | 5.5610e-04 | NaN | SOLVE\_SUCCEEDED |
| 35 | NonlinearSolve | 2.4645959e7 | 2765 | 6027072 | 53 | 1.5474e-03 | true | ok | 7.8809e-18 | NaN | StalledSuccess |
| 35 | Optim | 3.2028125e6 | 733 | 1110240 | 21 | 2.1083e-03 | true | ok | 5.6088e-04 | NaN | converged |
| 35 | SecondOrderOptimization | 1.84398875e8 | 36899 | 1828480 | 10 | 1.5474e-03 | true | ok | 5.8420e-17 | NaN | rel\_dcost, step\_size |
| 47 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 35 |
| 47 | Ipopt | 2.222947625e9 | 3030 | 1026720 | 43 | 7.3039e-08 | true | ok | 3.1314e-08 | NaN | first\_order |
| 47 | JSOSolvers | 5.569121083e9 | 232134 | 223826304 | 501 | 7.2743e-07 | false | not_converged | 6.8570e-07 | NaN | max\_iter; cost test passes |
| 47 | LeastSquaresOptim | 6.6275205e6 | 352 | 1273936 | 17 | 4.1725e-08 | true | ok | 1.8453e-21 | NaN | converged |
| 47 | MadNLP | 2.4336521e7 | 718 | 235568 | 3 | 2.2473e-07 | true | ok | 1.8301e-07 | NaN | SOLVE\_SUCCEEDED |
| 47 | NonlinearSolve | 4.59750625e7 | 2758 | 8408528 | 52 | 4.1725e-08 | true | ok | 8.1830e-22 | NaN | StalledSuccess |
| 47 | Optim | 7.8125583e7 | 15423 | 47596176 | 257 | 1.0173e-04 | true | ok | 1.0169e-04 | NaN | converged |
| 47 | SecondOrderOptimization | 1.024415205e8 | 24748 | 1747168 | 5 | 4.1725e-08 | true | ok | 4.2315e-22 | NaN | rel\_dcost, abs\_dcost |
| 64 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 35 |
| 64 | Ipopt | 1.358788575e10 | 7473 | 3322960 | 105 | 4.5063e-08 | true | ok | 4.5063e-08 | NaN | first\_order |
| 64 | JSOSolvers | 1.032346875e9 | 25582 | 31437152 | 319 | 1.1629e-09 | false | not_converged | 1.1629e-09 | NaN | not\_desc; cost test passes |
| 64 | LeastSquaresOptim | 1.6659563e7 | 333 | 1433968 | 16 | 4.4865e-15 | true | ok | 2.9417e-22 | NaN | converged |
| 64 | MadNLP | 6.1119167e7 | 729 | 404832 | 3 | 8.1048e-03 | true | ok | 8.1048e-03 | NaN | SOLVE\_SUCCEEDED |
| 64 | NonlinearSolve | 5.30882085e7 | 1604 | 7443184 | 51 | 4.4865e-15 | true | ok | 1.5780e-20 | NaN | StalledSuccess |
| 64 | Optim | 1.327825e7 | 881 | 3789408 | 24 | 1.3371e-07 | true | ok | 1.3371e-07 | NaN | converged |
| 64 | SecondOrderOptimization | 1.17061729e8 | 40258 | 2964368 | 5 | 4.4865e-15 | true | ok | 2.3698e-22 | NaN | abs\_dcost |

---

## Recommendation Followed

What each row other than SecondOrderOptimization's ran of the case's recommendation: its package's method for the recommended iterator where it has one, else its nearest, and the package's option for the recommended linear solve where it offers one, else its default.

| Size | Row | Iterator | Linear Solve |
|:---|:---|:---|:---|
| 4 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 4 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 4 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 4 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.QR() |
| 4 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 4 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 4 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 5 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 5 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 5 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 5 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.QR() |
| 5 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 5 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 5 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 7 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 7 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 7 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 7 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.QR() |
| 7 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 7 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 7 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 10 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 10 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 10 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.QR() |
| 10 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 10 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 10 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 14 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 14 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 14 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 14 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.QR() |
| 14 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 14 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | no: a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver |
| 14 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 19 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 19 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 19 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 19 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.QR() |
| 19 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 19 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = QRFactorization() |
| 19 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 25 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 25 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 25 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 25 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.QR() |
| 25 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 25 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = QRFactorization() |
| 25 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 35 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 35 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 35 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 35 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.QR() |
| 35 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 35 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = QRFactorization() |
| 35 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 47 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 47 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 47 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 47 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.QR() |
| 47 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 47 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = QRFactorization() |
| 47 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 64 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 64 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 64 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 64 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.QR() |
| 64 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 64 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = QRFactorization() |
| 64 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
