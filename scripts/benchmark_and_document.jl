# Script to run multi-size scaling benchmarks, save results, generate plots, and build docs
#
# Each problem's table runs in its own Julia process (a fresh process per problem keeps one problem's compilation from
# slowing or stalling the next): the multi-threaded table on the thread count this script was started with, NLLSModel on
# the same and BLAS at its own default (all recorded in each header), into docs/src/data/; the single-threaded table with
# Julia started on `-t 1`, and NLLSModel and BLAS on one thread, into docs/src/data/single_threaded/. The plots and pages
# are then made from every data file. Every case runs the recommendation pinned for it by scripts/pin_recommendations.jl,
# which is run first; this script stops if a case of either table has no pin.
#
#   julia --project=. -t 8 scripts/benchmark_and_document.jl              # both tables, every problem, then plots and docs
#   SKIP_MT="Multilateration,..." julia --project=. -t 8 scripts/benchmark_and_document.jl   # resume: skip finished multi-threaded tables
#   ONLY="Multilateration,..." julia --project=. -t 8 scripts/benchmark_and_document.jl      # rerun both tables of these problems only
#   REGEN_ONLY=true julia --project=. scripts/benchmark_and_document.jl    # plots and docs from the data files only
using SmoothOptimizerBenchmark
using Printf
using Dates
using Pkg

const SB = SmoothOptimizerBenchmark
const ROOT = joinpath(@__DIR__, "..")

data_dir = DEFAULT_DATA_DIR
plots_dir = DEFAULT_PLOTS_DIR
mkpath(data_dir)
mkpath(plots_dir)
mkpath(SINGLE_THREADED_DATA_DIR)

# One problem's table in a fresh Julia process; returns whether it finished
function run_problem_process(name::AbstractString, single_threaded::Bool)
    nthreads = single_threaded ? 1 : Threads.nthreads()
    code = """
        using SmoothOptimizerBenchmark
        const SB = SmoothOptimizerBenchmark
        probs = [p for p in SB.get_all_problems() if p.name == $(repr(String(name)))]
        length(probs) == 1 || error("problem not found")
        $(single_threaded ?
            "run_all_scaling_benchmarks(problems=probs, data_dir=SB.SINGLE_THREADED_DATA_DIR, numthreads=1, blas_threads=1)" :
            "run_all_scaling_benchmarks(problems=probs, data_dir=SB.DEFAULT_DATA_DIR)")
        """
    cmd = `$(Base.julia_cmd()) --startup-file=no --project=$(Base.active_project()) -t $nthreads -e $code`
    t = time()
    ok = success(pipeline(cmd; stdout, stderr))
    println(@sprintf("%s %s (%s table, -t %d) in %.1f s", ok ? "✓" : "✗", name,
                     single_threaded ? "single-threaded" : "multi-threaded", nthreads, time() - t))
    return ok
end

if get(ENV, "REGEN_ONLY", "false") != "true"
    println("================================================================================")
    println("Running SmoothOptimizerBenchmark Scaling Suite across >=10 sizes per problem...")
    println("================================================================================")

    # The resolved environment of this run (Manifest.toml is not committed), next to the results
    # (not rewritten by a partial rerun, which keeps the full run's description)
    isempty(get(ENV, "ONLY", "")) && open(joinpath(data_dir, "environment.txt"), "w") do io
        println(io, "Julia $(VERSION). Multi-threaded tables started with -t $(Threads.nthreads()), single-threaded tables with -t 1, each problem in its own process")
        Pkg.status(; mode=Pkg.PKGMODE_MANIFEST, io)
    end

    # Every case runs its pinned recommendation (scripts/pin_recommendations.jl), for both tables
    for nt in unique((Threads.nthreads(), 1))
        missing = SB.missing_pins(filter(p -> nt != 1 || !SB.is_conditioning_sweep(p), SB.get_all_problems()); numthreads=nt)
        isempty(missing) || error("$(length(missing)) cases have no pinned recommendation for numthreads = $nt, the first " *
            "$(first(missing)): run scripts/pin_recommendations.jl with -t $(Threads.nthreads()) first")
    end

    names = [p.name for p in SB.get_all_problems()]
    only_names = filter(!isempty, strip.(split(get(ENV, "ONLY", ""), ",")))
    isempty(only_names) || (filter!(in(only_names), names); length(names) == length(only_names) || error("ONLY names an unknown problem"))
    failed = String[]
    for single_threaded in (false, true)
        t_start = time()
        for name in names
            # Resuming a stopped run: SKIP_MT names (comma-separated) the problems whose multi-threaded tables are done
            !single_threaded && name in strip.(split(get(ENV, "SKIP_MT", ""), ",")) && continue
            # A conditioning sweep's pages show no times (its errors and iterations do not depend on the thread count),
            # so it has no single-threaded table
            single_threaded && SB.is_conditioning_sweep(only(p for p in SB.get_all_problems() if p.name == name)) && continue
            run_problem_process(name, single_threaded) || push!(failed, "$name ($(single_threaded ? "1t" : "mt"))")
        end
        println(@sprintf("\n✓ %s scaling benchmarks completed in %.1f seconds.\n",
                         single_threaded ? "Single-threaded" : "Multi-threaded", time() - t_start))
    end
    isempty(failed) || @warn "These tables did not finish; their data files may be partial" failed
end

# Load every table from its data file, in the canonical problem order
order = [p.name for p in SB.get_all_problems()]
load(d) = sort(SB.load_all_problem_markdown(d); by = r -> something(findfirst(==(r.problem), order), typemax(Int)))
results, results_1t = load(data_dir), load(SINGLE_THREADED_DATA_DIR)

# Generate log-log scaling plots
println("\nGenerating log-log scaling plots...")
generate_all_plots(results; outdir=plots_dir)
generate_all_plots(results_1t; outdir=SINGLE_THREADED_PLOTS_DIR, title_suffix=" (1 thread)")
println("✓ Generated model and optimizer log-log plots in: $plots_dir and $SINGLE_THREADED_PLOTS_DIR")

# Generate Documenter markdown pages
println("\nGenerating documentation markdown pages...")
include(joinpath(@__DIR__, "generate_docs_content.jl"))
docs_src_dir = joinpath(ROOT, "docs", "src")
generate_docs_markdown(results; single_threaded=results_1t, docs_dir=docs_src_dir)
println("✓ Generated Documenter pages in: $docs_src_dir")

# Re-build HTML docs using the docs project environment
println("\nBuilding HTML documentation with Documenter...")
try
    docs_dir = joinpath(ROOT, "docs")
    run(`$(Base.julia_cmd()) --startup-file=no --project=$docs_dir $(joinpath(docs_dir, "make.jl"))`)
    println("✓ HTML documentation successfully built into docs/build/")
catch err
    @warn "Failed to build HTML documentation" exception=err
end

println("\n✓ Benchmark and documentation asset pipeline finished.")
