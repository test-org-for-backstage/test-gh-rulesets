# Project Structure

Directory layout and key files reference for the generated embedded project.

## Complete Directory Tree

```
dorothy_woodard/
├── .github/workflows/          # CI/CD automation
├── .vscode/                    # VS Code config (launch.json, tasks.json)
├── docs/                       # Documentation (Diátaxis framework)
│   ├── getting-started/        # Setup guides
│   ├── how-to/                 # Task-oriented guides
│   ├── reference/              # Technical reference (this doc)
│   └── explanation/            # Conceptual documentation
├── src/                        # Firmware source code
│   ├── cmake/                  # CMake toolchain configs
│   ├── Core/                   # Application code
│   │   ├── Inc/                # Headers (.h)
│   │   └── Src/                # Sources (.c)
│   ├── CMakeLists.txt          # Build configuration
│   ├── CMakePresets.json       # Build presets (debug, release)
│   ├── startup_stm32h7xx.s  # Startup assembly
│   └── STM32H7XX_FLASH.ld         # Linker script (memory layout)
├── test/                       # Unit tests (GTest)
│   ├── fakes/                  # Test doubles/mocks
│   └── src/                    # Test source files
├── tools/openocd/              # OpenOCD configurations
├── gcovr.cfg                   # Coverage configuration
├── README.md                   # Project overview
├── CONTRIBUTING.md             # Contribution guidelines
└── MAINTAINERS.md              # Project maintainers
```

## Key Files Reference

| File | Purpose |
|------|---------|
| `README.md` | Project overview and quick start |
| `CONTRIBUTING.md` | Code style, PR process, commit conventions |
| `MAINTAINERS.md` | Project maintainers and responsibilities |
| `gcovr.cfg` | Code coverage reporting configuration |

## Source Directory (src/)

| File/Directory | Purpose and When to Edit |
|----------------|--------------------------|
| `CMakeLists.txt` | Build config: Add source files, include dirs, preprocessor macros, libraries |
| `CMakePresets.json` | Build presets (Debug, Release, MinSizeRel) and toolchain settings |
| `startup_stm32h7xx.s` | Assembly startup code: Stack, vector table, SystemInit(). **Rarely edit.** |
| `STM32H7XX_FLASH.ld` | Linker script: Memory layout, stack/heap size. |
| `cmake/` | Toolchain configs (gcc-arm-none-eabi.cmake, stm32cubemx/) |
| `Core/Inc/` | Application headers: `main.h`, HAL config, interrupt headers |
| `Core/Src/` | Application sources: `main.c`, HAL MSP, interrupts, system config |

## Other Directories

| Directory | Purpose |
|-----------|---------|
| `test/` | Unit tests (GTest framework), test doubles/mocks, runs on host (not target) |
| `tools/openocd/` | OpenOCD configs for debugging/flashing via ST-LINK |
| `.github/workflows/` | CI/CD automation: formatting, complexity, tests. See [CI/CD Workflows](../explanation/CICD_WORKFLOWS.md) |
| `.vscode/` | VS Code config: `launch.json` (debug), `tasks.json` (build commands) |
| `docs/` | Diátaxis framework: getting-started, how-to, reference, explanation |

## Build Output (build/)

Generated during compilation (not version controlled):

| File | Purpose |
|------|---------|
| `dorothy_woodard.elf` | Debuggable executable with symbols |
| `dorothy_woodard.bin` | Flashable binary image |
| `dorothy_woodard.hex` | Intel HEX format |
| `dorothy_woodard.map` | Memory usage report |
| `compile_commands.json` | Compilation database (for clangd) |

## Naming Conventions

- **C files:** lowercase with underscores (`sensor_driver.c`, `uart_handler.h`)
- **Config files:** `CMakePresets.json`, `gcovr.cfg`, `.clang-format`
