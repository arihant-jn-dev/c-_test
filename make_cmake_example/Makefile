# Makefile for Calculator Project
# This demonstrates traditional make build system

# Compiler settings
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17 -O2
INCLUDES = -Iinclude

# Directories
SRC_DIR = src
INCLUDE_DIR = include
BUILD_DIR = build

# Source files
SOURCES = $(SRC_DIR)/main.cpp $(SRC_DIR)/calculator.cpp
OBJECTS = $(BUILD_DIR)/main.o $(BUILD_DIR)/calculator.o

# Target executable
TARGET = $(BUILD_DIR)/calculator

# Default target
all: $(TARGET)

# Rule to build the main executable
$(TARGET): $(OBJECTS) | $(BUILD_DIR)
	@echo "Linking executable..."
	$(CXX) $(OBJECTS) -o $(TARGET)
	@echo "Build complete! Executable: $(TARGET)"

# Rule to compile main.cpp
$(BUILD_DIR)/main.o: $(SRC_DIR)/main.cpp $(INCLUDE_DIR)/calculator.hpp | $(BUILD_DIR)
	@echo "Compiling main.cpp..."
	$(CXX) $(CXXFLAGS) $(INCLUDES) -c $(SRC_DIR)/main.cpp -o $(BUILD_DIR)/main.o

# Rule to compile calculator.cpp
$(BUILD_DIR)/calculator.o: $(SRC_DIR)/calculator.cpp $(INCLUDE_DIR)/calculator.hpp | $(BUILD_DIR)
	@echo "Compiling calculator.cpp..."
	$(CXX) $(CXXFLAGS) $(INCLUDES) -c $(SRC_DIR)/calculator.cpp -o $(BUILD_DIR)/calculator.o

# Create build directory if it doesn't exist
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# Clean build artifacts
clean:
	@echo "Cleaning build directory..."
	rm -rf $(BUILD_DIR)
	@echo "Clean complete!"

# Run the program
run: $(TARGET)
	@echo "Running the calculator program..."
	./$(TARGET)

# Install target (optional)
install: $(TARGET)
	@echo "Installing calculator to /usr/local/bin..."
	sudo cp $(TARGET) /usr/local/bin/calculator

# Debug build
debug: CXXFLAGS += -g -DDEBUG
debug: $(TARGET)

# Help target
help:
	@echo "Available targets:"
	@echo "  all     - Build the calculator program (default)"
	@echo "  clean   - Remove build artifacts"
	@echo "  run     - Build and run the program"
	@echo "  debug   - Build with debug symbols"
	@echo "  install - Install to system (requires sudo)"
	@echo "  help    - Show this help message"

# Declare phony targets
.PHONY: all clean run install debug help

# Make will rebuild if header files change
$(OBJECTS): $(INCLUDE_DIR)/calculator.hpp
