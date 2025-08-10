#include &lt;stdio.h&gt;
#include &lt;stdlib.h&gt;
#include &lt;cuda_runtime.h&gt;

#ifndef TILE
#define TILE 256
#endif

__global__
void mat_vec_mul_shared(const float* __restrict__ B, const float* __restrict__ C, float* __restrict__ A, int n) {
    __shared__ float sC[TILE];
    int row = blockIdx.x * blockDim.x + threadIdx.x;
    if (row &gt;= n) return;

    float acc = 0.0f;
    for (int t = 0; t &lt; n; t += TILE) {
        int col = t + threadIdx.y;
        if (threadIdx.y &lt; TILE && col &lt; n) {
            sC[threadIdx.y] = C[col];
        }
        __syncthreads();

        int limit = min(TILE, n - t);
        for (int k = 0; k &lt; limit; k++) {
            acc += B[row * n + (t + k)] * sC[k];
        }
        __syncthreads();
    }
    A[row] = acc;
}

int main(int argc, char** argv) {
    if (argc != 2) {
        printf(&quot;Usage: %s &lt;n&gt;\n&quot;, argv[0]);
        return 1;
    }
    int n = atoi(argv[1]);
    size_t bytesM = (size_t)n * n * sizeof(float);
    size_t bytesV = (size_t)n * sizeof(float);

    float *hB = (float*)malloc(bytesM);
    float *hC = (float*)malloc(bytesV);
    float *hA = (float*)malloc(bytesV);

    for (int i = 0; i &lt; n; i++) {
        hC[i] = 1.0f;
        for (int j = 0; j &lt; n; j++) hB[i * n + j] = (float)((i + j) % 7);
    }

    float *dB, *dC, *dA;
    cudaMalloc(&dB, bytesM);
    cudaMalloc(&dC, bytesV);
    cudaMalloc(&dA, bytesV);

    cudaMemcpy(dB, hB, bytesM, cudaMemcpyHostToDevice);
    cudaMemcpy(dC, hC, bytesV, cudaMemcpyHostToDevice);

    dim3 block(128, 32);
    dim3 grid((n + block.x - 1) / block.x);
    mat_vec_mul_shared&lt;&lt;&lt;grid, block&gt;&gt;&gt;(dB, dC, dA, n);
    cudaDeviceSynchronize();

    cudaMemcpy(hA, dA, bytesV, cudaMemcpyDeviceToHost);

#ifdef DEBUG
    for (int i = 0; i &lt; min(n, 16); i++) printf(&quot;%0.1f\n&quot;, hA[i]);
#endif

    cudaFree(dB); cudaFree(dC); cudaFree(dA);
    free(hB); free(hC); free(hA);
    return 0;
}
