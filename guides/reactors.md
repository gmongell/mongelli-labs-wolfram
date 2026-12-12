# Reactor staging and conversion

For an isothermal first-order reaction, does dividing a fixed total residence time among identical stirred tanks improve conversion?

Use a total Damkohler number of one. Compare a single tank, n equal tanks and an ideal plug-flow reactor at constant density.

**Check.** The n-tank exit fraction is (1+1/n)^(-n). Conversion starts at one half and approaches 1-exp(-1) from below.

[Open the notebook](../notebooks/reactors.nb) · [Method reference](https://websites.umich.edu/~elements/7e/powerpoints/2022lectures/Lecture%202-Conversion%20Levenspiel%20and%20Reactor%20Staging.pdf) · [All subjects](../README.md)

University of Michigan, Elements of Chemical Reaction Engineering, conversion and reactor staging

Each row uses a separate value of n. The last column compares extracted inputs where a close match exists. Follow the file link for original authorship, terms and dependencies.

| Assignment | n | Source context | Inputs | Closest match |
|---|---:|---|---:|---|
| ML-REACTORS-01 | 1 | [CSTRs_Single_Series.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/CSTRs_Single_Series.nb) | 3 |  |
| ML-REACTORS-02 | 2 | [PFTRrecycle.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/PFTRrecycle.nb) | 1 |  |
| ML-REACTORS-03 | 3 | [PFTRthenCSTR.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/PFTRthenCSTR.nb) | 1 |  |
| ML-REACTORS-04 | 4 | [SingleCSTR.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/SingleCSTR.nb) | 2 |  |
| ML-REACTORS-05 | 5 | [SinglePFTR.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/SinglePFTR.nb) | 1 |  |
| ML-REACTORS-06 | 6 | [Smog Form-Sarah Gollub.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Smog%20Form-Sarah%20Gollub.nb) | 6 |  |
| ML-REACTORS-07 | 7 | [Smog Form-Sarah Gollub2.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/Smog%20Form-Sarah%20Gollub2.nb) | 6 |  |
| ML-REACTORS-08 | 8 | [EChE462_3CSTRsInSeriesAtDifferentTemperatures (2).nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_3CSTRsInSeriesAtDifferentTemperatures%20%282%29.nb) | 7 | ML-REACTORS-09 (75%) |
| ML-REACTORS-09 | 9 | [EChE462_3CSTRsInSeriesAtDifferentTemperatures.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_3CSTRsInSeriesAtDifferentTemperatures.nb) | 7 | ML-REACTORS-08 (75%) |
| ML-REACTORS-10 | 10 | [EChE462_ActionOfAContinuousStirredTankReactor-MOD.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_ActionOfAContinuousStirredTankReactor-MOD.nb) | 2 |  |
| ML-REACTORS-11 | 11 | [EChE462_ActionOfAContinuousStirredTankReactor-author.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_ActionOfAContinuousStirredTankReactor-author.nb) | 1 |  |
| ML-REACTORS-12 | 12 | [EChE462_Assign6_problem4.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_Assign6_problem4.nb) | 3 |  |
| ML-REACTORS-13 | 13 | [EChE462_Assignment#4.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_Assignment%234.nb) | 56 |  |
| ML-REACTORS-14 | 14 | [EChE462_Assignment#6_Rev2.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_Assignment%236_Rev2.nb) | 158 | ML-REACTORS-15 (59%) |
| ML-REACTORS-15 | 15 | [EChE462_Assignment#6_Rev3.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_Assignment%236_Rev3.nb) | 209 | ML-REACTORS-14 (59%) |
| ML-REACTORS-16 | 16 | [EChE462_Assignment5.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_Assignment5.nb) | 74 |  |
| ML-REACTORS-17 | 17 | [EChE462_CombiningTheCasesOf2And3CSTRs.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_CombiningTheCasesOf2And3CSTRs.nb) | 14 |  |
| ML-REACTORS-18 | 18 | [EChE462_ComputationOfTheVolumeOfACSTRAndAPFR-source.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_ComputationOfTheVolumeOfACSTRAndAPFR-source.nb) | 1 |  |
| ML-REACTORS-19 | 19 | [EChE462_ConversionVersusReactorVolumeForCSTRAndPFTR-source.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_ConversionVersusReactorVolumeForCSTRAndPFTR-source.nb) | 1 |  |
| ML-REACTORS-20 | 20 | [EChE462_ExponentialRelationShipsForSeriesReactions.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_ExponentialRelationShipsForSeriesReactions.nb) | 10 |  |
| ML-REACTORS-21 | 21 | [EChE462_FinalGroupAssignment.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_FinalGroupAssignment.nb) | 67 |  |
| ML-REACTORS-22 | 22 | [EChE462_GroupAssign.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_GroupAssign.nb) | 81 |  |
| ML-REACTORS-23 | 23 | [EChE462_GroupAssignment#2.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_GroupAssignment%232.nb) | 76 |  |
| ML-REACTORS-24 | 24 | [EChE462_GroupAssignment#3.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_GroupAssignment%233.nb) | 56 |  |
| ML-REACTORS-25 | 25 | [EChE462_GroupAssignment#3_Revised (2).nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_GroupAssignment%233_Revised%20%282%29.nb) | 39 | ML-REACTORS-26 (100%) |
| ML-REACTORS-26 | 26 | [EChE462_GroupAssignment#3_Revised.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_GroupAssignment%233_Revised.nb) | 39 | ML-REACTORS-25 (100%) |
| ML-REACTORS-27 | 27 | [EChE462_MaximizingConversionToAnIntermediateProductInAChainOfThreeCS.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_MaximizingConversionToAnIntermediateProductInAChainOfThreeCS.nb) | 14 | ML-REACTORS-29 (100%) |
| ML-REACTORS-28 | 28 | [EChE462_MaximizingConversionToAnIntermediateProductInAChainOfThreeCS-author.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_MaximizingConversionToAnIntermediateProductInAChainOfThreeCS-author.nb) | 7 |  |
| ML-REACTORS-29 | 29 | [EChE462_MaximizingConversionToAnIntermediateProductInAChainOfThreeCS_ModT.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_MaximizingConversionToAnIntermediateProductInAChainOfThreeCS_ModT.nb) | 14 | ML-REACTORS-27 (100%) |
| ML-REACTORS-30 | 30 | [EChE462_MaximizingConversionToAnIntermediateProductInATwoStageCSTR.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_MaximizingConversionToAnIntermediateProductInATwoStageCSTR.nb) | 6 |  |
| ML-REACTORS-31 | 31 | [EChE462_MaximizingConversionToAnIntermediateProductInATwoStageCSTR-author.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_MaximizingConversionToAnIntermediateProductInATwoStageCSTR-author.nb) | 2 |  |
| ML-REACTORS-32 | 32 | [EChE462_ProblemSet#3.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_ProblemSet%233.nb) | 140 |  |
| ML-REACTORS-33 | 33 | [EChE462_ProblemSet1.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_ProblemSet1.nb) | 137 |  |
| ML-REACTORS-34 | 34 | [EChE462_ProblemSet1_AdditionalThoughts.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_ProblemSet1_AdditionalThoughts.nb) | 74 |  |
| ML-REACTORS-35 | 35 | [EChE462_ProblemSet2.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_ProblemSet2.nb) | 214 | ML-REACTORS-36 (99%) |
| ML-REACTORS-36 | 36 | [EChE462_ProblemSet2_Recovered.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_ProblemSet2_Recovered.nb) | 213 | ML-REACTORS-35 (99%) |
| ML-REACTORS-37 | 37 | [EChE462_ProblemSet3_Revised.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE462_ProblemSet3_Revised.nb) | 111 |  |
