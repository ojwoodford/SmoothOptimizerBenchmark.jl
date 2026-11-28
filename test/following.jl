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
    # NonlinearSolve: QRFactorization() and NormalCholeskyFactorization(), dense or sparse; not where its Simple solvers run
    @test label("NonlinearSolve", d_sa, qr_dense) == "linsolve = QRFactorization()"
    @test label("NonlinearSolve", s_sa, chol_sparse) == "linsolve = NormalCholeskyFactorization()"
    @test label("NonlinearSolve", s_sa, qr_sparse) == "linsolve = QRFactorization()"
    @test occursin("no LDLᵀ option", why("NonlinearSolve", d_sa, ldl_dense))
    @test occursin("Simple solvers", why("NonlinearSolve", small_sa, qr_dense))
    @test occursin("LeastSquaresProblem path", why("NonlinearSolve", nlls, qr_dense))
    # MadNLP: LAPACK Cholesky or Bunch-Kaufman for a dense system, CHOLMOD Cholesky for a sparse one; no QR, no sparse LDLᵀ
    @test label("MadNLP", d_sa, chol_dense) == "linear_solver = LapackCPUSolver, lapack_algorithm = CHOLESKY"
    @test label("MadNLP", d_sa, normal) == label("MadNLP", d_sa, chol_dense)
    @test label("MadNLP", d_sa, ldl_dense) == "linear_solver = LapackCPUSolver, lapack_algorithm = BUNCHKAUFMAN"
    @test SB.followed_option("MadNLP", d_sa, ldl_dense).value == (; linear_solver=SB.MadNLP.LapackCPUSolver, lapack_algorithm=SB.MadNLP.BUNCHKAUFMAN)
    @test label("MadNLP", s_sa, chol_sparse) == "linear_solver = CHOLMODSolver"
    @test occursin("no QR", why("MadNLP", d_sa, qr_dense))
    @test occursin("no sparse LDLᵀ option", why("MadNLP", s_sa, ldl_sparse))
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
    for (name, r) in (("LeastSquaresOptim (LM)", chol_dense), ("LeastSquaresOptim (Dogleg)", qr_dense),
                      ("NonlinearSolve (LM)", qr_dense), ("NonlinearSolve (TrustRegion)", chol_dense), ("MadNLP", chol_dense))
        o = rows[name]
        m = SB.resolve_optimizer_model(o, dm)
        m.reset!()
        followed = o.optimize(m; recommendation=r)
        m.reset!()
        default = o.optimize(m)
        m.reset!()
        @test followed.status === default.status
        @test isapprox(followed.final_cost, default.final_cost; atol=1e-8 * default.start_cost)
    end
    sparse_rows = Dict(o.name => o for o in sparse_prob.compatible_optimizers)
    m = SB.resolve_optimizer_model(sparse_rows["MadNLP"], sm)
    @test sparse_rows["MadNLP"].optimize(m; recommendation=chol_sparse).converged
end
