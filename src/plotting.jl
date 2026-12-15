# Plotting utilities for SmoothOptimizerBenchmark scaling analysis
ENV["GKSwstype"] = "100" # Headless GR backend
using Plots
using Printf

export problem_slug, plot_model_scaling, plot_optimizer_scaling, plot_solution_error, plot_iterations, generate_all_plots

"""
    problem_slug(name::String) -> String

Converts a human-readable problem title into a filename-friendly slug.
"""
function problem_slug(name::String)
    lower = lowercase(name)
    if occursin("sparse multi-dimensional rosenbrock", lower)
        return "rosenbrock_sparse"
    elseif occursin("dense multi-dimensional rosenbrock", lower)
        return "rosenbrock_dense"
    elseif occursin("robust exponential curve fitting", lower)
        # Before the next branch, which matches this name too
        return "curve_fitting_robust"
    elseif occursin("exponential curve fitting", lower)
        return "curve_fitting"
    elseif occursin("affine alignment", lower)
        return "affine_alignment"
    elseif occursin("pose chain", lower)
        return "pose_chain"
    elseif occursin("ode boundary value problem", lower) || occursin("ode_bvp", lower) || occursin("bratu", lower)
        return "ode_bvp"
    elseif occursin("bundle adjustment", lower)
        return "bundle_adjustment"
    elseif occursin("procrustes", lower)
        return "robust_procrustes"
    elseif occursin("polynomial fitting", lower)
        return "polynomial_fitting"
    elseif occursin("dense conditioning sweep", lower)
        return "conditioning_dense"
    elseif occursin("sparse conditioning sweep", lower)
        return "conditioning_sparse"
    else
        return replace(replace(lower, " " => "_"), "(" => "", ")" => "")
    end
end

# Log-scale x-axis settings for a size sweep: the sizes are integers, so the ticks are integers written plainly, with no
# exponents. Sizes all at most 32 get power-of-2 ticks within the range and limits just outside the smallest and largest
# sizes; larger ranges get the ticks of `integer_log_ticks`, only the powers of 10 if that gives more than 10. Internal,
# so a comment and not a docstring (the API page documents every docstring)
function size_axis(sizes)
    lo, hi = minimum(sizes), maximum(sizes)
    if hi <= 32
        ticks = [2^k for k in 0:5 if lo <= 2^k <= hi]
        return (xticks = (ticks, string.(ticks)), xlims = (0.9 * lo, 1.125 * hi))
    end
    ticks = integer_log_ticks(lo, hi)
    if length(ticks) > 10
        powers = filter(t -> t == 10^round(Int, log10(t)), ticks)
        isempty(powers) || (ticks = powers)
    end
    return (xticks = (ticks, string.(ticks)),)
end

# The color of each package's models and rows, alphabetically by package (IND8); the colors are as they were (decision 9)
const MODEL_COLORS = ("BundleAdjustmentModels" => :teal, "JuMP" => :forestgreen, "Manifolds" => :blue, "NLLSModel" => :red,
                      "Standalone" => :blue)
const OPTIMIZER_COLORS = ("CaNNOLeS" => :chocolate, "Ipopt" => :purple, "JSOSolvers" => :forestgreen, "LeastSquaresOptim" => :blue,
                          "MadNLP" => :teal, "Manopt" => :blue, "NonlinearSolve" => :deeppink, "Optim" => :darkorange,
                          "SecondOrderOptimization" => :red)
function package_color(colors, package::AbstractString)
    idx = findfirst(p -> first(p) == package, colors)
    return idx === nothing ? :black : last(colors[idx])
end

