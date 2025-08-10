# Chapter 3 — Additional Exercises

These exercises complement the original Chapter 3 content and the added labs by reinforcing grid/block sizing, memory access behavior, synchronization, and resource limits.

Instructions:
- Each exercise lists learning objectives and a suggested difficulty.
- Where code is requested, place it alongside the exercise (e.g., in a sibling folder), or modify an existing lab variant to demonstrate the concept.

1) Vector Add Variants: Bounds Checking and Striding
- Objectives:
  - Practice boundary checks in kernels.
  - Explore effects of strided access on coalescing.
- Difficulty: Easy
- Tasks:
  A. Modify a vector-add kernel to deliberately use a stride s (out[i] = in1[i*s] + in2[i*s]) and measure runtime as s varies (1, 2, 4, 8, …). Explain performance changes.
  B. Add and remove boundary checks (if (i < n)) and measure the effect on correctness and performance.

2) Grid/Block Sizing Explorer
- Objectives:
  - Learn how gridDim and blockDim affect utilization and idle threads.
  - Build intuition around warp multiples and occupancy basics.
- Difficulty: Easy
- Tasks:
  A. For a 1D problem with N = 10,000, compare block sizes {64, 128, 256, 512, 1024}. Compute number of blocks, total launched threads, and idle threads. Summarize trade-offs.
  B. Repeat for a 2D image (H x W) using 2D blocks (e.g., 8x8, 16x16, 32x32). Identify skewed shapes that hurt coalescing for row-major layouts.

3) Matrix Addition: Rows vs Columns vs 2D Threads
- Objectives:
  - Reinforce coalescing differences between row-wise, col-wise, and 2D-thread approaches.
- Difficulty: Easy–Medium
- Tasks:
  A. Implement and time three kernels: one thread/element (2D), row-wise loop per thread, col-wise loop per thread. Plot runtime vs n and discuss where each wins/loses.
  B. Add an alignment/padding experiment to see when coalescing improves.

4) Mat-Vec with Shared Memory and Tile Sizes
- Objectives:
  - Tune tile sizes and study shared memory usage vs occupancy.
- Difficulty: Medium
- Tasks:
  A. Parameterize TILE for the shared-memory mat-vec kernel and sweep TILE ∈ {64, 128, 256, 512}. Measure runtime and SM occupancy (using nvprof/nsys or device occupancy API) and explain trends.
  B. Add bounds-safety for non-multiples of TILE and verify correctness with random data.

5) Image Blur: Halo Handling Strategies
- Objectives:
  - Practice shared-memory tiling with halos and compare different boundary strategies.
- Difficulty: Medium
- Tasks:
  A. Implement three boundary strategies: clamp, mirror, and zero-padding. Compare output quality and runtime.
  B. Visualize differences (optional): compute mean absolute difference between outputs from each strategy.

6) Device Properties to Sane Defaults
- Objectives:
  - Use cudaGetDeviceProperties to pick defaults for block size and tile size.
- Difficulty: Easy
- Tasks:
  A. Write a helper that reads maxThreadsPerBlock and warpSize and returns a “recommended” block size (e.g., 256 or 512, rounded to a multiple of warpSize).
  B. Integrate this into one of the kernels and compare performance vs hand-picked values.

7) Occupancy Thought Exercise
- Objectives:
  - Reason about SM limits (threads per block, blocks per SM) and occupancy qualitatively.
- Difficulty: Easy
- Tasks:
  A. Given SM caps: up to 2048 threads and up to 16 blocks per SM, compute feasible block sizes to fully utilize threads. Which block sizes yield full utilization? Which are likely to under-utilize?
  B. Discuss cases where “max occupancy” doesn’t mean “max performance” (e.g., due to memory bandwidth or instruction mix).

8) Warp-Level Intrinsics Preview (Optional)
- Objectives:
  - Gain first exposure to warp primitives without requiring full reductions.
- Difficulty: Medium
- Tasks:
  A. Implement a kernel where each warp computes a partial sum of 32 elements using __shfl_down_sync, then writes one value per warp. Compare with a naive approach and discuss differences.

Notes:
- Encourage students to measure and reason. Performance on different devices may vary; focus on trends.
- For measurements, prefer large N/H/W to amortize overheads; report means of multiple runs.
