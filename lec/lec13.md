---
subtitle: "- Lec 13: Midterm Exam Preparation"
---

# Midterm Review

* Let's follow Q1-Q12 of the Fall 2025 midterm.

---

## Q1. Predicting Code Output

---

# Q1: Indexing and Slicing

- Indices begin at `0`; negative indices count from the end.
- A slice `seq[start:stop:step]` includes `start` but excludes `stop`.
- A negative step traverses backward.

```python
s = "ABCDEFG"
print(s[-1])     # G
print(s[1:6:2])  # BDF
print(s[::-2])   # GECA
```

---

# Q1: Mutable and Immutable Sequences

- Lists are **mutable**: elements can be replaced.
- Tuples and strings are **immutable**: item assignment raises `TypeError`.
- Concatenation creates a new sequence.

```python
values = [1, 2]
other = values + [3]
other[0] = 9
print(values)  # [1, 2]
print(other)   # [9, 2, 3]

point = (1, 2)
# point[0] = 9  # TypeError
```

---

# Q1: Aliasing and Copying

- `b = a` makes both names refer to the same list.
- `a.copy()` makes a **shallow copy**: nested mutable objects may remain shared.
- `copy.deepcopy(a)` recursively copies nested objects.

```python
import copy

a = [[1], [2]]
b = a.copy()
c = copy.deepcopy(a)
a[0].append(99)
print(b)  # [[1, 99], [2]]
print(c)  # [[1], [2]]
```

---

# Q1: Comparisons and Nested Lists

- `a < b < c` means `a < b and b < c` (the middle operand is evaluated once).
- `and`, `or`, and `not` combine Boolean conditions.
- A list can contain other lists; assigning an outer element differs from changing a nested list.

```python
print(2 < 3 == 3)  # True
print(2 == 3 < 4)  # False

row = [10, 20]
table = [row, [30, 40]]
table[0] = 0
row[0] = 99
print(table)  # [0, [30, 40]]
```

---

## Q2. Functions and Variable Behavior

---

# Q2: Arguments, Parameters, and Return Values

- Positional arguments are matched to parameters **in order**.
- A function can `print()` a value, `return` a value, or both.
- A returned value affects the caller only when it is used or assigned.

```python
def combine(a, b, c):
    return f"{a}-{b}-{c}"

x, y, z = "red", "blue", "green"
print(combine(z, x, y))  # green-red-blue
```

---

# Q2: Mutation vs. Reassignment

- A parameter initially refers to the argument's object.
- Mutating a list through a parameter changes the caller's list.
- Reassigning a parameter only changes the local binding.
- Strings cannot be mutated in place.

```python
def update(items):
    items.append(4)
    items = [100]
    print(items)

nums = [1, 2]
update(nums)  # [100]
print(nums)   # [1, 2, 4]
```

---

# Q2: Local and Global Variables

- A variable assigned inside a function is local by default.
- Use `return` to pass a computed result to the caller.
- `global` permits reassignment of a module-level variable from a function.

```python
def add(a, b):
    total = a + b
    return total

total = 0
total = add(4, 6)
print(total)  # 10
```

---

## Q3. Tracing Loops

---

# Q3: `range()`, `break`, and `continue`

- `range(start, stop, step)` excludes `stop`; a negative step counts backward.
- `continue` skips the remainder of the current iteration.
- `break` exits the nearest enclosing loop.
- After a loop, the loop variable retains its last assigned value (if any).

```python
result = 0
for i in range(7, 1, -1):
    if i % 2 == 0:
        continue
    result += i
    if i == 3:
        break
print(result, i)  # 15 3
```

---

# Q3: Independent `if` vs. `elif`

- Separate `if` statements can **both** execute.
- In an `if`/`elif` chain, only the first matching branch executes.
- Indentation determines which `elif` belongs to which `if`.

```python
x = 6
count = 0
if x % 2 == 0:
    count += 1
if x % 3 == 0:
    count += 1
elif x > 0:
    count += 10
print(count)  # 2
```

---

## Q4. Conditional Loops

---

# Q4: Building a `while` Loop

- `while condition:` repeats while the condition is true.
- `while True:` continues until a `break` (or other exit).
- Update state only when the intended action succeeds.
- Check the termination condition **after** relevant updates.

