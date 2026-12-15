using Test
using SmoothOptimizerBenchmark
isdefined(@__MODULE__, :SMOOTHBENCH_TEST_FIXTURES) || include("fixtures.jl")

@testset "NLPModels Evaluation Recomputation and Cache Invalidation" begin
    prob = create_rosenbrock_sparse_problem()
    models = prob.generate_models(16)
    nlp_m = only(filter(m -> m.name == "JuMP", models))
    nls = nlp_m.model

    # Ensure cost evaluation computes finite cost
    cost1 = nlp_m.eval_cost()
    @test isfinite(cost1)

    # reset_nlp_cache! sets last_x back to NaN
    # (unconditionally: the objective's and the residuals' evaluators are both reached, through NLPModelsJuMP's
    # wrapper layers, so that a model benchmark never times a cache hit)
    reset_nlp_cache!(nls)
    for e in (nls.eval, nls.Feval)
        while !hasproperty(e, :backend)
            e = e.inner
        end
        @test all(isnan, e.backend.last_x)
    end
    @test SmoothOptimizerBenchmark.reset_evaluator_cache!(nls.eval)
    @test SmoothOptimizerBenchmark.reset_evaluator_cache!(nls.Feval)

    # eval_cost recomputes and returns consistent cost
    cost2 = nlp_m.eval_cost()
    @test isapprox(cost1, cost2)

    # run_model_benchmarks accurately measures recomputed cost
    res = run_model_benchmarks([nlp_m]; samples=3)
    @test res[nlp_m.name].cost_time_ns > 0
end
