# Streaming Markdown Benchmark Storage & Deserialization
using Markdown
using Printf
using Dates

export load_problem_markdown, load_all_problem_markdown, update_problem_plots
export init_problem_markdown, append_model_evaluation, init_optimizer_section, append_optimizer_evaluation

# The short commit of the git checkout at `dir`, with "-dirty" if it has uncommitted changes to tracked files under
# `pathspec`; "unknown" if it is not a git checkout
function checkout_commit(dir, pathspec=String[])
    try
        commit = strip(read(`git -C $dir rev-parse --short HEAD`, String))
        dirty = !isempty(strip(read(`git -C $dir status --porcelain --untracked-files=no -- $pathspec`, String)))
        return dirty ? commit * "-dirty" : commit
    catch
        return "unknown"
    end
end

# This package's commit; the results the run is writing (docs/) do not make it dirty
get_git_commit() = checkout_commit(normpath(joinpath(@__DIR__, "..")), [".", ":!docs"])

# The sibling packages whose commits every results header records: all five (maintainer, 2026-11-20; D3 had dropped
# BlockLinearSystems, and DampedLinearSolve was never recorded, though the run loads both through NLLSModel)
const RECORDED_DEPENDENCIES = ("BlockLinearSystems", "DampedLinearSolve", "NLLSModel", "OptimizationVariableInterface", "SecondOrderOptimization")   # alphabetical (IND8)

# The entry file of a package loaded indirectly (not a dependency of this package), or nothing
function loaded_package_path(name::AbstractString)
    for (id, m) in Base.loaded_modules
        id.name == name && return pathof(m)
    end
    return nothing
end

# The loaded module of a recorded dependency, or nothing
function loaded_dependency(name::AbstractString)
    for (id, m) in Base.loaded_modules
        id.name == name && return m
    end
    return nothing
end

# A git checkout's root holds `.git` (a directory, or a file in a worktree)
is_git_checkout(dir) = ispath(joinpath(dir, ".git"))

# The entry of one recorded dependency in a results header (H1, D13): its commit where it was loaded from a git checkout,
# its version (`name vX.Y.Z`, from `pkgversion`) where it was not (a registry install), "unknown" if neither is known
function dependency_entry(name::AbstractString)
    id = Base.identify_package(@__MODULE__, name)
    path = id === nothing ? loaded_package_path(name) : Base.locate_package(id)
    path === nothing && return "$name unknown"
    root = dirname(dirname(path))
    is_git_checkout(root) && return "$name $(checkout_commit(root))"
    m = loaded_dependency(name)
    v = m === nothing ? nothing : pkgversion(m)
    return v === nothing ? "$name unknown" : "$name v$(v)"
end

# The commit, or the version, of each recorded dependency
dependency_commits_line() = "- **Dependency Commits**: " * join(dependency_entry.(RECORDED_DEPENDENCIES), ", ")

"""
    read_dependency_entries(filepath) -> Dict{String, String}

The dependencies a results file's header records: name ⇒ a commit (`"86c8ebe"`, possibly `-dirty`) or a version
(`"v0.1.0"`), in either of the forms `dependency_commits_line` writes (H1); empty if the header has no such line.
Internal.
"""
function read_dependency_entries(filepath::AbstractString)
    out = Dict{String, String}()
    for line in eachline(filepath)
        m = match(r"^- \*\*Dependency Commits\*\*: (.*)$", line)
        m === nothing && continue
        for entry in split(m.captures[1], ", ")
            parts = split(strip(entry), ' '; limit=2)
            length(parts) == 2 && (out[String(parts[1])] = String(parts[2]))
        end
        break
    end
    return out
end

function extract_text(x)
    if x isa String
        return x
    elseif hasfield(typeof(x), :text)
        return extract_text(x.text)
    elseif hasfield(typeof(x), :content)
        return extract_text(x.content)
    elseif x isa AbstractVector
        return join([extract_text(item) for item in x], "")
    else
        return string(x)
    end
