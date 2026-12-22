---
subtitle: "- Lec 27: Final Exam Preparation"
---

Note:

* Many of the topics covered in today's lecture and in the quiz will appear on the final exam.
* However, the exam may also include questions on material not covered today.

---

# List Comprehension

```python
nums = [1, 2, 3, 4, 5]
```

Transform every element:

```python
[x * 10 for x in nums]           # [10, 20, 30, 40, 50]
```

Keep only elements satisfying a condition:

```python
[x for x in nums if x > 3]        # [4, 5]
```

Choose a value for every element:

```python
[x if x > 3 else 0 for x in nums] # [0, 0, 0, 4, 5]
```

---

# List Comprehension: Nested Loops and `zip()`

```python
a = [2, 4, 6]
b = [10, 20]
```

Nested loops: every combination

```python
[(x, y) for x in a for y in b]
# [(2, 10), (2, 20), (4, 10), (4, 20), (6, 10), (6, 20)]
```

`zip()`: elements at corresponding positions

```python
[(x, y) for x, y in zip(a, b)]
# [(2, 10), (4, 20)]
```

- Nested loops produce `len(a) * len(b)` combinations.
- By default, `zip()` stops when the shortest iterable is exhausted.

---

# Recursion: Towers of Hanoi {.shrink}

```python
def hanoi(n, source, target, auxiliary):
    if n == 1:
        print(source, "->", target)
        return
    hanoi(n - 1, source, auxiliary, target)
    print(source, "->", target)
    hanoi(n - 1, auxiliary, target, source)

hanoi(2, "C", "A", "B")
```

```text
hanoi(2, C, A, B)
    hanoi(1, C, B, A)    prints C -> B
    print(C, "->", A)    prints C -> A
    hanoi(1, B, A, C)    prints B -> A
```

---

# Dictionary Operations: Accumulating Values

A list contains records of the form `(item, quantity)`.

```python
orders = [("pen", 2), ("book", 1), ("pen", 4), ("book", 3)]

totals = {}
for item, quantity in orders:
    if item not in totals:
        totals[item] = 0
    totals[item] += quantity

print(totals)  # {'pen': 6, 'book': 4}
```

- `item in totals` tests whether a key exists.
- Initialize a new entry before adding to its value.
- `totals.items()` iterates over key-value pairs.

---

# Dictionary Operations: Finding the Best Candidate {.shrink}

Find the least expensive item. Break ties using alphabetical order.

```python
prices = {"tea": 2000, "milk": 1500, "juice": 1500}

best, best_price = None, float("inf")

for name, price in prices.items():
    if price < best_price:
        best = name
        best_price = price
    elif price == best_price and name < best:
        best = name

print(best, best_price)  # juice 1500
```

Track both the best key and its value. Handle ties explicitly.

---

# Set Operations

```python
a = {1, 3, 5, 7}
b = {3, 4, 5}

print(a & b)            # {3, 5}
print(a | b)            # {1, 3, 4, 5, 7}
print(a - b)            # {1, 7}
print((a | b) - (a & b)) # {1, 4, 7}
```

- Intersection (`&`): in both sets.
- Union (`|`): in at least one set.
- Difference (`-`): in the first set but not in the second.
- Symmetric difference (`^`): in exactly one of the sets.

---

# OOP: Class Variables {.shrink}

```python
class Ticket:
    count = 0

    def __init__(self, zone):
        self.zone = zone
        Ticket.count += 1

t1 = Ticket("A")
t2 = Ticket("B")
t1.zone = "C"

print(t1.zone, t2.zone)  # C B
print(Ticket.count)      # 2
```

- `self.zone` is an instance variable, with a separate value for each object.
- `Ticket.count` is a class variable, shared through the class.
- Increment the class variable in the constructor to count objects created.

---

# OOP: Operator Overloading {.shrink}

```python
class Distance:
    def __init__(self, meters):
        self.meters = meters

    def __repr__(self):
        return str(self.meters)

    def __add__(self, other):
        if isinstance(other, Distance):
            return Distance(self.meters + other.meters)
        return Distance(self.meters + other)

a = Distance(15)
b = Distance(8)
c = a + b
d = c + 4
print(a, b, c, d)  # 15 8 23 27
```

Assume the other operand is a `Distance` or a number.

Each addition creates a new object. `print()` uses `__str__()` if defined, otherwise `__repr__()`.

---

# OOP: In-Place Operator Overloading

Add the following method to the `Distance` class:

```python
def __iadd__(self, other):
    self.meters += other
    return self
```

Assume that `other` is a number.

```python
a = Distance(15)
b = a
a += 5
print(a, b)  # 20 20
```

- `__add__()` and `__sub__()` define `+` and `-`.
- `__iadd__()` and `__isub__()` define `+=` and `-=`.
- In this example, the in-place operator modifies the existing object and returns `self`.

---

# OOP: Inheritance, Method Overriding, and `super()` {.shrink}

