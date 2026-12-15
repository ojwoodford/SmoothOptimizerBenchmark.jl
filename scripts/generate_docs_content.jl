# Script to generate markdown pages for Documenter.jl from benchmark results
using SmoothOptimizerBenchmark
using Printf

function format_time(ns::Float64)
    isnan(ns) && return "FAILED"
    ns < 1e3 && return @sprintf("%.1f ns", ns)
    ns < 1e6 && return @sprintf("%.2f μs", ns / 1e3)
    ns < 1e9 && return @sprintf("%.2f ms", ns / 1e6)
    return @sprintf("%.2f s", ns / 1e9)
end

function format_bytes(bytes::Int)
    bytes < 1024 && return "$(bytes) B"
    bytes < 1024^2 && return @sprintf("%.1f KiB", bytes / 1024)
    return @sprintf("%.1f MiB", bytes / (1024^2))
end

const CANONICAL_PROBLEM_SLUGS = [
    "rosenbrock_sparse",
    "curve_fitting",
    "curve_fitting_robust",
    "polynomial_fitting",
    "conditioning_dense",
    "conditioning_sparse",
    "rosenbrock_dense",
    "multilateration",
    "affine_alignment",
    "pose_chain",
    "ode_bvp",
    "bundle_adjustment",
    "robust_procrustes"
]

function sort_results_canonically(results::Vector{ProblemScalingBenchmarkResult})
    slug_rank(r) = begin
        idx = findfirst(==(problem_slug(r.problem)), CANONICAL_PROBLEM_SLUGS)
        idx === nothing ? 999 : idx
    end
    return sort(results; by = r -> (slug_rank(r), r.problem))
end

function summarize_solvers(res::ProblemScalingBenchmarkResult)
    # The packages of the rows in the results, alphabetically (IND8)
    names = String[n for sr in res.size_results for n in keys(sr.optimizer_results)]
    return join(sort(unique(SmoothOptimizerBenchmark.row_package.(names)); by=lowercase), ", ")
end

# The problem's registered definition, by name (from the code, not from the results)
function registered_problem(problem_name::AbstractString)
    probs = get_all_problems()
    i = findfirst(p -> p.name == problem_name, probs)
    i === nothing && throw(ArgumentError("No registered problem is named $(repr(problem_name))"))
    return probs[i]
end

# The names of a problem's models at its smallest size, as the code builds them (alphabetical, IND8)
problem_models(problem_name::AbstractString) =
    [m.name for m in registered_problem(problem_name).generate_models(first(registered_problem(problem_name).default_sizes))]

# The derivative mode a problem declares (DM12): from its definition, looked up by name among the registered problems,
# not from the results
problem_derivatives(problem_name::AbstractString) = registered_problem(problem_name).derivatives

const DERIV_AUTODIFF = "**Derivatives: automatic.** Every cost of this problem depends on at most $(SmoothOptimizerBenchmark.AUTODIFF_MAX_INPUTS) scalar inputs, so each cost's Jacobian is computed by forward-mode automatic differentiation, with NLLSModel's `computeresjac`."
const DERIV_AUTODIFF_STANDALONE = " The `Standalone` model fills its residual vector and Jacobian by calling that same function for each cost in a plain single-threaded loop, so the NLLSModel and Standalone models evaluate a cost with the same code; what differs between their rows is how the linear system is assembled and how the optimizer uses it."
const DERIV_JUMP = " The mode applies to the NLLSModel and Standalone models. The `JuMP` model, the native model of JSOSolvers, Ipopt, MadNLP and CaNNOLeS, is differentiated by JuMP's own automatic differentiation, exactly and with exact second derivatives, whatever the problem's mode: a native model's derivatives are part of the package under test."
const DERIV_ANALYTIC = "**Derivatives: analytic.** A cost of this problem depends on more than $(SmoothOptimizerBenchmark.AUTODIFF_MAX_INPUTS) scalar inputs, so each cost has a hand-written Jacobian. NLLSModel calls it through `computeresjac`, and the `Standalone` model fills its residual vector and Jacobian by calling the same function for each cost in a plain single-threaded loop, so the NLLSModel and Standalone models evaluate a cost with the same code."

# The paragraph under each problem page's header: what its derivative mode means on that problem, by what its models are
const DERIVATIVES_NOTES = Dict(
    "curve_fitting" => DERIV_AUTODIFF * DERIV_AUTODIFF_STANDALONE * DERIV_JUMP,
    "ode_bvp" => DERIV_AUTODIFF * DERIV_AUTODIFF_STANDALONE * DERIV_JUMP,
    "rosenbrock_dense" => DERIV_AUTODIFF * DERIV_AUTODIFF_STANDALONE * DERIV_JUMP,
    "rosenbrock_sparse" => DERIV_AUTODIFF * DERIV_AUTODIFF_STANDALONE * DERIV_JUMP,
    "pose_chain" => DERIV_AUTODIFF * DERIV_AUTODIFF_STANDALONE * DERIV_JUMP,
    "curve_fitting_robust" => DERIV_AUTODIFF * " The `Standalone (fudged)` model, which LeastSquaresOptim, NonlinearSolve and Optim run on, fills its residual vector and Jacobian by calling that same function for each cost in a plain single-threaded loop, then rewrites each residual and scales its row as described below, so the NLLSModel and Standalone models evaluate a cost with the same code. The mode applies to those two models. The `JuMP (fudged)` model, the same rewritten residuals as JuMP expressions and the native model of JSOSolvers, Ipopt, MadNLP and CaNNOLeS, is differentiated by JuMP's own automatic differentiation, exactly and with exact second derivatives: a native model's derivatives are part of the package under test.",
    "polynomial_fitting" => DERIV_ANALYTIC * DERIV_JUMP,
    "conditioning_dense" => DERIV_ANALYTIC * DERIV_JUMP,
    "conditioning_sparse" => DERIV_AUTODIFF * DERIV_AUTODIFF_STANDALONE * DERIV_JUMP,
    "multilateration" => DERIV_ANALYTIC * DERIV_JUMP,
    "affine_alignment" => DERIV_ANALYTIC * DERIV_JUMP,
    "robust_procrustes" => "**Derivatives: analytic.** Each correspondence's residual depends on the rotation, ``d(d-1)/2`` scalar inputs (more than $(SmoothOptimizerBenchmark.AUTODIFF_MAX_INPUTS) from ``d = 5``), and every model has a hand-written Jacobian. `NLLSModel (ManifoldVar)` computes each correspondence's Jacobian in the orthonormal tangent basis of `Manifolds.jl`, through `computeresjac`; `NLLSModel (Specialized)` does the same for its own rotation type, with a specialized kernel; and the `Manifolds` model's per-correspondence Jacobian blocks, ``-\\mathbf{R}\\,\\mathbf{E}_l \\mathbf{b}_i`` with the products ``\\mathbf{E}_l \\mathbf{b}_i`` precomputed, are hand-written as well (the Manopt row builds the same blocks).",
    "bundle_adjustment" => "**Derivatives: mixed, exempt from the rule.** Each observation depends on a camera and a point, 12 scalar inputs, but this problem is exempt from the rule: its two models are separate formulations of the problem, not two uses of the same per-cost code, so no equivalent pair of rows is being compared. The `NLLSModel` model differentiates each observation automatically (NLLSModel's `computeresjac`); `BundleAdjustmentModels` evaluates its own Jacobian.",
)

# The stopping criteria each package is given (IND5): the benchmark's gradient, step and relative cost-change tolerances
# wherever the package offers them, and what each is called there. A package's own other criteria are at its defaults
const STOPPING_GIVEN = (
    "CaNNOLeS" => ("`atol = gtol`, `rtol = 0`", "—", "—", "Its residual tolerances (`Fatol`, `Frtol`) at their defaults."),
    "Ipopt" => ("`tol`, `dual_inf_tol`", "`tiny_step_tol`", "—", "Ipopt tests the cost change only inside its acceptable test, which is off (`acceptable_iter = 0`): with it on, on the ODE BVP Ipopt stopped after 2 iterations and handed back a point other than the one whose objective it reported; the tiny-step stop counts as converged."),
    "JSOSolvers" => ("`atol = gtol`, `rtol = 0`", "—", "—", ""),
    "LeastSquaresOptim" => ("`g_tol`", "`x_tol`", "`f_tol`", ""),
    "MadNLP" => ("`tol` (KKT residual)", "—", "—", ""),
    "Manopt" => ("`StopWhenGradientNormLess`", "`StopWhenChangeLess`", "—", "Manopt 1.0.1's cost-change criteria are absolute below a cost of 1 (`StopWhenCostChangeLess`, `StopWhenRelativeAPosterioriCostChangeLessOrEqual`), so neither is given."),
    "NonlinearSolve" => ("—", "—", "—", "None of the three: its default termination mode tests the residual norm, and stalls of the residual and of the step against that same tolerance, so it runs on its own defaults."),
    "Optim" => ("`g_abstol`", "`x_abstol`", "`f_reltol`", ""),
    "SecondOrderOptimization" => ("`gtol`", "`dstep`", "`reldcost`", ""),
)
# The criteria a package is given, as one line for a problem page's row table
function stopping_given(package::AbstractString)
    idx = findfirst(p -> first(p) == package, STOPPING_GIVEN)
    idx === nothing && throw(ArgumentError("No stopping criteria are listed for the package $(repr(package))"))
    g, x, f, _ = last(STOPPING_GIVEN[idx])
    given = [name for (name, v) in (("gradient", g), ("step", x), ("relative cost change", f)) if v != "—"]
    return isempty(given) ? "its own defaults" : join(given, ", ")
end

function stopping_table()
    rows = ["| $(pkg) | $(g) | $(x) | $(f) | $(note) |" for (pkg, (g, x, f, note)) in STOPPING_GIVEN]
    return "| Package | Gradient (`gtol`) | Step (`xtol`) | Relative cost change (`ftol`) | Note |\n|:---|:---|:---|:---|:---|\n" * join(rows, "\n")
end

function pairing_table()
    rows = ["| $(pkg) | $(isempty(models) ? "none: the Standalone model" : join(["`$(m)`" for m in models], ", ")) |"
            for (pkg, models) in SmoothOptimizerBenchmark.NATIVE_MODELS]
    return "| Package | Native model (the first that the problem has) |\n|:---|:---|\n" * join(rows, "\n")
end

# `single_threaded`: the same problems run with Julia, NLLSModel and BLAS on one thread, stored in `data/single_threaded/` and
# plotted in `assets/plots/single_threaded/`; each problem page shows them beside the multi-threaded results.
# One trait per problem (`improvements.md` item 30): what each problem sweeps and what it holds fixed, with the
# conditioning measured in the run that made it so (CN14). Not computed from the results: it describes the problems
const HOLDS_FIXED = raw"""
### What each problem holds fixed

Each problem shows how performance changes with one thing, its size (or, for the two conditioning sweeps, the condition number at one size), with its other traits held fixed, conditioning among them; cond(J) is the Jacobian's condition number at the solution, at three of its sizes, as measured on 2026-11-20 (bundle adjustment without its 7 gauge directions, robust Procrustes with the kernel's weights).

| Problem | What is swept | What stays fixed | cond(J) at the sizes checked |
|:---|:---|:---|:---|
| Sparse Multi-dimensional Rosenbrock | variables ``n`` | each unknown coupled to its neighbour; the start, 0.5 | 3.16, 3.16, 3.16 (``n`` = 100, 500, 1000) |
| Exponential Curve Fitting | data points ``m`` | 3 unknowns; the model and the noise | 10.5, 10.8, 10.8 (``m`` = 64, 1024, 65536) |
| Robust Exponential Curve Fitting | data points ``m`` | 3 unknowns; 30 % outliers; the Huber kernel | 10.6, 10.9, 10.8 (``m`` = 64, 1024, 65536) |
| Ill-Conditioned Polynomial Fitting | coefficients ``n`` | ``4 \times 10^9`` at the start and within a factor 1.22 everywhere, by a Chebyshev basis stretched at each ``n``; 8 points per coefficient; the mild response ``\psi`` | ``4.0 \times 10^9`` at the start and 3.97 to ``3.99 \times 10^9`` at the solution, at all ten sizes (measured 2026-11-29) |
| Dense Conditioning Sweep | condition number ``\kappa``, 1 to ``10^{12}`` | 100 unknowns, 400 residuals; the nonlinearity; the solution | ``\kappa`` (1.04 at ``\kappa = 1``) |
| Sparse Conditioning Sweep | condition number ``\kappa``, 10 to ``10^8`` | 32768 unknowns, tridiagonal; the nonlinearity; the solution | ``\kappa/1.18`` to ``\kappa/1.14`` |
| Dense Multi-dimensional Rosenbrock | dimension ``n`` | every pair coupled; the start, 0.5 | 2.12, 3.82, 4.86 (``n`` = 2, 8, 32) |
| Multilateration | dimension ``d`` | ``4d`` anchors at distance 4; the noise | 1.17, 1.75, 2.58 (``d`` = 2, 7, 16) |
| Dense Affine Alignment | dimension ``n`` | sources at ``\pm\sqrt{n}`` on each axis, targets on a sphere of radius ``3\sqrt{n}``; the start's distance from the solution | 2.08, 3.20, 7.42 (``n`` = 2, 8, 32): grows about as ``\sqrt{n}`` |
| Nonlinear 3D Pose Chain | poses ``N`` | links, a loop closure every 10 poses, the self-term | 17.0, 21.4, 22.2 (``N`` = 50, 200, 400) |
| 1D ODE Boundary Value Problem | grid points ``N`` | the spacing, 0.1; the reaction term | 112, 156, 157 (``N`` = 32, 256, 2048) |
| Sparse Bundle Adjustment | cameras ``N_{cam}`` | a ring of cameras around a ball of points; focal length 1; each point seen by half the cameras | 856, 398, 275 (``N_{cam}`` = 4, 16, 32) |
| Robust Procrustes on SO(d) | dimension ``d`` | random unit points, spread in every direction; one outlier in about ten | 1.43, 1.99, 1.72 (``d`` = 3, 8, 20) |
"""