```python
stock = 3
while True:
    amount = int(input("Payment: "))
    if amount < 200:
        print("Insufficient payment")
        continue
    stock -= 1
    print("Item dispensed")
    if stock == 0:
        break
```

---

## Q5. Nested Loops and Patterns

---

# Q5: Understanding Nested Loops

- The **outer** loop controls rows or rounds.
- The **inner** loop runs completely for each outer-loop iteration.
- `print(..., end="")` stays on the same line; `print()` starts a new line.

```python
for row in range(1, 4):
    for col in range(1, 5):
        print(row * col, end=" ")
    print()
```

```text
1 2 3 4
2 4 6 8
3 6 9 12
```

---

# Q5: Pattern Generation

- Use the row number to determine the number of characters.
- Use `(row + col) % 2` to alternate symbols in a checkerboard.
- Check whether the first position should be even or odd.

```python
n = 4
for row in range(n):
    for col in range(n):
        if (row + col) % 2 == 0:
            print("o", end=" ")
        else:
            print("x", end=" ")
    print()
```

---

## Q6. Functions and Game Logic

---

# Q6: Random Numbers and Accumulated State

- `random.randint(a, b)` returns an integer from `a` through `b`, inclusive.
- A helper function can update a score and **return** the new value.
- For two players, update both scores before checking the round's outcome.
- Consider a tie when both meet the winning threshold.

```python
import random

def take_turn(score):
    score += random.randint(1, 6)
    return score

score1, score2 = 0, 0
while score1 < 15 and score2 < 15:
    score1 = take_turn(score1)
    score2 = take_turn(score2)
```

---

## Q7. Conditions and Nested Dictionaries

---

# Q7: Nested Conditions

- Use `and` to require several conditions simultaneously.
- Use `<=` and `<` carefully at interval boundaries.
- Use nested `if` statements to combine categories.

```python
hour = 16
mood = "good"
if 9 <= hour <= 14:
    choice = "coffee" if mood == "good" else "tea"
elif 15 <= hour <= 20:
    choice = "juice" if mood == "good" else "water"
else:
    choice = "unavailable"
```

---

# Q7: Dictionary Membership and Access

- `key in dictionary` checks **keys**, not values.
- Check membership before using `dictionary[key]` to avoid `KeyError`.
- Access nested entries with successive keys.

```python
menu = {"tea": {"price": 2500, "stock": 2}}
drink = "tea"
if drink not in menu:
    print("Not available")
elif menu[drink]["stock"] == 0:
    print("Sold out")
else:
    print(menu[drink]["price"])  # 2500
```

---

## Q8. Lists and Simulation

---

# Q8: Simulating Multiple Participants

- Store each participant's state in a list.
- Use `range(len(states))` to update elements by index.
- Check for a winner **after a complete round** if all participants act each round.
- Return multiple results as a tuple and unpack them at the call site.

```python
def first_finished(positions, goal):
    for i in range(len(positions)):
        if positions[i] >= goal:
            return i
    return -1

positions = [8, 10, 10]
print(first_finished(positions, 10))  # 1
```

---

# Q8: Sentinel Values and Display Limits

- A **sentinel** such as `-1` can mean "no winner yet."
- Keep the actual state separate from a capped display value.
- String repetition can visualize a position.

```python
positions = [3, 7, 12]
for i in range(len(positions)):
    shown = min(positions[i], 10)
    print(f"Player {i + 1}: " + "*" * shown)
```

---

## Q9. Dictionary Construction

---

# Q9: Generating Unique Values

- Keep track of previously used values.
- Retry when a generated value already exists.
- Add a new value to the used collection only after it passes the check.
- Formatting such as `f"{n:03d}"` adds leading zeros.

```python
import random
used = []
while len(used) < 4:
    code = f"{random.randint(0, 999):03d}"
    if code in used:
        continue
    used.append(code)
```

---

# Q9: Constructing and Merging Dictionaries

- Start with `{}` and add entries using `result[key] = value`.
- `for key, value in d.items():` traverses key–value pairs.
- Use a key from one dictionary to look up related information in another.

```python
name_to_id = {"Ana": "01", "Ben": "02"}
id_to_email = {"01": "ana1", "02": "ben2"}
result = {}
for name, sid in name_to_id.items():
    result[sid] = [name, id_to_email[sid]]
print(result)
```

