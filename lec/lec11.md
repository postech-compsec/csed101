---
subtitle: "- Lec 11: Aliasing, Mutability, and Cloning"
---

# From Lecture 03 to Lecture 11

**Previously:** names refer to objects; assignment does not copy; mutable objects can change in place; shallow copies share nested objects.

**Today:** predict *which* objects change, trace references through nested containers, and choose an appropriate copying strategy.

- Distinguish rebinding, element replacement, and mutation.
- Understand how nested containers share objects.
- Compare shallow copies, deep copies, and explicit reconstruction.
- Avoid accidental sharing when creating and passing data structures.

---

# Three Operations That Look Similar

Predict the final values of `a` and `b` in each case.

```python
# A: mutate the existing list
a = [1, 2]
b = a
b.append(3)

# B: rebind b to a new list
a = [1, 2]
b = a
b = b + [3]

# C: augmented assignment
a = [1, 2]
b = a
b += [3]
```

**Question:** In which cases does `a` change?

---

# Mutation vs. Rebinding: Answers

| Operation | What happens to `b`? | Final `a` |
|---|---|---|
| `b.append(3)` | Mutates the shared list | `[1, 2, 3]` |
| `b = b + [3]` | Rebinds `b` to a new list | `[1, 2]` |
| `b += [3]` | Mutates the shared list | `[1, 2, 3]` |

- For lists, `+=` extends the existing object in place.
- `b = b + [3]` constructs a new list and changes only the binding of `b`.
- Do not assume that `x += y` and `x = x + y` have the same effect on aliases.

---

# Replacing an Element vs. Mutating an Element

Consider a list containing another list.

```python
original = [[10, 20], [30, 40]]
backup = original.copy()   # shallow copy
```

Compare these two independent experiments (restart from the code above each time):

```python
# A: replace an element in backup
backup[0] = [99, 99]

# B: mutate a nested element through backup
backup[0][0] = 99
```

**Question:** Which experiment changes `original`?

---

# Replacing vs. Mutating: Answers

**A: Element replacement** changes only the outer list `backup`.

```python
original  # [[10, 20], [30, 40]]
backup    # [[99, 99], [30, 40]]
```

**B: Nested mutation** changes the shared inner list.

```python
original  # [[99, 20], [30, 40]]
backup    # [[99, 20], [30, 40]]
```

- `backup[0] = ...` replaces a reference stored in `backup`.
- `backup[0][0] = ...` follows a reference and modifies the inner object.

---

# Shallow Copy: Follow the References

```python
original = [[10, 20], [30, 40]]
backup = original.copy()
```

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Latex, every node/.style={font=\small},
 namebox/.style={draw,rounded corners,fill=blue!15,minimum width=16mm,minimum height=7mm},
 outer/.style={draw,fill=teal!10,minimum width=28mm,minimum height=9mm},
 inner/.style={draw,fill=black!5,minimum width=26mm,minimum height=8mm}]
\node[namebox] (a) at (0,1.1) {\texttt{original}};
\node[namebox] (b) at (0,-1.1) {\texttt{backup}};
\node[outer] (oa) at (3,1.1) {outer A};
\node[outer] (ob) at (3,-1.1) {outer B};
\node[inner] (i1) at (7,1.1) {\texttt{[10, 20]}};
\node[inner] (i2) at (7,-1.1) {\texttt{[30, 40]}};
\draw[->] (a)--(oa); \draw[->] (b)--(ob);
\draw[->] (oa.east)--(i1.west); \draw[->] (oa.east)--(i2.west);
\draw[->] (ob.east)--(i1.west); \draw[->] (ob.east)--(i2.west);
\end{tikzpicture}
\end{center}
```

A shallow copy creates a new **outer container**, but preserves references to its elements.

---

# How Deep Does a Shallow Copy Go?

A shallow copy duplicates **one container level**, regardless of nesting depth.

```python
a = [[[1, 2]], [3, 4]]
b = a.copy()

