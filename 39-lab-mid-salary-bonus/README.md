# Midterm: Salary Bonus by Grade

Name: Muhammad Mikran Sandhu
Roll Number: 260

## What it does

An x86 assembly program (MASM with the Irvine32 library) that reads a salary and a grade, then calculates a bonus and the net salary. Grades above 17 get a 20% bonus. Grades from 1 to 17 get a 10% bonus. The code is in `main.asm`.

## Concepts used

- Data section with strings (`db`) and variables (`dd`)
- `writestring`, `readint`, `writeint` and `crlf` from the Irvine32 library
- `cmp` with `jle`, `jg` and `jmp`
- Input validation with retry loops
- `mul` and `div` to calculate a percentage
- Clearing `edx` before `div`

## Requirements

- MASM with the Irvine32 library
- 32-bit x86 (`.386`)

## Rules

| Input  | Valid values   |
| ------ | -------------- |
| Salary | greater than 0 |
| Grade  | 1 to 22        |

| Grade    | Bonus         |
| -------- | ------------- |
| 18 to 22 | 20% of salary |
| 1 to 17  | 10% of salary |

Net salary = salary + bonus.

## Sample run

```text
Enter your salary:5000
Enter your grade:20
Bonus amount:+1000
Net salary:+6000
```

```text
Enter your salary:5000
Enter your grade:17
Bonus amount:+500
Net salary:+5500
```

```text
Enter your salary:0
ERROR! Invalid salary
Enter your salary:4000
Enter your grade:25
ERROR! Invalid grade
Enter your grade:10
Bonus amount:+400
Net salary:+4400
```

## Notes

- The bonus is calculated as salary x percent / 100, using `mul` and then `div`.
- The division is integer division, so the decimal part is dropped. For example, salary 55 with grade 10 gives 550 / 100 = 5.
- An invalid salary asks for the salary again. An invalid grade asks only for the grade again.
- The salary is stored in `var`. After the bonus is added, `var` holds the net salary.
- The program does not print a new line after the net salary.
- A non-number input is not checked.

## What I learned

I learned how to calculate a percentage in assembly: multiply by the percent, then divide by 100.
mul puts its answer in eax, and div puts its answer in eax and the remainder in edx.
Input is checked with cmp and a jump, and a label with jmp sends the program back to ask again.
Grade 17 and below gets 10 percent, and grade above 17 gets 20 percent, so one cmp splits the two cases.
After the bonus is added to the salary, the same variable holds the net salary.
