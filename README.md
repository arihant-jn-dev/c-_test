# C++ File Structure and Execution Guide

## Folder Structure
- `cpp_testing/`
  - `main.cpp`         : Main program file
  - `math_utils.cpp`   : Implementation file
  - `math_utils.hpp`   : Header file

## Why Separate Files?
- **Header files (`.hpp`)**: Declare functions/classes for reuse and organization.
- **Source files (`.cpp`)**: Implement the logic.
- This separation makes code modular, readable, and maintainable.

## Example
See the provided files for a simple `add` function split across header and source files.

## How to Compile and Run
1. Open a terminal in the `cpp_testing` folder.
2. Compile:
   ```sh
   g++ main.cpp math_utils.cpp -o main
   ```
   This command (g++ main.cpp math_utils.cpp -o main) compiles `main.cpp` and `math_utils.cpp`, then links them together to create an executable named `main`.
3. Run:
   ```sh
   ./main
   ```
   This command (./main) runs the compiled executable. You should see the output: `Sum: 7`

## Significance of `g++`
`g++` is the GNU C++ compiler. It is used to:
- Compile C++ source files (`.cpp`) into machine code.
- Link multiple source files together to create an executable program.
- Example: `g++ main.cpp math_utils.cpp -o main` compiles both files and produces an executable named `main`.

Without `g++`, you cannot convert your C++ code into a runnable program.

## Summary
- Write declarations in `.hpp` files.
- Implement logic in `.cpp` files.
- Include headers as needed.
- Compile all `.cpp` files together.
- Run the executable.

This is the standard process for C++ development and testing, especially for LLD (Low-Level Design) and modular code.
