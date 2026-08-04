# Assembly Clock

A simple 16-bit x86 assembly program that simulates a digital clock in an MS-DOS environment. It accepts a starting time from the user, displays the time, and updates the hours, minutes and seconds while handling time rollover.

## Features

- Accepts a starting hour, minute and second
- Displays an updating digital clock
- Handles seconds, minutes and hours rollover
- Includes input validation
- Uses procedures, loops and DOS interrupts
- Written in 16-bit x86 assembly language

## Requirements

- DOSBox or another compatible DOS environment
- MASM or TASM assembler if compiling from source

## Running the Program

1. Download `CLOCK.EXE` from the GitHub Releases section.
2. Place the file inside your DOSBox-mounted folder.
3. Open DOSBox and navigate to that folder.
4. Run:

       CLOCK.EXE

5. Enter the starting hour, minute and second when prompted.

## Building from Source

The source code is available in `clock.asm`. Compile and link it using a compatible 16-bit assembler such as MASM or TASM.

## Note

- The clock is intended as an assembly-language learning project rather than a precise system clock.
- It requires a DOS-compatible environment and will not run directly on modern 64-bit Windows systems.
