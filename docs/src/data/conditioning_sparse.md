# Benchmark Results: Sparse Conditioning Sweep

- **Category**: large_sparse
- **Scaling Metric**: Condition Number κ
- **Optimizer Target Model**: Standalone (Sparse)
- **Derivatives**: autodiff
- **Convergence Criteria**: gtol=1.0e-8, xtol=1.0e-8, ftol=1.0e-8, maxiters=500, maxtime=30.0s; a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most max(reference × (1 + 0.0001), 1.0e-8 × start cost), the reference being the known minimum or else the lowest cost of any row at that size, and, where the problem states its solution, its relative error in the solution is at most 0.0001 (wrong_solution if not); a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below 1.0e-8 × its cost, else above_reference
- **Benchmark Date**: 2026-12-08T09:25:27
- **Host CPU**: apple-m1 (10 cores)
- **OS**: Darwin (arm64-apple-darwin27.2.0)
- **Julia Version**: 1.13.4
- **Threads**: NLLSModel numthreads=8, Julia threads=8, BLAS threads=8
- **Git Commit**: 1dd96bb-dirty
- **Dependency Commits**: BlockLinearSystems f6d1d13, DampedLinearSolve cb402d9, NLLSModel 744a105, OptimizationVariableInterface c2585f4, SecondOrderOptimization 85822ef

---

## Model Evaluation Scaling

| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 10.0 | JuMP | 19958.0 | 2 | 32 | 4.4132875e7 | 5 | 128 |
| 10.0 | NLLSModel (Sparse) | 12125.0 | 1 | 16 | 465542.0 | 1 | 64 |
| 10.0 | Standalone (Sparse) | 103542.0 | 1 | 16 | 1.899208e6 | 25 | 7897712 |
| 30.0 | JuMP | 19709.0 | 2 | 32 | 4.3757291e7 | 5 | 128 |
| 30.0 | NLLSModel (Sparse) | 11833.0 | 1 | 16 | 858792.0 | 1 | 64 |
| 30.0 | Standalone (Sparse) | 103167.0 | 1 | 16 | 2.02675e6 | 25 | 7897712 |
| 100.0 | JuMP | 19542.0 | 2 | 32 | 4.4690959e7 | 5 | 128 |
| 100.0 | NLLSModel (Sparse) | 12125.0 | 1 | 16 | 484834.0 | 1 | 64 |
| 100.0 | Standalone (Sparse) | 104084.0 | 1 | 16 | 1.957041e6 | 25 | 7897712 |
| 300.0 | JuMP | 19417.0 | 2 | 32 | 4.4999417e7 | 5 | 128 |
| 300.0 | NLLSModel (Sparse) | 11917.0 | 1 | 16 | 484708.0 | 1 | 64 |
| 300.0 | Standalone (Sparse) | 150666.0 | 1 | 16 | 1.981416e6 | 25 | 7897712 |
| 1000.0 | JuMP | 19458.0 | 2 | 32 | 4.5541208e7 | 5 | 128 |
| 1000.0 | NLLSModel (Sparse) | 11959.0 | 1 | 16 | 454333.0 | 1 | 64 |
| 1000.0 | Standalone (Sparse) | 103000.0 | 1 | 16 | 1.919e6 | 25 | 7897712 |
| 3000.0 | JuMP | 19792.0 | 2 | 32 | 4.4394875e7 | 5 | 128 |
| 3000.0 | NLLSModel (Sparse) | 11667.0 | 1 | 16 | 475292.0 | 1 | 64 |
| 3000.0 | Standalone (Sparse) | 99833.0 | 1 | 16 | 1.884541e6 | 25 | 7897712 |
| 10000.0 | JuMP | 19625.0 | 2 | 32 | 4.5612875e7 | 5 | 128 |
| 10000.0 | NLLSModel (Sparse) | 12209.0 | 1 | 16 | 780000.0 | 1 | 64 |
| 10000.0 | Standalone (Sparse) | 107375.0 | 1 | 16 | 1.885166e6 | 25 | 7897712 |
| 30000.0 | JuMP | 19625.0 | 2 | 32 | 4.5897917e7 | 5 | 128 |
| 30000.0 | NLLSModel (Sparse) | 11833.0 | 1 | 16 | 559792.0 | 1 | 64 |
| 30000.0 | Standalone (Sparse) | 100667.0 | 1 | 16 | 1.954167e6 | 25 | 7897712 |
| 100000.0 | JuMP | 19667.0 | 2 | 32 | 4.317025e7 | 5 | 128 |
| 100000.0 | NLLSModel (Sparse) | 11958.0 | 1 | 16 | 465500.0 | 1 | 64 |
| 100000.0 | Standalone (Sparse) | 101458.0 | 1 | 16 | 1.870209e6 | 25 | 7897712 |
| 300000.0 | JuMP | 19709.0 | 2 | 32 | 4.3708292e7 | 5 | 128 |
| 300000.0 | NLLSModel (Sparse) | 11875.0 | 1 | 16 | 472916.0 | 1 | 64 |
| 300000.0 | Standalone (Sparse) | 99083.0 | 1 | 16 | 1.9175e6 | 25 | 7897712 |
| 1.0e6 | JuMP | 19709.0 | 2 | 32 | 4.3643625e7 | 5 | 128 |
| 1.0e6 | NLLSModel (Sparse) | 45250.0 | 1 | 16 | 472292.0 | 1 | 64 |
| 1.0e6 | Standalone (Sparse) | 103250.0 | 1 | 16 | 1.889625e6 | 25 | 7897712 |
| 3.0e6 | JuMP | 19958.0 | 2 | 32 | 4.3974e7 | 5 | 128 |
| 3.0e6 | NLLSModel (Sparse) | 11834.0 | 1 | 16 | 457458.0 | 1 | 64 |
| 3.0e6 | Standalone (Sparse) | 103167.0 | 1 | 16 | 1.889041e6 | 25 | 7897712 |
| 1.0e7 | JuMP | 19875.0 | 2 | 32 | 4.46635e7 | 5 | 128 |
| 1.0e7 | NLLSModel (Sparse) | 12166.0 | 1 | 16 | 454708.0 | 1 | 64 |
| 1.0e7 | Standalone (Sparse) | 102625.0 | 1 | 16 | 1.903833e6 | 25 | 7897712 |
| 3.0e7 | JuMP | 19750.0 | 2 | 32 | 4.5552083e7 | 5 | 128 |
| 3.0e7 | NLLSModel (Sparse) | 41500.0 | 1 | 16 | 790542.0 | 1 | 64 |
| 3.0e7 | Standalone (Sparse) | 103167.0 | 1 | 16 | 1.939417e6 | 25 | 7897712 |
| 1.0e8 | JuMP | 19750.0 | 2 | 32 | 4.401675e7 | 5 | 128 |
| 1.0e8 | NLLSModel (Sparse) | 12041.0 | 1 | 16 | 473250.0 | 1 | 64 |
| 1.0e8 | Standalone (Sparse) | 102542.0 | 1 | 16 | 1.898333e6 | 25 | 7897712 |

