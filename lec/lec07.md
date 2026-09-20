---
subtitle: "- Lec 07: Decision Structures"
---

# Decision Structures

Today we will cover:

-   Operators and expressions
-   Arithmetic, comparison, and logical operators
-   Assignment, membership, and identity operators
-   Operator precedence
-   Boolean expressions
-   `if`, `if`--`else`, and `if`--`elif`--`else`
-   Building decisions from conditions

------------------------------------------------------------------------

## Operators and Expressions

------------------------------------------------------------------------

# What Is an Operator?

An **operator** tells Python to perform an operation on one or more
values.

``` python
10 + 20
```

-   `10` and `20` are **operands**
-   `+` is an **operator**
-   the whole expression evaluates to `30`

An **expression** is a combination of values, variables, and operators
that Python evaluates to produce a value.

------------------------------------------------------------------------

# Operator Categories

Python provides several kinds of operators:

  Category     Examples            Purpose
  ------------ ------------------- ----------------------------
  Arithmetic   `+ - * / // % **`   numeric computation
  Comparison   `== != < <= > >=`   compare values
  Logical      `and or not`        combine Boolean conditions
  Assignment   `= += -= *= ...`    assign or update values
  Membership   `in`, `not in`      test membership
  Identity     `is`, `is not`      test object identity

Today, comparison and logical operators will become the building blocks
for **decisions**.

------------------------------------------------------------------------

# Arithmetic Operators

  Operator   Meaning              Example       Result
  ---------- ---------------- ----------- ------------
  `+`        addition            `10 + 3`         `13`
  `-`        subtraction         `10 - 3`          `7`
  `*`        multiplication      `10 * 3`         `30`
  `/`        true division       `10 / 3`   `3.333...`
  `//`       floor division     `10 // 3`          `3`
  `%`        remainder           `10 % 3`          `1`
  `**`       exponentiation      `2 ** 3`          `8`

`/` always produces a floating-point result.

------------------------------------------------------------------------

# Arithmetic Operators: Example

``` python
a = 10
b = 3

print(a + b)   # 13
print(a - b)   # 7

print(a * b)   # 30
print(a / b)   # 3.3333333333333335

print(a // b)  # 3
print(a % b)   # 1

print(2 ** 3)  # 8
```

The quotient and remainder operators are especially useful when a
problem involves divisibility.

------------------------------------------------------------------------

# Quotient and Remainder

For integers `a` and positive `b`:

``` python
quotient = a // b
remainder = a % b
```

For example:

``` python
1770 // 500   # 3
1770 % 500    # 270
```

So:

$$1770 = 500 \times 3 + 270$$

This pattern will be useful in the coin-exchange example later.

------------------------------------------------------------------------

# Comparison Operators

Comparison operators produce a Boolean value: `True` or `False`.

  Operator   Meaning
  ---------- --------------------------
  `==`       equal to
  `!=`       not equal to
  `>`        greater than
  `<`        less than
  `>=`       greater than or equal to
  `<=`       less than or equal to

Be careful: `=` is **assignment**, while `==` is **comparison**.

------------------------------------------------------------------------

# Comparison Operators: Example {#comparison-operators-example .shrink}

``` python
a = 10
b = 5

equal_result = a == b
print("a == b:", equal_result)

not_equal_result = a != b
print("a != b:", not_equal_result)

greater_result = a > b
print("a > b:", greater_result)

less_result = a < b
print("a < b:", less_result)

greater_equal_result = a >= b
print("a >= b:", greater_equal_result)

less_equal_result = a <= b
print("a <= b:", less_equal_result)
```

``` text
a == b: False
a != b: True
a > b: True
a < b: False
a >= b: True
a <= b: False
```

------------------------------------------------------------------------

# Logical Operators

Logical operators combine or modify Boolean expressions.

  Operator   Meaning
  ---------- ------------------------------------------
  `and`      `True` only when both operands are true
  `or`       `True` when at least one operand is true
  `not`      reverses a Boolean value

``` python
age = 20
has_id = True

age >= 18 and has_id
```

Both conditions must be true for the entire expression to be true.

------------------------------------------------------------------------

# Truth Table

  `A`       `B`       `A and B`   `A or B`
  --------- --------- ----------- ----------
  `False`   `False`   `False`     `False`
  `False`   `True`    `False`     `True`
  `True`    `False`   `False`     `True`
  `True`    `True`    `True`      `True`

For `not`:

  `A`       `not A`
  --------- ---------
  `False`   `True`
  `True`    `False`

------------------------------------------------------------------------

# Logical Operators: Example

``` python
a = True
b = False

and_result = a and b
or_result = a or b
not_result_a = not a
not_result_b = not b

print(and_result)
print(or_result)
print(not_result_a)
print(not_result_b)
```

