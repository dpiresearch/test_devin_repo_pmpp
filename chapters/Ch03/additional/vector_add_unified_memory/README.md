## Vector Add (Unified Memory)

Learning objectives:
- Use cudaMallocManaged (Unified Memory) instead of explicit cudaMalloc/cudaMemcpy.
- Compare simplicity vs explicit memory management.

Difficulty: Easy

Build:
- make

Run:
- ./vec_um &lt;block_size&gt; &lt;input_len&gt;

Example:
- ./vec_um 256 1000000
