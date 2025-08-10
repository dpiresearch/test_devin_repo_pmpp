CUDA?=nvcc
TARGET=mat_add_strided
SRC=matrix_addition_strided.cu

all: $(TARGET)

$(TARGET): $(SRC)
	$(CUDA) -O2 $(SRC) -o $(TARGET)

clean:
	rm -f $(TARGET)
