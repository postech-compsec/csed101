---
subtitle: "- Lec 21: Recursion"
header-includes:
  - \usepackage{tikz}
  - \usetikzlibrary{positioning,arrows.meta,shapes.geometric,calc}
---

# Recursion

## Learning Objectives

- Explain how a function can call itself to solve a smaller problem.
- Identify a **base case** and a **recursive case**.
- Trace recursive calls, return values, and the call stack.
- Compare recursive and iterative implementations of sum, factorial, and Fibonacci numbers.
- Derive the recursive solution to the **Towers of Hanoi** and count its moves.
- Recognize the benefits and limitations of recursion.

---

# Why Would a Function Call Itself?

Consider computing the sum from 1 through 5:

```python
5 + 4 + 3 + 2 + 1
```

Notice the smaller problem hidden inside it:

```text
sum(5) = 5 + sum(4)
sum(4) = 4 + sum(3)
...
sum(1) = 1
```

**Idea:** Solve a large problem by asking the *same function* to solve a smaller version of it.

But what must happen to stop the calls?

---

## How Recursion Works

---

# What Is Recursion?

A **recursive function** is a function that calls itself.

- Recursion can express repeated operations concisely, much like a loop.
- Many problems naturally break into smaller problems of the **same form**.
- Each recursive call must move toward a **base case**, which terminates the recursion.
- Without a reachable base case, the calls continue until Python raises a recursion error.

A correct recursive function needs **both** a stopping condition and progress toward it.

---

# Anatomy of a Recursive Function

```python
def countdown(n):
    if n == 0:          # Base case
        print("Done")
        return
    print(n)
    countdown(n - 1)    # Recursive case

countdown(3)
```

```text
3
2
1
Done
```
- **Base case:** handles the simplest input without calling itself again.
- **Recursive case:** calls the function on a smaller input.
- `n - 1` guarantees progress for nonnegative `n`.

---

# Example: `message(times)` {.shrink}

The function prints its current `times` value, then prints a message and makes another call if `times > 0`.

```python
def message(times):
    print("times : ", times)
    if times > 0:
        print("This is a recursive function.")
        message(times - 1)

num = 5
message(num)
```
Starting at `times = 5` creates calls for **5, 4, 3, 2, 1, 0**.

The call with `times = 0` prints the number, but does not print the message or call itself again.

---

# Visualizing the `message()` Calls {.shrink}

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,every node/.style={font=\small},c/.style={draw,rounded corners,fill=blue!7,minimum width=2.7cm,minimum height=.78cm}]
\foreach \i/\v in {0/5,1/4,2/3,3/2,4/1,5/0} {
  \node[c] (n\i) at ({1.2*\i},{-0.85*\i}) {\texttt{message(\v)}};
}
\foreach \a/\b in {0/1,1/2,2/3,3/4,4/5}{\draw[->,thick] (n\a.south) -- (n\b.north);}
\node[anchor=west,font=\scriptsize] at (0,1.0) {First call from the main program};
\node[anchor=west,font=\scriptsize] at (7.6,-4.25) {Base case: no further call};
\end{tikzpicture}
\end{center}
```

The second through sixth calls are **recursive calls**. Each call has its own `times` value.

---

# Output of `message(5)`

```text
times :  5
This is a recursive function.
times :  4
This is a recursive function.
times :  3
This is a recursive function.
times :  2
This is a recursive function.
times :  1
This is a recursive function.
times :  0
```
**Question:** Why does `times :  0` appear even though no further message is printed?

---

# Recursive Call vs. Returning from a Call

The recursive call occurs **inside** the function body.

```python
def message(times):
    if times > 0:
        print("This is a recursive function.")
        message(times - 1)  # Control enters a new call.
    # Control returns here after the call finishes.
```
- Calling `message(times - 1)` **suspends** the current call.
- The newly called function executes.
- When it returns, execution resumes **immediately after** the call.
- Here there are no more statements, so each caller returns in turn.

Every active call has its own local variables and execution position.

---

# How the Call Stack Changes

```{=latex}
\begin{center}
\begin{tikzpicture}[every node/.style={font=\small}]
\node[anchor=west] at (-4.1,4.1) {Calls are added (stack grows):};
\foreach \i/\txt in {0/{message(5)},1/{message(4)},2/{message(3)},3/{message(2)},4/{message(1)},5/{message(0)}} {
  \draw[thick,fill=blue!20] (-3.6,{.55*\i}) rectangle (.0,{.55*\i+.5});
  \node at (-1.8,{.55*\i+.25}) {\texttt{\txt}};
}
\draw[->,very thick] (1.0,3.25)--(1.0,.2) node[below,align=center]{Returns unwind\\in reverse order};
\node[anchor=west,font=\scriptsize] at (1.4,2.8) {Top: newest call};
\node[anchor=west,font=\scriptsize] at (1.4,.35) {Bottom: first call};
\end{tikzpicture}
\end{center}
```
Active calls consume stack space; the stack shrinks as calls return.

---

# Recursive Sum: From 1 to `n`

The sum from 1 to `n` can be defined as:

$$
S(1)=1, \qquad S(n)=n+S(n-1)\quad(n>1).
$$

```python
def recursive_sum(n):
    print("n : ", n)
    if n == 1:
        return 1
    else:
        return n + recursive_sum(n - 1)

num = 5
print(recursive_sum(num))
```
Assume `n` is a positive integer.

---

# Recursive Sum: Printed Trace

```text
n :  5
n :  4
n :  3
n :  2
n :  1
15
```
- Each call prints its own value of `n` **before** recursing.
- At `n == 1`, the function returns `1`.
- Earlier calls then compute and return their sums.

**Question:** Why does `15` print only after the final `n :  1` line?

---

# Recursive Sum: Unfold and Return {.shrink}

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,every node/.style={font=\small},box/.style={draw,rounded corners,fill=blue!8,minimum width=3.1cm,minimum height=.68cm}]
\foreach \i/\txt in {0/{S(5) = 5 + S(4)},1/{S(4) = 4 + S(3)},2/{S(3) = 3 + S(2)},3/{S(2) = 2 + S(1)},4/{S(1) = 1}} {
  \node[box] (n\i) at (-2,{2.35-1.01*\i}) {$\txt$};
}
\foreach \i/\txt in {0/{S(5) = 15},1/{S(4) = 10},2/{S(3) = 6},3/{S(2) = 3},4/{S(1) = 1}} {
  \node[box,fill=green!10] (m\i) at (2.4,{2.35-1.01*\i}) {$\txt$};
}
\foreach \i/\j in {0/1,1/2,2/3,3/4}{
  \draw[->] (n\i) -- (n\j);
  \draw[->] (m\j) -- (m\i);
}
\draw[->,thick] (n4.east) -- (m4.west);
\node[above] at (-2,2.9) {Calls (deeper)};
\node[above] at (2.4,2.9) {Return values (unwind)};
\end{tikzpicture}
\end{center}
```
At each return, the caller adds its own `n` to the result of the smaller problem.

