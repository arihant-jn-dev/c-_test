# C++ Learning Examples

This repository contains examples demonstrating C++ compilation, build systems, and project organization.

## 📁 Directory Structure

```
cpp_testing/
├── basic_example/          # Simple C++ compilation example
│   ├── main.cpp           # Basic program
│   ├── math_utils.hpp     # Header file
│   ├── math_utils.cpp     # Implementation file
│   ├── test_exe          # Compiled executable
│   └── README.md         # Basic example documentation
│
├── make_cmake_example/    # Advanced build systems demonstration
│   ├── include/          # Header files directory
│   │   └── calculator.hpp
│   ├── src/              # Source files directory
│   │   ├── main.cpp
│   │   └── calculator.cpp
│   ├── build/            # Build directory (generated)
│   ├── Makefile          # Traditional Make build file
│   ├── CMakeLists.txt    # CMake configuration
│   ├── build_demo.sh     # Script to demonstrate both build systems
│   └── README.md         # Comprehensive build systems guide
│
└── README.md             # This file
```

## 🎯 Learning Path

### 1. Start with Basic Example
- **Location**: `basic_example/`
- **Concepts**: Basic C++ compilation, headers, linking
- **Method**: Manual compilation with g++

### 2. Advance to Build Systems
- **Location**: `make_cmake_example/`
- **Concepts**: Make, CMake, project organization, build automation
- **Method**: Automated build systems

## 🚀 Quick Start

### Basic Example
```bash
cd basic_example/
# Files are already compiled, but you can recompile:
g++ -o test_exe main.cpp math_utils.cpp
./test_exe
```

### Make & CMake Example
```bash
cd make_cmake_example/

# Try the automated demo script
./build_demo.sh

# Or build manually with Make:
make && make run

# Or build manually with CMake:
mkdir build && cd build
cmake .. && cmake --build .
./bin/calculator
```

## 📚 Key Learning Objectives

### From Basic Example:
- Understanding C++ file organization
- Header vs implementation files
- Manual compilation process
- Linking multiple source files

### From Make/CMake Example:
- Why build systems are needed
- Traditional Make vs modern CMake
- Cross-platform development
- Dependency management
- Build automation
- Project scaling considerations

## 🔧 Prerequisites

- **C++ Compiler**: g++ or clang++
- **Make**: Usually pre-installed on Unix systems
- **CMake**: Install via package manager
  - macOS: `brew install cmake`
  - Ubuntu: `sudo apt-get install cmake`
  - Windows: Download from cmake.org

## 💡 Why This Progression?

1. **Manual Compilation First**: Understand what's happening under the hood
2. **Build Systems Second**: Appreciate why automation is crucial
3. **Compare Tools**: Make informed decisions about which tool to use

## 🎓 Next Steps After This Tutorial

1. **Explore Advanced CMake Features**:
   - External libraries (find_package)
   - Custom targets and commands
   - Testing frameworks integration
   - Packaging (CPack)

2. **Learn About Package Managers**:
   - Conan
   - vcpkg
   - Hunter

3. **Continuous Integration**:
   - GitHub Actions
   - Travis CI
   - Jenkins

4. **Advanced Build Concepts**:
   - Cross-compilation
   - Static vs dynamic linking
   - Profile-guided optimization

## 🤝 Contributing

Feel free to suggest improvements or additional examples that would help explain C++ build systems better!

---

Happy learning! 🚀
