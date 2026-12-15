using Test
using SmoothOptimizerBenchmark
isdefined(@__MODULE__, :SMOOTHBENCH_TEST_FIXTURES) || include("fixtures.jl")
isdefined(@__MODULE__, :generate_problem_markdown) || include(joinpath(@__DIR__, "..", "scripts", "generate_docs_content.jl"))

# PP3: the problem pages, generated from an empty result or from a committed data file, and the committed pages
# themselves. Nothing here runs a benchmark. A page is read as lines; its sections are its `## ` headings. Each check
# returns the list of what it found wrong, so that it can also be run on a fixture that violates it.

const PAGES_ROOT = pkgdir(SmoothOptimizerBenchmark)
const THE_PROBLEM = "## The Problem"
const PROBLEM_SUBSECTIONS = ["### Where it is used", "### Similar problems", "### How it scales"]
const SCALES_TABLE_HEADER = "| | In terms of the size | Smallest | Largest |"
# The old label's words, built so that a search of the repository for them finds no page, script or test that uses them
const OLD_LABEL = "for " * "Solvers"

page_row_cells(line) = strip.(split(strip(line), '|')[2:end-1])

# The lines of "The Problem" section, after its heading and up to the next `## ` heading; empty if there is none
function problem_section(lines)
    i = findfirst(==(THE_PROBLEM), lines)
    i === nothing && return String[]
    j = findnext(l -> startswith(l, "## "), lines, i + 1)
    return lines[i+1:(j === nothing ? length(lines) : j - 1)]
end

# The lines of the "How it scales" subsection, up to the end of the section
function scales_subsection(lines)
    sec = problem_section(lines)
    i = findfirst(==("### How it scales"), sec)
    i === nothing && return String[]
    j = findnext(l -> startswith(l, "### "), sec, i + 1)
    return sec[i+1:(j === nothing ? length(sec) : j - 1)]
end

# Check 2: the first `## ` heading is "The Problem", and it occurs once
function check_problem_heading(lines)
    errs = String[]
    first_h2 = findfirst(l -> startswith(l, "## "), lines)
    first_h2 === nothing && return ["the page has no `## ` heading"]
    lines[first_h2] == THE_PROBLEM || push!(errs, "the first `## ` heading is $(repr(lines[first_h2])), not $(repr(THE_PROBLEM))")
    n = count(==(THE_PROBLEM), lines)
    n == 1 || push!(errs, "$(repr(THE_PROBLEM)) occurs $(n) times")
    return errs
end

# Check 3: the section's `### ` headings are the three, in order
function check_problem_subsections(lines)
    subs = filter(l -> startswith(l, "### "), problem_section(lines))
    subs == PROBLEM_SUBSECTIONS && return String[]
    return ["the section's subsections are $(repr(subs)), not $(repr(PROBLEM_SUBSECTIONS))"]
end

# Check 4: "How it scales" has the table, with its header row and the two total rows
function check_scales_table(lines)
    errs = String[]
    rows = filter(l -> startswith(l, "|"), scales_subsection(lines))
    isempty(rows) && return ["\"How it scales\" has no table"]
    strip(first(rows)) == SCALES_TABLE_HEADER || push!(errs, "the table's header row is $(repr(first(rows)))")
    for name in ("Unknowns in total", "Residuals in total")
        any(r -> startswith(r, "| $(name)"), rows) || push!(errs, "the table has no row $(repr(name))")
    end
    return errs
end

# Check 5: the header's label
function check_baseline_label(page)
    errs = String[]
    occursin("- **Standard Baseline Model for Optimizers**:", page) || push!(errs, "the page has no \"Standard Baseline Model for Optimizers\" bullet")
    occursin(OLD_LABEL, page) && push!(errs, "the page says $(repr(OLD_LABEL))")
    return errs
end

# Check 6: the header's order: the Derivatives bullet, a blank line, the derivatives paragraph, then `---`, then the section
function check_header_order(lines)
    i = findfirst(l -> startswith(l, "- **Derivatives**:"), lines)
    i === nothing && return ["the page has no `- **Derivatives**:` bullet"]
    i + 2 <= length(lines) && isempty(strip(lines[i+1])) && startswith(lines[i+2], "**Derivatives:") ||
        return ["the Derivatives bullet is not followed by a blank line and the derivatives paragraph"]
    rest = filter(l -> !isempty(strip(l)), lines[i+3:end])
    length(rest) >= 2 && rest[1] == "---" && rest[2] == THE_PROBLEM && return String[]
    return ["after the derivatives paragraph come $(repr(first(rest, 2))), not `---` and $(repr(THE_PROBLEM))"]
