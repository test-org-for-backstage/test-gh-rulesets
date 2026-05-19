# Dorothy Woodard

Est qui similique e

## Documentation

**Complete documentation is available in [`docs/`](docs/):**

- 📚 **[Getting Started](docs/getting-started/setup.md)** - Set up your development environment
- 🎯 **[How-To Guides](docs/how-to/)** - Build, flash, debug, and customize the project
- 📖 **[Reference](docs/reference/)** - Project structure and tools documentation
- 💡 **[Explanation](docs/explanation/)** - CI/CD workflows and design decisions

**Quick links:**
- [Build the Project](docs/how-to/build-project.md)
- [Flash and Debug](docs/how-to/flash-debug.md)
- [Add Source Files](docs/how-to/add-source-files.md)
- [Customize Memory](docs/how-to/customize-memory.md)
- [Generate API Documentation](docs/how-to/generate-api-docs.md)

## Quick Start

> **📖 For complete setup instructions, see [docs/getting-started/setup.md](docs/getting-started/setup.md)**

### Set up ARM Toolchain and Build Tools

Complete the following steps to set up your bare metal STM32H7 development environment:

1. Install CMake (minimum version 3.22):
   ```bash
   sudo apt update
   sudo apt install -y cmake
   ```

2. Install ARM GCC toolchain:
   ```bash
   sudo apt install -y gcc-arm-none-eabi
   ```

3. Install build tools:
   ```bash
   sudo apt install -y build-essential ninja-build
   ```

4. Install Python and coverage tools:
   ```bash
   sudo apt install -y python3 python3-pip
   pip3 install gcovr
   ```

5. Install OpenOCD for debugging (if not already installed):
   ```bash
   sudo apt install -y openocd
   ```
   > **Note:** For newer STM32H7 boards, you may need OpenOCD v0.12.0 or later. Check with `openocd --version`.

6. Install Doxygen for API documentation:
   ```bash
   sudo apt install -y doxygen
   ```

7. Verify toolchain installation:
   ```bash
   arm-none-eabi-gcc --version
   cmake --version
   ```

### Verify the setup by running a sample build

Navigate to your newly created repository and open VSCode by running `code .`.
Then build the project:

1. **Using VSCode Tasks**: Press `CTRL`+`SHIFT`+`P`, select `Tasks: Run Task` followed by `Build Project`.

2. **Using Command Line**:
   ```bash
   mkdir build && cd build
   cmake ..
   cmake --build .
   ```

### Prerequisite (one-time set-up)

Once you have verified that your build is executing correctly, you can move on to flashing your STM32H7 board.

This setup uses an STM32H7 development board as an example.

1. Install the following VSCode extensions:
   ```
   C/C++
   CMake Tools
   Cortex-Debug
   ```

2. Set up USB Forwarding (if using WSL) to allow access to the ST-LINK debugger. Follow [these instructions](https://github.com/etn-corp/cip-pgpu-sdk-builder/blob/main/containers/zephyr/README-install.md) - From **Step 3** onwards.
   
   If you are using WSL as a **non-root** user, create a udev rule:
   ```bash
   echo 'SUBSYSTEM=="usb", ATTR{idVendor}=="0483", MODE="0666", GROUP="plugdev"' | sudo tee /etc/udev/rules.d/50-stlink.rules
   sudo udevadm control --reload-rules && sudo udevadm trigger
   ```

### Board set-up (run every time)

1. Connect your STM32H7 development board to your PC via USB.

2. If using WSL, bind the USB port following the USB sharing instructions.

3. Verify the board is detected:
   ```bash
   lsusb | grep STMicroelectronics
   ```

### Building and Flashing

**Option 1: Using VSCode**
1. Open the **Run & Debug** tab in VSCode
2. Select `Build & Flash: STM32H7` from the dropdown
3. Press **Play** to build and flash

**Option 2: Using Command Line**
1. Build the project:
   ```bash
   mkdir -p build && cd build
   cmake ..
   cmake --build .
   ```

2. Flash to the board:
   ```bash
   openocd -f interface/stlink.cfg -f target/stm32h7x.cfg -c "program dorothy_woodard.elf verify reset exit"
   ```

The firmware should flash successfully to your STM32H7 board. You can verify this by observing any onboard LEDs or connecting to the debug console.

### Debugging

**Using VSCode:**
1. Set breakpoints in your code
2. Press `F5` or use the Debug configuration
3. The debugger will connect via ST-LINK and halt at your breakpoints

**Using GDB (command line):**
```bash
# Terminal 1: Start OpenOCD
openocd -f interface/stlink.cfg -f target/stm32h7x.cfg

# Terminal 2: Connect GDB
arm-none-eabi-gdb build/dorothy_woodard.elf
(gdb) target remote localhost:3333
(gdb) load
(gdb) continue
```


## Black Duck SCA Integration
This project is integrated with **Black Duck Software Composition Analysis (SCA)** to detect open‑source license and vulnerability risks as part of the CI/CD pipeline.
A Black Duck project must be created using the BlackDuck self-service portal before the CI scan can run successfully.
### Step 1: Request Black Duck Project Creation (One‑Time)

Before enabling Black Duck scanning, request a new project using the internal Black Duck Self‑Service portal.

1. Open the [BlackDuck self-service portal](https://apps.powerapps.com/play/e/00962472-9384-4fe6-8457-770f53c9cfad/a/6ebd3b7d-d212-45ee-a7fa-f9a747ab0edc)

2. Select:
   ```
   Cloud OR On-Prem → Request New Project Creation
   ```

3. Fill in the request form with the **recommended values**:
   - **Project Name**: GitHub repository name
   - **Application ID/ProPM ID**: Application ID/ProPM ID
   - **Project Owner**: GitHub repository URL

4. Submit the request and wait for approval.

✔ Once approved, the Black Duck project will be created and ready for CI integration.
### Step 2: Configure GitHub Repository Settings

After the Black Duck project exists, configure the following in GitHub:

- `BLACKDUCK_URL`  
  → Company Black Duck server URL

- `BLACKDUCK_TOKEN`  
  → Black Duck API token

No additional repository configuration is required once the Black Duck project is created and secrets are set


## Project Structure

```
src/
├── CMakeLists.txt              # Main build configuration
├── CMakePresets.json           # Build presets
├── startup_stm32h7xx.s         # Startup code
├── STM32H7XX_FLASH.ld             # Linker script
├── cmake/                      # Build system files
│   ├── gcc-arm-none-eabi.cmake # ARM GCC toolchain
│   └── stm32cubemx/           # STM32CubeMX integration
└── Core/                      # Application code
    ├── Inc/                   # Header files
    └── Src/                   # Source files
```

## Unit Tests

See [the framework repo](https://github.com/etn-ccis/gtest-framework/blob/main/README.md) for information on running unit tests.

**Quick test run:**
```bash
cd test
mkdir build && cd build
cmake ..
cmake --build .
ctest --output-on-failure
```

## CI/CD Workflows

This project includes automated workflows for code quality and testing:

- **Clang-Format Check** - Validates code formatting against Eaton standards
- **Code Complexity Analysis** - Reports on code complexity metrics using Lizard
- **Test Execution** - Runs unit tests with coverage reporting

For detailed information about each workflow, see [docs/explanation/CICD_WORKFLOWS.md](docs/explanation/CICD_WORKFLOWS.md).

## Who we are

Project Tech Lead: Kendall Brennan
- GitHub: @kendall-brennan
- Email: kendall.brennan@eaton.com
