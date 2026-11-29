# Benchmark Results: Ill-Conditioned Polynomial Fitting

- **Category**: medium_dense
- **Scaling Metric**: Coefficients n
- **Optimizer Target Model**: Standalone
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-29T17:50:14
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=1, Julia threads=8, BLAS threads=1
- **Git Commit**: 60174f2
- **Dependency Commits**: BlockLinearSystems f7c3531, DampedLinearSolve 8dee976, NLLSModel 168e89b, OptimizationVariableInterface cd7c159, SecondOrderOptimization 259dd69

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 4 | JuMP | 7861.0 | 2 | 32 | 18209.0 | 5 | 128 |
| 4 | NLLSModel | 333.3333333333333 | 1 | 16 | 880.6818181818181 | 1 | 32 |
| 4 | Standalone | 303.84615384615387 | 1 | 16 | 1003.8181818181819 | 1 | 32 |
| 5 | JuMP | 10542.0 | 2 | 32 | 25750.0 | 5 | 128 |
| 5 | NLLSModel | 420.7450980392157 | 1 | 16 | 1218.75 | 1 | 32 |
| 5 | Standalone | 401.3157894736842 | 1 | 16 | 1286.5 | 1 | 32 |
| 7 | JuMP | 17459.0 | 2 | 32 | 47583.0 | 5 | 128 |
| 7 | NLLSModel | 581.0277777777778 | 1 | 16 | 2125.0 | 1 | 32 |
| 7 | Standalone | 537.5 | 1 | 16 | 2154.2 | 1 | 32 |
| 10 | JuMP | 31417.0 | 2 | 32 | 81500.0 | 5 | 128 |
| 10 | NLLSModel | 798.0769230769231 | 1 | 16 | 3861.1666666666665 | 1 | 32 |
| 10 | Standalone | 776.7857142857143 | 1 | 16 | 3065.4285714285716 | 1 | 32 |
| 14 | JuMP | 50750.0 | 2 | 32 | 218166.0 | 5 | 128 |
| 14 | NLLSModel | 1484.375 | 1 | 16 | 7986.0 | 1 | 32 |
| 14 | Standalone | 1333.3125 | 1 | 16 | 6083.25 | 1 | 32 |
| 19 | JuMP | 92625.0 | 2 | 32 | 371541.0 | 5 | 128 |
| 19 | NLLSModel | 2129.2 | 1 | 16 | 15000.0 | 1 | 32 |
| 19 | Standalone | 2041.7272727272727 | 1 | 16 | 10834.0 | 1 | 32 |
| 25 | JuMP | 138042.0 | 2 | 32 | 848375.0 | 5 | 128 |
| 25 | NLLSModel | 3238.1428571428573 | 1 | 16 | 28042.0 | 1 | 32 |
| 25 | Standalone | 3244.0 | 1 | 16 | 17000.0 | 1 | 32 |
| 35 | JuMP | 274958.0 | 2 | 32 | 2.312166e6 | 5 | 128 |
| 35 | NLLSModel | 6281.25 | 1 | 16 | 61625.0 | 1 | 32 |
| 35 | Standalone | 5739.75 | 1 | 16 | 37584.0 | 1 | 32 |
| 47 | JuMP | 547292.0 | 2 | 32 | 5.331541e6 | 5 | 128 |
| 47 | NLLSModel | 11667.0 | 1 | 16 | 128666.0 | 1 | 32 |
| 47 | Standalone | 10166.0 | 1 | 16 | 74833.0 | 1 | 32 |
| 64 | JuMP | 1.078958e6 | 2 | 32 | 1.3419584e7 | 5 | 128 |
| 64 | NLLSModel | 22375.0 | 1 | 16 | 272875.0 | 1 | 32 |
| 64 | Standalone | 19458.0 | 1 | 16 | 214084.0 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 4 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000101166 |
| 5 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.024704583 |
| 7 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.0001375 |
| 10 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.00013875 |
| 14 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000193167 |
| 19 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000273625 |
| 25 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000372166 |
| 35 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000597208 |
| 47 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000925792 |
| 64 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.001576791 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 4 | CaNNOLeS | 7.67450166e8 | 519713 | 24762608 | 147 | 5.9208e+06 | false | not_converged | 2.5810e-11 | NaN | max\_eval; cost test passes |
| 4 | Ipopt | 8.411208e6 | 4669 | 296608 | 37 | 5.9208e+06 | true | ok | 8.9757e-12 | NaN | acceptable |
| 4 | JSOSolvers (tron) | 1.1733583e7 | 6146 | 297456 | 501 | 2.9315e+08 | false | not_converged | 2.8723e+08 | NaN | max\_iter |
| 4 | JSOSolvers (trunk) | 9.026792e6 | 4178 | 202176 | 501 | 2.9315e+08 | false | not_converged | 2.8723e+08 | NaN | max\_iter |
| 4 | LeastSquaresOptim (Dogleg) | 133083.5 | 593 | 1339984 | 51 | 5.9208e+06 | true | ok | 1.1050e-06 | NaN | converged |
| 4 | LeastSquaresOptim (LM) | 20166.5 | 93 | 208272 | 4 | 2.9315e+08 | false | above_reference | 2.8723e+08 | NaN | converged; claimed convergence at cost 2.931513e+08, above the reference 5.920848e+06; predicted reduction / cost 9.82e-01 |
| 4 | MadNLP | 1.44859125e8 | 99544 | 1650048 | 500 | 5.9208e+06 | false | not_converged | 1.8678e-11 | NaN | MAXIMUM\_ITERATIONS\_EXCEEDED; cost test passes |
| 4 | NonlinearSolve (LM) | 1.920292e6 | 4666 | 637040 | 500 | 5.9208e+06 | false | not_converged | 1.5615e-07 | NaN | MaxIters; cost test passes |
| 4 | NonlinearSolve (TrustRegion) | 2.84125e6 | 10023 | 26362832 | 501 | 1.2801e+18 | false | not_converged | 1.2801e+18 | NaN | MaxIters |
| 4 | Optim (Newton) | 21417.0 | 103 | 4656 | 5 | 2.9315e+08 | false | above_reference | 2.8723e+08 | NaN | converged; claimed convergence at cost 2.931490e+08, above the reference 5.920848e+06; predicted reduction / cost 9.82e-01 |
| 4 | Optim (NewtonTrustRegion) | 140645.5 | 1118 | 98000 | 21 | 2.9315e+08 | false | above_reference | 2.8723e+08 | NaN | converged; claimed convergence at cost 2.931509e+08, above the reference 5.920848e+06; predicted reduction / cost 9.82e-01 |
| 4 | SecondOrderOptimization | 314938.0 | 3264 | 128512 | 7 | 5.9208e+06 | true | ok | 1.1075e-07 | NaN | rel\_dcost, step\_size, stalled |
| 5 | CaNNOLeS | 1.050239875e9 | 516603 | 24671200 | 105 | 7.1093e+06 | false | not_converged | 2.4925e+00 | NaN | max\_eval; cost test passes |
| 5 | Ipopt | 7.1452104e7 | 14482 | 863280 | 226 | 7.1093e+06 | true | ok | 4.6930e-04 | NaN | acceptable |
| 5 | JSOSolvers (tron) | 2.9945166e7 | 12818 | 618272 | 501 | 3.5044e+08 | false | not_converged | 3.4333e+08 | NaN | max\_iter |
| 5 | JSOSolvers (trunk) | 1.0802208e7 | 4521 | 225152 | 408 | 7.1131e+06 | false | not_converged | 3.7973e+03 | NaN | not\_desc |
| 5 | LeastSquaresOptim (Dogleg) | 142770.5 | 587 | 1400368 | 46 | 7.1093e+06 | true | ok | 2.9461e-06 | NaN | converged |
| 5 | LeastSquaresOptim (LM) | 110771.0 | 453 | 1243264 | 24 | 7.1131e+06 | false | above_reference | 3.7974e+03 | NaN | converged; claimed convergence at cost 7.113095e+06, above the reference 7.109298e+06; predicted reduction / cost 5.33e-04 |
| 5 | MadNLP | 1.3394795e6 | 670 | 53312 | 14 | 7.1129e+06 | false | above_reference | 3.6255e+03 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 7.112923e+06, above the reference 7.109298e+06; predicted reduction / cost 5.09e-04 |
| 5 | NonlinearSolve (LM) | 2.138438e6 | 4054 | 667344 | 432 | 7.1093e+06 | true | ok | 3.4393e-08 | NaN | StalledSuccess |
| 5 | NonlinearSolve (TrustRegion) | 2.9895e6 | 10023 | 26843520 | 501 | 3.4970e+18 | false | not_converged | 3.4970e+18 | NaN | MaxIters |
| 5 | Optim (Newton) | 26771.0 | 103 | 4784 | 5 | 7.1131e+06 | false | above_reference | 3.7973e+03 | NaN | converged; claimed convergence at cost 7.113095e+06, above the reference 7.109298e+06; predicted reduction / cost 5.33e-04 |
| 5 | Optim (NewtonTrustRegion) | 103187.5 | 704 | 72080 | 13 | 3.5840e+08 | false | above_reference | 3.5129e+08 | NaN | converged; claimed convergence at cost 3.583998e+08, above the reference 7.109298e+06; predicted reduction / cost 9.82e-01 |
| 5 | SecondOrderOptimization | 203854.5 | 2266 | 99216 | 4 | 7.1093e+06 | true | ok | 1.4534e-07 | NaN | rel\_dcost |
| 7 | CaNNOLeS | 1.785331708e9 | 515845 | 27875984 | 112 | 1.3840e+05 | false | not_converged | 4.3439e-01 | NaN | max\_eval; cost test passes |
| 7 | Ipopt | 4.6740292e7 | 6464 | 436544 | 97 | 1.3840e+05 | true | ok | 6.6417e-02 | NaN | acceptable |
| 7 | JSOSolvers (tron) | 3.9304334e7 | 9293 | 450256 | 501 | 9.3769e+06 | false | not_converged | 9.2385e+06 | NaN | max\_iter |
| 7 | JSOSolvers (trunk) | 2.1324542e7 | 4580 | 222896 | 501 | 9.3770e+06 | false | not_converged | 9.2386e+06 | NaN | max\_iter |
| 7 | LeastSquaresOptim (Dogleg) | 207833.0 | 584 | 1372832 | 42 | 1.3840e+05 | true | ok | 6.5593e-06 | NaN | converged |
| 7 | LeastSquaresOptim (LM) | 5.9336417e7 | 9522 | 26246112 | 500 | 1.3854e+05 | false | not_converged | 1.4236e+02 | NaN | not converged |
| 7 | MadNLP | 508584.0 | 582 | 53744 | 3 | 1.3990e+05 | false | above_reference | 1.4985e+03 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 1.398958e+05, above the reference 1.383973e+05; predicted reduction / cost 1.07e-02 |
| 7 | NonlinearSolve (LM) | 3.86775e6 | 4670 | 1160592 | 500 | 1.3840e+05 | false | not_converged | 1.2492e-06 | NaN | MaxIters; cost test passes |
| 7 | NonlinearSolve (TrustRegion) | 5.633458e6 | 11024 | 28333968 | 501 | 8.4348e+18 | false | not_converged | 8.4348e+18 | NaN | MaxIters |
| 7 | Optim (Newton) | 813041.5 | 1910 | 63184 | 144 | 1.3937e+05 | false | above_reference | 9.7701e+02 | NaN | converged; claimed convergence at cost 1.393744e+05, above the reference 1.383973e+05; predicted reduction / cost 7.01e-03 |
| 7 | Optim (NewtonTrustRegion) | 595146.0 | 2850 | 439840 | 46 | 9.3794e+06 | false | above_reference | 9.2410e+06 | NaN | converged; claimed convergence at cost 9.379389e+06, above the reference 1.383973e+05; predicted reduction / cost 9.85e-01 |
| 7 | SecondOrderOptimization | 293916.5 | 3104 | 141856 | 4 | 1.3840e+05 | true | ok | 6.2901e-11 | NaN | rel\_dcost |
| 10 | CaNNOLeS | 3.151541584e9 | 515494 | 34340320 | 109 | 1.7405e+05 | false | not_converged | 1.6622e-03 | NaN | max\_eval; cost test passes |
| 10 | Ipopt | 1.379466875e8 | 9753 | 731264 | 157 | 1.7405e+05 | true | ok | 2.1588e-03 | NaN | acceptable |
| 10 | JSOSolvers (tron) | 9.4382792e7 | 13002 | 630112 | 501 | 1.8364e+05 | false | not_converged | 9.5884e+03 | NaN | max\_iter |
| 10 | JSOSolvers (trunk) | 4.1390042e7 | 5248 | 256368 | 501 | 1.8317e+05 | false | not_converged | 9.1136e+03 | NaN | max\_iter |
| 10 | LeastSquaresOptim (Dogleg) | 321645.5 | 617 | 1341856 | 54 | 1.7405e+05 | true | ok | 1.3905e-05 | NaN | converged |
| 10 | LeastSquaresOptim (LM) | 1.630167e6 | 2682 | 7445968 | 140 | 1.7405e+05 | true | ok | 1.2404e-02 | NaN | converged |
| 10 | MadNLP | 1.9018545e6 | 670 | 59904 | 14 | 1.7829e+05 | false | above_reference | 4.2331e+03 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 1.782863e+05, above the reference 1.740532e+05; predicted reduction / cost 2.37e-02 |
| 10 | NonlinearSolve (LM) | 6.473833e6 | 4670 | 1932176 | 500 | 1.7405e+05 | false | not_converged | 2.0236e-07 | NaN | MaxIters; cost test passes |
| 10 | NonlinearSolve (TrustRegion) | 3.7967e7 | 11024 | 30546400 | 500 | 3.7936e+19 | false | not_converged | 3.7936e+19 | NaN | MaxIters |
| 10 | Optim (Newton) | 871875.0 | 1504 | 53072 | 112 | 1.7406e+05 | true | ok | 2.3077e+00 | NaN | converged |
| 10 | Optim (NewtonTrustRegion) | 735896.0 | 1831 | 485984 | 45 | 1.8488e+05 | false | above_reference | 1.0822e+04 | NaN | converged; claimed convergence at cost 1.848753e+05, above the reference 1.740532e+05; predicted reduction / cost 5.85e-02 |
| 10 | SecondOrderOptimization | 854937.5 | 8701 | 366544 | 8 | 1.7405e+05 | true | ok | 1.0499e-04 | NaN | rel\_dcost, step\_size, stalled |
| 14 | CaNNOLeS | 5.453665542e9 | 515148 | 40913376 | 122 | 1.9383e+05 | false | not_converged | 1.8401e-02 | NaN | max\_eval; cost test passes |
| 14 | Ipopt | 1.85920375e8 | 6909 | 699872 | 109 | 1.9383e+05 | true | ok | 7.5878e-03 | NaN | acceptable |
| 14 | JSOSolvers (tron) | 3.2056125e7 | 2928 | 154368 | 67 | 1.9552e+05 | false | not_converged | 1.6877e+03 | NaN | small\_step |
| 14 | JSOSolvers (trunk) | 1.69849833e8 | 13484 | 654064 | 501 | 1.9538e+05 | false | not_converged | 1.5508e+03 | NaN | max\_iter |
| 14 | LeastSquaresOptim (Dogleg) | 507666.0 | 482 | 1320992 | 24 | 1.9383e+05 | true | ok | 1.9190e-11 | NaN | converged |
| 14 | LeastSquaresOptim (LM) | 5.993687e6 | 5342 | 15210240 | 280 | 1.9383e+05 | true | ok | 1.1272e-01 | NaN | converged |
| 14 | MadNLP | 1.630229e6 | 598 | 65936 | 5 | 1.9477e+05 | false | above_reference | 9.4351e+02 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 1.947727e+05, above the reference 1.938291e+05; predicted reduction / cost 4.84e-03 |
| 14 | NonlinearSolve (LM) | 1.1571209e7 | 4670 | 3000768 | 500 | 1.9383e+05 | false | not_converged | 2.7969e-07 | NaN | MaxIters; cost test passes |
| 14 | NonlinearSolve (TrustRegion) | 1.596925e7 | 11024 | 34898864 | 497 | 6.5456e+18 | false | not_converged | 6.5456e+18 | NaN | MaxIters |
| 14 | Optim (Newton) | 808458.5 | 833 | 31968 | 55 | 1.9383e+05 | true | ok | 1.6415e-01 | NaN | converged |
| 14 | Optim (NewtonTrustRegion) | 1.218834e6 | 1909 | 767424 | 42 | 2.3555e+05 | false | above_reference | 4.1719e+04 | NaN | converged; claimed convergence at cost 2.355482e+05, above the reference 1.938291e+05; predicted reduction / cost 1.77e-01 |
| 14 | SecondOrderOptimization | 942625.0 | 9045 | 423216 | 6 | 1.9383e+05 | true | ok | 5.2844e-10 | NaN | rel\_dcost, step\_size |
| 19 | CaNNOLeS | 9.895799334e9 | 521683 | 47735568 | 111 | 1.8698e+03 | false | not_converged | 1.7902e-01 | NaN | max\_eval; cost test passes |
| 19 | Ipopt | 1.612127625e9 | 28620 | 2690032 | 500 | 4.5184e+03 | false | not_converged | 2.6488e+03 | NaN | max\_iter |
| 19 | JSOSolvers (tron) | 9.487485e8 | 46344 | 2240592 | 499 | 5.3390e+04 | false | not_converged | 5.1520e+04 | NaN | small\_step |
| 19 | JSOSolvers (trunk) | 7.83034458e8 | 38854 | 1873616 | 501 | 4.0719e+04 | false | not_converged | 3.8849e+04 | NaN | max\_iter |
| 19 | LeastSquaresOptim (Dogleg) | 1.2255e6 | 754 | 1616752 | 77 | 1.8696e+03 | true | ok | 1.6294e-10 | NaN | converged |
| 19 | LeastSquaresOptim (LM) | 1.8834375e7 | 9522 | 28257840 | 500 | 4.3851e+03 | false | not_converged | 2.5155e+03 | NaN | not converged |
| 19 | MadNLP | 2.336792e6 | 598 | 78576 | 5 | 1.6780e+04 | false | above_reference | 1.4910e+04 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 1.677966e+04, above the reference 1.869606e+03; predicted reduction / cost 8.89e-01 |
| 19 | NonlinearSolve (LM) | 1.9532334e7 | 5653 | 4930000 | 500 | 1.8696e+03 | false | not_converged | 2.0040e-06 | NaN | MaxIters; cost test passes |
| 19 | NonlinearSolve (TrustRegion) | 1.1308e7 | 3882 | 3493392 | 80 | 1.8696e+03 | true | ok | 3.2197e-09 | NaN | StalledSuccess |
| 19 | Optim (Newton) | 1.1418917e7 | 7395 | 247248 | 500 | 2.3970e+03 | false | not_converged | 5.2738e+02 | NaN | not converged |
| 19 | Optim (NewtonTrustRegion) | 2.3495459e7 | 29163 | 16864448 | 500 | 8.7277e+04 | false | not_converged | 8.5408e+04 | NaN | not converged |
| 19 | SecondOrderOptimization | 1.717271e6 | 16149 | 742528 | 8 | 1.8696e+03 | true | ok | 8.6830e-11 | NaN | step\_size |
| 25 | CaNNOLeS | 1.7375157708e10 | 520509 | 57805424 | 165 | 7.8599e-02 | false | not_converged | 3.2437e-07 | NaN | max\_eval; cost test passes |
| 25 | Ipopt | 3.913264916e9 | 28411 | 3195552 | 500 | 7.8796e-02 | false | not_converged | 1.9764e-04 | NaN | max\_iter; cost test passes |
| 25 | JSOSolvers (tron) | 8.5266225e8 | 24656 | 1198256 | 501 | 2.3808e+00 | false | not_converged | 2.3022e+00 | NaN | max\_iter; cost test passes |
| 25 | JSOSolvers (trunk) | 9.77301541e8 | 29012 | 1404032 | 501 | 2.3800e+00 | false | not_converged | 2.3015e+00 | NaN | max\_iter; cost test passes |
| 25 | LeastSquaresOptim (Dogleg) | 1.488563e6 | 554 | 1214192 | 57 | 7.8598e-02 | true | ok | 4.5297e-17 | NaN | converged |
| 25 | LeastSquaresOptim (LM) | 3.33935e7 | 9522 | 28895728 | 500 | 7.8969e-02 | false | not_converged | 3.7082e-04 | NaN | not converged; cost test passes |
| 25 | MadNLP | 1.0376146e7 | 654 | 100960 | 11 | 1.2963e-01 | true | ok | 5.1035e-02 | NaN | SOLVE\_SUCCEEDED |
| 25 | NonlinearSolve (LM) | 1.3897396e7 | 2430 | 3265312 | 207 | 7.8598e-02 | true | ok | 3.4897e-13 | NaN | StalledSuccess |
| 25 | NonlinearSolve (TrustRegion) | 1.39744375e7 | 2746 | 3854688 | 57 | 7.8598e-02 | true | ok | 2.9487e-16 | NaN | StalledSuccess |
| 25 | Optim (Newton) | 1.8286375e7 | 7820 | 270608 | 500 | 1.8396e+00 | false | not_converged | 1.7610e+00 | NaN | not converged; cost test passes |
| 25 | Optim (NewtonTrustRegion) | 2.23977085e7 | 15686 | 14080400 | 298 | 2.8221e+00 | true | ok | 2.7435e+00 | NaN | converged |
| 25 | SecondOrderOptimization | 1.1884585e6 | 10593 | 675840 | 4 | 7.8598e-02 | true | ok | 1.0790e-16 | NaN | rel\_dcost |
| 35 | CaNNOLeS | 3.000465175e10 | 476007 | 68704960 | 171 | 1.5474e-03 | false | timeout | 8.4881e-09 | NaN | max\_time; cost test passes |
| 35 | Ipopt | 9.26823525e9 | 29026 | 4346192 | 500 | 1.5521e-03 | false | not_converged | 4.6405e-06 | NaN | max\_iter; cost test passes |
| 35 | JSOSolvers (tron) | 1.075635041e9 | 16646 | 821600 | 501 | 2.3080e-03 | false | not_converged | 7.6062e-04 | NaN | max\_iter; cost test passes |
| 35 | JSOSolvers (trunk) | 5.2909875e8 | 7983 | 400992 | 501 | 2.3077e-03 | false | not_converged | 7.6030e-04 | NaN | max\_iter; cost test passes |
| 35 | LeastSquaresOptim (Dogleg) | 2.8022295e6 | 390 | 1252496 | 19 | 1.5474e-03 | true | ok | 4.2776e-18 | NaN | converged |
| 35 | LeastSquaresOptim (LM) | 7.8061083e7 | 9525 | 30651520 | 500 | 1.5480e-03 | false | not_converged | 6.2106e-07 | NaN | not converged; cost test passes |
| 35 | MadNLP | 6.487146e6 | 606 | 141696 | 3 | 2.0900e-03 | true | ok | 5.4263e-04 | NaN | SOLVE\_SUCCEEDED |
| 35 | NonlinearSolve (LM) | 2.61744995e7 | 2851 | 5788064 | 207 | 1.5474e-03 | true | ok | 1.5169e-14 | NaN | StalledSuccess |
| 35 | NonlinearSolve (TrustRegion) | 2.3716166e7 | 2765 | 6027072 | 53 | 1.5474e-03 | true | ok | 7.8809e-18 | NaN | StalledSuccess |
| 35 | Optim (Newton) | 3.4419291e7 | 8948 | 650928 | 500 | 1.5491e-03 | false | not_converged | 1.7337e-06 | NaN | not converged; cost test passes |
| 35 | Optim (NewtonTrustRegion) | 3.1432915e6 | 733 | 1110240 | 21 | 2.1083e-03 | true | ok | 5.6088e-04 | NaN | converged |
| 35 | SecondOrderOptimization | 4.522896e6 | 36738 | 1824096 | 10 | 1.5474e-03 | true | ok | 5.8420e-17 | NaN | rel\_dcost, step\_size |
| 47 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 35 |
| 47 | Ipopt | 1.94662041e8 | 504 | 1040912 | 4 | 6.6066e-08 | true | ok | 2.4341e-08 | NaN | first\_order |
| 47 | JSOSolvers (tron) | 2.195153917e9 | 20684 | 1025632 | 272 | 7.2686e-07 | false | not_converged | 6.8514e-07 | NaN | small\_step; cost test passes |
| 47 | JSOSolvers (trunk) | 4.47724425e9 | 42742 | 2073552 | 501 | 7.2792e-07 | false | not_converged | 6.8620e-07 | NaN | max\_iter; cost test passes |
| 47 | LeastSquaresOptim (Dogleg) | 4.937459e6 | 352 | 1273936 | 17 | 4.1725e-08 | true | ok | 1.8453e-21 | NaN | converged |
| 47 | LeastSquaresOptim (LM) | 1.84462458e8 | 9525 | 32959296 | 500 | 4.3828e-08 | false | not_converged | 2.1029e-09 | NaN | not converged; cost test passes |
| 47 | MadNLP | 1.4621459e7 | 606 | 221264 | 3 | 1.1582e-02 | true | ok | 1.1582e-02 | NaN | SOLVE\_SUCCEEDED |
| 47 | NonlinearSolve (LM) | 4.9087771e7 | 2825 | 8076288 | 205 | 4.1725e-08 | true | ok | 4.1348e-18 | NaN | StalledSuccess |
| 47 | NonlinearSolve (TrustRegion) | 4.4835708e7 | 2758 | 8408528 | 52 | 4.1725e-08 | true | ok | 8.1830e-22 | NaN | StalledSuccess |
| 47 | Optim (Newton) | 6.1113458e7 | 8435 | 326480 | 500 | 4.5127e-08 | false | not_converged | 3.4022e-09 | NaN | not converged; cost test passes |
| 47 | Optim (NewtonTrustRegion) | 9.80133755e7 | 15423 | 47596176 | 257 | 1.0173e-04 | true | ok | 1.0169e-04 | NaN | converged |
| 47 | SecondOrderOptimization | 3.5384375e6 | 24659 | 1745104 | 5 | 4.1725e-08 | true | ok | 4.2315e-22 | NaN | rel\_dcost, abs\_dcost |
| 64 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 35 |
| 64 | Ipopt | 2.90843708e8 | 449 | 1970880 | 3 | 4.8388e-13 | true | ok | 4.7939e-13 | NaN | first\_order |
| 64 | JSOSolvers (tron) | 9.9980225e8 | 4752 | 270672 | 51 | 1.1621e-09 | false | not_converged | 1.1621e-09 | NaN | small\_step; cost test passes |
| 64 | JSOSolvers (trunk) | 6.57072333e8 | 4215 | 237968 | 317 | 1.1621e-09 | false | not_converged | 1.1621e-09 | NaN | not\_desc; cost test passes |
| 64 | LeastSquaresOptim (Dogleg) | 1.1334417e7 | 333 | 1433968 | 16 | 4.4865e-15 | true | ok | 2.9417e-22 | NaN | converged |
| 64 | LeastSquaresOptim (LM) | 4.13416875e8 | 9525 | 36446240 | 500 | 4.2842e-12 | false | not_converged | 4.2797e-12 | NaN | not converged; cost test passes |
| 64 | MadNLP | 3.76597085e7 | 606 | 388416 | 3 | 8.1048e-03 | true | ok | 8.1048e-03 | NaN | SOLVE\_SUCCEEDED |
| 64 | NonlinearSolve (LM) | 9.5904583e7 | 2799 | 11566112 | 203 | 4.4897e-15 | true | ok | 3.0262e-18 | NaN | StalledSuccess |
| 64 | NonlinearSolve (TrustRegion) | 5.2303917e7 | 1620 | 7466096 | 50 | 4.4861e-15 | true | ok | 5.7915e-20 | NaN | StalledSuccess |
| 64 | Optim (Newton) | 1.30064042e8 | 8815 | 369936 | 500 | 6.9050e-05 | false | not_converged | 6.9050e-05 | NaN | not converged; cost test passes |
| 64 | Optim (NewtonTrustRegion) | 1.2282125e7 | 881 | 3789408 | 24 | 1.3371e-07 | true | ok | 1.3371e-07 | NaN | converged |
| 64 | SecondOrderOptimization | 6.981479e6 | 40164 | 2962208 | 5 | 4.4865e-15 | true | ok | 2.3698e-22 | NaN | abs\_dcost |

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
