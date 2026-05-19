# How to Flash and Debug Firmware

This guide shows you how to flash firmware to your STM32H7 board and debug it using OpenOCD and GDB.

## Prerequisites

Complete the [Setup Guide](../getting-started/setup.md) and [Build Project](build-project.md) before proceeding.

**Verify board connection:**

```bash
lsusb | grep STMicroelectronics  # Should show ST-LINK device
```

## Flashing Firmware

### Using OpenOCD

```bash
cd src/build
openocd -f interface/stlink.cfg -f target/stm32h7x.cfg \
        -c "program dorothy_woodard.elf verify reset exit"
```

Success: Look for "Programming Finished" and "Verified OK"

### Using VS Code

Press `F5` or `Ctrl+Shift+D` → Select `Build & Flash: STM32H7`

### Using GDB

**Terminal 1:** `openocd -f interface/stlink.cfg -f target/stm32h7x.cfg`

**Terminal 2:**

```
arm-none-eabi-gdb dorothy_woodard.elf
(gdb) target extended-remote :3333
(gdb) load
```

## Debugging Firmware

### VS Code Debugging (Recommended)

1. **Set breakpoints:** Click in gutter of source file
2. **Start debugging:** Press `F5`
3. **Debug controls:**
   - `F5` - Continue
   - `F10` - Step Over
   - `F11` - Step Into
   - `Shift+F11` - Step Out

### GDB Command Reference

**Start OpenOCD:** `openocd -f interface/stlink.cfg -f target/stm32h7x.cfg`

**Connect GDB:**

```
arm-none-eabi-gdb dorothy_woodard.elf
(gdb) target extended-remote :3333
(gdb) load
```

**Essential commands:**

```
break main.c:42          # Set breakpoint
continue                 # Run
step / next / finish     # Step execution
print variable_name      # Inspect variable
x/16xw 0x20000000       # View memory
backtrace               # Call stack
info locals/registers   # Variable/register info
```

## Advanced Debugging

**Conditional breakpoints:**

```
(gdb) break main.c:42 if counter > 100
```

**Watchpoints (break on variable change):**

```
(gdb) watch my_variable
```

**View peripheral registers:**

```
(gdb) x/8xw 0x40020000  # GPIOA registers
(gdb) x/8xw 0x40023800  # RCC registers
```
