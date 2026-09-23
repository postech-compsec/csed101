---
subtitle: "- Lec 05: Functions"
---

# Functions

Today we will cover:

- Function concepts
- Defining and calling functions
- Parameters and arguments
- Return values
- Returning multiple values
- Mutable vs. immutable arguments
- Lambda functions

---

# A Recurring Problem

A professor repeatedly processes student scores.

- Compute the total
- Compute the average
- Sort scores
- Swap two values during sorting

Writing the same code repeatedly is tedious and error-prone.

**Can we define a task once and reuse it?**

---

# Problem Solving with Functions

\begin{center}
\begin{tikzpicture}[
  >=Latex,
  node distance=7mm and 16mm,
  diagbox/.style={draw,rounded corners,minimum width=24mm,minimum height=9mm,align=center},
  databox/.style={draw,minimum width=20mm,minimum height=8mm,align=center},
  every node/.style={font=\small}
]
\node[databox] (s1) {score1\\80};
\node[databox,below=10mm of s1] (s2) {score2\\90};
\node[diagbox,right=22mm of s1,yshift=0mm] (add) {\texttt{add()}};
\node[diagbox,below=10mm of add] (swap) {\texttt{swap()}};
\node[databox,right=22mm of add] (sum) {sum\\170};
\node[databox,right=22mm of swap,yshift=6mm] (o1) {score1\\90};
\node[databox,below=4mm of o1] (o2) {score2\\80};
\draw[->] (s1.east)--(add.west);
\draw[->] (s2.east)--(add.west);
\draw[->] (add.east)--(sum.west);
\draw[->] (s1.east)--(swap.west);
\draw[->] (s2.east)--(swap.west);
\draw[->] (swap.east)--(o1.west);
\draw[->] (swap.east)--(o2.west);
\node[above=3mm of add]{\textbf{Functions}};
\node[above=3mm of s1]{\textbf{Input}};
\node[above=3mm of sum]{\textbf{Output}};
\end{tikzpicture}
\end{center}

Functions let us decompose a larger problem into reusable tasks.

---

# What Is a Function?

A **function** is a named block of code that performs a specific task.

Think of a function as a small program inside your program:

- Give the function a **name**
- Give it some input, if needed
- Let it perform its task
- Get a result back, if needed

``` python
def add(a, b):
    return a + b
```

Here, `add()` takes two values and gives their sum back to the caller.

---

# Why Functions?

Functions help us solve a large problem by breaking it into **smaller tasks**.

Instead of writing one long program, we can write one function for each task.

- **Readability:** a good function name tells us what a piece of code does
- **Reuse:** write the code once and call it whenever it is needed
- **Less duplication:** avoid copying the same code
- **Easier debugging:** test and fix one function at a time

For example, `add(scores)` is easier to understand than repeating the
addition logic everywhere.

---

# Defining and Calling a Function

First, **define** what the function should do:

``` python
def function_name(parameter1, parameter2):
    # function body
    return value
```

- `def` tells Python that we are defining a function
- The function name is followed by `(...)` and `:`
- The indented statements form the **function body**
- Defining a function does **not** run its body yet

To execute the function, we **call** it:

``` python
function_name(argument1, argument2)
```

A function's body runs each time the function is called.


---

# Function Definition and Call

``` python
def greet(name):
    greeting = "Hello, " + name + "!"
    return greeting

result = greet("Ponix")
print(result)
```

``` text
Hello, Ponix!
```

When `greet("Ponix")` is called:

1. `"Ponix"` is passed to the parameter `name`
2. The function creates `"Hello, Ponix!"`
3. `return` sends that string back
4. The returned string is assigned to `result`

**Parameter** = name used by the function; **argument** = actual value supplied by the caller.

---

# Parameters and Return Values {.shrink}

**Parameters** are the inputs a function receives. A **return value** is
the result it sends back to the caller.

A function does not have to use either one:

``` python
def say():
    print("hello")
```

`say()` needs no input. It performs an action by printing `hello`, but
does not explicitly return a result.

``` python
def get_message():
    return "hello"
```