end

function parse_size_val(s::AbstractString)
    i = tryparse(Int, s)
    i !== nothing && return i
    f = tryparse(Float64, s)
    f !== nothing && return f
    return String(s)
end

# The stopping tolerances and the status test (IT4), for the header of a results file
convergence_criteria_line() =
    "- **Convergence Criteria**: gtol=$(DEFAULT_GTOL), xtol=$(DEFAULT_XTOL), ftol=$(DEFAULT_FTOL), maxiters=$(DEFAULT_MAXITERS), maxtime=$(DEFAULT_MAXTIME)s; " *
    "a row is ok when the solver reports convergence and its final cost, evaluated by the harness, is at most " *
    "max(reference × (1 + $(STATUS_COST_RTOL)), $(STATUS_COST_START_FRAC) × start cost), the reference being the known minimum or else the lowest cost of any row at that size, " *
    "and, where the problem states its solution, its relative error in the solution is at most $(SOLUTION_ERROR_MAX) (wrong_solution if not); " *
    "a row that claims convergence and fails is local_minimum if the Gauss–Newton predicted reduction is below $(STATIONARITY_RTOL) × its cost, else above_reference"

# The thread counts in force, for the header of a results file (M17)
function threads_line()
    t = benchmark_threads()
    return "- **Threads**: NLLSModel numthreads=$(t.numthreads), Julia threads=$(t.julia_threads), BLAS threads=$(t.blas_threads)"
end

# The problem's derivative mode (DM12), for the header of a results file; the loader ignores it, so a file without it loads
function derivatives_line(derivatives::Symbol)
    derivatives in DERIVATIVE_MODES || throw(ArgumentError(
        "Unknown derivative mode $(repr(derivatives)); expected one of :autodiff, :analytic or :mixed"))
    return "- **Derivatives**: $(derivatives)"
end

"""
    init_problem_markdown(filepath::String, prob_name::String, category::Symbol, size_metric_name::String, target_model_name::String;
                          derivatives::Symbol) -> String

Initializes a problem markdown data file with metadata headers and the Model Evaluation table header, flushing immediately.
`derivatives` is the problem's derivative mode (`ProblemDefinition`'s `derivatives`), written into the header.
"""
function init_problem_markdown(filepath::String, prob_name::String, category::Symbol, size_metric_name::String, target_model_name::String;
                               derivatives::Symbol)
    dline = derivatives_line(derivatives)
    mkpath(dirname(filepath))
    open(filepath, "w") do io
        println(io, "# Benchmark Results: $(prob_name)")
        println(io)
        println(io, "- **Category**: $(category)")
        println(io, "- **Scaling Metric**: $(size_metric_name)")
        println(io, "- **Optimizer Target Model**: $(target_model_name)")
        println(io, dline)
        println(io, convergence_criteria_line())
        println(io, "- **Benchmark Date**: $(Dates.format(Dates.now(), "yyyy-mm-ddTHH:MM:SS"))")
        println(io, "- **Host CPU**: $(Sys.CPU_NAME) ($(Sys.CPU_THREADS) cores)")
        println(io, "- **OS**: $(Sys.KERNEL) ($(Sys.MACHINE))")
        println(io, "- **Julia Version**: $(VERSION)")
        println(io, threads_line())
        println(io, "- **Git Commit**: $(get_git_commit())")
        println(io, dependency_commits_line())
        println(io)
        println(io, "---")
        println(io)
        println(io, "## Model Evaluation Scaling")
        println(io)
        println(io, "| Size | Model | Cost Time (ns) | Cost Allocs | Cost Memory (bytes) | Linsys Time (ns) | Linsys Allocs | Linsys Memory (bytes) |")
        println(io, "|:---|:---|---:|---:|---:|---:|---:|---:|")
        flush(io)
    end
    return filepath
end