# The overview page's table of speed scores (maintainer, 2026-12-15): a row per size-scaling problem, a column per
# package, each cell its single-threaded and multi-threaded scores (`speed_scores`), a hyphen for a missing one, the
# lowest of a row's scores at a thread count and those within 10% of it in bold. Internal
function speed_score_table(results, single_threaded=ProblemScalingBenchmarkResult[])
    rs = filter(r -> !SmoothOptimizerBenchmark.is_conditioning_sweep(r), results)
    # a row on a fudged model (robust curve fitting) is its package's row
    pkg(n) = replace(n, " (fudged)" => "")
    table_scores(r) = Dict(pkg(n) => sc for (n, sc) in SmoothOptimizerBenchmark.speed_scores(r))
    mt = Dict(r.problem => table_scores(r) for r in rs)
    st = Dict(r.problem => table_scores(r) for r in single_threaded)
    pkgs = sort(unique(pkg(n) for r in rs for sr in r.size_results for n in keys(sr.optimizer_results)))
    # underlined (strong, styled by docs/src/assets/custom.css): in each problem row and each table, the lowest score and those within 10% of it
    near_best(scores, sc) = !isempty(scores) && sc <= 1.1 * minimum(values(scores))
    one(scores, sc) = sc === nothing ? "-" :
        (f = SmoothOptimizerBenchmark.format_speed_score(sc); near_best(scores, sc) ? "**$(f)**" : f)
    # single-threaded first; no-break spaces keep the cell on one line
    cell(prob, p) = (sts = get(st, prob, Dict{String, Float64}()); a = get(mt[prob], p, nothing); b = get(sts, p, nothing);
                     a === nothing && b === nothing ? "-" : "$(one(sts, b))\u00a0/\u00a0$(one(mt[prob], a))")
    rows = ["| [$(r.problem)](problems/$(problem_slug(r.problem)).md) | " *
            join([cell(r.problem, p) for p in pkgs], " | ") * " |" for r in rs]
    return """
This table is the benchmark's headline result: it summarizes the whole benchmark in one place. For each problem that is
run at a range of sizes, it shows how many times slower each package is than the fastest package on that problem,
averaged over the sizes, both when run on a single thread and when run on several. The problem pages, their plots and
raw data give the detail behind each score. The table is generated from the data files, with the plots and pages, every time they are regenerated.

Each package's speed scores on each size-scaling problem, as *single-threaded / multi-threaded*, to two significant figures. A solver's speed score
is the geometric mean, over all sizes, of its time over the fastest `ok` time at that size, for the solvers `ok` at
every size. Values therefore indicate how many times slower that method is than the fastest, and a value of 1 means
fastest at every size. A hyphen marks a missing score: the package does not converge (`ok`) at every size, or it does not
run on the problem.
Underlined, for each problem and each thread count: the lowest score and those within 10% of it. The conditioning
sweeps, whose size is fixed, have no score.

| Problem | $(join(pkgs, " | ")) |
|:---|$(join(fill(":---:", length(pkgs)), "|"))|
$(join(rows, "\n"))"""
end

function generate_docs_markdown(results::Vector{ProblemScalingBenchmarkResult}; single_threaded::Vector{ProblemScalingBenchmarkResult}=ProblemScalingBenchmarkResult[], docs_dir=DEFAULT_DOCS_DIR)
    mkpath(joinpath(docs_dir, "problems"))
    mkpath(joinpath(docs_dir, "assets", "plots"))
    mkpath(joinpath(docs_dir, "data"))

    ordered_results = sort_results_canonically(results)

    suite_rows = String[]
    for res in ordered_results
        slug = problem_slug(res.problem)
        n_sz = length(res.sizes)
        sz_range = isempty(res.sizes) ? "-" : "$(first(res.sizes)) … $(last(res.sizes))"
        target_m = isempty(res.size_results) ? "Standard" : first(res.size_results).target_model
        solvers_str = summarize_solvers(res)
        models_str = join(["`$(m)`" for m in problem_models(res.problem)], ", ")
        push!(suite_rows, "| [$(res.problem)](problems/$(slug).md) | `$(res.category)` | $(res.size_metric_name) | $(n_sz) sizes ($(sz_range)) | $(models_str) | `$(target_m)` | $(problem_derivatives(res.problem)) | $(solvers_str) |")
    end
    suite_table = join(suite_rows, "\n")

    speed_table = speed_score_table(ordered_results, single_threaded)

    # 1. Generate index.md
    index_md = """
# SmoothOptimizerBenchmark.jl

**SmoothOptimizerBenchmark.jl** provides systematic, reproducible, multi-scale performance benchmarking across smooth second-order, nonlinear least-squares, and Riemannian manifold optimization packages in Julia:

- **`CaNNOLeS.jl`**: Constrained and nonlinear least-squares solver exploiting equality-constrained KKT structure.
- **`Ipopt.jl`**: Primal-dual interior-point nonlinear programming solver via `NLPModelsIpopt`.
- **`JSOSolvers.jl`**: The matrix-free trust-region solver `trunk` via `NLPModels`.
- **`LeastSquaresOptim.jl`**: Levenberg-Marquardt and Dogleg algorithms for nonlinear least squares.
- **`MadNLP.jl`**: Pure-Julia filter line-search interior-point solver via `NLPModels`.
- **`Manopt.jl`**: Riemannian Levenberg-Marquardt optimization on matrix manifolds (`Manifolds.jl`).
- **`NonlinearSolve.jl`**: SciML nonlinear least-squares solvers (`LevenbergMarquardt`, `TrustRegion` with dogleg steps).
- **`Optim.jl`**: Trust-Region Newton (`NewtonTrustRegion`), or Line-Search Newton (`Newton`) on a sparse Hessian.
- **`SecondOrderOptimization.jl`**: Levenberg-Marquardt and Dogleg trust-region algorithms with zero-allocation static, dense, and sparse linear system solvers.

What each package supports (variables, derivatives, robust kernels, constraints, steps, linear solvers), and how each model in the benchmark reaches each optimizer, is on the [Package Features](features.md) page. It explains why a package is absent from a problem's table.

---

## Speed Scores: the Headline Result

$(speed_table)

---

## Benchmarking Methodology

### Two-Phase Decoupled Architecture
To separate modeling overhead from solver algorithm efficiency, every problem is benchmarked in two phases:

1. **Phase 1 — Model Evaluation Scaling**:
   Benchmarks pure **Cost Evaluation** (\$f(x) = \\frac{1}{2}\\|r(x)\\|_2^2\$) and **Cost + Linear System Assembly** (\$g = J^T r\$ and \$H = J^T J\$ or exact Hessian) across the problem's model representations (`BundleAdjustmentModels`, `JuMP`, `Manifolds`, `NLLSModel` and the `Standalone` `LeastSquaresProblem`).
2. **Phase 2 — Optimizer Scaling**:
   Each optimizer runs on its package's native model, and on the problem's `Standalone` model if its package has none or the problem has none of them. A row's package is the part of its name before " (". The native models, in order of preference:

$(pairing_table())

   So each row measures a package end to end on its own model, with the stopping criteria below, `maxiters = $(DEFAULT_MAXITERS)` and `maxtime = $(DEFAULT_MAXTIME)s`. Each problem page links, at its foot, to a page of how its rows were run: what the recommender returned at each case, and a table of the rows with the model each runs on, its stopping criteria and whether it follows the recommendation. Each package has one row per problem. SecondOrderOptimization's runs, at each size (or condition number), exactly what NLLSModel's `recommendoptimizer` returned for that case (iterator, linear solver, formulation, reduction, storage and precision), computed before the timing runs and pinned (`data/pinned_recommendations.toml`), so that every run times the same configurations. The other rows follow its iterator, running their package's matching method (a dogleg or other trust region, or Levenberg–Marquardt) or else its nearest, and its linear solve where their package offers it as an option on the model it is given (QR of the Jacobian, Cholesky, LDLᵀ), and otherwise run their defaults; the [Package Features](features.md) page has the mapping, and each problem's page of how its rows were run says which rows follow. The benchmark chooses no configuration itself, and the recommender's own time is reported beside the rows, not inside them.
   - **Stopping criteria.** Every optimizer is given the benchmark's gradient, step and relative cost-change tolerances (`gtol = $(DEFAULT_GTOL)`, `xtol = $(DEFAULT_XTOL)`, `ftol = $(DEFAULT_FTOL)`) wherever it offers that criterion; where it does not, it runs with what it has. The definitions differ between packages (norms, absolute or relative):

$(stopping_table())

   - A row that ends `timeout` at one size is not run at the larger sizes of that table: it is recorded `timeout` there, "timed out at size N". There are no size limits otherwise.
   - Every concrete `(optimizer, model-type)` specialization is pre-warmed prior to timing so LLVM JIT compilation is excluded.
   - Every row's final cost is evaluated by the harness at the point the solver returned, not taken from the solver. A row's status is decided by the harness too: `ok` when the solver reports convergence **and** the final cost is at most ``\\max(c_{\\text{ref}}(1 + 10^{-4}),\\ 10^{-8} c_0)``, with ``c_0`` the row's start cost and ``c_{\\text{ref}}`` the problem's known minimum at that size (0 for affine alignment, both Rosenbrocks, the ODE BVP, bundle adjustment and the two conditioning sweeps; the extended-precision minimum for the polynomial fit), or else the lowest final cost of any row at that size in the same table; and, where the problem states its solution (the two conditioning sweeps), when the relative error in the solution ``\\lVert \\mathbf{x} - \\mathbf{x}^* \\rVert / \\lVert \\mathbf{x}^* \\rVert`` is at most ``10^{-4}``. A row that passes the cost test with a larger error is `wrong_solution`: the cost cannot tell its point from the solution. A row whose solver claims convergence but fails the cost test is `local_minimum` if the cost reduction the Gauss–Newton model predicts from its point is below ``10^{-8}`` × its cost (a minimum of the Gauss–Newton model: a saddle of the true cost would pass), and `above_reference` otherwise. Rows that stop on the iteration or time limit or stall are `not_converged` or `timeout` (the message says when the cost test passes anyway).
   - Only `ok` rows are plotted (`converged = true` in the raw data tables); every other status is omitted (`NaN`) from the runtime plots, `local_minimum` included, since its time is the time to a different optimum. The conditioning sweeps' solution-error and iteration plots draw `wrong_solution` rows as well, since their error is what those plots show. The conditioning sweeps have no model-evaluation or runtime plots: their size is fixed, so those would show flat lines and times that follow the iteration counts; their pages show the error in the solution and the iterations instead, and their times are in the data tables.
   - Results stream line-by-line directly to Markdown tables in `docs/src/data/` as each model and optimizer measurement completes.

### Derivatives
Each problem has one derivative mode, which its NLLSModel and Standalone models follow, and which its page states. A problem is **automatic** when every cost depends on at most $(SmoothOptimizerBenchmark.AUTODIFF_MAX_INPUTS) scalar inputs at every size: each cost's Jacobian is then computed by NLLSModel's forward-mode automatic differentiation. Otherwise it is **analytic**, and each cost has a hand-written Jacobian. Either way the `Standalone` model fills its residuals and Jacobian by calling the same per-cost functions in a plain single-threaded loop, so their rows differ by how the linear system is assembled and how it is solved, not by how a cost is differentiated; bundle adjustment, whose two models are separate formulations, is exempt (**mixed**). A package's native model differentiates itself, as part of the package under test: JuMP its own expressions, exactly and with exact second derivatives, on every problem, the analytic ones included; `BundleAdjustmentModels` its own Jacobian; the `Manifolds` model its hand-written blocks.

### Multi-Threaded and Single-Threaded Tables
Every problem but the two conditioning sweeps is run twice. The **multi-threaded** table runs Julia, NLLSModel and BLAS on the thread counts in its data
file's header, BLAS at its own default; the **single-threaded** table runs Julia, NLLSModel and BLAS on one thread
(Julia started with `-t 1`, and `set_benchmark_threads!(numthreads = 1, blas_threads = 1)`), so no package can thread,
and is stored separately, in `docs/src/data/single_threaded/`. Each problem's table is run in its own Julia process.
Each problem page shows both. The conditioning sweeps are run multi-threaded only: their pages show the error in the
solution and the iterations, which do not depend on the thread count.

---

## Benchmark Problem Suite

| Problem | Category | Scaling Metric | Sizes Tested | Models | Baseline Model | Derivatives | Tested Solver Packages |
|:---|:---|:---|:---|:---|:---|:---|:---|
$(suite_table)

$(HOLDS_FIXED)
"""
    open(joinpath(docs_dir, "index.md"), "w") do io
        write(io, index_md)
    end

    # The features page's section on following the recommendation, from the mapping (M1)
    write_following_section(joinpath(docs_dir, "features.md"))

    # 2. Generate per-problem pages, and each problem's page of how its rows were run
    for res in ordered_results
        # A conditioning sweep shows no times, so it has no single-threaded table (the run script runs none)
        st_idx = SmoothOptimizerBenchmark.is_conditioning_sweep(res) ? nothing : findfirst(r -> r.problem == res.problem, single_threaded)
        write_problem_pages(res, problem_slug(res.problem); single_threaded = st_idx === nothing ? nothing : single_threaded[st_idx], docs_dir)
    end
