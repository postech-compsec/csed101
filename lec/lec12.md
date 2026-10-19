---
subtitle: "- Lec 12: Files and Exceptions"
header-includes:
  - \usepackage{tikz}
  - \usetikzlibrary{positioning,shapes.geometric}
---

# Files and Exceptions

## Learning Objectives

- Explain how file input/output differs from console input/output.
- Open text files in read, write, and append modes.
- Read files using `read()`, `readline()`, and iteration.
- Write files using `write()` and `writelines()`.
- Use the `with` statement to close files reliably.
- Handle common errors with `try` and `except`.
- Develop programs that process text files.

---

## File Input and Output

---

# Why Use Files?

- Variables store data while a program is running.
- A **file** allows a program to save data for later use.
  - File input reads previously stored data from a file into a program.
  - File output saves data produced by a program to a file.

---

# Console I/O vs. File I/O

- `input()` reads text from **standard input**, usually the keyboard.
- `print()` writes to **standard output**, usually the terminal.
- File objects provide methods such as `read()` and `write()`.

```{=latex}
\begin{center}
\begin{tikzpicture}[>=stealth,thick,every node/.style={font=\small},
 endpoint/.style={draw,rounded corners,minimum width=2.8cm,minimum height=.95cm,fill=blue!7},
 programbox/.style={draw,rounded corners,minimum width=3cm,minimum height=2.4cm,fill=gray!10}]
\node[programbox] (p) at (0,0) {Python program};
\node[endpoint] (keyboard) at (-4,1) {Keyboard / \texttt{input()}};
\node[endpoint] (diskin) at (-4,-1) {File / \texttt{read()}};
\node[endpoint] (screen) at (4,1) {Terminal / \texttt{print()}};
\node[endpoint] (diskout) at (4,-1) {File / \texttt{write()}};
\draw[->] (keyboard.east) -- (p.west |- keyboard.east);
\draw[->] (diskin.east) -- (p.west |- diskin.east);
\draw[->] (p.east |- screen.west) -- (screen.west);
\draw[->] (p.east |- diskout.west) -- (diskout.west);
\end{tikzpicture}
\end{center}
```

---

# The File I/O Workflow

A typical file operation has three steps:

1. **Open** a file and specify how it will be used.
2. **Read** from or **write** to the file.
3. **Close** the file to release resources.

```{=latex}
\begin{center}
\begin{tikzpicture}[>=stealth,node distance=1.15cm,every node/.style={font=\small},
 stepbox/.style={draw,rounded corners,minimum width=2.6cm,minimum height=1.1cm,fill=blue!8,align=center}]
\node[stepbox] (o) {1. Open\\\texttt{open()}};
\node[stepbox,right=of o] (rw) {2. Process\\\texttt{read()/write()}};
\node[stepbox,right=of rw] (c) {3. Close\\\texttt{close()}};
\draw[->,thick] (o)--(rw);
\draw[->,thick] (rw)--(c);
\end{tikzpicture}
\end{center}
```

- The `with` statement will automate the third step.

---

# Opening a File

Use `open(filename, mode, encoding)` to obtain a **file object**.

```python
file_ = open("notes.txt", "r", encoding="utf-8")
content = file_.read()
file_.close()
```

- `"notes.txt"` is the filename of the file to open.
- `"r"` requests **read mode**.
- `encoding="utf-8"` specifies how text is represented in the file.
  - We will use UTF-8 encoding throughout this course.
- Variable `file_` holds reference to the opened file object.
- Reading a nonexistent file raises `FileNotFoundError`.

---

# File Opening Modes

| Mode | Description | If the file does not exist |
|:-:|----------|------|
| `"r"`  | **Read** an existing file. This is the default mode. | Raises `FileNotFoundError`. |
| `"w"`  | **Write** to a file. If it already exists, its contents are erased when opened. | Creates a new file. |
| `"r+"` | **Read and write** mode. | Raises `FileNotFoundError`. |
| `"a"`  | **Append** data to the end of a file without erasing existing contents. | Creates a new file. |
| `"x"`  | **Create** a new file, but refuse to overwrite an existing one. | Creates a new file. |

---

# Caution: Write Mode Overwrites Files

```python
file_ = open("notes.txt", "w", encoding="utf-8")
file_.write("First line\n")
file_.close()
```

