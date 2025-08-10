CUDA?=nvcc
TARGET=blur_shared
SRC=image_blur_shared.cu

all: $(TARGET)

$(TARGET): $(SRC)
	$(CUDA) -O2 $(SRC) -o $(TARGET)

clean:
	rm -f $(TARGET)