"""
    model_style(m_name::String) -> (Symbol, Symbol, Symbol, Symbol)

Maps a model formulation name to a consistent (color, marker, linsys_style, cost_style) tuple:
- A color for each package, the part of the name before `" ("` (`MODEL_COLORS`; `:black` for any other):
  - BundleAdjustmentModels: :teal
  - JuMP: :forestgreen (matches JSOSolvers)
  - Manifolds: :blue (matches Manopt)
  - NLLSModel: :red (matches SecondOrderOptimization)
  - Standalone: :blue
- Different flavours within the same package use distinct markers and linestyles:
  - Standard / Static: :circle marker, :solid linsys, :dash cost
  - Specialized: :square marker, :dashdot linsys, :dot cost
  - ManifoldVar: :diamond marker, :dash linsys, :dot cost
  - Sparse: :utriangle marker, :solid linsys, :dash cost
"""
function model_style(m_name::String)
    name_lower = lowercase(m_name)

    # 1. Package color, by the model's package
    color = package_color(MODEL_COLORS, row_package(m_name))

    # 2. Flavour point marker and linestyles (linsys_style, cost_style)
    if occursin("specialized", name_lower)
        marker = :square
        linsys_style = :dashdot
        cost_style = :dot
    elseif occursin("manifoldvar", name_lower)
        marker = :diamond
        linsys_style = :dash
        cost_style = :dot
    elseif occursin("sparse", name_lower)
        marker = :utriangle
        linsys_style = :solid
        cost_style = :dash
    else
        marker = :circle
        linsys_style = :solid
        cost_style = :dash
    end

    return color, marker, linsys_style, cost_style
end

"""
    compute_mean_ranks(item_names::Vector{String}, sizes, get_time::Function) -> Dict{String, Float64}

Computes the mean rank per size for each item in `item_names`.
At each size `j`, items are ranked from 1 (fastest) to K (slowest).
Items that failed or have NaN/Inf time receive the worst rank.
Returns a dictionary mapping item name to its mean rank across all sizes.
"""
function compute_mean_ranks(item_names::Vector{String}, sizes, get_time::Function)
    n_items = length(item_names)
    n_sizes = length(sizes)
    if n_items == 0 || n_sizes == 0
        return Dict{String, Float64}()
    end

    rank_sums = Dict{String, Float64}(name => 0.0 for name in item_names)

    for (j, sz) in enumerate(sizes)
        times_at_sz = Float64[]
        for name in item_names
            t = get_time(name, j)
            val = (!isnan(t) && t > 0 && isfinite(t)) ? t : Inf
            push!(times_at_sz, val)
        end

        perm = sortperm(times_at_sz)
        i = 1
        while i <= n_items
            j_end = i
            while j_end < n_items && times_at_sz[perm[j_end + 1]] == times_at_sz[perm[i]]
                j_end += 1
            end
            avg_rank = (i + j_end) / 2.0
            for k in i:j_end
                name = item_names[perm[k]]
                rank_sums[name] += avg_rank
            end
            i = j_end + 1
        end
    end

    return Dict{String, Float64}(name => rank_sums[name] / n_sizes for name in item_names)
end

# A size-scaling problem's speed scores: at each size, each `ok` row's time over the fastest `ok` row's time; a row's
# score is the geometric mean of its ratios over all sizes, for the rows `ok` at every size (1 = fastest at every size).
# Returns (name, score) pairs, best first. Internal, so a comment
# and not a docstring
function speed_scores(res::ProblemScalingBenchmarkResult)
    okt(r) = r.status === :ok && isfinite(r.time_ns) && r.time_ns > 0
    srs = filter(sr -> !isempty(sr.optimizer_results), res.size_results)
    isempty(srs) && return Tuple{String, Float64}[]
    names = sort(unique(n for sr in srs for n in keys(sr.optimizer_results)))
    everywhere = filter(n -> all(sr -> haskey(sr.optimizer_results, n) && okt(sr.optimizer_results[n]), srs), names)
    scores = Tuple{String, Float64}[]
    for n in everywhere
        logs = [log(sr.optimizer_results[n].time_ns / minimum(r.time_ns for r in values(sr.optimizer_results) if okt(r))) for sr in srs]
        push!(scores, (n, exp(sum(logs) / length(logs))))
    end
    return sort(scores; by = last)
end


