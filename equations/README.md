# Differential equations in Wolfram Language

[25 worked assignments](Assignments.md) · [Notebook](Assignments.nb) · [Package](MongelliDE.wl) · [Source map](ArchiveMap.csv) · [Test results](Results.txt)

Mongelli Labs · Guy Francis Mongelli · 12 December 2026

Start with one model. For example, a rod of length π has zero endpoint temperatures and initial temperature sin(x) + sin(3x)/3. Here is its exact two-mode solution for unit diffusivity. Run from the repository root in a fresh session.

```wolfram
Get["equations/MongelliDE.wl"];
rows = {{{{"DD",1,Pi}},1}, {{{"DD",3,Pi}},1/3}};
u = MLSeries["Heat",rows,{x},t,1];
Simplify[D[u,t] - D[u,{x,2}]]
{u /. x->0, u /. x->Pi, u /. t->0}
```

The two modes decay as exp(−t) and exp(−9t). The differential residual and both boundary traces vanish. Assignment DE-08 checks this calculation. DE-16 computes Fourier coefficients from an initial field.

## Choosing a method

| Model or task | Entry points | Conditions |
|---|---|---|
| First-order scalar ODE | `MLIntegratingFactor` | Regular interval, specified initial point and distinct integration dummy |
| Coupled linear evolution | `MLLinear`, `MLForced`, `MLTwoPoint` | Constant matrix. Initial values at zero, or a regular two-point linear constraint |
| Higher-order ODE | `MLCompanion`, `MLTaylorODE` | Coefficients in ascending derivative order. Taylor recurrence requires polynomial data and an ordinary point |
| Nonlinear vector evolution | `MLLocalIVP` | Local Taylor approximation for analytic right-hand sides. Test convergence before extrapolation |
| Constant second-order principal part in two variables | `MLCharacteristics` | Homogeneous constant coefficients. Complex characteristic profiles must be analytic |
| Rectangular heat, wave or Poisson equation | `MLMode`, `MLBasis`, `MLHeat`, `MLWave`, `MLPoisson`, `MLSeries` | Explicitly chosen modes, homogeneous separated conditions. Exact on a finite prescribed span |
| Reaction and diffusion of several species | `MLCoupled` | Shared spatial modes, constant reaction and diffusion matrices. No matrix commutation assumption |
| Curved coordinates or custom eigenfunctions | `MLChart`, `MLMetric`, `MLLaplacian`, `MLSeparated` | Supply a regular chart and verify the eigenpair and boundary traces |
| Regular radial heat mode | `MLRadial`, `MLRadialHeat` | Dimension at least two. Select positive wavenumbers from the boundary equation |
| Interval Green function | `MLGreen`, `MLBoundarySolve` | Supply a fundamental pair and a nonsingular separated boundary map |
| Whole Euclidean space | `MLFreeGreen`, `MLHeatKernel` | Distance positive for point sources. Heat kernel needs positive time and diffusivity |
| Other symbolic or numerical models | `MLNative` | Requires a Wolfram kernel and conditions accepted by DSolveValue or NDSolveValue |

A coordinate change does not make an arbitrary PDE separable. Specify the domain, material coefficients, initial data and boundary operators before choosing a method. Check existence, uniqueness, regularity, units and stability independently. These routines make no claim of universal solvability.

## Coordinates, connections and dimensions

```wolfram
cart = MLChart["Cartesian",{x,y}];
map = {r Cos[th],r Sin[th]};
polar = MLPullback[cart,map,{r,th}];
Simplify[MLLaplacian[polar,f[r,th]]]
Simplify[MLConnectionChange[cart,map,{r,th},1,2,2]]
MLGamma[polar,1,2,2]
```

The last two expressions both give −r. The map specifies old coordinates as functions of new ones. If J is its Jacobian, the new metric is Jᵀ g J after substitution. The connection transformation also requires the map Hessian. Dropping it would give a spurious zero when starting in Cartesian coordinates. See [1,2].

Built-in choices in this package include Cartesian, Polar, Cylindrical with extra Cartesian axes, Spherical, Hyperspherical, LogPolar, Parabolic, Elliptic, Toroidal and time-first Minkowski. Elliptic and toroidal use unit focal scale. Spherical angles start with the polar angle. Restrict the chart to a nonsingular patch, for example r > 0 and 0 < θ < π in 3D. A limit at a pole is a separate calculation.

For other chart names or parameter specifications, `MLChart` delegates to Wolfram's coordinate database where available. For instance, use `MLChart[{"ProlateSpheroidal",3},{u,v,w}]` in a Wolfram kernel. Supply a custom symmetric nonsingular metric with `MLMetric[q,g]` or use `MLPullback` on an immersion. A square nonsingular map is required to transform every tensor slot. Use distinct, unassigned coordinate symbols. Symbolic parameters must satisfy all invertibility and domain conditions.

