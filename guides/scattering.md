# Small-particle scattering

How does scattering efficiency change in the small-sphere limit?

For a nonabsorbing sphere of relative index 3/2, use x=1/(100+n) and the Rayleigh approximation. Compare x with 2x at fixed index.

**Check.** The leading efficiency is (8/3)x^4 |(m^2-1)/(m^2+2)|^2. Doubling the size parameter increases this approximation by 16. This only tests the small-particle limit.

[Open the notebook](../notebooks/scattering.nb) · [Method reference](https://omlc.org/software/mie/mie_doc.pdf) · [All subjects](../README.md)

S. Prahl, Mie Scattering, small spheres. See also W. J. Wiscombe, Applied Optics 19 (1980), doi:10.1364/AO.19.001505

Each row uses a separate value of n. The last column compares extracted inputs where a close match exists. Follow the file link for original authorship, terms and dependencies.

| Assignment | n | Source context | Inputs | Closest match |
|---|---:|---|---:|---|
| ML-SCATTERING-01 | 1 | [ForAppendix_ext1.2.nb](https://github.com/gmongell/Mathematica_MS_Dissertation_UR_ChemE/blob/f1e4c2d27301206e6abf5068911fe941717c836c/ForAppendix_ext1.2.nb) | 90 | ML-SCATTERING-02 (89%) |
| ML-SCATTERING-02 | 2 | [ForAppendix_ext1.3.nb](https://github.com/gmongell/Mathematica_MS_Dissertation_UR_ChemE/blob/f1e4c2d27301206e6abf5068911fe941717c836c/ForAppendix_ext1.3.nb) | 90 | ML-SCATTERING-01 (89%) |
| ML-SCATTERING-03 | 3 | [ForAppendix_ext1.4_100nm.nb](https://github.com/gmongell/Mathematica_MS_Dissertation_UR_ChemE/blob/f1e4c2d27301206e6abf5068911fe941717c836c/ForAppendix_ext1.4_100nm.nb) | 197 | ML-SCATTERING-05 (73%) |
| ML-SCATTERING-04 | 4 | [ForAppendix_ext1.4_workingmodel5.26.2012.nb](https://github.com/gmongell/Mathematica_MS_Dissertation_UR_ChemE/blob/f1e4c2d27301206e6abf5068911fe941717c836c/ForAppendix_ext1.4_workingmodel5.26.2012.nb) | 0 |  |
| ML-SCATTERING-05 | 5 | [ForAppendix_ext1.9_100nm.nb](https://github.com/gmongell/Mathematica_MS_Dissertation_UR_ChemE/blob/f1e4c2d27301206e6abf5068911fe941717c836c/ForAppendix_ext1.9_100nm.nb) | 199 | ML-SCATTERING-03 (73%) |
| ML-SCATTERING-06 | 6 | [MieCode_ExtALL_ver2.nb](https://github.com/gmongell/Mathematica_MS_Dissertation_UR_ChemE/blob/f1e4c2d27301206e6abf5068911fe941717c836c/MieCode_ExtALL_ver2.nb) | 262 | ML-SCATTERING-07 (60%) |
| ML-SCATTERING-07 | 7 | [MieCode_ExtALL_ver3 (2).nb](https://github.com/gmongell/Mathematica_MS_Dissertation_UR_ChemE/blob/f1e4c2d27301206e6abf5068911fe941717c836c/MieCode_ExtALL_ver3%20%282%29.nb) | 333 | ML-SCATTERING-06 (60%) |
| ML-SCATTERING-08 | 8 | [MieCode_ExtALL_ver4_forIndividualAlbedoPlots.nb](https://github.com/gmongell/Mathematica_MS_Dissertation_UR_ChemE/blob/f1e4c2d27301206e6abf5068911fe941717c836c/MieCode_ExtALL_ver4_forIndividualAlbedoPlots.nb) | 224 | ML-SCATTERING-09 (81%) |
| ML-SCATTERING-09 | 9 | [MieCode_ExtALL_ver4_forIndividualAsymFactorPlots.nb](https://github.com/gmongell/Mathematica_MS_Dissertation_UR_ChemE/blob/f1e4c2d27301206e6abf5068911fe941717c836c/MieCode_ExtALL_ver4_forIndividualAsymFactorPlots.nb) | 226 | ML-SCATTERING-11 (82%) |
| ML-SCATTERING-10 | 10 | [MieCode_ExtALL_ver4_forIndividualCPlots.nb](https://github.com/gmongell/Mathematica_MS_Dissertation_UR_ChemE/blob/f1e4c2d27301206e6abf5068911fe941717c836c/MieCode_ExtALL_ver4_forIndividualCPlots.nb) | 250 | ML-SCATTERING-09 (82%) |
| ML-SCATTERING-11 | 11 | [MieCode_ExtALL_ver4_forIndividualQPlots.nb](https://github.com/gmongell/Mathematica_MS_Dissertation_UR_ChemE/blob/f1e4c2d27301206e6abf5068911fe941717c836c/MieCode_ExtALL_ver4_forIndividualQPlots.nb) | 250 | ML-SCATTERING-09 (82%) |
| ML-SCATTERING-12 | 12 | [MieCode_ExtALL_ver8.7_2.1to2.4index.nb](https://github.com/gmongell/Mathematica_MS_Dissertation_UR_ChemE/blob/f1e4c2d27301206e6abf5068911fe941717c836c/MieCode_ExtALL_ver8.7_2.1to2.4index.nb) | 267 | ML-SCATTERING-09 (62%) |
| ML-SCATTERING-13 | 13 | [MieCode_ver10_Doversion_withexport.nb](https://github.com/gmongell/Mathematica_MS_Dissertation_UR_ChemE/blob/f1e4c2d27301206e6abf5068911fe941717c836c/MieCode_ver10_Doversion_withexport.nb) | 1 |  |
| ML-SCATTERING-14 | 14 | [Mie_SingleParticleSize.nb](https://github.com/gmongell/Mathematica_MS_Dissertation_UR_ChemE/blob/f1e4c2d27301206e6abf5068911fe941717c836c/Mie_SingleParticleSize.nb) | 126 | ML-SCATTERING-01 (52%) |
