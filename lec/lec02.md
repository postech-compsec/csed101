---
subtitle: "- Lec 02: A Tour of Python Basics"
---

# Python: Learn the Basics

Today is a **guided tour** of Python.

We will preview:

-   Hello, World!
-   Variables and types
-   Lists
-   Operators
-   Strings
-   Conditions
-   Loops
-   Functions
-   Classes and objects

Do not worry about memorizing everything today.

**We will revisit these concepts carefully throughout the semester.**

------------------------------------------------------------------------

# Hello, World!

To print text:

``` python
print("This line will be printed.")
print("Hello World!")
print("Hello Python!")
```

`print()` displays a value on the screen.

------------------------------------------------------------------------

# Indentation Matters

Python uses **indentation** to define blocks of code.

``` python
x = 1

if x == 1:
    print("x is 1.")
    print(x)
```

Unlike languages such as C or C++, Python does not use `{ ... }` for
blocks.

------------------------------------------------------------------------

# Live Coding: Hello, World!

Create a new Python file:

``` python
print("Hello, World!")
print("Welcome to CSED101!")
```

Then:

1.  Run it
2.  Change the message
3.  Add another `print()`
4.  Intentionally introduce a typo
5.  Read the error and fix it

------------------------------------------------------------------------

# Variables and Types: Numbers

Python supports several numeric types.

Two important ones are:

-   **Integer (`int`)**
    -   `10`, `-3`, `42`
-   **Floating-point (`float`)**
    -   `7.0`, `3.14`, `-0.5`

``` python
myint = 10
myfloat = 7.0

print(myint)
print(myfloat)
```

------------------------------------------------------------------------

# Converting Numeric Types

We can explicitly convert between types.

``` python
myfloat = float(7)
print(myfloat)       # 7.0

myint = int(myfloat)
print(myint)         # 7
```

We will study numbers and numeric computation in detail later.

------------------------------------------------------------------------

# Variables and Types: Strings

A **string** represents text.

Strings can use single or double quotes:

``` python
mystring = 'hello C'
print(mystring)

mystring = "hello Python"
print(mystring)

message = "Don't worry about apostrophes"
print(message)
```

------------------------------------------------------------------------

# Combining Values

Numbers can be added:

``` python
one = 1
two = 2
three = one + two

print(three)
```

Strings can also be combined:

``` python
hello = "hello"
world = "world"

helloworld = hello + " " + world
print(helloworld)
```

The meaning of an operator can depend on the type of its operands.

------------------------------------------------------------------------

# Code It Yourself: Variables

Write a program that stores:

-   Your name
-   Your age
-   Your favorite number

Then print them.

Finally, calculate:

``` text
favorite number + age
```

What type does each variable have?

------------------------------------------------------------------------

# Lists

A **list** stores a sequence of values.

``` python
mylist = []

mylist.append(1)
mylist.append(2)
mylist.append(3)

print(mylist[0])
print(mylist[1])
print(mylist[2])
```

Python list indices start at **0**.

------------------------------------------------------------------------

# Lists Can Hold Different Types

``` python
mylist = [1, "POSTECH", 9.0, "CSE"]

print(mylist)
print(mylist[1])
```

A Python list can contain values of different types.

------------------------------------------------------------------------

# Iterating Over a List

We can process each item in a list:

``` python
mylist = [1, 2, 3]

for x in mylist:
    print(x)
```

You do not need to understand `for` completely yet.

We will study loops later.

------------------------------------------------------------------------

# List Practice

``` python
numbers = []
strings = []
names = ["John", "Eric", "Jessica"]

numbers.append(1)
numbers.append(2)
numbers.append(3)

strings.append("hello")
strings.append("world")

second_name = names[1]

print(numbers)
print(strings)
print(second_name)
```

What will each `print()` display?

------------------------------------------------------------------------

# Basic Arithmetic Operators

Python supports familiar arithmetic operators:

``` python
number = 1 + 2 * 3 / 4.0
print(number)

remainder = 11 % 3
print(remainder)
```

`%` computes the **remainder**.

