# Benchmark Results: Dense Conditioning Sweep

- **Category**: medium_dense
- **Scaling Metric**: Condition Number κ
- **Optimizer Target Model**: Standalone
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T16:45:19
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=8, Julia threads=8, BLAS threads=8
- **Git Commit**: 31c7131
- **Dependency Commits**: BlockLinearSystems f7c3531, DampedLinearSolve 8dee976, NLLSModel a69374d, OptimizationVariableInterface cd7c159, SecondOrderOptimization 259dd69

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 1.0 | JuMP | 970750.0 | 2 | 32 | 1.695475e7 | 5 | 128 |
| 1.0 | NLLSModel | 28209.0 | 1 | 16 | 987167.0 | 1 | 32 |
| 1.0 | Standalone | 76542.0 | 1 | 16 | 307708.0 | 1 | 32 |
| 10.0 | JuMP | 981750.0 | 2 | 32 | 1.69315e7 | 5 | 128 |
| 10.0 | NLLSModel | 28208.0 | 1 | 16 | 971708.0 | 1 | 32 |
| 10.0 | Standalone | 76542.0 | 1 | 16 | 307625.0 | 1 | 32 |
| 100.0 | JuMP | 970583.0 | 2 | 32 | 1.713975e7 | 5 | 128 |
| 100.0 | NLLSModel | 27750.0 | 1 | 16 | 968667.0 | 1 | 32 |
| 100.0 | Standalone | 76541.0 | 1 | 16 | 307875.0 | 1 | 32 |
| 1000.0 | JuMP | 987083.0 | 2 | 32 | 1.6962209e7 | 5 | 128 |
| 1000.0 | NLLSModel | 27708.0 | 1 | 16 | 970791.0 | 1 | 32 |
| 1000.0 | Standalone | 76709.0 | 1 | 16 | 307792.0 | 1 | 32 |
| 10000.0 | JuMP | 972791.0 | 2 | 32 | 1.7059375e7 | 5 | 128 |
| 10000.0 | NLLSModel | 28333.0 | 1 | 16 | 976750.0 | 1 | 32 |
| 10000.0 | Standalone | 76542.0 | 1 | 16 | 307959.0 | 1 | 32 |
| 100000.0 | JuMP | 980584.0 | 2 | 32 | 1.7512125e7 | 5 | 128 |
| 100000.0 | NLLSModel | 28209.0 | 1 | 16 | 973459.0 | 1 | 32 |
| 100000.0 | Standalone | 76500.0 | 1 | 16 | 308167.0 | 1 | 32 |
| 1.0e6 | JuMP | 984542.0 | 2 | 32 | 1.7131083e7 | 5 | 128 |
| 1.0e6 | NLLSModel | 28208.0 | 1 | 16 | 966750.0 | 1 | 32 |
| 1.0e6 | Standalone | 76500.0 | 1 | 16 | 308500.0 | 1 | 32 |
| 1.0e7 | JuMP | 979125.0 | 2 | 32 | 1.8070042e7 | 5 | 128 |
| 1.0e7 | NLLSModel | 29042.0 | 1 | 16 | 968750.0 | 1 | 32 |
| 1.0e7 | Standalone | 76667.0 | 1 | 16 | 308250.0 | 1 | 32 |
| 1.0e8 | JuMP | 975333.0 | 2 | 32 | 1.7334709e7 | 5 | 128 |
| 1.0e8 | NLLSModel | 28250.0 | 1 | 16 | 969250.0 | 1 | 32 |
| 1.0e8 | Standalone | 76541.0 | 1 | 16 | 308000.0 | 1 | 32 |
| 1.0e9 | JuMP | 973666.0 | 2 | 32 | 1.7116291e7 | 5 | 128 |
| 1.0e9 | NLLSModel | 28250.0 | 1 | 16 | 969667.0 | 1 | 32 |
| 1.0e9 | Standalone | 76542.0 | 1 | 16 | 307958.0 | 1 | 32 |
| 1.0e10 | JuMP | 994333.0 | 2 | 32 | 1.7263e7 | 5 | 128 |
| 1.0e10 | NLLSModel | 28250.0 | 1 | 16 | 970166.0 | 1 | 32 |
| 1.0e10 | Standalone | 76541.0 | 1 | 16 | 307709.0 | 1 | 32 |
| 1.0e11 | JuMP | 981917.0 | 2 | 32 | 1.7389917e7 | 5 | 128 |
| 1.0e11 | NLLSModel | 28209.0 | 1 | 16 | 974166.0 | 1 | 32 |
| 1.0e11 | Standalone | 76500.0 | 1 | 16 | 308500.0 | 1 | 32 |
| 1.0e12 | JuMP | 982417.0 | 2 | 32 | 1.7178583e7 | 5 | 128 |
| 1.0e12 | NLLSModel | 28209.0 | 1 | 16 | 967041.0 | 1 | 32 |
| 1.0e12 | Standalone | 76500.0 | 1 | 16 | 307708.0 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 1.0 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.002330417 |
| 10.0 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.002313667 |
| 100.0 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.002264833 |
| 1000.0 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.002258 |
| 10000.0 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.00226425 |
| 100000.0 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.002253333 |
| 1.0e6 | jacobian | none | dense | cholesky | newton | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_newton | 0.002270875 |
| 1.0e7 | jacobian | none | dense | qr | levenbergmarquardt | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_lm | 0.349239458 |
| 1.0e8 | jacobian | none | dense | qr | levenbergmarquardt | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_lm | 0.003062083 |
| 1.0e9 | jacobian | none | dense | qr | levenbergmarquardt | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_lm | 0.031343458 |
| 1.0e10 | jacobian | none | dense | qr | levenbergmarquardt | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_lm | 0.003356667 |
| 1.0e11 | jacobian | none | dense | qr | levenbergmarquardt | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_lm | 0.003250084 |
| 1.0e12 | jacobian | none | dense | qr | levenbergmarquardt | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_lm | 0.003339542 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 1.0 | CaNNOLeS | 1.8829063e7 | 241 | 8340464 | 3 | 6.2041e-23 | true | ok | NaN | 1.4886e-12 | first\_order |
| 1.0 | Ipopt | 4.7949125e7 | 449 | 1949984 | 3 | 6.2043e-23 | true | ok | NaN | 1.4886e-12 | first\_order |
| 1.0 | JSOSolvers (tron) | 1.3940025e8 | 349 | 57232 | 6 | 9.6022e-18 | true | ok | NaN | 5.7068e-10 | first\_order |
| 1.0 | JSOSolvers (trunk) | 3.2531354e7 | 112 | 35840 | 7 | 2.5497e-17 | true | ok | NaN | 9.3280e-10 | first\_order |
| 1.0 | LeastSquaresOptim (Dogleg) | 3.667208e6 | 104 | 121360 | 6 | 6.3993e-30 | true | ok | NaN | 2.7696e-16 | converged |
| 1.0 | LeastSquaresOptim (LM) | 3.759667e6 | 46 | 92608 | 6 | 1.5462e-25 | true | ok | NaN | 7.3722e-14 | converged |
| 1.0 | MadNLP | 5.1951666e7 | 465 | 831520 | 3 | 4.4602e-20 | true | ok | NaN | 3.9913e-11 | SOLVE\_SUCCEEDED |
| 1.0 | NonlinearSolve (LM) | 6.028292e6 | 250 | 2690704 | 9 | 1.4808e-26 | true | ok | NaN | 2.2764e-14 | Success |
| 1.0 | NonlinearSolve (TrustRegion) | 6.1465e6 | 283 | 4006256 | 11 | 5.5123e-27 | true | ok | NaN | 1.4036e-14 | Success |
| 1.0 | Optim (Newton) | 2.697166e6 | 79 | 174352 | 3 | 6.2048e-23 | true | ok | NaN | 1.4887e-12 | converged |
| 1.0 | Optim (NewtonTrustRegion) | 7.691583e6 | 270 | 2524832 | 5 | 8.9458e-23 | true | ok | NaN | 1.7869e-12 | converged |
| 1.0 | SecondOrderOptimization | 1.037e6 | 20992 | 1960192 | 3 | 6.2047e-23 | true | ok | NaN | 1.4887e-12 | grad\_tol |
| 10.0 | CaNNOLeS | 1.8608229e7 | 241 | 8340464 | 3 | 9.6746e-24 | true | ok | NaN | 1.4887e-12 | first\_order |
| 10.0 | Ipopt | 4.70635625e7 | 449 | 1949984 | 3 | 9.6747e-24 | true | ok | NaN | 1.4887e-12 | first\_order |
| 10.0 | JSOSolvers (tron) | 1.70444271e8 | 387 | 59056 | 11 | 1.9556e-16 | true | ok | NaN | 2.1761e-08 | first\_order |
| 10.0 | JSOSolvers (trunk) | 1.17042625e8 | 243 | 42128 | 9 | 2.2300e-15 | true | ok | NaN | 7.6311e-08 | first\_order |
| 10.0 | LeastSquaresOptim (Dogleg) | 3.128729e6 | 91 | 116736 | 5 | 1.3497e-30 | true | ok | NaN | 5.4004e-16 | converged |
| 10.0 | LeastSquaresOptim (LM) | 3.7617295e6 | 46 | 92608 | 6 | 3.6693e-19 | true | ok | NaN | 9.5532e-10 | converged |
| 10.0 | MadNLP | 5.2117792e7 | 465 | 831520 | 3 | 6.6971e-19 | true | ok | NaN | 9.6983e-10 | SOLVE\_SUCCEEDED |
| 10.0 | NonlinearSolve (LM) | 6.5880415e6 | 260 | 2856560 | 10 | 2.1348e-26 | true | ok | NaN | 9.0462e-14 | Success |
| 10.0 | NonlinearSolve (TrustRegion) | 6.724979e6 | 313 | 4503824 | 11 | 1.7955e-27 | true | ok | NaN | 2.0560e-14 | Success |
| 10.0 | Optim (Newton) | 2.7662495e6 | 79 | 174352 | 3 | 9.6736e-24 | true | ok | NaN | 1.4886e-12 | converged |
| 10.0 | Optim (NewtonTrustRegion) | 7.691396e6 | 342 | 3525536 | 5 | 3.1727e-22 | true | ok | NaN | 7.8174e-12 | converged |
| 10.0 | SecondOrderOptimization | 1.048792e6 | 20992 | 1960192 | 3 | 9.6739e-24 | true | ok | NaN | 1.4886e-12 | grad\_tol |
| 100.0 | CaNNOLeS | 1.8810541e7 | 241 | 8340464 | 3 | 2.3298e-24 | true | ok | NaN | 1.4888e-12 | first\_order |
| 100.0 | Ipopt | 4.77900415e7 | 449 | 1949984 | 3 | 2.3299e-24 | true | ok | NaN | 1.4885e-12 | first\_order |
| 100.0 | JSOSolvers (tron) | 4.62554042e8 | 846 | 81088 | 12 | 1.8452e-13 | true | ok | NaN | 6.8250e-06 | first\_order |
| 100.0 | JSOSolvers (trunk) | 3.61314375e8 | 629 | 60656 | 9 | 2.1927e-13 | true | ok | NaN | 7.3102e-06 | first\_order |
| 100.0 | LeastSquaresOptim (Dogleg) | 3.132479e6 | 91 | 116736 | 5 | 3.3663e-31 | true | ok | NaN | 1.8021e-15 | converged |
| 100.0 | LeastSquaresOptim (LM) | 5.6846875e6 | 58 | 93040 | 9 | 5.1609e-19 | true | ok | NaN | 1.1760e-08 | converged |
| 100.0 | MadNLP | 6.9543833e7 | 473 | 831680 | 4 | 2.0156e-28 | true | ok | NaN | 2.0582e-13 | SOLVE\_SUCCEEDED |
| 100.0 | NonlinearSolve (LM) | 9.704979e6 | 290 | 3354128 | 13 | 3.7534e-27 | true | ok | NaN | 2.5722e-13 | Success |
| 100.0 | NonlinearSolve (TrustRegion) | 6.9543545e6 | 323 | 4669680 | 11 | 1.4591e-27 | true | ok | NaN | 3.8938e-14 | Success |
| 100.0 | Optim (Newton) | 2.764771e6 | 79 | 174352 | 3 | 2.3301e-24 | true | ok | NaN | 1.4888e-12 | converged |
| 100.0 | Optim (NewtonTrustRegion) | 7.751979e6 | 366 | 3859104 | 5 | 2.8740e-18 | true | ok | NaN | 7.6069e-10 | converged |
| 100.0 | SecondOrderOptimization | 1.0498335e6 | 20992 | 1960192 | 3 | 2.3301e-24 | true | ok | NaN | 1.4889e-12 | grad\_tol |
| 1000.0 | CaNNOLeS | 1.8556667e7 | 241 | 8340464 | 3 | 6.7711e-25 | true | ok | NaN | 1.4900e-12 | first\_order |
| 1000.0 | Ipopt | 5.0609417e7 | 449 | 1949984 | 3 | 6.7716e-25 | true | ok | NaN | 1.4900e-12 | first\_order |
| 1000.0 | JSOSolvers (tron) | 1.264470959e9 | 2038 | 138304 | 13 | 1.8837e-12 | false | wrong_solution | NaN | 1.8993e-04 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.90e-04, above 1e-04 |
| 1000.0 | JSOSolvers (trunk) | 8.272104375e8 | 1348 | 95168 | 11 | 1.7283e-11 | false | wrong_solution | NaN | 5.6287e-04 | first\_order; claimed convergence and the cost test passes, but the solution error is 5.63e-04, above 1e-04 |
| 1000.0 | LeastSquaresOptim (Dogleg) | 3.143854e6 | 91 | 116736 | 5 | 1.1575e-31 | true | ok | NaN | 8.2384e-15 | converged |
| 1000.0 | LeastSquaresOptim (LM) | 6.8938335e6 | 66 | 93328 | 11 | 6.3326e-15 | true | ok | NaN | 1.2155e-05 | converged |
| 1000.0 | MadNLP | 6.9527416e7 | 473 | 831680 | 4 | 6.5948e-20 | true | ok | NaN | 1.8412e-08 | SOLVE\_SUCCEEDED |
| 1000.0 | NonlinearSolve (LM) | 1.3012917e7 | 330 | 4017552 | 17 | 4.3482e-28 | true | ok | NaN | 1.1896e-12 | Success |
| 1000.0 | NonlinearSolve (TrustRegion) | 7.3573335e6 | 343 | 5001392 | 11 | 1.0952e-27 | true | ok | NaN | 7.2170e-14 | Success |
| 1000.0 | Optim (Newton) | 2.746854e6 | 79 | 174352 | 3 | 6.7722e-25 | true | ok | NaN | 1.4891e-12 | converged |
| 1000.0 | Optim (NewtonTrustRegion) | 7.818604e6 | 378 | 4025888 | 5 | 2.8412e-16 | true | ok | NaN | 7.8399e-09 | converged |
| 1000.0 | SecondOrderOptimization | 1.056e6 | 20992 | 1960192 | 3 | 6.7708e-25 | true | ok | NaN | 1.4911e-12 | grad\_tol |
| 10000.0 | CaNNOLeS | 1.8687208e7 | 241 | 8340464 | 3 | 2.6071e-25 | true | ok | NaN | 1.4704e-12 | first\_order |
| 10000.0 | Ipopt | 5.1432854e7 | 449 | 1949984 | 3 | 2.6066e-25 | true | ok | NaN | 1.4713e-12 | first\_order |
| 10000.0 | JSOSolvers (tron) | 2.035747333e9 | 3354 | 201472 | 20 | 9.4396e-12 | false | wrong_solution | NaN | 2.8551e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 2.86e-03, above 1e-04 |
| 10000.0 | JSOSolvers (trunk) | 8.409530005e8 | 1406 | 97952 | 11 | 1.5092e-10 | false | wrong_solution | NaN | 6.2768e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 6.28e-03, above 1e-04 |
| 10000.0 | LeastSquaresOptim (Dogleg) | 3.1176455e6 | 91 | 116736 | 5 | 7.6888e-32 | true | ok | NaN | 4.7532e-14 | converged |
| 10000.0 | LeastSquaresOptim (LM) | 9.352771e6 | 82 | 93904 | 15 | 2.4871e-17 | true | ok | NaN | 7.8032e-06 | converged |
| 10000.0 | MadNLP | 6.9812208e7 | 473 | 831680 | 4 | 3.9184e-15 | true | ok | NaN | 1.2917e-05 | SOLVE\_SUCCEEDED |
| 10000.0 | NonlinearSolve (LM) | 1.58193125e7 | 360 | 4515120 | 20 | 1.7229e-26 | true | ok | NaN | 1.8746e-11 | Success |
| 10000.0 | NonlinearSolve (TrustRegion) | 7.2871455e6 | 335 | 4836464 | 10 | 8.8505e-29 | true | ok | NaN | 7.4740e-14 | Success |
| 10000.0 | Optim (Newton) | 2.772729e6 | 79 | 174352 | 3 | 2.6070e-25 | true | ok | NaN | 1.4897e-12 | converged |
| 10000.0 | Optim (NewtonTrustRegion) | 9.522375e6 | 484 | 5313488 | 6 | 1.2131e-26 | true | ok | NaN | 3.7817e-13 | converged |
| 10000.0 | SecondOrderOptimization | 1.901125e6 | 20992 | 1960192 | 3 | 2.6064e-25 | true | ok | NaN | 1.4682e-12 | grad\_tol |
| 100000.0 | CaNNOLeS | 1.8602542e7 | 241 | 8340464 | 3 | 1.4045e-25 | true | ok | NaN | 1.7398e-12 | first\_order |
| 100000.0 | Ipopt | 5.1566666e7 | 449 | 1949984 | 3 | 1.4050e-25 | true | ok | NaN | 1.5612e-12 | first\_order |
| 100000.0 | JSOSolvers (tron) | 1.906171334e9 | 3103 | 189424 | 23 | 1.3389e-11 | false | wrong_solution | NaN | 8.7674e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 8.77e-03, above 1e-04 |
| 100000.0 | JSOSolvers (trunk) | 8.66381896e8 | 1432 | 99200 | 13 | 2.8939e-10 | false | wrong_solution | NaN | 1.5010e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.50e-02, above 1e-04 |
| 100000.0 | LeastSquaresOptim (Dogleg) | 3.1182915e6 | 91 | 116736 | 5 | 4.3271e-32 | true | ok | NaN | 3.2062e-13 | converged |
| 100000.0 | LeastSquaresOptim (LM) | 1.18767295e7 | 98 | 94480 | 19 | 1.0210e-17 | true | ok | NaN | 4.7517e-05 | converged |
| 100000.0 | MadNLP | 6.934625e7 | 473 | 831680 | 4 | 5.9902e-13 | false | wrong_solution | NaN | 4.2809e-03 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 4.28e-03, above 1e-04 |
| 100000.0 | NonlinearSolve (LM) | 1.94916045e7 | 400 | 5178544 | 24 | 1.5420e-28 | true | ok | NaN | 3.8633e-11 | Success |
| 100000.0 | NonlinearSolve (TrustRegion) | 6.6584795e6 | 321 | 4507536 | 7 | 4.6383e-30 | true | ok | NaN | 3.3308e-13 | Success |
| 100000.0 | Optim (Newton) | 2.711583e6 | 79 | 174352 | 3 | 1.4050e-25 | true | ok | NaN | 1.6657e-12 | converged |
| 100000.0 | Optim (NewtonTrustRegion) | 9.330833e6 | 436 | 4646352 | 6 | 3.4609e-19 | true | ok | NaN | 6.2301e-10 | converged |
| 100000.0 | SecondOrderOptimization | 1.878917e6 | 20992 | 1960192 | 3 | 1.4046e-25 | true | ok | NaN | 1.8786e-12 | grad\_tol |
| 1.0e6 | CaNNOLeS | 1.856025e7 | 241 | 8340464 | 3 | 9.7590e-26 | true | ok | NaN | 4.3622e-11 | first\_order |
| 1.0e6 | Ipopt | 5.1785792e7 | 449 | 1949984 | 3 | 9.7526e-26 | true | ok | NaN | 2.1798e-12 | first\_order |
| 1.0e6 | JSOSolvers (tron) | 1.579742916e9 | 2555 | 163120 | 24 | 1.6041e-10 | false | wrong_solution | NaN | 2.2608e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 2.26e-02, above 1e-04 |
| 1.0e6 | JSOSolvers (trunk) | 7.87120833e8 | 1298 | 92768 | 14 | 4.7819e-10 | false | wrong_solution | NaN | 2.6445e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 2.64e-02, above 1e-04 |
| 1.0e6 | LeastSquaresOptim (Dogleg) | 3.0816665e6 | 91 | 116736 | 5 | 4.2096e-32 | true | ok | NaN | 2.1430e-12 | converged |
| 1.0e6 | LeastSquaresOptim (LM) | 1.5546187e7 | 122 | 95344 | 25 | 1.6496e-15 | false | wrong_solution | NaN | 2.4100e-03 | converged; claimed convergence and the cost test passes, but the solution error is 2.41e-03, above 1e-04 |
| 1.0e6 | MadNLP | 7.0093875e7 | 473 | 831680 | 4 | 2.9523e-13 | false | wrong_solution | NaN | 5.5977e-03 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 5.60e-03, above 1e-04 |
| 1.0e6 | NonlinearSolve (LM) | 2.22152295e7 | 430 | 5676112 | 27 | 7.2903e-28 | true | ok | NaN | 4.4699e-09 | Success |
| 1.0e6 | NonlinearSolve (TrustRegion) | 6.7978125e6 | 331 | 4673392 | 7 | 3.0829e-29 | true | ok | NaN | 3.4602e-12 | Success |
| 1.0e6 | Optim (Newton) | 2.7671455e6 | 79 | 174352 | 3 | 9.7583e-26 | true | ok | NaN | 4.4529e-11 | converged |
| 1.0e6 | Optim (NewtonTrustRegion) | 9.3320205e6 | 436 | 4646352 | 6 | 4.1904e-18 | true | ok | NaN | 2.9977e-09 | converged |
| 1.0e6 | SecondOrderOptimization | 3.0039785e6 | 20992 | 1960192 | 3 | 9.7444e-26 | true | ok | NaN | 5.3988e-11 | grad\_tol |
| 1.0e7 | CaNNOLeS | 1.8531167e7 | 241 | 8340464 | 3 | 9.5758e-26 | true | ok | NaN | 1.8315e-08 | first\_order |
| 1.0e7 | Ipopt | 5.1568709e7 | 449 | 1949984 | 3 | 7.7478e-26 | true | ok | NaN | 2.2521e-11 | first\_order |
| 1.0e7 | JSOSolvers (tron) | 1.373955792e9 | 2263 | 149104 | 25 | 9.0046e-11 | false | wrong_solution | NaN | 3.0778e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 3.08e-02, above 1e-04 |
| 1.0e7 | JSOSolvers (trunk) | 7.03500125e8 | 1161 | 86192 | 12 | 6.9231e-10 | false | wrong_solution | NaN | 3.9909e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 3.99e-02, above 1e-04 |
| 1.0e7 | LeastSquaresOptim (Dogleg) | 7.8551045e6 | 124 | 751664 | 5 | 3.3001e-32 | true | ok | NaN | 2.0798e-11 | converged |
| 1.0e7 | LeastSquaresOptim (LM) | 5.0173292e7 | 557 | 2711968 | 28 | 4.2095e-15 | false | wrong_solution | NaN | 7.4274e-03 | converged; claimed convergence and the cost test passes, but the solution error is 7.43e-03, above 1e-04 |
| 1.0e7 | MadNLP | 7.11149995e7 | 614 | 810544 | 4 | 2.1921e-13 | false | wrong_solution | NaN | 7.5742e-03 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 7.57e-03, above 1e-04 |
| 1.0e7 | NonlinearSolve (LM) | 3.7890625e7 | 563 | 3546720 | 31 | 8.8409e-29 | true | ok | NaN | 4.8203e-09 | Success |
| 1.0e7 | NonlinearSolve (TrustRegion) | 1.4610583e7 | 374 | 2740304 | 7 | 1.9230e-28 | true | ok | NaN | 2.3142e-11 | Success |
| 1.0e7 | Optim (Newton) | 2.930875e6 | 79 | 174352 | 3 | 6.2803e-25 | true | ok | NaN | 2.1247e-08 | converged |
| 1.0e7 | Optim (NewtonTrustRegion) | 9.289417e6 | 436 | 4646352 | 6 | 2.2299e-17 | true | ok | NaN | 1.9521e-07 | converged |
| 1.0e7 | SecondOrderOptimization | 3.42122458e8 | 78434 | 4768160 | 12 | 2.7342e-15 | false | wrong_solution | NaN | 6.2786e-03 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 6.28e-03, above 1e-04 |
| 1.0e8 | CaNNOLeS | 1.886075e7 | 241 | 8340464 | 3 | 2.3793e-15 | false | wrong_solution | NaN | 1.6926e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.69e-03, above 1e-04 |
| 1.0e8 | Ipopt | 5.2308208e7 | 449 | 1949984 | 3 | 6.5464e-26 | true | ok | NaN | 1.8816e-10 | first\_order |
| 1.0e8 | JSOSolvers (tron) | 1.366837333e9 | 2227 | 147376 | 27 | 2.4721e-10 | false | wrong_solution | NaN | 4.7579e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 4.76e-02, above 1e-04 |
| 1.0e8 | JSOSolvers (trunk) | 6.537235415e8 | 1076 | 82112 | 11 | 6.5361e-10 | false | above_reference | NaN | 5.3971e-02 | first\_order; claimed convergence at cost 6.536121e-10, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e8 | LeastSquaresOptim (Dogleg) | 6.0151875e6 | 105 | 669936 | 4 | 9.0278e-31 | true | ok | NaN | 3.0007e-10 | converged |
| 1.0e8 | LeastSquaresOptim (LM) | 5.2187292e7 | 595 | 2875424 | 30 | 4.4428e-15 | false | wrong_solution | NaN | 1.3032e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.30e-02, above 1e-04 |
| 1.0e8 | MadNLP | 8.8393833e7 | 622 | 810704 | 5 | 2.0844e-14 | false | wrong_solution | NaN | 9.5870e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 9.59e-02, above 1e-04 |
| 1.0e8 | NonlinearSolve (LM) | 4.22370415e7 | 615 | 3849760 | 35 | 7.1213e-29 | true | ok | NaN | 1.6771e-08 | Success |
| 1.0e8 | NonlinearSolve (TrustRegion) | 4.7039425e8 | 7234 | 49143952 | 191 | 5.3611e-26 | true | ok | NaN | 3.6721e-10 | StalledSuccess |
| 1.0e8 | Optim (Newton) | 2.847146e6 | 79 | 174352 | 3 | 1.5733e-17 | false | wrong_solution | NaN | 2.8771e-04 | converged; claimed convergence and the cost test passes, but the solution error is 2.88e-04, above 1e-04 |
| 1.0e8 | Optim (NewtonTrustRegion) | 7.4935625e6 | 268 | 2524816 | 5 | 1.9047e-14 | false | wrong_solution | NaN | 3.1365e-02 | converged; claimed convergence and the cost test passes, but the solution error is 3.14e-02, above 1e-04 |
| 1.0e8 | SecondOrderOptimization | 3.003166455e8 | 73214 | 4575840 | 11 | 4.8682e-15 | false | wrong_solution | NaN | 1.2579e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.26e-02, above 1e-04 |
| 1.0e9 | CaNNOLeS | 1.68068854e8 | 271 | 8341904 | 18 | 7.8590e-12 | false | wrong_solution | NaN | 4.2400e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 4.24e-02, above 1e-04 |
| 1.0e9 | Ipopt | 5.2463542e7 | 449 | 1949984 | 3 | 5.6736e-26 | true | ok | NaN | 3.2724e-09 | first\_order |
| 1.0e9 | JSOSolvers (tron) | 1.649097167e9 | 2668 | 168544 | 32 | 2.8498e-10 | false | wrong_solution | NaN | 6.3841e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 6.38e-02, above 1e-04 |
| 1.0e9 | JSOSolvers (trunk) | 7.694757085e8 | 1255 | 90704 | 13 | 1.2636e-09 | false | above_reference | NaN | 7.6969e-02 | first\_order; claimed convergence at cost 1.263592e-09, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e9 | LeastSquaresOptim (Dogleg) | 6.009667e6 | 105 | 669936 | 4 | 1.4459e-31 | true | ok | NaN | 1.5274e-09 | converged |
| 1.0e9 | LeastSquaresOptim (LM) | 5.7214125e7 | 652 | 3120608 | 33 | 8.4390e-15 | false | wrong_solution | NaN | 2.1160e-02 | converged; claimed convergence and the cost test passes, but the solution error is 2.12e-02, above 1e-04 |
| 1.0e9 | MadNLP | 2.80678604e8 | 710 | 812464 | 16 | 1.4029e-09 | false | above_reference | NaN | 6.5810e-02 | SOLVE\_SUCCEEDED; claimed convergence at cost 1.402928e-09, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e9 | NonlinearSolve (LM) | 4.44574375e7 | 641 | 4001280 | 37 | 8.2325e-27 | true | ok | NaN | 1.2068e-05 | Success |
| 1.0e9 | NonlinearSolve (TrustRegion) | 1.313642917e9 | 16641 | 115319520 | 500 | 1.9331e-21 | false | not_converged | NaN | 2.6629e-03 | MaxIters; cost test passes |
| 1.0e9 | Optim (Newton) | 4.8773229e7 | 506 | 366624 | 7 | 4.5192e-02 | false | above_reference | NaN | 1.8391e+07 | converged; claimed convergence at cost 4.519237e-02, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e9 | Optim (NewtonTrustRegion) | 2.338e7 | 692 | 6750832 | 18 | 2.6832e-12 | false | wrong_solution | NaN | 5.3593e-01 | converged; claimed convergence and the cost test passes, but the solution error is 5.36e-01, above 1e-04 |
| 1.0e9 | SecondOrderOptimization | 2.666207915e8 | 62761 | 4190992 | 8 | 3.3812e-14 | false | wrong_solution | NaN | 2.3563e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 2.36e-02, above 1e-04 |
| 1.0e10 | CaNNOLeS | 1.870356455e8 | 275 | 8342096 | 20 | 1.2785e-11 | false | wrong_solution | NaN | 5.7358e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 5.74e-02, above 1e-04 |
| 1.0e10 | Ipopt | 1.04873292e8 | 620 | 1978640 | 6 | 3.6722e-12 | false | wrong_solution | NaN | 1.5989e-01 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.60e-01, above 1e-04 |
| 1.0e10 | JSOSolvers (tron) | 1.009609334e9 | 1647 | 119536 | 23 | 9.1196e-10 | false | above_reference | NaN | 9.5968e-02 | first\_order; claimed convergence at cost 9.119648e-10, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e10 | JSOSolvers (trunk) | 7.19207542e8 | 1186 | 87392 | 13 | 1.9710e-09 | false | above_reference | NaN | 1.0667e-01 | first\_order; claimed convergence at cost 1.970971e-09, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e10 | LeastSquaresOptim (Dogleg) | 6.032208e6 | 105 | 669936 | 4 | 5.2555e-32 | true | ok | NaN | 4.2296e-08 | converged |
| 1.0e10 | LeastSquaresOptim (LM) | 7.2386583e7 | 728 | 3447520 | 37 | 1.4656e-14 | false | wrong_solution | NaN | 3.0598e-02 | converged; claimed convergence and the cost test passes, but the solution error is 3.06e-02, above 1e-04 |
| 1.0e10 | MadNLP | 4.48018333e8 | 848 | 814960 | 25 | 9.7933e-11 | false | wrong_solution | NaN | 2.2996e-01 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 2.30e-01, above 1e-04 |
| 1.0e10 | NonlinearSolve (LM) | 9.1972208e7 | 1135 | 6880160 | 75 | 1.0837e-28 | true | ok | NaN | 3.1416e-06 | Success |
| 1.0e10 | NonlinearSolve (TrustRegion) | 1.364995125e9 | 16651 | 115450816 | 500 | 1.0469e-20 | false | not_converged | NaN | 7.1436e-03 | MaxIters; cost test passes |
| 1.0e10 | Optim (Newton) | 4.2504334e7 | 446 | 375152 | 6 | 3.1441e-02 | false | above_reference | NaN | 1.2067e+07 | converged; claimed convergence at cost 3.144107e-02, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e10 | Optim (NewtonTrustRegion) | 1.95782495e7 | 507 | 4558832 | 15 | 3.9900e-13 | false | wrong_solution | NaN | 1.9101e-01 | converged; claimed convergence and the cost test passes, but the solution error is 1.91e-01, above 1e-04 |
| 1.0e10 | SecondOrderOptimization | 3.44927291e8 | 78447 | 4768368 | 13 | 4.6654e-15 | false | wrong_solution | NaN | 2.5955e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 2.60e-02, above 1e-04 |
| 1.0e11 | CaNNOLeS | 2.21115e8 | 281 | 8342384 | 23 | 2.0540e-11 | false | wrong_solution | NaN | 7.6357e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 7.64e-02, above 1e-04 |
| 1.0e11 | Ipopt | 3.86481917e8 | 1673 | 2166464 | 23 | 2.0592e-14 | false | wrong_solution | NaN | 1.1832e+00 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.18e+00, above 1e-04 |
| 1.0e11 | JSOSolvers (tron) | 1.179544333e9 | 1853 | 129424 | 28 | 1.4820e-09 | false | above_reference | NaN | 1.3273e-01 | first\_order; claimed convergence at cost 1.482040e-09, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e11 | JSOSolvers (trunk) | 9.165098545e8 | 1444 | 99776 | 16 | 2.4771e-09 | false | above_reference | NaN | 1.4437e-01 | first\_order; claimed convergence at cost 2.477134e-09, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e11 | LeastSquaresOptim (Dogleg) | 6.307542e6 | 105 | 669936 | 4 | 4.7779e-32 | true | ok | NaN | 2.3370e-07 | converged |
| 1.0e11 | LeastSquaresOptim (LM) | 8.7341417e7 | 842 | 3937888 | 43 | 1.6318e-14 | false | wrong_solution | NaN | 4.0029e-02 | converged; claimed convergence and the cost test passes, but the solution error is 4.00e-02, above 1e-04 |
| 1.0e11 | MadNLP | 6.16866562e8 | 954 | 816912 | 33 | 7.4898e-10 | false | above_reference | NaN | 1.2184e-01 | SOLVE\_SUCCEEDED; claimed convergence at cost 7.489768e-10, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e11 | NonlinearSolve (LM) | 1.01716729e8 | 1343 | 8092320 | 91 | 1.3246e-28 | true | ok | NaN | 2.4847e-05 | Success |
| 1.0e11 | NonlinearSolve (TrustRegion) | 1.307691125e9 | 16414 | 114142672 | 500 | 1.1826e-20 | false | not_converged | NaN | 1.0570e-02 | MaxIters; cost test passes |
| 1.0e11 | Optim (Newton) | 3.4179459e7 | 532 | 409344 | 7 | 3.7758e-02 | false | above_reference | NaN | 1.1904e+06 | converged; claimed convergence at cost 3.775847e-02, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e11 | Optim (NewtonTrustRegion) | 2.0968042e7 | 608 | 5714832 | 17 | 3.0682e-13 | false | wrong_solution | NaN | 1.8809e-01 | converged; claimed convergence and the cost test passes, but the solution error is 1.88e-01, above 1e-04 |
| 1.0e11 | SecondOrderOptimization | 5.623765e8 | 130645 | 6691536 | 21 | 1.7112e-14 | false | wrong_solution | NaN | 3.8435e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 3.84e-02, above 1e-04 |
| 1.0e12 | CaNNOLeS | 2.76974458e8 | 293 | 8342960 | 29 | 3.1017e-11 | false | wrong_solution | NaN | 1.0072e-01 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.01e-01, above 1e-04 |
| 1.0e12 | Ipopt | 4.1365625e8 | 1687 | 2170704 | 23 | 5.9893e-15 | false | wrong_solution | NaN | 1.3281e+00 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.33e+00, above 1e-04 |
| 1.0e12 | JSOSolvers (tron) | 1.774181833e9 | 2734 | 171712 | 36 | 1.1064e-09 | false | above_reference | NaN | 1.6742e-01 | first\_order; claimed convergence at cost 1.106401e-09, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e12 | JSOSolvers (trunk) | 8.82842584e8 | 1390 | 97184 | 16 | 4.1829e-09 | false | above_reference | NaN | 2.0822e-01 | first\_order; claimed convergence at cost 4.182909e-09, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e12 | LeastSquaresOptim (Dogleg) | 6.4576245e6 | 105 | 669936 | 4 | 1.7374e-29 | true | ok | NaN | 1.0574e-06 | converged |
| 1.0e12 | LeastSquaresOptim (LM) | 8.755275e7 | 899 | 4183072 | 46 | 2.4529e-14 | false | wrong_solution | NaN | 5.2243e-02 | converged; claimed convergence and the cost test passes, but the solution error is 5.22e-02, above 1e-04 |
| 1.0e12 | MadNLP | 7.4999475e8 | 932 | 816784 | 40 | 7.7450e-10 | false | above_reference | NaN | 1.4122e-01 | SOLVE\_SUCCEEDED; claimed convergence at cost 7.745027e-10, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e12 | NonlinearSolve (LM) | 1.061487705e8 | 1356 | 8168080 | 92 | 9.6655e-29 | false | wrong_solution | NaN | 2.2228e-04 | Success; claimed convergence and the cost test passes, but the solution error is 2.22e-04, above 1e-04 |
| 1.0e12 | NonlinearSolve (TrustRegion) | 1.328260125e9 | 16674 | 115657872 | 500 | 1.6288e-20 | false | not_converged | NaN | 1.5141e-02 | MaxIters; cost test passes |
| 1.0e12 | Optim (Newton) | 7.8678354e7 | 897 | 578640 | 12 | 2.2657e-02 | false | above_reference | NaN | 4.6663e+06 | converged; claimed convergence at cost 2.265683e-02, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e12 | Optim (NewtonTrustRegion) | 2.2133042e7 | 632 | 5966448 | 17 | 2.0213e-11 | false | wrong_solution | NaN | 3.1788e+00 | converged; claimed convergence and the cost test passes, but the solution error is 3.18e+00, above 1e-04 |
| 1.0e12 | SecondOrderOptimization | 7.181823335e8 | 172432 | 8230528 | 30 | 2.3793e-14 | false | wrong_solution | NaN | 4.9070e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 4.91e-02, above 1e-04 |

