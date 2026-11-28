# Shared setup for the test files, loaded once per session: each test file includes it when it is run alone, and
# runtests.jl before the files. No @testset here.
using Test
using SmoothOptimizerBenchmark

const SMOOTHBENCH_TEST_FIXTURES = true

problems = get_all_problems()

# The recommendation the harness would make for `prob` at the case whose models are `models` (D1): the keyword the
# SecondOrderOptimization row needs when a test runs it outside the harness's own entry points
case_rec(prob, models) = first(SmoothOptimizerBenchmark.case_recommendation(prob.compatible_optimizers, models))