------------------------------------------------------------------------

# Exponentiation

Python uses `**` for exponentiation.

``` python
squared = 7 ** 2
cubed = 2 ** 3

print(squared)   # 49
print(cubed)     # 8
```

------------------------------------------------------------------------

# Operators with Strings

`+` can concatenate strings:

``` python
helloworld = "hello" + " " + "world"
print(helloworld)
```

Result:

``` text
hello world
```

------------------------------------------------------------------------

# Operators with Lists

`+` can concatenate lists:

``` python
even_numbers = [2, 4, 6, 8]
odd_numbers = [1, 3, 5, 7]

all_numbers = odd_numbers + even_numbers
print(all_numbers)
```

Again, the same operator can behave differently for different types.

------------------------------------------------------------------------

# Basic String Operations

``` python
astring = "Hello world!"

print(len(astring))
print(astring.index("w"))
print(astring.count("l"))
```

Useful operations include:

-   `len()` --- number of characters
-   `.index()` --- position of a substring
-   `.count()` --- number of occurrences

------------------------------------------------------------------------

# String Slicing

We can extract part of a string using **slicing**:

``` python
astring = "0123456789"

print(astring[3:6])    # 345
print(astring[3:7:2])  # 35
print(astring[2:9:3])  # 258
```

General form:

``` text
[start : stop : step]
```

------------------------------------------------------------------------

# More String Operations

``` python
astring = "Hello world!"

print(astring.upper())
print(astring.lower())

print(astring.startswith("Hello"))
print(astring.endswith("Python"))
```

Strings provide many built-in operations.

------------------------------------------------------------------------

# Splitting a String

``` python
astring = "Hello world!"
words = astring.split(" ")

print(astring)
print(words)
```

Result:

``` text
Hello world!
['Hello', 'world!']
```

------------------------------------------------------------------------

# Conditions

A **condition** evaluates to either `True` or `False`.

``` python
x = 2

print(x == 2)  # True
print(x == 3)  # False
print(x < 3)   # True
```

These Boolean values allow programs to make decisions.

------------------------------------------------------------------------

# Boolean Operators

Conditions can be combined using `and` and `or`.

``` python
name = "John"
age = 23

if name == "John" and age == 23:
    print("Your name is John, and you are also 23 years old.")

if name == "John" or name == "Rick":
    print("Your name is either John or Rick.")
```

------------------------------------------------------------------------

# The `in` Operator

`in` checks whether a value exists in a container:

``` python
name = "John"

if name in ["John", "Rick"]:
    print("Your name is either John or Rick.")
```

This is especially useful with strings, lists, and other collections.

------------------------------------------------------------------------

# `if` and `else`

``` python
x = 2

if x == 2:
    print("x equals two!")
else:
    print("x does not equal two.")
```

Only one of these two branches executes.

------------------------------------------------------------------------

# `==` vs. `is`

These operators ask different questions.

``` python
x = [1, 2, 3]
y = [1, 2, 3]

print(x == y)  # same values?
print(x is y)  # same object?
```

For now:

-   `==` compares **values**
-   `is` compares **object identity**

------------------------------------------------------------------------

# The `not` Operator

`not` reverses a Boolean value:

``` python
print(not False)             # True
print((not False) == False)  # False
```

------------------------------------------------------------------------

# Code It Yourself: A Simple Decision

Write a program:

``` python
score = 85
```

If `score` is at least 80, print:

``` text
Pass
```

Otherwise print:

``` text
Try again
```

Then test several different scores.

------------------------------------------------------------------------

# The `for` Loop

A `for` loop iterates over a sequence.

``` python
primes = [2, 3, 5, 7]

for prime in primes:
    print(prime)
```

The indented statement executes once for each value.

------------------------------------------------------------------------

# `range()`

`range()` generates a sequence of integers.

``` python
for x in range(5):
    print(x)
```

prints `0` through `4`.

We can also specify a start and step:

``` python
for x in range(3, 8, 2):
    print(x)
```

------------------------------------------------------------------------

# The `while` Loop

