---
subtitle: "- Lec 09: Repetition Structures (2)"
---

# `for` statement

A type of repetition statement that executes a block of code repeatedly while
traversing the elements of a sequence object such as a list, tuple, or string.

```python
for variable in sequence:
    statements
```

1. The `for` statement traverses the sequence from the first element to the last.
2. The current element is stored in `variable`.
3. The statements are executed, and the loop moves to the next element.
4. The loop ends after all elements have been processed.

---

# Common Sequence Objects


| Sequence object | Description | Example |
|-|----|---|
| `list` | A list containing multiple values | `[1, 2, 3]` |
| `tuple` | An immutable collection of values | `(1, 2, 3)` |
| `str` | Iterates over each character in a string | `"python"` |
| `range()` | Repeats over values within a range | `range(5)` -> `0, 1, 2, 3, 4` |
| `set` | An unordered collection with no duplicates | `{1, 2, 3}` |
| `dict` | A collection of key-value pairs | `{'a': 1, 'b': 2}` |

---

# Traversing a List

Print every element of a list in order.

```python
fruits = ['apple', 'banana', 'cherry']

for fruit in fruits:
    print(fruit)
```

```text
apple
banana
cherry
```

- `fruits` is traversed from the first element to the last.
- Each value is stored in `fruit` and printed.

---

# Traversing a String


Print each character of a string one at a time.

```python
text = "Python"

for char in text:
    print(char)
```

```text
P
y
t
h
o
n
```

---

# Using `range()`


Repeat over a specified range.

```python
for i in range(5):
    print(i)
```

```text
0
1
2
3
4
```

- `range(5)` produces the sequence from 0 to 4.
- `i` stores each value in order.

---

# Specifying a Range


Use `range(start, stop, step)`.

```python
for i in range(1, 10, 2):
    print(i)
```

```text
1
3
5
7
9
```

- `range(1, 10, 2)` repeats from 1 up to 10, increasing by 2.

---

# Traversing a Tuple


Print tuple values in order.

```python
colors = ('red', 'green', 'blue')

for color in colors:
    print(color)
```

```text
red
green
blue
```

---

# Traversing a Dictionary (1)


Traverse keys and access values using the keys.

```python
person = {'name': 'John', 'age': 30, 'city': 'New York'}

for key in person:
    value = person[key]
    print(f'{key}: {value}')
```

```text
name: John
age: 30
city: New York
```

- The value associated with a key can be accessed via `person[key]`.


---

# Traversing a Dictionary (2)


Traverse keys and values at the same time.

```python
person = {'name': 'John', 'age': 30, 'city': 'New York'}

for key, value in person.items():
    print(f'{key}: {value}')
```

```text
name: John
age: 30
city: New York
```

- `items()` returns key-value pairs.
- The key and value are stored in `key` and `value` and printed.

---

# Iterating with an Index


Use `enumerate()`.

```python
fruits = ['apple', 'banana', 'cherry']

for index, fruit in enumerate(fruits):
    print(f'{index}: {fruit}')
```

```text
0: apple
1: banana
2: cherry
```

- `enumerate()` produces `(index, value)` pairs.
- This is useful when you need both the index and the value while iterating.

---

# List Comprehension


Create a new list by applying an expression to each item in an iterable.

```python
squares = [x ** 2 for x in range(5)]
print(squares)
```

```text
[0, 1, 4, 9, 16]
```

- `range(5)` produces the values `0, 1, 2, 3, 4`.
- `x ** 2` is evaluated for each value of `x`.
- Each result is added to the new list.

Equivalent `for` loop:
```python
squares = []
for x in range(5):
    squares.append(x ** 2)
```

---

# Using `else` with `for`

Execute `else` when the `for` loop finishes normally.

```python
for i in range(5):
    print(i)
else:
    print("Loop finished.")
```

```text
0
1
2
3
4
Loop finished.
```

- `else` executes when the loop finishes normally.
- If the loop terminates with `break`, the `else` block is not executed.

---

# Example: Sum of Odd Numbers Between 500 and 1000

Find the sum of all odd numbers between 500 and 1000 using a `for` loop.

```python
sum_ = 0

for i in range(501, 1001, 2):
    sum_ = sum_ + i

print("Sum of odd numbers from 500 to 1000: %d" % sum_)
```

```text
Sum of odd numbers from 500 to 1000: 187500
```

---

# Example: Sum from 1 to an Input Value

Write a program that asks the user for a value and computes the sum from 1 to
that value using a `for` loop.

