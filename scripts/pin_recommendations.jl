# Pins the recommendations the benchmark's SecondOrderOptimization rows run: NLLSModel's `recommendoptimizer` at every
# case of every problem, for each table's thread count, written to data/pinned_recommendations.toml (committed). A
# scaling run then gives each case its pinned recommendation instead of asking the recommender again.
#
# The recommender times factorizations, so run this with nothing else on the machine. Each problem and table runs in its
# own Julia process, as the benchmark's tables do: the multi-threaded table's pins with NLLSModel on the thread count this
# script was started with and BLAS at its default, the single-threaded table's with Julia started on `-t 1` and NLLSModel
# and BLAS on one thread.
#
#   julia --project=. -t 8 scripts/pin_recommendations.jl                 # every problem, both tables
#   PROBLEMS="Multilateration" julia --project=. -t 8 scripts/pin_recommendations.jl   # some problems; other pins kept
using SmoothOptimizerBenchmark
using Dates
using Printf
using TOML

const SB = SmoothOptimizerBenchmark

function pin_problem_process(name::AbstractString, single_threaded::Bool, out::AbstractString)
    nthreads = single_threaded ? 1 : Threads.nthreads()
    code = """
        using SmoothOptimizerBenchmark
        const SB = SmoothOptimizerBenchmark
        prob = only(p for p in SB.get_all_problems() if p.name == $(repr(String(name))))
        SB.set_benchmark_threads!(; numthreads=$nthreads, blas_threads=$(single_threaded ? 1 : nothing))
        sizes = SB.ascending_sizes(prob.default_sizes)
        # One untimed call at the smallest size compiles the recommender, as in a scaling run
        SB.case_recommendation(prob.compatible_optimizers, prob.generate_models(first(sizes)))
        open($(repr(out)), "w") do io
            for sz in sizes
                rec, why = SB.case_recommendation(prob.compatible_optimizers, prob.generate_models(sz))
                rec === nothing && error("no recommendation for \$(prob.name) at size \$(sz): \$(why)")
                print(io, SB.pin_toml(prob.name, $nthreads, sz, rec))
                println(io)
                println("  ", sz, ": ", rec.formulation, " ", rec.reduction, " ", rec.storage, " ", rec.linsolver, " ",
                        rec.iterator, " ", rec.precision); flush(stdout)
            end
        end
        """
    cmd = `$(Base.julia_cmd()) --startup-file=no --project=$(Base.active_project()) -t $nthreads -e $code`
    t = time()
    ok = success(pipeline(cmd; stdout, stderr))
    println(@sprintf("%s %s (%s table, -t %d) in %.1f s", ok ? "✓" : "✗", name,
                     single_threaded ? "single-threaded" : "multi-threaded", nthreads, time() - t))
    return ok
end

selected = haskey(ENV, "PROBLEMS") ? strip.(split(ENV["PROBLEMS"], ",")) : [p.name for p in SB.get_all_problems()]
tables = (Threads.nthreads(), 1)
fragments = mktempdir()
failed = String[]
for single_threaded in (false, true), name in selected
    out = joinpath(fragments, "$(single_threaded ? 1 : Threads.nthreads())-$(replace(name, r"[^A-Za-z0-9]" => "_")).toml")
    pin_problem_process(name, single_threaded, out) || push!(failed, "$name ($(single_threaded ? "1t" : "mt"))")
end
isempty(failed) || error("No pins written: these problems failed: $(join(failed, ", "))")

# Keep the pins of problems and tables not run now, replace the rest
path = SB.PINNED_RECOMMENDATIONS_FILE
kept = String[]
if isfile(path)
    for c in get(TOML.parsefile(path), "case", Any[])
        (c["problem"] in selected && c["numthreads"] in tables) && continue
        rec = SB.CaseRecommendation(Symbol(c["formulation"]), Symbol(c["reduction"]), Symbol(c["storage"]),
            Symbol(c["linsolver"]), Symbol(c["iterator"]), c["precision"] == "Float32" ? Float32 : Float64,
            Symbol.(c["rules"]), Float64(c["seconds"]))
        push!(kept, SB.pin_toml(c["problem"], c["numthreads"], c["size"], rec))
    end
end
mkpath(dirname(path))
open(path, "w") do io
    println(io, "# The recommendations the benchmark's SecondOrderOptimization rows run: NLLSModel's recommendoptimizer at every")
    println(io, "# case, for each table's NLLSModel thread count. Written by scripts/pin_recommendations.jl; do not edit by hand.")
    println(io, "# Last written $(Dates.format(now(), "yyyy-mm-dd HH:MM")), Julia $(VERSION), $(Sys.CPU_NAME) ($(Sys.CPU_THREADS) threads),")
    println(io, "# NLLSModel $(pkgversion(SB.NLLSModel)), SecondOrderOptimization $(pkgversion(SB.SecondOrderOptimization)).")
    println(io)
    for k in kept
        print(io, k); println(io)
    end
    for f in sort(readdir(fragments; join=true))
        write(io, read(f, String))
    end
end
println("✓ Pins written to $path")
