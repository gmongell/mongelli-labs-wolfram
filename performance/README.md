# Native parallel heat-field sweep (development)

Copyright (c) 2026 Guy Francis Mongelli, doing business as Mongelli Labs. All rights reserved for original additions. See [RIGHTS.md](../RIGHTS.md). Existing permissions and historical source notices remain unchanged.

## Project summary

Evaluate the finite sine expansion u(x,t) = sum_k c_k sin(m_k pi x/L) exp[-alpha (m_k pi/L)^2 t] for the one-dimensional heat equation with constant positive diffusivity and homogeneous Dirichlet conditions. This is not a general PDE solver or experimental validation. Coefficients are supplied. Use consistent length and time units; alpha has units length^2/time. Rows are positions and columns are times.

## Native run from repository root

    wolframscript -local -file performance/HeatSweepChecks.wls

CPU uses Wolfram Dot (possibly internally threaded). Parallel requires at least two already-running local subkernels. In a fresh session use LaunchKernels[2], then CloseKernels[] when done. The routine rejects missing/locality-failing workers and observed serial fallback. Tune worker count against physical cores, logical processors, memory and license limits; hyperthreading is not assumed.

CUDA is explicit opt-in on a preinstalled, compatible CUDALink runtime. It checks CUDAQ and uses CUDADot. No GPU result is qualified by a CPU run and no silent CPU substitution is performed. Do not invoke CUDA mode to install resources. Default tests do not invoke CUDA.

The benchmark compares an identical bounded grid with CPU Dot. Median timings are exploratory, not a portable speedup claim. Startup is excluded, but matrix construction, computation and output validation are included. The workload is not optimized for GPU throughput.

## Code citation

Guy Francis Mongelli d/b/a Mongelli Labs (2026), *MongelliHeatSweep*, performance/HeatSweep.wl, [mongelli-labs-wolfram](https://github.com/gmongell/mongelli-labs-wolfram); cite the exact commit used. Cite original source and method references as applicable.

- [Transport guide](../guides/transport.md) and [MongelliDE](../equations/MongelliDE.wl) for mathematical context.
- Wolfram Research: [Dot](https://reference.wolfram.com/language/ref/Dot.html), [ParallelMap](https://reference.wolfram.com/language/ref/ParallelMap.html), [LaunchKernels](https://reference.wolfram.com/language/ref/LaunchKernels.html), [CUDADot](https://reference.wolfram.com/language/CUDALink/ref/CUDADot.html).

## Release boundary

Development addition. Existing signed main manifest remains untouched and does not attest to these new files. Native CPU tests do not certify the entire historical notebook corpus, front-end rendering or CUDA performance.
