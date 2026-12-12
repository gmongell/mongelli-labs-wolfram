# Parallel reductions and benchmarking

How can the result of a parallel reduction be validated before its timing is trusted?

Sum the first 2n squares in two independent blocks. Compare the combined result with the closed form. If a device is available, report transfer and execution time separately.

**Check.** Exact integer reduction should be partition independent. A matching result does not establish a speedup or require a GPU.

[Open the notebook](../notebooks/compute.nb) · [Method reference](https://reference.wolfram.com/language/ref/ParallelSum.html) · [All subjects](../README.md)

Wolfram Language documentation, ParallelSum and VerificationTest

Each row uses a separate value of n. The last column compares extracted inputs where a close match exists. Follow the file link for original authorship, terms and dependencies.

| Assignment | n | Source context | Inputs | Closest match |
|---|---:|---|---:|---|
| ML-COMPUTE-01 | 1 | Original benchmark |  |  |
| ML-COMPUTE-02 | 2 | Original benchmark |  |  |
| ML-COMPUTE-03 | 3 | Original benchmark |  |  |
| ML-COMPUTE-04 | 4 | Original benchmark |  |  |
