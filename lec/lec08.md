---
subtitle: "- Lec 08: Repetition Structures (1)"
---

# Repetition Structures (1)

Today we will cover:

-   Why programs need repetition
-   The `while` statement
-   Loop conditions and state updates
-   Counter and accumulator patterns
-   Sentinel-controlled loops
-   Infinite loops
-   Exit conditions and `break`
-   `continue` and `while`--`else`
-   Common loop bugs

------------------------------------------------------------------------

# Why Repetition?

Suppose we want to print:

``` text
1
2
3
4
5
```

We could write five `print()` calls.

But what about 100 numbers? Or repeating until the user enters `exit`?

A **loop** executes a block of code repeatedly.

The key question is:

> **What determines when the repetition stops?**

------------------------------------------------------------------------

# `for` vs. `while`

A `for` loop is convenient when we iterate over a known sequence or
range.

``` python
for i in range(1, 6):
    print(i)
```

A `while` loop repeats **as long as a condition remains true**.

``` python
i = 1

while i <= 5:
    print(i)
    i += 1
```

Use `while` when the stopping point is naturally expressed as a
condition.

------------------------------------------------------------------------

# The `while` Statement

``` python
while condition:
    statements
```

Execution works like this:

1.  evaluate `condition`;
2.  if `False`, skip the loop;
3.  if `True`, execute the loop body;
4.  return to step 1.

The condition is checked **before every iteration**.

A `while` loop can therefore execute **zero times**.

------------------------------------------------------------------------

# Control Flow of a `while` Loop

```{=tex}
\begin{center}
\begin{tikzpicture}[
  >=Latex,
  node distance=8mm,
  decision/.style={draw,rounded corners,minimum width=30mm,minimum height=10mm,align=center},
  action/.style={draw,rounded corners,minimum width=37mm,minimum height=9mm,align=center}
]
\node[decision] (cond) {condition?};
\node[action,below=of cond] (body) {execute loop body};
\node[action,right=35mm of cond] (next) {continue after loop};

\draw[->,thick] (cond) -- node[right]{True} (body);
\draw[->,thick] (body.west) -- ++(-20mm,0) |- (cond.west);
\draw[->,thick] (cond) -- node[above]{False} (next);
\end{tikzpicture}
\end{center}
```
For the loop to terminate normally, something must eventually make the
condition false.

------------------------------------------------------------------------

# A Basic Counter Loop

``` python
i = 1

while i <= 5:
    print(i)
    i += 1
```

``` text
1
2
3
4
5
```

Three pieces matter:

-   **initialize**: `i = 1`
-   **test**: `i <= 5`
-   **update**: `i += 1`

Together, they define the loop's progress.

------------------------------------------------------------------------

# Trace the Loop

For:

``` python
i = 1

while i <= 5:
    print(i)
    i += 1
```

    Iteration   `i` before test `i <= 5`     Printed   `i` after update
  ----------- ----------------- ---------- --------- ------------------
            1                 1 `True`             1                  2
            2                 2 `True`             2                  3
            3                 3 `True`             3                  4
            4                 4 `True`             4                  5
            5                 5 `True`             5                  6
           --                 6 `False`           --                 --

Tracing variables is one of the best ways to debug loops.

------------------------------------------------------------------------

# Accumulator Pattern: Sum from 1 to 10

The original slides compute the sum from 1 through 10.

``` python
i = 1
total = 0

while i <= 10:
    total += i
    i += 1

print("Sum:", total)
```

``` text
Sum: 55
```

`total` is an **accumulator**: it stores a running result across
iterations.

------------------------------------------------------------------------

# Counter vs. Accumulator

These variables play different roles:

``` python
i = 1
total = 0

while i <= 10:
    total += i
    i += 1
```

-   `i` controls **which iteration** we are on
-   `total` remembers **what we have accumulated so far**

A loop often needs both.

------------------------------------------------------------------------

# Exit Conditions

Every terminating loop needs an **exit condition**.

For this loop:

``` python
i = 1

while i <= 5:
    print(i)
    i += 1
```

the loop exits when:

``` python
i <= 5
```

becomes `False`, i.e., when `i` becomes `6`.

Ask these questions when writing a `while` loop:

1.  What makes the loop continue?
2.  What must eventually change?
3.  Exactly when does the loop stop?

------------------------------------------------------------------------

# Common Bug: Forgetting the Update

``` python
i = 1

while i <= 5:
    print(i)
```

`i` never changes.

Therefore:

``` python
i <= 5
```

remains `True` forever.

The program repeatedly prints `1` and never reaches the statement after
the loop.

This is an **infinite loop**.

------------------------------------------------------------------------

# Infinite Loops

An infinite loop is a loop whose condition never becomes false.

Sometimes it is accidental:

``` python
x = 10

while x > 0:
    print(x)
```

Sometimes it is intentional:

``` python
while True:
    ...
```

Intentional infinite loops are common when the exit condition is easier
to express **inside** the loop.

------------------------------------------------------------------------

# `while True`

`True` never changes:

``` python
while True:
    print("This repeats forever")
```

So the loop needs another way to exit.

Python's `break` statement immediately terminates the **innermost
loop**:

``` python
while True:
    ...
    if exit_condition:
        break
```

This pattern is useful for input loops, menus, and interactive programs.

------------------------------------------------------------------------

# Infinite Loop with an Exit Condition

``` python
count = 0

while True:
    print(f"Count: {count}")
    count += 1

    if count == 5:
        break
```

``` text
Count: 0
Count: 1
Count: 2
Count: 3
Count: 4
```

`while True` says **repeat indefinitely**.

`if count == 5: break` says **stop at this specific condition**.

------------------------------------------------------------------------

# `break`

`break` exits the loop immediately.

