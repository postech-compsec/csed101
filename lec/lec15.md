---
subtitle: "- Lec 15: Sets and Data Structures Wrap-Up"
---

# Sets and Data Structures Wrap-Up

## Learning Objectives

- Create sets and explain why they contain no duplicate elements.
- Add, remove, and test membership of set elements.
- Apply union, intersection, and difference operations.
- Compare strings, lists, tuples, dictionaries, and sets.
- Choose an appropriate data structure for a given problem.

---

## Sets

---

# What Is a Set?

A **set** is a collection of **unique elements**.

- Duplicate elements are automatically removed.
- Sets are **unordered**: elements have no fixed positions or indices.
- Sets are **mutable**: elements can be added or removed.

```python
numbers = {1, 2, 3, 2, 1}
print(numbers == {1, 2, 3})  # True
```

- The order in which a set is printed is not guaranteed.

---

# Creating Sets

Use braces (`{...}`) or the `set()` constructor.

```python
colors = {"red", "green", "blue"}
numbers = set([1, 2, 3, 4, 5, 1, 2, 3])

print(numbers == {1, 2, 3, 4, 5})  # True
```

- `set(iterable)` creates a set from the iterable's elements.
- Repeated values appear only once in the resulting set.
- Use `set()` for an **empty set**: `{}` creates an empty dictionary.

```python
empty_set = set()
empty_dict = {}
```

---

# Sets Do Not Support Indexing

Unlike lists and tuples, sets have no element positions.

```python
numbers = {10, 20, 30}

print(20 in numbers)  # True
# print(numbers[0])   # TypeError
```

- Use `in` to check whether an element belongs to a set.
- You can iterate over a set, but **not in a guaranteed order**.

```python
for number in numbers:
    print(number)  # Order may vary
```

---

# Adding Elements: `add()` and `update()`

- `add(x)` adds **one element** to a set.
- `update(iterable)` adds **all elements** from an iterable.
- Adding an element already present has no effect.

```python
my_set = set()
my_set.add(1)
my_set.add(2)
my_set.add(3)
my_set.update([1, 3, 4, 5, 6, 7])

print(my_set == {1, 2, 3, 4, 5, 6, 7})  # True
```

---

# Removing Elements

- `remove(x)` removes `x`; raises `KeyError` if `x` is absent.
- `discard(x)` removes `x` if present; does nothing otherwise.
- `clear()` removes all elements.

```python
numbers = {10, 20, 30, 40}
numbers.remove(20)
numbers.discard(99)

print(numbers == {10, 30, 40})  # True

numbers.clear()
print(numbers)  # set()
```

---

# Set Operations

Let `A = {1, 2, 3}` and `B = {2, 3, 4}`.

| Operation | Meaning | Result |
|---|---|---|
| Union (`A | B`) | In either set | `{1, 2, 3, 4}` |
| Intersection (`A & B`) | In both sets | `{2, 3}` |
| Difference (`A - B`) | In A but not B | `{1}` |

- Set operations produce new sets; `A` and `B` remain unchanged.

---

# Union: Elements in Either Set

Union combines the elements from both sets, without duplicates.

```python
A = {1, 2, 3}
B = {2, 3, 4}

print(A.union(B) == {1, 2, 3, 4})  # True
print((A | B) == {1, 2, 3, 4})    # True
```

- `A.union(B)` and `A | B` give the same result for two sets.

---

# Intersection: Elements in Both Sets

Intersection keeps only elements shared by both sets.

```python
A = {1, 2, 3}
B = {2, 3, 4}

print(A.intersection(B) == {2, 3})  # True
print((A & B) == {2, 3})            # True
```

- Use intersection to find common items.

---

# Difference: Elements in One Set Only

`A - B` keeps elements in `A` that are **not** in `B`.

```python
A = {1, 2, 3}
B = {2, 3, 4}

print(A.difference(B) == {1})  # True
print((A - B) == {1})          # True
print((B - A) == {4})          # True
```

- **Order matters:** `A - B` and `B - A` can give different results.

---

# Example: Finding Unique Values

Suppose a list contains repeated student names. How many distinct names appear?

