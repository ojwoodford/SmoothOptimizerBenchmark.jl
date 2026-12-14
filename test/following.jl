using Test
using SmoothOptimizerBenchmark
isdefined(@__MODULE__, :SMOOTHBENCH_TEST_FIXTURES) || include("fixtures.jl")

# M1 (src/following.jl): what each other package's row runs of the case's recommended linear solve
@testset "The other rows follow the recommendation's linear solve (M1)" begin
    SB = SmoothOptimizerBenchmark
    rec(formulation, linsolver, storage) = SB.CaseRecommendation(formulation, :none, storage, linsolver, :levenbergmarquardt, Float64, Symbol[], 0.0)
    qr_dense, chol_dense, ldl_dense = rec(:jacobian, :qr, :dense), rec(:hessian, :cholesky, :dense), rec(:hessian, :ldl, :dense)
    chol_sparse, ldl_sparse, qr_sparse = rec(:hessian, :cholesky, :sparse), rec(:hessian, :ldl, :sparse), rec(:jacobian, :qr, :sparse)
    normal = rec(:jacobian, :cholesky, :dense)   # the normal equations from J: Cholesky too

    dense_prob = create_rosenbrock_dense_problem()
    dm = dense_prob.generate_models(last(filter(n -> n > 16, dense_prob.default_sizes)))
    small_dm = dense_prob.generate_models(first(dense_prob.default_sizes))
    sparse_prob = create_rosenbrock_sparse_problem()
    sm = sparse_prob.generate_models(first(sparse_prob.default_sizes))
    standalone(models) = only(filter(m -> startswith(m.name, "Standalone"), models))
    d_sa, s_sa, small_sa = standalone(dm), standalone(sm), standalone(small_dm)
    @test d_sa.model.J isa Matrix && s_sa.model.J isa SB.SparseMatrixCSC && length(small_sa.model.x) <= 16
    nlls = only(filter(m -> m.name == "NLLSModel", dm))
    label(pkg, m, r) = (o = SB.followed_option(pkg, m, r); o === nothing ? nothing : o.label)
    why(pkg, m, r) = last(SB.follow(pkg, m, r))

    # No recommendation: every package runs its default
    for pkg in ("LeastSquaresOptim", "NonlinearSolve", "MadNLP", "CaNNOLeS", "Ipopt")
        @test SB.follow(pkg, d_sa, nothing) == (nothing, "no recommendation")
    end
    # LeastSquaresOptim: QR() and Cholesky() on a dense Jacobian; no LDLᵀ; nothing on a sparse one or another model type
    @test label("LeastSquaresOptim", d_sa, qr_dense) == "LeastSquaresOptim.QR()"
    @test SB.followed_option("LeastSquaresOptim", d_sa, qr_dense).value isa SB.LeastSquaresOptim.QR
    @test label("LeastSquaresOptim", d_sa, chol_dense) == label("LeastSquaresOptim", d_sa.model, normal) == "LeastSquaresOptim.Cholesky()"
    @test occursin("no LDLᵀ option", why("LeastSquaresOptim", d_sa, ldl_dense))
    @test occursin("need a dense Jacobian", why("LeastSquaresOptim", s_sa, chol_sparse))
    @test occursin("LeastSquaresProblem only", why("LeastSquaresOptim", nlls, qr_dense))
    # NonlinearSolve: QRFactorization() and NormalCholeskyFactorization() dense, CHOLMODFactorization() sparse, no sparse
    # QR; not where its Simple solvers run
    @test label("NonlinearSolve", d_sa, qr_dense) == "linsolve = QRFactorization()"
    @test label("NonlinearSolve", d_sa, chol_dense) == "linsolve = NormalCholeskyFactorization()"
    @test label("NonlinearSolve", s_sa, chol_sparse) == "linsolve = CHOLMODFactorization()"
    @test occursin("no sparse QR option", why("NonlinearSolve", s_sa, qr_sparse))
    @test occursin("no LDLᵀ option", why("NonlinearSolve", d_sa, ldl_dense))
    @test occursin("Simple solvers", why("NonlinearSolve", small_sa, qr_dense))
    @test occursin("LeastSquaresProblem path", why("NonlinearSolve", nlls, qr_dense))
    # MadNLP: LAPACK Cholesky or Bunch-Kaufman for a dense system, CHOLMOD Cholesky or LDLFactorizations' LDLᵀ for a sparse one; no QR
    @test label("MadNLP", d_sa, chol_dense) == "linear_solver = LapackCPUSolver, lapack_algorithm = CHOLESKY"
    @test label("MadNLP", d_sa, normal) == label("MadNLP", d_sa, chol_dense)
    @test label("MadNLP", d_sa, ldl_dense) == "linear_solver = LapackCPUSolver, lapack_algorithm = BUNCHKAUFMAN"
    @test SB.followed_option("MadNLP", d_sa, ldl_dense).value == (; linear_solver=SB.MadNLP.LapackCPUSolver, lapack_algorithm=SB.MadNLP.BUNCHKAUFMAN)
    @test label("MadNLP", s_sa, chol_sparse) == "linear_solver = CHOLMODSolver"
    @test occursin("no QR", why("MadNLP", d_sa, qr_dense))
    @test label("MadNLP", s_sa, ldl_sparse) == "linear_solver = LDLSolver"
    # No counterpart: each says why; an unknown package too
    for pkg in ("CaNNOLeS", "Ipopt", "JSOSolvers", "Manopt", "Optim")
        @test SB.followed_option(pkg, d_sa, chol_dense) === nothing
        @test why(pkg, d_sa, chol_dense) == "no counterpart: " * SB.NO_COUNTERPART[pkg]
    end
    @test why("Unknown", d_sa, chol_dense) == "no counterpart: no linear-solver option"
    # The cells of the data file
    @test SB.follow_cell("LeastSquaresOptim", d_sa, qr_dense) == "yes: LeastSquaresOptim.QR()"
    @test SB.follow_cell("Ipopt", d_sa, qr_dense) == "no: no counterpart: " * SB.NO_COUNTERPART["Ipopt"]

    # The adapters run the option they are given and end as their default does, at the same cost (M0's check, through the
    # rows; MadNLP on dense Rosenbrock at n = 32 stops on its search direction either way)
    rows = Dict(o.name => o for o in dense_prob.compatible_optimizers)
    # (the default: a recommendation of the same iterator whose linear solve, LDLᵀ, the package has no option for)
    as_dogleg(r) = SB.CaseRecommendation(r.formulation, r.reduction, r.storage, r.linsolver, :dogleg, r.precision, r.rules, r.seconds)
    for (name, r) in (("LeastSquaresOptim", chol_dense), ("LeastSquaresOptim", as_dogleg(qr_dense)),
                      ("NonlinearSolve", qr_dense), ("NonlinearSolve", as_dogleg(chol_dense)), ("MadNLP", chol_dense))
        o = rows[name]
        m = SB.resolve_optimizer_model(o, dm)
        m.reset!()
        followed = o.optimize(m; recommendation=r)
        m.reset!()
        default = name == "MadNLP" ? o.optimize(m) : o.optimize(m; recommendation=SB.CaseRecommendation(:hessian, :none, :dense, :ldl, r.iterator, Float64, Symbol[], 0.0))
        m.reset!()
        @test followed.status === default.status
        @test isapprox(followed.final_cost, default.final_cost; atol=1e-8 * default.start_cost)
    end
    sparse_rows = Dict(o.name => o for o in sparse_prob.compatible_optimizers)
    m = SB.resolve_optimizer_model(sparse_rows["MadNLP"], sm)
    @test sparse_rows["MadNLP"].optimize(m; recommendation=chol_sparse).converged