---

## Factorial and Fibonacci

---

# Factorial: A Naturally Recursive Definition

For a nonnegative integer `n`, **factorial** is the product of the integers from 1 to `n`.

$$
n! = n\times(n-1)\times\cdots\times2\times1,
\quad 0!=1.
$$

Examples:

- `4! = 4 × 3 × 2 × 1 = 24`
- `5! = 5 × 4 × 3 × 2 × 1 = 120`

The same calculation can be defined recursively:

$$
1!=1, \qquad n!=n\times(n-1)!\quad(n>1).
$$

What is the **smaller factorial problem** inside `5!`?

---

# Recursive Factorial

```python
def factorial(n):
    if n == 1:
        return 1
    else:
        return n * factorial(n - 1)

n = 4
result = factorial(n)
print(f"{n}! = {result}")
```

```text
4! = 24
```
- `n == 1` is the base case for **positive integers**.
- Each recursive call reduces `n` by 1.
- The expression `n * factorial(n - 1)` waits for the smaller result.

---

# Tracing Recursive Factorial

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,box/.style={draw,rounded corners,fill=blue!8,minimum width=3cm,minimum height=.68cm},every node/.style={font=\small}]
\node[box] (a) at (0,3.0) {\texttt{factorial(4)}};
\node[box] (b) at (1,1.95) {\texttt{factorial(3)}};
\node[box] (c) at (2,.9) {\texttt{factorial(2)}};
\node[box,fill=green!14] (d) at (3,-.15) {\texttt{factorial(1)}};
\draw[->,thick] (a.south) -- (b.north);
\draw[->,thick] (b.south) -- (c.north);
\draw[->,thick] (c.south) -- (d.north);
\node[right] at (5.1,3) {$4 \times 6 = 24$};
\node[right] at (5.1,1.95) {$3 \times 2 = 6$};
\node[right] at (5.1,.9) {$2 \times 1 = 2$};
\node[right] at (5.1,-.15) {$1$ (base case)};
\end{tikzpicture}
\end{center}
```
The calls run **down** to the base case; return values flow **back up**.

`factorial(4)` does not call `factorial(0)` with the preceding `n == 1` implementation.

---

# Factorial: Step-by-Step Evaluation

For `factorial(4)`:

```text
factorial(4)
= 4 * factorial(3)
= 4 * 3 * factorial(2)
= 4 * 3 * 2 * factorial(1)
= 4 * 3 * 2 * 1
= 24
```

Return values:

```text
factorial(1) -> 1
factorial(2) -> 2
factorial(3) -> 6
factorial(4) -> 24
```

This pattern is an example of **stack unwinding**.

---

# Factorial and the Base Case `0!`

Mathematically, `0! = 1` as well as `1! = 1`.

To handle both cases in Python, use:

```python
def factorial(n):
    if n <= 1:
        return 1
    return n * factorial(n - 1)

print(factorial(0))  # 1
print(factorial(4))  # 24
```
Assume `n` is **nonnegative**. Negative inputs require separate error checking.

A base case must be consistent with every input the function is intended to support.

---

# Factorial with a `for` Loop

We can solve the same problem **iteratively** without recursive calls.

```python
def factorial(n):
    result = 1
    for i in range(1, n + 1):
        result *= i
    return result

n = 5
result = factorial(n)
print(f"{n}! = {result}")
```

```text
5! = 120
```
For `n = 5`, `result` becomes `1`, `2`, `6`, `24`, and `120` as the loop executes.

---

# Recursive vs. Iterative Factorial

| Aspect | Recursive | Iterative (`for`) |
|:--|:--|:--|
| Main idea | `n * factorial(n-1)` | Multiply values in a loop |
| Stopping condition | Base case | Loop termination |
| Extra call stack | Grows with `n` | Constant number of calls |
| Readability | Mirrors mathematical definition | Explicit repeated operations |

- Both perform a number of multiplications proportional to `n`.
- Recursive calls add function-call overhead and increase stack memory usage.
- Python places a limit on recursion depth; iterative factorial is preferable for very large `n`.
- Recursion can still be easier to express for some tree-structured problems.

---

# Fibonacci Numbers

The **Fibonacci sequence** starts with 0 and 1; every later term is the sum of the two preceding terms.

```text
0, 1, 1, 2, 3, 5, 8, 13, 21, 34, ...
```

$$
F(0)=0,\quad F(1)=1,\quad
F(n)=F(n-1)+F(n-2)\quad(n>1).
$$

Examples:

- `F(2) = F(1) + F(0) = 1`
- `F(4) = F(3) + F(2) = 3`
- `F(6) = F(5) + F(4) = 8`

The recursive formula directly suggests an implementation.

---

# Recursive Fibonacci {.shrink}

```python
def fibonacci(n):
    if n <= 1:
        return n
    else:
        return fibonacci(n - 1) + fibonacci(n - 2)

for i in range(10):
    print(fibonacci(i))
```

```text
0
1
1
2
3
5
8
13
21
34
```
The function uses **two recursive calls** for each `n > 1`.

---

# Fibonacci: Repeated Recursive Work

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,level distance=1.1cm,
 every node/.style={draw,rounded corners,fill=blue!8,font=\small,inner sep=5pt},
 level 1/.style={sibling distance=6.2cm},level 2/.style={sibling distance=2.8cm},
 level 3/.style={sibling distance=1.25cm}]
\node {$F(4)$}
 child {node {$F(3)$}
   child {node {$F(2)$} child {node[fill=green!12] {$F(1)$}} child {node[fill=green!12] {$F(0)$}}}
   child {node[fill=green!12] {$F(1)$}}}
 child {node {$F(2)$}
   child {node[fill=green!12] {$F(1)$}}
   child {node[fill=green!12] {$F(0)$}}};
\end{tikzpicture}
\end{center}
```
Notice that `F(2)` is computed **twice**.

