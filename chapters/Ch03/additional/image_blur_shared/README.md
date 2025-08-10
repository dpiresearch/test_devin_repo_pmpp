## Image Blur (Shared Memory Tiled)

Learning objectives:
- Use shared memory tiles with halo region for stencil operations.
- Practice __syncthreads and boundary conditions.

Build:
- nvcc -O2 image_blur_shared.cu -o blur_shared

Run:
- ./blur_shared &lt;width&gt; &lt;height&gt;

Note:
- This sample allocates a synthetic grayscale image and does not read/write files for simplicity.