```python
class Course:
    def __init__(self, title, hours):
        self.title = title
        self.hours = hours

    def study_time(self):
        return self.hours * 2

class LabCourse(Course):
    def __init__(self, title, hours, lab_hours):
        super().__init__(title, hours)
        self.lab_hours = lab_hours

    def study_time(self):
        return super().study_time() + self.lab_hours
```

- `LabCourse` inherits from `Course`.
- `super().__init__()` initializes the parent class's attributes.
- The overridden `study_time()` reuses the parent class's implementation.

---

# NumPy: Array Creation and Slicing

```python
import numpy as np

a = np.ones((4, 5), dtype=int)
a[1:3, 1:4] = 0
print(a)
```

```text
[[1 1 1 1 1]
 [1 0 0 0 1]
 [1 0 0 0 1]
 [1 1 1 1 1]]
```

- `np.zeros((rows, cols))` and `np.ones((rows, cols))` create arrays.
- `a[r, :]` selects an entire row, while `a[:, c]` selects a column.
- The stop index in a slice is excluded.

---

# NumPy: Matrix Multiplication

```python
A = np.array([[1, 0, 2],
              [3, 1, 1]])
B = np.array([[2, 1],
              [1, 2],
              [0, 4]])

print(np.matmul(A, B))
```

```text
[[2 9]
 [7 9]]
```

- Input shapes: `(2, 3)` and `(3, 2)`. Result shape: `(2, 2)`.
- For example, `result[0, 1] = 1*1 + 0*2 + 2*4 = 9`.
- `np.matmul(A, B)` multiplies matrices. `A * B` performs element-wise multiplication when the shapes are compatible.

---

# pandas: DataFrame Operations {.shrink}

```python
import pandas as pd

df = pd.DataFrame({
    "item": ["pen", "book", "bag"],
    "price": [1000, 5000, 8000],
    "quantity": [3, 2, 1]
})

df["cost"] = df["price"] * df["quantity"]
print(df[df["cost"] >= 8000])
print(df["cost"].mean())
```

```text
   item  price  quantity   cost
1  book   5000         2  10000
2   bag   8000         1   8000
7000.0
```

Select columns by label, perform element-wise arithmetic, and select rows using a Boolean mask.

---

# Polymorphism {.shrink}

Polymorphism allows objects of different types to respond to the same method call in their own way.

Using the `Course` and `LabCourse` classes defined earlier:

```python
courses = [
    Course("Writing", 3),
    LabCourse("Programming", 3, 2)
]

for course in courses:
    print(course.title, course.study_time())
```

```text
Writing 6
Programming 8
```

The same call to `study_time()` runs a different implementation depending on the actual object.

---

# Object Association {.shrink}

A team **has** members. Store references to `Player` objects in a `Team` object.

```python
class Player:
    def __init__(self, name):
        self.name = name

class Team:
    def __init__(self):
        self.members = []

    def add_member(self, player):
        self.members.append(player)

p = Player("Alex")
team = Team()
team.add_member(p)
print(team.members[0].name)  # Alex
```

Association represents a relationship between objects (e.g., has-a), whereas inheritance represents an is-a relationship.

---

# Bubble Sort {.shrink}

```python
def bubble_sort(arr):
    n = len(arr)
    for i in range(n - 1):
        for j in range(n - i - 1):
            if arr[j] > arr[j + 1]:
                arr[j], arr[j + 1] = arr[j + 1], arr[j]
    return arr
```

Example: first pass on `[6, 2, 8, 1, 4]`.

```text
6, 2, 8, 1, 4
2, 6, 8, 1, 4  (swap 6 and 2)
2, 6, 1, 8, 4  (swap 8 and 1)
2, 6, 1, 4, 8  (swap 8 and 4)
```

Each pass moves the largest value in the unsorted part to its final position. The last `i` elements are already sorted.

---

# Binary Search {.shrink}

Binary search requires a sorted list.

```python
def binary_search(arr, target):
    left, right = 0, len(arr) - 1
    while left <= right:
        mid = (left + right) // 2
        if arr[mid] == target:
            return mid
        elif arr[mid] < target:
            left = mid + 1
        else:
            right = mid - 1
    return -1

arr = [2, 4, 6, 8, 10, 12]
print(binary_search(arr, 10))  # 4
print(binary_search(arr, 7))   # -1
```

If the middle value is too small, search to its right. If it is too large, search to its left.

---

# Variable-Length Arguments (`*args`)

```python
def total(*args):
    result = 0
    for value in args:
        result += value
    return result

print(total(2, 3))       # 5
print(total(2, 3, 4, 5)) # 14
print(total())           # 0
```

- `*args` accepts any number of positional arguments.
- Inside the function, `args` is a **tuple**.
- A regular parameter can precede `*args`, e.g., `def f(name, *args):`.

---

# Assignments and Labs

Make sure to double-check the Assignments and Lab materials.
The exam will include at least one question about one of the assignments,
and one from the lab materials.

---

# That's all!

Thank you!

* It was a great pleasure meeting y'all. :)
* Thank you for your hard work and participation.
* Keep coding, stay curious, and keep challenging yourselves!

Good luck on the final exam, and all the best in your future studies.


