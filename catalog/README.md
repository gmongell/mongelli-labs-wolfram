# How the source catalog was built

The snapshot includes six notebook archives from the eleven repositories listed in the [guide](../README.md). Each row of [sources.csv](sources.csv) identifies a public Git object and a permanent URL at the reviewed commit. The source remains in the original archive. A reference identifies a research context, without asserting that the repository owner authored every cell.

* We checked the Git blob identifier and calculated SHA-256 over the original bytes. Identical blobs share one assignment. An alias remains a valid citation.
* A static scanner read the first expression in Input and Code cells, skipping quoted strings and comments when delimiting cells. It hashed each trimmed payload and then hashed the concatenated sequence of fixed-length hexadecimal digests. This preserves order and repeats. It does not evaluate any historical code, resolve packages or prove equivalence.
* [Related cases](related.csv) shows identical nonempty ordered sequences, plus pairs with at least three shared input occurrences and multiset Jaccard similarity of at least 0.50. The score divides the sum of per-payload minimum counts by the sum of maximum counts. Different metadata, output, initial states or parameter values can matter even with identical inputs.
* Subject placement uses names, repository descriptions and input symbols. An assignment illustrates a related method. It is not a reproduction of a historical result. Two readable notebooks yielded no Input or Code payload. Their placement uses context alone.
* The seven all-zero files are listed below to preserve the archival record. A similar title is insufficient to reconstruct missing bytes.

## Unreadable sources

- [ChE272_SeparationColumn_v3.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/ChE272_SeparationColumn_v3.nb) (547546 bytes)
- [ChE272_SeparationColumn_v4+control.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/ChE272_SeparationColumn_v4%2Bcontrol.nb) (89489 bytes)
- [ChE272_SeparationColumn_v5+control.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/ChE272_SeparationColumn_v5%2Bcontrol.nb) (200285 bytes)
- [ChE272_SeparationColumn_v6_CodeToAdd.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/ChE272_SeparationColumn_v6_CodeToAdd.nb) (6889 bytes)
- [ChE272_SeparationColumn_v6expt.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/ChE272_SeparationColumn_v6expt.nb) (77134 bytes)
- [ChE272_SeparationColumn_v7.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/ChE272_SeparationColumn_v7.nb) (81185 bytes)
- [PIDControlOfATankLevel-source.nb](https://github.com/gmongell/Mathematica_ChemicalEngineering/blob/45318b66b28a8c2a142f05d5d0748185bc28e857/PIDControlOfATankLevel-source.nb) (16427 bytes)
