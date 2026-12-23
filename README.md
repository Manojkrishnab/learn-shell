# learn-shell

A progressive series of Bash shell scripting exercises, covering core concepts from basic output to error handling and colored logging.

## Scripts

| File | Topic | Description |
|------|-------|-------------|
| `01-hello-world.sh` | Hello World | Prints "Hello World!" — the simplest possible script. |
| `02-conversation.sh` | Echo statements | Simulates a dialogue using hardcoded `echo` statements. |
| `03-variables.sh` | Variables | Rewrites the dialogue using named variables for the two speakers. |
| `04-variables.sh` | Positional parameters | Accepts speaker names as command-line arguments (`$1`, `$2`). |
| `05-variables.sh` | Command substitution & timing | Captures start/end timestamps with `$(date +%s)` and reports elapsed time. |
| `06-variables.sh` | User input | Reads a username and password interactively (`read` / `read -s`). |
| `07-special-vars.sh` | Special variables | Demonstrates `$@`, `$#`, `$0`, `$1`, `$$`, `$!`, `$?`, `$SECONDS`, `$LINENO`, `$USER`, `$HOME`, `$PWD`. |
| `08-env-variables.sh` | Environment variables | Reads and prints `$COURSE`, `$DURATION`, and `$TRAINER` from the environment. |
| `09-data-types.sh` | Data types | Covers arithmetic expansion, `declare -i`, arrays, and string concatenation. |
| `10-conditions.sh` | if / elif / else | Grades user-entered marks (Fail / Pass / Good / Very Good / Excellent) using numeric comparisons. |
| `11-conditions.sh` | Exit codes & sudo check | Verifies root access with `id -u`, installs packages, and checks `$?` after each command. |
| `12-functions.sh` | Functions | Introduces a reusable `validate` function that checks exit codes and exits on failure. |
| `13-logs.sh` | Logging | Extends the functions example by redirecting output to a log file with `tee`. |
| `14-loops.sh` | for loop (range) | Iterates over a numeric range `{1..15}` and prints each number. |
| `15-loops.sh` | for loop (packages) | Loops over `$@` to install a list of packages, logging each step. |
| `16-loops.sh` | for loop (skip if installed) | Improves `15-loops.sh` by checking `dnf list installed` before attempting installation. |
| `17-colors.sh` | Colored output | Adds ANSI color codes (RED, GREEN, YELLOW) to `validate` output and status messages. |
| `18-set.sh` | set -e & trap | Uses `set -e` to exit on error and `trap ... ERR` to report the failing line and command. |
| `19-set.sh` | set -e, trap & colored package install | Combines `set -e`, `trap ... ERR`, ANSI colors, sudo check, logging, and a loop that skips already-installed packages. |
| `20-script-1.sh` | Script sourcing | Demonstrates variable sharing between scripts using `source` — sets `present_country` and sources `21-script-2.sh`. |
| `21-script-2.sh` | Sourced script | Companion to `20-script-1.sh`; reads `$present_country` exported via `source` and prints its own PID. |

## Concepts Covered

- **Output** — `echo`, hardcoded strings
- **Variables** — user-defined, positional parameters (`$1`, `$2`), environment variables
- **Special variables** — `$@`, `$#`, `$0`, `$$`, `$!`, `$?`, `$SECONDS`, `$LINENO`, `$USER`, `$HOME`, `$PWD`
- **User input** — `read`, `read -s` (silent)
- **Command substitution** — `$(command)`
- **Data types** — integers (`declare -i`), arrays, strings, arithmetic expansion `$(( ))`
- **Conditionals** — `if / elif / else`, numeric and string comparisons
- **Functions** — defining and calling reusable functions, passing arguments
- **Loops** — `for` over ranges and arrays
- **Logging** — redirecting stdout/stderr to log files, `tee -a`
- **Exit codes** — `$?`, `exit 1`, defensive scripting
- **Error handling** — `set -e`, `trap ... ERR`
- **Colored output** — ANSI escape codes
- **Script sourcing** — sharing variables across scripts with `source`

## Running a Script

```bash
# Make executable (first time only)
chmod +x <script-name>.sh

# Run
./<script-name>.sh

# Scripts that accept arguments (e.g. 04, 15, 16, 17)
./04-variables.sh Ramesh Suresh
./16-loops.sh nginx mysql git
```

> Scripts `11`, `12`, `13`, `15`, `16`, and `17` install system packages via `dnf` and **require root/sudo**.