`get_message()` also needs no input, but `return` gives a value back:

``` python
message = get_message()
print(message)
```

**Note**: A function with no explicit `return` still returns the special value `None`.

---

# [Advanced] Compare the Results and Discuss Why {.shrink}

```python
def hello1():
    return "hello"

print(hello1)
print(hello1())
```

```python
def hello2():
    msg = "hello"
    print(msg)
    return msg

print(hello2)
print(hello2())
```

```python
def hello3():
    return "hello"

msg = hello3()
print(msg)
```

---

# Function Example: `power()`

Suppose we want a reusable operation for computing $x^y$.

``` python
def power(x, y):
    return x ** y

print(power(10, 2))
```

``` text
100
```

For the call `power(10, 2)`:

- `x` receives `10`
- `y` receives `2`
- `x ** y` evaluates to `100`
- `return` sends `100` back to `print()`

---

# Define Before You Call

What is wrong?

``` python
print(power(10, 2))

def power(x, y):
    return x ** y
```

``` text
NameError: name 'power' is not defined
```

Python executes the file from top to bottom.

When the first line runs, Python has **not encountered the `def` yet**,
so the name `power` does not exist.

The definition must execute before the function is called.

---

# Using a `main()` Function

``` python
def main():
    print(power(10, 2))

def power(x, y):
    return x ** y

main()
```

``` text
100
```

Notice that `main()` is **defined** before `power()`, but its body does
not run immediately.

Python first defines both functions. Only then does `main()` run at the
last line, so `power()` is available when it is called.

This pattern also makes the program's starting point easy to identify.

---

# Back to Score Processing

We can now turn the two recurring tasks into functions:

``` python
def add(a, b):
    return a + b

def swap(a, b):
    return b, a
```

Calling them separates **what we want to do** from **how it is done**:

``` python
sum = add(80, 90)
a, b = swap(80, 90)
```

The caller only needs to know the function name, its required inputs,
and what it returns.

---

# Calling `add()`

\begin{center}
\begin{tikzpicture}[
  >=Latex,
  node distance=9mm and 14mm,
  varbox/.style={draw,minimum width=18mm,minimum height=9mm,align=center},
  funbox/.style={draw,rounded corners,minimum width=34mm,minimum height=16mm,align=center},
  every node/.style={font=\small}
]
\node[varbox] (a) {\texttt{a}\\80};
\node[varbox,below=of a] (b) {\texttt{b}\\90};
\node[funbox,right=20mm of a,yshift=-7mm] (f) {\texttt{add(a,b)}\\\texttt{return a+b}};
\node[varbox,right=20mm of f] (r) {\texttt{sum}\\170};
\draw[->] (a.east)--(f.west);
\draw[->] (b.east)--(f.west);
\draw[->] (f.east)--node[above]{return}(r.west);
\end{tikzpicture}
\end{center}

``` python
sum = add(a, b)
```

---

# Think: How Do We Swap?

Python can swap directly:

``` python
a, b = b, a
```

Example:

``` python
a = 10
b = 20
a, b = b, a
print(a, b)
```

``` text
20 10
```

How should a function return the changed values?

---

# Calling `swap()`

\begin{center}
\begin{tikzpicture}[
  >=Latex,
  node distance=8mm and 14mm,
  varbox/.style={draw,minimum width=18mm,minimum height=9mm,align=center},
  funbox/.style={draw,rounded corners,minimum width=40mm,minimum height=21mm,align=center},
  every node/.style={font=\small}
]
\node[varbox] (a1) {\texttt{a}\\80};
\node[varbox,below=of a1] (b1) {\texttt{b}\\90};
\node[funbox,right=19mm of a1,yshift=-7mm] (f)
{\texttt{swap(a,b)}\\\texttt{a,b = b,a}\\\texttt{return a,b}};
\node[varbox,right=20mm of f,yshift=6mm] (a2) {\texttt{a}\\90};
\node[varbox,below=of a2] (b2) {\texttt{b}\\80};
\draw[->] (a1.east)--(f.west);
\draw[->] (b1.east)--(f.west);
\draw[->] (f.east)--(a2.west);
\draw[->] (f.east)--(b2.west);
\end{tikzpicture}
\end{center}

