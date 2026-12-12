# Fourier harmonics

For an odd square wave with unit amplitude, how much of the mean-square signal does one odd harmonic carry?

Use the sine coefficient 4/(Pi m) for m = 2 n - 1. Derive its mean-square contribution, then compare it with the next odd harmonic.

**Check.** With unit mean square, harmonic m contributes 8/(Pi^2 m^2). As n increases, the fraction must decrease.

[Open the notebook](../notebooks/series.nb) · [Method reference](https://dlmf.nist.gov/1.8) · [All subjects](../README.md)

NIST Digital Library of Mathematical Functions, Sec. 1.8, Fourier Series

Each row uses a separate value of n. The last column compares extracted inputs where a close match exists. Follow the file link for original authorship, terms and dependencies.

| Assignment | n | Source context | Inputs | Closest match |
|---|---:|---|---:|---|
| ML-SERIES-01 | 1 | [ChE400_CP#1.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_CP%231.nb) | 2 |  |
| ML-SERIES-02 | 2 | [ChE400_CP#2_b.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_CP%232_b.nb) | 27 | ML-SERIES-03 (69%) |
| ML-SERIES-03 | 3 | [ChE400_Challenge Problem #2_a.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_Challenge%20Problem%20%232_a.nb) | 27 | ML-SERIES-02 (69%) |
| ML-SERIES-04 | 4 | [ChE400_FourierSeries.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_FourierSeries.nb) | 28 | ML-SERIES-02 (62%) |
| ML-SERIES-05 | 5 | [ChE400_HW#2 (2).nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%232%20%282%29.nb) | 9 |  |
| ML-SERIES-06 | 6 | [ChE400_HW#2_CP_#2_b.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%232_CP_%232_b.nb) | 28 | ML-SERIES-04 (60%) |
| ML-SERIES-07 | 7 | [ChE400_HW#2_CP_#2a.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%232_CP_%232a.nb) | 27 | ML-SERIES-03 (59%) |
| ML-SERIES-08 | 8 | [ChE400_HW#3_1.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%233_1.nb) | 21 |  |
| ML-SERIES-09 | 9 | [ChE400_HW#3_2,3,4.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%233_2%2C3%2C4.nb) | 86 |  |
| ML-SERIES-10 | 10 | [ChE400_HW#4_1.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%234_1.nb) | 68 | ML-SERIES-13 (68%) |
| ML-SERIES-11 | 11 | [ChE400_HW#5_Problems #1,2,&3 (2).nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%235_Problems%20%231%2C2%2C%263%20%282%29.nb) | 60 | ML-TRANSPORT-10 (77%) |
| ML-SERIES-12 | 12 | [ChE400_HW#5_Problems #1,2,&3.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%235_Problems%20%231%2C2%2C%263.nb) | 79 | ML-TRANSPORT-10 (65%) |
| ML-SERIES-13 | 13 | [ChE400_HW#5_Problems #1,2,&3_2nd attempt.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%235_Problems%20%231%2C2%2C%263_2nd%20attempt.nb) | 90 | ML-SERIES-10 (68%) |
| ML-SERIES-14 | 14 | [ChE400_HW#6_#1.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%236_%231.nb) | 129 |  |
| ML-SERIES-15 | 15 | [ChE400_PracticeFinal#1.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_PracticeFinal%231.nb) | 11 |  |
| ML-SERIES-16 | 16 | [ChE400_Sincos.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_Sincos.nb) | 64 |  |
| ML-SERIES-17 | 17 | [ChE400_Sqwv.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_Sqwv.nb) | 13 |  |
| ML-SERIES-18 | 18 | [ChE400_sol5.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_sol5.nb) | 10 |  |
| ML-SERIES-19 | 19 | [Example5.1.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example5.1.nb) | 11 |  |
| ML-SERIES-20 | 20 | [Example5.2a.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example5.2a.nb) | 12 | ML-SERIES-21 (50%) |
| ML-SERIES-21 | 21 | [Example5.2b.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example5.2b.nb) | 12 | ML-SERIES-20 (50%) |
| ML-SERIES-22 | 22 | [Example5.3.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Example5.3.nb) | 13 |  |
| ML-SERIES-23 | 23 | [Orthonormality.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Orthonormality.nb) | 85 |  |
| ML-SERIES-24 | 24 | [plotfourier.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/plotfourier.nb) | 17 |  |
| ML-SERIES-25 | 25 | [sol2.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/sol2.nb) | 49 |  |
| ML-SERIES-26 | 26 | [sol3.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/sol3.nb) | 9 |  |
| ML-SERIES-27 | 27 | [sol4.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/sol4.nb) | 30 |  |