``` text
False
True
False
True
```

------------------------------------------------------------------------

# Precedence of Logical Operators

Among the logical operators:

``` text
not
and
or
```

Higher lines are evaluated first.

``` python
x = True
y = False
z = True

result = x or y and z
```

Python interprets this as:

``` python
result = x or (y and z)
```

Use parentheses when they make your intention clearer.

------------------------------------------------------------------------

# Parentheses Make Intent Explicit

``` python
x = True
y = False
z = True

print(x or y and z)
print((x or y) and z)
```

Both happen to produce `True` here, but they are **different
expressions**.

A good rule:

> Do not rely on your reader remembering every precedence rule.

Use parentheses when the grouping matters.

------------------------------------------------------------------------

# Assignment Operators

The basic assignment operator binds a value to a variable:

``` python
total = 30
```

The right-hand side is evaluated first, then its result is assigned.

``` python
total = 10 + 20
```

A function call can also appear on the right:

``` python
total = add(a, b)
```

------------------------------------------------------------------------

# Augmented Assignment

Augmented assignment updates a variable using its current value.

``` python
a = 10

a += 3       # a = a + 3
print(a)     # 13

a *= 2       # a = a * 2
print(a)     # 26

a //= 4      # a = a // 4
print(a)     # 6
```

Other examples include `-=`, `/=`, `%=`, and `**=`.

------------------------------------------------------------------------

# Membership Operators

`in` tests whether a value occurs in a container.

``` python
fruits = ["apple", "banana", "cherry"]

print("apple" in fruits)    # True
print("orange" in fruits)   # False
```

It also works with strings:

``` python
sentence = "Python is a powerful language."

print("powerful" in sentence)   # True
print("Java" in sentence)       # False
```

------------------------------------------------------------------------

# `not in`

`not in` tests the opposite condition.

``` python
fruits = ["apple", "banana", "cherry"]

print("orange" not in fruits)   # True
print("apple" not in fruits)    # False
```

For a dictionary, membership tests its **keys**:

``` python
person = {"name": "Hong Gildong", "age": 30}

print("name" in person)         # True
print("address" in person)      # False
```

------------------------------------------------------------------------

# Identity Operators

`is` and `is not` compare **object identity**.

They ask:

> Do these two expressions refer to the very same object?

This is different from `==`, which compares **values**.

``` python
a = [1, 2, 3]
b = [1, 2, 3]

print(a == b)   # True
print(a is b)   # False
```

Python may reuse some immutable objects as an implementation
optimization. Do **not** use `is` to compare numeric or string values;
use `==` for value equality.

------------------------------------------------------------------------

# `==` vs. `is`

```{=tex}
\begin{center}
\begin{tikzpicture}[
  >=Latex,
  box/.style={draw,rounded corners,minimum width=27mm,minimum height=10mm,align=center},
  obj/.style={draw,rounded corners,minimum width=35mm,minimum height=12mm,align=center}
]
\node[box] (a) at (-3,1) {\texttt{a}};
\node[box] (b) at (-3,-1) {\texttt{b}};
\node[obj] (o1) at (2,1) {\texttt{[1, 2, 3]}};
\node[obj] (o2) at (2,-1) {\texttt{[1, 2, 3]}};
\draw[->,thick] (a) -- (o1);
\draw[->,thick] (b) -- (o2);
\node at (0,-2.2) {\texttt{a == b} is True, but \texttt{a is b} is False};
\end{tikzpicture}
\end{center}
```
Use `==` when you mean **same value**.

`is` is most commonly used with singleton objects such as `None`:

``` python
value is None
```

------------------------------------------------------------------------

# A Note on Integer Interning

The original slides show small integers for which:

``` python
a = 10
b = 10
a is b
```

may evaluate to `True`.

Python implementations may reuse some immutable objects as an
optimization.

**Do not use `is` to compare numeric or string values.**

Use:

``` python
a == b
```

when you care about value equality.

------------------------------------------------------------------------

# Example: Coin Exchange

Write a program that receives an amount and exchanges it using as few
Korean coins as possible.

For an input of `1770` won:

``` text
Amount: 1770
500-won coins: 3
100-won coins: 2
50-won coins: 1
10-won coins: 2
```

Assume the available denominations are:

``` text
500, 100, 50, 10
```

What two arithmetic operators do we need?

------------------------------------------------------------------------

# Coin Exchange: Core Idea

For each coin:

1.  use `//` to determine how many coins fit;
2.  use `%` to keep the remaining amount.

``` python
amount = 1770

count_500 = amount // 500
amount %= 500

count_100 = amount // 100
amount %= 100
```

