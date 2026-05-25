#include <stdio.h>
#include <stdlib.h>
#include <cuda_runtime.h>

#define BLOCK_SIZE 16

__global__ void lud_diagonal(float* m, int matrix_dim, int offset) {
    __shared__ float shadow[BLOCK_SIZE][BLOCK_SIZE];
    int i, j;

    int global_row = offset + threadIdx.y;
    int global_col = offset + threadIdx.x;

    if (global_row < matrix_dim && global_col < matrix_dim) {
        shadow[threadIdx.y][threadIdx.x] = m[global_row * matrix_dim + global_col];
    } else {
        shadow[threadIdx.y][threadIdx.x] = 0.0f;
    }

    __syncthreads();

    for (i = 0; i < BLOCK_SIZE; i++) {
        if ((threadIdx.x > i) && (threadIdx.y == i)) {
            for (j = 0; j < i; j++)
                shadow[threadIdx.x][i] -= shadow[threadIdx.x][j] * shadow[j][i];
            shadow[threadIdx.x][i] = shadow[threadIdx.x][i] / shadow[i][i];
        }
        __syncthreads();

        if ((threadIdx.x >= i) && (threadIdx.y > i)) {
            for (j = 0; j < i; j++)
                shadow[threadIdx.y][threadIdx.x] -= shadow[threadIdx.y][j] * shadow[j][threadIdx.x];
            shadow[threadIdx.y][threadIdx.x] -= shadow[threadIdx.y][i] * shadow[i][threadIdx.x];
        }
        __syncthreads();
    }

    if (global_row < matrix_dim && global_col < matrix_dim) {
        m[global_row * matrix_dim + global_col] = shadow[threadIdx.y][threadIdx.x];
    }
}

__global__ void lud_perimeter(float* m, int matrix_dim, int offset) {
    __shared__ float dia[BLOCK_SIZE][BLOCK_SIZE];
    __shared__ float peri_row[BLOCK_SIZE][BLOCK_SIZE];
    __shared__ float peri_col[BLOCK_SIZE][BLOCK_SIZE];

    int tx = threadIdx.x;
    int i, j;

    // load dia block
    if (offset + tx < matrix_dim && offset + threadIdx.y < matrix_dim)
        dia[threadIdx.y][tx] = m[(offset + threadIdx.y) * matrix_dim + offset + tx];
    else
        dia[threadIdx.y][tx] = 0.0f;

    __syncthreads();

    int idx = tx;

    // top perimeter block
    int peri_row_col = offset + BLOCK_SIZE + idx;
    int peri_row_row = offset + threadIdx.y;
    if (peri_row_row < matrix_dim && peri_row_col < matrix_dim)
        peri_row[threadIdx.y][idx] = m[peri_row_row * matrix_dim + peri_row_col];
    else
        peri_row[threadIdx.y][idx] = 0.0f;

    // left perimeter block
    int peri_col_col = offset + threadIdx.y;
    int peri_col_row = offset + BLOCK_SIZE + idx;
    if (peri_col_row < matrix_dim && peri_col_col < matrix_dim)
        peri_col[idx][threadIdx.y] = m[peri_col_row * matrix_dim + peri_col_col];
    else
        peri_col[idx][threadIdx.y] = 0.0f;

    __syncthreads();

    for (i = 1; i < BLOCK_SIZE; i++) {
        if (threadIdx.y == i && idx < BLOCK_SIZE) {
            for (j = 0; j < i; j++)
                peri_row[i][idx] -= dia[i][j] * peri_row[j][idx];
        }
        __syncthreads();
    }

    for (i = 0; i < BLOCK_SIZE; i++) {
        if (threadIdx.y == i && idx < BLOCK_SIZE) {
            peri_col[idx][i] /= dia[i][i];
        }
        __syncthreads();

        if (threadIdx.y > i && idx < BLOCK_SIZE) {
            peri_col[idx][threadIdx.y] -= peri_col[idx][i] * dia[i][threadIdx.y];
        }
        __syncthreads();
    }

    // write back
    if (peri_row_row < matrix_dim && peri_row_col < matrix_dim)
        m[peri_row_row * matrix_dim + peri_row_col] = peri_row[threadIdx.y][idx];

    if (peri_col_row < matrix_dim && peri_col_col < matrix_dim)
        m[peri_col_row * matrix_dim + peri_col_col] = peri_col[idx][threadIdx.y];
}

__global__ void lud_internal(float* m, int matrix_dim, int offset) {
    __shared__ float peri_row[BLOCK_SIZE][BLOCK_SIZE];
    __shared__ float peri_col[BLOCK_SIZE][BLOCK_SIZE];

    int i, j;
    int global_row = offset + BLOCK_SIZE + blockIdx.y * BLOCK_SIZE + threadIdx.y;
    int global_col = offset + BLOCK_SIZE + blockIdx.x * BLOCK_SIZE + threadIdx.x;

    if (global_row < matrix_dim && (offset + threadIdx.x) < matrix_dim)
        peri_col[threadIdx.y][threadIdx.x] = m[global_row * matrix_dim + offset + threadIdx.x];
    else
        peri_col[threadIdx.y][threadIdx.x] = 0.0f;

    if ((offset + threadIdx.y) < matrix_dim && global_col < matrix_dim)
        peri_row[threadIdx.y][threadIdx.x] = m[(offset + threadIdx.y) * matrix_dim + global_col];
    else
        peri_row[threadIdx.y][threadIdx.x] = 0.0f;

    __syncthreads();

    float tmp = 0.0f;
    for (i = 0; i < BLOCK_SIZE; i++) {
        tmp += peri_col[threadIdx.y][i] * peri_row[i][threadIdx.x];
    }

    if (global_row < matrix_dim && global_col < matrix_dim)
        m[global_row * matrix_dim + global_col] -= tmp;
}

void lud_cuda(float* m, int matrix_dim) {
    float* m_dev = NULL;
    size_t mem_size = sizeof(float) * matrix_dim * matrix_dim;

    cudaMalloc((void**)&m_dev, mem_size);
    cudaMemcpy(m_dev, m, mem_size, cudaMemcpyHostToDevice);

    dim3 dimBlock(BLOCK_SIZE, BLOCK_SIZE);

    for (int i = 0; i < matrix_dim; i += BLOCK_SIZE) {
        lud_diagonal<<<1, dimBlock>>>(m_dev, matrix_dim, i);
        cudaDeviceSynchronize();

        int blocks = (matrix_dim - i - BLOCK_SIZE) / BLOCK_SIZE;
        if (blocks > 0) {
            dim3 dimGrid1(blocks, 1);
            lud_perimeter<<<dimGrid1, dimBlock>>>(m_dev, matrix_dim, i);
            cudaDeviceSynchronize();

            dim3 dimGrid2(blocks, blocks);
            lud_internal<<<dimGrid2, dimBlock>>>(m_dev, matrix_dim, i);
            cudaDeviceSynchronize();
        }
    }

    cudaMemcpy(m, m_dev, mem_size, cudaMemcpyDeviceToHost);
    cudaFree(m_dev);
}

