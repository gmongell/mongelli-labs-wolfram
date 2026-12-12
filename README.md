# Mongelli Labs · Wolfram engineering notebooks

Choose a physical or mathematical question below. Each guide links to a Wolfram notebook, worked checks, and the historical sources. The original 15 subject notebooks contain 196 parameterized cases across five fields. A separate differential equations notebook adds 25 worked assignments.

**Start with [reactor staging](guides/reactors.md)** to compare conversion at fixed residence time. For a numerical check without a notebook front end, run the plain Wolfram Language file in [tests](tests/Check.wl).

## Differential equations

[Solver guide](equations/README.md) · [Wolfram Language package](equations/MongelliDE.wl) · [25 worked assignments](equations/Assignments.md) · [Notebook](equations/Assignments.nb)

Solve selected ODE systems and PDEs using matrix propagation, coordinate transformations, Fourier modes and Green functions. The [source map](equations/ArchiveMap.csv) links 63 historical notebooks to the exercises. It includes reduced models and does not certify the original notebooks.

From a fresh kernel at the repository root, evaluate:

```wolfram
Get["equations/MongelliDE.wl"];
MLHeat[{{"DD",1,Pi},{"NN",2,Pi}},{x,y},1,1,t]
```

The result is exp(−5t) sin(x) cos(2y). The [97 checks and 25 exercises](equations/Results.txt) passed using Mathics3 10.0.1. Native Wolfram checks remain unrun.

## Problem guide

| Field | Question | Cases |
|---|---|---:|
| Mathematics | [Fourier harmonics](guides/series.md) | 27 |
| Mathematics | [Diffusion and boundary values](guides/transport.md) | 42 |
| Mathematics | [Coordinate changes and tensor invariants](guides/coordinates.md) | 20 |
| Mathematics | [Symbolic models and numerical checks](guides/symbolic.md) | 9 |
| Chemical engineering | [Reactor staging and conversion](guides/reactors.md) | 37 |
| Chemical engineering | [Step response and process control](guides/control.md) | 17 |
| Chemical engineering | [Vapor-liquid equilibrium and separations](guides/separation.md) | 3 |
| Chemical engineering | [Capillary pressure](guides/interface.md) | 1 |
| Molecular science | [Thermal populations](guides/thermo.md) | 5 |
| Molecular science | [Molecular interaction potentials](guides/potentials.md) | 4 |
| Molecular science | [Mixture composition](guides/mixtures.md) | 5 |
| Optics | [Small-particle scattering](guides/scattering.md) | 14 |
| Optics | [Thin films and optical interfaces](guides/layers.md) | 7 |
| Optics | [Polarization and phase](guides/polarization.md) | 1 |
| Scientific computing | [Parallel reductions and benchmarking](guides/compute.md) | 4 |

## Running the checks

Download a notebook from its guide and evaluate its Input cells in a fresh kernel. Each VerificationTest expects True. The exercises are independent of the historical files. For a complete Wolfram test run, start at the repository root and evaluate:

```wolfram
TestReport[FileNameJoin[{Directory[], "tests", "Assignments.wlt"}]]
```

The [196 Boolean expressions](tests/Check.wl) passed under Mathics3 10.0.1 on 2026-12-12. The [result table](tests/results.csv) records each case. The Wolfram kernel, notebook front end, historical code and hardware performance were not tested. See Wolfram Research’s [VerificationTest documentation](https://reference.wolfram.com/language/ref/VerificationTest.html).

## Source archives

The [catalog](catalog/README.md) resolves 248 notebook paths to 199 byte-distinct files. Of these, 192 readable source files have a corresponding assignment. Seven contain only zero bytes. Four additional exercises cover computational checks. The [source table](catalog/sources.csv) preserves every path and pinned commit. The [comparison table](catalog/related.csv) lists 46 pairs of related files.

| Repository | Subject |
|---|---|
| [BashScriptsForMassSimulations](https://github.com/gmongell/BashScriptsForMassSimulations) | Batch simulation workflows |
| [Mathematica_python_TMM_OLEDPixel](https://github.com/gmongell/Mathematica_python_TMM_OLEDPixel) | Transfer matrices and Green functions |
| [Meep_OLEDPixel](https://github.com/gmongell/Meep_OLEDPixel) | OLED electromagnetic simulation |
| [MolecularDynamicsSimulations_Bash](https://github.com/gmongell/MolecularDynamicsSimulations_Bash) | Molecular dynamics run preparation |
| [GromacsAnalyses](https://github.com/gmongell/GromacsAnalyses) | Trajectory analysis and polymer interfaces |
| [Mathematica_PhD_Dissertation_CWRU_EChE](https://github.com/gmongell/Mathematica_PhD_Dissertation_CWRU_EChE) | Force fields and molecular composition |
| [Mathematica_ChemicalEngineering](https://github.com/gmongell/Mathematica_ChemicalEngineering) | Reaction engineering, separations and control |
| [Mathematica_PhD_CWRU_EChE](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE) | Reactor networks and continuum models |
| [AnsysLumericalFDTDScripts](https://github.com/gmongell/AnsysLumericalFDTDScripts) | FDTD and Mie benchmarks |
| [Mathematica_MS_Dissertation_UR_ChemE](https://github.com/gmongell/Mathematica_MS_Dissertation_UR_ChemE) | Light scattering by particles |
| [Mathematica_ChE_MS_UR](https://github.com/gmongell/Mathematica_ChE_MS_UR) | Engineering mathematics and polarization |

## Citation and permissions

Cite Guy Francis Mongelli, *Mongelli Labs Wolfram engineering notebooks*, the assignment ID, and the exact commit you used. Cite the original authors and pinned source separately when drawing on prior work. Each guide supplies a method reference. See [CITATION.cff](CITATION.cff).

Copyright (c) 2026 Guy Francis Mongelli, doing business as Mongelli Labs. All rights reserved for new original material. Earlier and third-party work retains its own terms. Public access on GitHub follows its terms. See the [rights notice](RIGHTS.md) and [signature instructions](VERIFY.md).
