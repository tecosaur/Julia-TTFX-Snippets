# Task: Neural Network Training Step
# Package: Reactant
# Dependencies: Enzyme
# Author: @wsmoses
# Attribution: Reactant.jl automatic differentiation tutorial
# Created: 2026-12-26
# Sample timings: install in 321.2s, run in 23.771s

__t1 = time()

using Reactant
using Enzyme

__t2 = time()

Reactant.set_default_backend("cpu")

function neural_net(x, w1, w2, b1, b2)
    h = tanh.(w1 * x .+ b1)
    return w2 * h .+ b2
end

function loss(x, y, w1, w2, b1, b2)
    pred = neural_net(x, w1, w2, b1, b2)
    return sum(abs2, pred .- y)
end

x = Reactant.to_rarray(rand(Float32, 10, 32))
y = Reactant.to_rarray(rand(Float32, 1, 32))
w1 = Reactant.to_rarray(rand(Float32, 20, 10))
w2 = Reactant.to_rarray(rand(Float32, 1, 20))
b1 = Reactant.to_rarray(rand(Float32, 20))
b2 = Reactant.to_rarray(rand(Float32, 1))

function train_step(x, y, w1, w2, b1, b2, lr)
    (; val, derivs) = Enzyme.gradient(
        ReverseWithPrimal, loss, Const(x), Const(y), w1, w2, b1, b2
    )
    w1 .-= lr .* derivs[3]
    w2 .-= lr .* derivs[4]
    b1 .-= lr .* derivs[5]
    b2 .-= lr .* derivs[6]
    return val, w1, w2, b1, b2
end

f = @compile train_step(x, y, w1, w2, b1, b2, 0.001f0)
f(x, y, w1, w2, b1, b2, 0.001f0)

__t3 = time()

__t_using = __t2 - __t1
__t_script = __t3 - __t2
__t_total = __t3 - __t1
println(stdout, "$__t_using, $__t_script, $__t_total seconds")

