# Assembly Trace Notes

Name: Muhammad Mikran Sandhu
Roll Number: 260

## What it does

`Trace Output - 9.txt` has 11 short assembly fragments with comments that show the value of each register or variable on every loop round. They are for practising dry runs (tracing code by hand). They are fragments, so they have no header and are not full programs.

## Concepts used

- `loop` with the counter in `ecx`
- `inc`, `dec` and `mul`
- Strings and string length
- Arrays of `DWORD` and moving through them with `ebx`
- Nested loops, saving the outer `ecx` in a variable
- `writeint`, `WriteChar` and `crlf`

## Fragments and their output

| #   | What it does                                                                               | Output                           |
| --- | ------------------------------------------------------------------------------------------ | -------------------------------- |
| 1   | Gets the length of "ABC" (3), then runs `inc`, `inc`, `dec` five times (net +1 each round) | `+8`                             |
| 2   | Starts with 6 and multiplies by 5, three times                                             | `+750`                           |
| 3   | Starts with 5 and multiplies by 4, three times                                             | `+320`                           |
| 4   | Prints an array of five 4s, one per line                                                   | `+4` five times                  |
| 5   | Starts at the last element of `3,6,9,12,15` and prints backwards                           | `+15 +12 +9 +6 +3`, one per line |
| 6   | Star rows, 6 rows, first row has 3 stars, grows by 1                                       | 3 to 8 stars                     |
| 7   | Star rows, 7 rows, first row has 7 stars, shrinks by 1                                     | 7 to 1 stars                     |
| 8   | Star rows, 6 rows, first row has 5 stars, grows by 1                                       | 5 to 10 stars                    |
| 9   | Star rows, 5 rows, first row has 5 stars, shrinks by 1                                     | 5 to 1 stars                     |
| 10  | Star rows, 6 rows, first row has 2 stars, grows by 1                                       | 2 to 7 stars                     |
| 11  | Star rows, 4 rows, first row has 4 stars, shrinks by 1                                     | 4 to 1 stars                     |

## How the star patterns work

- The outer loop counts the rows. The inner loop counts the stars in one row.
- Both loops use `ecx`, so the outer count is saved in `var1` before the inner loop starts and restored after it.
- `ebx` holds the number of stars in the current row. `inc ebx` makes the next row longer and `dec ebx` makes it shorter.

## Example trace (fragment 2)

| Loop | eax before | eax after `mul ebx` (ebx = 5) |
| ---- | ---------- | ----------------------------- |
| 1    | 6          | 30                            |
| 2    | 30         | 150                           |
| 3    | 150        | 750                           |

## Notes

- `writeint` prints the sign, so numbers show as `+750`.
- `mul ebx` also changes `edx`, but these fragments do not use `edx` afterwards.
- To run a fragment, add the header from `b32.asm` (`INCLUDE Irvine32.inc`) above it.

## What I learned

Tracing by hand means writing the value of each register after every line.
loop subtracts 1 from ecx and jumps back until ecx is 0.
For nested loops I must save the outer counter, because both loops use ecx.
The number of stars in a row is held in ebx, and changing it with inc or dec changes the shape.
mul multiplies eax by the register and keeps the answer in eax.
