---
subtitle: "- Lec 11: Strings and Dictionaries"
---

# Strings and Dictionaries

## Learning Objectives

- Create strings and dictionaries and access their contents.
- Apply indexing, slicing, and common string methods.
- Explain string immutability and its implications for function calls.
- Create, update, search, and remove dictionary entries.
- Iterate over dictionary keys, values, and key–value pairs.
- Build simple programs using strings and dictionaries.

---

## Strings

---

# What Is a String?

- A **string** (`str`) is an ordered sequence of characters.
- Enclose text in single (`'...'`) or double (`"..."`) quotation marks.
- Triple quotes can delimit strings spanning multiple lines.
- Like lists and tuples, strings support indexing, slicing, and iteration.
- Unlike lists, strings are **immutable**: individual characters cannot be replaced.

```python
first = "Python"
second = 'Programming'
empty = ""
multiline_message = """Hello,
CSED101
and Python!"""
```

---

# String Indexing

- The first character has index `0`.
- Negative indices count backward from the end of the string.
- An invalid index raises `IndexError`.

```python
word = "PYTHON"
print(word[0])   # P
print(word[2])   # T
print(word[-1])  # N
print(word[-2])  # O
```

---

# Visualizing String Indices

```{=latex}
\begin{center}
\begin{tikzpicture}[x=1.05cm,y=.9cm,every node/.style={font=\small}]
\foreach \i/\ch/\neg in {0/P/-6,1/Y/-5,2/T/-4,3/H/-3,4/O/-2,5/N/-1}{
  \draw[thick,fill=blue!8] (\i,0) rectangle ++(1,.85);
  \node at (\i+.5,.425) {\texttt{\ch}};
  \node[above] at (\i+.5,.85) {\texttt{\i}};
  \node[below] at (\i+.5,0) {\texttt{\neg}};
}
\node[left] at (0,1.2) {Index:};
\node[left] at (0,-.33) {Negative index:};
\end{tikzpicture}
\end{center}
```

- `word[0]` and `word[-6]` both return `'P'`.
- `word[5]` and `word[-1]` both return `'N'`.

---

# String Slicing

- `text[start:stop]` returns a substring.
- The character at `start` is included; the character at `stop` is excluded.
- Omitting a boundary means the beginning or end of the string.
- The optional third component specifies a step.

```python
text = "Programming"
print(text[0:4])  # Prog
print(text[4:])   # ramming
print(text[:3])   # Pro
print(text[::2])  # Pormig
print(text[::-1]) # gnimmargorP
```

---

# Visualizing String Slicing

The slice `text[1:4]` selects characters at indices `1`, `2`, and `3`.

```{=latex}
\begin{center}
\begin{tikzpicture}[x=1.15cm,y=.9cm,every node/.style={font=\small}]
\foreach \i/\ch in {0/P,1/Y,2/T,3/H,4/O,5/N}{
  \draw[thick,fill=blue!7] (\i,0) rectangle ++(1,.85);
  \node at (\i+.5,.425) {\texttt{\ch}};
  \node[above] at (\i+.5,.85) {\texttt{\i}};
}
\draw[red!75!black,very thick] (1,-.03) rectangle (4,.88);
\node[below] at (2.5,-.15) {\texttt{word[1:4] == "YTH"}};
\end{tikzpicture}
\end{center}
```

- The slice returns a **new string**; it does not modify the original.

---

# Strings and Lists: Similar Operations

Indexing and slicing work similarly for both types.

```python
numbers = [10, 20, 30, 40, 50]
print(numbers[0])    # 10
print(numbers[1:3])  # [20, 30]

text = "ABCDE"
print(text[0])       # A
print(text[1:3])     # BC
```

- Indexing a string returns a one-character string.
- Slicing a string returns a string; slicing a list returns a list.

---

# Concatenation and Repetition

- `+` concatenates strings into a new string.
- `*` repeats a string a specified number of times.
- Neither operation modifies the original string.