"""
    plot_model_scaling(res::ProblemScalingBenchmarkResult; outdir=DEFAULT_PLOTS_DIR, title_suffix="") -> String

Generates a log-log scaling plot of model evaluation time vs problem size.
Saves the plot as a PNG image in `outdir` and returns the file path. `title_suffix` is appended to the title
(for example `" (1 thread)"` for the single-threaded table).
"""
function plot_model_scaling(res::ProblemScalingBenchmarkResult; outdir=DEFAULT_PLOTS_DIR, title_suffix::AbstractString="")
    mkpath(outdir)
    slug = problem_slug(res.problem)
    filepath = joinpath(outdir, "$(slug)_models.png")

    sizes = [Float64(s) for s in res.sizes]

    # Collect distinct model names across all sizes
    all_models = String[]
    for s_res in res.size_results
        for m_name in keys(s_res.model_results)
            if !(m_name in all_models)
                push!(all_models, m_name)
            end
        end
    end

    # If a problem has <= 1 models (e.g. Phase 1 model comparison omitted), do not generate a model plot
    if length(all_models) <= 1
        isfile(filepath) && rm(filepath; force=true)
        return ""
    end

    # Rank models according to their mean rank per size (slowest at top, fastest at bottom)
    get_model_time(m_name, j) = begin
        s_res = res.size_results[j]
        if haskey(s_res.model_results, m_name)
            mr = s_res.model_results[m_name]
            if !isnan(mr.linsys_time_ns) && mr.linsys_time_ns > 0
                return mr.linsys_time_ns
            end
        end
        return Inf
    end
    model_mean_ranks = compute_mean_ranks(all_models, sizes, get_model_time)
    sort!(all_models, by = m -> (model_mean_ranks[m], m), rev = true)

    plot_kwargs = size_axis(sizes)

    p = plot(
        title = "$(res.problem): Model Evaluation Scaling$(title_suffix)",
        xlabel = res.size_metric_name * " (log scale)",
        ylabel = "Evaluation Time (μs, log scale)",
        xscale = :log10,
        yscale = :log10,
        legend = :topleft,
        grid = true,
        size = (850, 550),
        dpi = 150;
        plot_kwargs...
    )

    for m_name in all_models
        cost_times = Float64[]
        linsys_times = Float64[]
        valid_sizes = Float64[]

        for (j, s_res) in enumerate(res.size_results)
            if haskey(s_res.model_results, m_name)
                mr = s_res.model_results[m_name]
                # convert ns to microseconds
                c_us = mr.cost_time_ns / 1e3
                ls_us = mr.linsys_time_ns / 1e3
                if !isnan(c_us) && c_us > 0 && !isnan(ls_us) && ls_us > 0
                    push!(valid_sizes, sizes[j])
                    push!(cost_times, c_us)
                    push!(linsys_times, ls_us)
                end
            end
        end

        c_color, m_shape, linsys_style, cost_style = model_style(m_name)

        if !isempty(valid_sizes)
            # Linear system assembly curve (solid, slower -> plotted first)
            plot!(
                p, valid_sizes, linsys_times,
                label = "$(m_name) (Cost + Linsys)",
                linestyle = linsys_style,
                color = c_color,
                markershape = m_shape,
                markerstrokecolor = c_color,
                markersize = 5,
                linewidth = 2.0
            )
            # Cost evaluation curve (dashed, faster -> plotted second)
            plot!(
                p, valid_sizes, cost_times,
                label = "$(m_name) (Cost)",
                linestyle = cost_style,
                color = c_color,
                markershape = m_shape,
                markerstrokecolor = c_color,
                markersize = 4,
                linewidth = 1.5
            )
        end
    end

    savefig(p, filepath)
    return filepath
end

