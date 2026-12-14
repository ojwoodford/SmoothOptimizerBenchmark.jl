using Test
using SmoothOptimizerBenchmark
isdefined(@__MODULE__, :SMOOTHBENCH_TEST_FIXTURES) || include("fixtures.jl")

@testset "Pinned recommendations" begin
    SB = SmoothOptimizerBenchmark
    r1 = SB.CaseRecommendation(:hessian, :eliminate, :sparse, :cholesky, :levenbergmarquardt_dtd, Float64, [:F_a, :RS_b], 0.25)
    r2 = SB.CaseRecommendation(:jacobian, :none, :dense, :qr, :newton, Float32, Symbol[], 1.5e-3)
    path = tempname() * ".toml"
    write(path, SB.pin_toml("P", 8, 64, r1) * "\n" * SB.pin_toml("P", 1, 1.0e4, r2) * "\n" * SB.pin_toml("Q", 8, "ladybug", r1))
    pins = SB.read_pinned_recommendations(path)
    @test length(pins) == 3
    # A number size is one key whether written as an integer or a float; a size that is not a number is its string
    @test pins[SB.pin_key("P", 8, 64.0)].linsolver === :cholesky
    @test pins[SB.pin_key("P", 1, 10000)].precision === Float32
    @test pins[SB.pin_key("P", 1, 10000)].rules == Symbol[]
    @test pins[SB.pin_key("Q", 8, "ladybug")].iterator === :levenbergmarquardt_dtd
    @test !haskey(pins, SB.pin_key("P", 1, 64))
    p = pins[SB.pin_key("P", 8, 64)]
    @test (p.formulation, p.reduction, p.storage, p.linsolver, p.iterator, p.precision, p.rules, p.seconds) ==
        (r1.formulation, r1.reduction, r1.storage, r1.linsolver, r1.iterator, r1.precision, r1.rules, r1.seconds)
    @test isempty(SB.read_pinned_recommendations(tempname()))

    # The harness's lookup reads the pins in force, at the table's thread count
    saved = SB.PINNED_RECOMMENDATIONS[]
    try
        SB.PINNED_RECOMMENDATIONS[] = pins
        @test SB.pinned_recommendation("P", 64; numthreads=8) === pins[SB.pin_key("P", 8, 64)]
        @test SB.pinned_recommendation("P", 64; numthreads=1) === nothing
        prob = (name = "P", default_sizes = [64, 128])
        @test SB.missing_pins([prob]; numthreads=8) == [("P", 128)]

        # The data file says which cases' recommendations were pinned
        for (pinned, phrase) in ((Set{Any}([64, 128]), "pinned: computed before this run"),
                                 (Set{Any}(), "asked of the recommender during this run"),
                                 (Set{Any}([64]), "at sizes 64, asked of the recommender during this run at the others"))
            f = tempname()
            SB.append_recommendations(f, [64, 128], Dict{Any, SB.CaseRecommendation}(64 => r1, 128 => r1), Dict{Any, String}();
                                      pinned_sizes=pinned)
            @test occursin(phrase, read(f, String))
        end
    finally
        SB.PINNED_RECOMMENDATIONS[] = saved
    end
end
