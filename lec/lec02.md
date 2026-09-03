---
subtitle: "- Lec 02: A Tour of Python Basics"
---

# A Tour of Python Basics {.shrink}

Today is a **guided tour** of the Python language.

Our goal is to see the major building blocks of Python programs before studying each one in depth.

We will preview:

- Hello, World!
- Variables and types
- Lists
- Operators
- Strings
- Conditions
- Loops
- Functions
- Classes and objects

Do not worry about memorizing the syntax today.

**Focus on recognizing the ideas and how they fit together.**

We will revisit each concept carefully throughout the semester.

---

# Hello, World!

To print text:

``` python
print("This line will be printed.")
print("Hello, World!")
print("Hello Python!")
```

`print()` displays values as program output.

---

# Indentation Matters

Python uses **indentation** to define blocks of code.

``` python
x = 1

if x == 1:
    print("x is 1.")
    print(x)
```

The indentation is part of the program structure.
Unlike languages such as C or C++,
Python does not use `{` and `}` to delimit blocks.

---

# Live Coding: Hello, World!

I will create a new Python file:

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

---

# Variables and Types: Numbers

Python supports several numeric types.

Two important ones are:

- **Integer (`int`)**
  - `10`, `-3`, `42`
- **Floating-point (`float`)**
  - `7.0`, `3.14`, `-0.5`

``` python
myint = 10
myfloat = 7.0

print(myint)
print(myfloat)
```

---

# Converting Numeric Types

We can explicitly convert between types.

``` python
myfloat = float(7)
print(myfloat)       # 7.0

myint = int(myfloat)
print(myint)         # 7
```

We will study numbers and numeric computation in detail later.

---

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

message = 'What if I do 'this'?'
print(message)
```

---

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

The meaning of an operator such as `+` depends on the **types of its operands**.

---

# Live Coding: Variables

Let's write a program that stores:

- Your name
- Your age
- Your favorite number

Then print them.

Finally, calculate your **favorite number + age**.

Q) What type does each variable have? How can you check?

---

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

---

# Lists Can Hold Different Types

``` python
mylist = [1, "POSTECH", 9.0, "CSE"]

print(mylist)
print(mylist[1])
```

A Python list can contain values of different types.

Later, we will also see that lists are **mutable**: their contents can change.

---

# Iterating Over a List

We can process each item in a list:

``` python
mylist = [1, 2, 3]

for x in mylist:
    print(x)
```

You do not need to understand `for` completely yet.

We will study loops later.

---

# Live Coding: Lists {.shrink}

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

**Predict first:** What will each `print()` display?

---

# Basic Arithmetic Operators

Python supports familiar arithmetic operators. Operator precedence works much like ordinary arithmetic:

``` python
number = 1 + 2 * 3 / 4.0
print(number)

remainder = 11 % 3
print(remainder)

squared = 7 ** 2
print(squared)    # 49
```

`%` computes the **remainder**; `**` is **exponentiation**.

---

# Operators with Lists

`+` can concatenate lists:

``` python
even_numbers = [2, 4, 6, 8]
odd_numbers = [1, 3, 5, 7]

all_numbers = odd_numbers + even_numbers
print(all_numbers)
```

Again, the same operator can behave differently for different types.

---

# String Methods {.shrink}

``` python
astring = "Hello world!"

print(len(astring))              # 12
print(astring.index("w"))        # 6
print(astring.count("l"))        # 3
print(astring.upper())
print(astring.lower())
print(astring.startswith("Hello"))  # True
```

- `len()` --- number of characters
- `.index()` --- position of a substring
- `.count()` --- number of occurrences

Strings provide many more built-in operations.
Notice that `len()` is a function,
while `.upper()` and `.count()` are **methods** called on a string object.

---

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

The `stop` position is **not included**.

---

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

---

# Conditions

A **condition** evaluates to either `True` or `False`.

``` python
x = 2

print(x == 2)  # True
print(x == 3)  # False
print(x < 3)   # True
```

These Boolean values allow programs to choose what to do next.

---

# Boolean Operators

Conditions can be combined using `and`, `or`, and `not`.

``` python
name = "John"
age = 23

if name == "John" and age == 23:
    print("Your name is John, and you are also 23 years old.")

if name == "John" or name == "Rick":
    print("Your name is either John or Rick.")

print(not False)  # True
```

---

# The `in` Operator

`in` checks whether a value exists in a container:

``` python
name = "John"

if name in ["John", "Rick"]:
    print("Your name is either John or Rick.")
```

This is especially useful with strings, lists, and other collections.

---

# `if` and `else`

``` python
x = 2

if x == 2:
    print("x equals two!")
else:
    print("x does not equal two.")
```

Only one of these two branches executes.

---

# `==` vs. `is`

These operators ask different questions.

``` python
x = [1, 2, 3]
y = [1, 2, 3]

print(x == y)  # same values?
print(x is y)  # same object?
```
**Predict first:** What will the two lines print?

For now:

- `==` compares **values**
- `is` compares **object identity**

---

# Live Coding: A Simple Decision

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

---

# The `for` Loop

A `for` loop iterates over a sequence.

``` python
primes = [2, 3, 5, 7]

for prime in primes:
    print(prime)
```

The indented statement executes once for each value.

---

# `range()`

`range()` represents a sequence of integers commonly used for counting in loops.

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

---

# The `while` Loop

A `while` loop repeats while a condition remains true.

``` python
count = 0

while count < 5:
    print(count)
    count += 1
```

Something in the loop should eventually make the condition false---otherwise the loop may never stop.

---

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

---

# Live Coding: Loop

Let's predict the output first:

``` python
for i in range(1, 6):
    print(i * i)
```

Then run it.

Modify the program so that it prints the squares from `1` through `10`.

---

# Functions

A **function** gives a name to a reusable piece of computation.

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

---

# Functions Can Return Values

``` python
def sum_two_numbers(a, b):
    return a + b

x = sum_two_numbers(1, 2)
print(x)
```

Functions help us:

- Decompose problems
- Reuse code
- Give meaningful names to operations

---

# Classes and Objects

A **class** defines a new kind of object: the data it can hold and the operations it can perform.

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

---

# Object Variables

Different objects created from the same class can have different attribute values.

``` python
class MyClass:
    variable = "POSTECH"

myobjectx = MyClass()
myobjecty = MyClass()

myobjecty.variable = "CSED101"

print(myobjectx.variable)
print(myobjecty.variable)
```

---

# Object Functions

A **method** is a function associated with an object.

``` python
class MyClass:
    def function(self):
        print("This is a message inside the class.")

myobjectx = MyClass()
myobjectx.function()
```

Classes and objects will get an entire lecture later in the course.

---

# What Did We Just See?

In today's lecture, we previewed many of the building blocks of Python programs.

You are **not expected to master all of this today**---the rest of the course will unpack these ideas one by one.

## Let's put a few of them together.

---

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

- What values are stored in `numbers`?
- What does `total` represent?
- How many times does the loop run?
- What is printed at the end?

---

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

**Try it yourself first.** Use AI only after you have made an attempt and can explain what you tried.

---

# Today

We previewed:

- Printing and indentation
- Variables and basic types
- Lists
- Operators
- String operations
- Conditions
- Loops
- Functions
- Classes and objects

These concepts form much of the basic vocabulary of Python programming.

**Next, we will start learning them systematically.**

---

# References

For further reading:

- Python Tutorial --- official introduction to the language
- Python Standard Library documentation --- reference for built-in functionality
- Course textbook and lecture materials