```python
first = "Hello"
second = " World"
print(first + second)  # Hello World
print("Hi! " * 3)      # Hi! Hi! Hi! 
print(first)           # Hello
```

---

# String Length and Membership

- `len(text)` returns the number of characters.
- `in` checks whether a substring occurs in a string.
- String membership tests are case-sensitive.

```python
text = "Python Programming"
print(len(text))              # 18
print("Python" in text)       # True
print("python" in text)       # False
print("Java" not in text)     # True
```

---

# Iterating over a String

A `for` loop visits the characters of a string in order.

```python
word = "CODE"
for ch in word:
    print(ch)
```

Output:

```text
C
O
D
E
```

- Use `range(len(word))` when you also need character indices.

---

# Example: Reversing a String

Write a program that reads a string and prints its characters in reverse order.

```python
text = input("Enter a string: ")
reversed_text = ""

for i in range(len(text) - 1, -1, -1):
    reversed_text += text[i]

print("Reversed:", reversed_text)
```

- The loop starts at the last valid index and moves backward.
- Alternatively, `text[::-1]` produces the reversed string.

---

# String Immutability

A string's existing characters cannot be changed by index assignment.

```python
word = "hello"
# word[0] = "H"  # TypeError
word = "H" + word[1:]
print(word)  # Hello
```

- `word[0] = "H"` attempts to modify the existing string.
- Concatenation creates a new string, and assignment makes `word` refer to it.

---

# Visualizing String Immutability

```{=latex}
\begin{center}
\begin{tikzpicture}[every node/.style={font=\small},>=stealth]
\node[draw,rounded corners,fill=gray!10,minimum width=1.5cm,minimum height=.65cm] (var) at (0,0) {\texttt{word}};
\node[draw,fill=blue!8,minimum width=2.4cm,minimum height=.65cm] (old) at (4,1) {\texttt{"hello"}};
\node[draw,fill=green!10,minimum width=2.4cm,minimum height=.65cm] (new) at (4,-1) {\texttt{"Hello"}};
\draw[->,thick,gray,dashed] (var.east) -- (old.west);
\draw[->,thick,blue!70!black] (var.east) -- (new.west);
\node[right] at (5.4,1) {old object};
\node[right] at (5.4,-1) {new object};
\end{tikzpicture}
\end{center}
```

- After `word = "H" + word[1:]`, `word` refers to a different string object.
- The original string object is not modified.

---

# String Methods: Changing Letter Case

String methods return **new strings**; they do not modify the original.

```python
text = "Python Programming"
print(text.upper())       # PYTHON PROGRAMMING
print(text.lower())       # python programming
print(text.capitalize())  # Python programming
print(text.title())       # Python Programming
print(text.swapcase())    # pYTHON pROGRAMMING
print(text)               # Python Programming
```

---

# String Methods: Checking Letter Case

- `isupper()` returns `True` if the string contains at least one letter and
  all its letters are uppercase.
- `islower()` similarly checks for lowercase characters.
- These methods return Boolean values.

```python
print("HELLO".isupper())  # True
print("hello".isupper())  # False
print("Hello".islower())  # False
print("hello".islower())  # True
```

---

# Splitting a String

- `split(separator)` divides a string at all occurrences of the separator.
- The result is a **list of strings**.
- Without an argument, `split()` separates at whitespace characters 
  (spaces, tabs, or newlines).

```python
date = "2026/10/13"
parts = date.split("/")
print(parts)     # ['2026', '10', '13']
print(parts[0])  # 2026

words = "Python is fun\nIsn't it?".split()
print(words)     # ['Python', 'is', 'fun', "Isn't", 'it?']
```

---

# Example: Formatting a Date {.shrink}

Read a date in `YYYY/MM/DD` format and display it as `YYYY-MM-DD`.

```python
date = input("Enter a date (YYYY/MM/DD): ")
parts = date.split("/")

print(f"{parts[0]}-{parts[1]}-{parts[2]}")
```

Example interaction:

```text
Enter a date (YYYY/MM/DD): 2026/10/13
2026-10-13
```

- This example assumes the user enters exactly three components.
- `split("/")` returns a list, which can be accessed by index.