``` python
i = 0

while i < 10:
    print(i)

    if i == 5:
        break

    i += 1
```

``` text
0
1
2
3
4
5
```

When `i == 5`, execution jumps directly to the first statement after the
loop.

------------------------------------------------------------------------

# Condition in `while` vs. `break`

These two styles can express similar logic.

**Condition in the loop header:**

``` python
i = 0

while i < 5:
    print(i)
    i += 1
```

**Explicit exit condition:**

``` python
i = 0

while True:
    if i >= 5:
        break

    print(i)
    i += 1
```

Prefer the first when the continuation condition is simple.

Use `while True` when the exit logic naturally occurs inside the loop.

------------------------------------------------------------------------

# Sentinel-Controlled Loops

A **sentinel** is a special input value that signals the end.

Example: keep reading commands until the user enters `exit`.

``` python
command = ""

while command != "exit":
    command = input("Enter command: ")
    print(f"You entered: {command}")
```

Here, `"exit"` is the sentinel.

One subtlety: this version still prints `You entered: exit`.

------------------------------------------------------------------------

# Cleaner Sentinel Loop with `break`

``` python
while True:
    command = input("Enter command: ")

    if command == "exit":
        break

    print(f"You entered: {command}")

print("Goodbye!")
```

``` text
Enter command: hello
You entered: hello
Enter command: exit
Goodbye!
```

The exit condition is checked immediately after reading the input.

------------------------------------------------------------------------

# Input Validation with `while`

Loops are useful when input must satisfy a condition.

``` python
number = int(input("Enter a positive integer: "))

while number <= 0:
    print("That is not positive.")
    number = int(input("Try again: "))

print("Accepted:", number)
```

The loop repeats only while the input is invalid.

This is a common **validation loop** pattern.

------------------------------------------------------------------------

# `continue`

`continue` skips the rest of the current iteration and starts the next
one.

``` python
i = 0

while i < 5:
    i += 1

    if i == 3:
        continue

    print(i)
```

``` text
1
2
4
5
```

Unlike `break`, `continue` does **not** terminate the loop.

------------------------------------------------------------------------

# Be Careful with `continue`

This version has a bug:

``` python
i = 0

while i < 5:
    if i == 3:
        continue

    print(i)
    i += 1
```

Once `i` becomes `3`, `continue` skips `i += 1`.

So `i` remains `3` forever.

With `while`, make sure `continue` cannot accidentally skip the update
needed for progress.

------------------------------------------------------------------------

# `while`--`else`

Python allows an `else` block after a loop:

``` python
i = 1

while i <= 3:
    print(i)
    i += 1
else:
    print("Loop finished!")
```

``` text
1
2
3
Loop finished!
```

The `else` block runs when the loop ends **normally** because its
condition became false.

------------------------------------------------------------------------

# `break` Skips the Loop `else`

``` python
i = 1

while i <= 3:
    print(i)

    if i == 2:
        break

    i += 1
else:
    print("Loop finished!")
```

``` text
1
2
```

Because the loop ended with `break`, the `else` block does not run.

This construct is less common, but it is useful when distinguishing:

-   "searched everything and found nothing"
-   "stopped early because we found it"

------------------------------------------------------------------------

# Choosing the Right Exit Strategy

```{=tex}
\begin{center}
\begin{tikzpicture}[
  >=Latex,
  box/.style={draw,rounded corners,minimum width=44mm,minimum height=13mm,align=center},
  every node/.style={font=\small}
]
\node[box] (known) at (-3,1) {Simple continuation condition};
\node[box] (inside) at (3,1) {Exit discovered inside body};
\node[box] (wcond) at (-3,-1) {\texttt{while condition:}};
\node[box] (wtrue) at (3,-1) {\texttt{while True:}\\\texttt{if ...: break}};
\draw[->,thick] (known) -- (wcond);
\draw[->,thick] (inside) -- (wtrue);
\end{tikzpicture}
\end{center}
```
Both are valid. Choose the structure that makes the stopping rule
easiest to understand.

------------------------------------------------------------------------

# Common `while` Loop Bugs

Watch for:

-   **missing initialization**
-   **wrong condition**: `<` vs. `<=`
-   **missing update**
-   **update in the wrong direction**
-   **off-by-one errors**
-   `continue` skipping the update
-   exit condition that can never become true

When debugging, trace the variables that affect the condition.

------------------------------------------------------------------------

# Code It Yourself: Countdown

Ask the user for a positive integer and count down to zero.

Example:

``` text
Start: 5
5
4
3
2
1
0
Liftoff!
```

Use a `while` loop.

What are the initialization, condition, and update?

------------------------------------------------------------------------

# Code It Yourself: Password Attempts

Keep asking for a password until either:

-   the user enters `"python"`, or
-   three incorrect attempts have been made.

Example:

``` text
Password: hello
Incorrect
Password: test
Incorrect
Password: python
Access granted
```

Think carefully about the **two exit conditions**.

------------------------------------------------------------------------

# Code It Yourself: Running Total

Repeatedly ask the user for a number.

-   add each number to a running total;
-   stop when the user enters `0`;
-   do **not** add the sentinel `0`;
-   print the final total.

Example:

``` text
Number: 10
Number: 5
Number: -2
Number: 0
Total: 13
```

This combines a sentinel, an accumulator, and an exit condition.

------------------------------------------------------------------------

# Today

We learned:

-   `while` repeats while a condition is true
-   a loop usually needs initialization, a condition, and an update
-   counters track iterations; accumulators track running results
-   every terminating loop needs a reachable exit condition
-   `while True` intentionally creates an infinite loop
-   `break` provides an explicit exit
-   `continue` skips to the next iteration
-   loop `else` runs only after normal termination

**Next: more repetition patterns and `for` loops.**
