# Mongelli Labs assignments

Copyright (c) 2026 Guy Francis Mongelli, doing business as Mongelli Labs. All rights reserved for new original material. Prior rights and file credits remain in force.

[Methods and references](README.md) · [Notebook](Assignments.nb) · [Runnable checks](Assignments.wl) · [Archive map](ArchiveMap.csv)

Use a fresh kernel. Work from the complete repository so that the notebook and MongelliDE.wl share a folder. Evaluate the first cell once, then solve each problem and compare the expression with its verification cell. True indicates that the check passed.

The first seven assignments reproduce particular equations or selected parameter values. Later examples include new boundary data, comparison problems and reduced models. A linked source provides context. Read the original credits for third-party contributions. No historical input cell is automatically executed.

For plain Wolfram Language, start from the repository root with `Get["equations/MongelliDE.wl"]`.

## Initial values and kinetic systems

### DE-01   Integrating factor

Solve y' + 2t y = 2t exp(-t^2), y(0)=3. Compare the integrating factor with a direct derivative.

```wolfram
answer = MLIntegratingFactor[2*t,2*t*Exp[-t^2],{t,0},3,s]

Simplify[answer-(3+t^2)*Exp[-t^2]]==0
```

Method references [6] in the [solver guide](README.md#references).

Related source files · [ML-COORDINATES-01](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%231.nb)

### DE-02   Harmonic forcing

Set the decay rate, forcing amplitude and angular frequency to one. Find the response of y'+y=cos(t) from rest. Separate the transient.

```wolfram
answer = First[MLForced[{{-1}},{0},{Cos[s]},s,t]]

Simplify[D[answer,t]+answer-Cos[t]]==0&&(answer/.t->0)==0
```

Method references [6] in the [solver guide](README.md#references).

Related source files · [ML-TRANSPORT-04](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%237_%232.nb)

### DE-03   Coupled concentration and accumulation

Set the two rates to 1 and 2. Solve the three balances with initial state {1,1,1}. Interpret the third state as an integral with a negative sign.

```wolfram
answer = MLLinear[{{-1,0,0},{1,-2,0},{0,-1,0}},{1,1,1},t]

Simplify[D[answer,t]-{-answer[[1]],answer[[1]]-2*answer[[2]],-answer[[2]]}]=={0,0,0}&&(answer/.t->0)=={1,1,1}
```

Method references [6] in the [solver guide](README.md#references).

Related source files · [ML-COORDINATES-12](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_Assign%232%20%282%29.nb) · [ML-COORDINATES-13](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_Assign%232.nb)

### DE-04   Variable coefficients

For y''-2x y'+y=0 and y(0)=y'(0)=1, compute a degree-ten approximation. Explain why the residual is checked only through degree eight.

```wolfram
answer = MLTaylorODE[{1,-2*x,1},0,{x,0},{1,1},10]

And@@Table[Coefficient[Expand[D[answer,{x,2}]-2*x*D[answer,x]+answer],x,j]==0,{j,0,8}]
```

Method references [6] in the [solver guide](README.md#references).

Related source files · [ML-TRANSPORT-07](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%239.nb)

### DE-05   Competing kinetic orders

Use z=1/C to solve C'=-1.2 C-1.1 C^2, C(0)=0.5. For the recycle variant multiply the quadratic coefficient by 1+R. Only the first species is modeled here.

```wolfram
answer = 1/MLIntegratingFactor[-6/5,11/10,{t,0},2,s]

Simplify[D[answer,t]+6*answer/5+11*answer^2/10]==0&&(answer/.t->0)==1/2
```

Method references [6] in the [solver guide](README.md#references).

Related source files · [ML-REACTORS-05](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/SinglePFTR.nb) · [ML-REACTORS-03](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/PFTRthenCSTR.nb) · [ML-REACTORS-02](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/PFTRrecycle.nb)

### DE-06   Fraction approaching equilibrium

For f'=2(1-f)^2 with f(0)=0, solve for 1/(1-f) and recover f. Check the equilibrium separately.

```wolfram
answer = 1-1/MLIntegratingFactor[0,2,{t,0},1,s]

Simplify[D[answer,t]-2*(1-answer)^2]==0&&(answer/.t->0)==0
```

Method references [6] in the [solver guide](README.md#references).

Related source files · [ML-THERMO-01](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE413.nb)

### DE-07   First-order decay

Solve C'=-3C with C(0)=2. Interpret 3 as the sum of parallel first-order rates under fixed conditions.

```wolfram
answer = First[MLLinear[{{-3}},{2},t]]

Simplify[D[answer,t]+3*answer]==0&&(answer/.t->0)==2
```

Method references [6] in the [solver guide](README.md#references).

Related source files · [ML-REACTORS-22](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_GroupAssign.nb) · [ML-REACTORS-23](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_GroupAssignment%232.nb) · [ML-REACTORS-32](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_ProblemSet%233.nb) · [ML-TRANSPORT-15](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example2.15.nb)

## Heat flow and order reduction

### DE-08   Heat conduction with a prescribed initial field

Complete the heat model with unit diffusivity, zero endpoints on [0,Pi] and initial field sin(x)+sin(3x)/3. Compare the two decay times.

```wolfram
answer = MLSeries["Heat",{{{{"DD",1,Pi}},1},{{{"DD",3,Pi}},1/3}},{x},t,1]

Simplify[D[answer,t]-D[answer,{x,2}]]==0&&(answer/.x->0)==0&&(answer/.x->Pi)==0
```

Method references [3,4] in the [solver guide](README.md#references).

Related source files · [ML-TRANSPORT-01](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%232.nb) · [ML-TRANSPORT-03](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%234_3.nb)

### DE-09   Spherical diffusion

Use radial symmetry to separate a regular unit-ball heat mode with a zero outer boundary. Explain the removable limit at the center.

```wolfram
answer = MLRadialHeat[r,t,3,0,Pi,1]

Simplify[D[answer,t]-MLRadial[answer,r,3,0]]==0&&Simplify[answer/.r->1]==0
```

Method references [1,8] in the [solver guide](README.md#references).

Related source files · [ML-TRANSPORT-02](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%234_2.nb)

### DE-10   Second order to first order

Write y''+4y=0 in companion form and evolve {y,y'} from {1,0}. Verify the velocity relation and the restoring force.

```wolfram
answer = MLLinear[First[MLCompanion[{4,0,1},0]],{1,0},t]

Simplify[D[answer,t]-{answer[[2]],-4*answer[[1]]}]=={0,0}
```

Method references [6] in the [solver guide](README.md#references).

Related source files · [ML-TRANSPORT-30](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/eigenpair.nb) · [ML-SYMBOLIC-03](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Intro2Mma.nb)

### DE-11   An initial value away from a singular point

On t>0 use the factor t for y'+y/t=exp(t)/t with y(1)=2. Integrate the equation for t y.

```wolfram
answer = (2+Integrate[Exp[s],{s,1,t}])/t

Simplify[t*D[answer,t]+answer-Exp[t]]==0&&Simplify[answer/.t->1]==2
```

Method references [6] in the [solver guide](README.md#references).

Related source files · [ML-SYMBOLIC-01](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_Tutorial.nb)

### DE-12   Characteristic evolution

Advance w'=w along a characteristic, with transverse datum cos(y). Show which variable is held fixed.

```wolfram
answer = First[MLLinear[{{1}},{Cos[y]},x]]

Simplify[D[answer,x]-answer]==0&&(answer/.x->0)==Cos[y]
```

Method references [6] in the [solver guide](README.md#references).

Related source files · [ML-TRANSPORT-27](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Exercise2.4.nb)

## Green functions and Fourier analysis

### DE-13   Screened Green function

Build the branches of g''-g=delta(x-s) on [0,1] with homogeneous Dirichlet data. Reverse the sign of the positive-operator kernel and check the unit derivative jump.

```wolfram
answer = -Take[MLGreen[{Exp[x],Exp[-x]},1,{x,0,1},{1,0,0},{1,0,0},s],2]

Simplify[D[answer[[2]]-answer[[1]],x]/.x->s]==1&&Simplify[answer[[1]]/.x->0]==0
```

Method references [5] in the [solver guide](README.md#references).

Related source files · [ML-TRANSPORT-33](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/greens.nb)

### DE-14   Boundary lifting

Solve -u''=1 with u(0)=1 and u(1)+u'(1)=0. Separate boundary forcing from volume forcing.

```wolfram
answer = MLBoundarySolve[{1,x},1,{x,0,1},{1,0,1},{1,1,0},1,s]

Simplify[D[answer,{x,2}]+1]==0&&Simplify[(answer+D[answer,x])/.x->1]==0
```

Method references [5] in the [solver guide](README.md#references).

Related source files · [ML-TRANSPORT-33](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/greens.nb)

### DE-15   Mixed walls and a periodic direction

Use a mixed sine mode along x and a periodic sine along y. Evolve the wave at speed two with displacement and velocity coefficients 2 and 3.

```wolfram
answer = MLWave[{{"DN",0,Pi},{"P",-1,2*Pi}},{x,y},2,3,2,t]

Simplify[D[answer,{t,2}]-4*(D[answer,{x,2}]+D[answer,{y,2}])]==0
```

Method references [3,4] in the [solver guide](README.md#references).

Related source files · [ML-TRANSPORT-05](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%237_Challenge.nb) · [ML-SERIES-05](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%232%20%282%29.nb)

### DE-16   Fourier projection

Project x on the first four Dirichlet modes over [0,Pi]. Distinguish the interior sine expansion from endpoint values.

```wolfram
answer = Table[MLProject[x,{{"DD",j,Pi}},{x}],{j,1,4}]

answer=={2,-1,2/3,-1/2}
```

Method references [3] in the [solver guide](README.md#references).

Related source files · [ML-SERIES-23](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Orthonormality.nb) · [ML-SERIES-24](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/plotfourier.nb) · [ML-TRANSPORT-06](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%238.nb) · [ML-TRANSPORT-25](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example6.nb)

## Geometry and coupled fields

### DE-17   Christoffel symbols in polar coordinates

Compute Gamma^r_(theta theta) from the Cartesian connection. Check the map Hessian against an independent metric calculation.

```wolfram
answer = Simplify[MLConnectionChange[MLChart["Cartesian",{x,y}],{r*Cos[th],r*Sin[th]},{r,th},1,2,2]]

answer==-r&&answer==MLGamma[MLChart["Polar",{r,th}],1,2,2]
```

Method references [1,2] in the [solver guide](README.md#references).

Related source files · [ML-COORDINATES-07](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_Assign%231%20%282%29.nb) · [ML-COORDINATES-08](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_Assign%231.nb) · [ML-COORDINATES-11](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_Assign%231a.nb)

### DE-18   A scalar wave in spacetime

Apply the scalar wave operator in a time-first Minkowski chart to (t-x)^3. Identify the sign of the time term.

```wolfram
answer = MLLaplacian[MLChart["Minkowski",{t,x,y,z}],(t-x)^3]

Simplify[answer]==0
```

Method references [1,2] in the [solver guide](README.md#references).

Related source files · [ML-COORDINATES-15](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_FinalExam.nb) · [ML-COORDINATES-16](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_MidtermExam.nb) · [ML-COORDINATES-17](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_MidtermExam_2.nb) · [ML-COORDINATES-18](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_MidtermExam_3.nb)

### DE-19   Reaction and diffusion

Couple two concentration balances with different diffusivities in a shared sine mode. Verify the full system without commuting the matrices.

```wolfram
answer = MLCoupled[{{"DD",1,Pi}},{x},{{-1,0},{1,-2}},{{1,0},{0,2}},{1,0},t]

Simplify[D[answer,t]-{{-1,0},{1,-2}}.answer-{{1,0},{0,2}}.D[answer,{x,2}]]=={0,0}
```

Method references [3,6] in the [solver guide](README.md#references).

Related source files · [ML-REACTORS-07](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Smog%20Form-Sarah%20Gollub2.nb)

## Engineering model reductions

### DE-20   Stage-to-stage transport

Use a three-stage, fixed-end reduction of the balance chain. Retain the forward coefficient 1 and return coefficient 3/4. Compute the first five local orders for a unit pulse initial state. This omits the full column, feedback and equilibrium closures.

```wolfram
answer = MLLocalIVP[{-7*a/4+3*b/4,a-7*b/4+3*c/4,b-7*c/4},{a,b,c},{t,0},{1,0,0},5]

(answer/.t->0)=={1,0,0}&&(D[answer,t]/.t->0)=={-7/4,1,0}
```

Method references [6] in the [solver guide](README.md#references).

Related source files · [ML-CONTROL-01](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Final%20Draft.nb) · [ML-CONTROL-02](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/LMD%20ChE%20272%20Final%20Project.nb) · [ML-CONTROL-05](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/LMD%20che272%20Final%20Project%20take%202.nb) · [ML-CONTROL-08](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Pulse%20Disturbance.nb) · [ML-CONTROL-09](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Separation%20column_v4%2Bcontrol%20%282%29.nb) · [ML-CONTROL-10](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Take%20Home%20Final.nb) · [ML-CONTROL-14](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Unit%20Operation.nb) · [ML-SEPARATION-01](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Separation%20column_v3.nb) · [ML-SEPARATION-03](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_DistillationOfAnEthanolWaterMixture-source.nb)

### DE-21   Coupled nonlinear balances

Use a dimensionless two-state example a'=-ab, b'=ab-b with a(0)=b(0)=1. Verify the total balance to the retained order. The cited models have additional species or thermal terms.

```wolfram
answer = MLLocalIVP[{-a*b,a*b-b},{a,b},{t,0},{1,1},5]

And@@Table[Coefficient[Expand[D[Total[answer],t]+answer[[2]]],t,j]==0,{j,0,4}]
```

Method references [6] in the [solver guide](README.md#references).

Related source files · [ML-REACTORS-06](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Smog%20Form-Sarah%20Gollub.nb) · [ML-REACTORS-10](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_ActionOfAContinuousStirredTankReactor-MOD.nb) · [ML-REACTORS-11](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_ActionOfAContinuousStirredTankReactor-author.nb) · [ML-REACTORS-33](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_ProblemSet1.nb) · [ML-REACTORS-34](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_ProblemSet1_AdditionalThoughts.nb) · [ML-REACTORS-35](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_ProblemSet2.nb) · [ML-REACTORS-36](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_ProblemSet2_Recovered.nb) · [ML-REACTORS-37](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_ProblemSet3_Revised.nb) · [ML-CONTROL-17](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462__DynamicsOfANonadiabaticContinuouslyStirredTankReactor.nb)

### DE-22   Independent variable and rate law

Choose time as the independent variable and prescribe a dimensionless rate 3t^2. Find the remaining thickness with initial thickness 2. Restrict the physical solution to nonnegative values.

```wolfram
answer = MLIntegratingFactor[0,-3*t^2,{t,0},2,s]

Simplify[answer-2+t^3]==0
```

Method references [6] in the [solver guide](README.md#references).

Related source files · [ML-REACTORS-24](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_GroupAssignment%233.nb) · [ML-REACTORS-25](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_GroupAssignment%233_Revised%20%282%29.nb) · [ML-REACTORS-26](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_GroupAssignment%233_Revised.nb)

## Dimension and tensor rank

### DE-23   Factorized high-dimensional heat flow

Form four spatial axes with the first two sine modes each. Evolve the product without expanding the 16 joint modes.

```wolfram
answer = MLFactorHeat[{Table[{{{"DD",1,Pi},1},{{"DD",2,Pi},1/2}},{4}]},{x,y,z,w},1,t]

Simplify[(answer/.t->0)-Times@@((Sin[#]+Sin[2*#]/2)& /@ {x,y,z,w})]==0
```

Method references [3,9] in the [solver guide](README.md#references).

Related source files · [ML-TRANSPORT-34](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/perturbationmethods.nb)

### DE-24   Rank-six contraction

Evaluate one entry of the sum of two rank-one products with six slots of length four. Compare the work with constructing all 4096 entries.

```wolfram
answer = MLTensorEntry[{Table[{1,2,3,4},{6}],Table[{2,2,2,2},{6}]},{1,2,3,4,2,1}]

answer==112
```

Method references [9] in the [solver guide](README.md#references).

## Characteristic coordinates

### DE-25   Characteristic coordinates

Solve 4 u_xx - 7 u_xy + 3 u_yy = 0 locally using two arbitrary profiles. Show that the arguments y+x and y+3x/4 remove the pure second derivatives. The related teaching files also discuss derivative notation.

```wolfram
answer = MLCharacteristics[{4,-7,3},{x,y},f,g]

Simplify[4*D[answer,{x,2}]-7*D[answer,x,y]+3*D[answer,{y,2}]]==0
```

Method references [4,6] in the [solver guide](README.md#references).

Related source files · [ML-TRANSPORT-13](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/EquationType.nb) · [ML-TRANSPORT-14](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example2.1.nb) · [ML-TRANSPORT-18](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example2.22.nb) · [ML-TRANSPORT-19](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example2.23.nb) · [ML-TRANSPORT-20](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example2.25.nb) · [ML-TRANSPORT-28](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/InverseOperator.nb)