---

# Example: Converting Letter Case

Write a function that converts uppercase letters to lowercase and vice versa.

```python
def convert_case(text):
    converted = ""
    for ch in text:
        if ch.islower():
            converted += ch.upper()
        elif ch.isupper():
            converted += ch.lower()
        else:
            converted += ch
    return converted

print(convert_case("Hello World!"))  # hELLO wORLD!
```

---

# Passing Strings to Functions

- A function parameter initially refers to the object passed by the caller.
- Reassigning a parameter does not reassign the caller's variable.
- Since strings are immutable, `+=` creates a new string instead of changing the existing one.

```python
def add_suffix(text):
    text += " World"
    print("Inside:", text)

message = "Hello"
add_suffix(message)          # Inside: Hello World
print("Outside:", message)  # Outside: Hello
```

---

# Comparing Mutable Lists and Immutable Strings {.shrink}

```python
def modify_list(values):
    values.append(4)

def modify_string(text):
    text += " World"

numbers = [1, 2, 3]
message = "Hello"

modify_list(numbers)
modify_string(message)

print(numbers)  # [1, 2, 3, 4]
print(message)  # Hello
```

- `append()` mutates the list shared by the caller and function.
- `+=` rebinds the local string parameter to a new string.

---

## Dictionaries

---

# What Is a Dictionary?

- A **dictionary** (`dict`) stores associations between **keys** and **values**.
- Each entry has the form `key: value`.
- Enclose entries in braces (`{}`), separated by commas.
- Dictionaries are **mutable**: entries can be added, updated, and removed.
- Unlike list indices, dictionary keys identify values by meaning.

```python
student = {"id": 1000, "name": "Alice", "major": "CSE"}
print(student["name"])  # Alice
```

---

# Creating Dictionaries

```python
student = {
    "id": 1000,
    "name": "Alice",
    "major": "Computer Science"
}
empty = {}

print(student)
print(empty)  # {}
```

- Keys can be immutable values (e.g., int, str, tuples of int or str).
- Each key is unique; values need not be unique.
- Python dictionaries preserve **insertion order** (Python 3.7+).

---

# Visualizing Key–Value Pairs

```{=latex}
\begin{center}
\begin{tikzpicture}[every node/.style={font=\small},>=stealth]
\foreach \y/\k/\v in {2/id/1000,1/name/Alice,0/major/CSE}{
  \node[draw,fill=blue!8,minimum width=2.2cm,minimum height=.65cm] (key\y) at (0,\y) {\texttt{\k}};
  \node[draw,fill=green!8,minimum width=2.8cm,minimum height=.65cm] (val\y) at (5,\y) {\texttt{\v}};
  \draw[->,thick] (key\y.east) -- (val\y.west);
}
\node[above] at (0,2.4) {Keys};
\node[above] at (5,2.4) {Values};
\end{tikzpicture}
\end{center}
```

- Each key maps to exactly one value.
- Access a value using its key, not its position.

---

# Accessing Dictionary Values

Use square brackets with a key to retrieve the associated value.

```python
student = {"id": 1000, "name": "Alice", "major": "CSE"}

print(student["id"])     # 1000
print(student["name"])   # Alice
print(student["major"])  # CSE
print(student["age"])    # KeyError
```

- `student["name"]` looks up the key `"name"`.
- Accessing a nonexistent key with `[]` raises `KeyError`.

---

# Adding and Updating Entries

- Assignment to a **new key** adds an entry.
- Assignment to an **existing key** replaces its value.

```python
student = {"id": 1000, "name": "Alice"}

student["major"] = "CSE"  # Add a new entry
student["name"] = "Bob"   # Update an existing entry

print(student)
# {'id': 1000, 'name': 'Bob', 'major': 'CSE'}
```

---

# Removing Dictionary Entries

- `del data[key]` removes the specified entry; a missing key raises `KeyError`.
- `pop(key)` removes an entry **and returns its value**.
- `clear()` removes all entries.