``` python
a, b = swap(a, b)
```

The caller must store the returned values.

---

# Function-Call Example {.shrink}

``` python
def add(a, b):
    return a + b

def swap(a, b):
    return b, a

a = int(input("Enter integer 1: "))
b = int(input("Enter integer 2: "))

sum = add(a, b)
average = sum / 2

print("Sum:", sum)
print("Average:", average)

a, b = swap(a, b)
print("Swapped:", a, b)
```

---

# Functions Are Objects

In Python, a function is an object, just like an `int` or `str`.

```python
def add(a, b):
    return a + b
```

When Python executes `def`, it:
1. creates a function object and
2. bind the name `add` to that object

\begin{center}
\begin{tikzpicture}[
  >=Latex,
  node distance=18mm,
  varname/.style={draw,rounded corners, fill=blue!32, minimum width=18mm,minimum height=9mm},
  objbox/.style={draw,minimum width=40mm,minimum height=16mm,align=center},
  every node/.style={font=\small}
]
\node[varname] (add) {\texttt{add}};
\node[objbox,right=of add] (obj) {function object\\\texttt{def add(a,b): ...}};
\draw[->,thick] (add.east)--node[above]{reference}(obj.west);
\end{tikzpicture}
\end{center}

---

# Functions Are Objects (cont'd)

``` python
def add(a, b):
    return a + b
another_name = add
print(another_name(3, 5))
```

`another_name = add` does not copy the function object.
It simply makes `another_name` refer to the same function object.

\begin{center}
\begin{tikzpicture}[
  >=Latex,
  node distance=18mm,
  varname/.style={draw,rounded corners, fill=blue!32, minimum width=18mm,minimum height=9mm},
  objbox/.style={draw,minimum width=40mm,minimum height=16mm,align=center},
  every node/.style={font=\small}
]
\node[varname] (add) {\texttt{add}};
\node[objbox,right=of add] (obj) {function object\\\texttt{def add(a,b): ...}};
\draw[->,thick] (add.east)--node[above]{reference}(obj.west);
\node[varname,below=4mm of add] (another) {\texttt{another\_name}};
\draw[->,thick] (another.east)--(obj.south west);
\end{tikzpicture}
\end{center}

A function name is a variable that refers to a function object.


---

# `return` {.shrink}

`return` does two things:

1. **Stops** the current function
2. **Sends a value** back to the place where the function was called

``` python
def add(a, b):
    return a + b

result = add(3, 5)
```

Here, the call `add(3, 5)` evaluates to `8`, so this is effectively:

``` python
result = 8
```

A function can also return multiple values:

``` python
def swap(a, b):
    return b, a
```

Python packs them into a tuple, which can be unpacked with `a, b = swap(a, b)`.

---

# Mutable vs. Immutable Arguments

When an argument is passed to a function, the parameter refers to the
**same object** as the caller's argument.

What happens next depends on the object:

- **Immutable:** numbers, strings, tuples cannot be changed in place
- **Mutable:** lists, dictionaries, sets can be changed in place

Therefore:

- **Rebinding** a parameter to another object affects only the local name
- **Mutating** a shared mutable object can be visible after the function returns

This is why a function can modify the contents of a list without returning it.

---

# Immutable Argument Example {.shrink}

``` python
def increment(x):
    x = x + 1
    print("Inside:", x)

n = 10
increment(n)
print("Outside:", n)
```

``` text
Inside: 11
Outside: 10
```

Initially, `x` and `n` refer to the same integer object, `10`.

But integers are **immutable**: `x = x + 1` creates (or refers to) a new integer
object and rebinds the local name `x`. It does **not** change what `n` refers to.

---

# Mutable Argument Example {.shrink}

``` python
def spam(eggs):
    eggs.append(1)
    eggs = [2, 3]
    print(eggs)

ham = [0]
spam(ham)
print(ham)
```

