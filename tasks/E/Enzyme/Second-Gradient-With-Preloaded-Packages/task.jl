# Task: Second Gradient With Preloaded Packages
# Package: Enzyme
# Dependencies: CUDA, KernelAbstractions, ReverseDiff, Turing, Zygote
# Author: @wsmoses
# Created: 2026-12-29
# Sample timings: install in 163.5s, run in 1.504s

import Turing, ReverseDiff, CUDA, KernelAbstractions, Zygote

__t1 = time()

using Enzyme

__t2 = time()

f(x) = sum(abs2, x)
x = rand(10)
gradient(Reverse, f, x)

__t2b = time()

g(x) = sum(sin, x)
gradient(Reverse, g, x)

__t3 = time()

__t_using = __t2 - __t1
__t_script = __t3 - __t2b
__t_total = __t_using + __t_script
println(stdout, "$__t_using, $__t_script, $__t_total seconds")
