---
subtitle: "- Lec 04: Input and Output"
---

# Input and Output

## Console I/O

Today we will cover:

- `input()`
- `print()`
- Practice with input and output
- A first look at lists

---

# Contents

- Input function: `input()`
- Output function: `print()`
- Input/output practice

---

# `input()` and `print()`

``` python
name = input("What is your name? ")
print("Nice to meet you, " + name + "!")
```

``` text
What is your name? Ponix
Nice to meet you, Ponix!
```

`input()` reads input from the user.

`print()` displays output on the screen.

---

# `input()` and `print()`

``` python
x = input("Enter the first integer: ")
y = input("Enter the second integer: ")
sum = x + y
print("The sum is", sum)
```

``` text
Enter the first integer: 10
Enter the second integer: 20
The sum is 1020
```

Why is the result `1020` instead of `30`?

`input()` returns a **string**, so `+` concatenates the two strings.

---

# `input()` and `print()`

Convert the input to integers before adding:

``` python
x = int(input("Enter the first integer: "))
y = int(input("Enter the second integer: "))
sum = x + y
print("The sum is", sum)
```

``` text
Enter the first integer: 10
Enter the second integer: 20
The sum is 30
```

`int()` converts the input value from `str` to `int`.

---

# Input/Output Practice {.shrink}

``` python
>>> name = input("Please enter your name: ")
Please enter your name: Ponix

>>> print(name, "nice to meet you.")
Ponix nice to meet you.

>>> age = input("Please enter your age: ")
Please enter your age: 10

>>> print("In 10 years, you will be", int(age) + 10, "years old!")
In 10 years, you will be 20 years old!
```

Write a Python program that:

1. asks the user for a name and prints a greeting;
2. asks the user for an age and prints the age 10 years later.

---

# Input/Output Practice

Try the same commands directly in the Python shell.

``` python
>>> x = 100
>>> y = 200
>>> print(x)
100
>>> print(x + y)
300
>>> print("x =", x, ", y =", y)
x = 100 , y = 200
```

`print()` can output strings, numbers, variables, and expressions.

---

# `print()` Function

## Formatted Output with `%`

A format specifier begins with `%`.

``` python
print("Hello!")
print("%d" % 100)
print("%d" % (100 + 100))
```

``` text
Hello!
100
200
```

`%d` means an integer in decimal notation.

---

# `print()` Function

The number of format specifiers must match the number of values.

``` python
print("%d" % (100, 200))
print("%d %d" % 100)
```

Both statements cause an error.

Correct:

``` python
print("%d %d" % (100, 200))
```

---

# `print()` Function

Frequently used format specifiers:

| Specifier | Meaning |
|---|---|
| `%d` | integer in decimal |
| `%x` | integer in hexadecimal |
| `%o` | integer in octal |
| `%f` | floating-point number |
| `%c` | one character |
| `%s` | string |

Be careful to choose a format that matches the value you want to display.

---

# `print()` Function

Consider:

``` python
print("%d / %d = %d" % (100, 200, 0.5))
```

``` text
100 / 200 = 0
```

The third value is `0.5`, but `%d` displays it as an integer.

Use `%f` for a floating-point number:

``` python
print("%d / %d = %f" % (100, 200, 0.5))
```

``` text
100 / 200 = 0.500000
```

---

# `print()` Format Practice {.shrink}

Predict the output:

``` python
print("%d" % 123)
print("%5d" % 123)
print("%05d" % 123)

print("%f" % 123.45)
print("%7.1f" % 123.45)

print("%s" % "Python")
print("%10s" % "Python")
```

Then run the code and compare the result with your prediction.

---

# Formatting Integers

``` python
print("%d" % 123)
print("%5d" % 123)
print("%05d" % 123)
```

``` text
123
  123
00123
```

- `%5d`: reserve five character positions
- `%05d`: reserve five positions and pad with zeros

---

# Formatting Floating-Point Values

``` python
print("%f" % 123.45)
print("%7.1f" % 123.45)
```

