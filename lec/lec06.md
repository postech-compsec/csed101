---
subtitle: "- Lec 06: Scope Rules and Modules"
---

# Announcement

- No lab session this Friday
    - Official holiday (K-Thanksgiving)
- Lab assignment will be released on PLMS after today's lecture (around 5 PM)
    - Due: September 29
- Assignment submission will count as Lab attendance
    - This lab assignment is worth 10 points in total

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

# What Is Scope? {.shrink}

**Scope** defines where a variable name is visible and accessible.

A name that exists in one part of a program may not exist everywhere.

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

- `x` is defined outside the function, so `show()` can read it
- `y` is created inside `show()`
- after `show()` finishes, the name `y` is not available at module level

<!-- Scope helps Python decide **which variable a name refers to**. -->

---

# The LEGB Rule {.shrink}

When Python encounters a name, it searches for that name in a fixed order:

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

Python stops as soon as it finds the name.

If the name is not found in any of the four scopes, Python raises `NameError`.

---

# Local Scope {.shrink}

Names created inside a function normally belong to that function's **local scope**.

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

In this example, `a`, `b`, `result`, and `temp` are local names.

- Each function call gets its own local namespace
- Parameters such as `a` and `b` are also local names
- When the function returns, its local variables become inaccessible
- Therefore, Code outside the function cannot directly access those local names

---

# Assignment Creates a Local Name {.shrink}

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

The statement `x = 20` creates a **new local name** inside `f()`.

It does not modify the global `x`, so there are actually two different names
called `x`:

- local `x` inside `f()` → `20`
- global `x` outside `f()` → `10`

Assignment inside a function makes a name local unless Python is told otherwise.

---

# Global Scope {.shrink}

A name defined outside all functions belongs to the **global scope**.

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

Inside `add()`, Python does not find `total` locally, so it continues the LEGB search and finds the global `total`.


Notice that `add()` only reads `total`; it does not change it.

* Global vars are readable from any function, but writable only with
  `global` keyword.

---

# Modifying a Global Variable {.shrink}

If a function needs to **rebind** a global name, use `global`.

``` python
total = 0

def add(n):
    global total
    total = total + n

add(5)
add(10)
print(total) # prints 15
```


`global total` tells Python:

> When this function assigns to `total`, use the global name rather than creating a local one.

After the two `add()` calls, the global value has changed from `0` to `15`.

---

# Common Mistake: `UnboundLocalError`

Consider this function:

``` python
total = 0

def bad_add(n):
    total += n
```

Because the function assigns to `total`, Python assumes that `total` is a local name.
(because writing requires `global`, which is missing here).

The operation is effectively trying to do:

``` python
total = total + n
```

But the local `total` has no value yet, so Python raises:

``` text
UnboundLocalError
```

You should use `global total` if the intent is to modify the global variable.

---

# Enclosing Scope

A function can be defined inside another function.

``` python
def outer():
    msg = "hello"

    def inner():
        print(msg)

    inner()

outer() # prints hello
```

`inner()` has no local variable named `msg`.

Python therefore searches outward and finds `msg` in `outer()`.

That outer function's scope is called the **enclosing scope** of `inner()`.

---

# Modifying an Enclosing Variable {.shrink}

Use `nonlocal` when an inner function needs to rebind a name from an enclosing function.

``` python
def outer():
    count = 0

    def inner():
        nonlocal count
        count += 1

    inner()
    inner()
    print(count)

outer() # prints 2
```

Without `nonlocal`, `count += 1` would make `count` local to `inner()`.

With `nonlocal count`, both calls to `inner()` update the `count` created by `outer()`.

`nonlocal` is to an enclosing function what `global` is to module scope.

---

# Built-in Scope

Python provides many names automatically in the **built-in scope**.

Examples include:

``` text
print   input   len   range
type    int     float str
min     max     sum   abs
round   sorted
```

That is why we can write:

``` python
print(len("Python"))
```

without defining or importing either `print` or `len`.

Built-ins are searched last in LEGB, after local, enclosing, and global names.

---

# Avoid Shadowing Built-ins

A name in an inner scope can hide a name from an outer scope. This is called **shadowing**.

Bad:
``` python
list = [1, 2, 3] # The name shadows Python's built-in list() function

x = list([4, 5]) # TypeError: 'list' object is not callable
```

After `list = [1, 2, 3]`, the name `list` refers to the list object,
not Python's built-in `list()` function,
because LEGB stops at the first match; Python finds your `list` name
before reaching the built-in scope.

Good:

``` python
numbers = [1, 2, 3]
```

Avoid using built-in names such as `list`, `str`, `id`, `input`, and `type` as your own variable names.

---

# Avoid Shadowing Built-ins

Another example.

Bad:
``` python
len = 30 # Shadows Python's built-in len() function
my_string = "Hello World!"
print(len(my_string)) # TypeError: 'int' object is not callable
```

After `len = 30`, the name `len` no longer refers to Python's built-in `len()` function.

Good:

``` python
len_ = 30
```

Avoid using built-in names such as `list`, `str`, `id`, `input`, and `type` as your own variable names.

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

# LEGB in Action - Example {.shrink}

``` python
x = "global x"              # G

def outer():
    x = "enclosing x"       # E

    def inner():
        x = "local x"       # L
        print(x)            # prints "local x"
    inner()
    print(x)                # prints "enclosing x"

outer()
print(x)                    # prints "global x"

def outer2():
    x = "enclosing x"
    def inner2():
        print(x)            # prints "enclosing x"
    inner2()

outer2()
```

---

## Modules

---

# Modules

As programs grow, putting everything in one `.py` file becomes difficult to manage.

A **module** is a Python file containing reusable code such as functions and variables.

Modules let us:

