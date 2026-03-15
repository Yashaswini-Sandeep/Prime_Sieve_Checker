# r-prime-checker-sieve

R scripts that check if an integer is prime and find all prime numbers up to N using the Sieve of Eratosthenes.

## Features

- **Task 1 – Prime Checker:** Enter any integer `n` and the program tells you whether it is prime or not, including which number it is divisible by if it isn't.
- **Task 2 – Sieve of Eratosthenes:** Enter an upper bound `N` and the program returns all prime numbers between 2 and N using the classic sieve algorithm.

## How to Run

1. Open `prime_checker.R` in **RStudio**
2. Click the **Source** button (top-right of the editor)
3. Follow the prompts in the console

Or run from the R console:
```r
source("Prime_Sieve.R")
```

---

## Example Output

```
=== Task 1: Prime Checker ===
Enter an integer n to check if it is prime: 17
17 IS a prime number.

=== Task 2: Sieve of Eratosthenes ===
Enter an upper bound N to find all primes up to N: 50

All prime numbers between 2 and 50:
2 3 5 7 11 13 17 19 23 29 31 37 41 43 47

Total primes found: 15
```

---

## How It Works

### Task 1 – Prime Checker
- Rejects non-integers and numbers less than 2
- Immediately flags even numbers
- Checks odd divisors up to √n for efficiency

### Task 2 – Sieve of Eratosthenes
- Creates a logical vector of size N, all set to `TRUE`
- Marks `1` as non-prime
- For each prime `i`, crosses out all multiples starting from `i²`
- Returns all indices still marked `TRUE`

---

## Requirements

- R (version 4.0 or higher recommended)
- RStudio (recommended for interactive input)

---

## Author
Yashaswini Sandeep  