---

## Linear Solve Followed

What each row other than SecondOrderOptimization's ran of the case's recommended linear solve: the package's option where it offers one, else its default.

| Size | Row | Linear Solve |
|:---|:---|:---|
| 1.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1.0 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 1.0 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 1.0 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 1.0 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 1.0 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 1.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 10.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 10.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 10.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 10.0 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 10.0 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 10.0 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 10.0 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 10.0 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 10.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 100.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 100.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 100.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 100.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 100.0 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 100.0 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 100.0 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 100.0 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 100.0 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 100.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 100.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1000.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1000.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1000.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1000.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1000.0 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 1000.0 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 1000.0 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 1000.0 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 1000.0 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 1000.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1000.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10000.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 10000.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 10000.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 10000.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 10000.0 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 10000.0 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 10000.0 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 10000.0 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 10000.0 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 10000.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10000.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 100000.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 100000.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 100000.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 100000.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 100000.0 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 100000.0 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 100000.0 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 100000.0 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 100000.0 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 100000.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 100000.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e6 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e6 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e6 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e6 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e6 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.Cholesky() |
| 1.0e6 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.Cholesky() |
| 1.0e6 | MadNLP | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 1.0e6 | NonlinearSolve (LM) | yes: linsolve = NormalCholeskyFactorization() |
| 1.0e6 | NonlinearSolve (TrustRegion) | yes: linsolve = NormalCholeskyFactorization() |
| 1.0e6 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e6 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e7 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e7 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e7 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e7 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e7 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.QR() |
| 1.0e7 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.QR() |
| 1.0e7 | MadNLP | no: MadNLP has no QR |
| 1.0e7 | NonlinearSolve (LM) | yes: linsolve = QRFactorization() |
| 1.0e7 | NonlinearSolve (TrustRegion) | yes: linsolve = QRFactorization() |
| 1.0e7 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e7 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e8 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e8 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e8 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e8 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e8 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.QR() |
| 1.0e8 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.QR() |
| 1.0e8 | MadNLP | no: MadNLP has no QR |
| 1.0e8 | NonlinearSolve (LM) | yes: linsolve = QRFactorization() |
| 1.0e8 | NonlinearSolve (TrustRegion) | yes: linsolve = QRFactorization() |
| 1.0e8 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e8 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e9 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e9 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e9 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e9 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e9 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.QR() |
| 1.0e9 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.QR() |
| 1.0e9 | MadNLP | no: MadNLP has no QR |
| 1.0e9 | NonlinearSolve (LM) | yes: linsolve = QRFactorization() |
| 1.0e9 | NonlinearSolve (TrustRegion) | yes: linsolve = QRFactorization() |
| 1.0e9 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e9 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e10 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e10 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e10 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e10 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e10 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.QR() |
| 1.0e10 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.QR() |
| 1.0e10 | MadNLP | no: MadNLP has no QR |
| 1.0e10 | NonlinearSolve (LM) | yes: linsolve = QRFactorization() |
| 1.0e10 | NonlinearSolve (TrustRegion) | yes: linsolve = QRFactorization() |
| 1.0e10 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e10 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e11 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e11 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e11 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e11 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e11 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.QR() |
| 1.0e11 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.QR() |
| 1.0e11 | MadNLP | no: MadNLP has no QR |
| 1.0e11 | NonlinearSolve (LM) | yes: linsolve = QRFactorization() |
| 1.0e11 | NonlinearSolve (TrustRegion) | yes: linsolve = QRFactorization() |
| 1.0e11 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e11 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e12 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e12 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e12 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e12 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e12 | LeastSquaresOptim (Dogleg) | yes: LeastSquaresOptim.QR() |
| 1.0e12 | LeastSquaresOptim (LM) | yes: LeastSquaresOptim.QR() |
| 1.0e12 | MadNLP | no: MadNLP has no QR |
| 1.0e12 | NonlinearSolve (LM) | yes: linsolve = QRFactorization() |
| 1.0e12 | NonlinearSolve (TrustRegion) | yes: linsolve = QRFactorization() |
| 1.0e12 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e12 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