The same computation repeats for each denomination.

------------------------------------------------------------------------

# Coin Exchange: Original Program {#coin-exchange-original-program .shrink}

The source slides express the repeated work using a list and a `for`
loop. We will study these constructs in detail later.

``` python
def coin_change(amount):
    coins = [500, 100, 50, 10]
    change = []

    for coin in coins:
        count = amount // coin
        amount %= coin
        change.append((coin, count))

    return change

amount = int(input("Amount: "))
result = coin_change(amount)

for coin, count in result:
    print(f"{coin}-won coins: {count}")
```

The key operator pattern is still `//` followed by `%`.

------------------------------------------------------------------------

# Example: Leap Year

A leap year compensates for the fact that Earth's orbit is about
365.2422 days rather than exactly 365 days.

Under the Gregorian calendar:

1.  a year divisible by 4 is normally a leap year;
2.  a year divisible by 100 is normally **not** a leap year;
3.  a year divisible by 400 **is** a leap year.

Examples:

``` text
2020 -> leap year
1900 -> not a leap year
2000 -> leap year
```

How can we turn these rules into one Boolean expression?

------------------------------------------------------------------------

# Building the Leap-Year Condition

First, test divisibility by 4:

``` python
year % 4 == 0
```

Exclude years divisible by 100:

``` python
year % 4 == 0 and year % 100 != 0
```

Add the exception for years divisible by 400:

``` python
(year % 4 == 0 and year % 100 != 0) or year % 400 == 0
```

This is a direct translation of the calendar rule into logic.

------------------------------------------------------------------------

# Leap Year as a Function

``` python
def is_leap_year(year):
    return (
        year % 4 == 0 and year % 100 != 0
    ) or year % 400 == 0
```

Try it:

``` python
print(is_leap_year(2020))   # True
print(is_leap_year(1900))   # False
print(is_leap_year(2000))   # True
```

A Boolean expression can be returned directly; there is no need to write
`if ...: return True`.

------------------------------------------------------------------------

# From Boolean Expressions to Decisions

So far, we have computed values such as:

``` python
age >= 18
year % 4 == 0
operator == "+"
```

A **decision structure** uses such a Boolean expression to choose what
code runs.

``` python
if condition:
    statement
```

This is where operators become **control flow**.

------------------------------------------------------------------------

## Decision Structures

------------------------------------------------------------------------

# Control Statements

A **control statement** changes the normal sequential flow of a program.

Important categories include:

-   **decision statements**: `if`, `elif`, `else`
-   **repetition statements**: `for`, `while`
-   **loop-control statements**: `break`, `continue`

This lecture focuses on decisions.

------------------------------------------------------------------------

# The `if` Statement

``` python
if condition:
    statements
```

Python evaluates `condition`.

-   if it is `True`, the indented body executes
-   if it is `False`, the body is skipped
-   execution then continues with the statement after the `if`

``` python
a = 99

if a < 100:
    print("a is less than 100")

print("Done")
```

------------------------------------------------------------------------

# How `if` Changes Control Flow

```{=tex}
\begin{center}
\begin{tikzpicture}[
  >=Latex,
  node distance=8mm,
  decision/.style={draw,rounded corners,minimum width=30mm,minimum height=10mm,align=center},
  action/.style={draw,rounded corners,minimum width=35mm,minimum height=9mm,align=center}
]
\node[decision] (cond) {condition?};
\node[action,below=of cond] (body) {execute \texttt{if} body};
\node[action,below=13mm of body] (next) {continue};
\draw[->,thick] (cond) -- node[right]{True} (body);
\draw[->,thick] (body) -- (next);
\draw[->,thick] (cond.east) -- ++(18mm,0) |- node[pos=.25,right]{False} (next.east);
\end{tikzpicture}
\end{center}
```
Only the indented block belongs to the `if`.

------------------------------------------------------------------------

# `if`--`else`

Use `else` when exactly one of two alternatives should run.

``` python
if condition:
    statements_if_true
else:
    statements_if_false
```

Example:

``` python
a = 200

if a < 100:
    print("a is less than 100")
else:
    print("a is at least 100")
```

Exactly one branch executes.

------------------------------------------------------------------------

# Even or Odd?

Write a program that asks the user for an integer and reports whether it
is even or odd.

``` python
number = int(input("Enter an integer: "))

if number % 2 == 0:
    print("The number is even.")
else:
    print("The number is odd.")
```

Why does this work?

-   even integers have remainder `0` when divided by `2`
-   all other integers have remainder `1` or `-1` depending on
    representation, but `number % 2 != 0`

------------------------------------------------------------------------

# More Than Two Choices: `elif`

A program often needs more than two alternatives.