print(a is b)          # False
print(a[0] is b[0])    # True
print(a[0][0] is b[0][0])  # True
```

The term *shallow* describes the copying operation, not the depth of the original data structure.

---

# Deep Copy: Copying Nested Mutable Objects

```python
import copy

a = [[10, 20], [30, 40]]
b = copy.deepcopy(a)
b[0][0] = 99

print(a)             # [[10, 20], [30, 40]]
print(b)             # [[99, 20], [30, 40]]
print(a[0] is b[0])  # False
```

- `copy.deepcopy()` recursively copies the contained objects as needed.
- Immutable objects may be reused rather than duplicated.
- Deep copying does **not** guarantee that every object has a distinct identity; some objects are intentionally shared or use custom copying behavior.

---

# Deep Copy: Reference Diagram

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Latex, every node/.style={font=\small},
 namebox/.style={draw,rounded corners,fill=blue!15,minimum width=14mm,minimum height=7mm},
 outer/.style={draw,fill=teal!10,minimum width=25mm,minimum height=9mm},
 inner/.style={draw,fill=black!5,minimum width=24mm,minimum height=8mm}]
\node[namebox] (a) at (0,1.3) {\texttt{a}};
\node[namebox] (b) at (0,-1.3) {\texttt{b}};
\node[outer] (oa) at (2.6,1.3) {outer A};
\node[outer] (ob) at (2.6,-1.3) {outer B};
\node[inner] (a1) at (6,1.9) {\texttt{[10, 20]}};
\node[inner] (a2) at (6,.7) {\texttt{[30, 40]}};
\node[inner] (b1) at (6,-.7) {\texttt{[10, 20]}};
\node[inner] (b2) at (6,-1.9) {\texttt{[30, 40]}};
\draw[->] (a)--(oa); \draw[->] (b)--(ob);
\draw[->] (oa.east)--(a1.west); \draw[->] (oa.east)--(a2.west);
\draw[->] (ob.east)--(b1.west); \draw[->] (ob.east)--(b2.west);
\end{tikzpicture}
\end{center}
```

For this nested-list example, the outer lists **and** their inner lists are distinct.

---

# Deep Copy Preserves Internal Sharing

Deep copying does not blindly create a new object for *every reference*.

```python
import copy

shared = [1, 2]
a = [shared, shared]
b = copy.deepcopy(a)

print(a[0] is a[1])  # True
print(b[0] is b[1])  # True
print(a[0] is b[0])  # False
```

- The original contains **two references to the same inner list**.
- The copy contains **two references to one new inner list**.
- `deepcopy()` remembers objects it has already copied, preserving this relationship.

---

# A Common Trap: Repeated Rows

We want a 3-by-4 grid initially filled with zeros.

```python
grid = [[0] * 4] * 3

grid[0][0] = 1
print(grid)
```

**Predict the output.** Does only the first row change?

---

# Repeated Rows: What Went Wrong?

```python
print(grid)
# [[1, 0, 0, 0],
#  [1, 0, 0, 0],
#  [1, 0, 0, 0]]
```

`[[0] * 4] * 3` repeats the **reference** to one inner list three times.

Create each row separately:

```python
grid = [[0] * 4 for _ in range(3)]
grid[0][0] = 1
print(grid)
# [[1, 0, 0, 0],
#  [0, 0, 0, 0],
#  [0, 0, 0, 0]]
```

A list comprehension evaluates `[0] * 4` separately for each row.

---

# Copying a Two-Dimensional List

For a matrix whose rows are lists, we can copy each row explicitly:

```python
matrix = [[1, 2], [3, 4]]
clone = [row.copy() for row in matrix]

clone[0][0] = 99
print(matrix)  # [[1, 2], [3, 4]]
```