"""
    append_model_evaluation(filepath::String, sz, model_name::String, mr::ModelEvaluationResult)

Appends a single model evaluation result row to the Markdown file and flushes immediately.
"""
function append_model_evaluation(filepath::String, sz, model_name::String, mr::ModelEvaluationResult)
    open(filepath, "a") do io
        println(io, "| $(sz) | $(model_name) | $(mr.cost_time_ns) | $(mr.cost_allocs) | $(mr.cost_bytes) | $(mr.linsys_time_ns) | $(mr.linsys_allocs) | $(mr.linsys_bytes) |")
        flush(io)
    end
end

"""
    init_optimizer_section(filepath::String, target_model_name::String)

Appends the optimizer evaluation table header to the Markdown file and flushes immediately.
"""
function init_optimizer_section(filepath::String, target_model_name::String)
    open(filepath, "a") do io
        println(io)
        println(io, "---")
        println(io)
        println(io, "## Optimizer Evaluation Scaling")
        println(io)
        println(io, "Each row runs on its package's native model, or on the problem's Standalone model if its package has none (`resolve_optimizer_model`).")
        println(io)
        println(io, "| Size | Optimizer | Runtime (ns) | Allocs | Memory (bytes) | Iterations | Final Cost | Converged | Status | Excess Cost | Solution Error | Message |")
        println(io, "|:---|:---|---:|---:|---:|---:|---:|:---|:---|---:|---:|:---|")
        flush(io)
    end
end

"""
    append_optimizer_evaluation(filepath::String, sz, opt_name::String, r::OptimizerResult)

Appends a single optimizer result row to the Markdown file and flushes immediately.
"""
function append_optimizer_evaluation(filepath::String, sz, opt_name::String, r::OptimizerResult)
    open(filepath, "a") do io
        cost_str = isnan(r.final_cost) ? "NaN" : @sprintf("%.4e", r.final_cost)
        excess_str = isnan(r.excess_cost) ? "NaN" : @sprintf("%.4e", r.excess_cost)
        error_str = isnan(r.solution_error) ? "NaN" : @sprintf("%.4e", r.solution_error)
        println(io, "| $(sz) | $(opt_name) | $(r.time_ns) | $(r.allocs) | $(r.bytes) | $(r.iterations) | $(cost_str) | $(r.converged) | $(r.status) | $(excess_str) | $(error_str) | $(md_escape(table_message(r.message))) |")
        flush(io)
    end
end

# A message fit for one table cell: one line, no pipes, at most `maxlen` characters
function table_message(msg::AbstractString; maxlen::Int=160)
    s = strip(replace(msg, r"\s+" => " ", "|" => "/"))
    return length(s) <= maxlen ? s : first(s, maxlen - 1) * "…"
end

# Escape the characters Markdown would read as formatting (`abs_dcost` would lose its underscore)
md_escape(s::AbstractString) = replace(s, r"([\\`*_\[\]<>])" => s"\\\1")


# The rule names of a recommendation, for one table cell
rules_cell(r::CaseRecommendation) = join(string.(r.rules), ", ")

