---
subtitle: "- Lec 10: Lists and Tuples"
---

# Lists and Tuples

## Learning Objectives

- Create and access lists and tuples.
- Use indexing, slicing, and sequence operators.
- Modify lists using assignment and list methods.
- Distinguish between aliasing and copying.
- Process lists using loops and list comprehensions.
- Represent tabular data using nested lists.
- Explain why tuples are immutable.

---

# Recap: Sequences

- A **sequence** stores multiple values in a specific order.
- Each value is called an **element**.
- Python provides several sequence types, including lists and tuples.
- Lists are **mutable**: their elements can be changed.
- Tuples are **immutable**: their elements cannot be reassigned.

```python
numbers = [10, 20, 30]       # list
coordinates = (10, 20, 30)  # tuple
```

---

## Lists

---

# Creating Lists

- Use square brackets (`[]`) to create a list.
- Separate elements with commas.
- A list may contain values of different types.
- An empty list contains no elements.

```python
scores = [85, 90, 78, 92]
names = ["Alice", "Bob", "Charlie"]
mixed = ["Alice", 20, 3.5]
empty = []

print(scores)  # [85, 90, 78, 92]
```

---

# Why Use a List?

Suppose we need to store four test scores. We could use four variables.

```python
score1 = 85
score2 = 90
score3 = 78
score4 = 92
```

Instead, we can store all four scores in one list:

```python
scores = [85, 90, 78, 92]
```

- A single variable (`scores`) refers to the entire collection.
- An **index** identifies an individual element.
- Loops can process any number of elements without separate variable names.

---

# Indexing Lists

- List indices start at **0**, not 1.
- For a list of length `n`, valid nonnegative indices are `0` through `n - 1`.
- Negative indices count backward from the end.

```python
numbers = [10, 20, 30, 40]

print(numbers[0])   # 10
print(numbers[2])   # 30
print(numbers[-1])  # 40
print(numbers[-2])  # 30
```

---

# Visualizing List Indices

Each list element has a positive and a negative index.

```{=latex}
\begin{center}
\begin{tikzpicture}[x=1.65cm,y=0.9cm, every node/.style={font=\small}]
\foreach \x/\v/\n in {0/10/-4,1/20/-3,2/30/-2,3/40/-1}{
  \draw[thick,fill=blue!8] (\x,0) rectangle ++(1,0.9);
  \node at (\x+.5,.45) {\texttt{\v}};
  \node[above] at (\x+.5,.9) {\texttt{\x}};
  \node[below] at (\x+.5,0) {\texttt{\n}};
}
\node[left] at (0,1.27) {Index:};
\node[left] at (0,-.36) {Negative index:};
\end{tikzpicture}
\end{center}
```

- `values[0]` and `values[-4]` both access `10`.
- `values[3]` and `values[-1]` both access `40`.

---

# List Length and Invalid Indices

- `len()` returns the number of elements in a list.
- The last element is at index `len(list) - 1`.
- Accessing an index outside the valid range raises `IndexError`.

```python
numbers = [10, 20, 30, 40]

print(len(numbers))             # 4
print(numbers[len(numbers)-1])  # 40
print(numbers[4])               # IndexError
```

---

# Modifying List Elements

Lists are mutable: an element can be replaced using its index.

```python
scores = [85, 90, 78]
scores[1] = 95
print(scores)  # [85, 95, 78]
```

- The assignment changes the existing list.
- The list's length remains unchanged.
- The index must be within the valid range: `0` to `len(scores) - 1`.

---

# Building Lists with `append()`

- Start with an empty list and add elements one at a time.
- `append(value)` adds one element at the **end**.

```python
numbers = []
for i in range(5):
    numbers.append(i * 2)

print(numbers)       # [0, 2, 4, 6, 8]
print(len(numbers))  # 5
```

---

# Recap: Iterating over List Elements

A `for` loop can visit each element directly.

```python
scores = [85, 90, 78]
for score in scores:
    print(score)
```

Output:

```text
85
90
78
```

- `score` takes the value of each element in order.
- Use this form when you do not need the element's index.

---

# Iterating over List Indices

Use `range(len(...))` when you need to access or update elements by index.

```python
scores = [85, 90, 78]
for i in range(len(scores)):
    scores[i] += 5

print(scores)  # [90, 95, 83]
```

