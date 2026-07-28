# Task 1: Assembly Environment and Digital Representation Toolkit

## Requirements
- Linux, WSL, or a Linux virtual machine
- NASM
- GNU linker
- GDB
- Make

## Build and run
```bash
make
./hello
./representation
```

## Memory inspection
```bash
gdb ./representation
```

Inside GDB:
```gdb
break _start
run
x/4xb &dword_value
x/1tb &signed_value
```