A `while` loop repeats while a condition remains true.

``` python
count = 0

while count < 5:
    print(count)
    count += 1
```

The program must eventually make the condition false---or the loop may
never stop.

------------------------------------------------------------------------

# `break` and `continue`

`break` exits a loop:

``` python
count = 0

while True:
    print(count)
    count += 1

    if count >= 5:
        break
```

`continue` skips to the next iteration:

``` python
for x in range(10):
    if x % 2 == 0:
        continue
    print(x)
```

------------------------------------------------------------------------

# Loop `else`

Python allows an `else` clause on loops.

``` python
count = 0

while count < 5:
    print(count)
    count += 1
else:
    print("count value reached", count)
```

The `else` runs when the loop ends normally.

If the loop exits through `break`, the `else` is skipped.

This is a Python-specific feature that we will revisit later.

------------------------------------------------------------------------

# Code It Yourself: Loop

Predict the output first:

``` python
for i in range(1, 6):
    print(i * i)
```

Then run it.

Modify the program so that it prints the squares from `1` through `10`.

------------------------------------------------------------------------

# Functions

A **function** packages a reusable operation.

``` python
def my_function():
    print("Hello From My Function!")

my_function()
```

A function may take arguments:

``` python
def greet(username, greeting):
    print("Hello,", username, greeting)

greet("John", "Have a great year!")
```

------------------------------------------------------------------------

# Functions Can Return Values

``` python
def sum_two_numbers(a, b):
    return a + b

x = sum_two_numbers(1, 2)
print(x)
```

Functions help us:

-   Decompose problems
-   Reuse code
-   Give meaningful names to operations

------------------------------------------------------------------------

# Classes and Objects

A **class** is a template for creating objects.

``` python
class MyClass:
    variable = "POSTECH"

    def function(self):
        print("This is a message inside the class.")
```

Create objects:

``` python
myobjectx = MyClass()
myobjecty = MyClass()
```

------------------------------------------------------------------------

# Object Variables

Objects created from the same class can hold different values.

``` python
class MyClass:
    variable = "POSTECH"

myobjectx = MyClass()
myobjecty = MyClass()

myobjecty.variable = "CSED101"

print(myobjectx.variable)
print(myobjecty.variable)
```

------------------------------------------------------------------------

# Object Functions

Methods are functions associated with objects.

``` python
class MyClass:
    def function(self):
        print("This is a message inside the class.")

myobjectx = MyClass()
myobjectx.function()
```

Classes and objects will get an entire lecture later in the course.

------------------------------------------------------------------------

# What Did We Just See?

In one lecture, we previewed a large part of Python:

``` text
values
  ↓
variables
  ↓
operators
  ↓
conditions
  ↓
loops
  ↓
functions
  ↓
classes and objects
```

You are **not expected to master all of this today**.

The rest of the course will unpack these ideas one by one.

------------------------------------------------------------------------

# Live Coding: Put the Pieces Together

Let's build a tiny program:

``` python
numbers = [10, 20, 30, 40]

total = 0

for number in numbers:
    total = total + number

print("Total:", total)
```

Questions:

-   What values are stored in `numbers`?
-   What does `total` represent?
-   How many times does the loop run?
-   What is printed at the end?

------------------------------------------------------------------------

# Code It Yourself

Modify the program:

``` python
numbers = [10, 20, 30, 40]
```

so that it also prints the **average**.

Expected output:

``` text
Total: 100
Average: 25.0
```

Try it before asking AI.

------------------------------------------------------------------------

# Today

We previewed:

-   Printing and indentation
-   Variables and basic types
-   Lists
-   Operators
-   String operations
-   Conditions
-   Loops
-   Functions
-   Classes and objects

These concepts are the vocabulary of Python programming.

**Next, we start learning them systematically.**

------------------------------------------------------------------------

# References

The original tutorial lecture points to:

-   Python documentation
-   LearnPython.org
-   Python tutorial
-   DataCamp
-   WikiDocs
-   *Learning Python*
-   *Fluent Python*
-   *High Performance Python*
