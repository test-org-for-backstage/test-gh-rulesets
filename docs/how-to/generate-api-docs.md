# How to Generate API Documentation

Generate browsable HTML documentation from source code comments using [Doxygen](https://www.doxygen.nl/).

## Generate Documentation

```bash
cd src
cmake --preset Debug
cmake --build --preset Debug --target doxygen
```

**Output:** `src/build/Debug/docs/html/index.html`

## Writing Documentation Comments

```c
/**
 * @brief Initialize the GPIO peripheral.
 * @param port GPIO port (e.g., GPIOA, GPIOB)
 * @param pin Pin number (0-15)
 * @return HAL_OK on success, HAL_ERROR on failure
 */
HAL_StatusTypeDef GPIO_Init(GPIO_TypeDef *port, uint16_t pin);
```

Use `/**< description */` for inline member documentation.

## Configuration

| File | Purpose |
|------|---------|
| `Doxyfile.in` | Doxygen settings template |
| `doxygen/mainpage.dox` | Main page content |
| `doxygen/header.html` | Custom HTML header (dark mode toggle) |
| `doxygen/eaton-doxygen.css` | Eaton branding overrides |
| `doxygen/doxygen-awesome-css/` | [Doxygen Awesome](https://github.com/jothepro/doxygen-awesome-css) theme (v2.3.4) |
| `src/cmake/Doxygen.cmake` | CMake integration |

The documentation uses the **doxygen-awesome** theme with Eaton blue (`#005eb8`) branding.
To customise colours, edit `doxygen/eaton-doxygen.css`.

Edit `Doxyfile.in` to customize. See [Doxygen Configuration Reference](https://www.doxygen.nl/manual/config.html).

## CI Integration

Documentation is auto-generated on push to `main` and uploaded as the `doxygen-documentation` artifact.

## Further Reading

- [Doxygen Manual](https://www.doxygen.nl/manual/index.html)
- [Comment Syntax](https://www.doxygen.nl/manual/docblocks.html)
- [Special Commands](https://www.doxygen.nl/manual/commands.html)