end

# PG1: the headings of the two sections on the page of how the rows were run
const RECOMMENDER_HEADING = "## What the recommender returned"
const ROWS_HEADING = "## Which model each row runs on, and how it stops"
const SETUP_LINK_TEXT = "How the rows were run: the recommender's output, the model each row runs on and its stopping criteria"

# PG1: the problem page's link to its page of how the rows were run is a bullet of its "Raw Data" section, after the
# raw-data link, and the optimizer plot's sentence links it too where the page has that plot; that page links back
function check_setup_links(page, setup, slug)
    errs = String[]
    lines = split(page, '\n')
    bullet = "- [$(SETUP_LINK_TEXT)](../setup/$(slug).md)"
    i = findfirst(==(bullet), lines)
    raw = findfirst(l -> occursin(r"^## \d+\. Raw Data$", l), lines)
    i === nothing && push!(errs, "the problem page has no bullet $(repr(bullet))")
    raw === nothing && push!(errs, "the problem page has no Raw Data section")
    if i !== nothing && raw !== nothing
        nxt = findnext(l -> startswith(l, "## "), lines, raw + 1)
        raw < i < something(nxt, length(lines) + 1) || push!(errs, "the link is not in the Raw Data section")
        lines[i-1] == "- [View Full Raw Benchmark Results Data (Markdown Table)](../data/$(slug).md)" ||
            push!(errs, "the link does not follow the raw-data link")
    end
    occursin("Optimizer Scaling](", page) && !occursin("each on the model given on [how the rows were run](../setup/$(slug).md)", page) &&
        push!(errs, "the optimizer plot's sentence does not link the page of how the rows were run")
    occursin("table above", page) && push!(errs, "the problem page points at a table above")
    occursin("](../problems/$(slug).md)", setup) || push!(errs, "the page of how the rows were run does not link back")
    return errs
end

# The relative links of the Markdown files under `dir` (`[text](target)` and `![alt](target)`, an anchor stripped) whose
# target is not a file, as (file, target); web addresses, in-page anchors and Documenter's `@ref` are not checked
function unresolved_links(dir)
    bad = Tuple{String, String}[]
    for (root, _, files) in walkdir(dir), f in sort(files)
        endswith(f, ".md") || continue
        path = joinpath(root, f)
        for m in eachmatch(r"\]\(([^)\s]+)", read(path, String))
            target = m.captures[1]
            occursin(r"^(https?:|mailto:|#|@)", target) && continue
            isfile(normpath(joinpath(root, first(split(target, '#'))))) || push!(bad, (path, target))
        end
    end
    return bad
end

# The numbered `## ` headings of a page, without the `## ` (CS1: numbered from 1 without a gap)
numbered_sections(page) = [l[4:end] for l in split(page, '\n') if occursin(r"^## \d+\. ", l)]

page_checks(page) = (lines = split(page, '\n');
    vcat(check_problem_heading(lines), check_problem_subsections(lines), check_scales_table(lines),
         check_baseline_label(page), check_header_order(lines)))

# The counts at the smallest and largest default size, computed by hand from the problem files (the specification's
# table); (c) below checks the smallest against the models
const PAGE_COUNTS = Dict(
    #  slug                    => (smallest, unknowns, residuals, largest, unknowns, residuals)
    "rosenbrock_sparse"    => (100, 100, 199, 75000, 75000, 149999),
    "curve_fitting"        => (64, 3, 64, 65536, 3, 65536),
    "curve_fitting_robust" => (64, 3, 64, 65536, 3, 65536),
    "polynomial_fitting"   => (4, 4, 32, 64, 64, 512),
    "conditioning_dense"   => (1.0, 100, 400, 1.0e12, 100, 400),
    "conditioning_sparse"  => (10.0, 32768, 32768, 1.0e8, 32768, 32768),
    "rosenbrock_dense"     => (2, 2, 3, 32, 32, 528),
    "multilateration"      => (2, 2, 8, 16, 16, 64),
    "affine_alignment"     => (1, 2, 4, 32, 1056, 4096),
    "pose_chain"           => (50, 150, 162, 10000, 30000, 32997),
    "ode_bvp"              => (32, 32, 32, 32768, 32768, 32768),
    "bundle_adjustment"    => (4, 96, 160, 256, 6144, 327680),
    "robust_procrustes"    => (3, 3, 18, 32, 496, 16896),
)

