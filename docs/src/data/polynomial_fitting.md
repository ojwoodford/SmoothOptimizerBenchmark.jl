# Benchmark Results: Ill-Conditioned Polynomial Fitting

- **Category**: medium_dense
- **Scaling Metric**: Coefficients n
- **Optimizer Target Model**: Standalone
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-29T09:55:18
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=8, Julia threads=8, BLAS threads=8
- **Git Commit**: db0b839
- **Dependency Commits**: BlockLinearSystems f7c3531, DampedLinearSolve 8dee976, NLLSModel 168e89b, OptimizationVariableInterface cd7c159, SecondOrderOptimization 259dd69

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 4 | JuMP | 788.4615384615385 | 3 | 48 | 1042.0 | 5 | 128 |
| 4 | NLLSModel | 232.2875 | 1 | 16 | 756.1851851851852 | 1 | 32 |
| 4 | Standalone | 161.84297520661158 | 1 | 16 | 577.2058823529412 | 1 | 32 |
| 5 | JuMP | 796.4615384615385 | 3 | 48 | 1006.25 | 5 | 128 |
| 5 | NLLSModel | 286.82608695652175 | 1 | 16 | 1031.25 | 1 | 32 |
| 5 | Standalone | 210.32380952380953 | 1 | 16 | 765.625 | 1 | 32 |
| 7 | JuMP | 812.5 | 3 | 48 | 1133.35 | 5 | 128 |
| 7 | NLLSModel | 411.4583333333333 | 1 | 16 | 1784.75 | 1 | 32 |
| 7 | Standalone | 283.55555555555554 | 1 | 16 | 1375.0 | 1 | 32 |
| 10 | JuMP | 891.6666666666666 | 3 | 48 | 1164.3333333333333 | 5 | 128 |
| 10 | NLLSModel | 510.425 | 1 | 16 | 1981.0 | 1 | 32 |
| 10 | Standalone | 359.01666666666665 | 1 | 16 | 1981.0 | 1 | 32 |
| 14 | JuMP | 996.047619047619 | 3 | 48 | 1469.4666666666667 | 5 | 128 |
| 14 | NLLSModel | 862.304347826087 | 1 | 16 | 2604.125 | 1 | 32 |
| 14 | Standalone | 574.7647058823529 | 1 | 16 | 3854.1666666666665 | 1 | 32 |
| 19 | JuMP | 1215.7058823529412 | 3 | 48 | 1886.3636363636363 | 5 | 128 |
| 19 | NLLSModel | 1422.2666666666667 | 1 | 16 | 4777.666666666667 | 1 | 32 |
| 19 | Standalone | 906.7619047619048 | 1 | 16 | 7833.333333333333 | 1 | 32 |
| 25 | JuMP | 1541.7142857142858 | 3 | 48 | 2645.875 | 5 | 128 |
| 25 | NLLSModel | 2187.5 | 1 | 16 | 8097.333333333333 | 1 | 32 |
| 25 | Standalone | 1449.4285714285713 | 1 | 16 | 12875.0 | 1 | 32 |
| 35 | JuMP | 2314.777777777778 | 3 | 48 | 4425.0 | 5 | 128 |
| 35 | NLLSModel | 2402.777777777778 | 1 | 16 | 17667.0 | 1 | 32 |
| 35 | Standalone | 3548.5 | 1 | 16 | 27458.0 | 1 | 32 |
| 47 | JuMP | 3583.3333333333335 | 3 | 48 | 7347.333333333333 | 5 | 128 |
| 47 | NLLSModel | 3173.5 | 1 | 16 | 36333.0 | 1 | 32 |
| 47 | Standalone | 6583.25 | 1 | 16 | 55583.0 | 1 | 32 |
| 64 | JuMP | 5958.5 | 3 | 48 | 13000.0 | 5 | 128 |
| 64 | NLLSModel | 4525.0 | 1 | 16 | 74333.0 | 1 | 32 |
| 64 | Standalone | 13791.0 | 1 | 16 | 206334.0 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 4 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000132042 |
| 5 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000157959 |
| 7 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.023553709 |
| 10 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.02737475 |
| 14 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.014588583 |
| 19 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000224458 |
| 25 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000134583 |
| 35 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.00018125 |
| 47 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.00027425 |
| 64 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.000434417 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 4 | CaNNOLeS | 8.8983584e7 | 411970 | 19588352 | 372 | 6.0311e+06 | false | not_converged | 2.0879e-12 | NaN | max\_eval; cost test passes |
| 4 | Ipopt | 2.280333e6 | 1738 | 134800 | 12 | 6.0311e+06 | true | ok | 3.5711e-12 | NaN | acceptable |
| 4 | JSOSolvers (tron) | 3.450667e6 | 123 | 8352 | 501 | 2.9556e+08 | false | not_converged | 2.8953e+08 | NaN | max\_iter |
| 4 | JSOSolvers (trunk) | 2.024625e6 | 59 | 4464 | 501 | 2.9556e+08 | false | not_converged | 2.8953e+08 | NaN | max\_iter |
| 4 | LeastSquaresOptim (Dogleg) | 90687.5 | 619 | 1290096 | 61 | 6.0311e+06 | true | ok | 1.3672e-11 | NaN | converged |
| 4 | LeastSquaresOptim (LM) | 12937.5 | 93 | 208272 | 4 | 2.9556e+08 | false | above_reference | 2.8953e+08 | NaN | converged; claimed convergence at cost 2.955578e+08, above the reference 6.031146e+06; predicted reduction / cost 9.80e-01 |
| 4 | MadNLP | 1.44980583e8 | 171826 | 2806624 | 500 | 6.0321e+06 | false | not_converged | 9.8314e+02 | NaN | MAXIMUM\_ITERATIONS\_EXCEEDED |
| 4 | NonlinearSolve (LM) | 1.624e6 | 4666 | 637040 | 500 | 6.0311e+06 | false | not_converged | 1.5399e-07 | NaN | MaxIters; cost test passes |
| 4 | NonlinearSolve (TrustRegion) | 1.413125e6 | 10023 | 26362832 | 501 | 1.2801e+18 | false | not_converged | 1.2801e+18 | NaN | MaxIters |
| 4 | Optim (Newton) | 10500.0 | 77 | 3824 | 3 | 2.9556e+08 | false | above_reference | 2.8952e+08 | NaN | converged; claimed convergence at cost 2.955556e+08, above the reference 6.031146e+06; predicted reduction / cost 9.80e-01 |
| 4 | Optim (NewtonTrustRegion) | 2.099292e6 | 13932 | 1421968 | 500 | 2.9553e+08 | false | not_converged | 2.8950e+08 | NaN | not converged |
| 4 | SecondOrderOptimization | 84646.0 | 986 | 48480 | 2 | 6.0311e+06 | true | ok | 9.4598e-12 | NaN | rel\_dcost |
| 5 | CaNNOLeS | 1.50470166e8 | 409196 | 19528624 | 126 | 7.2531e+06 | false | not_converged | 2.9870e-01 | NaN | max\_eval; cost test passes |
| 5 | Ipopt | 7.23945e7 | 23749 | 1367808 | 500 | 7.2531e+06 | false | not_converged | 1.7124e+00 | NaN | max\_iter; cost test passes |
| 5 | JSOSolvers (tron) | 4.843167e6 | 123 | 8912 | 501 | 3.5866e+08 | false | not_converged | 3.5140e+08 | NaN | max\_iter |
| 5 | JSOSolvers (trunk) | 2.078375e6 | 326 | 23808 | 338 | 7.2569e+06 | false | not_converged | 3.8453e+03 | NaN | not\_desc |
| 5 | LeastSquaresOptim (Dogleg) | 98312.5 | 589 | 1349376 | 50 | 7.2531e+06 | true | ok | 3.3479e-07 | NaN | converged |
| 5 | LeastSquaresOptim (LM) | 83021.0 | 453 | 1243264 | 24 | 7.2569e+06 | false | above_reference | 3.8457e+03 | NaN | converged; claimed convergence at cost 7.256897e+06, above the reference 7.253051e+06; predicted reduction / cost 5.30e-04 |
| 5 | MadNLP | 854687.5 | 705 | 54064 | 18 | 7.2569e+06 | false | above_reference | 3.8384e+03 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 7.256889e+06, above the reference 7.253051e+06; predicted reduction / cost 5.29e-04 |
| 5 | NonlinearSolve (LM) | 2.095125e6 | 4666 | 768528 | 500 | 7.2531e+06 | false | not_converged | 1.3437e-06 | NaN | MaxIters; cost test passes |
| 5 | NonlinearSolve (TrustRegion) | 1.2820042e7 | 10023 | 26843520 | 501 | 3.4970e+18 | false | not_converged | 3.4970e+18 | NaN | MaxIters |
| 5 | Optim (Newton) | 11625.0 | 77 | 3952 | 3 | 7.2569e+06 | false | above_reference | 3.8456e+03 | NaN | converged; claimed convergence at cost 7.256897e+06, above the reference 7.253051e+06; predicted reduction / cost 5.30e-04 |
| 5 | Optim (NewtonTrustRegion) | 3.751958e6 | 29154 | 2948304 | 500 | 3.5411e+08 | false | not_converged | 3.4685e+08 | NaN | not converged |
| 5 | SecondOrderOptimization | 151750.0 | 1728 | 79728 | 3 | 7.2531e+06 | true | ok | 3.1970e-07 | NaN | abs\_dcost |
| 7 | CaNNOLeS | 3.41548667e8 | 412909 | 22875952 | 157 | 1.6095e+05 | false | not_converged | 1.4832e-02 | NaN | max\_eval; cost test passes |
| 7 | Ipopt | 1.71951083e8 | 23797 | 1507040 | 500 | 1.6095e+05 | false | not_converged | 2.7126e+00 | NaN | max\_iter; cost test passes |
| 7 | JSOSolvers (tron) | 1.1275292e7 | 123 | 10096 | 501 | 9.5849e+06 | false | not_converged | 9.4240e+06 | NaN | max\_iter |
| 7 | JSOSolvers (trunk) | 4.742e6 | 59 | 5888 | 501 | 9.5870e+06 | false | not_converged | 9.4260e+06 | NaN | max\_iter |
| 7 | LeastSquaresOptim (Dogleg) | 143083.5 | 613 | 1321888 | 53 | 1.6095e+05 | true | ok | 2.3840e-10 | NaN | converged |
| 7 | LeastSquaresOptim (LM) | 2.500458e6 | 9522 | 26246112 | 500 | 1.6110e+05 | false | not_converged | 1.5752e+02 | NaN | not converged |
| 7 | MadNLP | 4.5303291e7 | 13693 | 272672 | 287 | 4.9663e+56 | false | not_converged | 4.9663e+56 | NaN | DIVERGING\_ITERATES |
| 7 | NonlinearSolve (LM) | 3.247916e6 | 4670 | 1160592 | 500 | 1.6095e+05 | false | not_converged | 1.5047e-07 | NaN | MaxIters; cost test passes |
| 7 | NonlinearSolve (TrustRegion) | 8.675791e6 | 11024 | 28333968 | 501 | 8.5144e+18 | false | not_converged | 8.5144e+18 | NaN | MaxIters |
| 7 | Optim (Newton) | 1.811125e6 | 6538 | 211280 | 500 | 1.6174e+05 | false | not_converged | 7.9308e+02 | NaN | not converged |
| 7 | Optim (NewtonTrustRegion) | 4.789375e6 | 30378 | 4724880 | 500 | 9.5924e+06 | false | not_converged | 9.4315e+06 | NaN | not converged |
| 7 | SecondOrderOptimization | 216875.0 | 2439 | 116064 | 3 | 1.6095e+05 | true | ok | 3.1351e-10 | NaN | rel\_dcost, step\_size |
| 10 | CaNNOLeS | 6.07378e8 | 409107 | 29208208 | 149 | 1.7415e+05 | false | not_converged | 3.8856e-04 | NaN | max\_eval; cost test passes |
| 10 | Ipopt | 5.6830542e7 | 5748 | 506992 | 95 | 1.7415e+05 | true | ok | 3.5696e-04 | NaN | acceptable |
| 10 | JSOSolvers (tron) | 2.6751875e7 | 123 | 11920 | 501 | 1.7996e+05 | false | not_converged | 5.8150e+03 | NaN | max\_iter |
| 10 | JSOSolvers (trunk) | 7.653458e6 | 59 | 7296 | 501 | 1.7974e+05 | false | not_converged | 5.5876e+03 | NaN | max\_iter |
| 10 | LeastSquaresOptim (Dogleg) | 228979.5 | 614 | 1289264 | 57 | 1.7415e+05 | true | ok | 9.5329e-13 | NaN | converged |
| 10 | LeastSquaresOptim (LM) | 880854.5 | 1922 | 5321808 | 100 | 1.7415e+05 | true | ok | 1.4285e-02 | NaN | converged |
| 10 | MadNLP | 702417.0 | 681 | 60176 | 15 | 1.7960e+05 | false | above_reference | 5.4542e+03 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 1.796033e+05, above the reference 1.741491e+05; predicted reduction / cost 3.04e-02 |
| 10 | NonlinearSolve (LM) | 5.41475e6 | 4670 | 1932176 | 500 | 1.7415e+05 | false | not_converged | 1.6847e-09 | NaN | MaxIters; cost test passes |
| 10 | NonlinearSolve (TrustRegion) | 1.6684416e7 | 11024 | 30546400 | 501 | 1.7164e+19 | false | not_converged | 1.7164e+19 | NaN | MaxIters |
| 10 | Optim (Newton) | 665563.0 | 1897 | 66208 | 143 | 1.7415e+05 | true | ok | 2.1953e-02 | NaN | converged |
| 10 | Optim (NewtonTrustRegion) | 734791.5 | 3158 | 794624 | 44 | 1.7960e+05 | false | above_reference | 5.4492e+03 | NaN | converged; claimed convergence at cost 1.795983e+05, above the reference 1.741491e+05; predicted reduction / cost 3.03e-02 |
| 10 | SecondOrderOptimization | 101437.5 | 2313 | 133840 | 2 | 1.7415e+05 | true | ok | 2.4451e-12 | NaN | rel\_dcost, step\_size |
| 14 | CaNNOLeS | 1.145759083e9 | 408899 | 35718992 | 147 | 1.9267e+05 | false | not_converged | 4.3537e-03 | NaN | max\_eval; cost test passes |
| 14 | Ipopt | 5.48245625e7 | 4067 | 479632 | 62 | 1.9267e+05 | true | ok | 1.0504e-07 | NaN | acceptable |
| 14 | JSOSolvers (tron) | 1.0972958e7 | 295 | 27984 | 74 | 1.9404e+05 | false | not_converged | 1.3718e+03 | NaN | small\_step |
| 14 | JSOSolvers (trunk) | 1.25535e7 | 326 | 28528 | 325 | 1.9368e+05 | false | not_converged | 1.0079e+03 | NaN | not\_desc |
| 14 | LeastSquaresOptim (Dogleg) | 405604.5 | 482 | 1320992 | 24 | 1.9267e+05 | true | ok | 2.5091e-11 | NaN | converged |
| 14 | LeastSquaresOptim (LM) | 1.867e6 | 2074 | 5878208 | 108 | 1.9267e+05 | true | ok | 1.2330e-02 | NaN | converged |
| 14 | MadNLP | 727187.5 | 681 | 67648 | 15 | 1.9368e+05 | false | above_reference | 1.0088e+03 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 1.936806e+05, above the reference 1.926718e+05; predicted reduction / cost 5.21e-03 |
| 14 | NonlinearSolve (LM) | 1.0081833e7 | 4670 | 3000768 | 500 | 1.9267e+05 | false | not_converged | 3.1215e-05 | NaN | MaxIters; cost test passes |
| 14 | NonlinearSolve (TrustRegion) | 2.05035e7 | 11024 | 34898864 | 501 | 1.8354e+19 | false | not_converged | 1.8354e+19 | NaN | MaxIters |
| 14 | Optim (Newton) | 2.3176665e6 | 3860 | 133168 | 294 | 1.9267e+05 | true | ok | 2.1357e-01 | NaN | converged |
| 14 | Optim (NewtonTrustRegion) | 1.3586083e7 | 35534 | 14316288 | 500 | 1.9372e+05 | false | not_converged | 1.0475e+03 | NaN | not converged |
| 14 | SecondOrderOptimization | 85979.0 | 3082 | 206112 | 2 | 1.9267e+05 | true | ok | 3.1467e-12 | NaN | rel\_dcost, step\_size |
| 19 | CaNNOLeS | 2.797097916e9 | 112091 | 10654064 | 119 | 2.1948e+03 | false | not_converged | 1.1166e-01 | NaN | stalled; cost test passes |
| 19 | Ipopt | 5.7094775e8 | 23861 | 2312064 | 500 | 1.1821e+04 | false | not_converged | 9.6265e+03 | NaN | max\_iter |
| 19 | JSOSolvers (tron) | 4.8291125e7 | 295 | 30240 | 151 | 7.4546e+04 | false | not_converged | 7.2351e+04 | NaN | small\_step |
| 19 | JSOSolvers (trunk) | 2.188945e8 | 59 | 11456 | 501 | 3.3439e+04 | false | not_converged | 3.1244e+04 | NaN | max\_iter |
| 19 | LeastSquaresOptim (Dogleg) | 881062.5 | 743 | 1560560 | 78 | 2.1946e+03 | true | ok | 3.1712e-10 | NaN | converged |
| 19 | LeastSquaresOptim (LM) | 2.5502084e7 | 9522 | 28257840 | 500 | 4.7816e+03 | false | not_converged | 2.5870e+03 | NaN | not converged |
| 19 | MadNLP | 1.1654585e6 | 705 | 80768 | 18 | 1.8498e+04 | false | above_reference | 1.6304e+04 | NaN | SOLVE\_SUCCEEDED; claimed convergence at cost 1.849841e+04, above the reference 2.194639e+03; predicted reduction / cost 8.81e-01 |
| 19 | NonlinearSolve (LM) | 2.7800833e7 | 5653 | 4930000 | 500 | 2.1946e+03 | false | not_converged | 9.9742e-07 | NaN | MaxIters; cost test passes |
| 19 | NonlinearSolve (TrustRegion) | 9.5569995e6 | 3321 | 2991056 | 73 | 2.1946e+03 | true | ok | 5.4298e-10 | NaN | StalledSuccess |
| 19 | Optim (Newton) | 6.5975e6 | 6540 | 225360 | 500 | 1.3697e+04 | false | not_converged | 1.1502e+04 | NaN | not converged |
| 19 | Optim (NewtonTrustRegion) | 2.9003375e7 | 15548 | 8716944 | 500 | 1.7595e+04 | false | not_converged | 1.5400e+04 | NaN | not converged |
| 19 | SecondOrderOptimization | 195687.5 | 6209 | 376992 | 3 | 2.1946e+03 | true | ok | 7.2026e-11 | NaN | step\_size |
| 25 | CaNNOLeS | 4.802917334e9 | 411385 | 52400528 | 132 | 8.9186e-02 | false | not_converged | 5.9717e-07 | NaN | max\_eval; cost test passes |
| 25 | Ipopt | 1.02175025e9 | 23813 | 2705760 | 500 | 9.3375e-01 | false | not_converged | 8.4456e-01 | NaN | max\_iter; cost test passes |
| 25 | JSOSolvers (tron) | 3.1032525e8 | 123 | 20672 | 501 | 1.3862e+01 | false | not_converged | 1.3773e+01 | NaN | max\_iter; cost test passes |
| 25 | JSOSolvers (trunk) | 3.96227166e8 | 59 | 14288 | 501 | 1.3840e+01 | false | not_converged | 1.3750e+01 | NaN | max\_iter; cost test passes |
| 25 | LeastSquaresOptim (Dogleg) | 1.4883545e6 | 700 | 1561296 | 71 | 8.9186e-02 | true | ok | 2.4871e-14 | NaN | converged |
| 25 | LeastSquaresOptim (LM) | 3.7243458e7 | 9522 | 28895728 | 500 | 3.1051e-01 | false | not_converged | 2.2132e-01 | NaN | not converged; cost test passes |
| 25 | MadNLP | 724562.5 | 657 | 101072 | 11 | 1.4882e+01 | true | ok | 1.4793e+01 | NaN | SOLVE\_SUCCEEDED |
| 25 | NonlinearSolve (LM) | 2.7139417e7 | 5048 | 6818176 | 445 | 8.9186e-02 | true | ok | 1.1516e-10 | NaN | StalledSuccess |
| 25 | NonlinearSolve (TrustRegion) | 1.18815e7 | 2345 | 3306928 | 55 | 8.9186e-02 | true | ok | 4.8875e-15 | NaN | StalledSuccess |
| 25 | Optim (Newton) | 1.0180375e7 | 6540 | 237840 | 500 | 9.7398e-02 | false | not_converged | 8.2124e-03 | NaN | not converged; cost test passes |
| 25 | Optim (NewtonTrustRegion) | 4.4795542e7 | 32116 | 29505568 | 500 | 9.3398e+01 | false | not_converged | 9.3309e+01 | NaN | not converged |
| 25 | SecondOrderOptimization | 362125.0 | 10689 | 677824 | 4 | 8.9186e-02 | true | ok | 7.2435e-14 | NaN | step\_size |
| 35 | CaNNOLeS | 5.174104e6 | 210 | 1490832 | 4 | 3.4630e-10 | true | ok | 3.4368e-10 | NaN | first\_order |
| 35 | Ipopt | 1.67912705e7 | 450 | 119120 | 4 | 3.6441e-10 | true | ok | 3.6179e-10 | NaN | first\_order |
| 35 | JSOSolvers (tron) | 9.5333625e8 | 130 | 28832 | 501 | 1.4159e-06 | false | not_converged | 1.4159e-06 | NaN | max\_iter; cost test passes |
| 35 | JSOSolvers (trunk) | 1.350949667e9 | 65 | 20928 | 501 | 1.4342e-06 | false | not_converged | 1.4342e-06 | NaN | max\_iter; cost test passes |
| 35 | LeastSquaresOptim (Dogleg) | 2.207e6 | 376 | 889168 | 38 | 2.6241e-12 | true | ok | 2.2050e-23 | NaN | converged |
| 35 | LeastSquaresOptim (LM) | 8.9161375e7 | 9525 | 30651520 | 500 | 9.1757e-12 | false | not_converged | 6.5517e-12 | NaN | not converged; cost test passes |
| 35 | MadNLP | 818541.5 | 625 | 142128 | 5 | 5.3164e-03 | true | ok | 5.3164e-03 | NaN | SOLVE\_SUCCEEDED |
| 35 | NonlinearSolve (LM) | 2.47180415e7 | 2851 | 5788064 | 207 | 2.6241e-12 | true | ok | 1.7883e-19 | NaN | StalledSuccess |
| 35 | NonlinearSolve (TrustRegion) | 1.6688459e7 | 2027 | 4369344 | 37 | 2.6241e-12 | true | ok | 8.4483e-24 | NaN | StalledSuccess |
| 35 | Optim (Newton) | 2.2573375e7 | 8790 | 712720 | 500 | 2.3971e-08 | false | not_converged | 2.3969e-08 | NaN | not converged; cost test passes |
| 35 | Optim (NewtonTrustRegion) | 8.6757125e7 | 35248 | 58023552 | 500 | 2.3326e-03 | false | not_converged | 2.3326e-03 | NaN | not converged; cost test passes |
| 35 | SecondOrderOptimization | 3.79705e7 | 7468 | 746416 | 2 | 2.6241e-12 | true | ok | 3.2374e-23 | NaN | abs\_dcost, step\_size |
| 47 | CaNNOLeS | 1.0324229e7 | 210 | 2625680 | 4 | 2.1405e-09 | true | ok | 2.1405e-09 | NaN | first\_order |
| 47 | Ipopt | 3.6462042e7 | 450 | 151824 | 4 | 4.3768e-11 | true | ok | 4.3768e-11 | NaN | first\_order |
| 47 | JSOSolvers (tron) | 1.812831833e9 | 130 | 34160 | 501 | 2.3696e-07 | false | not_converged | 2.3696e-07 | NaN | max\_iter; cost test passes |
| 47 | JSOSolvers (trunk) | 1.484904833e9 | 65 | 25056 | 501 | 2.3689e-07 | false | not_converged | 2.3689e-07 | NaN | max\_iter; cost test passes |
| 47 | LeastSquaresOptim (Dogleg) | 4.4995415e6 | 276 | 1011664 | 13 | 3.7289e-22 | true | ok | 4.1022e-23 | NaN | converged |
| 47 | LeastSquaresOptim (LM) | 1.94196792e8 | 9525 | 32959296 | 500 | 2.3000e-12 | false | not_converged | 2.3000e-12 | NaN | not converged; cost test passes |
| 47 | MadNLP | 786020.5 | 609 | 221376 | 3 | 1.2168e-02 | true | ok | 1.2168e-02 | NaN | SOLVE\_SUCCEEDED |
| 47 | NonlinearSolve (LM) | 4.5161979e7 | 2773 | 7928768 | 201 | 5.0704e-19 | true | ok | 4.9720e-19 | NaN | StalledSuccess |
| 47 | NonlinearSolve (TrustRegion) | 2.2701416e7 | 1437 | 4485760 | 34 | 2.4019e-22 | true | ok | 1.9697e-23 | NaN | StalledSuccess |
| 47 | Optim (Newton) | 4.2235792e7 | 9030 | 341712 | 500 | 7.5873e-09 | false | not_converged | 7.5873e-09 | NaN | not converged; cost test passes |
| 47 | Optim (NewtonTrustRegion) | 1.46689125e8 | 35394 | 110258832 | 500 | 1.3719e-04 | false | not_converged | 1.3719e-04 | NaN | not converged; cost test passes |
| 47 | SecondOrderOptimization | 4.5692834e7 | 14862 | 1384032 | 2 | 2.9684e-22 | true | ok | 4.4643e-23 | NaN | abs\_dcost |
| 64 | CaNNOLeS | 1.88444791e8 | 215 | 4771680 | 36 | 3.7621e-09 | true | ok | 3.7621e-09 | NaN | first\_order |
| 64 | Ipopt | 6.44521665e7 | 401 | 182032 | 3 | 1.1917e-12 | true | ok | 1.1917e-12 | NaN | first\_order |
| 64 | JSOSolvers (tron) | 3.20987e8 | 302 | 57072 | 56 | 1.1801e-09 | false | not_converged | 1.1801e-09 | NaN | small\_step; cost test passes |
| 64 | JSOSolvers (trunk) | 2.81971708e8 | 334 | 51680 | 314 | 1.1802e-09 | false | not_converged | 1.1802e-09 | NaN | not\_desc; cost test passes |
| 64 | LeastSquaresOptim (Dogleg) | 1.07977085e7 | 276 | 1217152 | 13 | 4.3565e-22 | true | ok | 7.0668e-23 | NaN | converged |
| 64 | LeastSquaresOptim (LM) | 4.5969425e8 | 9525 | 36446240 | 500 | 4.5032e-12 | false | not_converged | 4.5032e-12 | NaN | not converged; cost test passes |
| 64 | MadNLP | 1.005083e6 | 609 | 388528 | 3 | 8.3922e-03 | true | ok | 8.3922e-03 | NaN | SOLVE\_SUCCEEDED |
| 64 | NonlinearSolve (LM) | 9.5167104e7 | 2812 | 11618640 | 204 | 3.1400e-19 | true | ok | 3.1200e-19 | NaN | StalledSuccess |
| 64 | NonlinearSolve (TrustRegion) | 4.6983437e7 | 1442 | 6736432 | 40 | 3.4681e-22 | true | ok | 3.4721e-23 | NaN | StalledSuccess |
| 64 | Optim (Newton) | 1.31214125e8 | 9035 | 375568 | 500 | 5.0628e-10 | false | not_converged | 5.0628e-10 | NaN | not converged; cost test passes |
| 64 | Optim (NewtonTrustRegion) | 3.08741e8 | 32209 | 160652896 | 500 | 1.8965e-06 | false | not_converged | 1.8965e-06 | NaN | not converged; cost test passes |
| 64 | SecondOrderOptimization | 5.32583335e7 | 20169 | 2224720 | 2 | 4.2670e-22 | true | ok | 7.8299e-23 | NaN | abs\_dcost |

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
