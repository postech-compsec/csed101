---
subtitle: "- Lec 05: Functions and Modules"
---

# Functions and Modules

Today we look at two ways to organize and reuse code:

- **Functions** --- package a task once, run it many times
- **Modules** --- reuse code that someone else already wrote

We will build a small toolkit of functions for a recurring problem,
then use Python's standard library to add some randomness to a
program.

---

# A Recurring Problem

Imagine a professor who needs to process a class's exam scores, over
and over, all semester:

- Add up the scores
- Compute the average
- Sort them (which means swapping values, repeatedly)

Copy-pasting the same few lines every time gets old fast --- and
invites mistakes.

**There must be a way to package a task once and reuse it.**

---

# What Is a Function?

A **function** is a named, reusable block of code that performs a
specific task.

- Define it once, **call** it as many times as you need
- It can take input (**parameters**) and send back a result (**return
  value**)
- Breaking a problem into functions makes programs easier to read, and
  avoids repeating code

---

# Defining and Calling a Function

1.  **Define** it with `def`, a name, and parameters, ending in `:`
    - The body is indented
2.  **Call** it by name with arguments in parentheses
3.  Optionally **return** a value with `return`

``` python
def function_name(parameter1, parameter2):
    # body
    return value
```

---

# Example: Defining and Calling a Function

``` python
def greet(name):
    return "Hello, " + name + "!"

result = greet("Alice")
print(result)
```

``` text
Hello, Alice!
```

`name` is a **parameter** in the definition; `"Alice"` is the
**argument** at the call site.

---

# Parameters and Return Values

A function may or may not take parameters, and may or may not return a
value:

``` python
def say_hello():
    print("Hello!")        # no parameters, no return value

def get_greeting():
    return "Hello!"        # no parameters, but returns a value
```

If a function has no `return`, calling it produces `None`.

---

# Example: Computing a Power

Write a function that raises `x` to the power `y`, without using `**`.

``` python
def power(x, y):
    result = 1
    for i in range(y):
        result = result * x
    return result

print(power(10, 2))
```

``` text
100
```

---

# A Common Pitfall: Define Before You Call {.shrink}

``` python
print(power(10, 2))

def power(x, y):
    result = 1
    for i in range(y):
        result = result * x
    return result
```

``` text
NameError: name 'power' is not defined
```

Python reads a file top to bottom --- a function must be **defined
before** it is called. Fixing it just means moving the call after the
`def`.

---

# The Hard Part: Swapping Two Values

Recall from last lecture: swapping two variables directly is easy.

``` python
a, b = b, a
```

Can we build a reusable `swap()` **function** out of this, for the
professor's sorting step?

---

# A First Attempt

``` python
def swap(a, b):
    a, b = b, a
    print("inside swap:", a, b)

x, y = 10, 20
swap(x, y)
print("after swap:", x, y)
```

``` text
inside swap: 20 10
after swap: 10 20
```

The swap happened **inside** the function --- but `x` and `y` outside
are untouched. Reassigning `a` and `b` only rebinds the function's own
local names.

---

# The Fix: Return the New Values

``` python
def swap(a, b):
    return b, a

x, y = 10, 20
x, y = swap(x, y)
print("after swap:", x, y)
```

``` text
after swap: 20 10
```

A function can `return` more than one value at once. This is how you
"swap" in Python: return the new values and reassign them at the call
site.

---

# Mutable Arguments Behave Differently {.shrink}

``` python
def swap_in_place(scores):
    scores[0], scores[1] = scores[1], scores[0]

scores = [80, 90]
swap_in_place(scores)
print(scores)
```

``` text
[90, 80]
```

This time it worked without even a `return`. `scores` inside the
function is the **same list object** as outside, so changing its
contents is visible everywhere.

- Immutable types (numbers, strings, tuples) can't be changed this way
- Mutable types (lists, dicts, sets) can

---

# Building the Toolkit: A `total` Function

``` python
def total(scores):
    result = 0
    for score in scores:
        result = result + score
    return result

scores = [82, 91, 76, 91]
print(total(scores))                  # 340
print(total(scores) / len(scores))    # 85.0
```

---

# Putting It Together {.shrink}

``` python
scores = [82, 91, 76, 91]

print("Total:", total(scores))
print("Average:", total(scores) / len(scores))
```

``` text
Total: 340
Average: 85.0
```

Once `total()` is defined, the professor's whole grading script
shrinks to a few lines.

---

# Variable Scope: Local vs. Global

- A variable created **inside** a function is **local**: it exists
  only there
- A variable created **outside** any function is **global**: visible
  everywhere

``` python
def add(x, y):
    return x + y

count = add(3, 4)
print(count)    # 7
```

---

# Modifying a Global Variable

Assigning to a name inside a function creates a **new local
variable** --- even if a global variable already has that name.

``` python
count = 0

def increment():
    count = 1
    print("inside:", count)

increment()
print("outside:", count)
```

``` text
inside: 1
outside: 0
```

---

# The `global` Keyword

To actually modify a global variable from inside a function, declare
it with `global`:

``` python
count = 0

def increment():
    global count
    count = count + 1
    print("inside:", count)

increment()
print("outside:", count)
```

``` text
inside: 1
outside: 1
```

---

# Lambda: Small, Anonymous Functions

A **lambda** is a tiny, unnamed function written as a single
expression --- handy for a quick function you only need once.

``` python
add = lambda a, b: a + b
print(add(3, 5))    # 8

names = ["Carol", "Bob", "Alice", "Dave"]
print(sorted(names))            # ['Alice', 'Bob', 'Carol', 'Dave']
print(sorted(names, key=len))   # ['Bob', 'Dave', 'Carol', 'Alice']
```

`key=len` is shorthand for `key=lambda name: len(name)`.

---

# Modules: Reusing Someone Else's Code

A **module** is a file of Python code (functions, variables, classes)
that you can `import` and reuse.

``` python
import random

print(random.randint(1, 10))                       # a random int 1-10
print(random.choice(["rock", "paper", "scissors"]))
```

Python's standard library ships with many ready-to-use modules.

---

# Writing Your Own Module {.shrink}

Save reusable functions in a `.py` file --- that file becomes a module
you can `import`.

``` python
# fibo.py
def fib(n):
    """Print Fibonacci numbers less than n."""
    a, b = 0, 1
    while b < n:
        print(b, end=' ')
        a, b = b, a + b
    print()
```

``` python
>>> import fibo
>>> fibo.fib(100)
1 1 2 3 5 8 13 21 34 55 89
```

---

# Code It Yourself: A Coin-Flip Game

Using the `random` module, write a program that:

- Repeatedly asks `"Flip again? (yes/no): "`
- On `"yes"`, flips a coin and prints the result
- Stops on any other answer

---

# Solution: Coin-Flip Game {.shrink}

``` python
import random

def coin_toss():
    return random.choice(["Heads", "Tails"])

def play_game():
    while True:
        response = input("Flip again? (yes/no): ")
        if response == "yes":
            print("Result:", coin_toss())
        else:
            break

play_game()
```

---

# Today

We covered:

- Why functions matter, and how to define and call one
- Parameters, arguments, and return values
- A pitfall: mutable vs. immutable arguments
- Variable scope: local vs. global
- Modules: using `random`, and writing your own

Next: **operators and expressions**.