Running this code a second time **replaces** the previous file contents.

---

# Caution: Write Mode Overwrites Files - Use Append Mode Instead

```python
file_ = open("notes.txt", "a", encoding="utf-8")
file_.write("Another line\n")
file_.close()
```

- Append mode adds text at the **end** of an existing file.
- Choose the mode before opening the file to avoid accidental data loss.

---

# The `with` Statement

The `with` statement manages a resource, such as an open file, for the duration of an indented block.

```python
with open("notes.txt", "r", encoding="utf-8") as file_:
    content = file_.read()

print(content)
```

- `open(...)` opens the file and returns a **file object**.
- `as file_` assigns that object to the variable `file_`.
- The indented statements use the open file.
- When execution leaves the block, the file is **closed automatically**.

---

# Why Use `with`?

Without `with`, we must explicitly close the file:

```python
file_ = open("notes.txt", "r", encoding="utf-8")
content = file_.read()
file_.close()
```

With `with`, Python takes care of closing it:

```python
with open("notes.txt", "r", encoding="utf-8") as file_:
    content = file_.read()
```

- `with` automatically closes the file, even if an error or exception occurs.
  - However, it does not handle the error itself. More on this later.
- Prefer using `with` when working with files.

Q) Why is closing file important? We will come back to this later.

---

# Scope of the `with` Block

```python
with open("notes.txt", "r", encoding="utf-8") as file_:
    content = file_.read()  # File is open here.
# closed here
print(file_.closed)  # True: the block has ended.
print(content)       # The string remains available.
```

- Indentation determines which statements belong to the `with` block.
- The file object is closed after the block, but variables such as `content` remain accessible.
- Calling `file_.read()` after the file is closed raises `ValueError`.

---

# How `with` Manages a File

```{=latex}
\begin{center}
\begin{tikzpicture}[>=stealth,node distance=.9cm,every node/.style={font=\small},
 stepbox/.style={draw,rounded corners,minimum width=3.6cm,minimum height=.72cm,fill=blue!7,align=center}]
\node[stepbox] (a) {Enter \texttt{with} block: open file};
\node[stepbox,below=of a] (b) {Execute indented statements};
\node[stepbox,below=of b] (c) {Leave block: close file};
\draw[->,thick] (a)--(b);
\draw[->,thick] (b)--(c);
\node[right=1.1cm of b,align=left] (err) {Normal completion\\or exception};
\draw[->,dashed] (err.south) |- (c.east);
\end{tikzpicture}
\end{center}
```

- File cleanup occurs when leaving the block, whether normally or because of an exception.

---

# Reading an Entire File: `read()`

Suppose `message.txt` contains:

```text
Hello
Python
```

Read the entire file into one string:

```python
with open("message.txt", "r", encoding="utf-8") as file_:
    content = file_.read()

print(repr(content))  # 'Hello\nPython\n'
```

- `read()` returns a string containing the remaining file contents.
- Newline characters (`\n`) are included.
- [Note] `repr()` displays the string with quotes and escape sequences
  (such as `\n`), making newline characters easier to identify.

---

# Reading One Line: `readline()`

```python
with open("message.txt", "r", encoding="utf-8") as file_:
    first = file_.readline()
    second = file_.readline()
    third = file_.readline()

print(repr(first))   # 'Hello\n'
print(repr(second))  # 'Python\n'
print(repr(third))   # ''
```

- Each call reads the **next line**.
- The newline character is retained if present.
- At the end of the file, `readline()` returns the empty string `""`.

---

# Reading Position and End of File (EOF)

The file object keeps track of the current reading position.


```{=latex}
\begin{center}
\begin{tikzpicture}[x=2cm,y=.9cm,every node/.style={font=\small}]
\foreach \x/\s in {0/{Hello\textbackslash n},1/{Python\textbackslash n},2/{EOF}}{
 \draw[thick,fill=blue!7] (\x,0) rectangle ++(1.0,.9);
 \node at (\x+.4,.45) {\texttt{\s}};
}
\draw[->,red!70!black,thick] (1.05,1.6)--(1.05,1.02);
\node[above,red!70!black] at (1.73,1.6) {After first \texttt{readline()}};
\end{tikzpicture}
\end{center}
```

- A second call to `readline()` continues where the first call stopped.
- Once the end is reached, further reads return `""`.

---