```python
sum_ = 0
num = 0

num = int(input("Enter a value: "))

for i in range(1, num + 1, 1):
    sum_ = sum_ + i

print("Sum from 1 to %d: %d" % (num, sum_))
```

```text
Enter a value: 100
Sum from 1 to 100: 5050
```

---

# Nested `for` Statements

- A `for` statement inside another `for` statement is called a nested `for` loop.
- The inner `for` loop is executed completely each time the outer `for` loop executes once.

```python
for i in range(number_of_outer_repetitions):
    for j in range(number_of_inner_repetitions):
        statements
```

Execution order:

1. The outer loop sets its first value.
2. The inner loop repeats until it finishes.
3. When the inner loop finishes, the outer loop moves to its next value.
4. The process repeats.

---

# Basic Nested `for` Example


```python
for i in range(2):
    for j in range(2):
        print(f'i={i}, j={j}')
```

```text
i=0, j=0
i=0, j=1
i=1, j=0
i=1, j=1
```

- When `i` is 0, `j` runs through 0 and 1.
- When `i` is 1, `j` runs through 0 and 1 again.

---

# Printing a Multiplication Table


Use nested `for` statements to print the multiplication tables from 2 to 9.

```python
for i in range(2, 10):
    for j in range(1, 10):
        print(f'{i} x {j} = {i * j}', end='\t')
    print()
```

```text
2 x 1 = 2   2 x 2 = 4   ...   2 x 9 = 18
3 x 1 = 3   3 x 2 = 6   ...   3 x 9 = 27
...
9 x 1 = 9   9 x 2 = 18  ...   9 x 9 = 81
```

- The outer loop determines the times table number.
- The inner loop determines the multiplier.
- `end='\t'` prints the results horizontally.

---

# Right Triangle Pattern

Print a right triangle of height 5 using asterisks.

```python
n = 5
for i in range(n):
    for j in range(i + 1):
        print('*', end='')
    print()
```

```text
*
**
***
****
*****
```

- The outer loop determines the number of rows.
- The inner loop determines the number of asterisks to print in each row.

---

# Inverted Right Triangle Pattern

Print an inverted right triangle of height 5 using asterisks.

```python
n = 5
for i in range(n):
    for j in range(n - i):
        print('*', end='')
    print()
```

```text
*****
****
***
**
*
```

- The outer loop determines the number of rows.
- The inner loop determines the decreasing number of stars in each row.

---

# Number Pattern {.shrink}

Print a pattern of height 5 where each row contains the numbers from 1 to the
row number.

```python
n = 5
for i in range(n):
    for j in range(i + 1):
        print(j + 1, end=' ')
    print()
```

```text
1
1 2
1 2 3
1 2 3 4
1 2 3 4 5
```

- The outer loop determines the current row.
- The inner loop prints the numbers from `1` to the current row number.
- Each row contains one more number than the previous row.

---

# Pyramid-Shaped Star Pattern {.shrink}

Print a center-aligned pyramid of height 5 using asterisks and spaces.

```python
n = 5
for i in range(n):
    for j in range(n - i - 1):
        print(' ', end='')
    for k in range(i * 2 + 1):
        print('*', end='')
    print()
```

```text
    *
   ***
  *****
 *******
*********
```

- The first inner loop prints spaces.
- The second inner loop prints asterisks.

---

# Printing a Two-Dimensional List {.shrink}

Print the elements of a two-dimensional list row by row, with the elements of
each row on the same line.

```python
matrix = [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9]
]

for row in matrix:
    for value in row:
        print(value, end=' ')
    print()
```

```text
1 2 3
4 5 6
7 8 9
```

- The outer loop iterates over the rows.
- The inner loop iterates over the values in each row.

---

# Checkerboard Pattern

Print an 8-by-8 checkerboard pattern by alternating `*` and `o`.

```python
n = 8
for i in range(n):
    for j in range(n):
        if (i + j) % 2 == 0:
            print('*', end=' ')
        else:
            print('o', end=' ')
    print()
```

- `i` represents the row index, and `j` represents the column index.
- When `i + j` is even, print `*`; otherwise, print `o`.
- The two symbols alternate cross both rows and columns.

---

# Comparing `for` and `while`

Both `for` and `while` repeat a block of statements,
but they are useful in different situations.

Use a `for` loop when iterating over a sequence or a known range of values:

```python
for i in range(5):
    print(i)
```

Use a `while` loop when repetition depends on a condition:

```python
i = 0
while i < 5:
    print(i)
    i = i + 1
```

Many loops can be written using either form, but one is often more natural.

