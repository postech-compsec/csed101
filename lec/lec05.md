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

A **function** is a named collection of statements that performs a specific task.

- Define once, call many times
- Receive data through **parameters**
- Send results back through **return values**

``` python
def add(a, b):
    return a + b
```

---

# Why Functions?

Functions help us solve problems by decomposition.

Benefits:

- Easier to read and understand
- Reusable
- Less duplicated code
- Easier to test and maintain

---

# Defining and Calling a Function

Define a function named `function_name`:
``` python
def function_name(parameter1, parameter2):
    # function body
    return value
```
Note: The function body must be indented.

Call the function with:

``` python
function_name(argument1, argument2)
```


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

- `name`: **parameter**
- `"Ponix"`: **argument**
- `greeting`: returned value

---

# Parameters and Return Values

No input and no explicit return value:

``` python
def say():
    print("hello")
```

No input but a return value:

``` python
def say():
    return "hello"
```

A function with no explicit return value returns `None`.

---

# Example: `power()`

Write a function that returns $x^y$.

``` python
def power(x, y):
    return x ** y

print(power(10, 2))
```

``` text
100
```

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

Python executes statements from top to bottom.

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

When `main()` is called, `power()` has already been defined.

---

# Back to Score Processing

``` python
def add(a, b):
    return a + b

def swap(a, b):
    return b, a
```

Then:

``` python
sum = add(80, 90)
a, b = swap(80, 90)
```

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

\begin{center}
\begin{tikzpicture}[
  >=Latex,
  node distance=18mm,
  varname/.style={draw,rounded corners,minimum width=18mm,minimum height=9mm},
  objbox/.style={draw,minimum width=40mm,minimum height=16mm,align=center},
  every node/.style={font=\small}
]
\node[varname] (add) {\texttt{add}};
\node[objbox,right=of add] (obj) {function object\\\texttt{def add(a,b): ...}};
\draw[->,thick] (add.east)--node[above]{reference}(obj.west);
\node[varname,below=10mm of add] (another) {\texttt{another\_name}};
\draw[->,thick] (another.east)--(obj.south west);
\end{tikzpicture}
\end{center}

``` python
another_name = add
print(another_name(3, 5))
```

---

# `return`

`return`:

- terminates the function
- returns control to the caller
- can return any object

``` python
def add(a, b):
    return a + b
```

Multiple values:

``` python
def swap(a, b):
    return b, a
```

Python packs them into a tuple.

---

# Mutable vs. Immutable Arguments

Python passes references to objects.

**Immutable:** numbers, strings, tuples

**Mutable:** lists, dictionaries, sets

Rebinding a parameter does not change the caller's variable.

Mutating a shared mutable object can affect the caller.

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

A **lambda** is an anonymous function written as one expression.

``` python
sum_func = lambda a, b: a + b

print(sum_func(3, 5))
```

``` text
8
```

General form:

``` text
lambda parameters: expression
```

---

# Lambda Example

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