end

# On the robust curve-fitting pages (maintainer, 2026-12-15): footnote `ref` on every "(fudged)" in each section but
# the one that explains fudging, the footnote saying briefly why and linking to `link`, that section. Internal
function footnote_fudged(md::AbstractString, ref::AbstractString, link::AbstractString)
    explain = "## How each row gets the robust cost"
    sections = split(md, r"(?m)^(?=## )")
    used = false
    out = map(sections) do sec
        startswith(sec, explain) && return sec
        occursin("(fudged)", sec) || return sec
        used = true
        return replace(sec, r"\(fudged\)`?" => m -> m * "[^$(ref)]")
    end
    used || return md
    note = "[^$(ref)]: A fudged model rewrites each residual so that the sum of the residuals' squares is the robust cost, for solvers that do not support robust costs and assume the cost is a sum of squared residuals. See [How each row gets the robust cost]($(link)).\n"
    body = join(out)
    # listed before the page's other footnotes, so the footnotes are listed in number order
    m = match(r"(?m)^\[\^[^\]]+\]:", body)
    m === nothing && return rstrip(body) * "\n\n" * note
    return body[1:prevind(body, m.offset)] * note * "\n" * body[m.offset:end]
end

# A problem's two pages (PG1): `problems/<slug>.md` and `setup/<slug>.md` under `docs_dir`, which link to each other.
# Returns their paths
function write_problem_pages(res::ProblemScalingBenchmarkResult, slug::AbstractString; single_threaded=nothing, docs_dir=DEFAULT_DOCS_DIR)
    paths = (joinpath(docs_dir, "problems", "$(slug).md"), joinpath(docs_dir, "setup", "$(slug).md"))
    mkpath.(dirname.(paths))
    problem_md = generate_problem_markdown(res, String(slug); single_threaded)
    setup_md = setup_page_markdown(res, slug; single_threaded)
    if slug == "curve_fitting_robust"
        # the fudged footnote comes first on the page, so it is [1] and the speed score's is [2]
        problem_md = footnote_fudged(replace(problem_md, "[^1]" => "[^2]"), "1", "#How-each-row-gets-the-robust-cost")
        setup_md = footnote_fudged(setup_md, "1", "../problems/$(slug).md#How-each-row-gets-the-robust-cost")
    end
    write(paths[1], problem_md)
    write(paths[2], setup_md)
    return paths
end

# The page of how a problem's rows were run (PG1), `docs/src/setup/<slug>.md`: a link back to the problem page, what the
# recommender returned, then which model each row runs on and how it stops. Documenter builds it, as it does the raw-data
# pages, but it is not in `docs/make.jl`'s `pages` list, so not in the sidebar: the foot of the problem page links to it
function setup_page_markdown(res::ProblemScalingBenchmarkResult, slug::AbstractString; single_threaded=nothing)
    return """
# $(res.problem): how the rows were run

Back to the problem page: [$(res.problem)](../problems/$(slug).md).

---

$(recommendations_section(res, single_threaded))
$(rows_section(res.problem, slug; tables = single_threaded === nothing ? [res] : [res, single_threaded]))"""
end

# Sizes at which a model is not built (decision 18), with the reason, per problem
const UNBUILT_NOTES = Dict(
    "affine_alignment" => "The `JuMP` model is built up to ``n = $(SmoothOptimizerBenchmark.AFFINE_JUMP_MAX_N)`` and not above: its build took 16 s at ``n = 12``, 189 s at ``n = 16`` and over 300 s at ``n = 20`` (measured 2026-11-19), so at ``n = 20`` and above the rows that run on it (CaNNOLeS, Ipopt, JSOSolvers, MadNLP) are `skipped`, with that reason in the data.")

"""
    rows_section(problem_name, slug; tables) -> String

The section of a problem's page of how its rows were run (PG1) that says which model each row runs on (the pairing, IND1) and which stopping criteria
its package is given (IND5), from the problem's own definition at its smallest size, and how the SecondOrderOptimization
row is configured (D1). The columns "Follows the recommended iterator" and "Follows the recommended linear solve" are read
from the data files of `tables` (the multi-threaded and single-threaded results; `follows_iterator_cell`, `follows_cell`).
"""
function rows_section(problem_name::AbstractString, slug::AbstractString; tables=ProblemScalingBenchmarkResult[])
    prob = registered_problem(problem_name)
    models = prob.generate_models(first(prob.default_sizes))
    rows = map(prob.compatible_optimizers) do o
        m = SmoothOptimizerBenchmark.resolve_optimizer_model(o, models)
        "| `$(o.name)` | `$(m.name)` | $(stopping_given(SmoothOptimizerBenchmark.row_package(o.name))) | $(follows_iterator_cell(o.name, tables)) | $(follows_cell(o.name, tables)) |"
    end
    every = SmoothOptimizerBenchmark.is_conditioning_sweep(prob) ? "condition number" : "size"
    soo_line = "The `SecondOrderOptimization` row runs, at each $(every), exactly what NLLSModel's `recommendoptimizer` " *
        "returned for that case, on the model above, with the table's thread count, computed before the timing runs and pinned " *
        "(`data/pinned_recommendations.toml`); nothing is fixed in the problem's code."
    unbuilt = haskey(UNBUILT_NOTES, slug) ? "\n\n" * UNBUILT_NOTES[slug] : ""
    return """
## Which model each row runs on, and how it stops

Each row runs on its package's native model, or on the `Standalone` model if its package has none here (see the [overview](../index.md)). The criteria are the benchmark's gradient, step and relative cost-change tolerances, as far as the package offers them; the overview's table says what each is called in each package.

| Row | Model | Stopping criteria given | Follows the recommended iterator | Follows the recommended linear solve |
|:---|:---|:---|:---|:---|
$(join(rows, "\n"))

$(soo_line)$(unbuilt)

---
"""
end


# The column "Follows the recommended linear solve" of a row (M2), from the data files' "Recommendation Followed" sections:
# "yes" where the row followed at every size of every table, "no: <why>" where at none, else "partly", with the sizes at
# which it ran its default and why. The SecondOrderOptimization row runs the recommendation itself
follows_cell(row::AbstractString, tables) = follows_summary(row, tables, :followed, "its default")

# The column "Follows the recommended iterator" of a row (I1), from the same sections: "yes: <method>" where the row ran
# the recommended iterator at every size of every table, "no: runs <method>: <why>" where at none, else "partly"
follows_iterator_cell(row::AbstractString, tables) = follows_summary(row, tables, :followed_iterators, "another method")

function follows_summary(row::AbstractString, tables, field::Symbol, other::AbstractString)
    SmoothOptimizerBenchmark.row_package(row) == "SecondOrderOptimization" && return "yes: it runs the recommendation"
    entries = [(t, sz, v) for t in tables for ((sz, r), v) in getfield(t, field) if r == row]
    isempty(entries) && return "not recorded in this data file"
    no = filter(e -> startswith(e[3], "no: "), entries)
    yeses = unique(replace(e[3], r"^yes: " => "") for e in entries if startswith(e[3], "yes: "))
    isempty(no) && return "yes: " * join(yeses, "; ")
    whys = unique(replace(e[3], r"^no: " => "") for e in no)
    length(no) == length(entries) && return "no: " * join(whys, "; ")
    at = join(unique(string(e[2]) for e in sort(no; by=e -> string(e[2]))), ", ")
    return "partly: $(join(yeses, "; ")), and $(other) at $(at) ($(join(whys, "; ")))"
end

# A recommendation in a few words, for a page
rec_words(r) = "`$(r.iterator)` · `$(r.formulation)` · `$(r.reduction)` · `$(r.storage)` · `$(r.linsolver)` · `$(r.precision)`"

# The section of a problem's page of how its rows were run (PG1) with what the recommender returned at each case of each
# table (M2, S2); the rows section follows it
function recommendations_section(res::ProblemScalingBenchmarkResult, single_threaded)
    tables = single_threaded === nothing ? [("Multi-threaded", res)] : [("Multi-threaded", res), ("Single-threaded", single_threaded)]
    has_any = any(t -> !isempty(t[2].recommendations) || !isempty(t[2].recommendation_errors), tables)
    head = """
## What the recommender returned

At each case the `SecondOrderOptimization` row runs the configuration NLLSModel's `recommendoptimizer` returned for it, on the model that row runs on and with the table's thread count; the other rows follow its iterator and its linear solve where their package offers them (the columns "Follows the recommended iterator" and "Follows the recommended linear solve" below). The benchmark chooses nothing itself. The recommender's answer depends on timings it takes, so it can differ between the two tables and between runs; the recommendations are therefore computed once, before the timing runs (`scripts/pin_recommendations.jl`), and pinned in `data/pinned_recommendations.toml`, so that every run times the same configurations. The recommender's own time, below, is from that computation and is not in any row's time. This is what each case ran.
"""
    has_any || return head * "\nThis data file was written before the recommendations were recorded.\n\n---\n"
    sizes = res.sizes
    hdr = "| $(res.size_metric_name) |" * join([" $(n): iterator · formulation · reduction · storage · linear solver · precision | $(n): seconds |" for (n, _) in tables])
    sep = "|:---|" * join([":---|---:|" for _ in tables])
    cell(t, sz) = haskey(t.recommendations, sz) ? "$(rec_words(t.recommendations[sz])) | $(@sprintf("%.3g", t.recommendations[sz].seconds))" :
        haskey(t.recommendation_errors, sz) ? "none: $(t.recommendation_errors[sz]) | " : "not recorded | "
    lines = ["| $(sz) | " * join([cell(t, sz) for (_, t) in tables], " | ") * " |" for sz in sizes]
    differ = [sz for sz in sizes if length(tables) == 2 && all(t -> haskey(t[2].recommendations, sz), tables) &&
        SmoothOptimizerBenchmark.recommendation_settings(tables[1][2].recommendations[sz]) != SmoothOptimizerBenchmark.recommendation_settings(tables[2][2].recommendations[sz])]
    note = isempty(differ) ? "" : "\nThe two tables' recommendations differ at $(join(string.(differ), ", ")).\n"
    return head * "\n" * hdr * "\n" * sep * "\n" * join(lines, "\n") * "\n" * note * "\nOnly `SecondOrderOptimization` can follow a `Float32` recommendation: no other package offers single precision as an option on the model it is given.\n\n---\n"
end