```python
names = ["Alice", "Bob", "Alice", "Cara", "Bob"]

unique_names = set(names)
print(len(unique_names))  # 3
```

- Converting a list to a set removes duplicates.
- **Do not** use a set if you need to preserve the original order or repeated entries.

---

# Example: Finding Common Interests

Find the interests shared by two students.

```python
alice = {"music", "coding", "soccer"}
bob = {"coding", "gaming", "music"}

common = alice & bob
print(common == {"music", "coding"})  # True
```

- The intersection operator (`&`) finds the common elements directly.

---

# Which Values Can Be Set Elements?

Set elements must be **hashable**.

- Common valid elements: integers, strings, and tuples containing only hashable elements.
- Lists, dictionaries, and sets cannot be elements of an ordinary set.

```python
items = {10, "Python", (1, 2)}
# items.add([3, 4])  # TypeError: unhashable type: 'list'
```

- Like dictionary keys, set elements must be hashable.

---

## Data Structures Wrap-Up

---

# Five Data Structures at a Glance

| Type | Example | Main purpose |
|---|---|---|
| String (`str`) | `"hello"` | Store text |
| List (`list`) | `[1, 2, 2]` | Store an ordered, changeable collection |
| Tuple (`tuple`) | `(10, 20)` | Store an ordered, fixed collection |
| Dictionary (`dict`) | `{"a": 1}` | Associate keys with values |
| Set (`set`) | `{1, 2, 3}` | Store unique elements |

---

# Comparing Their Properties {.shrink}

| Property | String | List | Tuple | Dictionary | Set |
|---|:---:|:---:|:---:|:---:|:---:|
| Mutable | No | Yes | No | Yes | Yes |
| Preserves order | Yes | Yes | Yes | Yes* | No |
| Allows duplicates | Yes | Yes | Yes | Values: yes; keys: no | No |
| Integer indexing | Yes | Yes | Yes | No | No |
| Membership with `in` | Substring | Element | Element | Key | Element |

*Dictionaries preserve insertion order (Python 3.7+).*

---

# Choosing a Data Structure

Ask what your program needs to do:

- **Store or process text?** Use a **string**.
- **Keep items in order and modify them?** Use a **list**.
- **Represent a fixed sequence of values?** Use a **tuple**.
- **Look up values using meaningful keys?** Use a **dictionary**.
- **Keep only distinct items or perform set operations?** Use a **set**.

---

# Example: One Problem, Different Structures

Suppose we are recording students enrolled in a class.

```python
# Preserve registration order (and repeated entries)
registrations = ["Alice", "Bob", "Alice"]

# Store each student only once
students = {"Alice", "Bob"}

# Associate each student with a score
scores = {"Alice": 90, "Bob": 85}
```

- The right structure depends on **what information matters**.

---

# Example: Combining Data Structures

A list of dictionaries can represent multiple student records.

```python
students = [
    {"name": "Alice", "courses": {"CSED101", "MATH101"}},
    {"name": "Bob", "courses": {"CSED101", "PHYS101"}}
]

print(students[0]["name"])  # Alice
print("CSED101" in students[1]["courses"])  # True
```

- **List:** keeps records in order.
- **Dictionary:** gives each field a meaningful name.
- **Set:** prevents duplicate course names within a record.

---

# Practice: Choose the Best Data Structure

Which structure would you choose for each task, and why?

1. Store the characters of a user's message.
2. Record daily temperatures in chronological order.
3. Represent a point with fixed `(x, y)` coordinates.
4. Associate product names with their prices.
5. Find which courses two students are both taking.

---

# Practice: Suggested Answers

1. **String:** represents text.
2. **List:** preserves order and supports updates.
3. **Tuple:** represents a fixed group of coordinates.
4. **Dictionary:** maps product names to prices.
5. **Set:** intersection finds common courses.

- More than one structure can sometimes work; choose based on the operations you need.

---

# Summary

- **Sets** store unique elements without a guaranteed order.
- `add()`, `update()`, `remove()`, and `discard()` modify sets.
- Union (`|`), intersection (`&`), and difference (`-`) compare sets.
- Strings, lists, tuples, dictionaries, and sets solve different problems.
- Choose a data structure based on **ordering, mutability, uniqueness, and access patterns**.
