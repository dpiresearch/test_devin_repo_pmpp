#include &lt;stdio.h&gt;
#include &lt;stdlib.h&gt;
#include &lt;cuda_runtime.h&gt;

#ifndef BLUR_SIZE
#define BLUR_SIZE 1
#endif

#ifndef TILE
#define TILE 16
#endif

__global__
void blurKernel(const unsigned char* in, unsigned char* out, int width, int height) {
    __shared__ unsigned char tile[TILE + 2*BLUR_SIZE][TILE + 2*BLUR_SIZE];

    int tx = threadIdx.x;
    int ty = threadIdx.y;
    int x = blockIdx.x * TILE + tx;
    int y = blockIdx.y * TILE + ty;

    int gx = min(max(x - BLUR_SIZE, 0), width - 1);
    int gy = min(max(y - BLUR_SIZE, 0), height - 1);

    for (int dy = 0; dy &lt;= 2*BLUR_SIZE; dy++) {
        for (int dx = 0; dx &lt;= 2*BLUR_SIZE; dx++) {
            int lx = tx + dx;
            int ly = ty + dy;
            int ix = min(max((int)(blockIdx.x * TILE + lx - BLUR_SIZE), 0), width - 1);
            int iy = min(max((int)(blockIdx.y * TILE + ly - BLUR_SIZE), 0), height - 1);
            if (lx &lt;= TILE + 2*BLUR_SIZE && ly &lt;= TILE + 2*BLUR_SIZE) {
                tile[ly][lx] = in[iy * width + ix];
            }
        }
    }
    __syncthreads();

    if (x &lt; width && y &lt; height) {
        int pixVal = 0;
        int pixels = 0;
        for (int j = -BLUR_SIZE; j &lt;= BLUR_SIZE; j++) {
            for (int i = -BLUR_SIZE; i &lt;= BLUR_SIZE; i++) {
                int lx = tx + i + BLUR_SIZE;
                int ly = ty + j + BLUR_SIZE;
                pixVal += tile[ly][lx];
                pixels++;
            }
        }
        out[y * width + x] = (unsigned char)(pixVal / pixels);
    }
}

int main(int argc, char** argv) {
    if (argc != 3) {
        printf(&quot;Usage: %s &lt;width&gt; &lt;height&gt;\n&quot;, argv[0]);
        return 1;
    }
    int width = atoi(argv[1]);
    int height = atoi(argv[2]);
    size_t bytes = (size_t)width * height * sizeof(unsigned char);

    unsigned char* hIn = (unsigned char*)malloc(bytes);
    unsigned char* hOut = (unsigned char*)malloc(bytes);
    for (int i = 0; i &lt; width * height; i++) hIn[i] = (unsigned char)(i % 251);

    unsigned char *dIn, *dOut;
    cudaMalloc(&dIn, bytes);
    cudaMalloc(&dOut, bytes);
    cudaMemcpy(dIn, hIn, bytes, cudaMemcpyHostToDevice);

    dim3 block(TILE, TILE);
    dim3 grid((width + TILE - 1) / TILE, (height + TILE - 1) / TILE);
    blurKernel&lt;&lt;&lt;grid, block&gt;&gt;&gt;(dIn, dOut, width, height);
    cudaDeviceSynchronize();

    cudaMemcpy(hOut, dOut, bytes, cudaMemcpyDeviceToHost);

#ifdef DEBUG
    for (int i = 0; i &lt; min(width * height, 32); i++) printf(&quot;%u &quot;, (unsigned)hOut[i]);
    printf(&quot;\n&quot;);
#endif

    cudaFree(dIn); cudaFree(dOut);
    free(hIn); free(hOut);
    return 0;
}