- `i` takes the values `0`, `1`, and `2`.
- `scores[i]` accesses the element at position `i`.

---

# List Concatenation and Repetition

- `+` concatenates two lists into a new list.
- `*` repeats the elements of a list.

```python
a = [10, 20, 30]
b = [40, 50]
c = a + b
d = a * 3

print(c)  # [10, 20, 30, 40, 50]
print(d)  # [10, 20, 30, 10, 20, 30, 10, 20, 30]
```

- These operations do not modify `a` or `b`.
- The operands of list concatenation must both be lists.

---

# List Slicing

Slicing selects a range of elements from a list.

```python
numbers = [10, 20, 30, 40, 50]

print(numbers[1:4])  # [20, 30, 40]
print(numbers[0:3])  # [10, 20, 30]
```

- Syntax: `list[start:stop]`
- `start` is included; `stop` is **excluded**.
- The original list is not changed.

---

# Visualizing List Slicing

A slice `values[start:stop]` includes `start` but **excludes** `stop`.

```{=latex}
\begin{center}
\begin{tikzpicture}[x=1.4cm,y=1cm,every node/.style={font=\small}]
\foreach \x/\v in {0/10,1/20,2/30,3/40,4/50}{
  \draw[thick,fill=blue!8] (\x,0) rectangle ++(1,.9);
  \node at (\x+.5,.45) {\texttt{\v}};
  \node[above] at (\x+.5,.9) {\texttt{\x}};
}
\draw[red!75!black,->,thick] (1,-.35)--(1,-.08);
\draw[red!75!black,->,thick] (3,-.35)--(3,-.08);
\node[below,red!75!black] at (1,-.35) {start = 1};
\node[below,red!75!black] at (3,-.35) {stop = 3};
\end{tikzpicture}
\end{center}
```

```python
values = [10, 20, 30, 40, 50]
print(values[1:3])  # [20, 30]
```

---

# Omitting Slice Boundaries

- Omit `start` to begin at the first element.
- Omit `stop` to continue to the end.
- A third value specifies the step: `list[start:stop:step]`.

```python
numbers = [10, 20, 30, 40, 50]

print(numbers[:3])   # [10, 20, 30]
print(numbers[2:])   # [30, 40, 50]
print(numbers[::2])  # [10, 30, 50]
print(numbers[::-1]) # [50, 40, 30, 20, 10]
```

---

# Finding Elements with `in`

- `in` tests whether a value appears in a list.
- `not in` tests whether it is absent.
- Both operators return a Boolean value (`True` or `False`).

```python
colors = ["red", "green", "blue"]

print("green" in colors)      # True
print("yellow" in colors)     # False
print("yellow" not in colors) # True
```

---

# Adding Elements: `append()`, `extend()`, `insert()`

```python
numbers = [1, 2, 3]

numbers.append(4)
print(numbers)  # [1, 2, 3, 4]

numbers.extend([5, 6])
print(numbers)  # [1, 2, 3, 4, 5, 6]

numbers.insert(2, 99)
print(numbers)  # [1, 2, 99, 3, 4, 5, 6]
```

- `append(x)` adds `x` as one element.
- `extend(items)` adds each element from `items`, which is another list.
- `insert(i, x)` inserts `x` before index `i`.

---

# Removing Elements: `remove()`, `pop()`, `del`

```python
numbers = [10, 20, 30, 20, 40]

numbers.remove(20)
print(numbers)  # [10, 30, 20, 40]

last = numbers.pop()
print(last)     # 40
print(numbers)  # [10, 30, 20]

del numbers[1]
print(numbers)  # [10, 20]
```

- `remove(x)` deletes the **first matching value**; raises `ValueError` if absent.
- `pop()` removes and returns the last element (or an element at a given index).
- `del list[i]` deletes the element at index `i`.

---

# Removing a Slice and Clearing a List

```python
numbers = [10, 20, 30, 40, 50]

numbers[1:4] = []
print(numbers)  # [10, 50]

numbers.clear()
print(numbers)  # []
```

- Assigning `[]` to a slice removes the selected elements.
- `clear()` removes **all** elements from the list.

---

# Searching and Counting

```python
numbers = [10, 20, 30, 20, 40]

print(numbers.index(20))  # 1
print(numbers.count(20))  # 2
```

- `index(x)` returns the index of the **first occurrence** of `x`.
- `index(x)` raises `ValueError` if `x` is absent.
- `count(x)` returns how many times `x` appears.

