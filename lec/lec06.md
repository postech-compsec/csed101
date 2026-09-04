---
subtitle: "- Lec 06: Scope Rules and Modules"
---

# Scope Rules and Modules

Today we will cover:

- What scope means
- The LEGB rule
- Local, enclosing, global, and built-in scope
- `global` and `nonlocal`
- Common scope pitfalls
- Modules
- Standard-library modules

---

# What Is Scope?

**Scope** defines where a variable name is visible and accessible.

``` python
x = "global"

def show():
    y = "local"
    print(x)
    print(y)

show()

print(x)
print(y)    # NameError
```

---

# The LEGB Rule

\begin{center}
\begin{tikzpicture}[
  >=Latex,
  node distance=5mm,
  scopebox/.style={draw,rounded corners,minimum width=74mm,minimum height=11mm,align=left},
  every node/.style={font=\small}
]
\node[scopebox] (l) {\textbf{L — Local}\hspace{8mm} current function};
\node[scopebox,below=of l] (e) {\textbf{E — Enclosing}\hspace{3mm} outer functions};
\node[scopebox,below=of e] (g) {\textbf{G — Global}\hspace{7mm} module level};
\node[scopebox,below=of g] (b) {\textbf{B — Built-in}\hspace{5mm} Python built-ins};
\draw[->,thick] (l.south)--(e.north);
\draw[->,thick] (e.south)--(g.north);
\draw[->,thick] (g.south)--(b.north);
\node[right=7mm of e,align=left]{Stop at the\\first match};
\end{tikzpicture}
\end{center}

If no match is found, Python raises `NameError`.

---

# Local Scope

``` python
def calculate(a, b):
    result = a + b
    temp = a * b
    return result

calculate(3, 4)

print(result)   # NameError
print(temp)     # NameError
print(a)        # NameError
```

- Parameters are local variables
- Locals are created for each call
- Different calls have separate local namespaces

---

# Assignment Creates a Local Name

``` python
x = 10

def f():
    x = 20
    print(x)

f()
print(x)
```

``` text
20
10
```

Assignment inside a function makes that name local unless declared otherwise.

---

# Global Scope

Global variables are defined at module level.

Reading one inside a function is fine:

``` python
total = 0

def add(n):
    return total + n

print(add(5))
print(total)
```

``` text
5
0
```

---

# Modifying a Global Variable

Use `global` to rebind a global name:

``` python
total = 0

def add(n):
    global total
    total += n

add(5)
add(10)

print(total)
```

``` text
15
```

---

# Common Mistake: `UnboundLocalError`

``` python
total = 0

def bad_add(n):
    total += n
```

`total += n` performs an assignment, so Python treats `total` as local.

But no local value exists yet.

``` text
UnboundLocalError
```

---

# Enclosing Scope

``` python
def outer():
    msg = "hello"

    def inner():
        print(msg)

    inner()

outer()
```

``` text
hello
```

`inner()` finds `msg` in the enclosing function.

---

# Modifying an Enclosing Variable {.shrink}

Use `nonlocal`:

``` python
def outer():
    count = 0

    def inner():
        nonlocal count
        count += 1

    inner()
    inner()
    print(count)

outer()
```

``` text
2
```

`nonlocal` is to enclosing scope what `global` is to module scope.

---

# Built-in Scope

Built-in names include:

``` text
print   input   len   range
type    int     float str
min     max     sum   abs
round   sorted
```

They are available without imports.

---

# Avoid Shadowing Built-ins

``` python
list = [1, 2, 3]

x = list([4, 5])
```

``` text
TypeError: 'list' object is not callable
```

Prefer:

``` python
numbers = [1, 2, 3]
```

Common accidental shadows: `list`, `str`, `id`, `input`, `type`.

---

# LEGB in Action

\begin{center}
\begin{tikzpicture}[
  >=Latex,
  node distance=6mm,
  scopebox/.style={draw,rounded corners,minimum width=67mm,minimum height=10mm},
  every node/.style={font=\small}
]
\node[scopebox] (l) {\textbf{Local:} \texttt{x = "local x"}};
\node[scopebox,below=of l,xshift=24mm] (e) {\textbf{Enclosing:} \texttt{x = "enclosing x"}};
\node[scopebox,below=of e,xshift=24mm] (g) {\textbf{Global:} \texttt{x = "global x"}};
\draw[->] (l.south)-- ++(0,-3mm) -|(e.north);
\draw[->] (e.south)-- ++(0,-3mm) -|(g.north);
\end{tikzpicture}
\end{center}

Python searches outward only when the name is not found in the inner scope.

---

# `global` vs. `nonlocal`

| Keyword | Refers to | Purpose |
|---|---|---|
| `global` | module scope | rebind global name |
| `nonlocal` | enclosing function | rebind enclosing name |

Best practice:

**Prefer parameters and return values when possible.**

---

# Mutation Is Not Rebinding

``` python
items = []

def add(v):
    items.append(v)
```

No `global` is needed because the list object is mutated.

But rebinding does require it:

``` python
items = []

def reset():
    global items
    items = []
```

---

# Modules

A **module** is a file containing Python code such as functions, variables, and classes.

``` text
fibo.py
```

Modules organize reusable code in separate `.py` files.

---

# Writing a Module: `fibo.py` {.shrink}

``` python
# fibo.py

def fib(n):
    a, b = 0, 1

    while b < n:
        print(b, end=' ')
        a, b = b, a + b

    print()

def fib2(n):
    result = []
    a, b = 0, 1

    while b < n:
        result.append(b)
        a, b = b, a + b

    return result
```

---

# Using a Module

``` python
>>> import fibo

>>> fibo.fib(100)
1 1 2 3 5 8 13 21 34 55 89

>>> fibo.fib2(100)
[1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89]
```

Use `module_name.function_name()`.

---

# The `keyword` Module

``` python
import keyword

name = input("Enter a variable name: ")

print(keyword.iskeyword(name))
```

``` text
Enter a variable name: for
True
```

`keyword.kwlist` contains all Python keywords.

---

# The `random` Module

``` python
import random

print(random.randint(1, 10))
print(random.random())
```

- `randint(1, 10)`: random integer from 1 through 10
- `random()`: random floating-point value from 0 up to 1

---

# More `random` Examples

``` python
import random

numbers = [1, 2, 3, 4, 5]

random.shuffle(numbers)
print(numbers)

element = random.choice(numbers)
print(element)
```

The exact output changes each time.

---

# Extra Practice: Dice

Write a program that simulates rolling a six-sided die.

Example:

``` text
Rolled: 4
```

Which function in `random` should you use?

---

# Extra Practice: Random Student

``` python
students = ["Alice", "Bob", "Carol", "Dave"]
```

Randomly select one student and print:

``` text
Selected: Carol
```

---

# Summary

Today we covered:

- Scope and LEGB
- Local, enclosing, global, and built-in scope
- `global` and `nonlocal`
- Mutation vs. rebinding
- Modules
- `fibo`, `keyword`, and `random`

Next: **decision structures**