---

## Recommendations

What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommender's time is not in any row's time.

| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|
| 10.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.0153555 |
| 30.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.015235042 |
| 100.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.015512459 |
| 300.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.015842584 |
| 1000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.01553625 |
| 3000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.0158735 |
| 10000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.015468416 |
| 30000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.015625167 |
| 100000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.015595916 |
| 300000.0 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.015632584 |
| 1.0e6 | hessian | none | sparse | ldl | dogleg | Float64 | F\_wellconditioned, RS\_hessian, RS\_hessian, L\_sparse, I\_dogleg | 0.015499 |
| 3.0e6 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.924611417 |
| 1.0e7 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.337671167 |
| 3.0e7 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.254412917 |
| 1.0e8 | jacobian | none | sparse | qr | dogleg | Float64 | F\_illconditioned, RS\_jacobian, RS\_jacobian, L\_jacobian, I\_dogleg | 0.254088917 |

---

## Optimizer Evaluation Scaling

Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).

| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |
|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|
| 10.0 | CaNNOLeS | 1.46966541e8 | 258 | 41956224 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | first\_order |
| 10.0 | Ipopt | 1.574040292e9 | 479 | 17298528 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | first\_order |
| 10.0 | JSOSolvers (tron) | 2.652078125e9 | 435 | 6606080 | 12 | 3.4156e-16 | true | ok | NaN | 1.2673e-09 | first\_order |
| 10.0 | JSOSolvers (trunk) | 1.805455875e9 | 282 | 4468784 | 11 | 2.2400e-15 | true | ok | NaN | 3.4975e-09 | first\_order |
| 10.0 | LeastSquaresOptim (Dogleg) | 9.7932583e7 | 122 | 3456976 | 8 | 4.1853e-26 | true | ok | NaN | 1.4353e-14 | converged |
| 10.0 | LeastSquaresOptim (LM) | 1.121980415e8 | 203 | 3239264 | 20 | 4.8162e-15 | true | ok | NaN | 5.1809e-09 | converged |
| 10.0 | MadNLP | 2.669234795e8 | 646 | 20090480 | 3 | 2.2497e-17 | true | ok | NaN | 3.6137e-10 | SOLVE\_SUCCEEDED |
| 10.0 | NonlinearSolve (LM) | 3.8257836708e10 | 1222 | 207111984 | 3 | 5.1275e+01 | false | timeout | NaN | 5.4203e-01 | MaxTime |
| 10.0 | NonlinearSolve (TrustRegion) | 2.476679165e8 | 76002 | 143997968 | 16 | 9.6297e-28 | true | ok | NaN | 1.9491e-15 | Success |
| 10.0 | Optim (Newton) | 3.3393792e7 | 442 | 95039584 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | converged |
| 10.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 10.0 | SecondOrderOptimization | 1.568575e7 | 433 | 52057792 | 3 | 1.4881e-20 | true | ok | NaN | 8.5278e-12 | grad\_tol |
| 30.0 | CaNNOLeS | 1.44083583e8 | 258 | 41497472 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | first\_order |
| 30.0 | Ipopt | 1.657745542e9 | 479 | 17298528 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | first\_order |
| 30.0 | JSOSolvers (tron) | 4.935486959e9 | 673 | 6617504 | 13 | 1.2079e-14 | true | ok | NaN | 2.5108e-08 | first\_order |
| 30.0 | JSOSolvers (trunk) | 3.876364833e9 | 504 | 4479440 | 12 | 1.3528e-14 | true | ok | NaN | 2.2748e-08 | first\_order |
| 30.0 | LeastSquaresOptim (Dogleg) | 2.43570521e8 | 128 | 3467824 | 8 | 8.1400e-25 | true | ok | NaN | 1.7747e-13 | converged |
| 30.0 | LeastSquaresOptim (LM) | 2.45495167e8 | 237 | 3264576 | 22 | 1.1700e-13 | true | ok | NaN | 7.7314e-08 | converged |
| 30.0 | MadNLP | 2.76272583e8 | 646 | 20090480 | 3 | 1.7400e-18 | true | ok | NaN | 3.0339e-10 | SOLVE\_SUCCEEDED |
| 30.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 30.0 | NonlinearSolve (TrustRegion) | 3.298785625e8 | 76026 | 144244112 | 17 | 6.6929e-29 | true | ok | NaN | 6.2324e-16 | Success |
| 30.0 | Optim (Newton) | 3.2581917e7 | 414 | 95039136 | 3 | 1.0951e-21 | true | ok | NaN | 7.1313e-12 | converged |
| 30.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 30.0 | SecondOrderOptimization | 2.3058042e7 | 433 | 52057792 | 3 | 1.0951e-21 | true | ok | NaN | 7.1312e-12 | grad\_tol |
| 100.0 | CaNNOLeS | 1.50212666e8 | 258 | 41497472 | 3 | 8.7077e-23 | true | ok | NaN | 6.7524e-12 | first\_order |
| 100.0 | Ipopt | 1.584223916e9 | 479 | 17298528 | 3 | 8.7079e-23 | true | ok | NaN | 6.7523e-12 | first\_order |
| 100.0 | JSOSolvers (tron) | 1.302814425e10 | 1616 | 6662768 | 14 | 2.0915e-14 | true | ok | NaN | 1.0719e-07 | first\_order |
| 100.0 | JSOSolvers (trunk) | 9.244147833e9 | 1060 | 4506128 | 11 | 1.8185e-13 | true | ok | NaN | 2.9311e-07 | first\_order |
| 100.0 | LeastSquaresOptim (Dogleg) | 5.467762085e8 | 142 | 3525392 | 8 | 2.2951e-22 | true | ok | NaN | 1.0786e-11 | converged |
| 100.0 | LeastSquaresOptim (LM) | 5.840905415e8 | 260 | 3316944 | 21 | 2.0198e-12 | true | ok | NaN | 1.0749e-06 | converged |
| 100.0 | MadNLP | 3.02297125e8 | 646 | 20090480 | 3 | 1.3861e-19 | true | ok | NaN | 2.8584e-10 | SOLVE\_SUCCEEDED |
| 100.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 100.0 | NonlinearSolve (TrustRegion) | 2.92168917e8 | 75978 | 136149472 | 16 | 1.6345e-26 | true | ok | NaN | 7.4088e-14 | Success |
| 100.0 | Optim (Newton) | 4.2138791e7 | 414 | 95039136 | 3 | 8.7076e-23 | true | ok | NaN | 6.7523e-12 | converged |
| 100.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 100.0 | SecondOrderOptimization | 1.6070625e7 | 433 | 52057792 | 3 | 8.7078e-23 | true | ok | NaN | 6.7524e-12 | grad\_tol |
| 300.0 | CaNNOLeS | 1.572841875e8 | 258 | 41497472 | 3 | 9.3572e-24 | true | ok | NaN | 6.6523e-12 | first\_order |
| 300.0 | Ipopt | 1.453319125e9 | 479 | 17298528 | 3 | 9.3581e-24 | true | ok | NaN | 6.6524e-12 | first\_order |
| 300.0 | JSOSolvers (tron) | 2.8607398084e10 | 3425 | 6749600 | 17 | 9.7207e-13 | true | ok | NaN | 2.1148e-06 | first\_order |
| 300.0 | JSOSolvers (trunk) | 2.0756457e10 | 2465 | 4573568 | 12 | 2.2449e-12 | true | ok | NaN | 3.3655e-06 | first\_order |
| 300.0 | LeastSquaresOptim (Dogleg) | 1.804409292e9 | 146 | 3623760 | 8 | 2.1497e-19 | true | ok | NaN | 1.0342e-09 | converged |
| 300.0 | LeastSquaresOptim (LM) | 1.235890125e9 | 288 | 3483360 | 21 | 3.0256e-11 | true | ok | NaN | 1.2512e-05 | converged |
| 300.0 | MadNLP | 2.751000205e8 | 646 | 20090480 | 3 | 1.4878e-20 | true | ok | NaN | 2.8103e-10 | SOLVE\_SUCCEEDED |
| 300.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 300.0 | NonlinearSolve (TrustRegion) | 2.412098335e8 | 76002 | 136575840 | 16 | 1.7266e-27 | true | ok | NaN | 7.0352e-14 | Success |
| 300.0 | Optim (Newton) | 3.1441792e7 | 414 | 95039136 | 3 | 9.3571e-24 | true | ok | NaN | 6.6524e-12 | converged |
| 300.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 300.0 | SecondOrderOptimization | 2.1736583e7 | 433 | 52057792 | 3 | 9.3566e-24 | true | ok | NaN | 6.6522e-12 | grad\_tol |
| 1000.0 | CaNNOLeS | 1.4398375e8 | 258 | 41497472 | 3 | 8.3255e-25 | true | ok | NaN | 6.6176e-12 | first\_order |
| 1000.0 | Ipopt | 1.441666125e9 | 479 | 17298528 | 3 | 8.3238e-25 | true | ok | NaN | 6.6173e-12 | first\_order |
| 1000.0 | JSOSolvers (tron) | 3.0127323375e10 | 3688 | 6762224 | 8 | 9.3258e-08 | false | timeout | NaN | 2.3493e-03 | max\_time; cost test passes |
| 1000.0 | JSOSolvers (trunk) | 3.0044214584e10 | 3649 | 4630400 | 10 | 8.7186e-09 | false | timeout | NaN | 6.4926e-04 | max\_time; cost test passes |
| 1000.0 | LeastSquaresOptim (Dogleg) | 2.138133208e9 | 162 | 3908688 | 8 | 1.5122e-16 | true | ok | NaN | 6.8224e-08 | converged |
| 1000.0 | LeastSquaresOptim (LM) | 2.626970375e9 | 279 | 3477872 | 20 | 6.0209e-10 | false | wrong_solution | NaN | 1.8641e-04 | converged; claimed convergence and the cost test passes, but the solution error is 1.86e-04, above 1e-04 |
| 1000.0 | MadNLP | 1.91724167e8 | 638 | 20090320 | 2 | 3.1538e-11 | true | ok | NaN | 4.3114e-05 | SOLVE\_SUCCEEDED |
| 1000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1000.0 | NonlinearSolve (TrustRegion) | 2.966991665e8 | 75978 | 136149472 | 16 | 2.0983e-28 | true | ok | NaN | 7.0077e-14 | Success |
| 1000.0 | Optim (Newton) | 2.12234165e7 | 307 | 68625264 | 2 | 2.5858e-12 | true | ok | NaN | 1.1489e-05 | converged |
| 1000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1000.0 | SecondOrderOptimization | 1.9281104e7 | 433 | 52057792 | 2 | 2.5858e-12 | true | ok | NaN | 1.1489e-05 | grad\_tol |
| 3000.0 | CaNNOLeS | 1.47730375e8 | 258 | 41497472 | 3 | 9.2141e-26 | true | ok | NaN | 6.6012e-12 | first\_order |
| 3000.0 | Ipopt | 1.56544825e9 | 479 | 17298528 | 3 | 9.2221e-26 | true | ok | NaN | 6.6019e-12 | first\_order |
| 3000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3000.0 | LeastSquaresOptim (Dogleg) | 4.363802625e9 | 166 | 4154512 | 8 | 4.0231e-13 | true | ok | NaN | 1.1970e-05 | converged |
| 3000.0 | LeastSquaresOptim (LM) | 5.107158583e9 | 284 | 3862240 | 19 | 7.6653e-09 | false | wrong_solution | NaN | 2.0043e-03 | converged; claimed convergence and the cost test passes, but the solution error is 2.00e-03, above 1e-04 |
| 3000.0 | MadNLP | 1.88666458e8 | 638 | 20090320 | 2 | 3.4976e-12 | true | ok | NaN | 4.3075e-05 | SOLVE\_SUCCEEDED |
| 3000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 3000.0 | NonlinearSolve (TrustRegion) | 2.78255229e8 | 75978 | 136100320 | 15 | 9.1081e-27 | true | ok | NaN | 1.6563e-12 | Success |
| 3000.0 | Optim (Newton) | 2.1372938e7 | 307 | 68625264 | 2 | 2.8663e-13 | true | ok | NaN | 1.1479e-05 | converged |
| 3000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 3000.0 | SecondOrderOptimization | 1.33365835e7 | 433 | 52057792 | 2 | 2.8663e-13 | true | ok | NaN | 1.1479e-05 | grad\_tol |
| 10000.0 | CaNNOLeS | 1.144615e8 | 256 | 41497376 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | first\_order |
| 10000.0 | Ipopt | 1.256645167e9 | 422 | 16771856 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | first\_order |
| 10000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 10000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 10000.0 | LeastSquaresOptim (Dogleg) | 8.080971708e9 | 178 | 4564304 | 8 | 1.5828e-09 | false | wrong_solution | NaN | 2.9657e-03 | converged; claimed convergence and the cost test passes, but the solution error is 2.97e-03, above 1e-04 |
| 10000.0 | LeastSquaresOptim (LM) | 8.272379708e9 | 276 | 4368320 | 18 | 3.7362e-07 | false | wrong_solution | NaN | 4.6664e-02 | converged; claimed convergence and the cost test passes, but the solution error is 4.67e-02, above 1e-04 |
| 10000.0 | MadNLP | 1.89966875e8 | 638 | 20090320 | 2 | 3.1432e-13 | true | ok | NaN | 4.3033e-05 | SOLVE\_SUCCEEDED |
| 10000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 10000.0 | NonlinearSolve (TrustRegion) | 2.592525205e8 | 75978 | 141687264 | 15 | 9.0180e-28 | true | ok | NaN | 1.6501e-12 | Success |
| 10000.0 | Optim (Newton) | 2.1257292e7 | 307 | 68625264 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | converged |
| 10000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 10000.0 | SecondOrderOptimization | 1.3335792e7 | 433 | 52057792 | 2 | 2.5757e-14 | true | ok | NaN | 1.1468e-05 | grad\_tol |
| 30000.0 | CaNNOLeS | 1.10011083e8 | 256 | 43791136 | 2 | 2.8548e-15 | true | ok | NaN | 1.1445e-05 | first\_order |
| 30000.0 | Ipopt | 1.281841167e9 | 422 | 16771856 | 2 | 2.8548e-15 | true | ok | NaN | 1.1445e-05 | first\_order |
| 30000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 30000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 30000.0 | LeastSquaresOptim (Dogleg) | 7.929759625e9 | 171 | 4819456 | 7 | 7.7972e-07 | false | wrong_solution | NaN | 2.0185e-01 | converged; claimed convergence and the cost test passes, but the solution error is 2.02e-01, above 1e-04 |
| 30000.0 | LeastSquaresOptim (LM) | 4.36880625e8 | 133 | 3263136 | 9 | 1.3042e-05 | false | wrong_solution | NaN | 8.1619e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 30000.0 | MadNLP | 1.91563334e8 | 638 | 20090320 | 2 | 3.4829e-14 | true | ok | NaN | 4.2940e-05 | SOLVE\_SUCCEEDED |
| 30000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 30000.0 | NonlinearSolve (TrustRegion) | 2.861521665e8 | 76002 | 143997968 | 15 | 2.1528e-28 | true | ok | NaN | 2.3173e-12 | Success |
| 30000.0 | Optim (Newton) | 2.11825625e7 | 331 | 68625648 | 2 | 2.8546e-15 | true | ok | NaN | 1.1444e-05 | converged |
| 30000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 30000.0 | SecondOrderOptimization | 1.6817583e7 | 433 | 52057792 | 2 | 2.8546e-15 | true | ok | NaN | 1.1444e-05 | grad\_tol |
| 100000.0 | CaNNOLeS | 1.09892917e8 | 256 | 43791136 | 2 | 2.5488e-16 | true | ok | NaN | 1.1365e-05 | first\_order |
| 100000.0 | Ipopt | 1.245541208e9 | 422 | 16771856 | 2 | 2.5488e-16 | true | ok | NaN | 1.1365e-05 | first\_order |
| 100000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 100000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 100000.0 | LeastSquaresOptim (Dogleg) | 1.278603125e9 | 126 | 3550288 | 6 | 1.1771e-06 | false | wrong_solution | NaN | 8.1649e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 100000.0 | LeastSquaresOptim (LM) | 3.84129084e8 | 127 | 3244016 | 9 | 1.1772e-06 | false | wrong_solution | NaN | 8.1649e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 100000.0 | MadNLP | 1.80444542e8 | 638 | 20090320 | 2 | 3.1067e-15 | true | ok | NaN | 4.2636e-05 | SOLVE\_SUCCEEDED |
| 100000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 100000.0 | NonlinearSolve (TrustRegion) | 2.561734375e8 | 76002 | 143997968 | 14 | 1.5956e-26 | true | ok | NaN | 8.0928e-11 | Success |
| 100000.0 | Optim (Newton) | 2.1342687e7 | 331 | 68625648 | 2 | 2.5494e-16 | true | ok | NaN | 1.1366e-05 | converged |
| 100000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 100000.0 | SecondOrderOptimization | 1.6139479e7 | 433 | 52057792 | 2 | 2.5494e-16 | true | ok | NaN | 1.1366e-05 | grad\_tol |
| 300000.0 | CaNNOLeS | 1.100339165e8 | 256 | 43791136 | 2 | 2.7693e-17 | true | ok | NaN | 1.1147e-05 | first\_order |
| 300000.0 | Ipopt | 1.225330208e9 | 422 | 16771856 | 2 | 2.7693e-17 | true | ok | NaN | 1.1147e-05 | first\_order |
| 300000.0 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 300000.0 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 300000.0 | LeastSquaresOptim (Dogleg) | 5.150278335e8 | 118 | 3492816 | 6 | 1.3158e-07 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 300000.0 | LeastSquaresOptim (LM) | 4.36900625e8 | 135 | 3248608 | 10 | 1.3158e-07 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.16e-01, above 1e-04 |
| 300000.0 | MadNLP | 1.87564834e8 | 638 | 20090320 | 2 | 3.3688e-16 | true | ok | NaN | 4.1822e-05 | SOLVE\_SUCCEEDED |
| 300000.0 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 300000.0 | NonlinearSolve (TrustRegion) | 2.636154585e8 | 76002 | 143997968 | 14 | 1.6589e-27 | true | ok | NaN | 7.4350e-11 | Success |
| 300000.0 | Optim (Newton) | 2.1398125e7 | 307 | 68625264 | 2 | 2.7801e-17 | true | ok | NaN | 1.1173e-05 | converged |
| 300000.0 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 300000.0 | SecondOrderOptimization | 1.3521083e7 | 433 | 52057792 | 2 | 2.7802e-17 | true | ok | NaN | 1.1173e-05 | grad\_tol |
| 1.0e6 | CaNNOLeS | 1.13599416e8 | 256 | 43791136 | 2 | 2.3132e-18 | true | ok | NaN | 1.0477e-05 | first\_order |
| 1.0e6 | Ipopt | 1.267995333e9 | 422 | 16771856 | 2 | 2.3133e-18 | true | ok | NaN | 1.0478e-05 | first\_order |
| 1.0e6 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e6 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e6 | LeastSquaresOptim (Dogleg) | 5.81517854e8 | 123 | 3536640 | 7 | 1.2091e-08 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e6 | LeastSquaresOptim (LM) | 5.11700479e8 | 141 | 3284400 | 11 | 1.2091e-08 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e6 | MadNLP | 1.8226575e8 | 638 | 20090320 | 2 | 2.7794e-17 | true | ok | NaN | 3.9234e-05 | SOLVE\_SUCCEEDED |
| 1.0e6 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1.0e6 | NonlinearSolve (TrustRegion) | 2.89806208e8 | 76002 | 146242576 | 14 | 1.6976e-28 | true | ok | NaN | 5.8534e-11 | Success |
| 1.0e6 | Optim (Newton) | 2.1580708e7 | 331 | 68625648 | 2 | 2.3210e-18 | true | ok | NaN | 1.0499e-05 | converged |
| 1.0e6 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1.0e6 | SecondOrderOptimization | 1.3625396e7 | 433 | 52057792 | 2 | 2.3230e-18 | true | ok | NaN | 1.0504e-05 | grad\_tol |
| 3.0e6 | CaNNOLeS | 1.13085875e8 | 256 | 43791136 | 2 | 2.1261e-19 | true | ok | NaN | 9.0489e-06 | first\_order |
| 3.0e6 | Ipopt | 1.257307125e9 | 422 | 16771856 | 2 | 2.1241e-19 | true | ok | NaN | 9.0447e-06 | first\_order |
| 3.0e6 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e6 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e6 | LeastSquaresOptim (Dogleg) | 7.21579021e8 | 123 | 3536640 | 7 | 1.4240e-09 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e6 | LeastSquaresOptim (LM) | 7.227902295e8 | 150 | 3289888 | 12 | 1.4240e-09 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e6 | MadNLP | 1.083397085e8 | 630 | 20090160 | 1 | 1.0469e-12 | false | wrong_solution | NaN | 1.6332e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.63e-02, above 1e-04 |
| 3.0e6 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 3.0e6 | NonlinearSolve (TrustRegion) | 4.797564875e10 | 1322 | 360284704 | 2 | 3.8289e+03 | false | timeout | NaN | 9.8908e-01 | MaxTime |
| 3.0e6 | Optim (Newton) | 1.17488335e7 | 200 | 42211392 | 1 | 1.0214e-12 | false | wrong_solution | NaN | 1.5935e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.59e-02, above 1e-04 |
| 3.0e6 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 3.0e6 | SecondOrderOptimization | 3.20916045e7 | 230 | 47079504 | 1 | 1.0364e-12 | false | wrong_solution | NaN | 1.6170e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.62e-02, above 1e-04 |
| 1.0e7 | CaNNOLeS | 7.7966083e7 | 254 | 41956032 | 1 | 9.0793e-14 | false | wrong_solution | NaN | 1.4401e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e7 | Ipopt | 8.3107775e8 | 365 | 16245184 | 1 | 9.1042e-14 | false | wrong_solution | NaN | 1.4437e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e7 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e7 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e7 | LeastSquaresOptim (Dogleg) | 1.077035708e9 | 123 | 3536640 | 7 | 1.5519e-10 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e7 | LeastSquaresOptim (LM) | 9.44797479e8 | 170 | 3304480 | 14 | 1.5519e-10 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e7 | MadNLP | 1.08716625e8 | 630 | 20090160 | 1 | 8.9273e-14 | false | wrong_solution | NaN | 1.4149e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.41e-02, above 1e-04 |
| 1.0e7 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1.0e7 | NonlinearSolve (TrustRegion) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 3.0e6 |
| 1.0e7 | Optim (Newton) | 1.1774229e7 | 200 | 42211392 | 1 | 9.2898e-14 | false | wrong_solution | NaN | 1.4727e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.47e-02, above 1e-04 |
| 1.0e7 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1.0e7 | SecondOrderOptimization | 2.45055835e7 | 230 | 47079504 | 1 | 9.1040e-14 | false | wrong_solution | NaN | 1.4437e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 3.0e7 | CaNNOLeS | 7.6328875e7 | 254 | 41956032 | 1 | 1.0047e-14 | false | wrong_solution | NaN | 1.1714e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.17e-02, above 1e-04 |
| 3.0e7 | Ipopt | 8.19488958e8 | 365 | 16245184 | 1 | 9.3352e-15 | false | wrong_solution | NaN | 1.0944e-02 | first\_order; claimed convergence and the cost test passes, but the solution error is 1.09e-02, above 1e-04 |
| 3.0e7 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e7 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 3.0e7 | LeastSquaresOptim (Dogleg) | 1.32153975e9 | 125 | 3618592 | 7 | 2.7406e-11 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e7 | LeastSquaresOptim (LM) | 1.24217125e9 | 183 | 3395536 | 15 | 2.7405e-11 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 3.0e7 | MadNLP | 1.06295375e8 | 630 | 20090160 | 1 | 1.1873e-14 | false | wrong_solution | NaN | 1.4751e-02 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 1.48e-02, above 1e-04 |
| 3.0e7 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 3.0e7 | NonlinearSolve (TrustRegion) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 3.0e6 |
| 3.0e7 | Optim (Newton) | 1.18454585e7 | 200 | 42211392 | 1 | 5.1495e-15 | false | wrong_solution | NaN | 3.4344e-03 | converged; claimed convergence and the cost test passes, but the solution error is 3.43e-03, above 1e-04 |
| 3.0e7 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 3.0e7 | SecondOrderOptimization | 2.52979375e7 | 230 | 47079504 | 1 | 9.3351e-15 | false | wrong_solution | NaN | 1.0944e-02 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 1.09e-02, above 1e-04 |
| 1.0e8 | CaNNOLeS | 7.8929041e7 | 254 | 41956032 | 1 | 6.8207e-16 | false | wrong_solution | NaN | 6.5590e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 6.56e-03, above 1e-04 |
| 1.0e8 | Ipopt | 7.336931875e8 | 365 | 16245184 | 1 | 5.8955e-16 | false | wrong_solution | NaN | 5.2870e-03 | first\_order; claimed convergence and the cost test passes, but the solution error is 5.29e-03, above 1e-04 |
| 1.0e8 | JSOSolvers (tron) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e8 | JSOSolvers (trunk) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 1000.0 |
| 1.0e8 | LeastSquaresOptim (Dogleg) | 1.505133333e9 | 127 | 3667776 | 7 | 7.3287e-12 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e8 | LeastSquaresOptim (LM) | 1.153111875e9 | 181 | 3381168 | 15 | 7.3337e-12 | false | wrong_solution | NaN | 8.1650e-01 | converged; claimed convergence and the cost test passes, but the solution error is 8.17e-01, above 1e-04 |
| 1.0e8 | MadNLP | 1.059663335e8 | 630 | 20090160 | 1 | 6.3230e-16 | false | wrong_solution | NaN | 6.4770e-03 | SOLVE\_SUCCEEDED; claimed convergence and the cost test passes, but the solution error is 6.48e-03, above 1e-04 |
| 1.0e8 | NonlinearSolve (LM) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 10.0 |
| 1.0e8 | NonlinearSolve (TrustRegion) | NaN | 0 | 0 | 0 | NaN | false | timeout | NaN | NaN | timed out at size 3.0e6 |
| 1.0e8 | Optim (Newton) | 1.20448955e7 | 220 | 42211712 | 1 | 1.9118e-15 | false | wrong_solution | NaN | 1.4440e-02 | converged; claimed convergence and the cost test passes, but the solution error is 1.44e-02, above 1e-04 |
| 1.0e8 | Optim (NewtonTrustRegion) | NaN | 0 | 0 | 0 | NaN | false | skipped | NaN | NaN | NewtonTrustRegion needs a dense Hessian |
| 1.0e8 | SecondOrderOptimization | 3.3415125e7 | 230 | 47079504 | 1 | 5.8967e-16 | false | wrong_solution | NaN | 5.2870e-03 | grad\_tol; claimed convergence and the cost test passes, but the solution error is 5.29e-03, above 1e-04 |