---

# Sorting and Reversing Lists

```python
numbers = [4, 1, 5, 2, 3]

numbers.sort()
print(numbers)  # [1, 2, 3, 4, 5]

numbers.reverse()
print(numbers)  # [5, 4, 3, 2, 1]
```

- `sort()` sorts the list in ascending order by default.
- `reverse()` reverses the **current order**; it does not sort.
- Both methods **modify the existing list** and return `None`.

---

# Useful Built-in Functions

```python
scores = [85, 90, 78, 92]

print(len(scores))  # 4
print(min(scores))  # 78
print(max(scores))  # 92
print(sum(scores))  # 345
```

- `len()` counts elements.
- `min()` and `max()` find the smallest and largest values.
- `sum()` adds numeric elements.

---

# Practice: Processing Lists - Total and Average

Calculate the average of a list of test scores.

```python
scores = [85, 90, 78, 92]
total = 0

for score in scores:
    total += score

average = total / len(scores)
print(f"Average: {average:.2f}")  # Average: 86.25
```

- The accumulator `total` stores the running sum.
- Divide by the number of scores to compute the average.
- This example assumes the list is not empty.

---

# Passing Lists to Functions

A list can be passed to a function like any other value.

```python
def double_values(numbers):
    for i in range(len(numbers)):
        numbers[i] *= 2

values = [1, 2, 3]
double_values(values)
print(values)  # [2, 4, 6]
```

- The parameter `numbers` refers to the same list as `values`.
- Mutating list elements inside the function affects the caller's list.

---

# Recap: List Comprehensions

A **list comprehension** creates a new list from an iterable using a concise expression.

```python
numbers = [1, 2, 3, 4]
squares = []
for n in numbers:
    squares.append(n ** 2)

print(squares)  # [1, 4, 9, 16]
```

The equivalent list comprehension is:

```python
squares = [n ** 2 for n in numbers]
```

---

# Recap: Understanding List Comprehensions

General form:

```python
new_list = [expression for variable in iterable]
```

Example:

```python
names = ["Alice", "Bob", "Charlie"]
lengths = [len(name) for name in names]
print(lengths)  # [5, 3, 7]
```

- The `for` clause visits each element.
- The expression determines the value stored in the new list.
- The original list remains unchanged.

---

# Filtering with List Comprehensions

An optional `if` clause selects which elements to include.

```python
numbers = [1, 12, 2, 20, 3, 15, 4]
small = [n for n in numbers if n < 10]

print(small)  # [1, 2, 3, 4]
```

Equivalent loop:

```python
small = []
for n in numbers:
    if n < 10:
        small.append(n)
```

---

# Two-Dimensional Lists

A **two-dimensional list** is a list whose elements are themselves lists.

```python
matrix = [
    [1, 2, 3, 4],
    [5, 6, 7, 8],
    [9, 10, 11, 12]
]
```

- Think of each inner list as a **row**.
- Each element within a row occupies a **column**.
- Access an element with two indices: `matrix[row][column]`.

---

# Accessing Two-Dimensional Lists

```python
matrix = [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9]
]

print(matrix[0])     # [1, 2, 3]
print(matrix[1][2])  # 6
print(matrix[2][0])  # 7
```

- `matrix[1]` selects the second row.
- `matrix[1][2]` selects the third element of that row.
- Both indices start at 0.

---

# Visualizing Rows and Columns

In a two-dimensional list, the first index selects a **row**, and the second selects an element in that row.

```{=latex}
\begin{center}
\begin{tikzpicture}[x=1.3cm,y=0.85cm,every node/.style={font=\small}]
\foreach \r in {0,1,2}{
 \node[left] at (0,2-\r+.5) {row \r};
 \foreach \c in {0,1,2,3}{
  \pgfmathtruncatemacro{\val}{4*\r+\c+1}
  \draw[thick,fill=blue!6] (\c,2-\r) rectangle ++(1,1);
  \node at (\c+.5,2-\r+.5) {\val};
 }
}
\foreach \c in {0,1,2,3}{\node[above] at (\c+.5,3) {col \c};}
\draw[red!75!black,very thick] (2,1) rectangle ++(1,1);
\node[right,red!75!black] at (4.2,1.5) {\texttt{matrix[1][2] = 7}};
\end{tikzpicture}
\end{center}
```

