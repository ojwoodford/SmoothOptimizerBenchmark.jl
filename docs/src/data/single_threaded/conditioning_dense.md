# Benchmark Results: Dense Conditioning Sweep

- **Category**: medium_dense
- **Scaling Metric**: Condition Number κ
- **Optimizer Target Model**: Standalone
- **Derivatives**: analytic
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-14T18:18:44
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=1, Julia threads=1, BLAS threads=1
- **Git Commit**: b267f1d-dirty
- **Dependency Commits**: BlockLinearSystems v0.3.9, DampedLinearSolve v0.2.1, NLLSModel v0.3.1, OptimizationVariableInterface v0.3.0, SecondOrderOptimization v0.3.1

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 1.0 | JuMP | 125.0 | 1 | 16 | 1.5460583e7 | 1 | 32 |
| 1.0 | NLLSModel | 78333.0 | 1 | 16 | 470666.0 | 1 | 32 |
| 1.0 | Standalone | 76500.0 | 1 | 16 | 311959.0 | 1 | 32 |
| 10.0 | JuMP | 124.475 | 1 | 16 | 1.5447916e7 | 1 | 32 |
| 10.0 | NLLSModel | 78042.0 | 1 | 16 | 470792.0 | 1 | 32 |
| 10.0 | Standalone | 76500.0 | 1 | 16 | 307750.0 | 1 | 32 |
| 100.0 | JuMP | 127.11392405063292 | 1 | 16 | 1.5357875e7 | 1 | 32 |
| 100.0 | NLLSModel | 77959.0 | 1 | 16 | 471125.0 | 1 | 32 |
| 100.0 | Standalone | 76542.0 | 1 | 16 | 307375.0 | 1 | 32 |
| 1000.0 | JuMP | 125.25949367088607 | 1 | 16 | 1.5573833e7 | 1 | 32 |
| 1000.0 | NLLSModel | 78084.0 | 1 | 16 | 472375.0 | 1 | 32 |
| 1000.0 | Standalone | 76542.0 | 1 | 16 | 309875.0 | 1 | 32 |
| 10000.0 | JuMP | 126.0506329113924 | 1 | 16 | 1.5628292e7 | 1 | 32 |
| 10000.0 | NLLSModel | 78167.0 | 1 | 16 | 470667.0 | 1 | 32 |
| 10000.0 | Standalone | 76625.0 | 1 | 16 | 307791.0 | 1 | 32 |
| 100000.0 | JuMP | 124.21875 | 1 | 16 | 1.5629125e7 | 1 | 32 |
| 100000.0 | NLLSModel | 78125.0 | 1 | 16 | 470375.0 | 1 | 32 |
| 100000.0 | Standalone | 76541.0 | 1 | 16 | 308292.0 | 1 | 32 |
| 1.0e6 | JuMP | 125.0 | 1 | 16 | 1.5702e7 | 1 | 32 |
| 1.0e6 | NLLSModel | 77959.0 | 1 | 16 | 484250.0 | 1 | 32 |
| 1.0e6 | Standalone | 76625.0 | 1 | 16 | 307209.0 | 1 | 32 |
| 1.0e7 | JuMP | 127.37341772151899 | 1 | 16 | 1.5415209e7 | 1 | 32 |
| 1.0e7 | NLLSModel | 78000.0 | 1 | 16 | 470625.0 | 1 | 32 |
| 1.0e7 | Standalone | 76500.0 | 1 | 16 | 308208.0 | 1 | 32 |
| 1.0e8 | JuMP | 127.08125 | 1 | 16 | 1.5430125e7 | 1 | 32 |
| 1.0e8 | NLLSModel | 77959.0 | 1 | 16 | 472292.0 | 1 | 32 |
| 1.0e8 | Standalone | 76542.0 | 1 | 16 | 307708.0 | 1 | 32 |
| 1.0e9 | JuMP | 127.08125 | 1 | 16 | 1.5379834e7 | 1 | 32 |
| 1.0e9 | NLLSModel | 78083.0 | 1 | 16 | 470834.0 | 1 | 32 |
| 1.0e9 | Standalone | 76750.0 | 1 | 16 | 307833.0 | 1 | 32 |
| 1.0e10 | JuMP | 124.21875 | 1 | 16 | 1.5411875e7 | 1 | 32 |
| 1.0e10 | NLLSModel | 77959.0 | 1 | 16 | 473292.0 | 1 | 32 |
| 1.0e10 | Standalone | 76625.0 | 1 | 16 | 307833.0 | 1 | 32 |
| 1.0e11 | JuMP | 124.23780487804878 | 1 | 16 | 1.5331167e7 | 1 | 32 |
| 1.0e11 | NLLSModel | 78125.0 | 1 | 16 | 470459.0 | 1 | 32 |
| 1.0e11 | Standalone | 76542.0 | 1 | 16 | 307334.0 | 1 | 32 |
| 1.0e12 | JuMP | 129.425 | 1 | 16 | 1.5477542e7 | 1 | 32 |
| 1.0e12 | NLLSModel | 78000.0 | 1 | 16 | 470500.0 | 1 | 32 |
| 1.0e12 | Standalone | 76500.0 | 1 | 16 | 307417.0 | 1 | 32 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommendations are pinned: computed before this run (`data/pinned_recommendations.toml`), not asked again. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 1.0 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.00144825 |
| 10.0 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.001352667 |
| 100.0 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.001436542 |
| 1000.0 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.001458583 |
| 10000.0 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.001334959 |
| 100000.0 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.001346375 |
| 1.0e6 | jacobian | none | dense | cholesky | dogleg | Float64 | F\_normalequations, RS\_jacobian\_dense, RS\_jacobian\_dense, L\_jacobian\_normal, I\_dogleg | 0.001337792 |
| 1.0e7 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.494680042 |
| 1.0e8 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.002027708 |
| 1.0e9 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.022505875 |
| 1.0e10 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.00198075 |
| 1.0e11 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.001973125 |
| 1.0e12 | jacobian | none | dense | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.001968375 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 1.0 | CaNNOLeS | 1.8299938e7 | 238 | 5766800 | 3 | 6.2041e-23 | true | ok | NaN | 1.4886e-12 | first\_order |
| 1.0 | Ipopt | 4.6814e7 | 451 | 208400 | 3 | 6.2043e-23 | true | ok | NaN | 1.4886e-12 | first\_order |
| 1.0 | JSOSolvers | 3.21445e7 | 379 | 377520 | 7 | 2.5497e-17 | true | ok | NaN | 9.3280e-10 | first\_order |
| 1.0 | LeastSquaresOptim | 3.636166e6 | 104 | 121360 | 6 | 6.3993e-30 | true | ok | NaN | 2.7696e-16 | converged |
| 1.0 | MadNLP | 5.1071625e7 | 543 | 846176 | 3 | 4.4602e-20 | true | ok | NaN | 3.9913e-11 | SOLVE\_SUCCEEDED |
| 1.0 | NonlinearSolve | 6.189709e6 | 283 | 4006256 | 11 | 5.5123e-27 | true | ok | NaN | 1.4036e-14 | Success |
| 1.0 | Optim | 7.089209e6 | 270 | 2524832 | 5 | 8.9458e-23 | true | ok | NaN | 1.7869e-12 | converged |
| 1.0 | SecondOrderOptimization | 3.420541e6 | 21028 | 2299984 | 3 | 6.2047e-23 | true | ok | NaN | 1.4887e-12 | grad\_tol |
| 10.0 | CaNNOLeS | 1.8063312e7 | 238 | 5766800 | 3 | 9.6746e-24 | true | ok | NaN | 1.4887e-12 | first\_order |
| 10.0 | Ipopt | 4.55536665e7 | 451 | 208400 | 3 | 9.6747e-24 | true | ok | NaN | 1.4887e-12 | first\_order |
| 10.0 | JSOSolvers | 1.15754917e8 | 1233 | 1335472 | 9 | 2.2300e-15 | true | ok | NaN | 7.6311e-08 | first\_order |
| 10.0 | LeastSquaresOptim | 3.072479e6 | 91 | 116736 | 5 | 1.3497e-30 | true | ok | NaN | 5.4004e-16 | converged |
| 10.0 | MadNLP | 5.10203955e7 | 543 | 846176 | 3 | 6.6971e-19 | true | ok | NaN | 9.6983e-10 | SOLVE\_SUCCEEDED |
| 10.0 | NonlinearSolve | 6.575125e6 | 313 | 4503824 | 11 | 1.7955e-27 | true | ok | NaN | 2.0560e-14 | Success |
| 10.0 | Optim | 7.083771e6 | 342 | 3525536 | 5 | 3.1727e-22 | true | ok | NaN | 7.8174e-12 | converged |
| 10.0 | SecondOrderOptimization | 3.4195835e6 | 21028 | 2299984 | 3 | 9.6739e-24 | true | ok | NaN | 1.4886e-12 | grad\_tol |
| 100.0 | CaNNOLeS | 1.801575e7 | 238 | 5766800 | 3 | 2.3298e-24 | true | ok | NaN | 1.4888e-12 | first\_order |
| 100.0 | Ipopt | 4.6419438e7 | 451 | 208400 | 3 | 2.3299e-24 | true | ok | NaN | 1.4885e-12 | first\_order |
| 100.0 | JSOSolvers | 3.53842292e8 | 3742 | 4157904 | 9 | 2.1927e-13 | true | ok | NaN | 7.3102e-06 | first\_order |
| 100.0 | LeastSquaresOptim | 3.084292e6 | 91 | 116736 | 5 | 3.3663e-31 | true | ok | NaN | 1.8021e-15 | converged |
| 100.0 | MadNLP | 6.6992667e7 | 560 | 847056 | 4 | 2.0244e-28 | true | ok | NaN | 2.0622e-13 | SOLVE\_SUCCEEDED |
| 100.0 | NonlinearSolve | 6.8322495e6 | 323 | 4669680 | 11 | 1.4591e-27 | true | ok | NaN | 3.8938e-14 | Success |
| 100.0 | Optim | 7.141625e6 | 366 | 3859104 | 5 | 2.8740e-18 | true | ok | NaN | 7.6069e-10 | converged |
| 100.0 | SecondOrderOptimization | 3.425333e6 | 21028 | 2299984 | 3 | 2.3301e-24 | true | ok | NaN | 1.4889e-12 | grad\_tol |
| 1000.0 | CaNNOLeS | 1.80587295e7 | 238 | 5766800 | 3 | 6.7711e-25 | true | ok | NaN | 1.4900e-12 | first\_order |
| 1000.0 | Ipopt | 4.8966792e7 | 451 | 208400 | 3 | 6.7716e-25 | true | ok | NaN | 1.4900e-12 | first\_order |
| 1000.0 | JSOSolvers | 8.12789479e8 | 8418 | 9415312 | 11 | 1.7283e-11 | false | wrong_solution | NaN | 5.6287e-04 | first\_order; claimed convergence and the cost test passes, but the solution error is 5.63e-04, above 1e-04 |
| 1000.0 | LeastSquaresOptim | 3.114917e6 | 91 | 116736 | 5 | 1.1575e-31 | true | ok | NaN | 8.2384e-15 | converged |
| 1000.0 | MadNLP | 6.6747708e7 | 568 | 848208 | 4 | 6.5948e-20 | true | ok | NaN | 1.8412e-08 | SOLVE\_SUCCEEDED |
| 1000.0 | NonlinearSolve | 7.2255205e6 | 343 | 5001392 | 11 | 1.0952e-27 | true | ok | NaN | 7.2170e-14 | Success |
| 1000.0 | Optim | 7.175e6 | 378 | 4025888 | 5 | 2.8412e-16 | true | ok | NaN | 7.8399e-09 | converged |
| 1000.0 | SecondOrderOptimization | 3.4248125e6 | 21028 | 2299984 | 3 | 6.7708e-25 | true | ok | NaN | 1.4911e-12 | grad\_tol |
| 10000.0 | CaNNOLeS | 1.83258125e7 | 238 | 5766800 | 3 | 2.6071e-25 | true | ok | NaN | 1.4704e-12 | first\_order |
| 10000.0 | Ipopt | 4.9851896e7 | 451 | 208400 | 3 | 2.6066e-25 | true | ok | NaN | 1.4713e-12 | first\_order |
| 10000.0 | JSOSolvers | 8.583635835e8 | 8794 | 9839376 | 11 | 1.5092e-10 | false | wrong_solution | NaN | 6.2768e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 6.28e-03, above 1e-04 |
| 10000.0 | LeastSquaresOptim | 3.080583e6 | 91 | 116736 | 5 | 7.6888e-32 | true | ok | NaN | 4.7532e-14 | converged |
| 10000.0 | MadNLP | 6.701775e7 | 568 | 848208 | 4 | 3.9184e-15 | true | ok | NaN | 1.2917e-05 | SOLVE\_SUCCEEDED |
| 10000.0 | NonlinearSolve | 7.12875e6 | 335 | 4836464 | 10 | 8.8505e-29 | true | ok | NaN | 7.4740e-14 | Success |
| 10000.0 | Optim | 8.736791e6 | 484 | 5313488 | 6 | 1.2131e-26 | true | ok | NaN | 3.7817e-13 | converged |
| 10000.0 | SecondOrderOptimization | 3.43325e6 | 21028 | 2299984 | 3 | 2.6064e-25 | true | ok | NaN | 1.4682e-12 | grad\_tol |
| 100000.0 | CaNNOLeS | 1.8165625e7 | 238 | 5766800 | 3 | 1.4045e-25 | true | ok | NaN | 1.7398e-12 | first\_order |
| 100000.0 | Ipopt | 4.9648667e7 | 451 | 208400 | 3 | 1.4050e-25 | true | ok | NaN | 1.5612e-12 | first\_order |
| 100000.0 | JSOSolvers | 8.72846e8 | 8966 | 10029584 | 13 | 2.8939e-10 | false | wrong_solution | NaN | 1.5010e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.50e-02, above 1e-04 |
| 100000.0 | LeastSquaresOptim | 3.1106255e6 | 91 | 116736 | 5 | 4.3271e-32 | true | ok | NaN | 3.2062e-13 | converged |
| 100000.0 | MadNLP | 6.7099375e7 | 576 | 849360 | 4 | 5.9902e-13 | false | wrong_solution | NaN | 4.2809e-03 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 4.28e-03, above 1e-04 |
| 100000.0 | NonlinearSolve | 6.559229e6 | 321 | 4507536 | 7 | 4.6383e-30 | true | ok | NaN | 3.3308e-13 | Success |
| 100000.0 | Optim | 8.591042e6 | 436 | 4646352 | 6 | 3.4609e-19 | true | ok | NaN | 6.2301e-10 | converged |
| 100000.0 | SecondOrderOptimization | 3.4085625e6 | 21028 | 2299984 | 3 | 1.4046e-25 | true | ok | NaN | 1.8786e-12 | grad\_tol |
| 1.0e6 | CaNNOLeS | 1.81540625e7 | 238 | 5766800 | 3 | 9.7590e-26 | true | ok | NaN | 4.3622e-11 | first\_order |
| 1.0e6 | Ipopt | 5.04285e7 | 451 | 208400 | 3 | 9.7526e-26 | true | ok | NaN | 2.1798e-12 | first\_order |
| 1.0e6 | JSOSolvers | 7.833491255e8 | 8096 | 9049808 | 14 | 4.7819e-10 | false | wrong_solution | NaN | 2.6445e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 2.64e-02, above 1e-04 |
| 1.0e6 | LeastSquaresOptim | 3.102125e6 | 91 | 116736 | 5 | 4.2096e-32 | true | ok | NaN | 2.1430e-12 | converged |
| 1.0e6 | MadNLP | 6.7401458e7 | 576 | 849360 | 4 | 2.9523e-13 | false | wrong_solution | NaN | 5.6046e-03 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 5.60e-03, above 1e-04 |
| 1.0e6 | NonlinearSolve | 6.7624585e6 | 331 | 4673392 | 7 | 3.0829e-29 | true | ok | NaN | 3.4602e-12 | Success |
| 1.0e6 | Optim | 8.573583e6 | 436 | 4646352 | 6 | 4.1904e-18 | true | ok | NaN | 2.9977e-09 | converged |
| 1.0e6 | SecondOrderOptimization | 3.418458e6 | 21028 | 2299984 | 3 | 9.7444e-26 | true | ok | NaN | 5.3988e-11 | grad\_tol |
| 1.0e7 | CaNNOLeS | 1.8353271e7 | 238 | 5766800 | 3 | 9.5758e-26 | true | ok | NaN | 1.8315e-08 | first\_order |
| 1.0e7 | Ipopt | 5.00587915e7 | 451 | 208400 | 3 | 7.7478e-26 | true | ok | NaN | 2.2521e-11 | first\_order |
| 1.0e7 | JSOSolvers | 7.058912495e8 | 7203 | 8047984 | 12 | 6.9231e-10 | false | wrong_solution | NaN | 3.9909e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 3.99e-02, above 1e-04 |
| 1.0e7 | LeastSquaresOptim | 7.0410835e6 | 124 | 751664 | 5 | 3.3001e-32 | true | ok | NaN | 2.0798e-11 | converged |
| 1.0e7 | MadNLP | 6.7525e7 | 738 | 828640 | 4 | 2.1934e-13 | false | wrong_solution | NaN | 7.7406e-03 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 7.74e-03, above 1e-04 |
| 1.0e7 | NonlinearSolve | 1.46066455e7 | 374 | 2740304 | 7 | 1.9230e-28 | true | ok | NaN | 2.3142e-11 | Success |
| 1.0e7 | Optim | 8.5122085e6 | 436 | 4646352 | 6 | 2.2299e-17 | true | ok | NaN | 1.9521e-07 | converged |
| 1.0e7 | SecondOrderOptimization | 5.345375e6 | 21020 | 2654192 | 3 | 7.7443e-26 | true | ok | NaN | 1.9488e-11 | grad\_tol |
| 1.0e8 | CaNNOLeS | 1.8048271e7 | 238 | 5766800 | 3 | 2.3793e-15 | false | wrong_solution | NaN | 1.6926e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.69e-03, above 1e-04 |
| 1.0e8 | Ipopt | 5.01773335e7 | 451 | 208400 | 3 | 6.5464e-26 | true | ok | NaN | 1.8816e-10 | first\_order |
| 1.0e8 | JSOSolvers | 6.473435625e8 | 6649 | 7426416 | 11 | 6.5361e-10 | false | above_reference | NaN | 5.3971e-02 | first\_order; claimed convergence at cost 6.536121e-10, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e8 | LeastSquaresOptim | 5.620875e6 | 105 | 669936 | 4 | 9.0278e-31 | true | ok | NaN | 3.0007e-10 | converged |
| 1.0e8 | MadNLP | 8.5097646e7 | 769 | 830864 | 5 | 2.0242e-14 | false | wrong_solution | NaN | 3.7464e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 3.75e-02, above 1e-04 |
| 1.0e8 | NonlinearSolve | 4.7060525e8 | 7234 | 49143952 | 191 | 5.3611e-26 | true | ok | NaN | 3.6721e-10 | StalledSuccess |
| 1.0e8 | Optim | 6.8453955e6 | 268 | 2524816 | 5 | 1.9047e-14 | false | wrong_solution | NaN | 3.1365e-02 | converged; claimed convergence and the cost test passes, but the solution error is 3.14e-02, above 1e-04 |
| 1.0e8 | SecondOrderOptimization | 5.344146e6 | 21020 | 2654192 | 3 | 6.5483e-26 | true | ok | NaN | 2.6222e-10 | grad\_tol |
| 1.0e9 | CaNNOLeS | 1.58545417e8 | 343 | 5876720 | 18 | 7.8590e-12 | false | wrong_solution | NaN | 4.2400e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 4.24e-02, above 1e-04 |
| 1.0e9 | Ipopt | 5.0258542e7 | 451 | 208400 | 3 | 5.6736e-26 | true | ok | NaN | 3.2724e-09 | first\_order |
| 1.0e9 | JSOSolvers | 7.57410083e8 | 7815 | 8735344 | 13 | 1.2636e-09 | false | above_reference | NaN | 7.6969e-02 | first\_order; claimed convergence at cost 1.263592e-09, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e9 | LeastSquaresOptim | 5.625979e6 | 105 | 669936 | 4 | 1.4459e-31 | true | ok | NaN | 1.5274e-09 | converged |
| 1.0e9 | MadNLP | 2.710764795e8 | 1198 | 865312 | 16 | 1.4029e-09 | false | above_reference | NaN | 6.5810e-02 | SOLVE\_SUCCEEDED; claimed convergence at cost 1.402928e-09, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e9 | NonlinearSolve | 1.147624458e9 | 16641 | 115319520 | 500 | 1.9331e-21 | false | not_converged | NaN | 2.6629e-03 | MaxIters; cost test passes |
| 1.0e9 | Optim | 2.1257e7 | 692 | 6750832 | 18 | 2.6832e-12 | false | wrong_solution | NaN | 5.3593e-01 | converged; claimed convergence and the cost test passes, but the solution error is 5.36e-01, above 1e-04 |
| 1.0e9 | SecondOrderOptimization | 5.351062e6 | 21020 | 2654192 | 3 | 5.7222e-26 | true | ok | NaN | 2.6948e-09 | grad\_tol |
| 1.0e10 | CaNNOLeS | 1.77304e8 | 357 | 5891376 | 20 | 1.2785e-11 | false | wrong_solution | NaN | 5.7358e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 5.74e-02, above 1e-04 |
| 1.0e10 | Ipopt | 9.4786875e7 | 643 | 280016 | 6 | 3.6722e-12 | false | wrong_solution | NaN | 1.5989e-01 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.60e-01, above 1e-04 |
| 1.0e10 | JSOSolvers | 7.260572295e8 | 7366 | 8230800 | 13 | 1.9710e-09 | false | above_reference | NaN | 1.0667e-01 | first\_order; claimed convergence at cost 1.970971e-09, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e10 | LeastSquaresOptim | 5.661604e6 | 105 | 669936 | 4 | 5.2555e-32 | true | ok | NaN | 4.2296e-08 | converged |
| 1.0e10 | MadNLP | 4.22110459e8 | 1559 | 887712 | 25 | 9.7933e-11 | false | wrong_solution | NaN | 2.2996e-01 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 2.30e-01, above 1e-04 |
| 1.0e10 | NonlinearSolve | 1.153314292e9 | 16651 | 115450816 | 500 | 1.0469e-20 | false | not_converged | NaN | 7.1436e-03 | MaxIters; cost test passes |
| 1.0e10 | Optim | 1.68613335e7 | 507 | 4558832 | 15 | 3.9900e-13 | false | wrong_solution | NaN | 1.9101e-01 | converged; claimed convergence and the cost test passes, but the solution error is 1.91e-01, above 1e-04 |
| 1.0e10 | SecondOrderOptimization | 5.353958e6 | 21020 | 2654192 | 3 | 5.0949e-26 | true | ok | NaN | 1.5205e-08 | grad\_tol |
| 1.0e11 | CaNNOLeS | 2.03564709e8 | 378 | 5913360 | 23 | 2.0540e-11 | false | wrong_solution | NaN | 7.6357e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 7.64e-02, above 1e-04 |
| 1.0e11 | Ipopt | 3.66641083e8 | 1845 | 754672 | 23 | 2.0592e-14 | false | wrong_solution | NaN | 1.1832e+00 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.18e+00, above 1e-04 |
| 1.0e11 | JSOSolvers | 9.10197896e8 | 9046 | 10117392 | 16 | 2.4771e-09 | false | above_reference | NaN | 1.4437e-01 | first\_order; claimed convergence at cost 2.477134e-09, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e11 | LeastSquaresOptim | 5.717937e6 | 105 | 669936 | 4 | 4.7779e-32 | true | ok | NaN | 2.3370e-07 | converged |
| 1.0e11 | MadNLP | 5.6111425e8 | 1916 | 913680 | 33 | 7.4898e-10 | false | above_reference | NaN | 1.2184e-01 | SOLVE\_SUCCEEDED; claimed convergence at cost 7.489768e-10, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e11 | NonlinearSolve | 1.141382166e9 | 16414 | 114142672 | 500 | 1.1826e-20 | false | not_converged | NaN | 1.0570e-02 | MaxIters; cost test passes |
| 1.0e11 | Optim | 1.869775e7 | 608 | 5714832 | 17 | 3.0682e-13 | false | wrong_solution | NaN | 1.8809e-01 | converged; claimed convergence and the cost test passes, but the solution error is 1.88e-01, above 1e-04 |
| 1.0e11 | SecondOrderOptimization | 5.352771e6 | 21020 | 2654192 | 3 | 4.5996e-26 | true | ok | NaN | 1.8264e-07 | grad\_tol |
| 1.0e12 | CaNNOLeS | 2.57478646e8 | 420 | 5957328 | 29 | 3.1017e-11 | false | wrong_solution | NaN | 1.0072e-01 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.01e-01, above 1e-04 |
| 1.0e12 | Ipopt | 3.71117875e8 | 1864 | 766144 | 23 | 5.9893e-15 | false | wrong_solution | NaN | 1.3281e+00 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.33e+00, above 1e-04 |
| 1.0e12 | JSOSolvers | 8.84194146e8 | 8695 | 9722544 | 16 | 4.1829e-09 | false | above_reference | NaN | 2.0822e-01 | first\_order; claimed convergence at cost 4.182909e-09, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e12 | LeastSquaresOptim | 5.7505415e6 | 105 | 669936 | 4 | 1.7374e-29 | true | ok | NaN | 1.0574e-06 | converged |
| 1.0e12 | MadNLP | 6.72543666e8 | 2107 | 934192 | 40 | 7.7450e-10 | false | above_reference | NaN | 1.4122e-01 | SOLVE\_SUCCEEDED; claimed convergence at cost 7.745027e-10, above the reference 0.000000e+00; predicted reduction / cost 1.00e+00 |
| 1.0e12 | NonlinearSolve | 1.153825625e9 | 16674 | 115657872 | 500 | 1.6288e-20 | false | not_converged | NaN | 1.5141e-02 | MaxIters; cost test passes |
| 1.0e12 | Optim | 1.83702085e7 | 632 | 5966448 | 17 | 2.0213e-11 | false | wrong_solution | NaN | 3.1788e+00 | converged; claimed convergence and the cost test passes, but the solution error is 3.18e+00, above 1e-04 |
| 1.0e12 | SecondOrderOptimization | 5.35275e6 | 21020 | 2654192 | 3 | 4.0581e-26 | true | ok | NaN | 1.1567e-06 | grad\_tol |