end

# I1 (src/following.jl): each package's one row runs its method for the case's recommended iterator
@testset "The other rows follow the recommendation's iterator (I1)" begin
    SB = SmoothOptimizerBenchmark
    rec(it) = SB.CaseRecommendation(:jacobian, :none, :dense, :qr, it, Float64, Symbol[], 0.0)
    dl, lm = rec(:dogleg), rec(:levenbergmarquardt)
    dense_sa = only(filter(m -> startswith(m.name, "Standalone"), create_rosenbrock_dense_problem().generate_models(8)))
    sparse_sa = only(filter(m -> startswith(m.name, "Standalone"), create_rosenbrock_sparse_problem().generate_models(100)))
    method(pkg, r, m=dense_sa) = SB.follow_iterator(pkg, m, r).method
    matched(pkg, r, m=dense_sa) = SB.follow_iterator(pkg, m, r).matched
    @test (method("LeastSquaresOptim", dl), method("LeastSquaresOptim", lm)) == (:dogleg, :lm)
    @test (method("NonlinearSolve", dl), method("NonlinearSolve", lm)) == (:trust_region, :lm)
    @test (method("CaNNOLeS", dl), method("CaNNOLeS", lm)) == (:Newton_noFHess, :Newton_noFHess)
    @test !matched("CaNNOLeS", lm) && !matched("CaNNOLeS", dl)
    @test (method("Optim", dl), method("Optim", lm)) == (:newton_trust_region, :newton_trust_region)
    @test matched("Optim", dl) && !matched("Optim", lm)
    @test method("Optim", dl, sparse_sa) === :newton && !matched("Optim", dl, sparse_sa)
    @test method("JSOSolvers", dl) === :trunk && matched("JSOSolvers", dl) && !matched("JSOSolvers", lm)
    @test method("Manopt", lm) === :levenbergmarquardt && !matched("Manopt", dl)
    @test !matched("Ipopt", dl) && !matched("MadNLP", lm)
    # No recommendation: the methods for a dogleg
    @test method("LeastSquaresOptim", nothing) === :dogleg
    # The cells of the data file
    @test SB.follow_iterator_cell("LeastSquaresOptim", dense_sa, lm) == "yes: LevenbergMarquardt()"
    @test SB.follow_iterator_cell("Optim", dense_sa, lm) == "no: runs NewtonTrustRegion(): Optim has no Levenberg–Marquardt"
    @test SB.follow_iterator_cell("Ipopt", dense_sa, lm) == "no: " * SB.NO_ITERATOR_OPTION["Ipopt"]
    @test SB.follow_iterator_cell("Ipopt", dense_sa, nothing) == "no: no recommendation"

    # Each package has one row, and it runs the recommended iterator's method: on dense Rosenbrock, every row that has
    # a Levenberg–Marquardt ends where its dogleg method does
    prob = create_rosenbrock_dense_problem()
    models = prob.generate_models(8)
    @test allunique(SB.row_package(o.name) for o in prob.compatible_optimizers)
    for o in filter(o -> SB.row_package(o.name) in ("LeastSquaresOptim", "NonlinearSolve"), prob.compatible_optimizers)
        m = SB.resolve_optimizer_model(o, models)
        m.reset!(); r_lm = o.optimize(m; recommendation=lm)
        m.reset!(); r_dl = o.optimize(m; recommendation=dl)
        m.reset!()
        @test r_lm.status === :ok && r_dl.status === :ok
        @test isapprox(r_lm.final_cost, r_dl.final_cost; atol=1e-8 * r_dl.start_cost)
    end
end