# Reading Every Line with `while`

```python
with open("message.txt", "r", encoding="utf-8") as file_:
    while True:
        line = file_.readline()
        if line == "":
            break
        print(line, end="")
```

- The loop continues until `readline()` reaches the end of the file.
- `end=""` avoids adding another newline when the line already contains one.
- This works for files with any number of lines.

---

# Reading Every Line with `for`

A `for` loop provides a simpler way to read a text file line by line.

```python
with open("message.txt", "r", encoding="utf-8") as file_:
    for line in file_:
        print(line, end="")
```

- The file object is **iterable**.
- Each iteration produces the next line.
- The loop stops automatically at the end of the file.
- This is usually preferable to repeatedly calling `readline()`.

---

# Reading All Lines: `readlines()`

```python
with open("message.txt", "r", encoding="utf-8") as file_:
    lines = file_.readlines()

print(lines)  # ['Hello\n', 'Python\n']
```

- `readlines()` returns a **list of strings**.
- Each element represents one line, including its newline if present.
- Example code to pretty print the list:
```python
for line in lines:
    print(line, end="")
```

---

# Comparing File Reading Methods

| Method | Result | Typical use |
|---|---|---|
| `read()` | One string | Small files; whole text |
| `readline()` | One line as a string | Manual line-by-line control |
| `readlines()` | List of strings | Store all lines for later processing |
| `for line in file_` | One line per iteration | Process files incrementally |

- All methods read from the **current position**.
- Choose the method based on how the program will use the data.

---

# Writing Text with `write()`

```python
with open("greeting.txt", "w", encoding="utf-8") as file_:
    file_.write("Hello\n")
    file_.write("Python\n")
```

The file now contains:

```text
Hello
Python
```

- `write()` writes a string to the file.
- It **does not automatically add a newline**.
- Use `\n` when you want to start a new line.

---

# Writing Multiple Strings: `writelines()`

```python
lines = ["Alice\n", "Bob\n", "Charlie\n"]

with open("names.txt", "w", encoding="utf-8") as file_:
    file_.writelines(lines)
```

- `writelines()` writes the strings from a list (or another iterable) in order.
- It does **not** add newline characters automatically.

```python
with open("names.txt", "w", encoding="utf-8") as file_:
    file_.writelines(["Alice", "Bob", "Charlie"])
# File contents: AliceBobCharlie
```

---

# Closing Files with `close()`

```python
file_ = open("output.txt", "w", encoding="utf-8")
file_.write("Saved!\n")
file_.close()
```

- `close()` releases resources associated with the file.
- Closing a file ensures that any data waiting to be written is saved.
- If an error occurs before `close()`, it may never execute.

Why do we need to close files?

- Save data properly: Closing a file ensures that any data waiting to be
  written is saved.
- Free up resources: Closing a file releases resources used (e.g., memory).


---

# Example: Save User Input to a File {.shrink}

Write a program that repeatedly asks the user for a line of text, saves each nonempty line to `notes.txt`, and stops when the user presses Enter without typing anything.

```python
with open("notes.txt", "w", encoding="utf-8") as file_:
    while True:
        line = input("Enter a line (blank to stop): ")
        if line == "":
            break
        file_.write(line + "\n")

print("Notes saved.")
```

- `"w"` creates or overwrites `notes.txt`.
- The program adds `\n` after each entered line.
- The file closes automatically when the loop finishes.

---

# Example: Append to an Existing File

Modify the previous program to preserve existing notes.

```python
with open("notes.txt", "a", encoding="utf-8") as file_:
    while True:
        line = input("Enter a line (blank to stop): ")
        if line == "":
            break
        file_.write(line + "\n")
```

- `"a"` writes new data at the end of the file.
- Previous contents remain unchanged.
- If `notes.txt` does not exist, Python creates it.

---

## Exceptions

---

# What Is an Exception?

An **exception** is an event that interrupts the normal execution of a program.

```python
number = int(input("Enter an integer: "))
```

Possible failures:

- Entering `hello` raises `ValueError`.
- Reading a nonexistent file raises `FileNotFoundError`.
- Dividing by zero raises `ZeroDivisionError`.

Without exception handling, an unhandled exception terminates the program and displays a traceback.

---

# Common Exceptions

