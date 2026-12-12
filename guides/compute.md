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

## Additional experiments

**ML-COMPUTE-01**  Compare the time spent copying two blocks with the time spent reducing them. For 64-bit input values, report the 16 n input bytes separately from the result.

**ML-COMPUTE-02**  Time a serial baseline and two independent workers on the same input. Calculate speedup as serial time divided by parallel time. Repeat with a larger array and report the median of five runs.

**ML-COMPUTE-03**  Compare contiguous blocks with odd and even indices. Account for all indices exactly once and verify that the two sums agree before comparing scheduling costs.

**ML-COMPUTE-04**  Check whether the desired accelerator is available before timing it. If it is unavailable, report the device run as skipped. Use the exact integer result as a CPU reference and separate startup cost from steady-state time.