- organize related code
- reuse code in multiple programs
- keep the main program shorter and easier to read

Instead of copying a function into every program, we can place it in a module and **import** it when needed.

---

# Writing a Module: `geometry.py`

A module can contain functions and variables:

``` python
# geometry.py

PI = 3.14159

def circle_area(radius):
    return PI * radius * radius

def rectangle_area(width, height):
    return width * height
```

Save this code in a file named `geometry.py`.

---

# Using a Module {.shrink}

Suppose `geometry.py` is in the same directory as our program.

``` python
import geometry

print(geometry.PI)
print(geometry.circle_area(3))
```

``` text
3.14159
28.27431
```

After `import geometry`, the name `geometry` refers to the imported module.

The `.` means: **look for this name inside the module**.

``` text
geometry.PI
geometry.circle_area
geometry.rectangle_area
```

---

# Modules and Namespaces

A module has its own **namespace**: a collection of names defined in that module.

``` text
geometry
+- PI
+- circle_area
+- rectangle_area
```

So:

``` python
geometry.circle_area
```

means: find the name `circle_area` in the `geometry` module.

Using the module name also helps avoid **name conflicts**.

---

# Where Do Names Come From? {.shrink}

Some names are available automatically:

``` python
print("Hello")
len("Python")
```

These are **built-ins** — no `import` is needed.

Other functionality comes from modules:

``` python
import random
random.randint(1, 6)
```

`random` is part of Python's **standard library**.

We can also write our own modules:

``` python
import geometry
geometry.circle_area(3)
```

| Source | Example | Import? |
|:---|:---|:---:|
| Built-in | `print()` | No |
| Standard library | `random.randint()` | Yes |
| Our module | `geometry.circle_area()` | Yes |

---

# The `keyword` Module

Python's standard library contains many useful modules.

The `keyword` module can check whether a word is a reserved Python keyword:

``` python
import keyword

name = input("Enter a variable name: ")
print(keyword.iskeyword(name))
```

``` text
Enter a variable name: for
True
```

`for` cannot be used as a variable name because it is part of Python's syntax.

`keyword.kwlist` contains the complete list of Python keywords.

---

# The `random` Module

The `random` module provides functions for generating pseudo-random values.

``` python
import random

print(random.randint(1, 10))
print(random.random())
```

- `random.randint(1, 10)` returns an integer from **1 through 10**, including both endpoints
- `random.random()` returns a floating-point value from **0.0 up to, but not including, 1.0**

Because the result is random, running the same program again may produce different output.

---

# Another Way to Import {.shrink}

So far, we have used:

``` python
import random
print(random.randint(1, 10))
```

Python also allows importing a specific name:

``` python
from random import randint
print(randint(1, 10))
```

For now, we will usually prefer:

``` python
import random
```

because `random.randint` makes it clear **where `randint` came from** and helps avoid name conflicts.

---

# Practice: Dice

Write a program that simulates rolling a six-sided die.

Example:

``` text
Rolled: 4
```

Which function in `random` should you use?

---

# Practice: Dice - Solution

``` python
import random

print("Rolled:", random.randint(1, 6))
```

---

# Practice: Which `x`?

What does this program print?

``` python
x = 10

def show():
    x = 20
    print(x)

show()
print(x)
```

Think about the scope of each `x` before answering.

---

# Practice: Which `x`? — Solution

``` text
20
10
```

- `x = 20` creates a **local** `x` inside `show()`
- `print(x)` inside `show()` finds the local name first
- the global `x` is a different name and still refers to `10`

---

# Practice: Follow the LEGB Rule {.shrink}

What does each `print()` display?

``` python
x = "global"

def outer():
    x = "enclosing"

    def inner():
        print(x)

    inner()
    print(x)

outer()
print(x)
```

For each use of `x`, start at the current scope and search outward.

---

# Practice: Follow the LEGB Rule — Solution

``` text
enclosing
enclosing
global
```

Inside `inner()`, there is no local `x`, so Python finds
`x = "enclosing"` in `outer()`.

Inside `outer()`, its own local `x` is found first.

Outside both functions, the global `x` is used.

---

# Practice: Fix the Error

The following program raises `UnboundLocalError`.

``` python
score = 100

def bonus(points):
    score += points

bonus(10)
print(score)
```

Modify the function so that the program prints:

``` text
110
```

What keyword is needed, and why?

---

# Practice: Fix the Error — Solution

Use the `global` keyword:

``` python
score = 100

def bonus(points):
    global score
    score += points

bonus(10)
print(score)
```

``` text
110
```

Because `score += points` assigns to `score`, Python would normally treat
`score` as local.

`global score` tells Python that the assignment should use the global name.

---

# Practice: Built-in Shadowing

What is wrong with this program?

``` python
input = "Ponix"

name = input("Enter your name: ")
print(name)
```

What happens when the second line runs?

How would you fix the program?

---

# Practice: Built-in Shadowing — Solution

The first line **shadows** Python's built-in `input()` function:

``` python
input = "Ponix"
```

Now `input` refers to a string, so calling `input(...)` causes an error.

Use a different variable name:

``` python
default_name = "Ponix"

name = input("Enter your name: ")
print(name)
```

---

# Practice: Random Temperature

Write a function `random_temperature()` that returns a random integer
between -10 and 35.

Then call the function and print the result.

Example:

``` text
Temperature: 23
```

---

# Practice: Random Temperature - Solution

``` python
import random

def random_temperature():
    return random.randint(-10, 35)

temperature = random_temperature()
print("Temperature:", temperature)
```

---

# Summary

Today we covered:

- Scope and LEGB
- Local, enclosing, global, and built-in scope
- `global` and `nonlocal`
- Common scope errors and name shadowing
- Modules
- `geometry`, `keyword`, and `random`

Next: **decision structures**


