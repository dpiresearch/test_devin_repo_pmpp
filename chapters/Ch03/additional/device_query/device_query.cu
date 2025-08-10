#include &lt;stdio.h&gt;
#include &lt;cuda_runtime.h&gt;

int main() {
    int count = 0;
    cudaGetDeviceCount(&count);
    printf(&quot;Device count: %d\n&quot;, count);
    for (int i = 0; i &lt; count; i++) {
        cudaDeviceProp p;
        cudaGetDeviceProperties(&p, i);
        printf(&quot;\nDevice %d: %s\n&quot;, i, p.name);
        printf(&quot;  Compute capability: %d.%d\n&quot;, p.major, p.minor);
        printf(&quot;  Multiprocessors: %d\n&quot;, p.multiProcessorCount);
        printf(&quot;  Max threads per block: %d\n&quot;, p.maxThreadsPerBlock);
        printf(&quot;  Max threads dim: %d x %d x %d\n&quot;, p.maxThreadsDim[0], p.maxThreadsDim[1], p.maxThreadsDim[2]);
        printf(&quot;  Max grid size: %d x %d x %d\n&quot;, p.maxGridSize[0], p.maxGridSize[1], p.maxGridSize[2]);
        printf(&quot;  Warp size: %d\n&quot;, p.warpSize);
        printf(&quot;  Shared mem per block: %zu\n&quot;, p.sharedMemPerBlock);
        printf(&quot;  Registers per block: %d\n&quot;, p.regsPerBlock);
        printf(&quot;  Memory clock rate (kHz): %d\n&quot;, p.memoryClockRate);
        printf(&quot;  Memory bus width (bits): %d\n&quot;, p.memoryBusWidth);
        printf(&quot;  Total global mem (bytes): %zu\n&quot;, p.totalGlobalMem);
    }
    return 0;
}
