# CUDA Learning Exercises and Labs

This repository organizes CUDA exercises and labs by chapter and adds additional variations to deepen understanding of the concepts.

Goals:
- Preserve original chapter content unchanged.
- Provide additional variants per chapter focusing on performance, memory access, and scalability.
- Offer concise build/run instructions and learning objectives.

Prerequisites:
- CUDA-capable GPU and NVIDIA driver
- CUDA Toolkit (nvcc) installed and on PATH

Quick start:
- See chapters/Ch03/README.md
- Build examples with nvcc from each lab folder (commands in each README)

Repository layout:
- chapters/
  - Ch03/
    - original/     Original content extracted from provided materials
    - additional/   Added variations for practice and deeper learning

License: MIT (see LICENSE)
Build
- Use make at the repo root to build all Chapter 3 additional labs:
  - make
  - make clean

To build a single lab, cd into its folder under chapters/Ch03/additional/... and run make.