# The unknowns and residuals of a problem at a size, counted from the models it builds there
function counted_sizes(slug, prob, sz)
    if slug == "robust_procrustes"
        d = sz
        @test size(SmoothOptimizerBenchmark.generate_procrustes_data(d)) == (d, d * (d + 1) ÷ 2)
        return d * (d - 1) ÷ 2, d * size(SmoothOptimizerBenchmark.generate_procrustes_data(d), 2)
    end
    models = prob.generate_models(sz)
    if slug == "pose_chain"
        model = only(filter(m -> m.name == "NLLSModel (Sparse)", models)).model
        # NLLSModel.nresiduals counts the model's scalar residuals (each cost's nres, summed), so it is used here in
        # place of 3 * (N + number of loop closures)
        return 3 * length(model.variables), SmoothOptimizerBenchmark.NLLSModel.nresiduals(model)
    elseif slug == "bundle_adjustment"
        bam = models[findfirst(m -> m.model isa SmoothOptimizerBenchmark.BundleAdjustmentModel, models)].model
        return 9 * bam.ncams + 3 * bam.npnts, 2 * bam.nobs
    end
    lsp = models[findfirst(m -> m.model isa SmoothOptimizerBenchmark.LeastSquaresOptim.LeastSquaresProblem, models)].model
    return length(lsp.x), length(lsp.y)
end

# Whether a table cell holds the number n, as plain digits
holds_number(cell, n) = occursin(Regex("(?<![0-9])$(n)(?![0-9])"), cell)
holds_number(cell, n::Float64) = occursin(Regex("(?<![0-9.])\\Q$(n)\\E(?![0-9])"), cell)

