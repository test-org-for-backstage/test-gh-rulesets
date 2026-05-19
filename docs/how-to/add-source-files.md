# How to Add Source Files

This guide shows you how to add new source files (`.c` and `.h`) to your STM32H7 project and integrate them into the build system.

**Prerequisites:** C programming basics, CMake configured

**Quick Steps:** Create `.c` file in `Core/Src/`, create `.h` in `Core/Inc/`, add to `CMakeLists.txt`, rebuild

## Step 1: Create Source and Header Files

```bash
touch src/Core/Src/sensor_driver.c
touch src/Core/Inc/sensor_driver.h
```

**sensor_driver.h:**

```c
#ifndef SENSOR_DRIVER_H
#define SENSOR_DRIVER_H

void Sensor_Init(void);
int Sensor_Read(void);

#endif /* SENSOR_DRIVER_H */
```

**sensor_driver.c:**

```c
#include "sensor_driver.h"
#include "stm32h7xx_hal.h"

void Sensor_Init(void) {
    // Initialization code
}

int Sensor_Read(void) {
    return 42;  // Example sensor value
}
```

## Step 2: Update CMakeLists.txt

Edit `src/CMakeLists.txt` to add your source file (headers are auto-discovered via include directories):

```cmake
target_sources(${CMAKE_PROJECT_NAME} PRIVATE
    Core/Src/sensor_driver.c
)
```

## Step 3: Rebuild and Use

```bash
cd src/build
cmake --build .
```

Use in `main.c`:

```c
#include "sensor_driver.h"

int main(void) {
    HAL_Init();
    Sensor_Init();
    
    while (1) {
        int value = Sensor_Read();
    }
}
```

## Advanced Scenarios

### Multiple Files

```cmake
target_sources(${CMAKE_PROJECT_NAME} PRIVATE
    Core/Src/sensor_driver.c
    Core/Src/uart_handler.c
    Core/Src/data_processor.c
)
```

### Subdirectories

```bash
mkdir -p src/Core/Src/drivers src/Core/Inc/drivers
```

```cmake
target_sources(${CMAKE_PROJECT_NAME} PRIVATE
    Core/Src/drivers/i2c_driver.c
)

target_include_directories(${CMAKE_PROJECT_NAME} PRIVATE
    Core/Inc/drivers
)
```

### External Libraries

```bash
mkdir -p src/lib/mathlib
```

```cmake
target_sources(${CMAKE_PROJECT_NAME} PRIVATE
    lib/mathlib/vector_math.c
)

target_include_directories(${CMAKE_PROJECT_NAME} PRIVATE
    lib/mathlib
)
```

For larger libraries, create separate library target in `src/lib/mylib/CMakeLists.txt` and link with `target_link_libraries()`

## Best Practices

- Use lowercase with underscores: `sensor_driver.c`
- Match header/source names: `sensor_driver.c` and `sensor_driver.h`
- Always use include guards (`#ifndef` / `#define` / `#endif`)
- Group related files in subdirectories (`drivers/`, `sensors/`, etc.)
- Keep headers minimal - use forward declarations when possible
- Document public APIs with doxygen-style comments
