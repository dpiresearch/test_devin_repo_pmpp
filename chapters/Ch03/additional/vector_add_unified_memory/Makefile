CUDA?=nvcc
TARGET=vec_um
SRC=vector_add_unified_memory.cu

all: $(TARGET)

$(TARGET): $(SRC)
	$(CUDA) -O2 $(SRC) -o $(TARGET)

clean:
	rm -f $(TARGET)