# The section of docs/src/features.md that says which option each package's row runs to follow a recommended linear solve
# (M1, M2), generated from `follow` on the smallest dense and sparse Rosenbrock models (M0's), between two markers
# (in `@raw html` blocks: Documenter renders a bare HTML comment in Markdown as text)
const FOLLOWING_BEGIN = "```@raw html\n<!-- following: generated by scripts/generate_docs_content.jl -->\n```"
const FOLLOWING_END = "```@raw html\n<!-- following: end -->\n```"
function following_section()
    SB = SmoothOptimizerBenchmark
    sa(p) = only(filter(m -> startswith(m.name, "Standalone"), p.generate_models(last(filter(n -> n > 16, p.default_sizes)))))
    dense, sparse = sa(create_rosenbrock_dense_problem()), sa(create_rosenbrock_sparse_problem())
    rec(f, l, st) = SB.CaseRecommendation(f, :none, st, l, :levenbergmarquardt, Float64, Symbol[], 0.0)
    cases = (("QR of `J`", :jacobian, :qr), ("Cholesky (Hessian, or `JᵀJ` from `J`)", :hessian, :cholesky), ("LDLᵀ", :hessian, :ldl))
    pkgs = ("CaNNOLeS", "Ipopt", "JSOSolvers", "LeastSquaresOptim", "MadNLP", "Manopt", "NonlinearSolve", "Optim")
    rows = String[]
    for (label, f, l) in cases, (kind, m) in (("dense", dense), ("sparse", sparse))
        push!(rows, "| $(label), $(kind) | " * join([replace(SB.follow_cell(p, m, rec(f, l, Symbol(kind))), "|" => "/") for p in pkgs], " | ") * " |")
    end
    irec(it) = SB.CaseRecommendation(:jacobian, :none, :dense, :qr, it, Float64, Symbol[], 0.0)
    irows = String[]
    for (label, it) in (("Dogleg (`:dogleg`)", :dogleg), ("Levenberg–Marquardt (`:levenbergmarquardt`)", :levenbergmarquardt)), (kind, m) in (("dense", dense), ("sparse", sparse))
        push!(irows, "| $(label), $(kind) | " * join([replace(SB.follow_iterator_cell(p, m, irec(it)), "|" => "/") for p in pkgs], " | ") * " |")
    end
    return """
$(FOLLOWING_BEGIN)
## Following the recommendation

On every problem the `SecondOrderOptimization` row runs what NLLSModel's `recommendoptimizer` returned for the case, computed before the timing runs and pinned (`data/pinned_recommendations.toml`). Every other package has one row, which follows the recommended iterator and the recommended linear solve where its package offers them as options on the model the row is given: for the iterator, the package's matching method, else its nearest; for the linear solve, the package's option, else its default. Reduction, storage and single precision have no counterpart in the other packages. A row that can follow, does, at every size: it is not chosen where it is faster. These tables are generated from the benchmark's own mapping, on a Jacobian above 16 unknowns (dense Rosenbrock's, and sparse Rosenbrock's); each problem's page of how its rows were run, linked from the foot of its problem page, says, row by row, whether it followed.

| Recommended iterator | $(join(pkgs, " | ")) |
|:---|$(join(fill(":---", length(pkgs)), "|"))|
$(join(irows, "\n"))

| Recommended linear solve | $(join(pkgs, " | ")) |
|:---|$(join(fill(":---", length(pkgs)), "|"))|
$(join(rows, "\n"))
$(FOLLOWING_END)
"""
end

# docs/src/features.md with its following section replaced by (or, the first time, appended as) `following_section()`
function write_following_section(path)
    text = read(path, String)
    sec = following_section()
    i, j = findfirst(FOLLOWING_BEGIN, text), findfirst(FOLLOWING_END, text)
    new = i === nothing ? rstrip(text) * "\n\n" * sec : text[1:first(i)-1] * rstrip(sec) * text[last(j)+1:end]
    write(path, new)
    return path
end

# Problem-specific text, placed on the problem page under "The Problem" (the rows section is on the page of how the rows
# were run, PG1)
const PROBLEM_NOTES = Dict(
    "bundle_adjustment" => raw"""
## Bundle adjustment's rows

- **`SecondOrderOptimization`** forms the Gauss–Newton system ``\mathbf{J}^T \mathbf{J}`` (`formulation = :hessian`), eliminates the points from it (`reduction = :eliminate`: the Schur complement), and factorizes the reduced camera system by sparse Cholesky; its iterator is Levenberg–Marquardt. The recommender chooses the Hessian path because ``\mathbf{J}`` is rank-deficient by the gauge (the scene's position, orientation and scale are free), which damping handles.
- **`CaNNOLeS`** (`method = :Newton_noFHess`, on `BundleAdjustmentModels`; it has no trust region, and its `:LM` is not implemented in 0.8.0) is Gauss–Newton globalized by a regularized ``\mathbf{L}\mathbf{D}\mathbf{L}^T`` factorization of the augmented system and an Armijo backtracking line search.

---
""",
    "curve_fitting_robust" => raw"""
## How each row gets the robust cost

**Why some models are "fudged".** A robust cost replaces each residual's square ``\epsilon^2`` with a kernel
``\rho(\epsilon^2)`` that grows more slowly for large residuals, so that outliers pull less on the fit. The cost,
``\tfrac12\sum_i \rho(\epsilon_i^2)``, is then no longer the sum of squared residuals. A solver that does not support
robust costs assumes that it is: it is given residuals and their Jacobian, and it minimizes half the sum of their
squares. To give such a solver the robust cost, each residual is adjusted ("fudged") so that its square is that
residual's kernel value, ``\tilde\epsilon^2 = \rho(\epsilon^2)``. The sum of the fudged residuals' squares is then
exactly the robust cost, and the solver minimizes the right function, although the curvature it builds from the
fudged Jacobian differs from that of a solver with a robust cost built in (the table below). The model names
`JuMP (fudged)` and `Standalone (fudged)`, and the rows named "fudged", mark this.

- **`SecondOrderOptimization`** runs the `NLLSModel (Static)` model, which declares the kernel.
- **Every other row runs a rewritten ("fudged") model.** Each residual ``\epsilon`` is rewritten as ``\tilde\epsilon = \operatorname{sign}(\epsilon)\sqrt{\rho(\epsilon^2)}``, and its row of the Jacobian is scaled by ``\rho'(\epsilon^2)\,|\epsilon| / \sqrt{\rho(\epsilon^2)}``. Then ``\tfrac12\lVert\tilde{\boldsymbol{\epsilon}}\rVert^2`` is the robust cost exactly and ``\tilde{\mathbf{J}}^T \tilde{\boldsymbol{\epsilon}}`` its gradient.
  - JSOSolvers, Ipopt, MadNLP and CaNNOLeS run `JuMP (fudged)`, the rewritten residuals as JuMP expressions (for the Huber kernel, ``\tilde\epsilon = \epsilon`` within the width and ``\operatorname{sign}(\epsilon)\sqrt{2w|\epsilon| - w^2}`` beyond it). JuMP differentiates them itself, so these rows get the exact Hessian of the rewritten cost. CaNNOLeS has no kernel interface, and its row is named "fudged"; the others keep their standard names.
  - LeastSquaresOptim, NonlinearSolve and Optim run `Standalone (fudged)`. LeastSquaresOptim and NonlinearSolve have no kernel interface, and their rows are named "fudged". Optim keeps its standard names: it gets the exact robust cost and gradient, but its Hessian is ``\tilde{\mathbf{J}}^T \tilde{\mathbf{J}}``.

The weight each form gives an outlier's ``\mathbf{j}_i \mathbf{j}_i^T``, with ``\mathbf{j}_i^T`` its row of the Jacobian (``|\epsilon| > w``; inliers have weight 1 in all three), **derived from the code, not measured**:

| Form | Weight | Far from the width |
|---|---|---|
| Reweighting only (IRLS) | ``w / \lvert \epsilon\rvert`` | ``w / \lvert \epsilon\rvert`` |
| NLLSModel, Triggs with its positive-definiteness guard | ``2w / (3\lvert \epsilon\rvert)`` | ``\tfrac23 \cdot w / \lvert \epsilon\rvert`` |
| Rewritten residuals, Gauss–Newton | ``w^2 / (2w\lvert \epsilon\rvert - w^2)`` | ``\to \tfrac12 \cdot w / \lvert \epsilon\rvert`` |

---
""",
)