The simple recursive implementation repeatedly solves the same subproblems, which makes it inefficient for large `n`.

---

# Iterative Fibonacci {.shrink}

```python
def fibonacci(n):
    if n <= 1:
        return n
    else:
        a, b = 0, 1
        for i in range(n - 1):
            a, b = b, a + b
        return b

for i in range(10):
    print(fibonacci(i))
```

```text
0
1
1
2
3
5
8
13
21
34
```
`a` and `b` keep the two most recent Fibonacci numbers; no recursive calls are needed.

---

# Tracing Iterative Fibonacci

For `fibonacci(5)`, start with `a = 0`, `b = 1`:

| Loop iteration | `a` | `b` |
|:--:|:--:|:--:|
| Initial | 0 | 1 |
| 1 | 1 | 1 |
| 2 | 1 | 2 |
| 3 | 2 | 3 |
| 4 | 3 | 5 |

The function returns `b = 5`.

- Simple recursive Fibonacci uses exponentially many calls.
- This iterative approach runs in **O(n)** time and uses **O(1)** additional variables.
- Recursion is not automatically faster or more efficient than a loop.

---

## Towers of Hanoi

---

# Towers of Hanoi: The Puzzle

The **Towers of Hanoi** puzzle has three pegs and disks of different sizes.

- Initially, all disks are stacked on peg **A**, largest at the bottom.
- The goal is to move the entire stack to peg **C**, using peg **B** if needed.
- You may move **only one disk at a time**.
- You may **never place a larger disk on top of a smaller disk**.

```{=latex}
\begin{center}
\begin{tikzpicture}[x=0.83cm,y=0.83cm,every node/.style={font=\small}]
\draw[thick,fill=gray!20] (-1.6,0) rectangle (9.6,.16);
\draw[thick,fill=gray!30] (-0.085,.16) rectangle (0.085,3.7);
\node[below] at (0,-.1) {\textbf{A}};
\draw[thick,rounded corners=1pt,fill=yellow!42] (-1.36,0.17) rectangle (1.36,0.69);
\node at (0,0.43) {\texttt{3}};
\draw[thick,rounded corners=1pt,fill=orange!33] (-1.02,0.71) rectangle (1.02,1.23);
\node at (0,0.97) {\texttt{2}};
\draw[thick,rounded corners=1pt,fill=red!25] (-0.68,1.25) rectangle (0.68,1.77);
\node at (0,1.51) {\texttt{1}};
\draw[thick,fill=gray!30] (3.915,.16) rectangle (4.085,3.7);
\node[below] at (4,-.1) {\textbf{B}};
\draw[thick,fill=gray!30] (7.915,.16) rectangle (8.085,3.7);
\node[below] at (8,-.1) {\textbf{C}};
\node[font=\small] at (4,4.35) {Initial configuration: move A $\to$ C};
\end{tikzpicture}
\end{center}
```

---

# Hanoi: Legal and Illegal Moves {.shrink}

Three useful ways to understand the puzzle constraints:

1. **Do not move several disks at once.** Every move transfers exactly one top disk.
2. **Do not insert a disk into the middle** of a stack. Only top disks can move.
3. **Do not reverse the size order.** A larger disk cannot rest on a smaller one.

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,every node/.style={font=\small},disk/.style={draw,thick,rounded corners=2pt}]
\foreach \x/\name in {0/{Move a whole stack},4/{Insert in middle},8/{Large on small}}{
 \draw[gray,thick] (\x-.8,0)--(\x+2.2,0);
 \draw[gray,thick] (\x+.7,.0)--(\x+.7,2.15);
 \node[font=\scriptsize,align=center] at (\x+.7,2.65) {\name};
 \node[red!70!black,font=\huge] at (\x+.7,2.15) {$\times$};
}
\draw[disk,fill=blue!18] (-.35,.08) rectangle (1.75,.46);
\draw[disk,fill=orange!27] (-.05,.47) rectangle (1.45,.85);
\draw[disk,fill=yellow!35] (.25,.86) rectangle (1.15,1.23);
\draw[->,thick,bend left=35] (.8,1.45) to (2.15,1.45);
\draw[disk,fill=blue!18] (3.55,.08) rectangle (5.65,.46);
\draw[disk,fill=orange!27] (3.85,.47) rectangle (5.35,.85);
\draw[disk,fill=yellow!35] (4.15,.86) rectangle (5.05,1.23);
\draw[->,thick] (6.1,1.25) -- (5.05,.65);
\draw[disk,fill=yellow!35] (8.2,.08) rectangle (9.1,.46);
\draw[disk,fill=blue!18] (7.6,.47) rectangle (9.7,.85);
\end{tikzpicture}
\end{center}
```

Only a single **top disk** can move onto an empty peg or a larger top disk.

---

# Hanoi Demonstration: Interactive Game {.shrink}

The example game shown during the lecture offers **VR and 2D views** of three pegs with disks.

A simplified game-screen layout is reproduced below:

```{=latex}
\begin{center}
\begin{tikzpicture}[every node/.style={font=\small}]
\draw[thick,rounded corners,fill=blue!5] (0,0) rectangle (10.4,4.3);
\node[font=\large\bfseries] at (5.2,3.85) {Towers of Hanoi Challenge};
\draw[gray,very thick] (1,1.25)--(9.3,1.25);
\foreach \x/\p in {2/A,5.2/B,8.4/C}{
  \draw[thick,gray] (\x,1.25)--(\x,3.35);
  \node[below] at (\x,1.22) {\p};
}
\foreach \w/\h in {1.1/1.37,.8/1.73,.5/2.09}{
 \draw[thick,fill=orange!25] ({2-\w},\h) rectangle ({2+\w},{\h+.32});
}
\foreach \x/\label in {1.45/{Instructions},4/{Start game},6.6/{3 disks},9/{Exit}}{
\draw[rounded corners,fill=gray!15] (\x-1,.27) rectangle (\x+1,.8);
\node[font=\scriptsize] at (\x,.55) {\label};}
\end{tikzpicture}
\end{center}
```
**Activity:** Try the 3-disk game in the 2D view, then compare your moves with the recursive solution.

---

# Hanoi with One Disk: Base Case

For `n = 1`, move the single disk directly from **A** to **C**.

```{=latex}
\begin{center}
\begin{tikzpicture}[x=1cm,y=1cm,every node/.style={font=\scriptsize}]
\begin{scope}[shift={(0.00,0.00)},scale=.78]
\draw[thin,gray] (-.14,0) -- (2.70,0);
\draw[thick,gray] (0.30,.08) -- (0.30,1.95);
\node at (0.30,-.22) {A};
\draw[thick,fill=blue!16] (-0.08,0.10) rectangle (0.68,0.36);
\node[font=\tiny] at (0.30,0.23) {1};
\draw[thick,gray] (1.25,.08) -- (1.25,1.95);
\node at (1.25,-.22) {B};
\draw[thick,gray] (2.20,.08) -- (2.20,1.95);
\node at (2.20,-.22) {C};
\node[align=center,text width=3cm] at (1.4,2.35) {0. Before};
\end{scope}
\begin{scope}[shift={(2.58,0.00)},scale=.78]
\draw[thin,gray] (-.14,0) -- (2.70,0);
\draw[thick,gray] (0.30,.08) -- (0.30,1.95);
\node at (0.30,-.22) {A};
\draw[thick,gray] (1.25,.08) -- (1.25,1.95);
\node at (1.25,-.22) {B};
\draw[thick,gray] (2.20,.08) -- (2.20,1.95);
\node at (2.20,-.22) {C};
\draw[thick,fill=blue!16] (1.82,0.10) rectangle (2.58,0.36);
\node[font=\tiny] at (2.20,0.23) {1};
\node[align=center,text width=3cm] at (1.4,2.35) {1. A $\to$ C};
\end{scope}
\end{tikzpicture}
\end{center}
```
This requires **one move**.

That is a natural base case for a recursive Hanoi function.

---

# Hanoi with Two Disks {.shrink}

Move the stack of two disks from **A** to **C**:

1. Disk 1: `A → B`
2. Disk 2: `A → C`
3. Disk 1: `B → C`

```{=latex}
\begin{center}
\begin{tikzpicture}[x=1cm,y=1cm,every node/.style={font=\scriptsize}]
\begin{scope}[shift={(0.00,0.00)},scale=.78]
\draw[thin,gray] (-.14,0) -- (2.70,0);
\draw[thick,gray] (0.30,.08) -- (0.30,1.95);
\node at (0.30,-.22) {A};
\draw[thick,fill=blue!24] (-0.20,0.10) rectangle (0.80,0.36);
\node[font=\tiny] at (0.30,0.23) {2};
\draw[thick,fill=blue!16] (-0.08,0.38) rectangle (0.68,0.64);
\node[font=\tiny] at (0.30,0.51) {1};
\draw[thick,gray] (1.25,.08) -- (1.25,1.95);
\node at (1.25,-.22) {B};
\draw[thick,gray] (2.20,.08) -- (2.20,1.95);
\node at (2.20,-.22) {C};
\node[align=center,text width=3cm] at (1.4,2.35) {0. Start};
\end{scope}
\begin{scope}[shift={(2.58,0.00)},scale=.78]
\draw[thin,gray] (-.14,0) -- (2.70,0);
\draw[thick,gray] (0.30,.08) -- (0.30,1.95);
\node at (0.30,-.22) {A};
\draw[thick,fill=blue!24] (-0.20,0.10) rectangle (0.80,0.36);
\node[font=\tiny] at (0.30,0.23) {2};
\draw[thick,gray] (1.25,.08) -- (1.25,1.95);
\node at (1.25,-.22) {B};
\draw[thick,fill=blue!16] (0.87,0.10) rectangle (1.63,0.36);
\node[font=\tiny] at (1.25,0.23) {1};
\draw[thick,gray] (2.20,.08) -- (2.20,1.95);
\node at (2.20,-.22) {C};
\node[align=center,text width=3cm] at (1.4,2.35) {1. Disk 1: A $\to$ B};
\end{scope}
\begin{scope}[shift={(5.16,0.00)},scale=.78]
\draw[thin,gray] (-.14,0) -- (2.70,0);
\draw[thick,gray] (0.30,.08) -- (0.30,1.95);
\node at (0.30,-.22) {A};
\draw[thick,gray] (1.25,.08) -- (1.25,1.95);
\node at (1.25,-.22) {B};
\draw[thick,fill=blue!16] (0.87,0.10) rectangle (1.63,0.36);
\node[font=\tiny] at (1.25,0.23) {1};
\draw[thick,gray] (2.20,.08) -- (2.20,1.95);
\node at (2.20,-.22) {C};
\draw[thick,fill=blue!24] (1.70,0.10) rectangle (2.70,0.36);
\node[font=\tiny] at (2.20,0.23) {2};
\node[align=center,text width=3cm] at (1.4,2.35) {2. Disk 2: A $\to$ C};
\end{scope}
\begin{scope}[shift={(7.74,0.00)},scale=.78]
\draw[thin,gray] (-.14,0) -- (2.70,0);
\draw[thick,gray] (0.30,.08) -- (0.30,1.95);
\node at (0.30,-.22) {A};
\draw[thick,gray] (1.25,.08) -- (1.25,1.95);
\node at (1.25,-.22) {B};
\draw[thick,gray] (2.20,.08) -- (2.20,1.95);
\node at (2.20,-.22) {C};
\draw[thick,fill=blue!24] (1.70,0.10) rectangle (2.70,0.36);
\node[font=\tiny] at (2.20,0.23) {2};
\draw[thick,fill=blue!16] (1.82,0.38) rectangle (2.58,0.64);
\node[font=\tiny] at (2.20,0.51) {1};
\node[align=center,text width=3cm] at (1.4,2.35) {3. Disk 1: B $\to$ C};
\end{scope}
\end{tikzpicture}
\end{center}
```
A 2-disk problem takes **three moves**.

---

# Hanoi with Three Disks: All Seven Moves (1–3) {.shrink}

The first three moves transfer the **two smaller disks** from A to B.

```{=latex}
\begin{center}
\begin{tikzpicture}[x=1cm,y=1cm,every node/.style={font=\scriptsize}]
\begin{scope}[shift={(0.00,0.00)},scale=.78]
\draw[thin,gray] (-.14,0) -- (2.70,0);
\draw[thick,gray] (0.30,.08) -- (0.30,1.95);
\node at (0.30,-.22) {A};
\draw[thick,fill=blue!32] (-0.32,0.10) rectangle (0.92,0.36);
\node[font=\tiny] at (0.30,0.23) {3};
\draw[thick,fill=blue!24] (-0.20,0.38) rectangle (0.80,0.64);
\node[font=\tiny] at (0.30,0.51) {2};
\draw[thick,fill=blue!16] (-0.08,0.66) rectangle (0.68,0.92);
\node[font=\tiny] at (0.30,0.79) {1};
\draw[thick,gray] (1.25,.08) -- (1.25,1.95);
\node at (1.25,-.22) {B};
\draw[thick,gray] (2.20,.08) -- (2.20,1.95);
\node at (2.20,-.22) {C};
\node[align=center,text width=3cm] at (1.4,2.35) {0. Start};
\end{scope}
\begin{scope}[shift={(2.58,0.00)},scale=.78]
\draw[thin,gray] (-.14,0) -- (2.70,0);
\draw[thick,gray] (0.30,.08) -- (0.30,1.95);
\node at (0.30,-.22) {A};
\draw[thick,fill=blue!32] (-0.32,0.10) rectangle (0.92,0.36);
\node[font=\tiny] at (0.30,0.23) {3};
\draw[thick,fill=blue!24] (-0.20,0.38) rectangle (0.80,0.64);
\node[font=\tiny] at (0.30,0.51) {2};
\draw[thick,gray] (1.25,.08) -- (1.25,1.95);
\node at (1.25,-.22) {B};
\draw[thick,gray] (2.20,.08) -- (2.20,1.95);
\node at (2.20,-.22) {C};
\draw[thick,fill=blue!16] (1.82,0.10) rectangle (2.58,0.36);
\node[font=\tiny] at (2.20,0.23) {1};
\node[align=center,text width=3cm] at (1.4,2.35) {1. Disk 1: A $\to$ C};
\end{scope}
\begin{scope}[shift={(5.16,0.00)},scale=.78]
\draw[thin,gray] (-.14,0) -- (2.70,0);
\draw[thick,gray] (0.30,.08) -- (0.30,1.95);
\node at (0.30,-.22) {A};
\draw[thick,fill=blue!32] (-0.32,0.10) rectangle (0.92,0.36);
\node[font=\tiny] at (0.30,0.23) {3};
\draw[thick,gray] (1.25,.08) -- (1.25,1.95);
\node at (1.25,-.22) {B};
\draw[thick,fill=blue!24] (0.75,0.10) rectangle (1.75,0.36);
\node[font=\tiny] at (1.25,0.23) {2};
\draw[thick,gray] (2.20,.08) -- (2.20,1.95);
\node at (2.20,-.22) {C};
\draw[thick,fill=blue!16] (1.82,0.10) rectangle (2.58,0.36);
\node[font=\tiny] at (2.20,0.23) {1};
\node[align=center,text width=3cm] at (1.4,2.35) {2. Disk 2: A $\to$ B};
\end{scope}
\begin{scope}[shift={(7.74,0.00)},scale=.78]
\draw[thin,gray] (-.14,0) -- (2.70,0);
\draw[thick,gray] (0.30,.08) -- (0.30,1.95);
\node at (0.30,-.22) {A};
\draw[thick,fill=blue!32] (-0.32,0.10) rectangle (0.92,0.36);
\node[font=\tiny] at (0.30,0.23) {3};
\draw[thick,gray] (1.25,.08) -- (1.25,1.95);
\node at (1.25,-.22) {B};
\draw[thick,fill=blue!24] (0.75,0.10) rectangle (1.75,0.36);
\node[font=\tiny] at (1.25,0.23) {2};
\draw[thick,fill=blue!16] (0.87,0.38) rectangle (1.63,0.64);
\node[font=\tiny] at (1.25,0.51) {1};
\draw[thick,gray] (2.20,.08) -- (2.20,1.95);
\node at (2.20,-.22) {C};
\node[align=center,text width=3cm] at (1.4,2.35) {3. Disk 1: C $\to$ B};
\end{scope}
\end{tikzpicture}
\end{center}
```
Now disk 3 is free to move directly from A to C.

---

# Hanoi with Three Disks: All Seven Moves (4–7) {.shrink}

After moving disk 3, transfer the two smaller disks from B to C.

```{=latex}
\begin{center}
\begin{tikzpicture}[x=1cm,y=1cm,every node/.style={font=\scriptsize}]
\begin{scope}[shift={(0.00,0.00)},scale=.78]
\draw[thin,gray] (-.14,0) -- (2.70,0);
\draw[thick,gray] (0.30,.08) -- (0.30,1.95);
\node at (0.30,-.22) {A};
\draw[thick,gray] (1.25,.08) -- (1.25,1.95);
\node at (1.25,-.22) {B};
\draw[thick,fill=blue!24] (0.75,0.10) rectangle (1.75,0.36);
\node[font=\tiny] at (1.25,0.23) {2};
\draw[thick,fill=blue!16] (0.87,0.38) rectangle (1.63,0.64);
\node[font=\tiny] at (1.25,0.51) {1};
\draw[thick,gray] (2.20,.08) -- (2.20,1.95);
\node at (2.20,-.22) {C};
\draw[thick,fill=blue!32] (1.58,0.10) rectangle (2.82,0.36);
\node[font=\tiny] at (2.20,0.23) {3};
\node[align=center,text width=3cm] at (1.4,2.35) {4. Disk 3: A $\to$ C};
\end{scope}
\begin{scope}[shift={(2.58,0.00)},scale=.78]
\draw[thin,gray] (-.14,0) -- (2.70,0);
\draw[thick,gray] (0.30,.08) -- (0.30,1.95);
\node at (0.30,-.22) {A};
\draw[thick,fill=blue!16] (-0.08,0.10) rectangle (0.68,0.36);
\node[font=\tiny] at (0.30,0.23) {1};
\draw[thick,gray] (1.25,.08) -- (1.25,1.95);
\node at (1.25,-.22) {B};
\draw[thick,fill=blue!24] (0.75,0.10) rectangle (1.75,0.36);
\node[font=\tiny] at (1.25,0.23) {2};
\draw[thick,gray] (2.20,.08) -- (2.20,1.95);
\node at (2.20,-.22) {C};
\draw[thick,fill=blue!32] (1.58,0.10) rectangle (2.82,0.36);
\node[font=\tiny] at (2.20,0.23) {3};
\node[align=center,text width=3cm] at (1.4,2.35) {5. Disk 1: B $\to$ A};
\end{scope}
\begin{scope}[shift={(5.16,0.00)},scale=.78]
\draw[thin,gray] (-.14,0) -- (2.70,0);
\draw[thick,gray] (0.30,.08) -- (0.30,1.95);
\node at (0.30,-.22) {A};
\draw[thick,fill=blue!16] (-0.08,0.10) rectangle (0.68,0.36);
\node[font=\tiny] at (0.30,0.23) {1};
\draw[thick,gray] (1.25,.08) -- (1.25,1.95);
\node at (1.25,-.22) {B};
\draw[thick,gray] (2.20,.08) -- (2.20,1.95);
\node at (2.20,-.22) {C};
\draw[thick,fill=blue!32] (1.58,0.10) rectangle (2.82,0.36);
\node[font=\tiny] at (2.20,0.23) {3};
\draw[thick,fill=blue!24] (1.70,0.38) rectangle (2.70,0.64);
\node[font=\tiny] at (2.20,0.51) {2};
\node[align=center,text width=3cm] at (1.4,2.35) {6. Disk 2: B $\to$ C};
\end{scope}
\begin{scope}[shift={(7.74,0.00)},scale=.78]
\draw[thin,gray] (-.14,0) -- (2.70,0);
\draw[thick,gray] (0.30,.08) -- (0.30,1.95);
\node at (0.30,-.22) {A};
\draw[thick,gray] (1.25,.08) -- (1.25,1.95);
\node at (1.25,-.22) {B};
\draw[thick,gray] (2.20,.08) -- (2.20,1.95);
\node at (2.20,-.22) {C};
\draw[thick,fill=blue!32] (1.58,0.10) rectangle (2.82,0.36);
\node[font=\tiny] at (2.20,0.23) {3};
\draw[thick,fill=blue!24] (1.70,0.38) rectangle (2.70,0.64);
\node[font=\tiny] at (2.20,0.51) {2};
\draw[thick,fill=blue!16] (1.82,0.66) rectangle (2.58,0.92);
\node[font=\tiny] at (2.20,0.79) {1};
\node[align=center,text width=3cm] at (1.4,2.35) {7. Disk 1: A $\to$ C};
\end{scope}
\end{tikzpicture}
\end{center}
```
In total, `3 + 1 + 3 = 7` moves.

---

# Hanoi: Three Stages for `n = 3`

Rather than thinking about seven individual moves, recognize **three larger steps**:

1. Move the top `n - 1 = 2` disks from **A to B**, using C.
2. Move disk `n = 3` from **A to C**.
3. Move the two disks from **B to C**, using A.

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,every node/.style={font=\small},box/.style={draw,rounded corners,fill=blue!8,minimum height=1.1cm,minimum width=3.15cm,align=center}]
\node[box] (a) at (-3.9,0) {Move 2 disks\\A $\to$ B};
\node[box,fill=orange!14] (b) at (0,0) {Move disk 3\\A $\to$ C};
\node[box] (c) at (3.9,0) {Move 2 disks\\B $\to$ C};
\draw[->,thick] (a)--(b);\draw[->,thick] (b)--(c);
\end{tikzpicture}
\end{center}
```
Steps 1 and 3 are *again* Hanoi problems, only smaller.

