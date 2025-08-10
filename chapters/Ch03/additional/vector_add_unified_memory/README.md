## Vector Add (Unified Memory)

Learning objectives:
- Use cudaMallocManaged (Unified Memory) instead of explicit cudaMalloc/cudaMemcpy.
- Compare simplicity vs explicit memory management.

Build:
- nvcc -O2 vector_add_unified_memory.cu -o vec_um

Run:
- ./vec_um &lt;block_size&gt; &lt;input_len&gt;

Example:
- ./vec_um 256 1000000