# The body of each problem page's "The Problem" section, the first `##` section of the page: what is solved, where it is
# used, which problems it resembles, and how it scales, ending in a table of the counts at the smallest and largest
# default size. `test/problem_pages.jl` pins the numbers in those tables against the models
const PROBLEM_DESCRIPTIONS = Dict(
    "rosenbrock_sparse" => raw"""
The Rosenbrock function is the classic test of an optimizer: its minimum lies at the bottom of a long, curved valley that is easy to reach and slow to follow. This problem chains ``n`` unknowns together. Each unknown is pulled towards 1, and each neighbouring pair is pulled onto the parabola ``x_{k+1} = x_k^2``:

```math
f(\mathbf{x}) = \tfrac12 \sum_{k=1}^{n} \bigl(10\,(x_k - 1)\bigr)^2 + \tfrac12 \sum_{k=1}^{n-1} \bigl(10\,(x_{k+1} - x_k^2)\bigr)^2 .
```

Every term is zero at ``\mathbf{x} = (1, \dots, 1)``, which is the minimum. The optimizers start from ``x_k = 0.5``.

### Where it is used

Nowhere directly: it is a synthetic test function. It is in the benchmark because it is nonlinear, has a known answer, and can be made as large as wanted with no data to load, so it shows how a package's cost grows with the number of unknowns when the structure is as simple as a sparse problem gets.

### Similar problems

Any problem in which the unknowns form a chain and each is tied only to its neighbours: smoothing or denoising a sampled signal, estimating a scalar state over time (a Kalman smoother), and differential equations discretized on a line, such as this benchmark's [ODE boundary value problem](ode_bvp.md). In all of these the matrix the optimizer factorizes is tridiagonal, and a sparse direct solver handles it in time proportional to ``n``.

### How it scales

The size is the number of unknowns, ``n``. Everything grows in proportion to it.

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``n`` | 100 | 75000 |
| Variables | ``n``, each a scalar | 100 | 75000 |
| Unknowns in total | ``n`` | 100 | 75000 |
| Costs | ``2n - 1``, each one residual: ``n`` depend on one variable, ``n - 1`` on two | 199 | 149999 |
| Residuals in total | ``2n - 1`` | 199 | 149999 |
| Jacobian | ``(2n - 1) \times n``, with ``3n - 2`` non-zeros (two per row at most) | 298 non-zeros | 224998 non-zeros |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``n \times n``, tridiagonal | 298 non-zeros | 224998 non-zeros |
""",
    "curve_fitting" => raw"""
Given ``m`` noisy measurements ``y_i`` taken at times ``t_i``, find the exponential decay curve that passes closest to them. The curve has three unknown numbers: its height ``a``, its decay rate ``b`` and the level ``c`` it settles to. The optimizer minimizes the sum of squared gaps between curve and data:

```math
f(a, b, c) = \tfrac12 \sum_{i=1}^{m} \bigl(a\,e^{-b t_i} + c - y_i\bigr)^2 .
```

The data are generated from ``a = 2``, ``b = 1.5``, ``c = 0.5`` at evenly spaced times in ``[0, 2]``, with Gaussian noise of standard deviation 0.02. The optimizers start from ``(1, 1, 1)``.

### Where it is used

Fitting a decay curve is everyday work in the experimental sciences: radioactive decay, the discharge of a capacitor, a cooling object, the concentration of a drug in the blood, fluorescence lifetimes. More widely, it stands for nonlinear regression: a model with a few parameters fitted to many measurements.

### Similar problems

Any fit of a handful of parameters to a large data set: calibrating a sensor against reference readings, dose–response curves, fitting a peak to a spectrum. The linear system is tiny (3 × 3) and solving it costs nothing; nearly all the time goes into evaluating the model and its derivatives at every data point and summing them. It is the opposite regime to the sparse problems of this benchmark, where the linear solve dominates.

### How it scales

The size is the number of data points, ``m``. The number of unknowns is fixed; only the amount of data grows, so the work per iteration is proportional to ``m``.

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``m`` | 64 | 65536 |
| Variables | 1, of size 3 | 1 | 1 |
| Unknowns in total | 3 | 3 | 3 |
| Costs | ``m``, each one residual depending on the whole variable | 64 | 65536 |
| Residuals in total | ``m`` | 64 | 65536 |
| Jacobian | ``m \times 3``, dense | 64 × 3 | 65536 × 3 |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``3 \times 3``, dense | 3 × 3 | 3 × 3 |
""",
    "curve_fitting_robust" => raw"""
The same decay curve as [Exponential Curve Fitting](curve_fitting.md), ``a\,e^{-b t} + c``, fitted to the same data, except that **30 % of the measurements are wrong**: each of those has been moved up by 1, fifty times the noise level of 0.02. Ordinary least squares squares every gap, so those points would drag the curve up towards them. A *robust* fit limits their pull: a gap is squared only while it is small, and counted in proportion to its size once it is large. The optimizer minimizes

```math
f(a, b, c) = \tfrac12 \sum_{i=1}^{m} \rho\Bigl(\bigl(a\,e^{-b t_i} + c - y_i\bigr)^2\Bigr), \qquad
\rho(s) = \begin{cases} s & s \le w^2 \\ 2w\sqrt{s} - w^2 & s > w^2 \end{cases}
```

where ``\rho`` is the Huber kernel and ``w = 0.05`` its width (2.5 times the noise level). The optimizers start from ``(1, 1, 1)``; a good fit recovers values close to the true ``(2, 1.5, 0.5)`` in spite of the bad points.

### Where it is used

Wherever some of the data cannot be trusted and it is not known which: wrongly matched image features in computer vision, reflected signals in satellite positioning, glitches in a sensor log, the occasional bad reading in a laboratory series. Robust kernels are standard in 3D reconstruction, robot mapping and robust regression in statistics.

### Similar problems

In size and structure it is the plain curve fit: three unknowns, a 3 × 3 system, and time dominated by the pass over the data. What it adds is the kernel, which is the same ingredient that large problems such as bundle adjustment and pose-graph optimization use, here on a problem small enough to see its effect alone. The kernel changes how each residual is weighted, and packages differ in whether they support one at all (see "How each row gets the robust cost" below).

### How it scales

The size is the number of data points, ``m``, of which ``\operatorname{round}(0.3\,m)`` are outliers. The sizes are those of the plain curve fit, and the work per iteration is proportional to ``m``.

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``m`` | 64 | 65536 |
| Variables | 1, of size 3 | 1 | 1 |
| Unknowns in total | 3 | 3 | 3 |
| Costs | ``m``, each one residual with a Huber kernel, depending on the whole variable | 64 | 65536 |
| Residuals in total | ``m`` | 64 | 65536 |
| Jacobian | ``m \times 3``, dense | 64 × 3 | 65536 × 3 |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``3 \times 3``, dense | 3 × 3 | 3 × 3 |
""",
    "polynomial_fitting" => raw"""
Fit a polynomial with ``n`` coefficients to ``m = 8n`` samples of a smooth curve, ``y_i = \sin(3t_i) + 0.01\cos(17t_i)``, at evenly spaced points ``t_i`` in ``[-1, 1]``. The polynomial is written in a Chebyshev basis stretched by a factor ``s \ge 1``, ``T_0(t/s), \dots, T_{n-1}(t/s)``, so that the data cover only the middle of the interval on which the basis is well behaved. The polynomial's value ``u_i`` at each point is seen through a mild response ``\psi``, as a calibration fit sees a quantity through a sensor whose response is slightly nonlinear:

```math
f(\mathbf{c}) = \tfrac12 \sum_{i=1}^{m} \Bigl(\sigma \bigl(\psi(u_i) - y_i\bigr)\Bigr)^2, \qquad u_i = \sum_{k=0}^{n-1} c_k\, T_k(t_i / s), \qquad \psi(u) = u + 0.1 \sin u, \qquad \sigma = 10^4 .
```

The response ``\psi`` is a contrivance, like the stretch. It is there so that the residuals are not affine in the unknowns: with affine residuals this would be linear least squares, which a modelling package can reduce to a fixed quadratic when the model is built, and one step from the start (all coefficients zero) would land on the answer; with ``\psi`` every optimizer has to evaluate the residuals and iterate. It is mild: its slope ``1 + 0.1\cos u`` is between 0.9 and 1.1 everywhere, and between 1.06 and 1.10 over the values the fit takes at the solution (``|u_i| \le 0.93``). The difficulty is still numerical, and the problem is not a test of nonlinearity. The stretch is chosen at each ``n`` so that the scaled basis matrix ``\mathbf{V}`` (``V_{ik} = \sigma T_{k-1}(t_i/s)``) has condition number ``4 \times 10^9`` at every size (``s`` is about 840 at 4 coefficients, 2.9 at 14 and 1.07 at 64). The Jacobian is ``\operatorname{diag}(\psi'(u_i))\, \mathbf{V}``, so its condition number is ``4 \times 10^9`` at the start, where every slope is 1.1, and within a factor ``1.1/0.9 \approx 1.22`` of it everywhere; at the solution it is 3.97 to ``3.99 \times 10^9``. This is the benchmark's one size sweep that is ill-conditioned at every size, and the construction that keeps the condition number fixed is contrived. Below about 14 coefficients much of that ill-conditioning is in the columns' norms, so a scaling of the coefficients would remove part of it there (at 4 coefficients the condition number after scaling the columns to unit norm is about ``4 \times 10^6``). Forming ``\mathbf{J}^T \mathbf{J}`` squares the condition number, to about ``1.6 \times 10^{19}``, which is more than double precision can represent (about ``10^{16}``). An optimizer that forms ``\mathbf{J}^T \mathbf{J}`` therefore loses the answer's accuracy before it starts; one that factorizes ``\mathbf{J}`` itself does not. Because the cost of a computed answer is itself rounded, each row is scored by its excess cost over the true minimum, both computed in extended precision. The minimum is found by Newton's method in extended precision from the linear fit's solution; it is the only minimum, since the cost is strictly convex wherever every residual is below ``8.1\sigma`` and is above ``3.28 \times 10^9`` everywhere else, while the minimum is at most ``7.2 \times 10^6``. From 35 coefficients, where the linear fit's minimum is close to zero, this one is not (``1.5 \times 10^{-3}`` at 35, against ``2.6 \times 10^{-12}`` for the linear fit), since ``\psi`` of a polynomial is not a polynomial.

### Where it is used

Polynomial regression and trend fitting, calibration curves through a sensor with a slightly nonlinear response, and any fit whose basis functions are nearly dependent. It is in the benchmark as a test of numerical accuracy, not of nonlinearity.

### Similar problems

Problems that are poorly conditioned because some combination of unknowns barely changes the residuals: a camera's focal length and its distance to the scene when the scene is nearly flat, parameters that the data only weakly determine, inverse problems in general. In shape it is like the curve fit, fewer unknowns than residuals and a dense system. The [dense conditioning sweep](conditioning_dense.md) holds the size fixed instead, and sweeps the condition number.

### How it scales

The size is the number of coefficients, ``n``, with 8 data points per coefficient. The conditioning is nearly the same at every size. The work per iteration is that of a dense ``8n \times n`` least-squares problem, proportional to ``n^3``, whether the optimizer forms ``\mathbf{J}^T \mathbf{J}`` (``8n^3``) or factorizes ``\mathbf{J}`` (about ``16n^3``).

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``n`` | 4 | 64 |
| Variables | 1, of size ``n`` | 1 | 1 |
| Unknowns in total | ``n`` | 4 | 64 |
| Costs | ``8n``, each one residual depending on the whole variable | 32 | 512 |
| Residuals in total | ``8n`` | 32 | 512 |
| Jacobian | ``8n \times n``, dense | 32 × 4 | 512 × 64 |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``n \times n``, dense | 4 × 4 | 64 × 64 |
""",
    "conditioning_dense" => raw"""
This problem has one size, and what it sweeps is the condition number ``\kappa`` of the Jacobian, from 1 to ``10^{12}``, so that the effect of ill-conditioning is seen alone. ``\kappa`` is imposed through the spectrum of a matrix ``\mathbf{A}``, so that no rescaling of the unknowns removes it. The measure to read is each row's error in the solution, plotted below beside its iterations: the residuals are zero at the solution, so an error ``e`` along the weakest direction adds only about ``(e/\kappa)^2/2`` to the cost, and every row's final cost is close to zero at every ``\kappa`` whatever its error. The final cost is still in the data file.

With ``N = 100`` unknowns and ``M = 400`` residuals,

```math
f(\mathbf{x}) = \tfrac12 \sum_{i=1}^{M} \Bigl(\sum_{k=1}^{N} A_{ik}\, \varphi(x_k) - b_i\Bigr)^2, \qquad \varphi(x) = x + 0.1 \sin x, \qquad \mathbf{A} = \mathbf{U}\, \operatorname{diag}(\boldsymbol{\sigma})\, \mathbf{V}^T, \qquad \sigma_k = \kappa^{-(k-1)/(N-1)} .
```

``\mathbf{U}`` (``M \times N``) and ``\mathbf{V}`` (``N \times N``) are cosine bases with orthonormal columns, ``U_{ik} \propto \cos\bigl(\pi(i - \tfrac12)(k-1)/M\bigr)`` and likewise for ``\mathbf{V}``, so the singular values of ``\mathbf{A}`` are ``\boldsymbol{\sigma}``, from 1 down to ``1/\kappa``, and ``\operatorname{cond}(\mathbf{A}) = \kappa`` exactly; no random numbers are used. The Jacobian is ``\mathbf{A}\, \operatorname{diag}(1 + 0.1\cos x_k)``, whose condition number is within a factor ``1.1/0.9`` of ``\kappa``: the nonlinearity is mild and the same at every ``\kappa``. The data are ``\mathbf{b} = \mathbf{A}\,\varphi(\mathbf{x}^\star)`` with ``x^\star_j = \sin j``, the stated solution, and the optimizers start from ``\mathbf{x} = \mathbf{0}``. The error in the solution is ``\lVert \mathbf{x} - \mathbf{x}^\star \rVert / \lVert \mathbf{x}^\star \rVert``.

### Where it is used

Ill-conditioned dense least squares is the core of inverse problems and parameter estimation: deblurring and tomography, fitting models whose parameters the data determine only in some combinations, and calibration. Each residual depends on every unknown, as in a dense regression.

### Similar problems

The [ill-conditioned polynomial fit](polynomial_fitting.md) holds the condition number at about ``4 \times 10^9`` while its size grows; this problem holds the size fixed and sweeps the condition number. The [sparse conditioning sweep](conditioning_sparse.md) does the same at a large size with a sparse, tridiagonal Jacobian.

### How it scales

The size is fixed: the counts are the same at every ``\kappa``. The work per iteration does not change with ``\kappa``; the number of iterations, and how accurately a solver can resolve the weak directions, may.

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``\kappa`` | 1.0 | 1.0e12 |
| Variables | 1, of size ``N = 100`` | 1 | 1 |
| Unknowns in total | ``N`` | 100 | 100 |
| Costs | ``M = 400``, each one residual depending on the whole variable | 400 | 400 |
| Residuals in total | ``M`` | 400 | 400 |
| Jacobian | ``M \times N``, dense | 400 × 100 | 400 × 100 |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``N \times N``, dense | 100 × 100 | 100 × 100 |
""",
    "conditioning_sparse" => raw"""
This problem has one size, and what it sweeps is the condition number ``\kappa`` of the Jacobian, from 10 to ``10^8``, so that the effect of ill-conditioning on a large sparse problem is seen alone. ``\kappa`` is imposed through the spectrum: a diffusion term whose weight grows with ``\kappa``, so that no rescaling of the unknowns removes it. The measure to read is each row's error in the solution, plotted below beside its iterations: the residuals are zero at the solution, so an error ``e`` along the weakest direction adds only about ``(e/\kappa)^2/2`` to the cost, and a row can stop with a cost below the status test's floor while its solution is far from the true one. The final cost is still in the data file.

With ``N = 32768`` unknowns and as many residuals,

```math
f(\mathbf{u}) = \tfrac12 \sum_{i=1}^{N} \Bigl(s\,\bigl[\alpha\,(-u_{i-1} + 2u_i - u_{i+1}) + u_i + 0.1 \sin u_i - f_i\bigr]\Bigr)^2, \qquad u_0 = u_{N+1} = 0 .
```

The Jacobian is ``s\,\bigl(\alpha\,\mathbf{L} + \operatorname{diag}(1 + 0.1\cos u_i)\bigr)``, symmetric and tridiagonal, with ``\mathbf{L}`` the second-difference matrix, whose eigenvalues lie between ``\lambda_1 = 4\sin^2\bigl(\pi/(2(N+1))\bigr)`` and 4. The weight is ``\alpha = (0.9\kappa - 1.1)/(4 - \kappa\lambda_1)`` and the scale ``s = 1/(4\alpha + 1.1)``, so that the Jacobian's eigenvalues lie between ``1/\kappa`` and 1 and its condition number is between ``\kappa/1.25`` and ``\kappa``. The scale keeps the largest singular value at 1, so that the residuals' size does not change along the sweep. The data ``f_i`` are computed from the stated solution ``u^\star_i = \sin\bigl(3\pi i/(N+1)\bigr) + 0.5\,(-1)^i``: its smooth part lies in the Jacobian's weakest directions and its alternating part in the strongest. The optimizers start from ``\mathbf{u} = \mathbf{0}``. The error in the solution is ``\lVert \mathbf{u} - \mathbf{u}^\star \rVert / \lVert \mathbf{u}^\star \rVert``.

### Where it is used

Discretized diffusion problems in which diffusion dominates the local terms: steady heat conduction and reaction–diffusion with a weak reaction, smoothing and regularization with a strong smoothness weight, and the large sparse systems of implicit time stepping. In each, the smooth components of the solution are the ones the data determine least.

### Similar problems

The [ODE boundary value problem](ode_bvp.md) has the same tridiagonal structure and sizes, with its conditioning held fixed while the size grows; this problem holds the size fixed and sweeps the condition number. The [dense conditioning sweep](conditioning_dense.md) does the same on a dense problem of 100 unknowns.

### How it scales

The size is fixed: the counts are the same at every ``\kappa``. The work per iteration of a sparse direct solver does not change with ``\kappa``; the number of iterations, and how accurately a solver can resolve the smooth part of the solution, may.

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``\kappa`` | 10.0 | 1.0e8 |
| Variables | ``N = 32768``, each a scalar | 32768 | 32768 |
| Unknowns in total | ``N`` | 32768 | 32768 |
| Costs | ``N``, each one residual: ``N - 2`` depend on three variables, the 2 at the ends on two | 32768 | 32768 |
| Residuals in total | ``N`` | 32768 | 32768 |
| Jacobian | ``N \times N``, tridiagonal, ``3N - 2`` non-zeros | 98302 non-zeros | 98302 non-zeros |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``N \times N``, pentadiagonal, ``5N - 6`` non-zeros | 163834 non-zeros | 163834 non-zeros |
""",
    "rosenbrock_dense" => raw"""
A Rosenbrock-style test function (a minimum at the bottom of a curved valley) in which **every pair** of unknowns is coupled, not only neighbours. Each of the ``n`` unknowns is pulled towards 1, and for every pair ``j < k`` the later one is pulled onto the parabola ``x_k = x_j^2``:

```math
f(\mathbf{x}) = \tfrac12 \sum_{k=1}^{n} \bigl(1.2\,(x_k - 1)\bigr)^2 + \tfrac12 \sum_{j < k} \bigl(x_k - x_j^2\bigr)^2 .
```

Every term is zero at ``\mathbf{x} = (1, \dots, 1)``, which is the minimum. The optimizers start from ``x_k = 0.5`` in every coordinate, as on the [sparse Rosenbrock problem](rosenbrock_sparse.md).

### Where it is used

Nowhere directly: it is a synthetic test function. It is the dense counterpart of the [sparse Rosenbrock problem](rosenbrock_sparse.md): the same kind of nonlinearity, but with no sparsity to exploit.

### Similar problems

Small problems in which everything interacts with everything else: calibrating a set of coupled parameters, or estimating ``n`` quantities from a measurement between every pair of them (clock offsets in a network, ratings from all-play-all results). Each residual touches only one or two unknowns, so the Jacobian is mostly zeros, but the matrix ``\mathbf{J}^T \mathbf{J}`` is completely full. A dense factorization is the right tool at these sizes.

### How it scales

The size is the number of unknowns, ``n``. The number of residuals grows with the number of pairs, as ``n^2 / 2``; assembling the dense system costs in proportion to ``n^2`` and factorizing it to ``n^3``.

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``n`` | 2 | 32 |
| Variables | ``n``, each a scalar | 2 | 32 |
| Unknowns in total | ``n`` | 2 | 32 |
| Costs | ``n(n+1)/2``, each one residual: ``n`` depend on one variable, ``n(n-1)/2`` on two | 3 | 528 |
| Residuals in total | ``n(n+1)/2`` | 3 | 528 |
| Jacobian | ``n(n+1)/2 \times n``, with ``n^2`` non-zeros | 3 × 2 | 528 × 32 |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``n \times n``, dense | 2 × 2 | 32 × 32 |
""",
    "multilateration" => raw"""
Find where something is from its distances to known places, as a satellite-navigation receiver does. There are ``m`` anchors at known positions ``\mathbf{a}_i``, and a measured range ``r_i`` to each. The unknown is the position ``\mathbf{x}``, a point in ``d`` dimensions, and the optimizer looks for the point whose distances to the anchors best match the measured ranges:

```math
f(\mathbf{x}) = \tfrac12 \sum_{i=1}^{m} \bigl(\lVert \mathbf{x} - \mathbf{a}_i \rVert - r_i\bigr)^2 .
```

Here there are ``m = 4d`` anchors, placed at random at distance 4 from the origin; the true position is at distance 1; and each range carries Gaussian noise of standard deviation 0.01. The optimizers start from the origin. The problem is well conditioned: the anchors surround the point, so every direction is measured about equally well.

### Where it is used

Satellite positioning (GPS and the other GNSS), indoor positioning from radio beacons (ultra-wideband, Wi-Fi, Bluetooth), locating a sound source from microphones, and locating an earthquake from seismometers. Those are in 2 or 3 dimensions; the higher dimensions here are for sweeping the size, though the same cost appears when points are embedded in a higher-dimensional space from their distances.

### Similar problems

Small, dense, well-conditioned problems with a single block of unknowns: the pose of one camera from known 3D points, the alignment step of point-cloud registration, the calibration of one sensor. Such problems are tiny but are solved again and again, per frame or per measurement, so what matters is overhead: memory allocation, fixed set-up costs, and how well a package handles small fixed-size arrays. The sizes 2 to 16 are those for which SecondOrderOptimization uses a statically sized linear system.

### How it scales

The size is the dimension, ``d``. The number of anchors grows with it (``4d``), so that assembling ``\mathbf{J}^T \mathbf{J}`` (``4d \cdot d^2`` operations) and factorizing it (``d^3``) grow at the same rate, ``d^3``.

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``d`` | 2 | 16 |
| Variables | 1, of size ``d`` | 1 | 1 |
| Unknowns in total | ``d`` | 2 | 16 |
| Costs | ``4d``, each one residual depending on the whole variable | 8 | 64 |
| Residuals in total | ``4d`` | 8 | 64 |
| Jacobian | ``4d \times d``, dense | 8 × 2 | 64 × 16 |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``d \times d``, dense | 2 × 2 | 16 × 16 |
""",
    "affine_alignment" => raw"""
Two clouds of points in ``n`` dimensions, ``\mathbf{x}_1, \dots, \mathbf{x}_{2n}`` and ``\mathbf{y}_1, \dots, \mathbf{y}_{2n}``. The first cloud is to be moved by an unknown *affine map*, ``\mathbf{x} \mapsto \mathbf{M} \mathbf{x} + \mathbf{t}``: a matrix ``\mathbf{M}`` that can rotate, stretch and shear it, and a shift ``\mathbf{t}``. What is known is a table of distances ``D_{ij}``, from each moved point of the first cloud to each point of the second. The optimizer looks for the map that reproduces the whole table:

```math
f(\mathbf{M}, \mathbf{t}) = \tfrac12 \sum_{i=1}^{2n} \sum_{j=1}^{2n} \bigl(D_{ij} - \lVert \mathbf{M} \mathbf{x}_i + \mathbf{t} - \mathbf{y}_j \rVert\bigr)^2 .
```

The first cloud is the ``2n`` points ``\pm\sqrt{n}`` along each axis, and the second is ``2n`` random points on the sphere of radius ``3\sqrt{n}``. The table is generated from a true map with no noise, so the minimum is zero: ``\mathbf{M}`` is the identity plus a random perturbation of size about 0.1, and ``\mathbf{t}`` a random shift of size about 0.5, whatever ``n`` is. The optimizers start from ``\mathbf{M} = \mathbf{I}``, ``\mathbf{t} = \mathbf{0}``, so the start is the same distance from the solution at every size, and every distance in the table is about ``2\sqrt{n}`` or more, far from the point where a distance is zero and its derivative is undefined.

### Where it is used

It is a synthetic problem, modelled on registration from range measurements: working out how one set of devices or landmarks sits relative to another when only the distances between them can be measured, as with radio ranging between two groups of sensors, or when fitting a shape to distance data in chemistry and statistics (distance geometry, multidimensional scaling).

### Similar problems

Dense problems in which every residual depends on every unknown, so there is no structure to exploit: fitting a small neural network or another model with a few hundred to a thousand parameters, estimating one global transformation from many measurements, calibrating all the parameters of an instrument at once. It is the largest dense problem in the benchmark: at the top size the Jacobian has over four million entries, and the time is spent in dense linear algebra (matrix products and factorizations), which is where the choice of linear-algebra library and its threading show.

### How it scales

The size is the dimension, ``n``. The unknowns (the ``n^2`` entries of ``\mathbf{M}`` and the ``n`` of ``\mathbf{t}``) and the residuals (one per pair of points) both grow as ``n^2``, so the Jacobian grows as ``n^4``, and assembling and factorizing ``\mathbf{J}^T \mathbf{J}`` as ``n^6``.

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``n`` | 1 | 32 |
| Variables | 1, of size ``n(n+1)`` | 1 | 1 |
| Unknowns in total | ``n(n+1)`` | 2 | 1056 |
| Costs | ``(2n)^2`` residuals, one per pair of points, each depending on the whole variable | 4 | 4096 |
| Residuals in total | ``4n^2`` | 4 | 4096 |
| Jacobian | ``4n^2 \times n(n+1)``, dense | 4 × 2 | 4096 × 1056 |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``n(n+1) \times n(n+1)``, dense | 2 × 2 | 1056 × 1056 |
""",
    "pose_chain" => raw"""
A robot moves along a path and records, at each step, how far it has moved since the last one. From those step measurements alone its position could be found by adding them up, but errors would accumulate. Now and then it also recognizes a place it has been before, which ties two distant points of the path together (a *loop closure*). The problem is to find the ``N`` positions, each a point in 3D, that agree best with all the measurements at once.

Each measurement between two positions ``\mathbf{x}_a`` and ``\mathbf{x}_b`` contributes three residuals,

```math
\boldsymbol{\epsilon}(\mathbf{x}_a, \mathbf{x}_b) = \mathbf{x}_b - \mathbf{x}_a - \mathbf{o}_{ab} + 0.1\,\bigl(\mathbf{x}_a + \sin(\mathbf{x}_a)\bigr),
```

where ``\mathbf{o}_{ab}`` is the measured offset and the last term (the sine applied to each coordinate) makes the problem nonlinear. Its derivative, ``0.1\,(1 + \cos x)``, is never negative, so its effect does not cancel along the chain, and the problem's conditioning is the same at every length: the Jacobian's condition number is about 20 at every size. There is one such measurement between every consecutive pair, one loop closure from position ``i - 10`` to position ``i`` for every tenth ``i``, and one extra term that pins the first position, since otherwise the whole path could slide freely. The optimizers start from the path obtained by adding up slightly wrong steps.

### Where it is used

Robot and vehicle navigation (SLAM, pose-graph optimization), visual and inertial odometry, and surveying networks. The same structure appears in any chain of states linked by relative measurements: estimating a trajectory over time, or the joints of a mechanism.

### Similar problems

Pose-graph optimization is the direct analogue; real pose graphs have orientations as well as positions (6 unknowns per pose, on a manifold), where this problem has 3 ordinary coordinates. In structure it is a chain with a few longer links, like a smoothing problem in time or the camera system left after the points of a video sequence's bundle adjustment have been eliminated. The Hessian is block-banded: 3 × 3 blocks on the diagonal, beside it, and ten blocks away. A sparse direct solver factorizes it in time proportional to ``N``.

### How it scales

The size is the number of positions, ``N``. Variables, residuals and non-zeros all grow in proportion to it, and so does the work per iteration for a solver that exploits the band.

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``N`` | 50 | 10000 |
| Variables | ``N``, each of size 3 | 50 | 10000 |
| Unknowns in total | ``3N`` | 150 | 30000 |
| Costs | ``N + \lfloor (N-1)/10 \rfloor``, each of 3 residuals: 1 on one variable, the others on two (``N - 1`` steps and ``\lfloor (N-1)/10 \rfloor`` loop closures) | 54 | 10999 |
| Residuals in total | ``3\,(N + \lfloor (N-1)/10 \rfloor)`` | 162 | 32997 |
| Jacobian | ``3\,(N + \lfloor (N-1)/10 \rfloor) \times 3N``, sparse: two 3 × 3 blocks per row block at most | 162 × 150 | 32997 × 30000 |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``3N \times 3N``, block-banded with 3 × 3 blocks and a half-bandwidth of 10 blocks | 150 × 150 | 30000 × 30000 |
""",
    "ode_bvp" => raw"""
A differential equation describes how a quantity varies along a line; a *boundary value problem* fixes its value at both ends and asks for everything in between. This one is the Bratu equation with a linear loss term, a simple model of a material that generates heat by a reaction that speeds up as it warms, while losing heat in proportion to its temperature and by conduction to its two cooled ends:

```math
-u''(x) + c\, u(x) = \lambda\, e^{u(x)}, \qquad 0 < x < (N+1)h, \qquad u(0) = u\bigl((N+1)h\bigr) = 0, \qquad c = 4, \quad \lambda = 1 .
```

To solve it on a computer, the line is divided by ``N`` evenly spaced grid points a fixed distance ``h = 0.1`` apart, and the unknowns are the values ``u_1, \dots, u_N`` at those points. The line is ``(N+1)h`` long, so it grows with ``N`` while the spacing stays the same: refining a fixed line instead would divide the residuals by a shrinking ``h^2`` and make the conditioning grow as ``N^2``, a second thing changing with the size. The equation becomes one algebraic equation per grid point, each involving a point and its two neighbours:

```math
\epsilon_i(\mathbf{u}) = \frac{-u_{i-1} + 2u_i - u_{i+1}}{h^2} + c\, u_i - \lambda\, e^{u_i}, \qquad u_0 = u_{N+1} = 0 .
```

The optimizer minimizes ``\tfrac12 \sum_i \epsilon_i(\mathbf{u})^2``, starting from ``\mathbf{u} = \mathbf{0}``. There are as many equations as unknowns, so at the solution every residual is zero: this is a system of nonlinear equations, solved as a least-squares problem.

### Where it is used

Discretized differential equations are the daily work of scientific computing: heat conduction, reaction and diffusion in chemical engineering, the bending of beams, electrostatics. More generally the problem stands for solving a large sparse system of nonlinear equations.

### Similar problems

Its structure is that of the [sparse Rosenbrock problem](rosenbrock_sparse.md), a chain in which each unknown is tied to its neighbours, with a tridiagonal Jacobian; unlike it, it is square (as many residuals as unknowns). Its conditioning is the same at every size: the Jacobian's condition number is about 110 at 32 points and about 160 from a few hundred points up, where the line is longer than the distance over which the loss term damps a disturbance. The [sparse conditioning sweep](conditioning_sparse.md) has the same tridiagonal structure at one size, with the condition number as what is swept.

### How it scales

The size is the number of grid points, ``N``. Variables, residuals and non-zeros grow in proportion to it, and so does the work per iteration for a sparse direct solver; the conditioning does not change.

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``N`` | 32 | 32768 |
| Variables | ``N``, each a scalar | 32 | 32768 |
| Unknowns in total | ``N`` | 32 | 32768 |
| Costs | ``N``, each one residual: ``N - 2`` depend on three variables, the 2 at the ends on two | 32 | 32768 |
| Residuals in total | ``N`` | 32 | 32768 |
| Jacobian | ``N \times N``, tridiagonal, ``3N - 2`` non-zeros | 94 non-zeros | 98302 non-zeros |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``N \times N``, pentadiagonal, ``5N - 6`` non-zeros | 154 non-zeros | 163834 non-zeros |
""",
    "bundle_adjustment" => raw"""
Take many photographs of a scene from different places. Bundle adjustment works out, at the same time, where every camera was and where every visible point of the scene is in 3D, by making them agree with where each point actually appears in each photograph. For each observation of a point in a photograph there is a prediction (project the 3D point through the camera) and a measurement (the pixel where it was seen); their difference is the *reprojection error*, two numbers, and the optimizer minimizes the sum of the squares of all of them:

```math
f(\mathbf{c}_1, \dots, \mathbf{p}_1, \dots) = \tfrac12 \sum_{(j,\,i)\ \text{observed}} \bigl\lVert \pi(\mathbf{c}_j, \mathbf{p}_i) - \mathbf{z}_{ji} \bigr\rVert^2 ,
```

where ``\mathbf{c}_j`` holds camera ``j``'s parameters, ``\mathbf{p}_i`` is point ``i``'s position, ``\mathbf{z}_{ji}`` is where point ``i`` was seen in photograph ``j``, and ``\pi`` is the camera projection. A camera has 9 unknowns (3 for its orientation, 3 for its position, its focal length and 2 lens-distortion coefficients, the model of the "Bundle Adjustment in the Large" data sets); a point has 3. The scenes here are synthetic and the same at every size but for the counts: ``N_{cam}`` cameras evenly spaced on a ring of radius 3, each looking at the centre, around ``5 N_{cam}`` points drawn uniformly in a ball of radius 1.5 at the centre, every camera with a focal length of 1 and no lens distortion. Each point is seen by the half of the cameras nearest its direction on the ring (at least 8, or all of them when there are fewer). So every camera sees the scene from the same distance and at the same angle, whatever ``N_{cam}``, and the conditioning does not change with the size: without its 7 gauge directions the Jacobian's condition number is about 300 from 8 cameras up (860 at 4). The observations are exact, so the minimum is zero; the optimizers start from the true scene with the points and the cameras' orientations and positions slightly perturbed.

### Where it is used

Photogrammetry and 3D reconstruction from photographs (structure from motion), mapping from aerial and street-level imagery, visual SLAM in robotics and augmented reality, camera tracking for film visual effects, and multi-camera calibration.

### Similar problems

Problems with two kinds of unknown, a few large ones and many small ones, where each measurement involves one of each: SLAM with landmarks, calibrating a sensor network against targets, and matrix factorization. That structure allows the standard trick of this field: the points can be eliminated exactly (the Schur complement), leaving a much smaller system in the cameras alone, of side ``9 N_{cam}``. Here two cameras share points unless they are on opposite sides of the ring, so that reduced system is nearly full.

### How it scales

The size is the number of cameras, ``N_{cam}``. The unknowns grow in proportion to it. The observations grow faster, as ``N_{cam}^2``, because each point is seen by a fixed fraction of the cameras (a bounded number of cameras would let the conditioning grow with the size: a chain of cameras with points seen by 8 of them was measured and rejected for that); in real data sets a point is typically seen by a bounded number of cameras, and observations grow in proportion to the scene.

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``N_{cam}`` | 4 | 256 |
| Variables | ``N_{cam}`` cameras of size 9 and ``5 N_{cam}`` points of size 3 | 4 and 20 | 256 and 1280 |
| Unknowns in total | ``24\,N_{cam}`` | 96 | 6144 |
| Costs | one per observation, each of 2 residuals depending on one camera and one point (12 unknowns): ``5 N_{cam} \min\bigl(N_{cam}, \max(8, N_{cam}/2)\bigr)``, so ``2.5\,N_{cam}^2`` from 16 cameras | 80 | 163840 |
| Residuals in total | twice the costs: ``5\,N_{cam}^2`` from 16 cameras | 160 | 327680 |
| Jacobian | residuals × unknowns, sparse: 24 non-zeros per observation | 160 × 96 | 327680 × 6144 |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``24 N_{cam} \times 24 N_{cam}``, block-sparse: a 9 × 9 block per camera, a 3 × 3 block per point, a 9 × 3 block per observation; ``9 N_{cam} \times 9 N_{cam}`` once the points are eliminated | 96 × 96 | 6144 × 6144 |
""",
    "robust_procrustes" => raw"""
Two sets of matching points are given, and one is to be turned so that it lies on top of the other. The unknown is a rotation ``\mathbf{R}``; the points ``\mathbf{a}_i`` and ``\mathbf{b}_i`` come in pairs, and the optimizer looks for the rotation that brings each ``\mathbf{R}\,\mathbf{b}_i`` closest to its ``\mathbf{a}_i``. A few of the pairs are wrong (outliers), so the fit is made robust with a Huber kernel, which counts a small mismatch by its square and a large one only in proportion to its size:

```math
f(\mathbf{R}) = \tfrac12 \sum_{i=1}^{n} \rho\bigl(\lVert \mathbf{a}_i - \mathbf{R}\,\mathbf{b}_i \rVert^2\bigr), \qquad
\rho(s) = \begin{cases} s & s \le w^2 \\ 2w\sqrt{s} - w^2 & s > w^2 \end{cases}
```

The points are in ``d`` dimensions, and there are ``n = d(d+1)/2`` pairs. The points ``\mathbf{a}_i`` are random unit vectors, spread in every direction. The pairs are generated from a known rotation with no noise, apart from one pair in about ten, which is displaced by 0.1; the kernel's width is ``w = 10^{-5}``, so that away from the answer nearly every pair is on the kernel's linear part. The optimizers start from the identity.

A rotation is not a list of freely adjustable numbers: a ``d \times d`` matrix has ``d^2`` entries, but only those matrices with ``\mathbf{R}^T \mathbf{R} = \mathbf{I}`` and determinant 1 are rotations. They form a curved space, the manifold ``SO(d)``, of dimension ``d(d-1)/2``. The optimizers work on that space directly, taking each step in the flat space of small rotations about the current estimate and mapping the result back onto the manifold.

### Where it is used

Aligning one shape or point cloud with another: registering 3D scans, superimposing molecules, finding a spacecraft's attitude from star directions (Wahba's problem), all in 3 dimensions. In high dimensions the same problem aligns two sets of word embeddings (between languages, say) and rotates factors in statistics. Without outliers it has a closed-form solution (orthogonal Procrustes, by a singular value decomposition); with a robust kernel it needs an iterative optimizer.

### Similar problems

Like [multilateration](multilateration.md) and [affine alignment](affine_alignment.md) it has a single block of unknowns on which every residual depends, and a dense linear system. It differs in two ways: the unknown lives on a manifold, as camera and robot orientations do in bundle adjustment and pose-graph optimization, and the cost has a robust kernel, as in [robust curve fitting](curve_fitting_robust.md). It is the benchmark's test of both features together, and the one problem on which a manifold optimization package (Manopt) is compared.

### How it scales

The size is the dimension, ``d``. The rotation's degrees of freedom grow as ``d^2 / 2`` and the residuals as ``d^3 / 2``; the linear system is dense, so factorizing it costs in proportion to ``d^6``.

| | In terms of the size | Smallest | Largest |
|:---|:---|---:|---:|
| Size | ``d`` | 3 | 32 |
| Variables | 1: a ``d \times d`` rotation with ``d(d-1)/2`` degrees of freedom | 1 | 1 |
| Unknowns in total | ``d(d-1)/2`` | 3 | 496 |
| Costs | ``d(d+1)/2`` pairs, each of ``d`` residuals with a Huber kernel, depending on the whole variable | 6 | 528 |
| Residuals in total | ``d^2(d+1)/2`` | 18 | 16896 |
| Jacobian | ``d^2(d+1)/2 \times d(d-1)/2``, dense | 18 × 3 | 16896 × 496 |
| Hessian ``\mathbf{J}^T \mathbf{J}`` | ``d(d-1)/2 \times d(d-1)/2``, dense | 3 × 3 | 496 × 496 |
""",
)

