using Test
using SmoothOptimizerBenchmark
isdefined(@__MODULE__, :SMOOTHBENCH_TEST_FIXTURES) || include("fixtures.jl")

@testset "Ill-conditioned polynomial fit: excess cost over the reference minimum (N3, N4)" begin
    SB = SmoothOptimizerBenchmark
    prob = create_polynomial_fitting_problem()
    # CN10: the size is the number of coefficients, and cond(V) is the target at every size, by the stretch of the
    # Chebyshev basis, which cond(V) rises with wherever Float64 resolves it (below 1e14; above, its singular values are
    # rounding noise), and which is 1 or more
    @test prob.default_sizes == Any[4, 5, 7, 10, 14, 19, 25, 35, 47, 64]
    for n in prob.default_sizes
        V, y = SB.polyfit_data(n)
        @test size(V) == (8n, n) && length(y) == 8n
        σ = SB.svdvals(V)
        @test abs(σ[1] / σ[end] / SB.POLYFIT_TARGET_COND - 1) <= 0.01
        s = SB.polyfit_stretch(n)
        @test 1 < s < 1e6
        @test SB.polyfit_condition(n, 1.0) < SB.POLYFIT_TARGET_COND
        c = [SB.polyfit_condition(n, exp(l)) for l in range(0, log(1e6); length=40)]
        k = something(findfirst(>(1e14), c), length(c) + 1)
        @test all(>(0), diff(c[1:k-1]))
    end
    # The basis is T_{k−1}(t/s): its first columns are 1 and t/s, scaled
    V4, _ = SB.polyfit_data(4)
    t4 = SB.polyfit_points(4) ./ SB.polyfit_stretch(4)
    @test V4[:, 1] == fill(SB.POLYFIT_SCALE, 32)
    @test V4[:, 2] ≈ SB.POLYFIT_SCALE .* t4
    @test V4[:, 3] ≈ SB.POLYFIT_SCALE .* (2 .* t4 .^ 2 .- 1)

    # PF1: each residual is ψ(V[i, :]·p) − y_i, ψ(s) = s + 0.1·σ·sin(s/σ), so J = Diagonal(ψ′(V·p))·V with ψ′ in [0.9, 1.1]:
    # cond(J) is cond(V) at the start, where ψ′ = 1.1 in every row, and within 1.1/0.9 of it at every point. The reference
    # is the global minimum: its gradient is zero in extended precision, every residual is below 8.1σ and the cost below
    # 3.28e9 there. The JuMP model has no linear residuals (the point of PF1: NLPModelsJuMP reduces affine residuals to a
    # fixed quadratic when the model is built), and agrees with the other two on cost, gradient and Gauss–Newton Hessian
    NLP = SB.NLPModels
    pf_rel(a, b) = SB.norm(a - b) / max(SB.norm(b), floatmin())
    @test SB.polyfit_response(0.0) == 0.0 && SB.polyfit_response_slope(0.0) == 1.1
    @test SB.POLYFIT_MAX_COST <= 0.5 * SB.POLYFIT_MAX_RESIDUAL^2
    for n in (4, 14, 64)
        V, y = SB.polyfit_data(n)
        κV = SB.cond(V)
        ref = SB.polyfit_reference(n)
        setprecision(BigFloat, SB.POLYFIT_PRECISION) do
            s = ref.V * ref.minimizer
            r = SB.polyfit_response.(s) .- ref.y
            @test maximum(abs, r) < SB.POLYFIT_MAX_RESIDUAL
            @test ref.minimum < SB.POLYFIT_MAX_COST
            @test ref.minimum == SB.polyfit_cost(ref.V, ref.y, ref.minimizer)
            # The gradient, against the cost's scale: zero to the extended precision's rounding
            g = ref.V' * (SB.polyfit_response_slope.(s) .* r)
            @test SB.norm(g) <= big"1e-50" * SB.norm(ref.V) * SB.norm(r)
        end
        # The excess cost at the minimizer rounded to Float64 is that rounding's: at most ½‖J·δ‖² with |ψ′| ≤ 1.1, δ the
        # rounding error (twice that, for the second-order term); the residuals are not affine, so the linear
        # least-squares solution is not the minimizer
        pstar = Float64.(ref.minimizer)
        δbound = setprecision(BigFloat, SB.POLYFIT_PRECISION) do
            Float64(0.5 * SB.norm(1.1 .* (ref.V * (big.(pstar) .- ref.minimizer)))^2)
        end
        @test 0 <= SB.polyfit_excess_cost(n, pstar) <= 2 * δbound
        q = setprecision(() -> Float64.(SB.qr(ref.V) \ ref.y), BigFloat, SB.POLYFIT_PRECISION)
        @test SB.polyfit_excess_cost(n, q) > 1e-6 * Float64(ref.minimum)
        models = prob.generate_models(n)
        nl = only(filter(m -> m.name == "NLLSModel", models)).model
        sa = only(filter(m -> m.name == "Standalone", models)).model
        jm = only(filter(m -> m.name == "JuMP", models)).model
        @test jm.nls_meta.nlin == 0
        @test jm.nls_meta.nnln == jm.nls_meta.nequ == 8n
        cb = SB.NLLSModel.nls_callbacks(deepcopy(nl); numthreads=SB.static(1))
        r1, J1 = zeros(cb.nequ), copy(cb.J0)
        r2, J2 = zeros(8n), copy(sa.J)
        g = zeros(n)
        x0 = copy(sa.x)
        @test x0 == zeros(n) && jm.meta.x0 == x0
        for x in (x0, 3 .* randn(SB.MersenneTwister(n), n), pstar)
            cb.res!(r1, x); cb.jac!(J1, x)
            sa.f!(r2, x); sa.g!(J2, x)
            @test pf_rel(r1, r2) <= 1e-12
            @test pf_rel(Matrix(J1), J2) <= 1e-12
            @test pf_rel(J2, SB.polyfit_response_slope.(V * x) .* V) <= 1e-10
            # Cost and gradient away from the minimizer, where the gradient is rounding noise (rules.md 31)
            if x !== pstar
                @test pf_rel(NLP.obj(jm, x), 0.5 * sum(abs2, r2)) <= 1e-10
                @test pf_rel(NLP.grad!(jm, x, g), J2' * r2) <= 1e-10
            end
            Jjm = Matrix(NLP.jac_residual(jm, x))
            @test pf_rel(Jjm' * Jjm, J2' * J2) <= 1e-10
            κ = SB.cond(J2)
            @test 0.9 / 1.1 * κV <= κ <= 1.1 / 0.9 * κV
            x === x0 && @test κ ≈ κV rtol = 1e-6
        end
    end

    sz = 14
    ref = SB.polyfit_reference(sz)
    models = prob.generate_models(sz)
    target = get_standard_optimizer_model(models)
    rec = case_rec(prob, models)
    res = run_optimizer_benchmarks(prob.compatible_optimizers, target; all_models=models, samples=1, recommendation=rec)
    # The one SecondOrderOptimization row runs NLLSModel's recommendation for the case (D1)
    r_soo = res["SecondOrderOptimization"]
    @test rec isa SB.CaseRecommendation
    m_nlls = only(filter(m -> m.name == "NLLSModel", models))
    @test m_nlls.model.variables[1] isa Vector{Float64}
    m_nlls.reset!()
    x_tall = Float64[]
    r_tall = optimize_soo(m_nlls; method=:lm, formulation=:jacobian, solution=x_tall)
    tall_excess = SB.polyfit_excess_cost(sz, x_tall)
    m_nlls.reset!()
    x_norm = Float64[]
    r_norm = optimize_soo(m_nlls; method=:lm, formulation=:hessian, linsolver=:cholesky, solution=x_norm)
    norm_excess = SB.polyfit_excess_cost(sz, x_norm)
    @test all(r -> !isnan(r.excess_cost), values(res))
    # The Jacobian path reaches the extended-precision minimum, as the recommended row does; the normal equations stop well
    # above it, after more iterations (re-measured for PF1's nonlinear residual: 6e-13, 6e-13 and 5e-6 of the minimum, in
    # 17 iterations against 319)
    @test 0 <= tall_excess <= 1e-12 * Float64(ref.minimum)
    @test 0 <= r_soo.excess_cost <= 1e-12 * Float64(ref.minimum)
    @test norm_excess > 1e-8 * Float64(ref.minimum)
    @test r_tall.iterations < r_norm.iterations
    # The excess survives the round trip through the results file
    dir = mktempdir()
    f = joinpath(dir, "polyfit.md")
    init_problem_markdown(f, prob.name, prob.category, prob.size_metric_name, target.name; derivatives=prob.derivatives)
    init_optimizer_section(f, target.name)
    for (k, r) in res
        append_optimizer_evaluation(f, sz, k, r)
    end
    loaded = load_problem_markdown(f).size_results[1].optimizer_results
    for (k, r) in res
        @test loaded[k].excess_cost ≈ r.excess_cost rtol=1e-3
        @test loaded[k].status === r.status
    end
end