``` python
if condition1:
    ...
elif condition2:
    ...
elif condition3:
    ...
else:
    ...
```

Python checks the conditions **from top to bottom**.

The first true branch runs, and the rest of the chain is skipped.

------------------------------------------------------------------------

# Example: Simple Calculator

Write a calculator that:

1.  asks for two numbers;
2.  asks for one operator: `+`, `-`, `*`, or `/`;
3.  performs the selected operation;
4.  prints the result.

Example interaction:

``` text
First number: 5
Operator (+, -, *, /): *
Second number: 3
Result: 15.0
```

------------------------------------------------------------------------

# Simple Calculator with `elif` {#simple-calculator-with-elif .shrink}

``` python
num1 = float(input("First number: "))
operator = input("Operator (+, -, *, /): ")
num2 = float(input("Second number: "))

if operator == "+":
    result = num1 + num2
elif operator == "-":
    result = num1 - num2
elif operator == "*":
    result = num1 * num2
elif operator == "/":
    result = num1 / num2
else:
    print("Invalid operator.")
    result = None

if result is not None:
    print("Result:", result)
```

Each operator selects a different branch.

------------------------------------------------------------------------

# Nested `if` Statements

An `if` statement can appear inside another branch.

``` python
if condition1:
    if condition2:
        statement1
    else:
        statement2
else:
    statement3
```

The inner condition is checked **only if** the outer condition is true.

Nested decisions are useful, but deep nesting can make code harder to
read.

------------------------------------------------------------------------

# Leap Year with `if`

We can now turn the earlier Boolean expression into a decision:

``` python
year = int(input("Enter year: "))

if (year % 4 == 0 and year % 100 != 0) \
        or year % 400 == 0:
    print(f"{year} is a leap year.")
else:
    print(f"{year} is not a leap year.")
```

This is usually clearer than deeply nesting the three calendar rules.

------------------------------------------------------------------------

# Leap Year and Days in a Month {#leap-year-and-days-in-a-month .shrink}

The source slides extend the example to report the number of days in a
month.

``` python
def is_leap_year(year):
    return (
        year % 4 == 0 and year % 100 != 0
    ) or year % 400 == 0

def get_days_in_month(year, month):
    days_in_month = [
        31, 28, 31, 30, 31, 30,
        31, 31, 30, 31, 30, 31
    ]

    if month == 2 and is_leap_year(year):
        return 29

    return days_in_month[month - 1]
```

The important decision is: **February gets one extra day in a leap
year.**

------------------------------------------------------------------------

# Operator Precedence

When operators are mixed, Python follows precedence rules.

A useful simplified order is:

1.  parentheses
2.  exponentiation: `**`
3.  unary operators
4.  `*`, `/`, `//`, `%`
5.  `+`, `-`
6.  comparisons: `< <= > >= == !=`, `in`, `is`, ...
7.  `not`
8.  `and`
9.  `or`

When in doubt, use parentheses.

------------------------------------------------------------------------

# Chained Comparisons in Python

Python allows comparisons to be chained:

``` python
a < b < c < d
```

This means:

``` python
a < b and b < c and c < d
```

Similarly:

``` python
1 == 0 < 1
```

means:

``` python
1 == 0 and 0 < 1
```

so the result is `False`.

------------------------------------------------------------------------

# Python vs. C: Comparison Precedence

Python treats comparison operators as one comparison chain.

``` python
1 > 0 == 0
```

means:

``` python
1 > 0 and 0 == 0
```

which is `True`.

In C, relational operators (`<`, `>`, `<=`, `>=`) have higher precedence
than equality operators (`==`, `!=`), so superficially similar
expressions can be grouped differently.

**Do not transfer C precedence assumptions into Python.**

------------------------------------------------------------------------

# Code It Yourself: Admission Rule

Write a program that asks for:

-   an age;
-   whether the user has an ID (`yes` or `no`).

Print `Entry allowed` only if the user is at least 18 **and** has an ID.

Example:

``` text
Age: 20
Do you have an ID? yes
Entry allowed
```

Use a logical operator in the condition.

------------------------------------------------------------------------

# Code It Yourself: Classify a Number

Ask the user for an integer and print exactly one of:

``` text
positive
zero
negative
```

Use an `if`--`elif`--`else` chain.

Then extend the program to report whether a nonzero number is even or
odd.

------------------------------------------------------------------------

# Today

We learned how Python forms and uses conditions:

-   arithmetic operators compute values
-   comparison operators produce Boolean values
-   logical operators combine conditions
-   assignment, membership, and identity operators express other
    relationships
-   precedence determines how expressions are grouped
-   `if`, `elif`, and `else` use Boolean expressions to choose a path

**Next: repeating a path with `while`.**