"""
    optimizer_style(opt_name::String) -> (Symbol, Symbol, Symbol)

Maps an optimizer name to a consistent (color, linestyle, marker) tuple:
- Single color per package across all benchmark problems, by the row's package (`row_package`, `OPTIMIZER_COLORS`;
  `:black` for any other):
  - CaNNOLeS: :chocolate
  - Ipopt: :purple
  - JSOSolvers: :forestgreen
  - LeastSquaresOptim: :blue
  - MadNLP: :teal
  - Manopt: :blue
  - NonlinearSolve: :deeppink
  - Optim: :darkorange
  - SecondOrderOptimization: :red
- Each package has one row (I1), drawn :solid with :circle; a row whose name says it is a dogleg or other trust-region
  method (as rows did before each package had one) is drawn :dash with :square
"""
function optimizer_style(opt_name::String)
    name_lower = lowercase(opt_name)

    # 1. Package color, by the row's package
    color = package_color(OPTIMIZER_COLORS, row_package(opt_name))

    # 2. Flavour linestyle & marker
    if occursin("dogleg", name_lower) || occursin("trustregion", name_lower) || occursin("trust_region", name_lower) || occursin("tron", name_lower)
        linestyle = :dash
        marker = :square
    else
        linestyle = :solid
        marker = :circle
    end

    return color, linestyle, marker
end

"""
    plot_optimizer_scaling(res::ProblemScalingBenchmarkResult; outdir=DEFAULT_PLOTS_DIR, title_suffix="") -> String

Generates a log-log scaling plot of optimizer execution time vs problem size.
Saves the plot as a PNG image in `outdir` and returns the file path. `title_suffix` is appended to the title
(for example `" (1 thread)"` for the single-threaded table).
"""
function plot_optimizer_scaling(res::ProblemScalingBenchmarkResult; outdir=DEFAULT_PLOTS_DIR, title_suffix::AbstractString="")
    mkpath(outdir)
    slug = problem_slug(res.problem)
    filepath = joinpath(outdir, "$(slug)_optimizers.png")

    sizes = [Float64(s) for s in res.sizes]

    # Collect distinct optimizer names from optimizer_results
    all_optimizers = String[]
    for s_res in res.size_results
        for opt_name in keys(s_res.optimizer_results)
            if !(opt_name in all_optimizers)
                push!(all_optimizers, opt_name)
            end
        end
    end

    # Rank optimizers according to their mean rank per size (slowest at top, fastest at bottom)
    get_opt_time(opt_name, j) = begin
        s_res = res.size_results[j]
        opt_r = get(s_res.optimizer_results, opt_name, nothing)
        if opt_r !== nothing && opt_r.converged && !isnan(opt_r.time_ns) && opt_r.time_ns > 0
            return opt_r.time_ns
        else
            return Inf
        end
    end
    opt_mean_ranks = compute_mean_ranks(all_optimizers, sizes, get_opt_time)
    sort!(all_optimizers, by = o -> (opt_mean_ranks[o], o), rev = true)

    plot_kwargs = size_axis(sizes)

    p = plot(
        title = "$(res.problem): Optimizer Convergence Scaling$(title_suffix)",
        xlabel = res.size_metric_name * " (log scale)",
        ylabel = "Runtime (ms, log scale)",
        xscale = :log10,
        yscale = :log10,
        legend = :topleft,
        grid = true,
        size = (850, 550),
        dpi = 150;
        plot_kwargs...
    )

    plotted_count = 0
    for opt_name in all_optimizers
        run_times = Float64[]

        for (j, s_res) in enumerate(res.size_results)
            opt_r = get(s_res.optimizer_results, opt_name, nothing)
            # Only show times for optimizers that actually converged based on convergence criteria;
            # points that did not converge are missing (set to NaN).
            if opt_r !== nothing && opt_r.converged && !isnan(opt_r.time_ns) && opt_r.time_ns > 0
                # convert ns to milliseconds
                push!(run_times, opt_r.time_ns / 1e6)
            else
                push!(run_times, NaN)
            end
        end

        if any(!isnan, run_times)
            plotted_count += 1
            c_color, l_style, m_shape = optimizer_style(opt_name)
            m_size = 5
            plot!(
                p, sizes, run_times,
                label = opt_name,
                color = c_color,
                linestyle = l_style,
                markershape = m_shape,
                markerstrokecolor = c_color,
                markersize = m_size,
                linewidth = 2.0
            )
        end
    end

    if plotted_count == 0
        plot!(p, [sizes[1]], [NaN], label="(no converged solvers)", ylims=(0.01, 1000.0))
    else
        label_speed_scores!(p, res, sizes)
    end

    savefig(p, filepath)
    return filepath