# The subsection of a problem whose rows carry an error in the solution (CN3): its two plots, from `plotdir`. `heading` is
# its heading line: a `###` subsection of the optimizer section, or, on a conditioning sweep's page, which has no time
# plots (CS1), a numbered `##` section of its own
function solution_error_section(res::ProblemScalingBenchmarkResult, slug::AbstractString, plotdir::AbstractString, label::AbstractString;
                                heading::AbstractString = "### Error in the solution and iterations$(label)")
    return """

$(heading)

The first plot shows each row's relative error in the solution, ``\\lVert \\mathbf{x} - \\mathbf{x}^\\star \\rVert / \\lVert \\mathbf{x}^\\star \\rVert``, at the point it stopped, against $(res.size_metric_name) (an error below 1e-16 is drawn at 1e-16), and the second its iteration count. A row that is not `ok` at a value is missing there.

![$(res.problem) Error in the Solution$(label)]($(plotdir)/$(slug)_solution_error.png)

![$(res.problem) Iterations$(label)]($(plotdir)/$(slug)_iterations.png)
"""
end

# A conditioning sweep's takeaways (its size is fixed, so they are about accuracy, not time): for each row, the largest
# condition number up to which it solves every case (`ok`: converged, cost test passed and its error in the solution at
# most SOLUTION_ERROR_MAX), its error in the solution and iterations at the largest condition number, and how its
# iterations grow; then which rows solve every case. Internal
function sweep_analysis(res::ProblemScalingBenchmarkResult)
    sizes = res.sizes
    rows = sort(unique(name for sr in res.size_results for name in keys(sr.optimizer_results)))
    fmtk(k) = replace(@sprintf("%.0e", Float64(k)), "e+0" => "e", "e+" => "e")
    fmte(e) = isnan(e) ? "not recorded" : @sprintf("%.1e", e)
    lines = String[]
    all_ok = String[]
    for name in rows
        rs = [(sr.size, sr.optimizer_results[name]) for sr in res.size_results if haskey(sr.optimizer_results, name)]
        isempty(rs) && continue
        all(r -> r[2].status === :skipped, rs) && continue
        okmask = [r.status === :ok for (_, r) in rs]
        first_bad = findfirst(!, okmask)
        reach = first_bad === nothing ? "solves every case, up to κ = `$(fmtk(rs[end][1]))`" :
            first_bad == 1 ? "fails from the first case (κ = `$(fmtk(rs[1][1]))`, `$(rs[1][2].status)`)" :
            "solves every case up to κ = `$(fmtk(rs[first_bad - 1][1]))`, then `$(rs[first_bad][2].status)` at κ = `$(fmtk(rs[first_bad][1]))`"
        first_bad === nothing && push!(all_ok, "`$(name)`")
        later_ok = first_bad === nothing ? 0 : count(okmask[first_bad:end])
        later = later_ok > 0 ? " ($(later_ok) of the $(length(okmask) - first_bad + 1) cases above it are `ok` again)" : ""
        (k_last, r_last) = rs[end]
        its = [r.iterations for (_, r) in rs if r.status === :ok]
        itstr = isempty(its) ? "" : minimum(its) == maximum(its) ? "; $(minimum(its)) iterations where `ok`" :
            "; $(minimum(its))–$(maximum(its)) iterations where `ok`"
        push!(lines, "- **`$(name)`** $(reach)$(later). At κ = `$(fmtk(k_last))`: error in the solution $(fmte(r_last.solution_error))$(itstr).")
    end
    summary = isempty(all_ok) ? "No row solves every case." :
        "$(join(all_ok, ", ")) solve$(length(all_ok) == 1 ? "s" : "") every case, up to κ = `$(fmtk(sizes[end]))`."
    return """
The problem's size is fixed and only its condition number κ changes, so what this sweep measures is accuracy: whether each
row still finds the solution as the problem becomes ill-conditioned. A row is `ok` at a case when it reports convergence,
its cost passes the cost test, and its relative error in the solution, `‖x − x*‖ / ‖x*‖`, is at most
`$(SmoothOptimizerBenchmark.SOLUTION_ERROR_MAX)`; a row that claims convergence at a point further away is `wrong_solution`.
Times are in the raw data tables.

- **Summary**: $(summary)
$(join(lines, "\n"))"""
end