---

## Q10. Data Aggregation

---

# Q10: Counting Occurrences

- A loop can unpack each `(name, choice)` tuple.
- Use a dictionary to count occurrences of each choice.
- Initialize a count when a key is first encountered; increment it afterward.

```python
votes = [("Ana", "mint"), ("Ben", "vanilla"), ("Cal", "mint")]
counts = {}
for name, flavor in votes:
    if flavor not in counts:
        counts[flavor] = 0
    counts[flavor] += 1
print(counts)  # {'mint': 2, 'vanilla': 1}
```

---

# Q10: Computing Totals and Missing Items

- Iterate over `orders.items()` to get both item and quantity.
- Check membership in the price dictionary before accessing a price.
- Accumulate `price * quantity`; record missing items separately.

```python
prices = {"mint": 3000, "vanilla": 3500}
orders = {"mint": 2, "peach": 1}
total, missing = 0, []
for flavor, quantity in orders.items():
    if flavor in prices:
        total += prices[flavor] * quantity
    else:
        missing.append(flavor)
print(total, missing)  # 6000 ['peach']
```

---

## Q11. Reading and Processing Files

---

# Q11: Reading Structured Text

- `with open(filename, "r", encoding="utf-8") as f:` opens a text file and closes it automatically.
- `for line in f:` processes one line at a time.
- `split()` separates whitespace-delimited fields into strings.
- Convert numeric fields using `int()` or `float()`.

```python
# Each input line: student_id score1 score2
with open("scores.txt", "r", encoding="utf-8") as f:
    for line in f:
        sid, a, b = line.split()
        average = (int(a) + int(b)) / 2
        print(f"{sid} {average:.1f}")
```

---

# Q11: Grading Rules and Precedence

- Test exceptional rules **before** general grade thresholds.
- Use `or` when either score can trigger a special case.
- Order `if`/`elif` branches from highest threshold downward.
- Return multiple results as `return average, grade`.

```python
def grade(a, b):
    avg = (a + b) / 2
    if a < 50 or b < 50:
        letter = "F"
    elif avg >= 90:
        letter = "A"
    elif avg >= 80:
        letter = "B"
    else:
        letter = "C"
    return avg, letter
```

---

## Q12. File I/O and Input Validation

---

# Q12: Validation and File Operations

- Repeat a prompt until the user enters an accepted choice.
- `os.path.exists(path)` checks whether a path exists; it does not guarantee it can be read.
- Opening with `"r"` reads an existing file; `"w"` creates or overwrites a file.
- Prefer `with` to ensure files are closed.

```python
choice = ""
while choice not in ("1", "2"):
    choice = input("1. Encode 2. Decode: ")
    if choice not in ("1", "2"):
        print("Invalid input!")
```

---

# Q12: Character Conversion and File Loops

- `ord(ch)` converts a character to its Unicode code point.
- `chr(n)` converts a valid code point to a character.
- `readline()` returns `""` at end-of-file (EOF).
- `write()` does **not** add a newline automatically.

```python
print(ord("A"))  # 65
print(chr(66))    # B

with open("input.txt", "r", encoding="utf-8") as f:
    while True:
        line = f.readline()
        if line == "":
            break
        print(line, end="")
```

---

# Q12: Recognizing Errors

- `FileNotFoundError`: opening a missing file for reading.
- `ValueError`: invalid conversion, such as `int("abc")`.
- `IndexError`: indexing outside a sequence.
- `KeyError`: accessing a nonexistent dictionary key.
- `TypeError`: invalid operation, such as assigning to a tuple element.
- `try`/`except` can handle expected exceptions when appropriate.

---

## Final Checklist

---

# Midterm Study Checklist

- **Q1–Q3:** Can you trace expressions, references, function calls, and loop control by hand?
- **Q4–Q6:** Can you build correct termination conditions and nested loops?
- **Q7–Q10:** Can you manipulate nested data and accumulate results correctly?
- **Q11–Q12:** Can you parse file contents, apply conditions, and write output?
- For every problem: check **types, indentation, boundaries, and return values**.

**Practice:** Rework the 2025 exam without running the code first. Then verify your reasoning in Python.