---

# Generalizing Hanoi to `n` Disks

To move `n` disks from `source` to `target` with help from `auxiliary`:

1. Recursively move **`n - 1` disks** from `source` to `auxiliary`.
2. Move the **largest disk `n`** from `source` to `target`.
3. Recursively move **`n - 1` disks** from `auxiliary` to `target`.

This is the exact same 3-step structure as the 3-disk example.

**Base case:** For one disk, move it directly to the target.

---

# Hanoi: Visualizing the General Strategy

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,every node/.style={font=\small},box/.style={draw,rounded corners,fill=blue!8,align=center,minimum height=1.1cm,minimum width=3.5cm}]
\node[box] (a) at (0,1.7) {Move top $n-1$ disks\\A $\to$ B (using C)};
\node[box,fill=orange!20] (b) at (0,0) {Move largest disk $n$\\A $\to$ C};
\node[box] (c) at (0,-1.7) {Move $n-1$ disks\\B $\to$ C (using A)};
\draw[->,very thick] (a) -- (b);
\draw[->,very thick] (b) -- (c);
\node[right,font=\scriptsize,align=left] at (2.5,1.7) {Recursive\\subproblem};
\node[right,font=\scriptsize] at (2.5,0) {One move};
\node[right,font=\scriptsize,align=left] at (2.5,-1.7) {Recursive\\subproblem};
\end{tikzpicture}
\end{center}
```
The source and target switch roles in the two recursive calls.

---

# Hanoi Recursive Function: Parameters

The function takes four arguments:

- `n`: number of disks to move.
- `from_peg`: where the disks start.
- `to_peg`: where the disks must end.
- `aux_peg`: the temporary peg.

For the 3-disk puzzle:

```python
n = 3
from_peg = "A"
to_peg = "C"
aux_peg = "B"
```

We will recursively solve the problem in the order **small stack → largest disk → small stack**.

---

# Hanoi: Recursive Implementation {.shrink}

```python
def hanoi_tower(n, from_peg, to_peg, aux_peg):
    if n == 1:
        # Base case: move the only disk.
        print(f"Move disk 1 from {from_peg} to {to_peg}")
        return

    # 1. Move the top n-1 disks to the auxiliary peg.
    hanoi_tower(n - 1, from_peg, aux_peg, to_peg)

    # 2. Move the largest disk to the destination.
    print(f"Move disk {n} from {from_peg} to {to_peg}")

    # 3. Move the n-1 disks onto the largest disk.
    hanoi_tower(n - 1, aux_peg, to_peg, from_peg)