# The takeaway line on speed (maintainer, 2026-12-15): the fastest multi-threaded row by speed score (`speed_scores`), the rows within 10%
# of its score, and the fastest single-threaded row if that is another row. Internal
function speed_summary(res::ProblemScalingBenchmarkResult, single_threaded)
    fmt(x) = @sprintf("%.2f", x)
    mt = SmoothOptimizerBenchmark.speed_scores(res)
    isempty(mt) && return "No solver is `ok` at every $(lowercase(res.size_metric_name)) in the multi-threaded table, so none has a speed score."
    best, best_score = mt[1]
    near = [(n, sc) for (n, sc) in mt[2:end] if sc <= 1.1 * best_score]
    line = "**`$(best)`** is fastest multi-threaded, with a speed score of **$(fmt(best_score))** ($(length(mt)) solver$(length(mt) == 1 ? " is" : "s are") `ok` at every size)."
    line *= isempty(near) ? " No other solver is within 10% of it." :
        " Within 10% of it: " * join(["`$(n)` ($(fmt(sc)))" for (n, sc) in near], ", ") * "."
    if single_threaded !== nothing
        st = SmoothOptimizerBenchmark.speed_scores(single_threaded)
        if isempty(st)
            line *= " No solver is `ok` at every size in the single-threaded table."
        elseif st[1][1] != best
            line *= " Single-threaded, **`$(st[1][1])`** is fastest, with a score of **$(fmt(st[1][2]))**."
        else
            line *= " It is also fastest single-threaded ($(fmt(st[1][2])))."
        end
    end
    return line
