CXX = g++
CXXFLAGS = -O2 -Wall
TARGET = build/cpp_program
SOURCE = src/main.cpp

all: $(TARGET)

$(TARGET): $(SOURCE)
	mkdir -p build
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(SOURCE)

clean:
	rm -rf build/*

run:
	./$(TARGET)
