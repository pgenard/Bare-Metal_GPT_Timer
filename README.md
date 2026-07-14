# Bare-Metal General Purpose Timer (GPT) on Emulated i.MX8MP with QEMU.

## About

**Bare-Metal GPT Timer** demonstrates bare-metal software development on an **ARMv8-A** processor without an operating system. The project configures the **Generic Interrupt Controller (GICv3)**, an **NXP i.MX8 UART** to receive interrupts, and the **i.MX8MP General Purpose Timer (GPT)**.

A simple command-line interface illustrates how UART interrupts, exception handling, timer configuration and low-level hardware access work together in a minimal bare-metal environment.

### Features
- Bare-metal ARMv8-A startup code
- EL2 exception vector table
- GICv3 initialization and interrupt routing
- Interrupt-driven UART receive
- Circular receive buffer
- Polling-based UART transmit
- Simple serial command-line interface
- Memory inspection with debug command
- 16 MHz GPT clock source configuration
- GPT timer polling (elapsed time)

### Hints

Our QEMU emulated platform doc is available here: [i.MX8MP](https://www.qemu.org/docs/master/system/arm/imx8m.html)

i.MX8M Mini support has recently been added on QEMU.

Our DDR beginning seen by QEMU is mapped on *0x40000000* address.

Our UART base register is mapped on *0x30860000* address.

Our UART transmit register (32-bits wide) in mapped on *0x30860040* address.

### Toolchain
The project uses the ARM GNU bare-metal toolchain: [ARM Toolchain](https://developer.arm.com/downloads/-/arm-gnu-toolchain-downloads)

## Compiling

### Compiler
```bash
$ ./aarch64-none-elf-gcc -S -mcpu=cortex-a53 -ffreestanding -nostdlib string.c
$ ./aarch64-none-elf-gcc -S -mcpu=cortex-a53 -ffreestanding -nostdlib gpt.c
$ ./aarch64-none-elf-gcc -S -mcpu=cortex-a53 -ffreestanding -nostdlib uart_imx8.c
$ ./aarch64-none-elf-gcc -S -mcpu=cortex-a53 -ffreestanding -nostdlib main.c
 ```

### Assembler
```bash
$ ./aarch64-none-elf-as -mcpu=cortex-a53 -o startup.o startup.s
$ ./aarch64-none-elf-as -mcpu=cortex-a53 -o vectors.o vectors.s
$ ./aarch64-none-elf-as -mcpu=cortex-a53 -o exceptions.o exceptions.s
$ ./aarch64-none-elf-as -mcpu=cortex-a53 -o string.o string.s
$ ./aarch64-none-elf-as -mcpu=cortex-a53 -o gpt.o gpt.s
$ ./aarch64-none-elf-as -mcpu=cortex-a53 -o uart_imx8.o uart_imx8.s
$ ./aarch64-none-elf-as -mcpu=cortex-a53 -o main.o main.s
```

### Linker
```bash
$ ./aarch64-none-elf-ld -T linker.ld -o hello.elf startup.o vectors.o exceptions.o string.o uart_imx8.o gpt.o main.o
 ```

### Raw Binary
```bash
$ ./aarch64-none-elf-objcopy -O binary hello.elf hello.bin
```

## Executing our Serial Shell
```bash
$ ./qemu/build/qemu-system-aarch64 -M imx8mp-evk -m 512M -kernel hello.bin -no-reboot -display none -serial stdio -monitor telnet:127.0.0.1:1234,server,nowait
Command> uname
[Bare-Metal i.MX8MP by Pierre GENARD (PGEN) #4]
  UART Driver with RX Interrupts
  UART Driver with TX Polling
  UART Circular Buffer
  GICv3 Init
  Basic Shell with Debug Commands
  Timer Driver
Command> help
Commands:
  gpt
  hello
  help
  md <address>
  uname
Command> gpt
Seconds=3 (CNT=03835A0F)
Command> hello
Hello !
Command> gpt
Seconds=11 (CNT=0AE0C477)
Command> md 0x40080000
40080000: 58000300
Command> gpt
Seconds=28 (CNT=1B9A247C)
Command>
```

## Debugging
```bash
$ telnet localhost 1234
```

## Author
**Pierre GENARD**
