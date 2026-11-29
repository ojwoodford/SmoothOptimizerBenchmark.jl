# What the other packages' rows follow of the case's recommendation (D4, D5, M1)
#
# "Follow the recommendation" means its linear solve: the factorization family (QR of J, Cholesky of the Hessian or of
# the normal equations from J, LDLᵀ) where a package offers it as an option on the model it is given. The iterator is not
# followed (each package has a row per method); reduction and storage have no counterpart elsewhere; no package offers
# single precision as an option on the model it is given, so only the SecondOrderOptimization row can follow a Float32
# recommendation. A row that supports the recommended setting uses it, with no per-row selection (D5); a row that does
# not runs its default. The options were checked to exist, run and converge in the installed versions (M0, 2026-11-28,
# dense and sparse Rosenbrock at their smallest sizes); a cell that did not was dropped, and nothing was substituted:
# LeastSquaresOptim's QR() and Cholesky() take a dense Jacobian only; CaNNOLeS 0.8 offers :ldlfactorizations (its
# default) and HSL's :ma57, which is not installed, and no QR; Ipopt is run with its bundled MUMPS only, JSOSolvers' trunk
# and tron are matrix-free, Optim's Newton methods have no linear-solver option, and Manopt's row already names a direct
# subsolver.

"""
    FollowedOption

A package option that follows the case's recommendation: `label`, how the pages name it, and `value`, what the adapter
passes (a solver object, or keywords). Internal.
"""
struct FollowedOption
    label::String
    value::Any
end

# The packages whose rows can follow some linear solve; every other package has no counterpart
const FOLLOWING_PACKAGES = ("LeastSquaresOptim", "MadNLP", "NonlinearSolve")

# Why a package without a counterpart runs its default
const NO_COUNTERPART = Dict(
    "CaNNOLeS" => "CaNNOLeS offers LDLᵀ only (its default; HSL's MA57 is not installed), and no QR",
    "Ipopt" => "Ipopt runs its bundled MUMPS only",
    "JSOSolvers" => "trunk and tron are matrix-free",
    "Manopt" => "the row's subsolver is already a direct normal-equations solve",
    "Optim" => "Optim's Newton methods have no linear-solver option",
)

# The raw model of a row's target
raw_model(m::ModelDefinition) = m.model
raw_model(m) = m

"""
    follow(package, model, recommendation) -> (Union{Nothing, FollowedOption}, String)

The single place the mapping from a recommendation to each package's option lives (M1): the option that package's row
runs on `model` (a `ModelDefinition` or the model itself), and `""`; or `nothing` (the row's default) and why: no
recommendation, no counterpart in the package, or a model the option does not support. Internal.
"""
function follow(package::AbstractString, model, recommendation)
    recommendation === nothing && return (nothing, "no recommendation")
    package in FOLLOWING_PACKAGES || return (nothing, "no counterpart: " * get(NO_COUNTERPART, package, "no linear-solver option"))
    m = raw_model(model)
    kind = recommendation.linsolver
    if package == "LeastSquaresOptim"
        m isa LeastSquaresProblem || return (nothing, "LeastSquaresOptim's QR() and Cholesky() are given a LeastSquaresProblem only")
        kind in (:qr, :cholesky) || return (nothing, "no LDLᵀ option")
        m.J isa Matrix || return (nothing, "LeastSquaresOptim's QR() and Cholesky() need a dense Jacobian")
        return kind === :qr ? (FollowedOption("LeastSquaresOptim.QR()", LeastSquaresOptim.QR()), "") :
            (FollowedOption("LeastSquaresOptim.Cholesky()", LeastSquaresOptim.Cholesky()), "")
    elseif package == "NonlinearSolve"
        m isa LeastSquaresProblem || return (nothing, "the option is passed on the LeastSquaresProblem path of the adapter only")
        kind in (:qr, :cholesky) || return (nothing, "no LDLᵀ option for a least-squares problem")
        # A small dense problem runs SimpleTrustRegion or SimpleGaussNewton, which take no linear solver; the same rule for
        # every NonlinearSolve row, so that the mapping is one per package
        length(m.x) <= 16 && !(m.J isa SparseMatrixCSC) && return (nothing, "a small dense problem (16 unknowns or fewer) runs NonlinearSolve's Simple solvers, which take no linear solver")
        return kind === :qr ? (FollowedOption("linsolve = QRFactorization()", NonlinearSolve.QRFactorization()), "") :
            (FollowedOption("linsolve = NormalCholeskyFactorization()", NonlinearSolve.NormalCholeskyFactorization()), "")
    else # MadNLP: it factorizes its KKT system, the Hessian; dense when the recommendation's system is dense
        kind === :qr && return (nothing, "MadNLP has no QR")
        if recommendation.storage === :dense
            alg = kind === :cholesky ? MadNLP.CHOLESKY : MadNLP.BUNCHKAUFMAN
            return (FollowedOption("linear_solver = LapackCPUSolver, lapack_algorithm = $(alg)",
                (; linear_solver=MadNLP.LapackCPUSolver, lapack_algorithm=alg)), "")
        end
        kind === :cholesky || return (nothing, "no sparse LDLᵀ option other than the default")
        isdefined(MadNLP, :CHOLMODSolver) || return (nothing, "CHOLMODSolver needs Julia's GPL libraries")
        return (FollowedOption("linear_solver = CHOLMODSolver", (; linear_solver=getfield(MadNLP, :CHOLMODSolver))), "")
    end
end

"""
    followed_option(package, model, recommendation) -> Union{Nothing, FollowedOption}

The option `package`'s row runs on `model` to follow `recommendation`, or `nothing` for the row's default (`follow`
says why). Internal.
"""
followed_option(package::AbstractString, model, recommendation) = first(follow(package, model, recommendation))

# One cell of the record of what a row followed: "yes: <option>" or "no: <why>"
function follow_cell(package::AbstractString, model, recommendation)
    opt, why = follow(package, model, recommendation)
    return opt === nothing ? "no: " * why : "yes: " * opt.label
end