end

# A speed score to two significant figures, written plainly: 1.0, 2.8, 25, 730 (maintainer, 2026-12-15). Internal
function format_speed_score(sc::Real)
    sc <= 0 && return "0"
    d = floor(Int, log10(sc))                 # the power of 10 of its first significant figure
    r = round(sc; sigdigits = 2)
    floor(Int, log10(r)) > d && (d += 1)      # 9.96 rounds to 10
    return d >= 1 ? string(round(Int, r)) : @sprintf("%.*f", 1 - d, r)
end

# Writes each scored row's speed score (`speed_scores`), to two significant figures (`format_speed_score`), right of the plot, against the end of its
# line, in the order of the lines at the largest size, spread apart where they would overlap, each joined to its line's
# end by a short black line (maintainer, 2026-12-15). Widens the x-axis to make room, and fixes the y-axis to the data
# so that the spreading is computed in its frame. Internal
function label_speed_scores!(p, res::ProblemScalingBenchmarkResult, sizes)
    scores = speed_scores(res)
    isempty(scores) && return p
    last_sr = res.size_results[end]
    ends = [(n, last_sr.optimizer_results[n].time_ns / 1e6, sc) for (n, sc) in scores]
    # the y-range, in log10, of every plotted point
    ys = [r.time_ns / 1e6 for sr in res.size_results for r in values(sr.optimizer_results)
          if r.converged && isfinite(r.time_ns) && r.time_ns > 0]
    ylo, yhi = log10(minimum(ys)), log10(maximum(ys))
    yspan = max(yhi - ylo, 1.0)
    ylo, yhi = ylo - 0.05 * yspan, yhi + 0.05 * yspan
    gap = 0.045 * (yhi - ylo)                            # the least space between two labels, in log10
    # the labels top to bottom, in the order of the line ends; pushed down, then back up if they leave the axis
    sort!(ends; by = e -> -e[2])
    pos = [log10(e[2]) for e in ends]
    for i in 2:length(pos)
        pos[i] = min(pos[i], pos[i - 1] - gap)
    end
    lowest = ylo + 0.5 * gap
    if pos[end] < lowest
        pos[end] = lowest
        for i in length(pos)-1:-1:1
            pos[i] = max(pos[i], pos[i + 1] + gap)
        end
    end
    xlo, xhi = log10(minimum(sizes)), log10(maximum(sizes))
    xspan = max(xhi - xlo, 0.3)
    x_end = maximum(sizes)
    x_elbow, x_text = 10^(xhi + 0.04 * xspan), 10^(xhi + 0.06 * xspan)
    xmin = haskey(size_axis(sizes), :xlims) ? size_axis(sizes).xlims[1] : 10^(xlo - 0.02 * xspan)
    plot!(p; xlims = (xmin, 10^(xhi + 0.14 * xspan)), ylims = (10^ylo, 10^max(yhi, pos[1] + 0.5 * gap)))
    for ((n, y, sc), py) in zip(ends, pos)
        plot!(p, [x_end, x_elbow, x_text * 0.995], [y, 10^py, 10^py]; color = :black, linewidth = 0.8, label = "")
        annotate!(p, x_text, 10^py, text(format_speed_score(sc), 8, :left, :black))
    end
    return p
end