hanoi_tower(3, "A", "C", "B")
```

This version assumes `n >= 1`.

---

# Why Are the Peg Arguments Reordered?

Look at the two recursive calls:

```python
# First: A -> B, using C.
hanoi_tower(n - 1, from_peg, aux_peg, to_peg)

# Third: B -> C, using A.
hanoi_tower(n - 1, aux_peg, to_peg, from_peg)
```
The parameter order means:

| Call | Source | Target | Auxiliary |
|:--|:--|:--|:--|
| Original | A | C | B |
| First recursive call | A | B | C |
| Second recursive call | B | C | A |

A common mistake is to reuse the same peg order for both recursive calls.

---

# Hanoi: Call Tree for Three Disks {.shrink}

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,
 every node/.style={font=\scriptsize,align=center},
 call/.style={draw,rounded corners,fill=blue!8,minimum height=.65cm,minimum width=2.15cm},
 move/.style={draw,rounded corners,fill=orange!14,minimum height=.55cm}]
\node[call] (h3) at (0,2.6) {\texttt{hanoi(3,A,C,B)}};
\node[call] (l) at (-2.75,1.15) {\texttt{hanoi(2,A,B,C)}};
\node[call] (rr) at (2.75,1.15) {\texttt{hanoi(2,B,C,A)}};
\node[call] (ll) at (-4.15,-.55) {\texttt{hanoi(1,A,C,B)}};
\node[call] (lr) at (-1.45,-.55) {\texttt{hanoi(1,C,B,A)}};
\node[call] (rl) at (1.45,-.55) {\texttt{hanoi(1,B,A,C)}};
\node[call] (rrr) at (4.15,-.55) {\texttt{hanoi(1,A,C,B)}};
\draw[->] (h3) -- (l);
\draw[->] (h3) -- (rr);
\draw[->] (l) -- (ll);\draw[->] (l) -- (lr);
\draw[->] (rr) -- (rl);\draw[->] (rr) -- (rrr);
\node[move] at (0,1.1) {Move 3: A $\to$ C};
\node[move] at (-2.75,.24) {Move 2: A $\to$ B};
\node[move] at (2.75,.24) {Move 2: B $\to$ C};
\end{tikzpicture}
\end{center}
```
Read each call in order: **left recursive call → move largest disk → right recursive call**.