"""
    append_recommendations(filepath, sizes, recommendations, errors; pinned_sizes=Set())

Appends the section "Recommendations" (S2): one row per case, in the order of `sizes`, with the six settings of the case's
`CaseRecommendation` (`recommendations`, size ⇒ recommendation), the rules that fired and the recommender's seconds; a case
in `errors` (size ⇒ why) has no settings, and its rules cell says why. The SecondOrderOptimization row ran these settings
(D1), and the recommender's time is in no row's time (D2). The section says which cases' recommendations were pinned
(`pinned_sizes`, from `data/pinned_recommendations.toml`) and which were asked during the run. Internal.
"""
function append_recommendations(filepath::String, sizes, recommendations::AbstractDict, errors::AbstractDict;
                                pinned_sizes=Set{Any}())
    npinned = count(in(pinned_sizes), sizes)
    source = npinned == 0 ? "asked of the recommender during this run" :
        npinned == length(sizes) ? "pinned: computed before this run (`data/pinned_recommendations.toml`), not asked again" :
        "pinned (computed before this run, `data/pinned_recommendations.toml`) at sizes $(join([string(sz) for sz in sizes if sz in pinned_sizes], ", ")), asked of the recommender during this run at the others"
    open(filepath, "a") do io
        println(io)
        println(io, "---")
        println(io)
        println(io, "## Recommendations")
        println(io)
        println(io, "What NLLSModel's `recommendoptimizer` returned for each case, on the model the SecondOrderOptimization row runs on; that row ran exactly these settings. The recommendations are $(source). The recommender's time is not in any row's time.")
        println(io)
        println(io, "| Size | Formulation | Reduction | Storage | Linear Solver | Iterator | Precision | Rules | Recommender Seconds |")
        println(io, "|:---|:---|:---|:---|:---|:---|:---|:---|---:|")
        for sz in sizes
            if haskey(recommendations, sz)
                r = recommendations[sz]
                println(io, "| $(sz) | $(r.formulation) | $(r.reduction) | $(r.storage) | $(r.linsolver) | $(r.iterator) | $(r.precision) | $(md_escape(rules_cell(r))) | $(r.seconds) |")
            else
                why = get(errors, sz, "no recommendation")
                println(io, "| $(sz) | — | — | — | — | — | — | $(md_escape(table_message("no recommendation: " * why))) | NaN |")
            end
        end
        flush(io)
    end
    return filepath
end

# The Recommendations table of a results file, read back: (size ⇒ CaseRecommendation, size ⇒ why there was none)
function read_recommendations(t)
    recs = Dict{Any, CaseRecommendation}()
    errs = Dict{Any, String}()
    for row in t.rows[2:end]
        cells = [strip(extract_text(c)) for c in row]
        length(cells) < 9 && continue
        sz = parse_size_val(cells[1])
        if cells[2] == "—"
            errs[sz] = replace(String(cells[8]), r"^no recommendation: " => "")
            continue
        end
        precision = cells[7] == "Float32" ? Float32 : Float64
        rules = Symbol[Symbol(strip(x)) for x in split(cells[8], ",") if !isempty(strip(x))]
        recs[sz] = CaseRecommendation(Symbol(cells[2]), Symbol(cells[3]), Symbol(cells[4]), Symbol(cells[5]), Symbol(cells[6]),
            precision, rules, parse(Float64, cells[9]))
    end
    return recs, errs
end

"""
    append_followed(filepath, sizes, rows, followed, followed_iterators=Dict())

Appends the section "Recommendation Followed" (I1, M1): for each size and each row of `rows` in `followed` ((size, row)
⇒ `follow_cell`), the method the row ran for the case's recommended iterator (`followed_iterators`, `follow_iterator_cell`)
and what it ran of the recommended linear solve. Internal.
"""
function append_followed(filepath::String, sizes, rows, followed::AbstractDict, followed_iterators::AbstractDict=Dict{Tuple{Any, String}, String}())
    open(filepath, "a") do io
        println(io)
        println(io, "---")
        println(io)
        println(io, "## Recommendation Followed")
        println(io)
        println(io, "What each row other than SecondOrderOptimization's ran of the case's recommendation: its package's method for the recommended iterator where it has one, else its nearest, and the package's option for the recommended linear solve where it offers one, else its default.")
        println(io)
        println(io, "| Size | Row | Iterator | Linear Solve |")
        println(io, "|:---|:---|:---|:---|")
        for sz in sizes, row in rows
            haskey(followed, (sz, row)) || continue
            it = get(followed_iterators, (sz, row), "not recorded")
            println(io, "| $(sz) | $(row) | $(md_escape(table_message(it; maxlen=240))) | $(md_escape(table_message(followed[(sz, row)]; maxlen=240))) |")
        end
        flush(io)
    end
    return filepath
end