"""
    generate_all_plots(results::Vector{ProblemScalingBenchmarkResult}; outdir=DEFAULT_PLOTS_DIR, title_suffix="") -> Dict{String, Tuple{String, String}}

Generates both model and optimizer log-log scaling plots for all benchmarked problems, and, for a problem whose rows
carry an error in the solution, its solution-error and iteration plots (`plot_solution_error`, `plot_iterations`).
A conditioning sweep, whose size is fixed, has no model or optimizer plot: only its solution-error and iteration plots
are made, any earlier model or optimizer plot of it in `outdir` is deleted, and its paths are `("", "")`.
"""
function generate_all_plots(results::Vector{ProblemScalingBenchmarkResult}; outdir=DEFAULT_PLOTS_DIR, title_suffix::AbstractString="")
    paths = Dict{String, Tuple{String, String}}()
    for res in results
        paths[res.problem] = plot_problem(res; outdir, title_suffix)
    end
    return paths
end

# The plots of one problem (`generate_all_plots`, `update_problem_plots`): the model and optimizer plots unless it is a
# conditioning sweep (CS1), whose time plots would be flat lines against the condition number, then its solution-error and
# iteration plots where its rows carry an error in the solution (CN3). Returns the model and optimizer plots' paths
function plot_problem(res::ProblemScalingBenchmarkResult; outdir=DEFAULT_PLOTS_DIR, title_suffix::AbstractString="")
    if is_conditioning_sweep(res)
        slug = problem_slug(res.problem)
        for kind in ("models", "optimizers")
            rm(joinpath(outdir, "$(slug)_$(kind).png"); force=true)
        end
        paths = ("", "")
    else
        paths = (plot_model_scaling(res; outdir, title_suffix), plot_optimizer_scaling(res; outdir, title_suffix))
    end
    plot_solution_error_and_iterations(res; outdir, title_suffix)
    return paths
end

# The two plots of a problem whose rows carry an error in the solution (CN3): only a problem that states its solution has
# them (the two conditioning sweeps)

"""
    has_solution_errors(res::ProblemScalingBenchmarkResult) -> Bool

Whether some row of `res` has a finite error in the solution: exactly then are its solution-error and iteration plots made.
"""
has_solution_errors(res::ProblemScalingBenchmarkResult) =
    any(sr -> any(r -> isfinite(r.solution_error), values(sr.optimizer_results)), res.size_results)

# The smallest error drawn: an error below it is drawn at it
const SOLUTION_ERROR_FLOOR = 1e-16

# The rows the solution-error and iteration plots draw: `ok`, and `wrong_solution`, whose error is what the plot shows
const SWEEP_PLOTTED_STATUSES = (:ok, :wrong_solution)

# One line per row against the sweep value, both axes logarithmic, from `value(r)` of each plotted row (NaN to leave a
# point out), saved to `filepath`

function plot_rows_against_sweep(res::ProblemScalingBenchmarkResult, filepath::String, value::Function; title::String, ylabel::String,
                                 integer_ticks::Bool=false)
    savefig(rows_against_sweep(res, value; title, ylabel, integer_ticks), filepath)
    return filepath
end

# The plot itself, unsaved. With `integer_ticks`, the y-axis (still logarithmic) is ticked at the integers of
# `integer_log_ticks` over the plotted values, written plainly (CS1)
function rows_against_sweep(res::ProblemScalingBenchmarkResult, value::Function; title::String, ylabel::String, integer_ticks::Bool=false)
    sizes = [Float64(s) for s in res.sizes]
    names = sort!(unique!([k for sr in res.size_results for k in keys(sr.optimizer_results)]))
    p = plot(title = title, xlabel = res.size_metric_name * " (log scale)", ylabel = ylabel, xscale = :log10, yscale = :log10,
             legend = :outertopright, grid = true, size = (950, 550), dpi = 150)
    plotted = Float64[]
    for name in names
        ys = [begin
                  r = get(sr.optimizer_results, name, nothing)
                  r !== nothing && r.status in SWEEP_PLOTTED_STATUSES ? Float64(value(r)) : NaN
              end for sr in res.size_results]
        any(isfinite, ys) || continue
        append!(plotted, filter(isfinite, ys))
        c, ls, mk = optimizer_style(name)
        plot!(p, sizes, ys; label = name, color = c, linestyle = ls, markershape = mk, markerstrokecolor = c, markersize = 5,
              linewidth = 2.0)
    end
    isempty(plotted) && plot!(p, [sizes[1]], [NaN]; label = "(no ok rows)", ylims = (1e-16, 1.0))
    if integer_ticks && !isempty(plotted)
        ticks = integer_log_ticks(minimum(plotted), maximum(plotted))
        plot!(p; yticks = (ticks, string.(ticks)))
    end
    return p
