# Root Makefile: build/clean all additional labs for Ch03

CUDA?=nvcc

.PHONY: all clean ch03 ch03-clean

all: ch03

clean: ch03-clean

ch03:
	$(MAKE) -C chapters/Ch03/additional/vector_add_unified_memory
	$(MAKE) -C chapters/Ch03/additional/matrix_addition_strided
	$(MAKE) -C chapters/Ch03/additional/mat_vec_mul_shared
	$(MAKE) -C chapters/Ch03/additional/image_blur_shared
	$(MAKE) -C chapters/Ch03/additional/device_query

ch03-clean:
	$(MAKE) -C chapters/Ch03/additional/vector_add_unified_memory clean
	$(MAKE) -C chapters/Ch03/additional/matrix_addition_strided clean
	$(MAKE) -C chapters/Ch03/additional/mat_vec_mul_shared clean
	$(MAKE) -C chapters/Ch03/additional/image_blur_shared clean
	$(MAKE) -C chapters/Ch03/additional/device_query clean