@testset "Problem pages: header, The Problem section and its numbers (PP3)" begin
    # Moved from scaling_markdown_plotting.jl (DM12): a generated page states the mode in its header and says, under it,
    # what the mode means on that problem. The mode comes from the problem's definition, not from the results
    rosen_res = load_problem_markdown(joinpath(PAGES_ROOT, "docs", "src", "data", "rosenbrock_sparse.md"))
    page = generate_problem_markdown(rosen_res, "rosenbrock_sparse")
    @test occursin("- **Standard Baseline Model for Optimizers**: `Standalone (Sparse)`\n- **Derivatives**: autodiff\n\n**Derivatives: automatic.**", page)
    @test occursin("The `Standalone` model fills its residual vector and Jacobian by calling that same function", page)
    @test occursin("JuMP's own automatic differentiation", page)
    empty_result(name, cat) = ProblemScalingBenchmarkResult(name, cat, "n", Any[], SingleSizeBenchmarkResult[])
    for (name, slug, line, text) in (
            ("Multilateration", "multilateration", "analytic", "**Derivatives: analytic.** A cost of this problem depends on more than 8"),
            ("Nonlinear 3D Pose Chain", "pose_chain", "autodiff", "**Derivatives: automatic.**"),
            ("Sparse Bundle Adjustment", "bundle_adjustment", "mixed", "**Derivatives: mixed, exempt from the rule.**"),
            ("Robust Procrustes on SO(d)", "robust_procrustes", "analytic", "every model has a hand-written Jacobian"))
        p = generate_problem_markdown(empty_result(name, :small_dense), slug)
        @test occursin("- **Derivatives**: $(line)\n", p)
        @test occursin(text, p)
    end
    # The pose chain has a Standalone model (IND2): its page has the Standalone sentence
    @test occursin("The `Standalone` model fills its residual vector and Jacobian by calling that same function",
        generate_problem_markdown(empty_result("Nonlinear 3D Pose Chain", :large_sparse), "pose_chain"))
    @test_throws ArgumentError problem_derivatives("No Such Problem")

    # 1. The three dictionaries have the same keys, and every registered problem has a page
    @test Set(keys(PROBLEM_DESCRIPTIONS)) == Set(CANONICAL_PROBLEM_SLUGS)
    @test Set(keys(DERIVATIVES_NOTES)) == Set(CANONICAL_PROBLEM_SLUGS)
    @test length(CANONICAL_PROBLEM_SLUGS) == length(unique(CANONICAL_PROBLEM_SLUGS))
    @test all(p -> problem_slug(p.name) in CANONICAL_PROBLEM_SLUGS, problems)
    @test Set(keys(PAGE_COUNTS)) == Set(CANONICAL_PROBLEM_SLUGS)

    for slug in CANONICAL_PROBLEM_SLUGS
        @testset "$(slug)" begin
            prob = problems[findfirst(p -> problem_slug(p.name) == slug, problems)]
            page = generate_problem_markdown(empty_result(prob.name, prob.category), slug)
            lines = split(page, '\n')
            # 2 to 6
            @test isempty(check_problem_heading(lines))
            @test isempty(check_problem_subsections(lines))
            @test isempty(check_scales_table(lines))
            @test isempty(check_baseline_label(page))
            @test isempty(check_header_order(lines))

            # PG1: the problem page has neither the recommender's section nor the rows section, and links, at its foot, to
            # the problem's page of how its rows were run, which has both, the recommender's first, and links back
            setup = setup_page_markdown(empty_result(prob.name, prob.category), slug)
            @test !occursin(RECOMMENDER_HEADING, page) && !occursin(ROWS_HEADING, page)
            @test check_setup_links(page, setup, slug) == String[]
            @test startswith(setup, "# $(prob.name): how the rows were run\n")
            @test count(==(RECOMMENDER_HEADING), split(setup, '\n')) == 1 && count(==(ROWS_HEADING), split(setup, '\n')) == 1
            @test findfirst(RECOMMENDER_HEADING, setup) < findfirst(ROWS_HEADING, setup)
            # The problem-specific notes stay on the problem page
            @test occursin("## Bundle adjustment's rows", page) == (slug == "bundle_adjustment")
            @test occursin("## How each row gets the robust cost", page) == (slug == "curve_fitting_robust")
            @test !occursin("## Bundle adjustment's rows", setup) && !occursin("## How each row gets the robust cost", setup)

            # IND9, on the page of how the rows were run (PG1): the section on which model each row runs on and how it
            # stops: one line per row, with the model the pairing gives it and its package's criteria, then how the
            # SecondOrderOptimization row is configured; no section on the removed SecondOrderOptimization rows
            @test occursin("\n" * ROWS_HEADING * "\n", setup)
            @test !occursin("## The SecondOrderOptimization rows", setup)
            models = prob.generate_models(first(prob.default_sizes))
            for o in prob.compatible_optimizers
                m = SmoothOptimizerBenchmark.resolve_optimizer_model(o, models)
                @test occursin("| `$(o.name)` | `$(m.name)` | ", setup)
                @test !occursin("| `$(o.name)` | `$(m.name)` | ", page)
            end
            @test occursin("The `SecondOrderOptimization` row runs, at each ", setup)
            @test occursin("exactly what NLLSModel's `recommendoptimizer` returned for that case", setup)
            @test occursin("model is built up to", setup) == (slug == "affine_alignment")   # decision 18
            @test !occursin("model is built up to", page)

            # The numbers: (a) the sizes are the first and last default sizes
            small, u_small, r_small, large, u_large, r_large = PAGE_COUNTS[slug]
            @test first(prob.default_sizes) == small
            @test last(prob.default_sizes) == large
            # (b) the table's total rows hold them
            rows = Dict(first(page_row_cells(r)) => page_row_cells(r) for r in scales_subsection(lines) if startswith(r, "|"))
            @test holds_number(rows["Size"][3], small) && holds_number(rows["Size"][4], large)
            @test holds_number(rows["Unknowns in total"][3], u_small)
            @test holds_number(rows["Unknowns in total"][4], u_large)
            @test holds_number(rows["Residuals in total"][3], r_small)
            @test holds_number(rows["Residuals in total"][4], r_large)
            # (c) the smallest size's counts are the models'
            @test counted_sizes(slug, prob, small) == (u_small, r_small)
            if slug == "robust_procrustes"
                @test counted_sizes(slug, prob, large) == (u_large, r_large)
            elseif slug == "bundle_adjustment"
                # The largest size's observations, from the data alone (no models built)
                @test SmoothOptimizerBenchmark.make_synthetic_bam(large).nobs == r_large ÷ 2 == 163840
            end
        end
    end

    # CN3: a result whose rows carry an error in the solution has the two extra plots, in both tables, and its page links
    # them where they are written; a result without has neither link
    let base_res = load_problem_markdown(joinpath(PAGES_ROOT, "docs", "src", "data", "rosenbrock_sparse.md"))
        with_err(res) = ProblemScalingBenchmarkResult(res.problem, res.category, res.size_metric_name, res.sizes,
            [SingleSizeBenchmarkResult(sr.problem, sr.category, sr.size, sr.size_metric_name, sr.model_results, sr.target_model,
                 Dict(k => SmoothOptimizerBenchmark.with_solution_error(r, 1e-3) for (k, r) in sr.optimizer_results))
             for sr in res.size_results])
        res_err = with_err(base_res)
        root = mktempdir()
        generate_all_plots([res_err]; outdir=joinpath(root, "assets", "plots"))
        generate_all_plots([res_err]; outdir=joinpath(root, "assets", "plots", "single_threaded"), title_suffix=" (1 thread)")
        pg = generate_problem_markdown(res_err, "rosenbrock_sparse"; single_threaded=res_err)
        links = [m.captures[1] for m in eachmatch(r"\]\((\.\./assets/plots/[^)]*_(?:solution_error|iterations)\.png)\)", pg)]
        @test length(links) == 4
        @test all(l -> isfile(normpath(joinpath(root, "problems", l))), links)
        @test count("### Error in the solution and iterations", pg) == 2
        @test occursin("A row that is not `ok` at a value is missing there.", pg)
        @test isempty(page_checks(pg))
        pg_none = generate_problem_markdown(base_res, "rosenbrock_sparse"; single_threaded=base_res)
        @test !occursin("_solution_error.png", pg_none) && !occursin("_iterations.png", pg_none)
        # CS1: a size-swept page keeps its two time sections, numbered 1 to 5 (1 to 4 without the single-threaded table)
        @test numbered_sections(pg) == ["1. Model Evaluation Scaling", "2. Optimizer Evaluation Scaling", "3. Single-Threaded Results",
                                        "4. Raw Data", "5. Analysis & Key Takeaways"]
        @test numbered_sections(generate_problem_markdown(res_err, "rosenbrock_sparse"))[1:2] ==
              ["1. Model Evaluation Scaling", "2. Optimizer Evaluation Scaling"]
        # The speed scores' definition is a footnote of the "Speed across sizes" takeaway
        sz_page = generate_problem_markdown(res_err, "rosenbrock_sparse")
        @test occursin("**Speed across sizes**[^1]:", sz_page)
        @test occursin("\n[^1]: A solver's speed score is the geometric mean", sz_page)
        @test occursin("Values therefore indicate how many times slower that method is than the fastest", sz_page)

        # CS1: a conditioning sweep's page has neither time section and no link to a time plot; its two plots are links to
        # files the plotting made; its sections are numbered without a gap. It has no single-threaded section, given a
        # single-threaded table or not: its plots show no times
        as_sweep(res) = ProblemScalingBenchmarkResult(res.problem, res.category, "Condition Number κ", res.sizes, res.size_results)
        sweep_err = as_sweep(res_err)
        sweep_root = mktempdir()
        generate_all_plots([sweep_err]; outdir=joinpath(sweep_root, "assets", "plots"))
        generate_all_plots([sweep_err]; outdir=joinpath(sweep_root, "assets", "plots", "single_threaded"), title_suffix=" (1 thread)")
        for st in (sweep_err, nothing)
            sp = generate_problem_markdown(sweep_err, "rosenbrock_sparse"; single_threaded=st)
            @test !occursin("Model Evaluation Scaling", sp) && !occursin("Optimizer Evaluation Scaling", sp)
            @test !occursin("Optimizer Scaling", sp)
            @test !occursin("_models.png", sp) && !occursin("_optimizers.png", sp)
            sp_links = [m.captures[1] for m in eachmatch(r"\]\((\.\./assets/plots/[^)]*\.png)\)", sp)]
            @test length(sp_links) == 2
            @test all(l -> isfile(normpath(joinpath(sweep_root, "problems", l))), sp_links)
            @test numbered_sections(sp) == ["1. Error in the Solution and Iterations", "2. Raw Data", "3. Analysis & Key Takeaways"]
            @test !occursin("single_threaded", sp)
            # Its takeaways are about accuracy, not time: a line per row, and none of the time summaries
            @test occursin("what this sweep measures is accuracy", sp)
            @test !occursin("Top Converged Optimizer", sp) && !occursin("Model Efficiency", sp) && !occursin("[^1]", sp)
            @test all(n -> occursin("- **`$(n)`**", sp), unique(n for sr in sweep_err.size_results for n in keys(sr.optimizer_results)
                                                               if sr.optimizer_results[n].status !== :skipped))
            @test occursin("no model-evaluation or runtime plot; the times are in the raw data tables", sp)
            @test isempty(page_checks(sp))
        end
        # A sweep whose table has no error in the solution links no plot, and says why
        sp_none = generate_problem_markdown(as_sweep(base_res), "rosenbrock_sparse"; single_threaded=as_sweep(base_res))
        @test !occursin(".png", sp_none)
        @test count("carries an error in the solution, so it has no solution-error or iteration plot", sp_none) == 1
        @test numbered_sections(sp_none)[1:2] == ["1. Error in the Solution and Iterations", "2. Raw Data"]
        rm(sweep_root; recursive=true, force=true)
        rm(root; recursive=true, force=true)
    end

    # M2: the column "Follows the recommendation", and the section of what the recommender returned, from the data files
    SB = SmoothOptimizerBenchmark
    r1 = SB.CaseRecommendation(:hessian, :none, :dense, :cholesky, :newton, Float64, [:F_a, :RS_b, :RS_b, :L_c, :I_d], 0.0125)
    r2 = SB.CaseRecommendation(:jacobian, :none, :dense, :qr, :levenbergmarquardt, Float64, Symbol[], 0.5)
    mk(recs, errs, followed) = ProblemScalingBenchmarkResult("Multilateration", :small_dense, "Dimension d", Any[2, 3], SingleSizeBenchmarkResult[],
        Dict{Any, SB.CaseRecommendation}(recs), Dict{Any, String}(errs), Dict{Tuple{Any, String}, String}(followed))
    yes_both = mk([2 => r1, 3 => r1], [], [(2, "MadNLP") => "yes: a", (3, "MadNLP") => "yes: a", (2, "Ipopt") => "no: no counterpart: x",
        (3, "Ipopt") => "no: no counterpart: x", (2, "NonlinearSolve") => "no: too small", (3, "NonlinearSolve") => "yes: b"])
    @test follows_cell("MadNLP", [yes_both]) == "yes: a"
    @test follows_cell("Ipopt", [yes_both]) == "no: no counterpart: x"
    @test follows_cell("NonlinearSolve", [yes_both]) == "partly: b, and its default at 2 (too small)"
    @test follows_cell("SecondOrderOptimization", [yes_both]) == "yes: it runs the recommendation"
    @test follows_cell("Optim", [yes_both]) == "not recorded in this data file"
    @test follows_iterator_cell("MadNLP", [yes_both]) == "not recorded in this data file"
    its = ProblemScalingBenchmarkResult("Multilateration", :small_dense, "Dimension d", Any[2, 3], SingleSizeBenchmarkResult[],
        Dict{Any, SB.CaseRecommendation}(), Dict{Any, String}(), Dict{Tuple{Any, String}, String}(),
        Dict{Tuple{Any, String}, String}((2, "Optim") => "yes: NewtonTrustRegion()", (3, "Optim") => "no: runs NewtonTrustRegion(): Optim has no Levenberg–Marquardt"))
    @test follows_iterator_cell("Optim", [its]) == "partly: NewtonTrustRegion(), and another method at 3 (runs NewtonTrustRegion(): Optim has no Levenberg–Marquardt)"
    other = mk([2 => r2], [3 => "recommendoptimizer threw: X"], [])
    sec = recommendations_section(yes_both, other)
    @test occursin("## What the recommender returned", sec)
    @test occursin("| 2 | `newton` · `hessian` · `none` · `dense` · `cholesky` · `Float64` | 0.0125 | `levenbergmarquardt` · `jacobian`", sec)
    @test occursin("| none: recommendoptimizer threw: X | ", sec)
    @test occursin("The two tables' recommendations differ at 2.", sec)
    @test occursin("Only `SecondOrderOptimization` can follow a `Float32` recommendation", sec)
    @test !occursin("differ at", recommendations_section(yes_both, yes_both))
    @test occursin("written before the recommendations were recorded", recommendations_section(empty_result("Multilateration", :small_dense), nothing))
    # PG1: the table of rows and the recommendations are on the page of how the rows were run, not on the problem page
    pg = generate_problem_markdown(yes_both, "multilateration"; single_threaded=other)
    st = setup_page_markdown(yes_both, "multilateration"; single_threaded=other)
    @test occursin("| Row | Model | Stopping criteria given | Follows the recommended iterator | Follows the recommended linear solve |", st)
    @test occursin("| `Ipopt` | `JuMP` | ", st) && occursin(" | no: no counterpart: x |", st)
    @test occursin(sec, st)
    @test !occursin("| Row | Model |", pg) && !occursin(sec, pg)
    @test isempty(page_checks(pg))
    @test check_setup_links(pg, st, "multilateration") == String[]
    # Both are written, beside each other, and each page's links to the other resolve on disk
    pdir = mktempdir()
    ppath, spath = write_problem_pages(yes_both, "multilateration"; single_threaded=other, docs_dir=pdir)
    @test (ppath, spath) == (joinpath(pdir, "problems", "multilateration.md"), joinpath(pdir, "setup", "multilateration.md"))
    @test read(ppath, String) == pg && read(spath, String) == st
    @test isfile(normpath(joinpath(dirname(ppath), "..", "setup", "multilateration.md")))
    @test isfile(normpath(joinpath(dirname(spath), "..", "problems", "multilateration.md")))
    rm(pdir; recursive=true, force=true)
    # A fixture that breaks the link check: a problem page without the link at its foot, a setup page without the way back
    @test !isempty(check_setup_links(replace(pg, "](../setup/multilateration.md)" => "](x.md)"), st, "multilateration"))
    @test !isempty(check_setup_links(pg, replace(st, "](../problems/multilateration.md)" => "](x.md)"), "multilateration"))
    # The features page's section, generated from the mapping, is appended once and then replaced in place
    fdir = mktempdir()
    fpath = joinpath(fdir, "features.md")
    write(fpath, "# Package Features\n\n## Modelling packages\n\ntext\n")
    write_following_section(fpath)
    once = read(fpath, String)
    @test occursin(FOLLOWING_BEGIN, once) && occursin("## Following the recommendation", once)
    @test occursin("| QR of `J`, dense | no: no counterpart: ", once)
    @test occursin("yes: LeastSquaresOptim.QR()", once) && occursin("yes: linear_solver = CHOLMODSolver", once)
    write_following_section(fpath)
    @test read(fpath, String) == once
    rm(fdir; recursive=true, force=true)

    # The committed pages pass checks 2 to 6: this fails if the generator is changed and the pages are not regenerated
    for slug in CANONICAL_PROBLEM_SLUGS
        committed = read(joinpath(PAGES_ROOT, "docs", "src", "problems", "$(slug).md"), String)
        errs = page_checks(committed)
        isempty(errs) || @info "docs/src/problems/$(slug).md" errs
        @test isempty(errs)
    end

    # CS1, PG1: every relative link and image in the committed pages under docs/src (problem pages, the pages of how the rows
    # were run, the raw-data pages, the index, the features page) is to a file that exists: no page links a deleted plot
    docs_src = joinpath(PAGES_ROOT, "docs", "src")
    @test unresolved_links(docs_src) == Tuple{String, String}[]
    let d = mktempdir()
        write(joinpath(d, "a.md"), "[x](b.md) [y](https://example.com) [z](#top) [w](@ref f) ![p](gone.png) [q](a.md#s)")
        @test unresolved_links(d) == [(joinpath(d, "a.md"), "b.md"), (joinpath(d, "a.md"), "gone.png")]
        rm(d; recursive=true, force=true)
    end

    # A fixture that fails each check: the stored sparse Rosenbrock page, which passes them all, broken one way at a time
    base = page
    @test isempty(page_checks(base))
    no_section = replace(base, THE_PROBLEM * "\n" => "")
    @test !isempty(check_problem_heading(split(no_section, '\n')))
    no_subsection = replace(base, "### Similar problems\n" => "")
    @test !isempty(check_problem_subsections(split(no_subsection, '\n')))
    new_header = replace(base, SCALES_TABLE_HEADER => "| | Formula | Smallest | Largest |")
    @test !isempty(check_scales_table(split(new_header, '\n')))
    old_label = replace(base, "Standard Baseline Model for Optimizers" => "Standard Baseline Model " * OLD_LABEL)
    @test !isempty(check_baseline_label(old_label))
    # The section, from its heading to the `---` after it, moved above the derivatives paragraph
    sec_start = findfirst(THE_PROBLEM, base)
    sec_end = findnext("\n---\n", base, last(sec_start))
    section = base[first(sec_start):last(sec_end)]
    deriv = findfirst("\n**Derivatives:", base)
    moved = base[1:first(deriv)] * section * "\n" * replace(base[first(deriv)+1:end], section => ""; count=1)
    @test occursin(THE_PROBLEM, moved) && findfirst(THE_PROBLEM, moved) < findfirst("\n**Derivatives:", moved)
    @test !isempty(check_header_order(split(moved, '\n')))
