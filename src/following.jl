# What the other packages' rows follow of the case's recommendation (D4, D5, M1)
#
# "Follow the recommendation" means its iterator (I1, below) and its linear solve: the factorization family (QR of J,
# Cholesky of the Hessian or of the normal equations from J, LDLᵀ) where a package offers it as an option on the model it
# is given. Reduction and storage have no counterpart elsewhere; no package offers
# single precision as an option on the model it is given, so only the SecondOrderOptimization row can follow a Float32
# recommendation. A row that supports the recommended setting uses it, with no per-row selection (D5); a row that does
# not runs its default. The options were checked to exist, run and converge in the installed versions (M0, 2026-11-28,
# dense and sparse Rosenbrock at their smallest sizes); a cell that did not was dropped, and nothing was substituted:
# LeastSquaresOptim's QR() and Cholesky() take a dense Jacobian only; CaNNOLeS 0.8 offers :ldlfactorizations (its
# default) and HSL's :ma57, which is not installed, and no QR; Ipopt is run with its bundled MUMPS only, JSOSolvers' trunk
# and tron are matrix-free, Optim's Newton methods have no linear-solver option, and Manopt's row already names a direct
# subsolver. Rechecked 2026-12-14 against the releases then current: MadNLP 0.12 adds a sparse LDLᵀ (LDLSolver), which a
# sparse :ldl recommendation now runs; CaNNOLeS 0.8, Ipopt.jl 1.17 (MUMPS) and the rest offer nothing new.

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
        # A sparse Jacobian: LinearSolve's QRFactorization and NormalCholeskyFactorization take tens of seconds a step
        # on one (they time out where the default takes 2 s), so a Cholesky runs CHOLMODFactorization on the normal
        # equations, and a QR has no sparse counterpart
        if m.J isa SparseMatrixCSC
            kind === :qr && return (nothing, "LinearSolve's QRFactorization is far slower than the default on a sparse Jacobian (no sparse QR option)")
            return (FollowedOption("linsolve = CHOLMODFactorization()", NonlinearSolve.CHOLMODFactorization()), "")
        end
        return kind === :qr ? (FollowedOption("linsolve = QRFactorization()", NonlinearSolve.QRFactorization()), "") :
            (FollowedOption("linsolve = NormalCholeskyFactorization()", NonlinearSolve.NormalCholeskyFactorization()), "")
    else # MadNLP: it factorizes its KKT system, the Hessian; dense when the recommendation's system is dense
        kind === :qr && return (nothing, "MadNLP has no QR")
        if recommendation.storage === :dense
            alg = kind === :cholesky ? MadNLP.CHOLESKY : MadNLP.BUNCHKAUFMAN
            return (FollowedOption("linear_solver = LapackCPUSolver, lapack_algorithm = $(alg)",
                (; linear_solver=MadNLP.LapackCPUSolver, lapack_algorithm=alg)), "")
        end
        # A sparse LDLᵀ through LDLFactorizations.jl (MadNLP's LDLSolver, from 0.12)
        kind === :ldl && return (FollowedOption("linear_solver = LDLSolver", (; linear_solver=MadNLP.LDLSolver)), "")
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

# The iterator (I1): each package has one row, which runs the package's method that matches the case's recommended
# iterator where it has one, else the package's nearest method. NLLSModel's recommender returns one of two iterators:
# :dogleg (a trust-region method with dogleg steps) and :levenbergmarquardt. A package's counterparts, checked in the
# installed releases (2026-12-14):
# - LeastSquaresOptim: Dogleg() and LevenbergMarquardt();
# - NonlinearSolve: TrustRegion() (dogleg steps by default) and LevenbergMarquardt();
# - CaNNOLeS: its regularized Gauss–Newton method (:Newton_noFHess) for both: it has no trust region, and its :LM method
#   is not implemented in 0.8.0 (prepare_newton_system! for it is commented out as a TODO; calling it throws);
# - Optim: NewtonTrustRegion() for a trust region (it solves the subproblem exactly, rather than by dogleg steps), and no
#   Levenberg–Marquardt; NewtonTrustRegion needs a dense Hessian, so on a sparse one Newton() with a backtracking line search;
# - JSOSolvers: trunk, a trust region with truncated conjugate-gradient (Steihaug) steps; tron, the other trust region, is
#   for bound constraints, which no problem has; no Levenberg–Marquardt;
# - Manopt: the row runs LevenbergMarquardt, the method of Manopt's that is given the residuals; no dogleg;
# - Ipopt and MadNLP: interior-point methods with a line search, one method each.