| Exception | Typical cause |
|---|---|
| `ValueError` | Invalid value for an operation, such as `int("abc")` |
| `TypeError` | Operation applied to an inappropriate type |
| `IndexError` | List index outside the valid range |
| `KeyError` | Dictionary key does not exist |
| `FileNotFoundError` | File does not exist when opened for reading |
| `PermissionError` | Insufficient permission to access a file |
| `ZeroDivisionError` | Division by zero |

- Different errors raise different exception types.
- We can handle expected failures without terminating the program.

---

# Handling Exceptions: `try` and `except`

```python
try:
    number = int(input("Enter an integer: "))
    print(100 / number)
except ValueError:
    print("Invalid integer input.")
except ZeroDivisionError:
    print("Cannot divide by zero.")
```

- Python first executes the statements in the `try` block.
- If an exception occurs, Python searches for a matching `except` clause.
- The matching handler executes; the remaining statements in `try` are skipped.
- If no exception occurs, the `except` clauses are skipped.

---

# Visualizing Exception Handling {.shrink}

```{=latex}
\begin{center}
\begin{tikzpicture}[>=stealth,node distance=.8cm,every node/.style={font=\small},
 boxnode/.style={draw,rounded corners,align=center,minimum width=3.1cm,minimum height=.8cm,fill=blue!7},
 decision/.style={draw,diamond,aspect=2.3,align=center,fill=yellow!12,inner sep=2pt}]
\node[boxnode] (tryblock) {Execute \texttt{try} block};
\node[decision,below=of tryblock] (question) {Exception?};
\node[boxnode,below left=1cm and 1.45cm of question] (handler) {Run the matching \texttt{except} handler};
\node[boxnode,below right=1cm and 1.45cm of question] (normal) {Skip \texttt{except}};
\node[boxnode,below=2.6cm of question] (continue) {Continue execution};
\draw[->] (tryblock)--(question);
\draw[->] (question)--node[above left]{Yes}(handler);
\draw[->] (question)--node[above right]{No}(normal);
\draw[->] (handler)--(continue);
\draw[->] (normal)--(continue);
\end{tikzpicture}
\end{center}
```

- This diagram assumes the raised exception has a matching handler.

---

# Catching a File Error

```python
filename = input("Filename: ")

try:
    with open(filename, "r", encoding="utf-8") as file_:
        print(file_.read())
except FileNotFoundError:
    print("The requested file does not exist.")
```

- Opening a missing file in `"r"` mode raises `FileNotFoundError`.
- The `except` block provides a useful error message.
- The program can continue after the handler.

---

# Handling Multiple Exception Types

```python
try:
    with open("scores.txt", "r", encoding="utf-8") as file_:
        score = int(file_.readline())
    print(f"Score: {score}")
except FileNotFoundError:
    print("scores.txt was not found.")
except ValueError:
    print("The file does not start with an integer.")
```

- `FileNotFoundError` handles a missing file.
- `ValueError` handles text that cannot be converted to an integer.
- Catch **specific exceptions** whenever possible.

---

# Accessing the Exception Message

```python
try:
    number = int("twelve")
except ValueError as error:
    print(f"Conversion failed: {error}")
```

- `as error` assigns the exception object to a variable.
- The exception message can help explain what went wrong.
- The name `error` is available inside the handler.

---

# `else` and `finally`

```python
try:
    number = int(input("Enter an integer: "))
except ValueError:
    print("Invalid input.")
else:
    print(f"You entered {number}.")
finally:
    print("Input attempt finished.")
```

- `else` executes if the `try` block completes **without an exception**.
- `finally` executes when leaving the `try` statement, whether or not an exception occurred.
- For file cleanup, `with` is generally simpler than writing `finally` manually.

---

# Example: Keep Asking Until Input Is Valid

```python
while True:
    try:
        age = int(input("Enter your age: "))
        if age < 0:
            print("Age cannot be negative.")
            continue
        break
    except ValueError:
        print("Please enter an integer.")

print(f"Age: {age}")
```

- The loop repeats after invalid input.
- The `except` block handles conversion errors.
- The `if` statement checks an additional constraint.

---

## Practical File Processing

---

# Example: Count Lines in a File

Write a program that counts the number of lines in `notes.txt`.

```python
try:
    count = 0
    with open("notes.txt", "r", encoding="utf-8") as file_:
        for line in file_:
            count += 1
    print(f"Number of lines: {count}")
except FileNotFoundError:
    print("notes.txt does not exist.")
```