---

## Recommendation Followed

What each row other than SecondOrderOptimization's ran of the case's recommendation: its package's method for the recommended iterator where it has one, else its nearest, and the package's option for the recommended linear solve where it offers one, else its default.

| Size | Row | Iterator | Linear Solve |
|:---|:---|:---|:---|
| 1.0 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 1.0 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 1.0 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 1.0 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 1.0 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10.0 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 10.0 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 10.0 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 10.0 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 10.0 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 10.0 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 10.0 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 100.0 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 100.0 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 100.0 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 100.0 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 100.0 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 100.0 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 100.0 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1000.0 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1000.0 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1000.0 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 1000.0 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 1000.0 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 1000.0 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 1000.0 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10000.0 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 10000.0 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 10000.0 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 10000.0 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 10000.0 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 10000.0 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 10000.0 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 100000.0 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 100000.0 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 100000.0 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 100000.0 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 100000.0 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 100000.0 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 100000.0 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e6 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e6 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e6 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e6 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.Cholesky() |
| 1.0e6 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | yes: linear\_solver = LapackCPUSolver, lapack\_algorithm = CHOLESKY |
| 1.0e6 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = NormalCholeskyFactorization() |
| 1.0e6 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e7 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e7 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e7 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e7 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.QR() |
| 1.0e7 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 1.0e7 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = QRFactorization() |
| 1.0e7 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e8 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e8 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e8 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e8 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.QR() |
| 1.0e8 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 1.0e8 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = QRFactorization() |
| 1.0e8 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e9 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e9 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e9 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e9 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.QR() |
| 1.0e9 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 1.0e9 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = QRFactorization() |
| 1.0e9 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e10 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e10 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e10 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e10 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.QR() |
| 1.0e10 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 1.0e10 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = QRFactorization() |
| 1.0e10 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e11 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e11 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e11 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e11 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.QR() |
| 1.0e11 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 1.0e11 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = QRFactorization() |
| 1.0e11 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e12 | CaNNOLeS | no: runs method = :Newton\_noFHess: CaNNOLeS has no trust-region method | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e12 | Ipopt | no: Ipopt is an interior-point method with a line search, its one method | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e12 | JSOSolvers | yes: trunk (truncated conjugate-gradient steps) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e12 | LeastSquaresOptim | yes: Dogleg() | yes: LeastSquaresOptim.QR() |
| 1.0e12 | MadNLP | no: MadNLP is an interior-point method with a line search, its one method | no: MadNLP has no QR |
| 1.0e12 | NonlinearSolve | yes: TrustRegion() (dogleg steps) | yes: linsolve = QRFactorization() |
| 1.0e12 | Optim | yes: NewtonTrustRegion() | no: no counterpart: Optim's Newton methods have no linear-solver option |
