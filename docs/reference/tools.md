# Tools and Dependencies

Reference for tools used in building, testing, and debugging embedded firmware.

## Tool Version Requirements

| Tool | Min Version | Purpose |
|------|-------------|---------|
| **CMake** | 3.22 | Build system generator |
| **ARM GCC** | 10.3 | C/C++ compiler for ARM Cortex-M |
| **Ninja** | Any | Fast build executor |
| **OpenOCD** | 0.12.0 | On-chip debugger/programmer (ST-LINK interface) |
| **Python** | 3.6 | Build scripts and coverage tools |
| **GTest** | 1.10.0 | Unit testing framework |
| **Gcovr** | 5.0 | Code coverage reporting |
| **Doxygen** | 1.9.0 | API documentation generator |

## Tool Details

### Build System

- **CMake:** Generates build files from `CMakeLists.txt` - [Documentation](https://cmake.org/documentation/)
- **Ninja:** Fast parallel build executor - [Website](https://ninja-build.org/)

### Compiler Toolchain

**ARM GCC** components:

- `arm-none-eabi-gcc` - C compiler
- `arm-none-eabi-g++` - C++ compiler  
- `arm-none-eabi-as` - Assembler
- `arm-none-eabi-ld` - Linker
- `arm-none-eabi-gdb` - Debugger

**Documentation:** [ARM GNU Toolchain](https://developer.arm.com/Tools%20and%20Software/GNU%20Toolchain)

### Debug & Flash

- **OpenOCD:** Bridge between PC and STM32 via ST-LINK. Handles flashing and GDB server - [Website](https://openocd.org/)
- **GDB:** Source-level debugger (`arm-none-eabi-gdb`) - [Documentation](https://sourceware.org/gdb/)
- **ST-LINK:** Physical USB debugger/programmer hardware - [ST Website](https://www.st.com/en/development-tools/st-link-v2.html)

!!! note "WSL Users"
    WSL users need USB forwarding setup. See [Setup Guide](../getting-started/setup.md)

### Testing & Quality

- **GTest:** Unit testing framework (runs on host) - [Documentation](https://google.github.io/googletest/) - [Eaton Framework](https://github.com/etn-ccis/gtest-framework)
- **CTest:** Test runner integrated with CMake - [Documentation](https://cmake.org/cmake/help/latest/manual/ctest.1.html)
- **Gcovr:** Code coverage reporting (configured via `gcovr.cfg`) - [Website](https://gcovr.com/)
- **Clang-Format:** Code formatter (Eaton standards, CI enforced) - [Documentation](https://clang.llvm.org/docs/ClangFormat.html)
- **Lizard:** Complexity analyzer (cyclomatic complexity, function length) - [GitHub](https://github.com/terryyin/lizard)

**Complexity thresholds:** Cyclomatic > 15, Function > 100 lines, Parameters > 5

### Documentation Generation

- **Doxygen:** Generates API documentation from source code comments. Produces browsable HTML with function references, sidebar navigation, and source browser - [Documentation](https://www.doxygen.nl/manual/index.html)
- **Doxygen Awesome CSS:** Modern theme for Doxygen output, customised with Eaton branding - [GitHub](https://github.com/jothepro/doxygen-awesome-css)

**Usage:** `cmake --build --preset Debug --target doxygen`

See [How to Generate API Documentation](../how-to/generate-api-docs.md) for complete instructions.

### Development Environment

- **VS Code:** IDE with extensions: C/C++, CMake Tools, Cortex-Debug - [Documentation](https://code.visualstudio.com/docs)
- **USBIPD (WSL only):** USB forwarding for ST-LINK - [Documentation](https://learn.microsoft.com/en-us/windows/wsl/connect-usb)
