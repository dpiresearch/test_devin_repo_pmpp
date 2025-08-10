CUDA?=nvcc
TARGET=mvm_shared
SRC=mat_vec_mul_shared.cu

all: $(TARGET)

$(TARGET): $(SRC)
	$(CUDA) -O2 $(SRC) -o $(TARGET)

clean:
	rm -f $(TARGET)
