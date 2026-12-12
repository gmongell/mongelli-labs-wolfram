# Mixture composition

How do integer molecule counts map to mass fractions in a binary simulation box?

Mix n ethanol molecules with 100 water molecules using rounded molar masses 46.07 and 18.015 g/mol. Recover the count ratio from mass fraction.

**Check.** Avogadro's constant cancels. Inverting the mass fraction must recover n/100. Scaling both counts leaves the fraction unchanged.

[Open the notebook](../notebooks/mixtures.nb) · [Method reference](https://doi.org/10.1016/j.polymer.2015.11.003) · [All subjects](../README.md)

G. F. Mongelli, The surface activity of polymers in cosolvated systems determined from computational simulation, Polymer 82 (2016), 133-137. Research context

Each row uses a separate value of n. The last column compares extracted inputs where a close match exists. Follow the file link for original authorship, terms and dependencies.

| Assignment | n | Source context | Inputs | Closest match |
|---|---:|---|---:|---|
| ML-MIXTURES-01 | 1 | [EChE701_DoctoralProposalPlots.nb](https://github.com/gmongell/Mathematica_PhD_CWRU_EChE/blob/8e7fe635881dd0483aea4724f4593c35140af13b/EChE701_DoctoralProposalPlots.nb) | 190 |  |
| ML-MIXTURES-02 | 2 | [MassPerVsNumMolecules.nb](https://github.com/gmongell/Mathematica_PhD_Dissertation_CWRU_EChE/blob/59c7939adc11727a8b46bb326c6e24d7fd1a0563/MassPerVsNumMolecules.nb) | 30 |  |
| ML-MIXTURES-03 | 3 | [MassPerVsNumMoleculesExtended.nb](https://github.com/gmongell/Mathematica_PhD_Dissertation_CWRU_EChE/blob/59c7939adc11727a8b46bb326c6e24d7fd1a0563/MassPerVsNumMoleculesExtended.nb) | 33 | ML-MIXTURES-05 (83%) |
| ML-MIXTURES-04 | 4 | [MassPerVsNumMoleculesExtended2.nb](https://github.com/gmongell/Mathematica_PhD_Dissertation_CWRU_EChE/blob/59c7939adc11727a8b46bb326c6e24d7fd1a0563/MassPerVsNumMoleculesExtended2.nb) | 48 | ML-MIXTURES-03 (62%) |
| ML-MIXTURES-05 | 5 | [MassPerVsNumMoleculesExtended_ForPresentation.nb](https://github.com/gmongell/Mathematica_PhD_Dissertation_CWRU_EChE/blob/59c7939adc11727a8b46bb326c6e24d7fd1a0563/MassPerVsNumMoleculesExtended_ForPresentation.nb) | 31 | ML-MIXTURES-03 (83%) |
