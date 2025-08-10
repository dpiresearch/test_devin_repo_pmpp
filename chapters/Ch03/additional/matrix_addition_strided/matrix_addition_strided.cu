#include &lt;stdio.h&gt;
#include &lt;stdlib.h&gt;
#include &lt;cuda_runtime.h&gt;

__global__
void matrix_add_rowwise(float* C, const float* A, const float* B, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i &gt;= n) return;
    for (int j = 0; j &lt; n; j++) {
        C[i * n + j] = A[i * n + j] + B[i * n + j];
    }
}

__global__
void matrix_add_colwise(float* C, const float* A, const float* B, int n) {
    int j = blockIdx.x * blockDim.x + threadIdx.x;
    if (j &gt;= n) return;
    for (int i = 0; i &lt; n; i++) {
        C[i * n + j] = A[i * n + j] + B[i * n + j];
    }
}

int main(int argc, char** argv) {
    if (argc != 2) {
        printf(&quot;Usage: %s &lt;n&gt;\n&quot;, argv[0]);
        return 1;
    }
    int n = atoi(argv[1]);
    size_t bytes = (size_t)n * n * sizeof(float);

    float *hA = (float*)malloc(bytes);
    float *hB = (float*)malloc(bytes);
    float *hC = (float*)malloc(bytes);

    for (int i = 0; i &lt; n; i++)
        for (int j = 0; j &lt; n; j++) {
            hA[i * n + j] = 1.0f;
            hB[i * n + j] = 2.0f;
        }

    float *dA, *dB, *dC;
    cudaMalloc(&dA, bytes);
    cudaMalloc(&dB, bytes);
    cudaMalloc(&dC, bytes);

    cudaMemcpy(dA, hA, bytes, cudaMemcpyHostToDevice);
    cudaMemcpy(dB, hB, bytes, cudaMemcpyHostToDevice);

    dim3 block(256);
    dim3 grid_row((n + block.x - 1) / block.x);
    matrix_add_rowwise&lt;&lt;&lt;grid_row, block&gt;&gt;&gt;(dC, dA, dB, n);
    cudaDeviceSynchronize();

    dim3 grid_col((n + block.x - 1) / block.x);
    matrix_add_colwise&lt;&lt;&lt;grid_col, block&gt;&gt;&gt;(dC, dA, dB, n);
    cudaDeviceSynchronize();

    cudaMemcpy(hC, dC, bytes, cudaMemcpyDeviceToHost);

#ifdef DEBUG
    for (int i = 0; i &lt; n; i++) {
        for (int j = 0; j &lt; n; j++) {
            printf(&quot;%0.1f &quot;, hC[i * n + j]);
        }
        printf(&quot;\n&quot;);
    }
#endif

    cudaFree(dA);
    cudaFree(dB);
    cudaFree(dC);
    free(hA);
    free(hB);
    free(hC);
    return 0;
}