- This creates a new outer list and a new list for each row.
- It is sufficient **when row elements are immutable or otherwise need not be copied**.
- If rows contain additional mutable objects, those objects are still shared.

---

# An Immutable Container Can Hold Mutable Objects

A tuple cannot replace its elements, but its elements can reference mutable objects.

```python
t = ([1, 2], [3, 4])
t[0].append(9)
print(t)  # ([1, 2, 9], [3, 4])
```

Contrast these operations:

```python
t[0] = [5, 6]  # TypeError: tuple item assignment
```

- Tuple immutability protects the tuple's **stored references**.
- It does not make referenced lists immutable.

---

# Function Boundaries: Who Owns the List?

```python
def add_score(scores, score):
    scores.append(score)

results = [80, 90]
add_score(results, 100)
print(results)  # [80, 90, 100]
```

The function modifies the caller's list because its parameter refers to the same object.

If the function should leave the input unchanged:

```python
def with_score(scores, score):
    result = scores.copy()
    result.append(score)
    return result
```

**Design question:** Should a function modify its input or return a modified copy? Make that contract explicit.

---

# A Copy at a Function Boundary May Be Insufficient

```python
def update_first_row(matrix):
    result = matrix.copy()
    result[0][0] = 99
    return result

original = [[1, 2], [3, 4]]
updated = update_first_row(original)
print(original)  # [[99, 2], [3, 4]]
```

Although the function returns a new outer list, it still mutates the caller's inner list.

**Fix for a two-dimensional list of numbers:**

```python
result = [row.copy() for row in matrix]
```

Or use `copy.deepcopy(matrix)` when recursive copying is appropriate.

---

# Choosing a Copying Strategy

| Goal | Typical approach |
|---|---|
| Share one object intentionally | `b = a` |
| Independent outer list | `b = a.copy()` |
| Independent rows in a numeric matrix | `[row.copy() for row in a]` |
| Recursively copy nested mutable data | `copy.deepcopy(a)` |

- A deep copy can require more time and memory than a shallow copy.
- Copy only the levels that must be independent.
- Sometimes sharing is intentional and desirable.

---

# Exercise: Predict the Output

```python
import copy

a = [[1], [2]]
b = a.copy()
c = copy.deepcopy(a)

b[0].append(9)
b[1] = [8]
c[0].append(7)

print(a)
print(b)
print(c)
```

For each modification, identify the object that changes before predicting the output.

---

# Exercise: Answer

```text
[[1, 9], [2]]
[[1, 9], [8]]
[[1, 7], [2]]
```

- `b[0].append(9)` changes an inner list shared by `a` and `b`.
- `b[1] = [8]` replaces an element only in `b`'s outer list.
- `c[0].append(7)` changes an inner list created by `deepcopy()`.

---

# Exercise: Find and Fix the Bug

A function is intended to return a new grid with one cell changed, leaving the input grid unchanged.

```python
def mark_cell(grid, row, col):
    result = grid.copy()
    result[row][col] = "X"
    return result
```

1. Explain why the function does not satisfy its requirement.
2. Fix it for a two-dimensional list of strings.
3. Would the same fix be sufficient if each cell contained a mutable list?

---

# Exercise: Solution

```python
def mark_cell(grid, row, col):
    result = [line.copy() for line in grid]
    result[row][col] = "X"
    return result
```

- Each row is now a distinct list, so replacing a cell does not change the original grid.
- If cells contain mutable lists, this still shares the cell objects; a deeper copy may be required **if the function mutates those cells**.
- The required level of copying depends on the operations the program will perform.

---

# Recap: Reason About Objects, Not Just Variables

When analyzing a program with mutable data:

1. Identify **which names refer to the same object**.
2. Distinguish **rebinding**, **element replacement**, and **in-place mutation**.
3. For nested containers, trace **references at each level**.
4. Choose a copying strategy based on **which objects must remain independent**.

**Key principle:** A new outer container does not necessarily mean independent contents.
