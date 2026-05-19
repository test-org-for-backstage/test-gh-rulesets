# Getting Started

Set up your development environment and build your first firmware for the STM32H7 microcontroller.

## Prerequisites

- WSL on Windows ([setup guide](https://github.com/etn-electrical/getting-started)) or Linux (Ubuntu/Debian)
- [se-tup utility](https://github.com/etn-electrical/se-tup) installed
- STM32H7 development board with USB cable

## Step 1: Install Development Tools

Use `se-tup` to install required tools:

```bash
se-tup install cmake     # Build system (v3.31.6)
se-tup install python3   # Python with pip
se-tup install gtest     # Testing framework
```

## Step 2: Install ARM Toolchain

```bash
sudo apt update
sudo apt install -y gcc-arm-none-eabi
```

Verify: `arm-none-eabi-gcc --version` (requires v10.3+)

## Step 3: Install Additional Tools

```bash
sudo apt install -y build-essential openocd
pip3 install gcovr
```

> **Note:** OpenOCD v0.12.0+ required for STM32H7. If your version is older, see [OpenOCD installation](https://openocd.org/pages/getting-openocd.html).

## Step 4: Install VS Code (Optional)

Download from [code.visualstudio.com](https://code.visualstudio.com/)

**Recommended extensions:**
- C/C++ (ms-vscode.cpptools)
- CMake Tools (ms-vscode.cmake-tools)
- Cortex-Debug (marus25.cortex-debug)

## Step 5: Hardware Setup

Connect STM32H7 via USB and verify:

```bash
lsusb | grep STMicroelectronics
```

### WSL: USB Forwarding

1. Install [USBIPD](https://github.com/dorssel/usbipd-win/releases) on Windows
2. In PowerShell (Admin):
   ```powershell
   usbipd list
   usbipd bind --busid <BUS-ID>
   usbipd attach --wsl --busid <BUS-ID>
   ```
3. Configure udev in WSL:
   ```bash
   echo 'SUBSYSTEM=="usb", ATTR{idVendor}=="0483", MODE="0666", GROUP="plugdev"' | sudo tee /etc/udev/rules.d/50-stlink.rules
   sudo udevadm control --reload-rules && sudo udevadm trigger
   sudo usermod -a -G plugdev $USER  # Log out and back in
   ```

## Step 6: Build and Flash

Build:
```bash
cd src && mkdir -p build && cd build
cmake .. && cmake --build .
```

Flash:
```bash
openocd -f interface/stlink.cfg -f target/stm32h7x.cfg \
        -c "program dorothy_woodard.elf verify reset exit"
```

## Next Steps

- [Build Project](../how-to/build-project.md) - Build configurations and options
- [Flash and Debug](../how-to/flash-debug.md) - Debugging with GDB and VS Code
- [Add Source Files](../how-to/add-source-files.md) - Add new code to your project