```python
scores = {"Alice": 90, "Bob": 85, "Cara": 95}

del scores["Bob"]
print(scores)  # {'Alice': 90, 'Cara': 95}

removed = scores.pop("Alice")
print(removed) # 90

scores.clear()
print(scores)  # {}
```

---

# Safe Lookup with `get()`

- `data.get(key)` returns the associated value if the key exists.
- If the key is absent, it returns `None` by default.
- `data.get(key, default)` returns the specified default instead.

```python
student = {"name": "Alice", "major": "CSE"}

print(student.get("name"))           # Alice
print(student.get("age"))            # None
print(student.get("age", "Unknown")) # Unknown
# print(student["age"])             # KeyError
```

---

# Checking Whether a Key Exists

- `key in dictionary` tests whether the `dictionary` contains the **key**.
- It does not search the values.

```python
student = {"name": "Alice", "major": "CSE"}

print("name" in student)    # True
print("Alice" in student)   # False
print("age" not in student) # True
```

- Good practice: Use membership tests before operations that require an existing key.

---

# Dictionary Views: `keys()`, `values()`, `items()`

```python
scores = {"Alice": 90, "Bob": 85}

print(scores.keys())
# dict_keys(['Alice', 'Bob'])

print(scores.values())
# dict_values([90, 85])

print(scores.items())
# dict_items([('Alice', 90), ('Bob', 85)])
```

- `keys()` provides a view of the keys.
- `values()` provides a view of the values.
- `items()` provides a view of `(key, value)` tuples.

---

# Dictionary Views Are Not Lists

- A **view** reflects changes made to the dictionary.
- It can be iterated over, but cannot be indexed like a list.
- Use `list()` to convert a dictionary view into a list.

```python
scores = {"Alice": 90, "Bob": 85}
names = scores.keys()
print(list(names))  # ['Alice', 'Bob']

scores["Cara"] = 95
print(list(names))  # ['Alice', 'Bob', 'Cara']
```

---

# Recap: Iterating over Dictionary Keys

A `for` loop over a dictionary visits its keys in insertion order.

```python
scores = {"Alice": 90, "Bob": 85, "Cara": 95}

for name in scores:
    print(name, scores[name])
```

Output:

```text
Alice 90
Bob 85
Cara 95
```

---

# Recap: Iterating over Key–Value Pairs

Use `items()` when both the key and value are needed.

```python
scores = {"Alice": 90, "Bob": 85, "Cara": 95}

for name, score in scores.items():
    print(f"{name}: {score}")
```

- Each element produced by `items()` is a two-element tuple.
- Tuple unpacking assigns its first element to `name` and second to `score`.

---

# Example: Student Records

A list of dictionaries can represent multiple students.

```python
students = [
    {"name": "Alice", "age": 20, "major": "CSE"},
    {"name": "Bob", "age": 21, "major": "Math"}
]

for student in students:
    print(student["name"], student["major"])
```

Output:

```text
Alice CSE
Bob Math
```

---

# Visualizing a List of Dictionaries

```{=latex}
\begin{center}
\begin{tikzpicture}[every node/.style={font=\small},>=stealth]
\node[draw,fill=gray!10,minimum width=1.7cm,minimum height=.65cm] (lst) at (0,0) {\texttt{students}};
\node[draw,fill=blue!8,minimum width=2.1cm,minimum height=.8cm] (a) at (4,1) {\texttt{students[0]}};
\node[draw,fill=blue!8,minimum width=2.1cm,minimum height=.8cm] (b) at (4,-1) {\texttt{students[1]}};
\draw[->,thick] (lst.east) -- (a.west);
\draw[->,thick] (lst.east) -- (b.west);
\node[right] at (5.25,1) {\texttt{\{name: Alice, age: 20\}}};
\node[right] at (5.25,-1) {\texttt{\{name: Bob, age: 21\}}};
\end{tikzpicture}
\end{center}
```

- The outer list stores student records.
- Each dictionary associates field names with their values.

---

# Example: Adding and Removing Students {.shrink}

