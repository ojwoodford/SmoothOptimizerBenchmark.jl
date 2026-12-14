module SmoothOptimizerBenchmark

using BenchmarkTools
using Static
using StaticArrays
using LinearAlgebra
using Random
using SparseArrays
using Printf
using Statistics
using TOML

using SecondOrderOptimization
using NLLSModel
using Optim
using LeastSquaresOptim
using NLPModels
using OptimizationVariableInterface

using Manopt
using Manifolds
using Distances
using JuMP
using Ipopt
using JSOSolvers
using NLPModelsJuMP
using BundleAdjustmentModels
using CaNNOLeS
using MadNLP
using NonlinearSolve

include("types.jl")
include("adapters.jl")
include("following.jl")
include("standalone.jl")
include("jump_model.jl")
include("point_evaluation.jl")
include("row_status.jl")
include("markdown_storage.jl")
include("pairing.jl")
include("pinned_recommendations.jl")
include("harness.jl")
include("plotting.jl")

include("problems/curve_fitting.jl")
include("problems/curve_fitting_robust.jl")
include("problems/affine_alignment.jl")
include("problems/rosenbrock_dense.jl")
include("problems/rosenbrock_sparse.jl")
include("problems/pose_chain.jl")
include("problems/robust_procrustes.jl")
include("problems/bundle_adjustment.jl")
include("problems/ode_bvp.jl")
include("problems/polynomial_fitting.jl")
include("problems/conditioning_dense.jl")
include("problems/conditioning_sparse.jl")
include("problems/multilateration.jl")

export get_all_problems
export create_curve_fitting_problem
export create_robust_curve_fitting_problem
export create_affine_alignment_problem
export create_rosenbrock_dense_problem
export create_rosenbrock_sparse_problem
export create_pose_chain_problem
export create_robust_procrustes_problem
export create_bundle_adjustment_problem
export create_ode_bvp_problem
export create_polynomial_fitting_problem
export create_dense_conditioning_problem
export create_sparse_conditioning_problem
export create_multilateration_problem

export run_problem_benchmark, run_scaling_benchmark, run_all_scaling_benchmarks
export load_problem_markdown, load_all_problem_markdown, update_problem_plots
export init_problem_markdown, append_model_evaluation, init_optimizer_section, append_optimizer_evaluation
export load_benchmark_results
export problem_slug, plot_model_scaling, plot_optimizer_scaling, plot_solution_error, plot_iterations, generate_all_plots
export reset_nlp_cache!

"""
    get_all_problems() -> Vector{ProblemDefinition}

Returns a vector of all registered benchmark problem definitions covering small dense,
large dense, large sparse, and non-Euclidean manifold problems.
"""
function get_all_problems()
    return ProblemDefinition[
        create_rosenbrock_sparse_problem(),
        create_curve_fitting_problem(),
        create_robust_curve_fitting_problem(),
        create_polynomial_fitting_problem(),
        create_dense_conditioning_problem(),
        create_sparse_conditioning_problem(),
        create_affine_alignment_problem(),
        create_rosenbrock_dense_problem(),
        create_multilateration_problem(),
        create_pose_chain_problem(),
        create_ode_bvp_problem(),
        create_robust_procrustes_problem(),
        create_bundle_adjustment_problem()
    ]
end

"""
    run_all_benchmarks(; quick=false)

Executes benchmarks for all problem types across their default test sizes.
"""
function run_all_benchmarks(; quick=false)
    problems = get_all_problems()
    return harness_run_all(problems; quick=quick)
end

function harness_run_all(problems; quick=false)
    all_results = []
    for prob in problems
        sizes = quick ? [first(prob.default_sizes)] : prob.default_sizes
        for sz in sizes
            res = run_problem_benchmark(prob, sz; samples = quick ? 2 : 5)
            push!(all_results, res)
        end
    end
    return all_results
end

end # module
