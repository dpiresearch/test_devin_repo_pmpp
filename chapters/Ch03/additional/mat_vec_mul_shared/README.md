## Matrix–Vector Multiplication (Vector Tiled in Shared Memory)

Learning objectives:
- Tile the vector into shared memory to reduce global memory traffic.
- Practice grid/block configuration and boundary checks.

Build:
- nvcc -O2 mat_vec_mul_shared.cu -o mvm_shared

Run:
- ./mvm_shared &lt;n&gt;

Example:
- ./mvm_shared 4096
