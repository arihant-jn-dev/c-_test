#!/bin/bash

# Build script to demonstrate both Make and CMake
# This script shows how to build the same project using different build systems

set -e  # Exit on any error

echo "🚀 C++ Build Systems Demonstration"
echo "=================================="

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_header() {
    echo -e "\n${BLUE}$1${NC}"
    echo "$(printf '=%.0s' {1..50})"
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# Function to build with Make
build_with_make() {
    print_header "Building with Make"
    
    if [ -f "Makefile" ]; then
        echo "Found Makefile, proceeding with make build..."
        
        # Clean previous build
        make clean 2>/dev/null || true
        
        # Build the project
        make
        
        print_success "Make build completed!"
        
        # Run the program
        echo -e "\n${YELLOW}Running the program built with Make:${NC}"
        make run
        
    else
        print_error "Makefile not found!"
        return 1
    fi
}

# Function to build with CMake
build_with_cmake() {
    print_header "Building with CMake"
    
    if [ -f "CMakeLists.txt" ]; then
        echo "Found CMakeLists.txt, proceeding with cmake build..."
        
        # Create build directory
        mkdir -p build
        cd build
        
        # Configure the project
        echo "Configuring with CMake..."
        cmake ..
        
        # Build the project
        echo "Building with CMake..."
        cmake --build .
        
        print_success "CMake build completed!"
        
        # Run the program
        echo -e "\n${YELLOW}Running the program built with CMake:${NC}"
        if [ -f "bin/calculator" ]; then
            ./bin/calculator
        else
            print_error "Executable not found in expected location"
        fi
        
        cd ..
        
    else
        print_error "CMakeLists.txt not found!"
        return 1
    fi
}

# Function to compare build times
compare_builds() {
    print_header "Performance Comparison"
    
    # Time Make build
    echo "Timing Make build..."
    make clean >/dev/null 2>&1 || true
    start_time=$(date +%s.%N)
    make >/dev/null 2>&1
    end_time=$(date +%s.%N)
    make_time=$(echo "$end_time - $start_time" | bc -l 2>/dev/null || echo "0")
    
    # Time CMake build
    echo "Timing CMake build..."
    rm -rf build >/dev/null 2>&1 || true
    mkdir -p build && cd build
    start_time=$(date +%s.%N)
    cmake .. >/dev/null 2>&1 && cmake --build . >/dev/null 2>&1
    end_time=$(date +%s.%N)
    cmake_time=$(echo "$end_time - $start_time" | bc -l 2>/dev/null || echo "0")
    cd ..
    
    echo "Build time comparison:"
    printf "Make:  %.3f seconds\n" "$make_time" 2>/dev/null || echo "Make: Time measurement unavailable"
    printf "CMake: %.3f seconds\n" "$cmake_time" 2>/dev/null || echo "CMake: Time measurement unavailable"
}

# Function to show project structure
show_structure() {
    print_header "Project Structure"
    
    if command -v tree >/dev/null 2>&1; then
        tree -I 'build'
    else
        find . -type f -not -path "./build/*" | sort
    fi
}

# Main execution
main() {
    # Check if we're in the right directory
    if [ ! -f "Makefile" ] || [ ! -f "CMakeLists.txt" ]; then
        print_error "Please run this script from the make_cmake_example directory"
        exit 1
    fi
    
    # Show project structure
    show_structure
    
    # Build with Make
    build_with_make
    
    echo -e "\n" && sleep 2
    
    # Build with CMake
    build_with_cmake
    
    echo -e "\n" && sleep 1
    
    # Compare builds (optional, requires bc command)
    if command -v bc >/dev/null 2>&1; then
        compare_builds
    else
        print_warning "Install 'bc' command for build time comparison"
    fi
    
    print_header "Build Systems Comparison Complete"
    echo "Both Make and CMake successfully built the same project!"
    echo "Check the README.md for detailed explanations."
    echo ""
    echo "Generated files:"
    echo "- Make: ./build/calculator"
    echo "- CMake: ./build/bin/calculator"
}

# Handle command line arguments
case "${1:-all}" in
    "make")
        build_with_make
        ;;
    "cmake")
        build_with_cmake
        ;;
    "clean")
        print_header "Cleaning All Build Artifacts"
        make clean 2>/dev/null || true
        rm -rf build 2>/dev/null || true
        print_success "All build artifacts cleaned!"
        ;;
    "help")
        echo "Usage: $0 [make|cmake|clean|all|help]"
        echo "  make   - Build only with Make"
        echo "  cmake  - Build only with CMake"
        echo "  clean  - Clean all build artifacts"
        echo "  all    - Build with both systems (default)"
        echo "  help   - Show this help message"
        ;;
    "all"|*)
        main
        ;;
esac
