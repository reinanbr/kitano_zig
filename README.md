# kitano_zig

A powerful logging library for Zig inspired by Python's Kitano logging framework.

## Features

- **Log Levels**: DEBUG, INFO, WARNING, ERROR, CRITICAL
- **Colored Output**: Terminal color support for better readability
- **Flexible Handlers**: Console, file, and rotating file handlers
- **Filtering**: Filter by level, logger name, or message patterns
- **Simple API**: Easy-to-use interface inspired by Python's logging module

## Installation

### Using Zig Package Manager (recommended)

Add this library to your `build.zig.zon` file:

```zig
.{
    .name = "your-project",
    .version = "0.1.0",
    .dependencies = .{
        .kitano_zig = .{
            .url = "https://github.com/reinanbr/kitano_zig/archive/main.tar.gz",
            .hash = "1220000000000000000000000000000000000000000000000000000000000000",
        },
    },
}
```

Then in your `build.zig`:

```zig
const kitano = b.dependency("kitano_zig", .{
    .target = target,
    .optimize = optimize,
});

exe.root_module.addImport("kitano_zig", kitano.module("kitano_zig"));
```

### Manual Installation

1. Clone this repository:
```bash
git clone https://github.com/reinanbr/kitano_zig.git
```

2. Copy the `src/` directory to your project
3. Import the library in your code:
```zig
const kitano = @import("path/to/kitano_zig/src/lib.zig");
```

### Git Submodule

Add as a git submodule:
```bash
git submodule add https://github.com/reinanbr/kitano_zig.git libs/kitano_zig
```

## Quick Start

```zig
const kitano = @import("kitano_zig");

pub fn main() !void {
    // Create a logger
    var logger = kitano.createLogger("MyApp");
    defer logger.deinit();

    // Use different log levels
    logger.debug("Debug message");
    logger.info("General information");
    logger.warning("Important warning");
    logger.err("An error occurred");
    logger.critical("Critical error");
}
```

## Project Structure

- `src/lib.zig` - Main library interface
- `src/logger.zig` - Core logger implementation
- `src/handlers.zig` - Output handlers (console, file, rotating file)
- `src/filters.zig` - Message filtering capabilities
- `example.zig` - Usage examples
- `tests/` - Unit tests

## Building

```bash
# Build the library
zig build

# Run example
zig build run

# Run tests
zig build test
```

## Log Levels

| Level | Value | Description |
|-------|-------|-------------|
| DEBUG | 10 | Detailed information for debugging |
| INFO | 20 | General information messages |
| WARNING | 30 | Warning messages |
| ERROR | 40 | Error messages that don't stop execution |
| CRITICAL | 50 | Critical errors |

## Requirements

- Zig 0.11.0 or later

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Ensure all tests pass
6. Submit a pull request

## License

This project is open source and available under the MIT License.