"""
    FollowedIterator

The method a package's row runs for the case's recommended iterator: `method`, what the adapter is passed, `label`, how
the pages name it, and `matched`, whether it is the recommended iterator. Internal.
"""
struct FollowedIterator
    method::Symbol
    label::String
    matched::Bool
    why::String
end

const NO_ITERATOR_OPTION = Dict(
    "Ipopt" => "Ipopt is an interior-point method with a line search, its one method",
    "MadNLP" => "MadNLP is an interior-point method with a line search, its one method",
)

# Whether a model's Hessian (or Jacobian) is sparse, for Optim's choice
is_sparse_model(m) = m isa LeastSquaresProblem && m.J isa SparseMatrixCSC

"""
    follow_iterator(package, model, recommendation) -> FollowedIterator

The method `package`'s row runs on `model` for the case's recommended iterator (I1): the matching method where the
package has one, else its nearest, and why. With no recommendation, the method for :dogleg. Internal.
"""
function follow_iterator(package::AbstractString, model, recommendation)
    it = recommendation === nothing ? :dogleg : recommendation.iterator
    lm = it === :levenbergmarquardt
    m = raw_model(model)
    if package == "LeastSquaresOptim"
        return lm ? FollowedIterator(:lm, "LevenbergMarquardt()", true, "") : FollowedIterator(:dogleg, "Dogleg()", true, "")
    elseif package == "NonlinearSolve"
        return lm ? FollowedIterator(:lm, "LevenbergMarquardt()", true, "") :
            FollowedIterator(:trust_region, "TrustRegion() (dogleg steps)", true, "")
    elseif package == "CaNNOLeS"
        return FollowedIterator(:Newton_noFHess, "method = :Newton_noFHess", false,
            lm ? "CaNNOLeS's :LM method is not implemented (0.8.0)" : "CaNNOLeS has no trust-region method")
    elseif package == "Optim"
        is_sparse_model(m) && return FollowedIterator(:newton, "Newton() (backtracking line search)", false,
            "Optim's NewtonTrustRegion needs a dense Hessian")
        return lm ? FollowedIterator(:newton_trust_region, "NewtonTrustRegion()", false, "Optim has no Levenberg–Marquardt") :
            FollowedIterator(:newton_trust_region, "NewtonTrustRegion()", true, "")
    elseif package == "JSOSolvers"
        return lm ? FollowedIterator(:trunk, "trunk", false, "JSOSolvers has no Levenberg–Marquardt") :
            FollowedIterator(:trunk, "trunk (truncated conjugate-gradient steps)", true, "")
    elseif package == "Manopt"
        return lm ? FollowedIterator(:levenbergmarquardt, "LevenbergMarquardt", true, "") :
            FollowedIterator(:levenbergmarquardt, "LevenbergMarquardt", false, "Manopt has no dogleg method for least squares")
    elseif package == "SecondOrderOptimization"
        return FollowedIterator(it, string(it), true, "")
    end
    return FollowedIterator(:default, "its one method", false, get(NO_ITERATOR_OPTION, package, "no iterator option"))
end

# One cell of the record of which iterator a row ran: "yes: <method>", or "no: runs <method>: <why>"
function follow_iterator_cell(package::AbstractString, model, recommendation)
    recommendation === nothing && return "no: no recommendation"
    f = follow_iterator(package, model, recommendation)
    return f.matched ? "yes: " * f.label : "no: " * (f.method === :default ? f.why : "runs " * f.label * ": " * f.why)
end
