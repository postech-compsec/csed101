---
subtitle: "- Lec 03: Variables and Types"
---

# Variables and Types

Today we take a closer look at something you already used in Lecture 02:
**variables**.

We will cover:

- What a variable actually is
- Python's basic data types
- Dynamic typing
- Mutable vs. immutable objects
- Shallow copy vs. deep copy

---

# What Is a Variable?

A **variable** is a name attached to a value stored in memory.

``` python
x = 10
```

In Python, you do not declare a type before using a variable.

- Assigning a value is enough to create the variable
- The variable's type is decided by the value itself

---

# Naming Variables

A variable name is an **identifier**.

- Must start with a letter or underscore (`_`)
- Can contain letters, digits, and underscores
- Is case-sensitive (`score` and `Score` are different)
- Cannot be a reserved word (like `if`, `for`, `class`)

``` python
score = 90
student_name = "Alice"
_temp = 0
```

---

# Basic Data Types

- **Integer (`int`)** --- whole numbers
  - `10`, `-5`, `0`
- **Floating-point (`float`)** --- numbers with a decimal point
  - `3.14`, `-2.5`, `0.0`
- **String (`str`)** --- a sequence of characters
  - `"Hello"`, `'Python'`, `"123"`

---

# More Data Types: A Preview

Python also has built-in types for storing **many values together**:

- **List** --- `[1, 2, 3]`
- **Tuple** --- like a list, but cannot be changed
- **Dictionary** --- key-value pairs, `{"name": "John", "age": 25}`
- **Set** --- a collection with no duplicate elements

You do **not** need to master these yet --- we will cover them in
detail in a later lecture.

---

# Variables in C

C is **statically typed**: every variable must be declared with a
type.

``` c
// C
#include <stdio.h>

int main(void) {
    int a = 10, b = 20, sum = 0;
    sum = a + b;
    printf("%d + %d = %d\n", a, b, sum);
    return 0;
}
```

``` text
10 + 20 = 30
```

---

# Variables in Python

Python is **dynamically typed**: no type declaration needed.

``` python
# Python
a = 10
b = 20
sum = a + b
print(a, "+", b, "=", sum)
```

``` text
10 + 20 = 30
```

Same result, far less ceremony.

---

# Dynamic Typing

A Python variable's type is decided **at runtime**, by whatever value
is currently assigned to it.

``` python
a = 1
print(type(a))          # <class 'int'>

a = 1.5
print(type(a))          # <class 'float'>

a = "hello world!"
print(type(a))          # <class 'str'>
```

The same name `a` can point to values of different types over time.

---

# A Variable Is a Reference

A Python variable does not hold a value directly --- it **refers to**
an object that holds the value.

``` text
a  →  1
b  →  1

c  →  2
```

Here, `a` and `b` refer to the same value; `c` refers to a different
one.

---

# Reassigning a Variable

A variable's type can change freely as it is reassigned.

``` python
>>> a = 10
>>> type(a)
<class 'int'>
>>> a = 10.5
>>> type(a)
<class 'float'>
```

A variable can also store the value of another variable:

``` python
>>> width = 10
>>> height = 20
>>> area = width * height
>>> print(area)
200
```

---

# Strings and Floats

``` python
>>> greeting = "Hello, Python!"
>>> print(greeting)
Hello, Python!
>>> pi = 3.141592
>>> print(pi)
3.141592
```

---

# Code It Yourself: Swap Two Variables {.shrink}

Write a program that swaps the values of `a` and `b`.

**Predict the output first** --- does this program work?

``` python
a = 10   # (1)
b = 20   # (2)
a = b    # (3)
b = a    # (4)
```

Then run it and check your prediction.

---

# Why the Naive Swap Fails

``` python
a = 10   # (1)
b = 20   # (2)
a = b    # (3)  a now refers to 20 -- the original 10 is lost
b = a    # (4)  b is set to a's *current* value, 20
```

By line (4), `a` already lost its original value of `10`.

Both `a` and `b` end up equal to `20`.

---

# Fixing the Swap

**Solution 1: use a temporary variable**

``` python
a = 10
b = 20
print(a, b)   # 10 20

temp = a
a = b
b = temp
print(a, b)   # 20 10
```

---

# Fixing the Swap: The Python Way

**Solution 2: Python can swap in a single line**

``` python
>>> a = 10
>>> b = 20
>>> a, b = b, a
>>> print(a, b)
20 10
```

Python evaluates the right-hand side first, then assigns both names at
once --- no temporary variable needed.

---

# Mutable vs. Immutable

Every Python object is either **mutable** (can be changed after
creation) or **immutable** (cannot).

- **Immutable:** `int`, `float`, `bool`, `str`, `tuple`
- **Mutable:** `list`, `dict`, `set`

This distinction matters once two variables can refer to the *same*
object.

---

# Immutable Objects

Reassigning an immutable variable does not change the original value
--- it points the name at a **new** object instead.

``` python
x = 5
print(x)   # 5

x = 10
print(x)   # 10
```

``` text
x  →  5     (before)
x  →  10    (after --- a new object; the old 5 is simply unused now)
```

---

# Mutable Objects

A mutable object **can** be changed in place, without creating a new
object.

``` python
my_list = [1, 2, 3]
print(my_list)        # [1, 2, 3]

my_list.append(4)
print(my_list)        # [1, 2, 3, 4]

my_list[0] = 0
print(my_list)        # [0, 2, 3, 4]
```

---

# Two Names, One Object

If two variables refer to the **same** mutable object, a change made
through either name is visible through both.

``` python
list1 = [1, 2, 3]
list2 = list1          # list2 refers to the SAME list

list2.append(4)
print(list1)            # [1, 2, 3, 4]
print(list2)            # [1, 2, 3, 4]
```

`list2 = list1` did **not** create a copy.

---

# Copying a Mutable Object

To get an independent copy of a mutable object, use the **`copy`**
module's `deepcopy()`.

``` python
import copy

a = [1, 2, 3]
b = copy.deepcopy(a)   # an independent copy

a[0] = 4
print(a)   # [4, 2, 3]
print(b)   # [1, 2, 3]  -- unaffected
```

Compare this with plain assignment (`b = a`), which shares the same
object instead of copying it.

---

# Today

We covered:

- Variables as named references to objects
- Basic types: `int`, `float`, `str` (plus a preview of list, tuple,
  dict, set)
- Dynamic typing
- Mutable vs. immutable objects
- Copying mutable objects with `copy.deepcopy()`

Next: **operators and expressions**.
