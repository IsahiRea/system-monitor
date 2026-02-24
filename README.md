# sysmon — System Monitor / Resource Dashboard

A command-line tool that displays real-time system stats on Linux. Reads directly from `/proc` to show CPU usage, memory consumption, disk I/O, and running processes.

## Features

- CPU usage per core (from `/proc/stat`)
- Memory and swap usage (from `/proc/meminfo`)
- Disk I/O statistics (from `/proc/diskstats`)
- Running process list with resource usage

## Requirements

- Linux (reads from `/proc` filesystem)
- GCC with C11 support
- Make

## Build

```sh
make            # release build (optimized)
make debug      # debug build with symbols
```

The binary is output as `sysmon` in the project root.

## Usage

```sh
./sysmon
```

## Run Tests

```sh
make test
```

## Clean

```sh
make clean
```

## Project Structure

```
├── src/        # Source files (.c)
├── include/    # Header files (.h)
├── tests/      # Test files
├── build/      # Compiled object files
└── Makefile
```