```python
students = []

def add_student():
    name = input("Name: ")
    age = int(input("Age: "))
    major = input("Major: ")
    students.append({"name": name, "age": age,
                     "major": major})

def remove_student(name):
    for student in students:
        if student["name"] == name:
            students.remove(student)
            return True
    return False
```

- `add_student()` creates a dictionary and appends it to the list.
- `remove_student()` searches for a matching name and removes the record.
- This example assumes names uniquely identify students.

---

# Example: Displaying Students

```python
def print_students(students):
    if not students:
        print("No students registered.")
        return

    for student in students:
        print(f"Name: {student['name']}, "
              f"Age: {student['age']}, "
              f"Major: {student['major']}")
```

- The function receives a list of student dictionaries.
- Each iteration accesses the fields of one student.

---

# Example: A Simple Dictionary-Based Glossary {.shrink}

Build a glossary that lets users look up definitions and add new terms.

```python
glossary = {
    "variable": "A name referring to a value",
    "loop": "A statement that repeats code"
}

def search_term():
    term = input("Term to search: ")
    if term in glossary:
        print(glossary[term])
    else:
        print("Term not found.")

def add_term():
    term = input("New term: ")
    definition = input("Definition: ")
    glossary[term] = definition
```

---

# Example: Glossary Menu {.shrink}

```python
def main():
    while True:
        print("1. List  2. Add  3. Search  4. Delete  0. Exit")
        choice = input("Choice: ")
        if choice == "1":
            for term, meaning in glossary.items():
                print(f"{term}: {meaning}")
        elif choice == "2":
            add_term()
        elif choice == "3":
            search_term()
        elif choice == "4":
            term = input("Term to delete: ")
            if term in glossary:
                del glossary[term]
            else:
                print("Term not found.")
        elif choice == "0":
            break
        else:
            print("Invalid choice.")

if __name__ == "__main__":
    main()
```

---

# Example: Managing Test Scores {.shrink}

Use a dictionary to associate student names with their scores.

```python
scores = {}
while True:
    name = input("Student name (or 'exit'): ")
    if name.lower() == "exit":
        break
    scores[name] = float(input("Score: "))

if scores:
    average = sum(scores.values()) / len(scores)
    highest = max(scores.values())
    lowest = min(scores.values())
    print(f"Average: {average:.2f}")
    print(f"Highest: {highest:.2f}")
    print(f"Lowest: {lowest:.2f}")
```

- The dictionary provides direct access to a score using a student's name.
- The example assumes each name uniquely identifies a student.

---

# Dictionary Methods: Summary

| Operation | Purpose |
|---|---|
| `d[key]` | Access a value (raises `KeyError` if absent) |
| `d.get(key, default)` | Access a value with a fallback |
| `d[key] = value` | Add or update an entry |
| `del d[key]` | Delete an entry |
| `d.pop(key)` | Remove an entry and return its value |
| `d.clear()` | Remove all entries |
| `d.keys()` | View the keys |
| `d.values()` | View the values |
| `d.items()` | View key–value tuples |

---

# Comparing Strings, Lists, Tuples, and Dictionaries

| Property | String | List | Tuple | Dictionary |
|---|:---:|:---:|:---:|:---:|
| Ordered | Yes | Yes | Yes | Yes* |
| Mutable | No | Yes | No | Yes |
| Access by integer index | Yes | Yes | Yes | No |
| Access by key | No | No | No | Yes |
| Supports iteration | Yes | Yes | Yes | Yes |

*Dictionaries preserve insertion order only in Python 3.7 and later.*

- Choose a **string** for text, a **list** for a mutable sequence, a **tuple**
  for an immutable sequence, and a **dictionary** for key–value associations.

---

# Summary

- Strings are immutable sequences of characters.
- Indexing, slicing, concatenation, and methods allow strings to be processed without changing existing string objects.
- Dictionaries are mutable collections of unique keys mapped to values.
- Use `get()` for lookup with a fallback and `items()` to iterate over key–value pairs.
- Lists of dictionaries provide a convenient way to represent collections of records.

