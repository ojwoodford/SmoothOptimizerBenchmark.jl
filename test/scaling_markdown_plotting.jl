using Test
using SmoothOptimizerBenchmark
isdefined(@__MODULE__, :SMOOTHBENCH_TEST_FIXTURES) || include("fixtures.jl")

@testset "Scaling Benchmark, Markdown Serialization & Plotting" begin
    prob = create_rosenbrock_sparse_problem()
    test_sizes = Any[4, 8]
    tmp_data_dir = mktempdir()
    scaling_res = run_scaling_benchmark(prob; sizes=test_sizes, samples=1, data_dir=tmp_data_dir)

    @test scaling_res.problem == prob.name
    @test length(scaling_res.size_results) == 2
    @test scaling_res.sizes == test_sizes

    # Verify streaming markdown file exists and round-trips accurately
    streamed_md = joinpath(tmp_data_dir, "rosenbrock_sparse.md")
    @test isfile(streamed_md)
    md_text = read(streamed_md, String)
    # IND7: BLAS is left at the count it has, which the header records
    @test occursin("**Threads**: NLLSModel numthreads=$(Threads.nthreads()), Julia threads=$(Threads.nthreads()), BLAS threads=$(SmoothOptimizerBenchmark.BLAS.get_num_threads())", md_text)
    @test !occursin("Git Commit: unknown", md_text)
    # Every header records the commit of each sibling package it ran against, or its version where it is not a git
    # checkout (H1, D13: a registry install, as on CI); the loader reads both forms
    deps = SmoothOptimizerBenchmark.read_dependency_entries(streamed_md)
    @test Set(keys(deps)) == Set(SmoothOptimizerBenchmark.RECORDED_DEPENDENCIES)
    for dep in SmoothOptimizerBenchmark.RECORDED_DEPENDENCIES
        @test occursin(r"^([0-9a-f]{7,}(-dirty)?|v\d+\.\d+\.\d+.*)$", deps[dep])
        @test occursin("Dependency Commits**: ", md_text) && occursin("$(dep) $(deps[dep])", md_text)
    end
    both_md = joinpath(tmp_data_dir, "both", "x.md")
    mkpath(dirname(both_md))
    write(both_md, "# Benchmark Results: X\n\n- **Dependency Commits**: A 1a2b3c4, B v0.3.1, C 86c8ebe-dirty, D unknown\n")
    @test SmoothOptimizerBenchmark.read_dependency_entries(both_md) == Dict("A" => "1a2b3c4", "B" => "v0.3.1", "C" => "86c8ebe-dirty", "D" => "unknown")
    write(both_md, "# Benchmark Results: X\n")
    @test isempty(SmoothOptimizerBenchmark.read_dependency_entries(both_md))
    @test SmoothOptimizerBenchmark.dependency_entry("NoSuchPackage") == "NoSuchPackage unknown"

    loaded = load_problem_markdown(streamed_md)
    @test loaded.problem == prob.name
    @test loaded.sizes == test_sizes
    @test length(loaded.size_results) == 2
    @test loaded.category == scaling_res.category
    @test loaded.size_metric_name == scaling_res.size_metric_name
    for (sr_orig, sr_load) in zip(scaling_res.size_results, loaded.size_results)
        for (opt_name, opt_orig) in sr_orig.optimizer_results
            opt_load = sr_load.optimizer_results[opt_name]
            @test opt_load.converged == opt_orig.converged
            @test opt_load.iterations == opt_orig.iterations
            @test opt_load.status === opt_orig.status
            @test opt_load.message == SmoothOptimizerBenchmark.table_message(opt_orig.message)
        end
    end
    # All five siblings are recorded (2026-11-20), and a header written before then, which names three, still loads
    old_md = joinpath(tmp_data_dir, "old_header", "rosenbrock_sparse.md")
    mkpath(dirname(old_md))
    write(old_md, replace(md_text, r"BlockLinearSystems [^,]+, DampedLinearSolve [^,]+, " => ""))
    @test !occursin("BlockLinearSystems", read(old_md, String))
    loaded_old = load_problem_markdown(old_md)
    @test loaded_old.problem == loaded.problem
    @test loaded_old.sizes == loaded.sizes
    @test loaded_old.category == loaded.category
    for (sr_new, sr_old) in zip(loaded.size_results, loaded_old.size_results)
        @test keys(sr_old.optimizer_results) == keys(sr_new.optimizer_results)
        @test keys(sr_old.model_results) == keys(sr_new.model_results)
    end
    # S2: the file records what each case ran: one row per size, the six settings, the rules and the recommender's time,
    # before the optimizer rows; the loader reads them back, and the SecondOrderOptimization row ran them
    @test occursin("\n## Recommendations\n", md_text)
    @test findfirst("## Recommendations", md_text).start < findfirst("## Optimizer Evaluation Scaling", md_text).start
    @test sort(collect(keys(scaling_res.recommendations))) == test_sizes && isempty(scaling_res.recommendation_errors)
    @test keys(loaded.recommendations) == keys(scaling_res.recommendations) && isempty(loaded.recommendation_errors)
    for sz in test_sizes
        r, l = scaling_res.recommendations[sz], loaded.recommendations[sz]
        @test SmoothOptimizerBenchmark.recommendation_settings(l) == SmoothOptimizerBenchmark.recommendation_settings(r)
        @test l.rules == r.rules && l.seconds ≈ r.seconds && r.seconds > 0
        @test scaling_res.size_results[findfirst(==(sz), test_sizes)].optimizer_results["SecondOrderOptimization"].status === :ok
    end
    # M1: what each other row followed is recorded per size, and read back; SecondOrderOptimization's row is not listed
    @test occursin("\n## Recommendation Followed\n", md_text)
    @test !isempty(scaling_res.followed) && loaded.followed == scaling_res.followed
    @test all(k -> k[2] != "SecondOrderOptimization", keys(loaded.followed))
    @test all(v -> startswith(v, "yes: ") || startswith(v, "no: "), values(loaded.followed))
    @test loaded.followed[(4, "Ipopt")] == "no: no counterpart: " * SmoothOptimizerBenchmark.NO_COUNTERPART["Ipopt"]
    # I1: and which method each ran for the recommended iterator
    @test !isempty(scaling_res.followed_iterators) && loaded.followed_iterators == scaling_res.followed_iterators
    @test keys(loaded.followed_iterators) == keys(loaded.followed)
    @test loaded.followed_iterators[(4, "Ipopt")] == "no: " * SmoothOptimizerBenchmark.NO_ITERATOR_OPTION["Ipopt"]
    # A case without a recommendation is written with its reason, and read back as one; Float32 reads back
    rec_md = joinpath(tmp_data_dir, "recs", "r.md")
    mkpath(dirname(rec_md))
    r32 = SmoothOptimizerBenchmark.CaseRecommendation(:jacobian, :eliminate, :sparse, :qr, :newton, Float32, [:F_x, :RS_y], 0.25)
    write(rec_md, "# Benchmark Results: Stub\n")
    SmoothOptimizerBenchmark.append_recommendations(rec_md, Any[1, 2.5], Dict{Any, Any}(2.5 => r32), Dict{Any, Any}(1 => "the model is not built"))
    rec_text = read(rec_md, String)
    @test occursin("| 1 | — | — | — | — | — | — | no recommendation: the model is not built | NaN |", rec_text)
    loaded_recs = load_problem_markdown(rec_md)
    @test loaded_recs.recommendation_errors == Dict{Any, String}(1 => "the model is not built")
    l32 = loaded_recs.recommendations[2.5]
    @test SmoothOptimizerBenchmark.recommendation_settings(l32) == SmoothOptimizerBenchmark.recommendation_settings(r32)
    @test l32.rules == [:F_x, :RS_y] && l32.seconds == 0.25
    # A file written before the section existed loads, with no recommendations
    no_rec_md = joinpath(tmp_data_dir, "no_rec", "rosenbrock_sparse.md")
    mkpath(dirname(no_rec_md))
    write(no_rec_md, replace(md_text, r"---\n\n## Recommendations\n.*?\n\n(?=---)"s => ""))
    @test !occursin("Recommendations", read(no_rec_md, String))
    loaded_no_rec = load_problem_markdown(no_rec_md)
    @test isempty(loaded_no_rec.recommendations) && isempty(loaded_no_rec.recommendation_errors)
    @test loaded_no_rec.followed == loaded.followed
    @test loaded_no_rec.sizes == loaded.sizes
    @test keys(loaded_no_rec.size_results[1].optimizer_results) == keys(loaded.size_results[1].optimizer_results)
    # DM12: the header records the problem's derivative mode, after the target model; a file without the line still loads
    @test occursin("- **Optimizer Target Model**: Standalone (Sparse)\n- **Derivatives**: autodiff\n", md_text)
    no_mode_md = joinpath(tmp_data_dir, "no_mode", "rosenbrock_sparse.md")
    mkpath(dirname(no_mode_md))
    write(no_mode_md, replace(md_text, "- **Derivatives**: autodiff\n" => ""))
    loaded_no_mode = load_problem_markdown(no_mode_md)
    @test !occursin("Derivatives", read(no_mode_md, String))
    @test loaded_no_mode.sizes == loaded.sizes
    for (sr_new, sr_old) in zip(loaded.size_results, loaded_no_mode.size_results)
        @test keys(sr_old.optimizer_results) == keys(sr_new.optimizer_results)
        @test keys(sr_old.model_results) == keys(sr_new.model_results)
    end
    @test_throws ArgumentError init_problem_markdown(joinpath(tmp_data_dir, "x.md"), "P", :small_dense, "n", "Standalone"; derivatives=:numeric)
    rm(tmp_data_dir; recursive=true, force=true)

    # Test Plotting Pipeline
    tmp_plot_dir = mktempdir()
    m_plot = plot_model_scaling(scaling_res; outdir=tmp_plot_dir)
    o_plot = plot_optimizer_scaling(scaling_res; outdir=tmp_plot_dir)
    @test isfile(m_plot)
    @test isfile(o_plot)
    # CN3: the solution-error and iteration plots are made exactly when some row carries an error in the solution
    slug = problem_slug(scaling_res.problem)
    extra(dir) = filter(f -> endswith(f, "_solution_error.png") || endswith(f, "_iterations.png"), readdir(dir))
    @test !SmoothOptimizerBenchmark.has_solution_errors(scaling_res)
    paths = generate_all_plots([scaling_res]; outdir=tmp_plot_dir)
    @test paths isa Dict{String, Tuple{String, String}}
    @test isempty(extra(tmp_plot_dir))
    with_errors = ProblemScalingBenchmarkResult(scaling_res.problem, scaling_res.category, scaling_res.size_metric_name, scaling_res.sizes,
        [SingleSizeBenchmarkResult(sr.problem, sr.category, sr.size, sr.size_metric_name, sr.model_results, sr.target_model,
             Dict(k => SmoothOptimizerBenchmark.with_solution_error(r, 10.0^(-2j)) for (k, r) in sr.optimizer_results))
         for (j, sr) in enumerate(scaling_res.size_results)])
    @test SmoothOptimizerBenchmark.has_solution_errors(with_errors)
    err_dir = mktempdir()
    paths = generate_all_plots([with_errors]; outdir=err_dir, title_suffix=" (1 thread)")
    @test paths isa Dict{String, Tuple{String, String}}
    @test sort(extra(err_dir)) == ["$(slug)_iterations.png", "$(slug)_solution_error.png"]
    @test plot_solution_error(with_errors; outdir=err_dir) == joinpath(err_dir, "$(slug)_solution_error.png")
    @test plot_iterations(with_errors; outdir=err_dir) == joinpath(err_dir, "$(slug)_iterations.png")
    # update_problem_plots, from a data file, likewise
    data_dir = mktempdir()
    f = joinpath(data_dir, "$(slug).md")
    init_problem_markdown(f, with_errors.problem, with_errors.category, with_errors.size_metric_name, "Standalone (Sparse)"; derivatives=:autodiff)
    init_optimizer_section(f, "Standalone (Sparse)")
    for sr in with_errors.size_results, (k, r) in sr.optimizer_results
        append_optimizer_evaluation(f, sr.size, k, r)
    end
    up_dir = mktempdir()
    @test update_problem_plots(slug; data_dir, outdir=up_dir) isa Tuple{String, String}
    @test sort(extra(up_dir)) == ["$(slug)_iterations.png", "$(slug)_solution_error.png"]

    # CS1: a conditioning sweep has its solution-error and iteration plots and no model or optimizer plot, in either folder,
    # and an earlier one of its time plots is deleted; the size-swept problem above keeps all four
    SB = SmoothOptimizerBenchmark
    as_sweep(res) = ProblemScalingBenchmarkResult(res.problem, res.category, "Condition Number κ", res.sizes, res.size_results)
    sweep_res = as_sweep(with_errors)
    @test SB.is_conditioning_sweep(sweep_res) && !SB.is_conditioning_sweep(with_errors)
    @test sort([problem_slug(p.name) for p in get_all_problems() if SB.is_conditioning_sweep(p)]) == ["conditioning_dense", "conditioning_sparse"]
    pngs(dir) = sort(filter(f -> endswith(f, ".png"), readdir(dir)))
    @test pngs(err_dir) == sort(["$(slug)_$(k).png" for k in ("models", "optimizers", "solution_error", "iterations")])
    sweep_dir = mktempdir()
    for (dir, suffix) in ((sweep_dir, ""), (joinpath(sweep_dir, "single_threaded"), " (1 thread)"))
        mkpath(dir)
        touch(joinpath(dir, "$(slug)_models.png"))
        touch(joinpath(dir, "$(slug)_optimizers.png"))
        @test generate_all_plots([sweep_res]; outdir=dir, title_suffix=suffix) == Dict(sweep_res.problem => ("", ""))
        @test pngs(dir) == ["$(slug)_iterations.png", "$(slug)_solution_error.png"]
    end
    # update_problem_plots, from a sweep's data file, likewise
    sweep_data = mktempdir()
    f = joinpath(sweep_data, "$(slug).md")
    init_problem_markdown(f, sweep_res.problem, sweep_res.category, sweep_res.size_metric_name, "Standalone (Sparse)"; derivatives=:autodiff)
    init_optimizer_section(f, "Standalone (Sparse)")
    for sr in sweep_res.size_results, (k, r) in sr.optimizer_results
        append_optimizer_evaluation(f, sr.size, k, r)
    end
    sweep_up = mktempdir()
    touch(joinpath(sweep_up, "$(slug)_optimizers.png"))
    @test update_problem_plots(slug; data_dir=sweep_data, outdir=sweep_up) == ("", "")
    @test pngs(sweep_up) == ["$(slug)_iterations.png", "$(slug)_solution_error.png"]

    # CS1: the iteration plot's y-axis stays logarithmic, ticked at integers written plainly; the solution-error plot's
    # ticks are Plots' own
    @test SB.integer_log_ticks(1, 191) == [1, 2, 5, 10, 20, 50, 100]
    @test SB.integer_log_ticks(3, 250) == [5, 10, 20, 50, 100, 200]
    @test SB.integer_log_ticks(4, 9) == collect(4:9)
    @test SB.integer_log_ticks(3, 17) == [3, 4, 5, 6, 7, 8, 9, 10]
    @test SB.integer_log_ticks(20, 150) == [20, 30, 40, 50, 60, 70, 80, 90, 100]
    @test SB.integer_log_ticks(7, 7) == [7]
    @test SB.integer_log_ticks(2.5, 2.7) == [2, 3]
    @test_throws ArgumentError SB.integer_log_ticks(0, 5)
    @test_throws ArgumentError SB.integer_log_ticks(5, 4)
    iters(r) = r.iterations > 0 ? r.iterations : NaN
    p_it = SB.rows_against_sweep(sweep_res, iters; title = "t", ylabel = "y", integer_ticks = true)
    ticks, labels = p_it[1][:yaxis][:ticks]
    plotted_iters = [r.iterations for sr in sweep_res.size_results for r in values(sr.optimizer_results)
                     if r.status in SB.SWEEP_PLOTTED_STATUSES && r.iterations > 0]
    @test !isempty(plotted_iters)
    @test ticks == SB.integer_log_ticks(minimum(plotted_iters), maximum(plotted_iters))
    @test eltype(ticks) <: Integer && labels == string.(ticks)
    @test p_it[1][:yaxis][:scale] == :log10
    p_err = SB.rows_against_sweep(sweep_res, r -> r.solution_error; title = "t", ylabel = "y")
    @test p_err[1][:yaxis][:ticks] == SB.rows_against_sweep(with_errors, r -> r.solution_error; title = "t", ylabel = "y")[1][:yaxis][:ticks]
    @test !(p_err[1][:yaxis][:ticks] isa Tuple)

    # The size axis of the model and optimizer plots is ticked at integers within the sizes, written plainly with no
    # exponent: powers of 2 up to 32, else integer_log_ticks, only its powers of 10 if it gives more than 10
    plain_ticks(ax) = (ax.xticks[1], ax.xticks[2])
    @test plain_ticks(SB.size_axis([1, 2, 4, 8, 16, 32])) == ([1, 2, 4, 8, 16, 32], ["1", "2", "4", "8", "16", "32"])
    @test SB.size_axis([3, 20]).xlims == (0.9 * 3, 1.125 * 20)
    @test plain_ticks(SB.size_axis([64, 65536])) == ([100, 200, 500, 1000, 2000, 5000, 10000, 20000, 50000],
                                                    ["100", "200", "500", "1000", "2000", "5000", "10000", "20000", "50000"])
    @test plain_ticks(SB.size_axis([4, 256])) == ([5, 10, 20, 50, 100, 200], ["5", "10", "20", "50", "100", "200"])
    @test SB.size_axis([10, 10^6]).xticks[1] == [10, 100, 1000, 10000, 100000, 1000000]
    @test !haskey(SB.size_axis([64, 65536]), :xlims)
    # and so on every stored size-swept problem, in both folders
    stored = joinpath(pkgdir(SmoothOptimizerBenchmark), "docs", "src", "data")
    for dir in (stored, joinpath(stored, "single_threaded")), r in load_all_problem_markdown(dir)
        SB.is_conditioning_sweep(r) && continue
        ticks, labels = SB.size_axis(r.sizes).xticks
        @test !isempty(ticks) && eltype(ticks) <: Integer && labels == string.(ticks)
        @test minimum(r.sizes) <= minimum(ticks) && maximum(ticks) <= maximum(r.sizes)
        @test !any(l -> occursin(r"[e^.]", l), labels)
    end

    rm.((tmp_plot_dir, err_dir, data_dir, up_dir, sweep_dir, sweep_data, sweep_up); recursive=true, force=true)

    # The single-threaded table is in scaling_single_threaded.jl (the threaded group)
end