``` text
[2, 3]
[0, 1]
```

`append()` mutates the shared list.

`eggs = [2, 3]` only rebinds the local name.

---

# Lambda Functions

A **lambda function** is a small function written as a single expression.

General form:

``` text
lambda parameters: expression
```

For example:

``` python
lambda a, b: a + b
```

- `lambda` starts the function definition
- `a, b` are parameters
- `a + b` is the expression whose value is returned
- No `def`, function name, or explicit `return` is required

A lambda expression creates a **function object**, just like `def`.

---

# Lambda vs. `def`

These two functions behave similarly:

``` python
def add(a, b):
    return a + b
```

``` python
add = lambda a, b: a + b
```

``` python
print(add(3, 5))    # 8
```

The important difference is that a lambda is restricted to **one expression**.
It is most useful when a short function is needed temporarily.

---

# Why Use a Lambda Function?

Functions can be passed to other functions as arguments.

Suppose we want to sort names by their length:

``` python
def name_length(name):
    return len(name)

names = ['John', 'Alice', 'Peter', 'Bob']
sorted_names = sorted(names, key=name_length)
```

Here, `sorted()` receives the function object `name_length` through `key`.
It calls that function for each item to determine its sorting key.

For a function this small, defining a separate name may be unnecessary.

---

# Lambda Example: Sorting {.shrink}

We can provide the function directly with `lambda`:

``` python
names = ['John', 'Alice', 'Peter', 'Bob']
sorted_names = sorted(
    names,
    key=lambda x: len(x)
)
print(sorted_names)
```

``` text
['Bob', 'John', 'Alice', 'Peter']
```

For each name, `lambda x: len(x)` computes the value used for sorting:

| `x` | key |
|---|---:|
| `'John'` | 4 |
| `'Alice'` | 5 |
| `'Peter'` | 5 |
| `'Bob'` | 3 |

---

# Lambda: When to Use It

Use a lambda when the function is:

- **short** -- usually one simple expression
- **used briefly** -- often as an argument to another function
- clearer without introducing another function name

``` python
numbers = [3, -1, -5, 2]
print(sorted(numbers, key=lambda x: abs(x)))
```

``` text
[-1, 2, 3, -5]
```

For longer or more complicated logic, prefer a regular `def` function.

---

# Extra Practice: Distance Conversion

Write a function `km_to_miles(km)`.

$$
1 \text{ km} = 0.621371 \text{ miles}
$$

Example:

``` text
Distance in km: 10
Distance in miles: 6.21
```

Keep input/output separate from the conversion function.

---

# Extra Practice: Return Multiple Values

Write `min_max(a, b)` that returns the smaller and larger values in that order.

``` python
small, large = min_max(20, 10)
print(small, large)
```

``` text
10 20
```

---

# Extra Practice: Predict the Output

What does this program print? Explain why.

``` python
def change(x):
    x = x * 2
    return x

n = 5
change(n)
print(n)
```

Then change the last two lines so that `n` becomes `10`.

---

# Extra Practice: Mutable or Immutable?

Predict the output:

``` python
def update(values):
    values.append(30)

numbers = [10, 20]
update(numbers)
print(numbers)
```

Then answer:

1. Do `values` and `numbers` initially refer to the same object?
2. Does `append()` rebind `values` or mutate the object?
3. What would change if the function used `values = [30]` instead?

---

# Extra Practice: Functions Are Objects

Predict the output:

``` python
def square(x):
    return x * x

f = square
print(f(4))
print(square is f)
```

Explain what `f = square` does.

Does `print(f(4))` call `square()`?

---

# Extra Practice: Rewrite with `lambda`

Rewrite the following using a lambda function:

``` python
def double(x):
    return x * 2
```

Then use your lambda to produce:

``` text
14
```

when the input is `7`.

---

# Summary

Today we covered:

- Function concepts and reuse
- Definition and calls
- Parameters and arguments
- Return values
- `add()` and `swap()`
- Functions as objects
- Mutable vs. immutable arguments
- Lambda functions

Next: **scope rules and modules**



