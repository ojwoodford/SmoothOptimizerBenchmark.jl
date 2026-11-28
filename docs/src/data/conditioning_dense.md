# Benchmark Results: Dense Conditioning Sweep

- **Category**: medium_dense
- **Scaling Metric**: Condition Number κ
- **Optimizer Target Model**: Standalone
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-11-28T20:43:39
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=8, Julia threads=8, BLAS threads=8
- **Git Commit**: fb3e478
- **Dependency Commits**: BlockLinearSystems f7c3531, DampedLinearSolve 8dee976, NLLSModel a329cad, OptimizationVariableInterface cd7c159, SecondOrderOptimization 259dd69

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 1.0 | JuMP | 1.104333e6 | 2 | 32 | 1.8421e7 | 5 | 128 |
| 1.0 | NLLSModel | 28334.0 | 1 | 16 | 1.017541e6 | 1 | 32 |
| 1.0 | Standalone | 76584.0 | 1 | 16 | 317459.0 | 1 | 32 |
| 10.0 | JuMP | 985708.0 | 2 | 32 | 1.8186083e7 | 5 | 128 |
| 10.0 | NLLSModel | 28208.0 | 1 | 16 | 975958.0 | 1 | 32 |
| 10.0 | Standalone | 78250.0 | 1 | 16 | 322125.0 | 1 | 32 |
| 100.0 | JuMP | 1.0195e6 | 2 | 32 | 1.8532708e7 | 5 | 128 |
| 100.0 | NLLSModel | 28250.0 | 1 | 16 | 1.0145e6 | 1 | 32 |
| 100.0 | Standalone | 76708.0 | 1 | 16 | 313375.0 | 1 | 32 |
| 1000.0 | JuMP | 966917.0 | 2 | 32 | 1.8124167e7 | 5 | 128 |
| 1000.0 | NLLSModel | 28292.0 | 1 | 16 | 1.004458e6 | 1 | 32 |
| 1000.0 | Standalone | 79375.0 | 1 | 16 | 313458.0 | 1 | 32 |
| 10000.0 | JuMP | 1.116041e6 | 2 | 32 | 1.8502958e7 | 5 | 128 |
| 10000.0 | NLLSModel | 28250.0 | 1 | 16 | 986375.0 | 1 | 32 |
| 10000.0 | Standalone | 80209.0 | 1 | 16 | 314917.0 | 1 | 32 |
| 100000.0 | JuMP | 986875.0 | 2 | 32 | 1.8395875e7 | 5 | 128 |
| 100000.0 | NLLSModel | 28291.0 | 1 | 16 | 974875.0 | 1 | 32 |
| 100000.0 | Standalone | 77959.0 | 1 | 16 | 319333.0 | 1 | 32 |
| 1.0e6 | JuMP | 993208.0 | 2 | 32 | 1.8438875e7 | 5 | 128 |
| 1.0e6 | NLLSModel | 28541.0 | 1 | 16 | 977042.0 | 1 | 32 |
| 1.0e6 | Standalone | 79750.0 | 1 | 16 | 318959.0 | 1 | 32 |
| 1.0e7 | JuMP | 1.043458e6 | 2 | 32 | 1.8431208e7 | 5 | 128 |
| 1.0e7 | NLLSModel | 27709.0 | 1 | 16 | 996458.0 | 1 | 32 |
| 1.0e7 | Standalone | 80083.0 | 1 | 16 | 323292.0 | 1 | 32 |
| 1.0e8 | JuMP | 1.073417e6 | 2 | 32 | 1.8371666e7 | 5 | 128 |
| 1.0e8 | NLLSModel | 30333.0 | 1 | 16 | 974417.0 | 1 | 32 |
| 1.0e8 | Standalone | 78125.0 | 1 | 16 | 314000.0 | 1 | 32 |
| 1.0e9 | JuMP | 1.020583e6 | 2 | 32 | 1.736775e7 | 5 | 128 |
| 1.0e9 | NLLSModel | 28375.0 | 1 | 16 | 975958.0 | 1 | 32 |
| 1.0e9 | Standalone | 78042.0 | 1 | 16 | 313541.0 | 1 | 32 |
| 1.0e10 | JuMP | 1.012334e6 | 2 | 32 | 1.8148458e7 | 5 | 128 |
| 1.0e10 | NLLSModel | 28250.0 | 1 | 16 | 1.001875e6 | 1 | 32 |
| 1.0e10 | Standalone | 79084.0 | 1 | 16 | 317709.0 | 1 | 32 |
| 1.0e11 | JuMP | 1.142833e6 | 2 | 32 | 1.9112625e7 | 5 | 128 |
| 1.0e11 | NLLSModel | 28333.0 | 1 | 16 | 981958.0 | 1 | 32 |
| 1.0e11 | Standalone | 77959.0 | 1 | 16 | 313541.0 | 1 | 32 |
| 1.0e12 | JuMP | 1.214083e6 | 2 | 32 | 1.8735e7 | 5 | 128 |
| 1.0e12 | NLLSModel | 28250.0 | 1 | 16 | 979875.0 | 1 | 32 |
| 1.0e12 | Standalone | 78292.0 | 1 | 16 | 329959.0 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 1.0 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.00234775 |
| 10.0 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.002435667 |
| 100.0 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.002302333 |
| 1000.0 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.002225084 |
| 10000.0 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.002263125 |
| 100000.0 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.00225125 |
| 1.0e6 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.002293708 |
| 1.0e7 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.370629708 |
| 1.0e8 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.003515291 |
| 1.0e9 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.031652125 |
| 1.0e10 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.002644209 |
| 1.0e11 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.00423 |
| 1.0e12 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.005102125 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 1.0 | CaNNOLeS | 1.9535646e7 | 241 | 8340464 | 3 | 6.2041e-23 | true | ok | NaN | 1.4886e-12 | first\_order |
| 1.0 | Ipopt | 4.89619165e7 | 449 | 1949984 | 3 | 6.2043e-23 | true | ok | NaN | 1.4886e-12 | first\_order |
| 1.0 | JSOSolvers (tron) | 1.43003e8 | 349 | 57232 | 6 | 9.6022e-18 | true | ok | NaN | 5.7068e-10 | first\_order |
| 1.0 | JSOSolvers (trunk) | 3.3214854e7 | 112 | 35840 | 7 | 2.5497e-17 | true | ok | NaN | 9.3280e-10 | first\_order |
| 1.0 | LeastSquaresOptim (Dogleg) | 3.7121665e6 | 104 | 121360 | 6 | 6.3993e-30 | true | ok | NaN | 2.7696e-16 | converged |
| 1.0 | LeastSquaresOptim (LM) | 3.8681875e6 | 46 | 92608 | 6 | 1.5462e-25 | true | ok | NaN | 7.3722e-14 | converged |
| 1.0 | MadNLP | 5.49219795e7 | 465 | 831520 | 3 | 4.4602e-20 | true | ok | NaN | 3.9913e-11 | SOLVE\_SUCCEEDED |
| 1.0 | NonlinearSolve (LM) | 6.096375e6 | 250 | 2690704 | 9 | 1.4808e-26 | true | ok | NaN | 2.2764e-14 | Success |
| 1.0 | NonlinearSolve (TrustRegion) | 6.327313e6 | 283 | 4006256 | 11 | 5.5123e-27 | true | ok | NaN | 1.4036e-14 | Success |
| 1.0 | Optim (Newton) | 3.643625e6 | 79 | 174352 | 3 | 6.2048e-23 | true | ok | NaN | 1.4887e-12 | converged |
| 1.0 | Optim (NewtonTrustRegion) | 7.704396e6 | 270 | 2524832 | 5 | 8.9458e-23 | true | ok | NaN | 1.7869e-12 | converged |
| 1.0 | SecondOrderOptimization | 8.362167e6 | 21032 | 2300416 | 3 | 6.2047e-23 | true | ok | NaN | 1.4887e-12 | grad\_tol |
| 10.0 | CaNNOLeS | 1.91334585e7 | 241 | 8340464 | 3 | 9.6746e-24 | true | ok | NaN | 1.4887e-12 | first\_order |
| 10.0 | Ipopt | 4.7034041e7 | 449 | 1949984 | 3 | 9.6747e-24 | true | ok | NaN | 1.4887e-12 | first\_order |
| 10.0 | JSOSolvers (tron) | 1.79344688e8 | 387 | 59056 | 11 | 1.9556e-16 | true | ok | NaN | 2.1761e-08 | first\_order |
| 10.0 | JSOSolvers (trunk) | 1.20012458e8 | 243 | 42128 | 9 | 2.2300e-15 | true | ok | NaN | 7.6311e-08 | first\_order |
| 10.0 | LeastSquaresOptim (Dogleg) | 3.146271e6 | 91 | 116736 | 5 | 1.3497e-30 | true | ok | NaN | 5.4004e-16 | converged |
| 10.0 | LeastSquaresOptim (LM) | 3.7793545e6 | 46 | 92608 | 6 | 3.6693e-19 | true | ok | NaN | 9.5532e-10 | converged |
| 10.0 | MadNLP | 5.54140625e7 | 465 | 831520 | 3 | 6.6971e-19 | true | ok | NaN | 9.6983e-10 | SOLVE\_SUCCEEDED |
| 10.0 | NonlinearSolve (LM) | 6.6283755e6 | 260 | 2856560 | 10 | 2.1348e-26 | true | ok | NaN | 9.0462e-14 | Success |
| 10.0 | NonlinearSolve (TrustRegion) | 6.7814375e6 | 313 | 4503824 | 11 | 1.7955e-27 | true | ok | NaN | 2.0560e-14 | Success |
| 10.0 | Optim (Newton) | 3.6500415e6 | 79 | 174352 | 3 | 9.6736e-24 | true | ok | NaN | 1.4886e-12 | converged |
| 10.0 | Optim (NewtonTrustRegion) | 7.6915625e6 | 342 | 3525536 | 5 | 3.1727e-22 | true | ok | NaN | 7.8174e-12 | converged |
| 10.0 | SecondOrderOptimization | 1.433375e6 | 21032 | 2300416 | 3 | 9.6739e-24 | true | ok | NaN | 1.4886e-12 | grad\_tol |
| 100.0 | CaNNOLeS | 1.9513042e7 | 241 | 8340464 | 3 | 2.3298e-24 | true | ok | NaN | 1.4888e-12 | first\_order |
| 100.0 | Ipopt | 5.14931875e7 | 449 | 1949984 | 3 | 2.3299e-24 | true | ok | NaN | 1.4885e-12 | first\_order |
| 100.0 | JSOSolvers (tron) | 4.78549125e8 | 846 | 81088 | 12 | 1.8452e-13 | true | ok | NaN | 6.8250e-06 | first\_order |
| 100.0 | JSOSolvers (trunk) | 3.68168792e8 | 629 | 60656 | 9 | 2.1927e-13 | true | ok | NaN | 7.3102e-06 | first\_order |
| 100.0 | LeastSquaresOptim (Dogleg) | 3.1773335e6 | 91 | 116736 | 5 | 3.3663e-31 | true | ok | NaN | 1.8021e-15 | converged |
| 100.0 | LeastSquaresOptim (LM) | 5.7091875e6 | 58 | 93040 | 9 | 5.1609e-19 | true | ok | NaN | 1.1760e-08 | converged |
| 100.0 | MadNLP | 7.33995415e7 | 473 | 831680 | 4 | 2.0156e-28 | true | ok | NaN | 2.0582e-13 | SOLVE\_SUCCEEDED |
| 100.0 | NonlinearSolve (LM) | 9.73475e6 | 290 | 3354128 | 13 | 3.7534e-27 | true | ok | NaN | 2.5722e-13 | Success |
| 100.0 | NonlinearSolve (TrustRegion) | 6.9978125e6 | 323 | 4669680 | 11 | 1.4591e-27 | true | ok | NaN | 3.8938e-14 | Success |
| 100.0 | Optim (Newton) | 3.703396e6 | 79 | 174352 | 3 | 2.3301e-24 | true | ok | NaN | 1.4888e-12 | converged |
| 100.0 | Optim (NewtonTrustRegion) | 7.7511875e6 | 366 | 3859104 | 5 | 2.8740e-18 | true | ok | NaN | 7.6069e-10 | converged |
| 100.0 | SecondOrderOptimization | 2.127542e6 | 21032 | 2300416 | 3 | 2.3301e-24 | true | ok | NaN | 1.4889e-12 | grad\_tol |
| 1000.0 | CaNNOLeS | 1.9659167e7 | 241 | 8340464 | 3 | 6.7711e-25 | true | ok | NaN | 1.4900e-12 | first\_order |
| 1000.0 | Ipopt | 5.53008125e7 | 449 | 1949984 | 3 | 6.7716e-25 | true | ok | NaN | 1.4900e-12 | first\_order |
| 1000.0 | JSOSolvers (tron) | 1.277833333e9 | 2038 | 138304 | 13 | 1.8837e-12 | false | wrong_solution | NaN | 1.8993e-04 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.90e-04, above 1e-04 |
| 1000.0 | JSOSolvers (trunk) | 8.46094521e8 | 1348 | 95168 | 11 | 1.7283e-11 | false | wrong_solution | NaN | 5.6287e-04 | first\_order; claimed convergence and the cost test passes, but the solution error is 5.63e-04, above 1e-04 |
| 1000.0 | LeastSquaresOptim (Dogleg) | 3.149625e6 | 91 | 116736 | 5 | 1.1575e-31 | true | ok | NaN | 8.2384e-15 | converged |
| 1000.0 | LeastSquaresOptim (LM) | 6.8924375e6 | 66 | 93328 | 11 | 6.3326e-15 | true | ok | NaN | 1.2155e-05 | converged |
| 1000.0 | MadNLP | 7.09500835e7 | 473 | 831680 | 4 | 6.5948e-20 | true | ok | NaN | 1.8412e-08 | SOLVE\_SUCCEEDED |
| 1000.0 | NonlinearSolve (LM) | 1.30775e7 | 330 | 4017552 | 17 | 4.3482e-28 | true | ok | NaN | 1.1896e-12 | Success |
| 1000.0 | NonlinearSolve (TrustRegion) | 7.3849165e6 | 343 | 5001392 | 11 | 1.0952e-27 | true | ok | NaN | 7.2170e-14 | Success |
| 1000.0 | Optim (Newton) | 3.6356875e6 | 79 | 174352 | 3 | 6.7722e-25 | true | ok | NaN | 1.4891e-12 | converged |
| 1000.0 | Optim (NewtonTrustRegion) | 8.021958e6 | 378 | 4025888 | 5 | 2.8412e-16 | true | ok | NaN | 7.8399e-09 | converged |
| 1000.0 | SecondOrderOptimization | 1.94675e6 | 21032 | 2300416 | 3 | 6.7708e-25 | true | ok | NaN | 1.4911e-12 | grad\_tol |
| 10000.0 | CaNNOLeS | 2.0170542e7 | 241 | 8340464 | 3 | 2.6071e-25 | true | ok | NaN | 1.4704e-12 | first\_order |
| 10000.0 | Ipopt | 5.28650415e7 | 449 | 1949984 | 3 | 2.6066e-25 | true | ok | NaN | 1.4713e-12 | first\_order |
| 10000.0 | JSOSolvers (tron) | 2.190560458e9 | 3354 | 201472 | 20 | 9.4396e-12 | false | wrong_solution | NaN | 2.8551e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 2.86e-03, above 1e-04 |
| 10000.0 | JSOSolvers (trunk) | 9.04362125e8 | 1406 | 97952 | 11 | 1.5092e-10 | false | wrong_solution | NaN | 6.2768e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 6.28e-03, above 1e-04 |
| 10000.0 | LeastSquaresOptim (Dogleg) | 3.1373745e6 | 91 | 116736 | 5 | 7.6888e-32 | true | ok | NaN | 4.7532e-14 | converged |
| 10000.0 | LeastSquaresOptim (LM) | 9.415583e6 | 82 | 93904 | 15 | 2.4871e-17 | true | ok | NaN | 7.8032e-06 | converged |
| 10000.0 | MadNLP | 7.3275208e7 | 473 | 831680 | 4 | 3.9184e-15 | true | ok | NaN | 1.2917e-05 | SOLVE\_SUCCEEDED |
| 10000.0 | NonlinearSolve (LM) | 1.59410835e7 | 360 | 4515120 | 20 | 1.7229e-26 | true | ok | NaN | 1.8746e-11 | Success |
| 10000.0 | NonlinearSolve (TrustRegion) | 7.282125e6 | 335 | 4836464 | 10 | 8.8505e-29 | true | ok | NaN | 7.4740e-14 | Success |
| 10000.0 | Optim (Newton) | 3.648104e6 | 79 | 174352 | 3 | 2.6070e-25 | true | ok | NaN | 1.4897e-12 | converged |
| 10000.0 | Optim (NewtonTrustRegion) | 9.6326465e6 | 484 | 5313488 | 6 | 1.2131e-26 | true | ok | NaN | 3.7817e-13 | converged |
| 10000.0 | SecondOrderOptimization | 1.420708e6 | 21032 | 2300416 | 3 | 2.6064e-25 | true | ok | NaN | 1.4682e-12 | grad\_tol |
| 100000.0 | CaNNOLeS | 1.9266542e7 | 241 | 8340464 | 3 | 1.4045e-25 | true | ok | NaN | 1.7398e-12 | first\_order |
| 100000.0 | Ipopt | 5.2511771e7 | 449 | 1949984 | 3 | 1.4050e-25 | true | ok | NaN | 1.5612e-12 | first\_order |
| 100000.0 | JSOSolvers (tron) | 1.96069925e9 | 3103 | 189424 | 23 | 1.3389e-11 | false | wrong_solution | NaN | 8.7674e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 8.77e-03, above 1e-04 |
| 100000.0 | JSOSolvers (trunk) | 8.91214708e8 | 1432 | 99200 | 13 | 2.8939e-10 | false | wrong_solution | NaN | 1.5010e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.50e-02, above 1e-04 |
| 100000.0 | LeastSquaresOptim (Dogleg) | 3.160958e6 | 91 | 116736 | 5 | 4.3271e-32 | true | ok | NaN | 3.2062e-13 | converged |
| 100000.0 | LeastSquaresOptim (LM) | 1.1916042e7 | 98 | 94480 | 19 | 1.0210e-17 | true | ok | NaN | 4.7517e-05 | converged |
| 100000.0 | MadNLP | 7.1215208e7 | 473 | 831680 | 4 | 5.9902e-13 | false | wrong_solution | NaN | 4.2809e-03 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 4.28e-03, above 1e-04 |
| 100000.0 | NonlinearSolve (LM) | 1.9484729e7 | 400 | 5178544 | 24 | 1.5420e-28 | true | ok | NaN | 3.8633e-11 | Success |
| 100000.0 | NonlinearSolve (TrustRegion) | 6.7565e6 | 321 | 4507536 | 7 | 4.6383e-30 | true | ok | NaN | 3.3308e-13 | Success |
| 100000.0 | Optim (Newton) | 3.647896e6 | 79 | 174352 | 3 | 1.4050e-25 | true | ok | NaN | 1.6657e-12 | converged |
| 100000.0 | Optim (NewtonTrustRegion) | 9.365625e6 | 436 | 4646352 | 6 | 3.4609e-19 | true | ok | NaN | 6.2301e-10 | converged |
| 100000.0 | SecondOrderOptimization | 1.940959e6 | 21032 | 2300416 | 3 | 1.4046e-25 | true | ok | NaN | 1.8786e-12 | grad\_tol |
| 1.0e6 | CaNNOLeS | 1.9209146e7 | 241 | 8340464 | 3 | 9.7590e-26 | true | ok | NaN | 4.3622e-11 | first\_order |
| 1.0e6 | Ipopt | 5.4127479e7 | 449 | 1949984 | 3 | 9.7526e-26 | true | ok | NaN | 2.1798e-12 | first\_order |
| 1.0e6 | JSOSolvers (tron) | 1.585170375e9 | 2555 | 163120 | 24 | 1.6041e-10 | false | wrong_solution | NaN | 2.2608e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 2.26e-02, above 1e-04 |
| 1.0e6 | JSOSolvers (trunk) | 7.89564917e8 | 1298 | 92768 | 14 | 4.7819e-10 | false | wrong_solution | NaN | 2.6445e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 2.64e-02, above 1e-04 |
| 1.0e6 | LeastSquaresOptim (Dogleg) | 3.152479e6 | 91 | 116736 | 5 | 4.2096e-32 | true | ok | NaN | 2.1430e-12 | converged |
| 1.0e6 | LeastSquaresOptim (LM) | 1.5673833e7 | 122 | 95344 | 25 | 1.6496e-15 | false | wrong_solution | NaN | 2.4100e-03 | converged; claimed convergence and the cost test passes, but the solution error is 2.41e-03, above 1e-04 |
| 1.0e6 | MadNLP | 7.0958958e7 | 473 | 831680 | 4 | 2.9523e-13 | false | wrong_solution | NaN | 5.5977e-03 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 5.60e-03, above 1e-04 |
| 1.0e6 | NonlinearSolve (LM) | 2.22855e7 | 430 | 5676112 | 27 | 7.2903e-28 | true | ok | NaN | 4.4699e-09 | Success |
| 1.0e6 | NonlinearSolve (TrustRegion) | 6.9151255e6 | 331 | 4673392 | 7 | 3.0829e-29 | true | ok | NaN | 3.4602e-12 | Success |
| 1.0e6 | Optim (Newton) | 3.641271e6 | 79 | 174352 | 3 | 9.7583e-26 | true | ok | NaN | 4.4529e-11 | converged |
| 1.0e6 | Optim (NewtonTrustRegion) | 9.417166e6 | 436 | 4646352 | 6 | 4.1904e-18 | true | ok | NaN | 2.9977e-09 | converged |
| 1.0e6 | SecondOrderOptimization | 1.9619375e6 | 21032 | 2300416 | 3 | 9.7444e-26 | true | ok | NaN | 5.3988e-11 | grad\_tol |
| 1.0e7 | CaNNOLeS | 1.9290417e7 | 241 | 8340464 | 3 | 9.5758e-26 | true | ok | NaN | 1.8315e-08 | first\_order |
| 1.0e7 | Ipopt | 5.3293042e7 | 449 | 1949984 | 3 | 7.7478e-26 | true | ok | NaN | 2.2521e-11 | first\_order |
| 1.0e7 | JSOSolvers (tron) | 1.393768333e9 | 2263 | 149104 | 25 | 9.0046e-11 | false | wrong_solution | NaN | 3.0778e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 3.08e-02, above 1e-04 |
| 1.0e7 | JSOSolvers (trunk) | 7.091318545e8 | 1161 | 86192 | 12 | 6.9231e-10 | false | wrong_solution | NaN | 3.9909e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 3.99e-02, above 1e-04 |
| 1.0e7 | LeastSquaresOptim (Dogleg) | 7.8549375e6 | 124 | 751664 | 5 | 3.3001e-32 | true | ok | NaN | 2.0798e-11 | converged |
| 1.0e7 | LeastSquaresOptim (LM) | 5.1024396e7 | 557 | 2711968 | 28 | 4.2095e-15 | false | wrong_solution | NaN | 7.4274e-03 | converged; claimed convergence and the cost test passes, but the solution error is 7.43e-03, above 1e-04 |
| 1.0e7 | MadNLP | 7.4089458e7 | 614 | 810544 | 4 | 2.1921e-13 | false | wrong_solution | NaN | 7.5742e-03 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 7.57e-03, above 1e-04 |
| 1.0e7 | NonlinearSolve (LM) | 3.8164875e7 | 563 | 3546720 | 31 | 8.8409e-29 | true | ok | NaN | 4.8203e-09 | Success |
| 1.0e7 | NonlinearSolve (TrustRegion) | 1.51431875e7 | 374 | 2740304 | 7 | 1.9230e-28 | true | ok | NaN | 2.3142e-11 | Success |
| 1.0e7 | Optim (Newton) | 3.7924995e6 | 79 | 174352 | 3 | 6.2803e-25 | true | ok | NaN | 2.1247e-08 | converged |
| 1.0e7 | Optim (NewtonTrustRegion) | 9.4489585e6 | 436 | 4646352 | 6 | 2.2299e-17 | true | ok | NaN | 1.9521e-07 | converged |
| 1.0e7 | SecondOrderOptimization | 7.4275833e7 | 21024 | 2654624 | 3 | 7.7443e-26 | true | ok | NaN | 1.9488e-11 | grad\_tol |
| 1.0e8 | CaNNOLeS | 1.9324708e7 | 241 | 8340464 | 3 | 2.3793e-15 | false | wrong_solution | NaN | 1.6926e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.69e-03, above 1e-04 |
| 1.0e8 | Ipopt | 5.3017916e7 | 449 | 1949984 | 3 | 6.5464e-26 | true | ok | NaN | 1.8816e-10 | first\_order |
| 1.0e8 | JSOSolvers (tron) | 1.364806958e9 | 2227 | 147376 | 27 | 2.4721e-10 | false | wrong_solution | NaN | 4.7579e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 4.76e-02, above 1e-04 |
| 1.0e8 | JSOSolvers (trunk) | 6.49687771e8 | 1076 | 82112 | 11 | 6.5361e-10 | false | above_reference | NaN | 5.3971e-02 | first\_order; claimed convergence at cost 6.536121e-10, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e8 | LeastSquaresOptim (Dogleg) | 6.0272085e6 | 105 | 669936 | 4 | 9.0278e-31 | true | ok | NaN | 3.0007e-10 | converged |
| 1.0e8 | LeastSquaresOptim (LM) | 5.6512916e7 | 595 | 2875424 | 30 | 4.4428e-15 | false | wrong_solution | NaN | 1.3032e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.30e-02, above 1e-04 |
| 1.0e8 | MadNLP | 9.238475e7 | 622 | 810704 | 5 | 2.0844e-14 | false | wrong_solution | NaN | 9.5870e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 9.59e-02, above 1e-04 |
| 1.0e8 | NonlinearSolve (LM) | 4.504725e7 | 615 | 3849760 | 35 | 7.1213e-29 | true | ok | NaN | 1.6771e-08 | Success |
| 1.0e8 | NonlinearSolve (TrustRegion) | 5.21090938e8 | 7234 | 49143952 | 191 | 5.3611e-26 | true | ok | NaN | 3.6721e-10 | StalledSuccess |
| 1.0e8 | Optim (Newton) | 3.7595835e6 | 79 | 174352 | 3 | 1.5733e-17 | false | wrong_solution | NaN | 2.8771e-04 | converged; claimed convergence and the cost test passes, but the solution error is 2.88e-04, above 1e-04 |
| 1.0e8 | Optim (NewtonTrustRegion) | 7.5571665e6 | 268 | 2524816 | 5 | 1.9047e-14 | false | wrong_solution | NaN | 3.1365e-02 | converged; claimed convergence and the cost test passes, but the solution error is 3.14e-02, above 1e-04 |
| 1.0e8 | SecondOrderOptimization | 6.5502166e7 | 21024 | 2654624 | 3 | 6.5483e-26 | true | ok | NaN | 2.6222e-10 | grad\_tol |
| 1.0e9 | CaNNOLeS | 1.697295205e8 | 271 | 8341904 | 18 | 7.8590e-12 | false | wrong_solution | NaN | 4.2400e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 4.24e-02, above 1e-04 |
| 1.0e9 | Ipopt | 5.3496458e7 | 449 | 1949984 | 3 | 5.6736e-26 | true | ok | NaN | 3.2724e-09 | first\_order |
| 1.0e9 | JSOSolvers (tron) | 1.657902417e9 | 2668 | 168544 | 32 | 2.8498e-10 | false | wrong_solution | NaN | 6.3841e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 6.38e-02, above 1e-04 |
| 1.0e9 | JSOSolvers (trunk) | 7.69358e8 | 1255 | 90704 | 13 | 1.2636e-09 | false | above_reference | NaN | 7.6969e-02 | first\_order; claimed convergence at cost 1.263592e-09, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e9 | LeastSquaresOptim (Dogleg) | 6.807479e6 | 105 | 669936 | 4 | 1.4459e-31 | true | ok | NaN | 1.5274e-09 | converged |
| 1.0e9 | LeastSquaresOptim (LM) | 5.8979541e7 | 652 | 3120608 | 33 | 8.4390e-15 | false | wrong_solution | NaN | 2.1160e-02 | converged; claimed convergence and the cost test passes, but the solution error is 2.12e-02, above 1e-04 |
| 1.0e9 | MadNLP | 2.93943e8 | 710 | 812464 | 16 | 1.4029e-09 | false | above_reference | NaN | 6.5810e-02 | SOLVE\_SUCCEEDED; claimed convergence at cost 1.402928e-09, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e9 | NonlinearSolve (LM) | 4.8495146e7 | 641 | 4001280 | 37 | 8.2325e-27 | true | ok | NaN | 1.2068e-05 | Success |
| 1.0e9 | NonlinearSolve (TrustRegion) | 1.246769333e9 | 16641 | 115319520 | 500 | 1.9331e-21 | false | not_converged | NaN | 2.6629e-03 | MaxIters; cost test passes |
| 1.0e9 | Optim (Newton) | 5.2703375e7 | 506 | 366624 | 7 | 4.5192e-02 | false | above_reference | NaN | 1.8391e+07 | converged; claimed convergence at cost 4.519237e-02, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e9 | Optim (NewtonTrustRegion) | 2.33095205e7 | 692 | 6750832 | 18 | 2.6832e-12 | false | wrong_solution | NaN | 5.3593e-01 | converged; claimed convergence and the cost test passes, but the solution error is 5.36e-01, above 1e-04 |
| 1.0e9 | SecondOrderOptimization | 7.03778745e7 | 21024 | 2654624 | 3 | 5.7222e-26 | true | ok | NaN | 2.6948e-09 | grad\_tol |
| 1.0e10 | CaNNOLeS | 1.86251104e8 | 275 | 8342096 | 20 | 1.2785e-11 | false | wrong_solution | NaN | 5.7358e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 5.74e-02, above 1e-04 |
| 1.0e10 | Ipopt | 9.9555916e7 | 620 | 1978640 | 6 | 3.6722e-12 | false | wrong_solution | NaN | 1.5989e-01 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.60e-01, above 1e-04 |
| 1.0e10 | JSOSolvers (tron) | 1.015225084e9 | 1647 | 119536 | 23 | 9.1196e-10 | false | above_reference | NaN | 9.5968e-02 | first\_order; claimed convergence at cost 9.119648e-10, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e10 | JSOSolvers (trunk) | 7.255190835e8 | 1186 | 87392 | 13 | 1.9710e-09 | false | above_reference | NaN | 1.0667e-01 | first\_order; claimed convergence at cost 1.970971e-09, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e10 | LeastSquaresOptim (Dogleg) | 6.151208e6 | 105 | 669936 | 4 | 5.2555e-32 | true | ok | NaN | 4.2296e-08 | converged |
| 1.0e10 | LeastSquaresOptim (LM) | 7.23688125e7 | 728 | 3447520 | 37 | 1.4656e-14 | false | wrong_solution | NaN | 3.0598e-02 | converged; claimed convergence and the cost test passes, but the solution error is 3.06e-02, above 1e-04 |
| 1.0e10 | MadNLP | 4.52692417e8 | 848 | 814960 | 25 | 9.7933e-11 | false | wrong_solution | NaN | 2.2996e-01 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 2.30e-01, above 1e-04 |
| 1.0e10 | NonlinearSolve (LM) | 8.0522e7 | 1135 | 6880160 | 75 | 1.0837e-28 | true | ok | NaN | 3.1416e-06 | Success |
| 1.0e10 | NonlinearSolve (TrustRegion) | 1.219959541e9 | 16651 | 115450816 | 500 | 1.0469e-20 | false | not_converged | NaN | 7.1436e-03 | MaxIters; cost test passes |
| 1.0e10 | Optim (Newton) | 4.4607917e7 | 446 | 375152 | 6 | 3.1441e-02 | false | above_reference | NaN | 1.2067e+07 | converged; claimed convergence at cost 3.144107e-02, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e10 | Optim (NewtonTrustRegion) | 1.88317085e7 | 507 | 4558832 | 15 | 3.9900e-13 | false | wrong_solution | NaN | 1.9101e-01 | converged; claimed convergence and the cost test passes, but the solution error is 1.91e-01, above 1e-04 |
| 1.0e10 | SecondOrderOptimization | 6.5556438e7 | 21024 | 2654624 | 3 | 5.0949e-26 | true | ok | NaN | 1.5205e-08 | grad\_tol |
| 1.0e11 | CaNNOLeS | 2.14104791e8 | 281 | 8342384 | 23 | 2.0540e-11 | false | wrong_solution | NaN | 7.6357e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 7.64e-02, above 1e-04 |
| 1.0e11 | Ipopt | 3.89419459e8 | 1673 | 2166464 | 23 | 2.0592e-14 | false | wrong_solution | NaN | 1.1832e+00 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.18e+00, above 1e-04 |
| 1.0e11 | JSOSolvers (tron) | 1.146109e9 | 1853 | 129424 | 28 | 1.4820e-09 | false | above_reference | NaN | 1.3273e-01 | first\_order; claimed convergence at cost 1.482040e-09, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e11 | JSOSolvers (trunk) | 9.034680835e8 | 1444 | 99776 | 16 | 2.4771e-09 | false | above_reference | NaN | 1.4437e-01 | first\_order; claimed convergence at cost 2.477134e-09, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e11 | LeastSquaresOptim (Dogleg) | 6.149354e6 | 105 | 669936 | 4 | 4.7779e-32 | true | ok | NaN | 2.3370e-07 | converged |
| 1.0e11 | LeastSquaresOptim (LM) | 8.1929917e7 | 842 | 3937888 | 43 | 1.6318e-14 | false | wrong_solution | NaN | 4.0029e-02 | converged; claimed convergence and the cost test passes, but the solution error is 4.00e-02, above 1e-04 |
| 1.0e11 | MadNLP | 6.048848125e8 | 954 | 816912 | 33 | 7.4898e-10 | false | above_reference | NaN | 1.2184e-01 | SOLVE\_SUCCEEDED; claimed convergence at cost 7.489768e-10, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e11 | NonlinearSolve (LM) | 9.2840875e7 | 1343 | 8092320 | 91 | 1.3246e-28 | true | ok | NaN | 2.4847e-05 | Success |
| 1.0e11 | NonlinearSolve (TrustRegion) | 1.17449025e9 | 16414 | 114142672 | 500 | 1.1826e-20 | false | not_converged | NaN | 1.0570e-02 | MaxIters; cost test passes |
| 1.0e11 | Optim (Newton) | 4.3835334e7 | 532 | 409344 | 7 | 3.7758e-02 | false | above_reference | NaN | 1.1904e+06 | converged; claimed convergence at cost 3.775847e-02, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e11 | Optim (NewtonTrustRegion) | 2.0733167e7 | 608 | 5714832 | 17 | 3.0682e-13 | false | wrong_solution | NaN | 1.8809e-01 | converged; claimed convergence and the cost test passes, but the solution error is 1.88e-01, above 1e-04 |
| 1.0e11 | SecondOrderOptimization | 6.8921584e7 | 21024 | 2654624 | 3 | 4.5996e-26 | true | ok | NaN | 1.8264e-07 | grad\_tol |
| 1.0e12 | CaNNOLeS | 2.71434979e8 | 293 | 8342960 | 29 | 3.1017e-11 | false | wrong_solution | NaN | 1.0072e-01 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.01e-01, above 1e-04 |
| 1.0e12 | Ipopt | 4.05450708e8 | 1687 | 2170704 | 23 | 5.9893e-15 | false | wrong_solution | NaN | 1.3281e+00 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.33e+00, above 1e-04 |
| 1.0e12 | JSOSolvers (tron) | 1.72378675e9 | 2734 | 171712 | 36 | 1.1064e-09 | false | above_reference | NaN | 1.6742e-01 | first\_order; claimed convergence at cost 1.106401e-09, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e12 | JSOSolvers (trunk) | 8.608804795e8 | 1390 | 97184 | 16 | 4.1829e-09 | false | above_reference | NaN | 2.0822e-01 | first\_order; claimed convergence at cost 4.182909e-09, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e12 | LeastSquaresOptim (Dogleg) | 6.4064165e6 | 105 | 669936 | 4 | 1.7374e-29 | true | ok | NaN | 1.0574e-06 | converged |
| 1.0e12 | LeastSquaresOptim (LM) | 9.0721625e7 | 899 | 4183072 | 46 | 2.4529e-14 | false | wrong_solution | NaN | 5.2243e-02 | converged; claimed convergence and the cost test passes, but the solution error is 5.22e-02, above 1e-04 |
| 1.0e12 | MadNLP | 7.380092915e8 | 932 | 816784 | 40 | 7.7450e-10 | false | above_reference | NaN | 1.4122e-01 | SOLVE\_SUCCEEDED; claimed convergence at cost 7.745027e-10, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e12 | NonlinearSolve (LM) | 9.8324542e7 | 1356 | 8168080 | 92 | 9.6655e-29 | false | wrong_solution | NaN | 2.2228e-04 | Success; claimed convergence and the cost test passes, but the solution error is 2.22e-04, above 1e-04 |
| 1.0e12 | NonlinearSolve (TrustRegion) | 1.339378708e9 | 16674 | 115657872 | 500 | 1.6288e-20 | false | not_converged | NaN | 1.5141e-02 | MaxIters; cost test passes |
| 1.0e12 | Optim (Newton) | 8.5648479e7 | 897 | 578640 | 12 | 2.2657e-02 | false | above_reference | NaN | 4.6663e+06 | converged; claimed convergence at cost 2.265683e-02, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e12 | Optim (NewtonTrustRegion) | 2.06132085e7 | 632 | 5966448 | 17 | 2.0213e-11 | false | wrong_solution | NaN | 3.1788e+00 | converged; claimed convergence and the cost test passes, but the solution error is 3.18e+00, above 1e-04 |
| 1.0e12 | SecondOrderOptimization | 6.7301e7 | 21024 | 2654624 | 3 | 4.0581e-26 | true | ok | NaN | 1.1567e-06 | grad\_tol |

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