- Each iteration corresponds to one line.
- Only one line needs to be held in memory at a time.

---

# Example: Calculate an Average from a File {.shrink}

Suppose `scores.txt` contains one integer per line:

```text
85
90
78
92
```

```python
scores = []
with open("scores.txt", "r", encoding="utf-8") as file_:
    for line in file_:
        scores.append(int(line.strip()))

average = sum(scores) / len(scores)
print(f"Average: {average:.2f}")  # Average: 86.25
```

- `strip()` removes surrounding whitespace, including `\n`.
- This example assumes the file exists and contains at least one valid integer.

---

# Example: Robust Score Processing {.shrink}

Modify the program to handle missing files, invalid scores, and empty files.

```python
try:
    scores = []
    with open("scores.txt", "r", encoding="utf-8") as file_:
        for line in file_:
            scores.append(int(line.strip()))
    if scores:
        print(f"Average: {sum(scores) / len(scores):.2f}")
    else:
        print("The file contains no scores.")
except FileNotFoundError:
    print("scores.txt does not exist.")
except ValueError:
    print("The file contains an invalid score.")
```

- Each handler addresses a specific failure condition.
- The empty-list check avoids division by zero.

---

# Example: Copy a Text File

Write a program that copies the contents of `source.txt` to `copy.txt`.

```python
try:
    with open("source.txt", "r", encoding="utf-8") as source:
        with open("copy.txt", "w", encoding="utf-8") as destination:
            for line in source:
                destination.write(line)
    print("File copied.")
except FileNotFoundError:
    print("Source file not found.")
```

- Read each line from the source and write it to the destination.
- Both files are closed automatically.
- Existing contents of `copy.txt` are overwritten.

---

# Character Codes: `ord()` and `chr()`

- `ord(character)` returns the Unicode code point of a character.
- `chr(number)` returns the character for a valid Unicode code point.

```python
print(ord("A"))   # 65
print(chr(65))    # A
print(ord("Z"))   # 90
print(chr(90))    # Z
```

- Character codes can be used to transform text.
- The following example adapts the character-shifting program from the original slides.

---

# Example: A Simple Character Shift {.shrink}

```python
def shift_text(text, offset):
    result = ""
    for character in text:
        result += chr(ord(character) + offset)
    return result

message = "Hello"
encoded = shift_text(message, 1)
decoded = shift_text(encoded, -1)

print(encoded)  # Ifmmp
print(decoded)  # Hello
```

- Encoding adds a fixed offset to each character code.
- Decoding subtracts the same offset.
- This is a **demonstration of character transformation**, not secure encryption.

---

# Example: Transform a Text File {.shrink}

Read `plain.txt`, shift each character code by 1, and write the result to `shifted.txt`.

```python
def shift_text(text, offset):
    result = ""
    for character in text:
        result += chr(ord(character) + offset)
    return result

try:
    with open("plain.txt", "r", encoding="utf-8") as source:
        with open("shifted.txt", "w", encoding="utf-8") as target:
            for line in source:
                target.write(shift_text(line, 1))
    print("Transformation complete.")
except FileNotFoundError:
    print("Input file not found.")
```

- Shifting also changes `\n`, so the output may not retain the original line structure.

---

# Restoring a Shifted File {.shrink}

Use the opposite offset to reverse the previous transformation.

```python
try:
    with open("shifted.txt", "r", encoding="utf-8") as source:
        with open("restored.txt", "w", encoding="utf-8") as target:
            text = source.read()
            target.write(shift_text(text, -1))
    print("Restoration complete.")
except FileNotFoundError:
    print("Shifted file not found.")
```

- This reversal works when every transformed code point is preserved exactly.
- For real file encryption, use a vetted cryptographic library instead.

---

# Summary: Files and Exceptions

- Use `open()` with an appropriate mode to access a file.
- `read()`, `readline()`, and `readlines()` retrieve file contents in different forms.
- `write()` and `writelines()` save strings to files.
- Prefer `with open(...) as file_:` for automatic cleanup.
- Use `try` and specific `except` clauses to handle expected errors.
- `else` runs when no exception occurs; `finally` runs during cleanup.
- Combine file I/O, loops, and exception handling to build robust programs.

