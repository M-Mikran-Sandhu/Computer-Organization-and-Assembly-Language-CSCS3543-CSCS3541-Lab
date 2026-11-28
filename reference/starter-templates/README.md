# Starter Templates

Name: Muhammad Mikran Sandhu
Roll Number: 260

## What it does

Two empty assembly program templates to copy when starting a new lab task. They have no task logic.

| File    | Library  | Use for                                              |
| ------- | -------- | ---------------------------------------------------- |
| b32.asm | Irvine32 | 32-bit programs (used in the lab tasks in this repo) |
| b16.asm | Irvine16 | 16-bit programs                                      |

## Concepts used

- `TITLE` and comment header for the program name and last update
- `INCLUDE` to load the Irvine library
- `.data` and `.code` sections
- `main PROC` / `main ENDP` and `END main`
- `exit` to end the program

## Differences between the two

- `b16.asm` includes `Irvine16.inc` and starts with `mov ax,@data` and `mov ds,ax`. These two lines load the address of the data section into the data segment register, which 16-bit programs need before they use `.data`.
- `b32.asm` includes `Irvine32.inc` and needs no setup lines, because the 32-bit flat model handles it.

## How to use

1. Copy the template to a new file.
2. Fill in the `TITLE` and the comment lines.
3. Add variables under `.data` and code between the setup lines and `exit`.

## Notes

- The templates do not have `.model` or `.stack` lines. `irvine32.inc` already sets the model and stack, so adding `.model small` and `.stack 100h` can give an error.
- Nothing runs in these files. They only assemble and exit.

## What I learned

Irvine32 and Irvine16 programs have almost the same shape.
The 16-bit version needs two extra lines to set up the data segment.
The include file sets the memory model, so I do not need to write it myself.