end

# Tick positions for a logarithmic axis of counts from `lo` to `hi` (both positive), as plain integers (CS1): the values
# 1, 2, 5 × 10^k within the range when it spans a decade or more; when it spans less, every integer in it if there are at
# most 10, else the values 1, …, 9 × 10^k within it. Never empty: a range with no such value gets the integers nearest
# its ends. Internal, so a comment and not a docstring (the API page documents every docstring)
function integer_log_ticks(lo::Real, hi::Real)
    lo > 0 && hi >= lo || throw(ArgumentError("integer_log_ticks needs 0 < lo <= hi, got lo = $(lo), hi = $(hi)"))
    a, b = ceil(Int, lo), floor(Int, hi)
    decades = floor(Int, log10(max(a, 1))):ceil(Int, log10(max(b, 1)))
    in_range(ts) = sort!(unique!([t for t in ts if a <= t <= b]))
    ticks = if hi / lo >= 10
        in_range(m * 10^k for k in decades for m in (1, 2, 5))
    elseif b - a + 1 <= 10
        collect(a:b)
    else
        in_range(m * 10^k for k in decades for m in 1:9)
    end
    return isempty(ticks) ? unique!([floor(Int, lo), ceil(Int, hi)]) : ticks
end

"""
    plot_solution_error(res::ProblemScalingBenchmarkResult; outdir=DEFAULT_PLOTS_DIR, title_suffix="") -> String

The relative error in the solution of each `ok` and `wrong_solution` row against the sweep value, both axes logarithmic, an error below
$(SOLUTION_ERROR_FLOOR) drawn at $(SOLUTION_ERROR_FLOOR); saved as `<slug>_solution_error.png` in `outdir`.
"""
function plot_solution_error(res::ProblemScalingBenchmarkResult; outdir=DEFAULT_PLOTS_DIR, title_suffix::AbstractString="")
    mkpath(outdir)
    filepath = joinpath(outdir, "$(problem_slug(res.problem))_solution_error.png")
    return plot_rows_against_sweep(res, filepath, r -> isfinite(r.solution_error) ? max(r.solution_error, SOLUTION_ERROR_FLOOR) : NaN;
        title = "$(res.problem): Error in the Solution$(title_suffix)", ylabel = "‖x − x*‖ / ‖x*‖ (log scale)")
end

"""
    plot_iterations(res::ProblemScalingBenchmarkResult; outdir=DEFAULT_PLOTS_DIR, title_suffix="") -> String

The iteration count of each `ok` and `wrong_solution` row against the sweep value, both axes logarithmic, the y-axis ticked
at integers written plainly (1, 2, 5, 10, 20, …); saved as `<slug>_iterations.png` in `outdir`.
"""
function plot_iterations(res::ProblemScalingBenchmarkResult; outdir=DEFAULT_PLOTS_DIR, title_suffix::AbstractString="")
    mkpath(outdir)
    filepath = joinpath(outdir, "$(problem_slug(res.problem))_iterations.png")
    return plot_rows_against_sweep(res, filepath, r -> r.iterations > 0 ? r.iterations : NaN;
        title = "$(res.problem): Iterations$(title_suffix)", ylabel = "Iterations (log scale)", integer_ticks = true)
end

# The two plots, where `res` has solution errors (CN3)
function plot_solution_error_and_iterations(res::ProblemScalingBenchmarkResult; outdir=DEFAULT_PLOTS_DIR, title_suffix::AbstractString="")
    has_solution_errors(res) || return nothing
    return (plot_solution_error(res; outdir, title_suffix), plot_iterations(res; outdir, title_suffix))
end
