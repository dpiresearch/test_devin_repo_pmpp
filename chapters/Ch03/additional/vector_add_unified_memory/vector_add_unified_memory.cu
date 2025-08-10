#include &lt;stdio.h&gt;
#include &lt;stdlib.h&gt;
#include &lt;time.h&gt;
#include &lt;cuda_runtime.h&gt;

__global__
void vec_add(int *in1, int *in2, int *out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i &lt; n) out[i] = in1[i] + in2[i];
}

int main(int argc, char** argv) {
    if (argc != 3) {
        printf("Usage: %s &lt;block_size&gt; &lt;input_len&gt;\n", argv[0]);
        return 1;
    }
    int blockSize = strtol(argv[1], NULL, 10);
    int n = strtol(argv[2], NULL, 10);

    int *a, *b, *c;
    cudaMallocManaged(&a, n * sizeof(int));
    cudaMallocManaged(&b, n * sizeof(int));
    cudaMallocManaged(&c, n * sizeof(int));

    srand((unsigned)time(NULL));
    for (int i = 0; i &lt; n; i++) {
        a[i] = rand() % 100;
        b[i] = rand() % 100;
        c[i] = 0;
    }

    int grid = (n + blockSize - 1) / blockSize;
    vec_add&lt;&lt;&lt;grid, blockSize&gt;&gt;&gt;(a, b, c, n);
    cudaDeviceSynchronize();

#ifdef DEBUG
    for (int i = 0; i &lt; n; i++) {
        printf(&quot;%d + %d = %d\n&quot;, a[i], b[i], c[i]);
    }
#endif

    cudaFree(a);
    cudaFree(b);
    cudaFree(c);
    return 0;
}