end

@testset "Speed scores: geometric mean of the time over the fastest time, for the rows ok at every size" begin
    SB = SmoothOptimizerBenchmark
    orr(t, st=:ok) = SB.OptimizerResult(Float64(t), 0, 0, 3, 1.0, 0.0, st === :ok, st, "", NaN)
    size_res(sz, rows) = SB.SingleSizeBenchmarkResult("P", :general, sz, "Size", Dict{String, SB.ModelEvaluationResult}(), "M", rows)
    res(tabs) = ProblemScalingBenchmarkResult("P", :general, "Size", [1, 2], [size_res(i, t) for (i, t) in enumerate(tabs)])
    # A fastest at size 1, B at size 2 (A 2x slower there), C 1.05x B everywhere, D fastest at size 1 but not ok at size 2
    mt = res([Dict("A" => orr(100), "B" => orr(200), "C" => orr(210), "D" => orr(50)),
              Dict("A" => orr(200), "B" => orr(100), "C" => orr(105), "D" => orr(10, :timeout))])
    sc = Dict(SB.speed_scores(mt))
    @test !haskey(sc, "D")
    @test sc["A"] ≈ sqrt(2 * 2) && sc["B"] ≈ sqrt(4 * 1) && sc["C"] ≈ sqrt(4.2 * 1.05)
    s = speed_summary(mt, nothing)
    @test occursin("**`A`** is fastest multi-threaded, with a speed score of **2.00**", s) ||
          occursin("**`B`** is fastest multi-threaded, with a speed score of **2.00**", s)
    @test occursin("(2.00)", s) && occursin("Within 10% of it", s)
    # The single-threaded best is named when it is another row
    st = res([Dict("A" => orr(100), "B" => orr(300)), Dict("A" => orr(100), "B" => orr(300))])
    mt2 = res([Dict("A" => orr(300), "B" => orr(100)), Dict("A" => orr(300), "B" => orr(100))])
    @test occursin("Single-threaded, **`A`** is fastest, with a score of **1.00**", speed_summary(mt2, st))
    @test occursin("It is also fastest single-threaded", speed_summary(st, st))
    @test occursin("No solver is `ok` at every", speed_summary(res([Dict("A" => orr(1, :timeout)), Dict("A" => orr(1))]), nothing))
    # The overview page's table: a row per problem, a column per package, a hyphen where a package has no score
    tab = speed_score_table([mt], [res([Dict("A" => orr(100), "D" => orr(100)), Dict("A" => orr(100), "D" => orr(100))])])
    @test occursin("| Problem | A | B | C | D |", tab)
    # (each cell single-threaded / multi-threaded, joined by no-break spaces)
    # (the lowest of a row's scores at a thread count, and those within 10% of it, in bold)
    @test occursin("| **1.0**\u00a0/\u00a0**2.0** | -\u00a0/\u00a0**2.0** | -\u00a0/\u00a0**2.1** | **1.0**\u00a0/\u00a0- |", tab)
    @test occursin("| -\u00a0/\u00a0**2.0** | -\u00a0/\u00a0**2.1** | - |\n", speed_score_table([mt]) * "\n")
    wide = res([Dict("A" => orr(100), "B" => orr(115)), Dict("A" => orr(100), "B" => orr(115))])
    @test occursin("| -\u00a0/\u00a0**1.0** | -\u00a0/\u00a01.2 |", speed_score_table([wide]))
    # two significant figures, written plainly
    @test SmoothOptimizerBenchmark.format_speed_score.([1.0, 1.04, 2.86, 9.96, 25.2, 729.3, 0.5]) ==
          ["1.0", "1.0", "2.9", "10", "25", "730", "0.50"]
    @test occursin("Values therefore indicate how many times slower that method", tab) && !occursin("[^1]", tab)
    # A size-scaling page's runtime plot description refers to the speed score footnote
    # The robust curve-fitting pages footnote every "(fudged)" in each section but the one that explains it
    fmd = "# T\n\n- Model: `A (fudged)` and `B (fudged)`\n\n## How each row gets the robust cost\n\nwhy (fudged)\n\n## Rows\n\n| `C (fudged)` |\n"
    ftd = footnote_fudged(fmd, "1", "#How-each-row-gets-the-robust-cost")
    @test occursin("`A (fudged)`[^1] and `B (fudged)`[^1]\n", ftd) && occursin("why (fudged)\n", ftd) && occursin("| `C (fudged)`[^1] |", ftd)
    @test occursin("\n[^1]: A fudged model rewrites each residual", ftd) && occursin("(#How-each-row-gets-the-robust-cost)", ftd)
    @test footnote_fudged("# T\n\nno fudge\n", "1", "#x") == "# T\n\nno fudge\n"
    named = ProblemScalingBenchmarkResult("Sparse Multi-dimensional Rosenbrock", :general, "Size", mt.sizes, mt.size_results)
    @test occursin("speed score[^1]", generate_problem_markdown(named, "rosenbrock_sparse"))
end
