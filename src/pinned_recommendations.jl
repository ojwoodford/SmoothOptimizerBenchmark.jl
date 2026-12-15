# The pinned recommendations
#
# What NLLSModel's `recommendoptimizer` returned for every case of every problem, at the thread count of each table,
# computed once by `scripts/pin_recommendations.jl` and committed in `data/pinned_recommendations.toml`. The recommender
# reads timings, so its answer can differ between runs (D3); a scaling run gives each case its pinned recommendation
# instead of asking again, so that the timings are of the same configurations however often they are rerun, and the
# configurations can be read before any timing starts. A case with no pin is asked live, as before.

const PINNED_RECOMMENDATIONS_FILE = normpath(joinpath(@__DIR__, "..", "data", "pinned_recommendations.toml"))

# A case's key: the problem's name, the table's NLLSModel thread count, and the size (a number as Float64, so that 64 and
# 64.0 are one case; any other size, a dataset's name, as its string)
pin_size_key(sz) = sz isa Real ? Float64(sz) : string(sz)
pin_key(problem::AbstractString, numthreads::Integer, sz) = (String(problem), Int(numthreads), pin_size_key(sz))

const PINNED_RECOMMENDATIONS = Ref{Union{Nothing, Dict{Tuple{String, Int, Any}, CaseRecommendation}}}(nothing)

"""
    read_pinned_recommendations(path) -> Dict

The pinned recommendations in the TOML file at `path` (`[[case]]` tables with `problem`, `numthreads`, `size`, the six
settings, `rules` and `seconds`), keyed by `pin_key`; empty if there is no file. Internal.
"""
function read_pinned_recommendations(path::AbstractString=PINNED_RECOMMENDATIONS_FILE)
    pins = Dict{Tuple{String, Int, Any}, CaseRecommendation}()
    isfile(path) || return pins
    for c in get(TOML.parsefile(path), "case", Any[])
        precision = c["precision"] == "Float32" ? Float32 : Float64
        pins[pin_key(c["problem"], c["numthreads"], c["size"])] = CaseRecommendation(Symbol(c["formulation"]),
            Symbol(c["reduction"]), Symbol(c["storage"]), Symbol(c["linsolver"]), Symbol(c["iterator"]), precision,
            Symbol.(c["rules"]), Float64(c["seconds"]))
    end
    return pins
end

# The pins of the committed file, read once
function pinned_recommendations()
    pins = PINNED_RECOMMENDATIONS[]
    pins === nothing || return pins
    return PINNED_RECOMMENDATIONS[] = read_pinned_recommendations()
end

"""
    pinned_recommendation(problem, sz; numthreads=benchmark_numthreads()) -> Union{Nothing, CaseRecommendation}

The pinned recommendation of `problem` at size `sz` for a table run with `numthreads`, or `nothing`. Internal.
"""
pinned_recommendation(problem::AbstractString, sz; numthreads::Integer=Int(dynamic(benchmark_numthreads()))) =
    get(pinned_recommendations(), pin_key(problem, numthreads, sz), nothing)

"""
    missing_pins(problems; numthreads) -> Vector{Tuple{String, Any}}

The cases (problem name, size) of `problems`, at their default sizes, that have no pinned recommendation for
`numthreads`. Internal.
"""
missing_pins(problems; numthreads::Integer) =
    [(p.name, sz) for p in problems for sz in p.default_sizes if pinned_recommendation(p.name, sz; numthreads) === nothing]

"""
    pin_toml(problem, numthreads, sz, rec::CaseRecommendation) -> String

One `[[case]]` table of the pins file. Internal.
"""
function pin_toml(problem::AbstractString, numthreads::Integer, sz, rec::CaseRecommendation)
    io = IOBuffer()
    TOML.print(io, Dict("case" => [Dict{String, Any}("problem" => String(problem), "numthreads" => Int(numthreads),
        "size" => sz isa Real ? sz : string(sz), "formulation" => string(rec.formulation), "reduction" => string(rec.reduction),
        "storage" => string(rec.storage), "linsolver" => string(rec.linsolver), "iterator" => string(rec.iterator),
        "precision" => string(rec.precision), "rules" => string.(rec.rules), "seconds" => rec.seconds)]);
        sorted=true, by=k -> something(findfirst(==(k), PIN_FIELD_ORDER), 99))
    return String(take!(io))
end
const PIN_FIELD_ORDER = ("case", "problem", "numthreads", "size", "formulation", "reduction", "storage", "linsolver",
    "iterator", "precision", "rules", "seconds")