For one component, `MLChange[old,map,q,components,variance,index]` contracts upper slots with the inverse Jacobian and lower slots with the Jacobian. The component function takes a list of one-based indices. Example: `Function[idx,Extract[m,idx]]` for a rank-two array m. Use +1 for an upper slot and −1 for a lower slot. `MLCovariant[geom,components,variance,index,j]` adds the connection terms for the derivative in direction j. `MLTensorEntry` evaluates a specified entry of a sum of factored tensors.

Spatial dimension, differential order, number of tensor indices and number of separable products are independent. Add an axis to a Cartesian basis by appending one specification and its coordinate. A constant Neumann or periodic mode embeds a lower-dimensional solution unchanged along that axis. A Dirichlet axis instead contributes a nonzero eigenvalue. For a radial field, reduce the spatial equation to one radial variable using

$$
\mathcal L_{d,\ell} R=R''+\frac{d-1}{r}R'-\frac{\ell(\ell+d-2)}{r^2}R.
$$

This reduction assumes an angular eigenmode of degree ℓ. Multiply the result of `MLRadialHeat` by its angular function. For a sphere of radius R, impose a zero of the radial factor at R for Dirichlet or of its derivative for Neumann. Recover the constant mode separately. See [8].

## Boundary and initial data

On [0,L], one axis is `{family,n,L}`. D means zero value and N means zero coordinate derivative. Read the letters left to right. The basis is real and unnormalized. `MLMode` returns the field, eigenvalue of the negative second derivative and squared integral norm. A box mode multiplies fields and norms and adds eigenvalues.

| Family | Index | Basis |
|---|---|---|
| DD | n ≥ 1 | sin(nπx/L) |
| NN | n ≥ 0 | cos(nπx/L) |
| DN | n ≥ 0 | sin((n+½)πx/L) |
| ND | n ≥ 0 | cos((n+½)πx/L) |
| P | integer | constant at zero, cosine for positive indices and sine for negative indices, frequency 2π abs(n)/L |

Use `MLProject[f,axes,q]` for a single coefficient or `MLProjectTerms[{{fx,gy},{hx,ky}},axes,{x,y}]` for the field fx gy + hx ky with each factor depending on its own axis. Coefficients are scalar constants. For `MLSeries`, each row is `{axes,coefficient}` or `{axes,displacement,velocity}` for the wave equation. The final parameter is diffusivity, wave speed or prescribed mean. For Neumann or periodic Poisson problems explicitly include the zero mode to test mean forcing and fix the additive constant. A truncated series solves the projected problem. Check truncation and endpoint compatibility separately [3,4].

`MLRobin[{a,b},{c,d},L,k,x]` imposes a u(0)+b u′(0)=0 and returns a mode, the residual c u(L)+d u′(L) and k². Find roots of that residual including the k=0 branch. Consider imaginary k for negative eigenvalues. For each admissible eigenfunction use `MLSeparated` with its verified eigenvalue. The package does not enumerate all roots.

For general linear endpoint data, `MLTwoPoint[A,f,{t,a,b},L,R,g,s]` uses the matrix L + R exp(A(b−a)) to solve for the initial vector. Set L=I, R=−I and g=0 for periodic data. A singular matrix requires a compatibility condition and possibly an additional normalization [6].

## Green functions and lifting

```wolfram
v = MLBoundarySolve[{1,x},1,{x,0,1},{1,0,1},{1,1,0},1,s];
Simplify[{v,-D[v,{x,2}],v/.x->0,(v+D[v,x])/.x->1}]
```

The result is u=1+x/4−x²/2, with −u″=1, u(0)=1 and u(1)+u′(1)=0. The two independent solutions in the first argument must solve the same homogeneous equation for the operator −(p u′)′ + q u. Boundary triples are {coefficient of u, coefficient of u′, prescribed value}. At the left endpoint an outward conormal derivative requires a minus sign and the coefficient p(a). The code uses increasing-coordinate derivatives at both ends.

`MLGreen` returns branches for x < s and x > s followed by the inhomogeneous boundary lift. The kernel is continuous with jump p(s)(G′₊−G′₋)=−1. The weighted Wronskian and boundary determinant must be nonzero. A constant weighted Wronskian alone cannot verify the supplied fundamental pair against a particular potential q. Verify the pair first. For time-dependent boundary lifts subtract the lift and include its time derivative in the forcing. Free-space kernels require convolution and the appropriate decay or normalization conditions [5].

## Scaling check

[Scaling.wl](Scaling.wl) evolves the product of four-mode sine sums with coefficients 1/j on each [0,π] axis. [Scaling.csv](Scaling.csv) records one Mathics3 run on Aurora. Construction time includes symbolic assembly. It excludes kernel startup and explicit expansion checks.

