# The JuMP models (IND3)
#
# A problem's JuMP model is its residuals written as JuMP expressions (`@expression`, nonlinear where they are not
# affine), wrapped by NLPModelsJuMP's `MathOptNLSModel`, the native model of JSOSolvers, Ipopt, MadNLP and CaNNOLeS.
# JuMP differentiates its own expressions: its derivatives do not follow the problem's derivative mode (item 27, as
# restated 2026-11-19). The variables are in the Standalone model's order, so a point handed back needs no conversion.

# jump_nls_model(model, F) -> MathOptNLSModel
# NLPModelsJuMP's `MathOptNLSModel(model, F)` on a task with a 1 GiB stack. NLPModelsJuMP 0.15 builds the objective as
# `0.5 * sum(r^2 for r in residuals)`, which JuMP nests one level per nonlinear residual, and JuMP walks that expression
# recursively while building the model: on the default stack it overflows from about 40000 nonlinear residuals (exponential
# curve fitting at 65536 points, for example). Evaluation afterwards runs on MathOptInterface's flat tape and needs no
# large stack. Internal.
function jump_nls_model(model, F)
    task = Task(() -> MathOptNLSModel(model, F), 1 << 30)
    schedule(task)
    return fetch(task)
end

"""
    jump_model(name, nls::MathOptNLSModel, x0) -> ModelDefinition

The `ModelDefinition` of a JuMP model: the model benchmark's cost (`obj`) and cost-and-linear-system (`obj`, `grad!` and
the exact Hessian, `hess_coord!`), both at the start `x0` with JuMP's cache cleared first, and `reset!`, which puts `x0`
back as the start. Internal.
"""
function jump_model(name::String, nls, x0::Vector{Float64})
    g = zeros(Float64, nls.meta.nvar)
    h_vals = zeros(Float64, nls.meta.nnzh)
    return ModelDefinition(
        name,
        nls,
        () -> begin
            reset_nlp_cache!(nls)
            NLPModels.obj(nls, x0)
        end,
        () -> begin
            reset_nlp_cache!(nls)
            c = NLPModels.obj(nls, x0)
            NLPModels.grad!(nls, x0, g)
            NLPModels.hess_coord!(nls, x0, h_vals)
            return (c, h_vals)
        end,
        () -> begin
            copyto!(nls.meta.x0, x0)
            reset_nlp_cache!(nls)
        end
    )
end

# A model a problem does not build at a size (decision 18: a JuMP model whose build takes over 300 s or 8 GB there,
# measured): the rows paired with it are skipped with its reason, and the model benchmark passes over it. Internal
struct UnbuiltModel
    reason::String
end

"""
    unbuilt_model(name, reason) -> ModelDefinition

The placeholder for the model `name`, not built at this size for `reason` (decision 18). The pairing still finds it, so
its rows are `:skipped` with `reason` rather than run on another model; phase 1 does not measure it.
"""
unbuilt_model(name::String, reason::String) =
    ModelDefinition(name, UnbuiltModel(reason), () -> NaN, () -> (NaN, nothing), () -> nothing)

is_built(m::ModelDefinition) = !(m.model isa UnbuiltModel)
