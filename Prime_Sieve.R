# =============================================================
#   Prime Number Checker & Sieve of Eratosthenes
#   - Task 1: Check whether a given integer n is prime
#   - Task 2: Find all primes up to N using Sieve of Eratosthenes
# =============================================================


# ── Task 1: Prime Checker ─────────────────────────────────────

is_prime <- function(n) {
  if (!is.numeric(n) || n != floor(n)) {
    return("Input is not an integer.")
  }
  n <- as.integer(n)
  if (n < 2)  return(paste(n, "is NOT a prime number (primes must be greater than 1)."))
  if (n == 2) return(paste(n, "IS a prime number."))
  if (n %% 2 == 0) return(paste(n, "is NOT a prime number (it is divisible by 2)."))
  
  for (i in seq(3, floor(sqrt(n)), by = 2)) {
    if (n %% i == 0) {
      return(paste(n, "is NOT a prime number (it is divisible by", paste0(i, ").")))
    }
  }
  return(paste(n, "IS a prime number."))
}


# ── Task 2: Sieve of Eratosthenes ────────────────────────────

sieve_of_eratosthenes <- function(N) {
  if (N < 2) {
    cat("There are no prime numbers below 2.\n")
    return(invisible(NULL))
  }
  
  is_prime_sieve <- rep(TRUE, N)
  is_prime_sieve[1] <- FALSE
  
  for (i in 2:floor(sqrt(N))) {
    if (is_prime_sieve[i]) {
      multiples <- seq(i * i, N, by = i)
      is_prime_sieve[multiples] <- FALSE
    }
  }
  
  primes <- which(is_prime_sieve)
  cat("\nAll prime numbers between 2 and", N, ":\n")
  cat(primes, "\n")
  cat("\nTotal primes found:", length(primes), "\n")
  return(invisible(primes))
}


# ── Main: Run both tasks using readline() ─────────────────────

cat("=== Task 1: Prime Checker ===\n")
input1 <- readline(prompt = "Enter an integer n to check if it is prime: ")
n <- suppressWarnings(as.integer(input1))
if (is.na(n)) {
  cat("Invalid input.\n")
} else {
  cat(is_prime(n), "\n")
}

cat("\n=== Task 2: Sieve of Eratosthenes ===\n")
input2 <- readline(prompt = "Enter an upper bound N to find all primes up to N: ")
N <- suppressWarnings(as.integer(input2))
if (is.na(N)) {
  cat("Invalid input.\n")
} else {
  sieve_of_eratosthenes(N)
}