---

## Linear Solve Followed

What each row other than SecondOrderOptimization's ran of the case's recommended linear solve: the package's option where it offers one, else its default.

| Size | Row | Linear Solve |
|:---|:---|:---|
| 10.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 10.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 10.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 10.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 10.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 10.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 10.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 10.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 10.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 10.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 30.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 30.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 30.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 30.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 30.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 30.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 30.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 30.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 30.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 30.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 30.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 100.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 100.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 100.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 100.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 100.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 100.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 100.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 100.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 100.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 100.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 100.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 300.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 300.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 300.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 300.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 300.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 300.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 300.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 300.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 300.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 300.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 300.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1000.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1000.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1000.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1000.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1000.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 1000.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 1000.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 1000.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 1000.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 1000.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1000.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3000.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 3000.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 3000.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 3000.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 3000.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 3000.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 3000.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 3000.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 3000.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 3000.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3000.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10000.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 10000.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 10000.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 10000.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 10000.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 10000.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 10000.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 10000.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 10000.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 10000.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 10000.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 30000.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 30000.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 30000.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 30000.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 30000.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 30000.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 30000.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 30000.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 30000.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 30000.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 30000.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 100000.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 100000.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 100000.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 100000.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 100000.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 100000.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 100000.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 100000.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 100000.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 100000.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 100000.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 300000.0 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 300000.0 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 300000.0 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 300000.0 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 300000.0 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 300000.0 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 300000.0 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 300000.0 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 300000.0 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 300000.0 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 300000.0 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e6 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e6 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e6 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e6 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e6 | LeastSquaresOptim (Dogleg) | no: no LDLᵀ option |
| 1.0e6 | LeastSquaresOptim (LM) | no: no LDLᵀ option |
| 1.0e6 | MadNLP | no: no sparse LDLᵀ option other than the default |
| 1.0e6 | NonlinearSolve (LM) | no: no LDLᵀ option for a least-squares problem |
| 1.0e6 | NonlinearSolve (TrustRegion) | no: no LDLᵀ option for a least-squares problem |
| 1.0e6 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e6 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3.0e6 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 3.0e6 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 3.0e6 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 3.0e6 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 3.0e6 | LeastSquaresOptim (Dogleg) | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 3.0e6 | LeastSquaresOptim (LM) | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 3.0e6 | MadNLP | no: MadNLP has no QR |
| 3.0e6 | NonlinearSolve (LM) | yes: linsolve = QRFactorization() |
| 3.0e6 | NonlinearSolve (TrustRegion) | yes: linsolve = QRFactorization() |
| 3.0e6 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3.0e6 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e7 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e7 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e7 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e7 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e7 | LeastSquaresOptim (Dogleg) | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 1.0e7 | LeastSquaresOptim (LM) | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 1.0e7 | MadNLP | no: MadNLP has no QR |
| 1.0e7 | NonlinearSolve (LM) | yes: linsolve = QRFactorization() |
| 1.0e7 | NonlinearSolve (TrustRegion) | yes: linsolve = QRFactorization() |
| 1.0e7 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e7 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3.0e7 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 3.0e7 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 3.0e7 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 3.0e7 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 3.0e7 | LeastSquaresOptim (Dogleg) | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 3.0e7 | LeastSquaresOptim (LM) | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 3.0e7 | MadNLP | no: MadNLP has no QR |
| 3.0e7 | NonlinearSolve (LM) | yes: linsolve = QRFactorization() |
| 3.0e7 | NonlinearSolve (TrustRegion) | yes: linsolve = QRFactorization() |
| 3.0e7 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 3.0e7 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e8 | CaNNOLeS | no: no counterpart: CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR |
| 1.0e8 | Ipopt | no: no counterpart: Ipopt runs its bundled MUMPS only |
| 1.0e8 | JSOSolvers (tron) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e8 | JSOSolvers (trunk) | no: no counterpart: trunk and tron are matrix-free |
| 1.0e8 | LeastSquaresOptim (Dogleg) | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 1.0e8 | LeastSquaresOptim (LM) | no: LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian |
| 1.0e8 | MadNLP | no: MadNLP has no QR |
| 1.0e8 | NonlinearSolve (LM) | yes: linsolve = QRFactorization() |
| 1.0e8 | NonlinearSolve (TrustRegion) | yes: linsolve = QRFactorization() |
| 1.0e8 | Optim (Newton) | no: no counterpart: Optim's Newton methods have no linear-solver option |
| 1.0e8 | Optim (NewtonTrustRegion) | no: no counterpart: Optim's Newton methods have no linear-solver option |
