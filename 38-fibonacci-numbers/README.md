# Fibonacci Numbers

Name: Muhammad Mikran Sandhu
Roll Number: 260

## What it does

An x86 assembly program (MASM with the Irvine32 library) that prints the first 13 Fibonacci numbers, one per line, starting from 0 and 1. The code is in `main.asm`.

## Concepts used

- Registers as variables (`eax`, `ebx`, `ecx`)
- `loop` with the counter in `ecx`
- `add` and `mov` to update values in sequence
- A variable (`sum`) to hold the next number temporarily
- `writeint` and `crlf` from the Irvine32 library

## Requirements

- MASM with the Irvine32 library
- 32-bit x86 (`.386`)

## How it works

- `eax` holds the current number and `ebx` holds the previous number. They start as 0 and 1.
- Each round prints `eax`, then calculates `sum = eax + ebx`.
- Then `ebx = eax` and `eax = sum`, so both numbers move one step forward.
- `ecx = 13`, so the loop runs 13 times.

## Sample run

```text
+0
+1
+1
+2
+3
+5
+8
+13
+21
+34
+55
+89
+144
```

## Notes

- The program has no input. It always prints the first 13 numbers.
- To print more or fewer numbers, change the value moved into `ecx`.
- `writeint` prints the sign, so numbers show as `+13`.
- The last round also calculates one more number (233), but it is not printed.
- A 32-bit signed register can hold Fibonacci numbers only up to about Fib(46), so a much larger count gives wrong results.

## What I learned

Each Fibonacci number is the sum of the two numbers before it.
I keep the current number in eax and the previous number in ebx.
A temporary variable holds the sum so I do not lose a value while updating the registers.
The loop instruction subtracts 1 from ecx and jumps back until ecx is 0.
I can change how many numbers are printed by changing the value of ecx.
