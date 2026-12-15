using Documenter
using SmoothOptimizerBenchmark

makedocs(
    root = @__DIR__,
    sitename = "SmoothOptimizerBenchmark.jl",
    authors = "Oliver Woodford",
    format = Documenter.HTML(
        prettyurls = get(ENV, "CI", nothing) == "true",
        sidebar_sitename = true,
        canonical = "https://ojwoodford.github.io/SmoothOptimizerBenchmark.jl",
        assets = ["assets/custom.css"]
    ),
    modules = [SmoothOptimizerBenchmark],
    warnonly = true,
    # Not listed, so not in the sidebar, but built: the raw-data pages (data/) and each problem's page of how its rows were
    # run (setup/), each linked from its problem page
    pages = [
        "Overview & Summary" => "index.md",
        "Package Features" => "features.md",
        "Problem Benchmarks" => [
            "Sparse Multi-dimensional Rosenbrock" => "problems/rosenbrock_sparse.md",
            "Exponential Curve Fitting" => "problems/curve_fitting.md",
            "Robust Exponential Curve Fitting" => "problems/curve_fitting_robust.md",
            "Ill-Conditioned Polynomial Fitting" => "problems/polynomial_fitting.md",
            "Dense Conditioning Sweep" => "problems/conditioning_dense.md",
            "Sparse Conditioning Sweep" => "problems/conditioning_sparse.md",
            "Dense Multi-dimensional Rosenbrock" => "problems/rosenbrock_dense.md",
            "Multilateration" => "problems/multilateration.md",
            "Dense Affine Alignment" => "problems/affine_alignment.md",
            "Nonlinear 3D Pose Chain" => "problems/pose_chain.md",
            "1D ODE Boundary Value Problem" => "problems/ode_bvp.md",
            "Sparse Bundle Adjustment" => "problems/bundle_adjustment.md",
            "Robust Procrustes on SO(d)" => "problems/robust_procrustes.md"
        ],
        "API Reference" => "api.md"
    ]
)

deploydocs(repo = "github.com/ojwoodford/SmoothOptimizerBenchmark.jl.git", devbranch = "main")
