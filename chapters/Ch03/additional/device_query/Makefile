CUDA?=nvcc
TARGET=device_query
SRC=device_query.cu

all: $(TARGET)

$(TARGET): $(SRC)
	$(CUDA) -O2 $(SRC) -o $(TARGET)

clean:
	rm -f $(TARGET)