``` text
123.450000
  123.5
```

`%7.1f` means:

- reserve 7 character positions in total;
- display 1 digit after the decimal point.

Q) What would happen if you run `print("%1.1f" % 123.45)`?

---

# Formatting Strings

``` python
print("%s" % "Python")
print("%10s" % "Python")
```

``` text
Python
    Python
```

`%10s` reserves ten character positions and right-aligns the string.

---

# Using `format()`

The same formatting can be written with `format()`:

``` python
print("%d %5d %05d" % (123, 123, 123))

print("{0:d} {1:5d} {2:05d}".format(123, 123, 123))
```

Both lines produce the same output.

- `{0}`, `{1}`, `{2}` correspond to arguments 0, 1, and 2
- `%05d` becomes `05d` inside `{}`

---

# Escape Characters

`print()` normally moves to the next line after printing.

Escape characters let us represent special characters inside a string.

| Escape | Meaning |
|---|---|
| `\n` | newline |
| `\t` | tab |
| `\\` | backslash |
| `\'` | single quote |
| `\"` | double quote |

---

# Using Escape Characters

``` python
print("Hello\nPython")
```

``` text
Hello
Python
```

``` python
print("Name:\tPonix")
```

``` text
Name:   Ponix
```

``` python
print("\"Python\"")
```

``` text
"Python"
```

---

# Extra Practice: Temperature Converter

Write a program that converts Celsius to Fahrenheit.

$$
F = \frac{9}{5}C + 32
$$

---

# Extra Practice: Temperature Converter

Write a program that converts Celsius to Fahrenheit.

$$
F = \frac{9}{5}C + 32
$$

``` python
celsius = float(input("Temperature in Celsius: "))
fahrenheit = celsius * 9 / 5 + 32
print("%.1f C = %.1f F" % (celsius, fahrenheit))
```

---

# Extra Practice: Rectangle

Ask for the width and height, then print the area and perimeter.

---

# Extra Practice: Rectangle

Ask for the width and height, then print the area and perimeter.

``` python
width = float(input("Width: "))
height = float(input("Height: "))
area = width * height
perimeter = 2 * (width + height)
print("Area: %.2f" % area)
print("Perimeter: %.2f" % perimeter)
```

---

# Extra Practice: Time Conversion

Ask a user to enter a number of seconds and convert it into minutes and
remaining seconds.

---

# Extra Practice: Time Conversion

Ask a user to enter a number of seconds and convert it into minutes and
remaining seconds.

``` python
total_seconds = int(input("Enter seconds: "))
minutes = total_seconds // 60
seconds = total_seconds % 60
print("%d seconds = %d min %d sec" % (total_seconds, minutes, seconds))
```

``` text
Enter seconds: 135
135 seconds = 2 min 15 sec
```

Q) What do `//` and `%` do here?

---

# Extra Practice: Receipt {.shrink}

Ask the user to enter an item name, price, and quantity, and print a formatted
receipt showing the item's details and total price.

---

# Extra Practice: Receipt {.shrink}

Ask the user to enter an item name, price, and quantity, and print a formatted
receipt showing the item's details and total price.

``` python
item = input("Item: ")
price = float(input("Price: "))
quantity = int(input("Quantity: "))
total = price * quantity

print()
print("----- Receipt -----")
print("Item:     %s" % item)
print("Price:    %8.2f" % price)
print("Quantity: %8d" % quantity)
print("Total:    %8.2f" % total)
```

---

# Extra Challenge: Predict Before You Run

What does each program print?

``` python
x = input("x: ")
print(x * 3)
```

``` python
x = int(input("x: "))
print(x * 3)
```

``` python
x = 7
y = 2
print("%d / %d = %.2f" % (x, y, x / y))
```

The important question is not just **what** is printed, but **why**.

---

# Summary

Today we covered:

- Reading console input with `input()`
- Converting input with `int()` and `float()`
- Displaying output with `print()`
- Formatted output with `%`
- The `format()` method
- Escape characters