| Dimensions | One-dimensional terms | Terms if expanded | Construction time |
|---:|---:|---:|---:|
| 1 | 4 | 4 | 0.122 s |
| 2 | 8 | 16 | 0.228 s |
| 3 | 12 | 64 | 0.376 s |
| 4 | 16 | 256 | 0.472 s |
| 8 | 32 | 65,536 | 0.995 s |
| 12 | 48 | 16,777,216 | 1.629 s |

Explicit sums matched exactly at dimensions 1, 2 and 3. Higher-dimensional entries count the modes algebraically. No dense 12D array was allocated. For R separable products, d axes and m modes per axis, `MLFactorHeat` retains R d m univariate contributions. This is a representation count, not an end-to-end speedup. It relies on a Cartesian product domain, shared homogeneous axis conditions and scalar constant diffusivity. Arbitrary data can require large R. Generic tensor transformations can still involve exponentially many nonzero components [9].

## Verification and source scope

Run each script from the repository root in a fresh session.

```sh
mathics -q -f equations/Checks.wl
mathics -q -f equations/Assignments.wl
mathics -q -f equations/Scaling.wl
wolframscript -file equations/NativeChecks.wls
```

The first two scripts passed 97 checks and 25 worked examples under Mathics3 10.0.1. Tests include analytic residuals, initial and boundary data, flux jumps, a numerical Bessel residual, factored-versus-expanded equality and invalid inputs. Taylor tests check only the represented orders. The last script is for an available, licensed Wolfram kernel. It has not been executed. No notebook front-end rendering or native DSolveValue, NDSolveValue or chart-database result was certified.

The native wrapper takes `MLNative["Symbolic",equations,fields,{x,t},seconds]` or `MLNative["Numeric",equations,fields,{{t,t0,t1},{x,x0,x1}},seconds]`. Supply explicit conditions in the equations list. Unsupported models, invalid data, solver timeouts and unevaluated calls require review. Check for messages, residuals, domain restrictions and convergence even if a solver returns a result [7].

The [archive map](ArchiveMap.csv) lists 63 public notebooks with selected solver, derivative or transform tokens in previously extracted Input or Code payloads. Input positions are one-based. Tokens can occur in comments, old notation, strings and documentation. The map links 42 solver-name matches, 13 derivative-notation matches and eight other matches to related assignments. These are source links and illustrative reductions. They do not certify that all models in those files have been recovered or solved. The [source catalog](../catalog/sources.csv) retains each alias and hash. No private path or historical source code is needed to run this package.

## References

1. D. Tong, [Introducing Riemannian Geometry](https://www.damtp.cam.ac.uk/user/tong/gr/grhtml/S3.html), especially the Levi-Civita connection and covariant derivatives.
2. Wolfram Research, [CoordinateChartData](https://reference.wolfram.com/language/ref/CoordinateChartData.html) and [CoordinateTransformData](https://reference.wolfram.com/language/ref/CoordinateTransformData.html).
3. NIST, [DLMF §1.8, Fourier Series](https://dlmf.nist.gov/1.8). See also [The heat equation with boundary conditions](https://web.math.utk.edu/~afreire/teaching/m435s14/Heat%20Equation2014.pdf), University of Tennessee.
4. University of Massachusetts Lowell, [Classification of Second Order Linear PDEs and Reduction to Canonical Form](https://faculty.uml.edu/spennell/Teaching/PDE/classification.pdf).
5. University of Chicago, [Boundary-Value Problems, §10.4](https://people.cs.uchicago.edu/~lebovitz/Eodesbook/slnew.pdf). See also NIST, [DLMF §1.18, Linear Second Order Differential Operators](https://dlmf.nist.gov/1.18).
6. Georgia Tech, [Nonhomogeneous Linear Systems](https://bonetto.math.gatech.edu/teaching/6307-fall09/25.pdf) and NIST, [DLMF §1.13, Differential Equations](https://dlmf.nist.gov/1.13).
7. Wolfram Research, [DSolveValue](https://reference.wolfram.com/language/ref/DSolveValue.html), [NDSolveValue](https://reference.wolfram.com/language/ref/NDSolveValue.html) and [GreenFunction](https://reference.wolfram.com/language/ref/GreenFunction.html).
8. NIST, [DLMF §10.2, Bessel’s Equation](https://dlmf.nist.gov/10.2).
9. T. G. Kolda and B. W. Bader (2009), [Tensor Decompositions and Applications](https://www.kolda.net/publication/koba09/), SIAM Review 51, 455–500, DOI 10.1137/07070111X.

Cite Guy Francis Mongelli, *Mongelli Labs Wolfram engineering notebooks*, the exact Git commit, package function and DE assignment ID. Cite the original file and its authors separately when using historical material. See [CITATION.cff](../CITATION.cff).

Copyright © 2026 Guy Francis Mongelli, doing business as Mongelli Labs. All rights reserved for new original material. [Rights and prior licenses](../RIGHTS.md).
