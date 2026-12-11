# Benchmark Results: Ill-Conditioned Polynomial Fitting

- **Category**: medium_dense
- **Scaling Metric**: Coefficients n
- **Optimizer Target Model**: Standalone
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-08T10:18:44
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
| 4 | JuMP | 458.0 | 2 | 32 | 10542.0 | 5 | 128 |
| 4 | NLLSModel | 290.4714285714286 | 1 | 16 | 863.32 | 1 | 32 |
| 4 | Standalone | 248.3108108108108 | 1 | 16 | 842.0 | 1 | 32 |
| 5 | JuMP | 377.40384615384613 | 2 | 32 | 15709.0 | 5 | 128 |
| 5 | NLLSModel | 367.41818181818184 | 1 | 16 | 1141.2222222222222 | 1 | 32 |
| 5 | Standalone | 318.359375 | 1 | 16 | 1122.6666666666667 | 1 | 32 |
| 7 | JuMP | 379.9019607843137 | 2 | 32 | 30792.0 | 5 | 128 |
| 7 | NLLSModel | 537.2894736842105 | 1 | 16 | 2125.0 | 1 | 32 |
| 7 | Standalone | 488.07142857142856 | 1 | 16 | 2013.888888888889 | 1 | 32 |
| 10 | JuMP | 383.1764705882353 | 2 | 32 | 52292.0 | 5 | 128 |
| 10 | NLLSModel | 761.1923076923077 | 1 | 16 | 3652.8333333333335 | 1 | 32 |
| 10 | Standalone | 692.551724137931 | 1 | 16 | 2946.4285714285716 | 1 | 32 |
| 14 | JuMP | 382.8125 | 2 | 32 | 170334.0 | 5 | 128 |
| 14 | NLLSModel | 1276.0625 | 1 | 16 | 7639.0 | 1 | 32 |
| 14 | Standalone | 1164.3333333333333 | 1 | 16 | 5562.5 | 1 | 32 |
| 19 | JuMP | 384.16 | 2 | 32 | 282167.0 | 5 | 128 |
| 19 | NLLSModel | 1996.2727272727273 | 1 | 16 | 14500.0 | 1 | 32 |
| 19 | Standalone | 1928.0 | 1 | 16 | 10708.0 | 1 | 32 |
| 25 | JuMP | 380.84 | 2 | 32 | 669416.0 | 5 | 128 |
| 25 | NLLSModel | 3059.5714285714284 | 1 | 16 | 26917.0 | 1 | 32 |
| 25 | Standalone | 3053.5714285714284 | 1 | 16 | 16958.0 | 1 | 32 |
| 35 | JuMP | 395.82 | 2 | 32 | 1.648916e6 | 5 | 128 |
| 35 | NLLSModel | 5823.0 | 1 | 16 | 59292.0 | 1 | 32 |
| 35 | Standalone | 5666.75 | 1 | 16 | 37583.0 | 1 | 32 |
| 47 | JuMP | 424.82608695652175 | 2 | 32 | 4.006125e6 | 5 | 128 |
| 47 | NLLSModel | 11542.0 | 1 | 16 | 120917.0 | 1 | 32 |
| 47 | Standalone | 9791.666666666666 | 1 | 16 | 71792.0 | 1 | 32 |
| 64 | JuMP | 405.1489361702128 | 2 | 32 | 1.2130833e7 | 5 | 128 |
| 64 | NLLSModel | 20833.0 | 1 | 16 | 260500.0 | 1 | 32 |
| 64 | Standalone | 19667.0 | 1 | 16 | 203250.0 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 4 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000128291 |
| 5 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.020057292 |
| 7 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.0001055 |
| 10 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 9.4083e-5 |
| 14 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000134541 |
| 19 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.00018725 |
| 25 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000257709 |
| 35 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000437083 |
| 47 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000696833 |
| 64 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.001234083 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 4 | CaNNOLeS | 7.28283875e8 | 519713 | 24762608 | 147 | 5.9208e+06 | false | not_converged | 2.5810e-11 | NaN | max\_eval; cost test passes |
| 4 | Ipopt | 8.027375e6 | 4669 | 296608 | 37 | 5.9208e+06 | true | ok | 8.9757e-12 | NaN | acceptable |
| 4 | JSOSolvers (tron) | 1.1772583e7 | 6146 | 297456 | 501 | 2.9315e+08 | false | not_converged | 2.8723e+08 | NaN | max\_iter |
| 4 | JSOSolvers (trunk) | 8.83675e6 | 4178 | 202176 | 501 | 2.9315e+08 | false | not_converged | 2.8723e+08 | NaN | max\_iter |
| 4 | LeastSquaresOptim (Dogleg) | 99917.0 | 593 | 1339984 | 51 | 5.9208e+06 | true | ok | 1.1050e-06 | NaN | converged |
| 4 | LeastSquaresOptim (LM) | 18208.5 | 93 | 208272 | 4 | 2.9315e+08 | false | above_reference | 2.8723e+08 | NaN | converged; claimed convergence at cost 2.931513e+08, above the reference 5.920848e+06; predicted reduction / cost 9.82e-01 |
| 4 | MadNLP | 1.39391958e8 | 99544 | 1650048 | 500 | 5.9208e+06 | false | not_converged | 1.8678e-11 | NaN | MAXIMUM\_ITERATIONS\_EXCEEDED; cost test passes |
| 4 | NonlinearSolve (LM) | 1.7975e6 | 4666 | 637040 | 500 | 5.9208e+06 | false | not_converged | 1.5615e-07 | NaN | MaxIters; cost test passes |
| 4 | NonlinearSolve (TrustRegion) | 2.704417e6 | 10023 | 26362832 | 501 | 1.2801e+18 | false | not_converged | 1.2801e+18 | NaN | MaxIters |
| 4 | Optim (Newton) | 19562.5 | 103 | 4656 | 5 | 2.9315e+08 | false | above_reference | 2.8723e+08 | NaN | converged; claimed convergence at cost 2.931490e+08, above the reference 5.920848e+06; predicted reduction / cost 9.82e-01 |
| 4 | Optim (NewtonTrustRegion) | 131437.5 | 1118 | 98000 | 21 | 2.9315e+08 | false | above_reference | 2.8723e+08 | NaN | converged; claimed convergence at cost 2.931509e+08, above the reference 5.920848e+06; predicted reduction / cost 9.82e-01 |
| 4 | SecondOrderOptimization | 209708.0 | 3331 | 130144 | 7 | 5.9208e+06 | true | ok | 1.1075e-07 | NaN | rel\_dcost, step\_size, stalled |
| 5 | CaNNOLeS | 1.009297e9 | 516603 | 24671200 | 105 | 7.1093e+06 | false | not_converged | 2.4925e+00 | NaN | max\_eval; cost test passes |
| 5 | Ipopt | 6.7472334e7 | 14482 | 863280 | 226 | 7.1093e+06 | true | ok | 4.6930e-04 | NaN | acceptable |
| 5 | JSOSolvers (tron) | 3.0254292e7 | 12818 | 618272 | 501 | 3.5044e+08 | false | not_converged | 3.4333e+08 | NaN | max\_iter |
| 5 | JSOSolvers (trunk) | 1.064975e7 | 4521 | 225152 | 408 | 7.1131e+06 | false | not_converged | 3.7973e+03 | NaN | not\_desc |
| 5 | LeastSquaresOptim (Dogleg) | 131146.0 | 587 | 1400368 | 46 | 7.1093e+06 | true | ok | 2.9461e-06 | NaN | converged |
| 5 | LeastSquaresOptim (LM) | 101333.5 | 453 | 1243264 | 24 | 7.1131e+06 | false | above_reference | 3.7974e+03 | NaN | converged; claimed convergence at cost 7.113095e+06, above the reference 7.109298e+06; predicted reduction / cost 5.33e-04 |
| 5 | MadNLP | 1.2259795e6 | 670 | 53312 | 14 | 7.1129e+06 | false | above_reference | 3.6255e+03 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 7.112923e+06, above the reference 7.109298e+06; predicted reduction / cost 5.09e-04 |
| 5 | NonlinearSolve (LM) | 1.9621465e6 | 4054 | 667344 | 432 | 7.1093e+06 | true | ok | 3.4393e-08 | NaN | StalledSuccess |
| 5 | NonlinearSolve (TrustRegion) | 2.732458e6 | 10023 | 26843520 | 501 | 3.4970e+18 | false | not_converged | 3.4970e+18 | NaN | MaxIters |
| 5 | Optim (Newton) | 23792.0 | 103 | 4784 | 5 | 7.1131e+06 | false | above_reference | 3.7973e+03 | NaN | converged; claimed convergence at cost 7.113095e+06, above the reference 7.109298e+06; predicted reduction / cost 5.33e-04 |
| 5 | Optim (NewtonTrustRegion) | 104187.5 | 704 | 72080 | 13 | 3.5840e+08 | false | above_reference | 3.5129e+08 | NaN | converged; claimed convergence at cost 3.583998e+08, above the reference 7.109298e+06; predicted reduction / cost 9.82e-01 |
| 5 | SecondOrderOptimization | 153083.5 | 2306 | 99872 | 4 | 7.1093e+06 | true | ok | 1.4534e-07 | NaN | rel\_dcost |
| 7 | CaNNOLeS | 1.745143833e9 | 515845 | 27875984 | 112 | 1.3840e+05 | false | not_converged | 4.3439e-01 | NaN | max\_eval; cost test passes |
| 7 | Ipopt | 4.4658667e7 | 6464 | 436544 | 97 | 1.3840e+05 | true | ok | 6.6417e-02 | NaN | acceptable |
| 7 | JSOSolvers (tron) | 4.1070375e7 | 9293 | 450256 | 501 | 9.3769e+06 | false | not_converged | 9.2385e+06 | NaN | max\_iter |
| 7 | JSOSolvers (trunk) | 2.13955e7 | 4580 | 222896 | 501 | 9.3770e+06 | false | not_converged | 9.2386e+06 | NaN | max\_iter |
| 7 | LeastSquaresOptim (Dogleg) | 212708.5 | 584 | 1372832 | 42 | 1.3840e+05 | true | ok | 6.5593e-06 | NaN | converged |
| 7 | LeastSquaresOptim (LM) | 3.734542e6 | 9522 | 26246112 | 500 | 1.3854e+05 | false | not_converged | 1.4236e+02 | NaN | not converged |
| 7 | MadNLP | 499354.5 | 582 | 53744 | 3 | 1.3990e+05 | false | above_reference | 1.4985e+03 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 1.398958e+05, above the reference 1.383973e+05; predicted reduction / cost 1.07e-02 |
| 7 | NonlinearSolve (LM) | 3.642667e6 | 4670 | 1160592 | 500 | 1.3840e+05 | false | not_converged | 1.2492e-06 | NaN | MaxIters; cost test passes |
| 7 | NonlinearSolve (TrustRegion) | 1.8069792e7 | 11024 | 28333968 | 501 | 8.4348e+18 | false | not_converged | 8.4348e+18 | NaN | MaxIters |
| 7 | Optim (Newton) | 776646.0 | 1910 | 63184 | 144 | 1.3937e+05 | false | above_reference | 9.7701e+02 | NaN | converged; claimed convergence at cost 1.393744e+05, above the reference 1.383973e+05; predicted reduction / cost 7.01e-03 |
| 7 | Optim (NewtonTrustRegion) | 539916.5 | 2850 | 439840 | 46 | 9.3794e+06 | false | above_reference | 9.2410e+06 | NaN | converged; claimed convergence at cost 9.379389e+06, above the reference 1.383973e+05; predicted reduction / cost 9.85e-01 |
| 7 | SecondOrderOptimization | 200104.5 | 3144 | 142512 | 4 | 1.3840e+05 | true | ok | 6.2901e-11 | NaN | rel\_dcost |
| 10 | CaNNOLeS | 3.083105417e9 | 515494 | 34340320 | 109 | 1.7405e+05 | false | not_converged | 1.6622e-03 | NaN | max\_eval; cost test passes |
| 10 | Ipopt | 1.34552854e8 | 9753 | 731264 | 157 | 1.7405e+05 | true | ok | 2.1588e-03 | NaN | acceptable |
| 10 | JSOSolvers (tron) | 9.7053042e7 | 13002 | 630112 | 501 | 1.8364e+05 | false | not_converged | 9.5884e+03 | NaN | max\_iter |
| 10 | JSOSolvers (trunk) | 4.2932625e7 | 5248 | 256368 | 501 | 1.8317e+05 | false | not_converged | 9.1136e+03 | NaN | max\_iter |
| 10 | LeastSquaresOptim (Dogleg) | 321104.0 | 617 | 1341856 | 54 | 1.7405e+05 | true | ok | 1.3905e-05 | NaN | converged |
| 10 | LeastSquaresOptim (LM) | 1.581854e6 | 2682 | 7445968 | 140 | 1.7405e+05 | true | ok | 1.2404e-02 | NaN | converged |
| 10 | MadNLP | 1.95525e6 | 670 | 59904 | 14 | 1.7829e+05 | false | above_reference | 4.2331e+03 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 1.782863e+05, above the reference 1.740532e+05; predicted reduction / cost 2.37e-02 |
| 10 | NonlinearSolve (LM) | 6.370542e6 | 4670 | 1932176 | 500 | 1.7405e+05 | false | not_converged | 2.0236e-07 | NaN | MaxIters; cost test passes |
| 10 | NonlinearSolve (TrustRegion) | 1.4848375e7 | 11024 | 30546400 | 500 | 3.7936e+19 | false | not_converged | 3.7936e+19 | NaN | MaxIters |
| 10 | Optim (Newton) | 901458.0 | 1504 | 53072 | 112 | 1.7406e+05 | true | ok | 2.3077e+00 | NaN | converged |
| 10 | Optim (NewtonTrustRegion) | 706083.0 | 1831 | 485984 | 45 | 1.8488e+05 | false | above_reference | 1.0822e+04 | NaN | converged; claimed convergence at cost 1.848753e+05, above the reference 1.740532e+05; predicted reduction / cost 5.85e-02 |
| 10 | SecondOrderOptimization | 602104.5 | 8775 | 368576 | 8 | 1.7405e+05 | true | ok | 1.0499e-04 | NaN | rel\_dcost, step\_size, stalled |
| 14 | CaNNOLeS | 5.393069083e9 | 515148 | 40913376 | 122 | 1.9383e+05 | false | not_converged | 1.8401e-02 | NaN | max\_eval; cost test passes |
| 14 | Ipopt | 1.88161104e8 | 6909 | 699872 | 109 | 1.9383e+05 | true | ok | 7.5878e-03 | NaN | acceptable |
| 14 | JSOSolvers (tron) | 3.4281542e7 | 2928 | 154368 | 67 | 1.9552e+05 | false | not_converged | 1.6877e+03 | NaN | small\_step |
| 14 | JSOSolvers (trunk) | 1.68593166e8 | 13484 | 654064 | 501 | 1.9538e+05 | false | not_converged | 1.5508e+03 | NaN | max\_iter |
| 14 | LeastSquaresOptim (Dogleg) | 501479.0 | 482 | 1320992 | 24 | 1.9383e+05 | true | ok | 1.9190e-11 | NaN | converged |
| 14 | LeastSquaresOptim (LM) | 5.8466875e6 | 5342 | 15210240 | 280 | 1.9383e+05 | true | ok | 1.1272e-01 | NaN | converged |
| 14 | MadNLP | 1.555584e6 | 598 | 65936 | 5 | 1.9477e+05 | false | above_reference | 9.4351e+02 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 1.947727e+05, above the reference 1.938291e+05; predicted reduction / cost 4.84e-03 |
| 14 | NonlinearSolve (LM) | 1.1373959e7 | 4670 | 3000768 | 500 | 1.9383e+05 | false | not_converged | 2.7969e-07 | NaN | MaxIters; cost test passes |
| 14 | NonlinearSolve (TrustRegion) | 1.6314417e7 | 11024 | 34898864 | 497 | 6.5456e+18 | false | not_converged | 6.5456e+18 | NaN | MaxIters |
| 14 | Optim (Newton) | 774937.5 | 833 | 31968 | 55 | 1.9383e+05 | true | ok | 1.6415e-01 | NaN | converged |
| 14 | Optim (NewtonTrustRegion) | 1.209396e6 | 1909 | 767424 | 42 | 2.3555e+05 | false | above_reference | 4.1719e+04 | NaN | converged; claimed convergence at cost 2.355482e+05, above the reference 1.938291e+05; predicted reduction / cost 1.77e-01 |
| 14 | SecondOrderOptimization | 663083.0 | 9102 | 424416 | 6 | 1.9383e+05 | true | ok | 5.2844e-10 | NaN | rel\_dcost, step\_size |
| 19 | CaNNOLeS | 9.842247875e9 | 521683 | 47735568 | 111 | 1.8698e+03 | false | not_converged | 1.7902e-01 | NaN | max\_eval; cost test passes |
| 19 | Ipopt | 1.544602125e9 | 28620 | 2690032 | 500 | 4.5184e+03 | false | not_converged | 2.6488e+03 | NaN | max\_iter |
| 19 | JSOSolvers (tron) | 9.36209125e8 | 46344 | 2240592 | 499 | 5.3390e+04 | false | not_converged | 5.1520e+04 | NaN | small\_step |
| 19 | JSOSolvers (trunk) | 7.82229708e8 | 38854 | 1873616 | 501 | 4.0719e+04 | false | not_converged | 3.8849e+04 | NaN | max\_iter |
| 19 | LeastSquaresOptim (Dogleg) | 1.2106875e6 | 754 | 1616752 | 77 | 1.8696e+03 | true | ok | 1.6294e-10 | NaN | converged |
| 19 | LeastSquaresOptim (LM) | 1.869825e7 | 9522 | 28257840 | 500 | 4.3851e+03 | false | not_converged | 2.5155e+03 | NaN | not converged |
| 19 | MadNLP | 2.3458745e6 | 598 | 78576 | 5 | 1.6780e+04 | false | above_reference | 1.4910e+04 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 1.677966e+04, above the reference 1.869606e+03; predicted reduction / cost 8.89e-01 |
| 19 | NonlinearSolve (LM) | 1.9073375e7 | 5653 | 4930000 | 500 | 1.8696e+03 | false | not_converged | 2.0040e-06 | NaN | MaxIters; cost test passes |
| 19 | NonlinearSolve (TrustRegion) | 1.12373535e7 | 3882 | 3493392 | 80 | 1.8696e+03 | true | ok | 3.2197e-09 | NaN | StalledSuccess |
| 19 | Optim (Newton) | 1.1307625e7 | 7395 | 247248 | 500 | 2.3970e+03 | false | not_converged | 5.2738e+02 | NaN | not converged |
| 19 | Optim (NewtonTrustRegion) | 2.4502292e7 | 29163 | 16864448 | 500 | 8.7277e+04 | false | not_converged | 8.5408e+04 | NaN | not converged |
| 19 | SecondOrderOptimization | 1.2604585e6 | 16218 | 744464 | 8 | 1.8696e+03 | true | ok | 8.6830e-11 | NaN | step\_size |
| 25 | CaNNOLeS | 1.7362986875e10 | 520509 | 57805424 | 165 | 7.8599e-02 | false | not_converged | 3.2437e-07 | NaN | max\_eval; cost test passes |
| 25 | Ipopt | 3.91889725e9 | 28411 | 3195552 | 500 | 7.8796e-02 | false | not_converged | 1.9764e-04 | NaN | max\_iter; cost test passes |
| 25 | JSOSolvers (tron) | 8.50143458e8 | 24656 | 1198256 | 501 | 2.3808e+00 | false | not_converged | 2.3022e+00 | NaN | max\_iter; cost test passes |
| 25 | JSOSolvers (trunk) | 9.64934708e8 | 29012 | 1404032 | 501 | 2.3800e+00 | false | not_converged | 2.3015e+00 | NaN | max\_iter; cost test passes |
| 25 | LeastSquaresOptim (Dogleg) | 1.489604e6 | 554 | 1214192 | 57 | 7.8598e-02 | true | ok | 4.5297e-17 | NaN | converged |
| 25 | LeastSquaresOptim (LM) | 4.0548125e7 | 9522 | 28895728 | 500 | 7.8969e-02 | false | not_converged | 3.7082e-04 | NaN | not converged; cost test passes |
| 25 | MadNLP | 9.834104e6 | 654 | 100960 | 11 | 1.2963e-01 | true | ok | 5.1035e-02 | NaN | SOLVE\_SUCCEEDED |
| 25 | NonlinearSolve (LM) | 1.3670125e7 | 2430 | 3265312 | 207 | 7.8598e-02 | true | ok | 3.4897e-13 | NaN | StalledSuccess |
| 25 | NonlinearSolve (TrustRegion) | 1.38291875e7 | 2746 | 3854688 | 57 | 7.8598e-02 | true | ok | 2.9487e-16 | NaN | StalledSuccess |
| 25 | Optim (Newton) | 1.7891542e7 | 7820 | 270608 | 500 | 1.8396e+00 | false | not_converged | 1.7610e+00 | NaN | not converged; cost test passes |
| 25 | Optim (NewtonTrustRegion) | 2.17913335e7 | 15686 | 14080400 | 298 | 2.8221e+00 | true | ok | 2.7435e+00 | NaN | converged |
| 25 | SecondOrderOptimization | 848041.5 | 10633 | 676496 | 4 | 7.8598e-02 | true | ok | 1.0790e-16 | NaN | rel\_dcost |
| 35 | CaNNOLeS | 3.000090825e10 | 478420 | 69045712 | 171 | 1.5474e-03 | false | timeout | 8.4881e-09 | NaN | max\_time; cost test passes |
| 35 | Ipopt | 9.570203792e9 | 29026 | 4346192 | 500 | 1.5521e-03 | false | not_converged | 4.6405e-06 | NaN | max\_iter; cost test passes |
| 35 | JSOSolvers (tron) | 1.084544083e9 | 16646 | 821600 | 501 | 2.3080e-03 | false | not_converged | 7.6062e-04 | NaN | max\_iter; cost test passes |
| 35 | JSOSolvers (trunk) | 5.42618292e8 | 7983 | 400992 | 501 | 2.3077e-03 | false | not_converged | 7.6030e-04 | NaN | max\_iter; cost test passes |
| 35 | LeastSquaresOptim (Dogleg) | 2.8211665e6 | 390 | 1252496 | 19 | 1.5474e-03 | true | ok | 4.2776e-18 | NaN | converged |
| 35 | LeastSquaresOptim (LM) | 8.7718084e7 | 9525 | 30651520 | 500 | 1.5480e-03 | false | not_converged | 6.2106e-07 | NaN | not converged; cost test passes |
| 35 | MadNLP | 6.5118125e6 | 606 | 141696 | 3 | 2.0900e-03 | true | ok | 5.4263e-04 | NaN | SOLVE\_SUCCEEDED |
| 35 | NonlinearSolve (LM) | 2.63277295e7 | 2851 | 5788064 | 207 | 1.5474e-03 | true | ok | 1.5169e-14 | NaN | StalledSuccess |
| 35 | NonlinearSolve (TrustRegion) | 2.3596792e7 | 2765 | 6027072 | 53 | 1.5474e-03 | true | ok | 7.8809e-18 | NaN | StalledSuccess |
| 35 | Optim (Newton) | 3.4643958e7 | 8948 | 650928 | 500 | 1.5491e-03 | false | not_converged | 1.7337e-06 | NaN | not converged; cost test passes |
| 35 | Optim (NewtonTrustRegion) | 3.123646e6 | 733 | 1110240 | 21 | 2.1083e-03 | true | ok | 5.6088e-04 | NaN | converged |
| 35 | SecondOrderOptimization | 3.569396e6 | 36818 | 1826848 | 10 | 1.5474e-03 | true | ok | 5.8420e-17 | NaN | rel\_dcost, step\_size |
| 47 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 35 |
| 47 | Ipopt | 2.14401291e8 | 504 | 1040912 | 4 | 6.6066e-08 | true | ok | 2.4341e-08 | NaN | first\_order |
| 47 | JSOSolvers (tron) | 2.27616475e9 | 20684 | 1025632 | 272 | 7.2686e-07 | false | not_converged | 6.8514e-07 | NaN | small\_step; cost test passes |
| 47 | JSOSolvers (trunk) | 4.603997208e9 | 42742 | 2073552 | 501 | 7.2792e-07 | false | not_converged | 6.8620e-07 | NaN | max\_iter; cost test passes |
| 47 | LeastSquaresOptim (Dogleg) | 5.0763745e6 | 352 | 1273936 | 17 | 4.1725e-08 | true | ok | 1.8453e-21 | NaN | converged |
| 47 | LeastSquaresOptim (LM) | 1.58284625e8 | 9525 | 32959296 | 500 | 4.3828e-08 | false | not_converged | 2.1029e-09 | NaN | not converged; cost test passes |
| 47 | MadNLP | 1.47118125e7 | 606 | 221264 | 3 | 1.1582e-02 | true | ok | 1.1582e-02 | NaN | SOLVE\_SUCCEEDED |
| 47 | NonlinearSolve (LM) | 4.9025792e7 | 2825 | 8076288 | 205 | 4.1725e-08 | true | ok | 4.1348e-18 | NaN | StalledSuccess |
| 47 | NonlinearSolve (TrustRegion) | 4.4734833e7 | 2758 | 8408528 | 52 | 4.1725e-08 | true | ok | 8.1830e-22 | NaN | StalledSuccess |
| 47 | Optim (Newton) | 6.1436625e7 | 8435 | 326480 | 500 | 4.5127e-08 | false | not_converged | 3.4022e-09 | NaN | not converged; cost test passes |
| 47 | Optim (NewtonTrustRegion) | 7.8835417e7 | 15423 | 47596176 | 257 | 1.0173e-04 | true | ok | 1.0169e-04 | NaN | converged |
| 47 | SecondOrderOptimization | 2.8080005e6 | 24707 | 1746176 | 5 | 4.1725e-08 | true | ok | 4.2315e-22 | NaN | rel\_dcost, abs\_dcost |
| 64 | CaNNOLeS | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 35 |
| 64 | Ipopt | 3.175957085e8 | 449 | 1970880 | 3 | 4.8388e-13 | true | ok | 4.7939e-13 | NaN | first\_order |
| 64 | JSOSolvers (tron) | 1.050145834e9 | 4752 | 270672 | 51 | 1.1621e-09 | false | not_converged | 1.1621e-09 | NaN | small\_step; cost test passes |
| 64 | JSOSolvers (trunk) | 6.93338916e8 | 4215 | 237968 | 317 | 1.1621e-09 | false | not_converged | 1.1621e-09 | NaN | not\_desc; cost test passes |
| 64 | LeastSquaresOptim (Dogleg) | 1.13174375e7 | 333 | 1433968 | 16 | 4.4865e-15 | true | ok | 2.9417e-22 | NaN | converged |
| 64 | LeastSquaresOptim (LM) | 3.87261792e8 | 9525 | 36446240 | 500 | 4.2842e-12 | false | not_converged | 4.2797e-12 | NaN | not converged; cost test passes |
| 64 | MadNLP | 3.8771666e7 | 606 | 388416 | 3 | 8.1048e-03 | true | ok | 8.1048e-03 | NaN | SOLVE\_SUCCEEDED |
| 64 | NonlinearSolve (LM) | 9.56484165e7 | 2799 | 11566112 | 203 | 4.4897e-15 | true | ok | 3.0262e-18 | NaN | StalledSuccess |
| 64 | NonlinearSolve (TrustRegion) | 5.229275e7 | 1620 | 7466096 | 50 | 4.4861e-15 | true | ok | 5.7915e-20 | NaN | StalledSuccess |
| 64 | Optim (Newton) | 1.295255e8 | 8815 | 369936 | 500 | 6.9050e-05 | false | not_converged | 6.9050e-05 | NaN | not converged; cost test passes |
| 64 | Optim (NewtonTrustRegion) | 1.2295875e7 | 881 | 3789408 | 24 | 1.3371e-07 | true | ok | 1.3371e-07 | NaN | converged |
| 64 | SecondOrderOptimization | 5.7761455e6 | 40209 | 2963248 | 5 | 4.4865e-15 | true | ok | 2.3698e-22 | NaN | abs\_dcost |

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
