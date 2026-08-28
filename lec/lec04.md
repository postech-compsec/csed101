---
subtitle: "- Lec 04: Input and Output"
---

# Console Input and Output

Today we'll cover:

- Reading input with `input()`
- Displaying output with `print()`
- Formatting output
- A first look at lists

**Don't worry about memorizing every detail today** --- we'll get
plenty of practice.

---

# `input()` and `print()`

``` python
name = input("What is your name? ")
print("Nice to meet you, " + name + "!")
```

``` text
What is your name? Alice
Nice to meet you, Alice!
```

---

# `input()` Returns a String

``` python
x = input("Enter the first number: ")
y = input("Enter the second number: ")
total = x + y
print("The total is", total)
```

``` text
Enter the first number: 10
Enter the second number: 20
The total is 1020
```

`input()` always returns a **string**, and `+` concatenates the two
strings instead of adding numbers.

---

# Fixing It with `int()`

``` python
x = int(input("Enter the first number: "))
y = int(input("Enter the second number: "))
total = x + y
print("The total is", total)
```

``` text
Enter the first number: 10
Enter the second number: 20
The total is 30
```

Wrapping the input in `int()` converts the string to a number before
adding.

---

# Code It Yourself

Write a program that:

1.  Asks for the user's name and prints "Nice to meet you, `<name>`!"
2.  Asks for the user's age and prints what their age will be in 10
    years

---

# Live Coding: A Simple Calculator {.shrink}

``` python
a = int(input("Enter the first number: "))
b = int(input("Enter the second number: "))

print(a, "+", b, "=", a + b)
print(a, "-", b, "=", a - b)
print(a, "*", b, "=", a * b)
print(a, "/", b, "=", a / b)
```

``` text
Enter the first number: 10
Enter the second number: 20
10 + 20 = 30
10 - 20 = -10
10 * 20 = 200
10 / 20 = 0.5
```

`print()` accepts several values separated by commas, and joins them
with spaces automatically.

---

# Formatting Output with `%`

``` python
print("Hello!")             # Hello!
print("%d" % 100)           # 100
print("%d" % (100 + 100))   # 200
```

A `%` placeholder is replaced by the value that follows the string.

- The number of `%` placeholders must match the number of values
- `%d` displays an **integer** --- a float gets truncated:

``` python
print("%d / %d = %.1f" % (100, 200, 0.5))
# 100 / 200 = 0.5
```

---

# Format Specifiers

| Specifier | Example values | Meaning |
|---|---|---|
| `%d`, `%x`, `%o` | `10`, `100`, `1234` | integer (decimal, hex, octal) |
| `%f` | `0.5`, `1.0`, `3.14` | float |
| `%c` | `'a'`, `'z'` | a single character |
| `%s` | `"hello"`, `"abcdefg"` | a string |

---

# Code It Yourself: Format Widths {.shrink}

Predict the output, then run this:

``` python
print("%d" % 123)        # 123
print("%5d" % 123)       #   123   (padded to 5 characters wide)
print("%05d" % 123)      # 00123   (padded with zeros instead of spaces)

print("%f" % 123.45)     # 123.450000
print("%7.1f" % 123.45)  #   123.5 (7 characters wide, 1 decimal place)

print("%s" % "Python")   # Python
print("%10s" % "Python") #     Python (right-aligned in 10 characters)
```

---

# The `.format()` Method

``` python
print("%d %5d %05d" % (123, 123, 123))
print("{0:d} {1:5d} {2:05d}".format(123, 123, 123))
```

Both lines print the same result --- `.format()` is an alternative to
`%`.

- `{0}`, `{1}`, `{2}` refer to the 0th, 1st, and 2nd argument to
  `.format()`
- Drop the leading `%` from each specifier: `%05d` becomes `05d`

Modern Python code often uses **f-strings** instead (e.g.
`f"{value:05d}"`); we'll use `%` and `.format()` for now since they
appear in the textbook.

---

# Escape Characters

`print()` moves to a new line automatically after printing. A
**backslash** inserts special characters inside a string:

| Escape | Effect |
|---|---|
| `\n` | new line |
| `\t` | tab |
| `\\` | a literal backslash |
| `\'` | a literal single quote |
| `\"` | a literal double quote |

``` python
print("One line.\nAnother line.")
print("Nested \"quotes\" like this.")
```

A **raw string** (`r"..."`) prints backslashes literally, without
interpreting escapes.

---

# What Is a List?

A **list** stores multiple values under a single name.

- Lists can hold many values, even of different types
- Write a list as comma-separated values inside `[ ]`

``` python
listname = [value1, value2, value3]

fruits = ["banana", "apple", "cherry"]
scores = [70, 99, 25, 100]
empty_list = []
```

---

# Accessing List Elements by Index

An **index** marks each element's position, starting from **0**.

``` python
seasons = ['spring', 'summer', 'fall', 'winter']
print(seasons[1])   # 'summer'
```

| Index | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Value | `spring` | `summer` | `fall` | `winter` |

---

# The `in` and `not in` Operators

`in` checks whether a value is an element of a list; `not in` checks
the opposite.

``` python
fruits = ['banana', 'apple', 'orange']

print('apple' in fruits)    # True
print('cherry' in fruits)   # False
```

---

# Iterating Over a List

``` python
scores = [32, 56, 64, 72, 12, 37, 98, 77, 59, 69]

for score in scores:
    print(score, end=' ')
```

``` text
32 56 64 72 12 37 98 77 59 69
```

---

# Useful List Methods {.shrink}

- `append(value)` --- add a value to the end
- `pop()` --- remove and return the last value
- `sort()` --- sort the list in place
- `reverse()` --- reverse the order in place
- `index(value)` --- find the position of a value
- `insert(pos, value)` --- insert a value at a position
- `remove(value)` --- remove the first matching value
- `extend(other_list)` --- append another list's values (same as `+`)
- `count(value)` --- count occurrences of a value
- `del listname[pos]` --- delete the value at a position
- `len(listname)` --- count of values in the list

---

# Example: Processing Grades

Read 5 grades from the user, then report:

- the **average** grade
- how many students scored **80 or higher**

``` text
Enter a grade: 89
Enter a grade: 89
Enter a grade: 90
Enter a grade: 55
Enter a grade: 77
Average grade: 80.0
Students at 80 or higher: 3
```

---

# Processing Grades: The Code {.shrink}

``` python
STUDENTS = 5
scores = []
total = 0

for i in range(STUDENTS):
    value = int(input("Enter a grade: "))
    scores.append(value)
    total += value

average = total / len(scores)

top_students = 0
for score in scores:
    if score >= 80:
        top_students += 1

print("Average grade:", average)
print("Students at 80 or higher:", top_students)
```

---

# Example: Collecting Names

Keep asking for names until the user enters a blank line.

``` text
Enter a student's name: Alice
Enter a student's name: Bob
Enter a student's name: Carol
Enter a student's name: Dave
Enter a student's name:
Students:
Alice, Bob, Carol, Dave,
```

---

# Collecting Names: The Code

``` python
names = []

while True:
    name = input("Enter a student's name: ")
    if name == "":
        break
    names.append(name)

print("Students:")
for name in names:
    print(name, end=", ")
```

A list can store strings just as easily as numbers.

---

# Today

We covered:

- Reading input with `input()`
- Printing multiple values with `print()`
- Formatting output with `%` and `.format()`
- Escape characters
- Storing and processing data with lists

Next: **a closer look at variables and types**
