# Chapter 3: Scalable Parallel Execution

This chapter covers CUDA thread hierarchy (grid, blocks, threads), mapping to multidimensional data, synchronization, resource/occupancy considerations, and basic performance intuition.

Contents:
- original/  Original labs and exercises as provided
- additional/ New variations to deepen understanding

Build prerequisites:
- CUDA Toolkit (nvcc)

How to build:
- Each lab README includes example commands. Typically:
  - nvcc -O2 file.cu -o app
  - ./app [args]

Additional labs overview:
- vector_add_unified_memory: Vector addition using Unified Memory
- matrix_addition_strided: Matrix addition variant exploring memory access patterns
- mat_vec_mul_shared: Matrix-vector multiplication tiling the vector into shared memory
- image_blur_shared: Image blur with shared memory tiling and halo handling
- device_query: Query and print device properties (relates to resource limits/occupancy)

See additional/ folder for details.
Build
- Build all additional labs:
  - make -C ../../..
- Or build per lab by running make within each additional lab folder.

Additional exercises
- See additional/exercises/ for written exercises that complement the labs with analysis and coding prompts.