end

function generate_problem_markdown(res::ProblemScalingBenchmarkResult, slug::String; single_threaded=nothing)
    target_model_name = isempty(res.size_results) ? "Standard" : first(res.size_results).target_model
    num_sizes = length(res.sizes)

    # Compute data-driven highlights at largest size with model/optimizer data
    model_summary_str = "Block-sparse and static formulations minimize heap allocations during normal-equation assembly."
    opt_summary_str = "Solvers exploiting problem sparsity and exact second-order structure achieve superior asymptotic scaling."

    if !isempty(res.size_results)
        last_sr = last(res.size_results)
        valid_m = [(k, v) for (k, v) in last_sr.model_results if !isnan(v.linsys_time_ns) && v.linsys_time_ns > 0]
        if !isempty(valid_m)
            sort!(valid_m, by = x -> x[2].linsys_time_ns)
            best_m_name, best_mr = first(valid_m)
            model_summary_str = "At $(res.size_metric_name) = `$(last_sr.size)`, **`$(best_m_name)`** achieves the fastest Cost + Linear System evaluation at **$(format_time(best_mr.linsys_time_ns))** ($(format_bytes(best_mr.linsys_bytes)) allocated)."
        end

        # Find largest size where at least one optimizer converged
        for idx in length(res.size_results):-1:1
            sr = res.size_results[idx]
            conv_opts = [(k, v) for (k, v) in sr.optimizer_results if v.converged && !isnan(v.time_ns) && v.time_ns > 0]
            if !isempty(conv_opts)
                sort!(conv_opts, by = x -> x[2].time_ns)
                best_o_name, best_or = first(conv_opts)
                n_total = length(sr.optimizer_results)
                opt_summary_str = "At $(res.size_metric_name) = `$(sr.size)` ($(length(conv_opts))/$(n_total) solvers converged), **`$(best_o_name)`** is fastest at **$(format_time(best_or.time_ns))** ($(best_or.iterations) iterations, final cost `$(@sprintf("%.2e", best_or.final_cost))`)."
                break
            end
        end
    end

    has_phase1 = !isempty(res.size_results) && any(sr -> length(sr.model_results) > 1, res.size_results)
    # A conditioning sweep (CS1) has no time plots, as `generate_all_plots` makes none for it: its page has the error in the
    # solution and the iterations in their place, and its sections are numbered without a gap
    sweep = SmoothOptimizerBenchmark.is_conditioning_sweep(res)
    # Its plots show no times, so its single-threaded table would repeat them: it has none
    sweep && (single_threaded = nothing)

    phase1_section = if has_phase1
        """
## 1. Model Evaluation Scaling

The plot below shows the log-log scaling of **Pure Cost Evaluation** (dashed/dotted lines) and **Cost + Linear System Assembly** (solid/dash-dot lines) across problem sizes.

![$(res.problem) Model Evaluation Scaling](../assets/plots/$(slug)_models.png)
"""
    else
        """
## 1. Model Evaluation Scaling

This problem uses `$(target_model_name)` universally across all solvers via its built-in adapters; Phase 1 comparative model evaluation is omitted.
"""
    end

    optimizer_section = """
## 2. Optimizer Evaluation Scaling

The plot below shows the log-log scaling of **Optimizer Runtime to Convergence** across all tested solvers, each on the model given on [how the rows were run](../setup/$(slug).md) (its package's native model, or the `Standalone` model). Only `ok` rows are plotted. The number at the right of a line is that solver's speed score[^1], for the solvers `ok` at every size.

![$(res.problem) Optimizer Scaling](../assets/plots/$(slug)_optimizers.png)
$(SmoothOptimizerBenchmark.has_solution_errors(res) ? solution_error_section(res, slug, "../assets/plots", "") : "")
---
"""
    # A sweep's own first section: its two plots, or a line where its table has no error in the solution
    no_errors_line(label) = "\nNo row of this table$(label) carries an error in the solution, so it has no solution-error or iteration plot.\n"
    sweep_section = """
$(SmoothOptimizerBenchmark.has_solution_errors(res) ?
    solution_error_section(res, slug, "../assets/plots", ""; heading = "## 1. Error in the Solution and Iterations") :
    "## 1. Error in the Solution and Iterations\n" * no_errors_line(""))
The size is fixed, so this problem has no model-evaluation or runtime plot; the times are in the raw data tables.

---
"""
    plot_sections = sweep ? sweep_section : phase1_section * "\n---\n\n" * optimizer_section
    st_n, raw_n, analysis_n = sweep ? (single_threaded === nothing ? (0, 2, 3) : (2, 3, 4)) :
        (single_threaded === nothing ? (0, 3, 4) : (3, 4, 5))

    single_threaded_section = if single_threaded === nothing
        ""
    else
        st_phase1 = !sweep && any(sr -> length(sr.model_results) > 1, single_threaded.size_results)
        model_plot = st_phase1 ? "\n![$(res.problem) Model Evaluation Scaling, 1 thread](../assets/plots/single_threaded/$(slug)_models.png)\n" : ""
        optimizer_plot = sweep ? "" : "\n![$(res.problem) Optimizer Scaling, 1 thread](../assets/plots/single_threaded/$(slug)_optimizers.png)\n"
        st_error_plots = SmoothOptimizerBenchmark.has_solution_errors(single_threaded) ?
            solution_error_section(single_threaded, slug, "../assets/plots/single_threaded", ", 1 thread") :
            sweep ? no_errors_line(", 1 thread") : ""
        every = sweep ? "condition number" : "size"
        """
## $(st_n). Single-Threaded Results

The same benchmark with Julia, NLLSModel and BLAS on one thread (Julia started with `-t 1`, and `set_benchmark_threads!(numthreads = 1, blas_threads = 1)`),
stored separately from the multi-threaded table. Comparing the two shows what threading gains or costs at each $(every).$(sweep ? "" : " The numbers at the right of the runtime plot's lines are this table's speed scores[^1].")
$(model_plot)$(optimizer_plot)$(st_error_plots)
- [View Single-Threaded Raw Benchmark Results Data (Markdown Table)](../data/single_threaded/$(slug).md)

---
"""
    end

    model_summary_line = has_phase1 ? "- **Model Efficiency**: $(model_summary_str)" : "- **Model Architecture**: Handled universally via `$(target_model_name)` with built-in zero-allocation adapters."

    derivatives = problem_derivatives(res.problem)
    md = """
# $(res.problem)

- **Category**: `$(res.category)`
- **Scaling Metric**: $(res.size_metric_name)
- **Problem Sizes Evaluated**: $(join(res.sizes, ", ")) ($(num_sizes) sizes)
- **Standard Baseline Model for Optimizers**: `$(target_model_name)`
- **Derivatives**: $(derivatives)

$(DERIVATIVES_NOTES[slug])

---

## The Problem

$(PROBLEM_DESCRIPTIONS[slug])
---

$(haskey(PROBLEM_NOTES, slug) ? PROBLEM_NOTES[slug] * "\n" : "")$(plot_sections)
$(single_threaded_section)
## $(raw_n). Raw Data

The full numeric benchmark measurements (cost, linear system assembly times, outer iterations, memory, and convergence status across all sizes) are persisted in the streaming Markdown data file, and how each row was run is on a page of its own:

- [View Full Raw Benchmark Results Data (Markdown Table)](../data/$(slug).md)
- [How the rows were run: the recommender's output, the model each row runs on and its stopping criteria](../setup/$(slug).md)

---

## $(analysis_n). Analysis & Key Takeaways

$(sweep ? sweep_analysis(res) : """$(model_summary_line)
- **Speed across sizes**[^1]: $(speed_summary(res, single_threaded))
- **Convergence Filtering**: Only runs satisfying universal convergence tolerances (`gtol = $(DEFAULT_GTOL)`, `xtol = $(DEFAULT_XTOL)`, `ftol = $(DEFAULT_FTOL)`) within `$(DEFAULT_MAXITERS)` iterations and `$(DEFAULT_MAXTIME)s` are plotted.

[^1]: A solver's speed score is the geometric mean, over all sizes, of its time over the fastest `ok` time at that size, for the solvers `ok` at every size. Values therefore indicate how many times slower that method is than the fastest, and a value of 1 means fastest at every size.""")
"""

    return md
end
