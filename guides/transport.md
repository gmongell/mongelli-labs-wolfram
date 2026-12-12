# Diffusion and boundary values

A rod of unit length has zero temperature at both ends. Its initial temperature is a single sine mode. Does the mode satisfy the dimensionless heat equation?

Set the wave number to n Pi. Compute the time derivative and second spatial derivative, then check both boundary values.

**Check.** The mode decays at rate (n Pi)^2. Both endpoints and the differential-equation residual vanish.

[Open the notebook](../notebooks/transport.nb) · [Method reference](https://reference.wolfram.com/language/ref/DSolve.html) · [All subjects](../README.md)

Kythe, Schaeferkotter and Puri, Partial Differential Equations and Boundary Value Problems with Mathematica, 2nd ed., ISBN 1584883146

Each row uses a separate value of n. The last column compares extracted inputs where a close match exists. Follow the file link for original authorship, terms and dependencies.

| Assignment | n | Source context | Inputs | Closest match |
|---|---:|---|---:|---|
| ML-TRANSPORT-01 | 1 | [ChE400_HW#2.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%232.nb) | 4 |  |
| ML-TRANSPORT-02 | 2 | [ChE400_HW#4_2.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%234_2.nb) | 6 |  |
| ML-TRANSPORT-03 | 3 | [ChE400_HW#4_3.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%234_3.nb) | 84 |  |
| ML-TRANSPORT-04 | 4 | [ChE400_HW#7_#2.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%237_%232.nb) | 29 |  |
| ML-TRANSPORT-05 | 5 | [ChE400_HW#7_Challenge.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%237_Challenge.nb) | 42 |  |
| ML-TRANSPORT-06 | 6 | [ChE400_HW#8.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%238.nb) | 94 |  |
| ML-TRANSPORT-07 | 7 | [ChE400_HW#9.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%239.nb) | 23 |  |
| ML-TRANSPORT-08 | 8 | [ChE400_HW#9Challenge.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%239Challenge.nb) | 18 |  |
| ML-TRANSPORT-09 | 9 | [ChE400_HWCP.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HWCP.nb) | 7 |  |
| ML-TRANSPORT-10 | 10 | [ChE400_Mod.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_Mod.nb) | 66 | ML-SERIES-11 (77%) |
| ML-TRANSPORT-11 | 11 | [ChE400_PlatonianReactorMeltdown_Final.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_PlatonianReactorMeltdown_Final.nb) | 56 |  |
| ML-TRANSPORT-12 | 12 | [ChE400_newtheat.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_newtheat.nb) | 65 |  |
| ML-TRANSPORT-13 | 13 | [EquationType.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/EquationType.nb) | 65 |  |
| ML-TRANSPORT-14 | 14 | [Example2.1.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example2.1.nb) | 17 |  |
| ML-TRANSPORT-15 | 15 | [Example2.15.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example2.15.nb) | 28 |  |
| ML-TRANSPORT-16 | 16 | [Example2.18.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example2.18.nb) | 6 |  |
| ML-TRANSPORT-17 | 17 | [Example2.19.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example2.19.nb) | 2 |  |
| ML-TRANSPORT-18 | 18 | [Example2.22.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example2.22.nb) | 28 |  |
| ML-TRANSPORT-19 | 19 | [Example2.23.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example2.23.nb) | 25 |  |
| ML-TRANSPORT-20 | 20 | [Example2.25.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example2.25.nb) | 30 |  |
| ML-TRANSPORT-21 | 21 | [Example2.5.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example2.5.nb) | 2 |  |
| ML-TRANSPORT-22 | 22 | [Example2.7.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example2.7.nb) | 15 |  |
| ML-TRANSPORT-23 | 23 | [Example2.8.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example2.8.nb) | 5 |  |
| ML-TRANSPORT-24 | 24 | [Example6.5.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example6.5.nb) | 8 |  |
| ML-TRANSPORT-25 | 25 | [Example6.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example6.nb) | 69 |  |
| ML-TRANSPORT-26 | 26 | [Example7.18.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example7.18.nb) | 52 |  |
| ML-TRANSPORT-27 | 27 | [Exercise2.4.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Exercise2.4.nb) | 43 |  |
| ML-TRANSPORT-28 | 28 | [InverseOperator.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/InverseOperator.nb) | 250 |  |
| ML-TRANSPORT-29 | 29 | [bessel.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/bessel.nb) | 7 |  |
| ML-TRANSPORT-30 | 30 | [eigenpair.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/eigenpair.nb) | 20 |  |
| ML-TRANSPORT-31 | 31 | [fd.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/fd.nb) | 147 |  |
| ML-TRANSPORT-32 | 32 | [galerkin.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/galerkin.nb) | 21 |  |
| ML-TRANSPORT-33 | 33 | [greens.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/greens.nb) | 110 |  |
| ML-TRANSPORT-34 | 34 | [perturbationmethods.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/perturbationmethods.nb) | 246 |  |
| ML-TRANSPORT-35 | 35 | [project7.3.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/project7.3.nb) | 58 |  |
| ML-TRANSPORT-36 | 36 | [project7.4.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/project7.4.nb) | 35 |  |
| ML-TRANSPORT-37 | 37 | [sol11.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/sol11.nb) | 10 |  |
| ML-TRANSPORT-38 | 38 | [sol6.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/sol6.nb) | 14 |  |
| ML-TRANSPORT-39 | 39 | [sol7.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/sol7.nb) | 74 |  |
| ML-TRANSPORT-40 | 40 | [sol8.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/sol8.nb) | 15 |  |
| ML-TRANSPORT-41 | 41 | [sol9.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/sol9.nb) | 14 |  |
| ML-TRANSPORT-42 | 42 | [EChE462_Presentation.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_Presentation.nb) | 1 |  |
