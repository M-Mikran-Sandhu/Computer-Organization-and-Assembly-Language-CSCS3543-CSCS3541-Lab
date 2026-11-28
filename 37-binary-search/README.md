# Binary Search

Name: Muhammad Mikran Sandhu
Roll Number: 260

## What it does

An x86 assembly program (MASM with the Irvine32 library) that searches for a number in a fixed sorted array of the numbers 1 to 9. It reads the number to search for and prints the index where it is found (counting from 0), or `Number not found`.

## Concepts used

- Array of `dd` values and the `offset` of the array
- Index to address: each `dd` element is 4 bytes, so element `mid` is at `arr + mid * 4`
- `add ebx,4` inside a `loop` to move to the element
- `[ebx]` to read the value at an address
- `div` to find the middle (`(low + high) / 2`)
- `cmp` with `je`, `jg`, `jl`
- Binary search

## Requirements

- MASM with the Irvine32 library
- 32-bit x86 (`.386`)
- The array must be sorted

## How it works

1. Start with `low = 0` and `high = 8`.
2. If `low > high`, the number is not in the array.
3. Find `mid = (low + high) / 2`.
4. Move `ebx` to `arr[mid]` by adding 4 to it `mid` times.
5. If `arr[mid]` is equal to the number, print `mid`.
6. If `arr[mid]` is bigger, the number is on the left, so `high = mid - 1`.
7. If `arr[mid]` is smaller, the number is on the right, so `low = mid + 1`.
8. Repeat from step 2.

## Sample run

```text
Enter the number to search: 5
Number found at index: +4
```

```text
Enter the number to search: 9
Number found at index: +8
```

```text
Enter the number to search: 10
Number not found
```

## Notes

- The index counts from 0, so the first number (1) is at index 0.
- Each search halves the remaining range, so a sorted array of n numbers needs about log2(n) steps.
- `writeint` prints the sign, so the index shows as `+4`.
- When `mid` is 0 (for example when searching for 1), `ecx` is 0 when `loop` runs. `loop` subtracts 1 first, so `ecx` becomes 0xFFFFFFFF and the loop runs about 4 billion times. The program still ends with the right address, but it pauses for a while.
- The array is fixed in the code. To search other numbers, change `arr` and `highh` (the last index).
- The variable `srch` starts at 1 but gets replaced by the input.

## What I learned

Binary search works only on a sorted array.
Each step I check the middle element and throw away half of the array.
In assembly I find the middle with low plus high, then div by 2.
Each dd element is 4 bytes, so I move 4 bytes for every index.
I must clear edx before div, because div uses edx and eax together.
loop with ecx equal to 0 runs about 4 billion times, so a zero index needs care.