There are seven single-disk moves in the full execution.

---

# Output of `hanoi_tower(3, "A", "C", "B")`

```text
Move disk 1 from A to C
Move disk 2 from A to B
Move disk 1 from C to B
Move disk 3 from A to C
Move disk 1 from B to A
Move disk 2 from B to C
Move disk 1 from A to C
```
The output corresponds exactly to the seven moves shown in the earlier diagrams.

Check the fourth line: it is the one direct move of the **largest disk**.

---

# Alternative Hanoi Base Case: `n == 0` {.shrink}

We can also define Hanoi so that moving **zero** disks does nothing.

```python
def hanoi(n, source, target, auxiliary):
    if n > 0:
        hanoi(n - 1, source, auxiliary, target)
        print(f"Move disk {n} from {source} to {target}")
        hanoi(n - 1, auxiliary, target, source)

hanoi(3, "A", "C", "B")
```
- For `n == 0`, the body is skipped and the function returns.
- For `n > 0`, we solve two `(n - 1)`-disk problems.
- The same seven moves are produced for `n = 3`.

Both base-case styles are valid for a positive number of disks.

---

# Why Does Hanoi Need So Many Moves?

Let `T(n)` be the minimum number of disk moves needed to transfer `n` disks.

- Moving the first `n - 1` disks takes `T(n - 1)` moves.
- Moving disk `n` takes `1` move.
- Moving the remaining stack takes `T(n - 1)` more moves.

Therefore:

$$
T(1)=1, \qquad T(n)=2T(n-1)+1.
$$

Solving this recurrence gives:

$$
\boxed{T(n)=2^n-1}.
$$

The number of moves grows **exponentially** as `n` increases.

---

# Hanoi: Minimum Moves by Disk Count

| Number of disks `n` | Minimum moves `2^n - 1` |
|:--:|--:|
| 1 | 1 |
| 2 | 3 |
| 3 | 7 |
| 4 | 15 |
| 5 | 31 |
| 6 | 63 |
| 10 | 1,023 |
| 20 | 1,048,575 |
| 64 | 18,446,744,073,709,551,615 |

For each additional disk, the solution requires **more than twice** as many moves as before.

---

# Parity Observation for Hanoi

For the standard A-to-C puzzle:

- If `n` is **odd**, move the smallest disk **A → C** first.
- If `n` is **even**, move the smallest disk **A → B** first.

For example:

```text
n = 1:  A -> C           (1 move)
n = 2:  A -> B, A -> C, B -> C  (3 moves)
n = 3:  A -> C, ...      (7 moves)
```

This is a useful pattern to notice in the move lists. The **recursive 3-step strategy**, rather than memorizing parity, is what generates the full solution.

---

# Hanoi with Five Disks: Initial Setup

For the 5-disk example, all disks begin on A.