# The Recommendation Followed table, read back: ((size, row) ⇒ linear-solve cell, (size, row) ⇒ iterator cell); a file
# written before the iterator was followed has a "Linear Solve Followed" table of three columns, and no iterator cells
function read_followed(t)
    out = Dict{Tuple{Any, String}, String}()
    its = Dict{Tuple{Any, String}, String}()
    four = length(t.rows[1]) >= 4
    for row in t.rows[2:end]
        cells = [strip(extract_text(c)) for c in row]
        length(cells) < 3 && continue
        key = (parse_size_val(cells[1]), String(cells[2]))
        if four && length(cells) >= 4
            its[key] = String(cells[3])
            out[key] = String(cells[4])
        else
            out[key] = String(cells[3])
        end
    end
    return out, its
end

"""
    load_problem_markdown(filepath::String) -> ProblemScalingBenchmarkResult

Deserializes a ProblemScalingBenchmarkResult from a Markdown file using stdlib Markdown.parse, with the recommendation of
each case where the file has the section "Recommendations" (S2).
"""
function load_problem_markdown(filepath::String)::ProblemScalingBenchmarkResult
    content = read(filepath, String)
    doc = Markdown.parse(content)

    problem_name = ""
    category = :general
    size_metric_name = "Size"
    target_model_name = "Standard"

    for elem in doc.content
        if elem isa Markdown.Header && occursin("Benchmark Results:", extract_text(elem))
            h_text = extract_text(elem)
            m = match(r"Benchmark Results:\s*(.*)$", h_text)
            if m !== nothing
                problem_name = strip(m.captures[1])
            end
        elseif elem isa Markdown.List
            for item in elem.items
                line = extract_text(item)
                m = match(r"^([^:]+):\s*(.*)$", line)
                if m !== nothing
                    k = lowercase(strip(m.captures[1]))
                    v = strip(m.captures[2])
                    if k == "category"
                        category = Symbol(v)
                    elseif k == "scaling metric"
                        size_metric_name = v
                    elseif k == "optimizer target model"
                        target_model_name = v
                    end
                end
            end
        end
    end

    if isempty(problem_name)
        problem_name = replace(basename(filepath), ".md" => "")
    end

    tables = [e for e in doc.content if e isa Markdown.Table]
    models_by_size = Dict{Any, Dict{String, ModelEvaluationResult}}()
    opts_by_size = Dict{Any, Dict{String, OptimizerResult}}()
    ordered_sizes = Any[]

    model_table = nothing
    opt_table = nothing
    rec_table = nothing
    followed_table = nothing

    for t in tables
        if !isempty(t.rows)
            hdr = [lowercase(strip(extract_text(c))) for c in t.rows[1]]
            if any(h -> occursin("optimizer", h), hdr)
                opt_table = t
            elseif any(h -> occursin("model", h), hdr)
                model_table = t
            elseif any(h -> occursin("formulation", h), hdr)
                rec_table = t
            elseif any(h -> occursin("linear solve", h), hdr)
                followed_table = t
            end
        end
    end

    if model_table !== nothing
        for row in model_table.rows[2:end]
            cells = [strip(extract_text(c)) for c in row]
            length(cells) < 8 && continue
            sz = parse_size_val(cells[1])
            m_name = cells[2]
            c_time = parse(Float64, cells[3])
            c_alloc = parse(Int, cells[4])
            c_bytes = parse(Int, cells[5])
            ls_time = parse(Float64, cells[6])
            ls_alloc = parse(Int, cells[7])
            ls_bytes = parse(Int, cells[8])

            if !haskey(models_by_size, sz)
                models_by_size[sz] = Dict{String, ModelEvaluationResult}()
                push!(ordered_sizes, sz)
            end
            models_by_size[sz][m_name] = ModelEvaluationResult(c_time, c_alloc, c_bytes, ls_time, ls_alloc, ls_bytes)
        end
    end

    if opt_table !== nothing
        # Columns are found by header, so files written before a column existed still load
        hdr = [lowercase(strip(extract_text(c))) for c in opt_table.rows[1]]
        col(name) = findfirst(h -> startswith(h, name), hdr)
        c_status, c_message, c_excess, c_error = col("status"), col("message"), col("excess"), col("solution error")
        for row in opt_table.rows[2:end]
            cells = [strip(extract_text(c)) for c in row]
            length(cells) < 8 && continue
            sz = parse_size_val(cells[1])
            opt_name = cells[2]
            time_ns = parse(Float64, cells[3])
            allocs = parse(Int, cells[4])
            bytes = parse(Int, cells[5])
            iters = parse(Int, cells[6])
            final_cost = cells[7] == "NaN" ? NaN : parse(Float64, cells[7])
            converged = parse(Bool, cells[8])
            # Rows from before the status column: only convergence was recorded
            status = c_status !== nothing && c_status <= length(cells) ? Symbol(cells[c_status]) : (converged ? :ok : :not_converged)
            message = c_message !== nothing && c_message <= length(cells) ? String(cells[c_message]) : ""
            excess = c_excess !== nothing && c_excess <= length(cells) && cells[c_excess] != "NaN" ? parse(Float64, cells[c_excess]) : NaN
            sol_error = c_error !== nothing && c_error <= length(cells) && cells[c_error] != "NaN" ? parse(Float64, cells[c_error]) : NaN

            if !haskey(opts_by_size, sz)
                opts_by_size[sz] = Dict{String, OptimizerResult}()
                if !(sz in ordered_sizes)
                    push!(ordered_sizes, sz)
                end
            end
            opts_by_size[sz][opt_name] = OptimizerResult(time_ns, allocs, bytes, iters, NaN, final_cost, converged, status, message, excess, sol_error)
        end
    end

    size_results = SingleSizeBenchmarkResult[]
    for sz in ordered_sizes
        m_dict = get(models_by_size, sz, Dict{String, ModelEvaluationResult}())
        o_dict = get(opts_by_size, sz, Dict{String, OptimizerResult}())
        push!(size_results, SingleSizeBenchmarkResult(
            problem_name,
            category,
            sz,
            size_metric_name,
            m_dict,
            target_model_name,
            o_dict
        ))
    end

    # The recommendations (S2); a file written before the section existed has none
    recs, rec_errors = rec_table === nothing ? (Dict{Any, CaseRecommendation}(), Dict{Any, String}()) : read_recommendations(rec_table)

    return ProblemScalingBenchmarkResult(
        problem_name,
        category,
        size_metric_name,
        ordered_sizes,
        size_results,
        recs,
        rec_errors,
        (followed_table === nothing ? (Dict{Tuple{Any, String}, String}(), Dict{Tuple{Any, String}, String}()) : read_followed(followed_table))...
    )
