# How to Build the Project

This guide shows you how to build the firmware for your STM32H7 microcontroller using different methods and configurations.

## Prerequisites

Complete the [Setup Guide](../getting-started/setup.md) before proceeding.

## Quick Build (Command Line)

The fastest way to build the project:

```bash
cd src
mkdir -p build && cd build
cmake ..
cmake --build .
```

**Output:** Executable files in `src/build/dorothy_woodard.elf`, `.bin`, and `.hex`

## Build Methods

### Using CMake Directly

```bash
cd src/build
cmake ..
cmake --build .                # Standard build
cmake --build . -j$(nproc)     # Parallel build (faster)
```

### Using CMake Presets

**Available presets:** `debug`, `release`, `minsizerel`

```bash
cd src
cmake --preset debug
cmake --build --preset debug
```

### Using VS Code

Press `Ctrl+Shift+B` or `Ctrl+Shift+P` → "Tasks: Run Task" → "Build Project"

## Build Configurations

| Type | Optimization | Debug Info | Use Case |
|------|--------------|------------|----------|
| **Debug** | `-O0` | ✅ Yes | Development, debugging |
| **Release** | `-O3` | ❌ No | Production, max performance |
| **MinSizeRel** | `-Os` | ❌ No | Limited flash, size priority |
| **RelWithDebInfo** | `-O2` | ✅ Yes | Testing optimized builds |

**Build with specific type:**

```bash
cmake -DCMAKE_BUILD_TYPE=Release ..
cmake --build .
```

## Clean & Rebuild

**Clean build:**

```bash
cd src/build
cmake --build . --target clean && cmake --build .
```

**Full clean (delete build directory):**

```bash
rm -rf src/build && mkdir src/build && cd src/build && cmake .. && cmake --build .
```

**Verbose output:**

```bash
cmake --build . --verbose
```

## Build Output

**Check binary size:**

```bash
arm-none-eabi-size src/build/dorothy_woodard.elf
```

- **text:** Code (Flash)
- **data:** Initialized variables (Flash → RAM)
- **bss:** Uninitialized variables (RAM)

**Build artifacts:**

- `.elf` - Executable with debug symbols
- `.bin` - Raw binary for flashing
- `.hex` - Intel HEX format
- `.map` - Memory map (detailed usage)