```{=latex}
\begin{center}
\begin{tikzpicture}[x=0.83cm,y=0.83cm,every node/.style={font=\small}]
\draw[thick,fill=gray!20] (-1.6,0) rectangle (9.6,.16);
\draw[thick,fill=gray!30] (-0.085,.16) rectangle (0.085,3.7);
\node[below] at (0,-.1) {\textbf{A}};
\draw[thick,rounded corners=1pt,fill=green!24] (-2.04,0.17) rectangle (2.04,0.69);
\node at (0,0.43) {\texttt{5}};
\draw[thick,rounded corners=1pt,fill=blue!18] (-1.70,0.71) rectangle (1.70,1.23);
\node at (0,0.97) {\texttt{4}};
\draw[thick,rounded corners=1pt,fill=yellow!42] (-1.36,1.25) rectangle (1.36,1.77);
\node at (0,1.51) {\texttt{3}};
\draw[thick,rounded corners=1pt,fill=orange!33] (-1.02,1.79) rectangle (1.02,2.31);
\node at (0,2.05) {\texttt{2}};
\draw[thick,rounded corners=1pt,fill=red!25] (-0.68,2.33) rectangle (0.68,2.85);
\node at (0,2.59) {\texttt{1}};
\draw[thick,fill=gray!30] (3.915,.16) rectangle (4.085,3.7);
\node[below] at (4,-.1) {\textbf{B}};
\draw[thick,fill=gray!30] (7.915,.16) rectangle (8.085,3.7);
\node[below] at (8,-.1) {\textbf{C}};
\node[font=\small] at (4,4.35) {Five disks require $2^5-1=31$ moves};
\end{tikzpicture}
\end{center}
```
The following trace uses **zero-based move numbering** (`0` through `30`), matching the program's counter.

---

# Hanoi (5 Disks): All Moves, Part 1 {.shrink}

```text
0:  Move disk 1 from A to C
1:  Move disk 2 from A to B
2:  Move disk 1 from C to B
3:  Move disk 3 from A to C
4:  Move disk 1 from B to A
5:  Move disk 2 from B to C
6:  Move disk 1 from A to C
7:  Move disk 4 from A to B
8:  Move disk 1 from C to B
9:  Move disk 2 from C to A
10: Move disk 1 from B to A
11: Move disk 3 from C to B
12: Move disk 1 from A to C
13: Move disk 2 from A to B
14: Move disk 1 from C to B
15: Move disk 5 from A to C
```
After the first **15** moves, the four smaller disks are on B; move **15** transfers disk 5 directly from A to C.

---

# Hanoi (5 Disks): All Moves, Part 2 {.shrink}

```text
16: Move disk 1 from B to A
17: Move disk 2 from B to C
18: Move disk 1 from A to C
19: Move disk 3 from B to A
20: Move disk 1 from C to B
21: Move disk 2 from C to A
22: Move disk 1 from B to A
23: Move disk 4 from B to C
24: Move disk 1 from A to C
25: Move disk 2 from A to B
26: Move disk 1 from C to B
27: Move disk 3 from A to C
28: Move disk 1 from B to A
29: Move disk 2 from B to C
30: Move disk 1 from A to C
Total moves: 31
```
The final move puts disk 1 on top of the complete stack on peg C.

---

# Tracking Hanoi Moves with a Counter {.shrink}

A counter can print the move number and verify `2^n - 1`.

```python
def hanoi(n, source, target, auxiliary):
    global move_count
    if n > 0:
        hanoi(n - 1, source, auxiliary, target)
        print(f"{move_count}: Move disk {n} "
              f"from {source} to {target}")
        move_count += 1
        hanoi(n - 1, auxiliary, target, source)

move_count = 0
hanoi(5, "A", "C", "B")
print(f"Total moves: {move_count}")
```
The printed trace matches the preceding two slides, with move numbers `0`–`30`.

---

# Hanoi: Understand Each Parameter and Step

The function `hanoi(n, source, target, auxiliary)` represents a problem:

- **Base case:** If `n == 0`, nothing is moved and the function returns.
- **Step 1:** Move the upper `n - 1` disks to `auxiliary`; `target` serves as the spare peg.
- **Step 2:** Print the movement of disk `n` from `source` to `target`.
- **Step 3:** Move the upper `n - 1` disks from `auxiliary` to `target`; `source` serves as the spare peg.

The key is to divide one Hanoi problem into **two smaller Hanoi problems and one direct disk movement**.

Each recursive call reduces `n`, so the process eventually terminates.

---

## When Should We Use Recursion?

---

# Benefits of Recursion

- **Concise code:** some algorithms can be expressed in a few readable lines instead of complicated loops.
- **Natural decomposition:** a problem can be solved by solving smaller versions of itself.
- **Useful for hierarchical structures:** recursion often fits trees, graph traversal, nested data, and divide-and-conquer algorithms.

For example, the Hanoi solution follows the puzzle's own three-step structure.

But concise code does not necessarily mean faster code.

---

# Limitations of Recursion

- **Stack memory:** every active function call occupies additional memory.
- **Function-call overhead:** repeated calls can be slower than an equivalent loop.
- **Recursion depth:** Python limits nesting depth, so extremely deep recursion can raise `RecursionError`.
- **Repeated work:** naive Fibonacci recomputes many of the same results.

Consider the problem structure and performance requirements before choosing recursion.

**Compare:** Iterative Fibonacci avoids repeated recursive calculations; recursive Hanoi mirrors the puzzle's structure.

---

# Practice: Find the Base Case {.shrink}

For each function, identify its base case and determine what it prints or returns.

```python
def mystery(n):
    if n == 0:
        return 0
    return n + mystery(n - 1)

print(mystery(3))
```
Now consider:

```python
def countdown(n):
    print(n)
    if n > 1:
        countdown(n - 1)

countdown(3)
```
What would go wrong if the input never approached the base case?

---

# Practice: Trace the Hanoi Calls

For `hanoi_tower(3, "A", "C", "B")`:

1. What are the **four arguments** of its first recursive call?
2. Which disk moves after that first call returns?
3. What are the four arguments of its second recursive call?
4. How many moves are needed for **four** disks?
5. For six disks, which peg receives the **first movement** of disk 1?

Challenge: Extend the program to return a list of moves instead of printing them.

---

# Review: Recursion

- A recursive function **calls itself** on a smaller problem.
- A **base case** stops recursion; the recursive case must make progress toward it.
- Recursive calls maintain separate stack frames and return in reverse order.
- **Factorial** and **sum** have simple one-call recursive definitions.
- **Fibonacci** makes two calls; the naive recursive program repeats work.
- **Towers of Hanoi** moves `n - 1` disks, moves the largest disk, then moves `n - 1` disks again.
- The minimum number of Hanoi moves is **`2**n - 1`**.
- Recursion can improve clarity but costs stack space and call overhead.