end

"""
    load_all_problem_markdown(dir::String=DEFAULT_DATA_DIR) -> Vector{ProblemScalingBenchmarkResult}

Loads all `.md` benchmark result files from `dir`.
"""
function load_all_problem_markdown(dir::String=DEFAULT_DATA_DIR)::Vector{ProblemScalingBenchmarkResult}
    !isdir(dir) && return ProblemScalingBenchmarkResult[]
    files = sort(filter(f -> endswith(f, ".md"), readdir(dir; join=true)))
    return ProblemScalingBenchmarkResult[load_problem_markdown(f) for f in files]
end

"""
    update_problem_plots(slug::String; data_dir=DEFAULT_DATA_DIR, outdir=DEFAULT_PLOTS_DIR) -> Tuple{String, String}

Regenerates the plots of a single problem from its Markdown data file, as `generate_all_plots` does: the model and
optimizer plots (none for a conditioning sweep, whose paths are then `("", "")`), and its solution-error and iteration
plots where its rows carry an error in the solution.
"""
function update_problem_plots(slug::String; data_dir=DEFAULT_DATA_DIR, outdir=DEFAULT_PLOTS_DIR)
    md_file = joinpath(data_dir, "$(slug).md")
    !isfile(md_file) && error("Data file not found: $(md_file)")
    return plot_problem(load_problem_markdown(md_file); outdir)
end