- `matrix[1]` selects the second row: `[5, 6, 7, 8]`.
- `matrix[1][2]` selects the value `7`.

---

# Creating a Two-Dimensional List

Create a list containing three rows and four columns, initialized to zero.

```python
rows = 3
cols = 4
matrix = []

for i in range(rows):
    row = []
    for j in range(cols):
        row.append(0)
    matrix.append(row)

print(matrix)
# [[0, 0, 0, 0], [0, 0, 0, 0], [0, 0, 0, 0]]
```

---

# Recap: Printing a Two-Dimensional List {.shrink}

Print the following matrix row by row using nested `for` loops.

```python
matrix = [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9]
]

for row in matrix:
    for value in row:
        print(value, end=" ")
    print()
```

Output:

```text
1 2 3
4 5 6
7 8 9
```

---

# Example: Matrix Addition {.shrink}

Write a program that adds two matrices (`A` and `B`) element by element
and prints the result.

```python
A = [[1, 2, 3], [4, 5, 6], [7, 8, 9]]
B = [[9, 8, 7], [6, 5, 4], [3, 2, 1]]
result = []

for i in range(len(A)):
    row = []
    for j in range(len(A[i])):
        row.append(A[i][j] + B[i][j])
    result.append(row)

for row in result:
    print(row)
```

- Corresponding elements are added: `result[i][j] = A[i][j] + B[i][j]`.
- The matrices must have matching dimensions.

---

## Tuples

---

# Tuples

A **tuple** is an immutable sequence.

```python
point = (10, 20)
colors = ("red", "green", "blue")
empty = ()

print(point[0])  # 10
print(colors[-1])  # blue
```

- Tuples are typically enclosed in parentheses `()`. However, commas, not
  parentheses, are what define a tuple (see next slide).
- Like lists, tuples support indexing, slicing, and iteration.
- Unlike lists, tuple elements cannot be reassigned.

---

# Creating Tuples

```python
a = (10, 20, 30)
b = 10, 20, 30
single = (10,)
not_a_tuple = (10)

print(a)            # (10, 20, 30)
print(b)            # (10, 20, 30)
print(type(single)) # <class 'tuple'>
print(type(not_a_tuple)) # <class 'int'>
```

- Parentheses are optional in many tuple expressions.
- A one-element tuple requires a trailing comma.

---

# Tuple Indexing and Slicing

```python
numbers = (10, 20, 30, 40)

print(numbers[0])    # 10
print(numbers[-1])   # 40
print(numbers[1:3])  # (20, 30)
print(numbers[:2])   # (10, 20)
```

- Indexing returns one element.
- Slicing returns a new tuple.
- `len()`, `min()`, `max()`, and `in` also work with tuples.

---

# Tuple Concatenation and Repetition

```python
a = (10, 20)
b = (30, 40)

print(a + b)  # (10, 20, 30, 40)
print(a * 3)  # (10, 20, 10, 20, 10, 20)
```

- `+` and `*` produce new tuples.
- They do not modify the original tuples.

---

# Tuple Immutability

Attempting to replace or remove an element of a tuple raises an error.

```python
t = (10, 20, 30)
t[0] = 9 # TypeError: 'tuple' object doesn't support item assignment
del t[1] # TypeError: 'tuple' object doesn't support item deletion
```

- Tuples have no `append()`, `remove()`, `insert()`, `sort()`, or `reverse()` methods.
- Immutability prevents accidental replacement of tuple elements.

---

# Lists and Tuples: Conversion

```python
point = (10, 20, 30)
values = list(point)
values[0] = 99

print(values)  # [99, 20, 30]
print(point)   # (10, 20, 30)

new_point = tuple(values)
print(new_point)  # (99, 20, 30)
```

- `list(tuple)` creates a list from a tuple.
- `tuple(list)` creates a tuple from a list.

---

# Summary: Comparing Lists and Tuples

| Operation | List | Tuple |
|---|:---:|:---:|
| Indexing and slicing | Yes | Yes |
| Iteration and membership tests | Yes | Yes |
| Concatenation and repetition | Yes | Yes |
| Replace an element | Yes | No |
| Add or remove elements | Yes | No |
| Sort or reverse in place | Yes | No |

- Choose a **list** when the collection needs to change.
- Choose a **tuple** when its elements should remain fixed.

