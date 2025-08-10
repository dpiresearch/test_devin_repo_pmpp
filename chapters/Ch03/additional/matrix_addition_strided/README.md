## Matrix Addition (Strided Access Variant)

Learning objectives:
- Observe access patterns when each thread iterates across columns vs rows.
- Discuss coalesced vs non-coalesced memory loads/stores.

Build:
- nvcc -O2 matrix_addition_strided.cu -o mat_add_strided

Run:
- ./mat_add_strided &lt;n&gt;

Example:
- ./mat_add_strided 1024
