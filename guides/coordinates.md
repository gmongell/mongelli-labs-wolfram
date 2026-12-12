# Coordinate changes and tensor invariants

When a plane stress tensor is expressed in a rotated orthonormal frame, which scalars stay fixed?

Rotate the symmetric tensor {{n,1},{1,2}} with the 3-4-5 rotation. Compute its trace and determinant in both frames.

**Check.** An orthogonal similarity transformation preserves trace n+2 and determinant 2n-1.

[Open the notebook](../notebooks/coordinates.nb) · [Method reference](https://reference.wolfram.com/language/ref/Transpose.html) · [All subjects](../README.md)

Wolfram Language documentation, Transpose and matrix products

Each row uses a separate value of n. The last column compares extracted inputs where a close match exists. Follow the file link for original authorship, terms and dependencies.

| Assignment | n | Source context | Inputs | Closest match |
|---|---:|---|---:|---|
| ML-COORDINATES-01 | 1 | [ChE400_HW#1.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%231.nb) | 22 |  |
| ML-COORDINATES-02 | 2 | [ChE400_HW#1Part2.nb](https://github.com/gmongell/Mathematica_ChE_MS_UR/blob/e3c5b3aef282580e7a463b2e2292333238c933ac/ChE400_HW%231Part2.nb) | 6 |  |
| ML-COORDINATES-03 | 3 | [drum.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/drum.nb) | 5 |  |
| ML-COORDINATES-04 | 4 | [equilateral.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/equilateral.nb) | 42 |  |
| ML-COORDINATES-05 | 5 | [Untitled-1.nb](https://github.com/gmongell/Mathematica_MS_Dissertation_UR_ChemE/blob/f1e4c2d27301206e6abf5068911fe941717c836c/Untitled-1.nb) | 7 |  |
| ML-COORDINATES-06 | 6 | [EChE475_Aris4.11.1.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_Aris4.11.1.nb) | 28 |  |
| ML-COORDINATES-07 | 7 | [EChE475_Assign#1 (2).nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_Assign%231%20%282%29.nb) | 105 | ML-COORDINATES-08 (99%) |
| ML-COORDINATES-08 | 8 | [EChE475_Assign#1.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_Assign%231.nb) | 106 | ML-COORDINATES-07 (99%) |
| ML-COORDINATES-09 | 9 | [EChE475_Assign#1_notes (2).nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_Assign%231_notes%20%282%29.nb) | 47 | ML-COORDINATES-10 (100%) |
| ML-COORDINATES-10 | 10 | [EChE475_Assign#1_notes.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_Assign%231_notes.nb) | 47 | ML-COORDINATES-09 (100%) |
| ML-COORDINATES-11 | 11 | [EChE475_Assign#1a.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_Assign%231a.nb) | 50 |  |
| ML-COORDINATES-12 | 12 | [EChE475_Assign#2 (2).nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_Assign%232%20%282%29.nb) | 306 | ML-COORDINATES-13 (99%) |
| ML-COORDINATES-13 | 13 | [EChE475_Assign#2.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_Assign%232.nb) | 305 | ML-COORDINATES-12 (99%) |
| ML-COORDINATES-14 | 14 | [EChE475_CoordinateSystemTransforms.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_CoordinateSystemTransforms.nb) | 13 |  |
| ML-COORDINATES-15 | 15 | [EChE475_FinalExam.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_FinalExam.nb) | 349 |  |
| ML-COORDINATES-16 | 16 | [EChE475_MidtermExam.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_MidtermExam.nb) | 152 | ML-COORDINATES-17 (63%) |
| ML-COORDINATES-17 | 17 | [EChE475_MidtermExam_2.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_MidtermExam_2.nb) | 201 | ML-COORDINATES-16 (63%) |
| ML-COORDINATES-18 | 18 | [EChE475_MidtermExam_3.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_MidtermExam_3.nb) | 238 | ML-COORDINATES-17 (61%) |
| ML-COORDINATES-19 | 19 | [EChE475_TorroidalCoordinates.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE475_TorroidalCoordinates.nb) | 18 |  |
| ML-COORDINATES-20 | 20 | [EChE591.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE591.nb) | 11 |  |
