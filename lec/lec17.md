---
subtitle: "- Lec 17: Classes in Practice"
---

# Announcements

* Scores have been released for:
    * Labs 1-6
    * Assignment #1

* Midterm exam scores have been updated following the review process.


---

# Classes in Practice

## Learning Objectives

- Explain what `self` refers to in an instance method.
- Use methods to control access to an object's state.
- Implement stack and queue classes.
- Understand encapsulation and Python's name-mangling convention.
- Use special methods to overload operators.
- Recognize how inheritance and method overriding extend classes.

---

## Understanding `self`

---

# Recap: Methods {.shrink}

A **method** is a function defined inside a class.

```python
class Student:
    def __init__(self, name):
        self.name = name

    def introduce(self):
        print("I am", self.name)

alice = Student("Alice")
alice.introduce()  # I am Alice
```

- `__init__()` initializes the instance's attributes.
- `introduce()` is an instance method that accesses `self.name`.
- We call an instance method using `instance.method()`.

**Question**: Why does `introduce()` have a `self` parameter
even though we call it without an argument?

---

# What Does `self` Mean? {.shrink}

```python
class Student:
    def __init__(self, name):
        self.name = name

    def introduce(self):
        print("I am", self.name)

alice = Student("Alice")
bob = Student("Bob")

alice.introduce()  # I am Alice
bob.introduce()    # I am Bob
```

`self` refers to **the instance on which the method is called**.

- `alice.introduce()` uses `alice` as `self`.
- `bob.introduce()` uses `bob` as `self`.

---

# How Method Calls Work

These calls have the same effect:

```python
alice.introduce()
Student.introduce(alice)
```

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,thick,
 every node/.style={font=\small,align=center},
 box/.style={draw,rounded corners,minimum width=3.4cm,minimum height=1cm}]
\node[box,fill=blue!8] (call) at (-3,0) {\texttt{alice.introduce()}};
\node[box,fill=green!9] (method) at (2.2,0) {\texttt{introduce(self)}};
\node[box,fill=orange!10] (obj) at (2.2,-2) {\texttt{alice}\\name = "Alice"};
\draw[->] (call)--(method) node[midway,above]{method call};
\draw[->] (obj)--(method) node[midway,right]{\texttt{self}};
\end{tikzpicture}
\end{center}
```

`self` is a conventional name, not a Python keyword.

---

# Local Variables vs. Instance Attributes

```python
class Counter:
    def __init__(self):
        self.count = 0

    def increase(self):
        count = 100       # local variable
        self.count += 1   # instance attribute

c = Counter()
c.increase()
print(c.count)  # 1
```

- `count` exists only within the method call.
- `self.count` belongs to the instance and persists between calls.

---

## Encapsulation

---

# Why Not Change Every Attribute Directly? {.shrink}

Suppose a bank account must never have a negative balance.

```python
class BankAccount:
    def __init__(self, balance):
        self._balance = balance

    def withdraw(self, amount):
        if 0 < amount <= self._balance:
            self._balance -= amount
            return True
        return False
```

- `withdraw()` checks the rule before changing the balance.
- `_balance` signals that callers should treat the attribute as internal; **one underscore does not enforce privacy**.
- Encapsulation groups data with operations and gives callers a controlled way to use it.

**Question:** Why is `account._balance = -100` still possible in Python?

---

# What Is Encapsulation?

**Encapsulation** groups data and the operations that use it into one class.

- Methods provide a controlled interface for interacting with the object.
- The implementation can change without changing how users call those methods.
- Python attributes are **public by default**.

```python
class Student:
    def __init__(self, name, age):
        self.name = name
        self.age = age

student = Student("Alice", 20)
print(student.name)  # Alice
```

---

# Public and Double-Underscore Attributes

A name beginning with two underscores (and not ending with two) is **name-mangled** inside a class.

```python
class Student:
    def __init__(self, name, age):
        self.__name = name
        self.__age = age

student = Student("Alice", 20)
print(student.__name)  # AttributeError
```

Python internally changes `__name` to a name such as `_Student__name`.

This helps avoid accidental access or name collisions; **it is not strict access control**.

---

# Accessing State Through Methods

```python
class Student:
    def __init__(self, name, age):
        self.__name = name
        self.__age = age

    def show_name(self):
        print(self.__name)

    def show_age(self):
        print(self.__age)

student = Student("Alice", 20)
student.show_name()  # Alice
student.show_age()   # 20
```

The methods are public, while the attributes use name mangling.

---

# Why Encapsulation Helps

Imagine we want to prevent negative ages.

```python
class Student:
    def __init__(self, name, age):
        self.__name = name
        self.set_age(age)

    def set_age(self, age):
        if age < 0:
            raise ValueError("Age cannot be negative")
        self.__age = age

    def get_age(self):
        return self.__age
```

Clients use `set_age()` and `get_age()` instead of directly modifying the stored value.

---

## Example: Stack

---

# What Is a Stack?

A **stack** is a last-in, first-out (LIFO) data structure.

- `push(item)`: add an item to the top.
- `pop()`: remove and return the top item.
- `peek()`: return the top item without removing it.
- `is_empty()`: check whether the stack is empty.

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,thick,every node/.style={font=\small},
 cell/.style={draw,minimum width=2.4cm,minimum height=.7cm,fill=blue!8}]
\node[cell] at (0,0) {1};
\node[cell] at (0,.7) {2};
\node[cell,fill=orange!15] (top) at (0,1.4) {3};
\draw[->] (2.5,1.4)--(top.east) node[pos=0,above]{top};
\node at (0,-.8) {Last in, first out};
\end{tikzpicture}
\end{center}
```

---

# Implementing `Stack`

```python
class Stack:
    def __init__(self):
        self.items = []

    def push(self, item):
        self.items.append(item)

    def pop(self):
        if self.is_empty():
            return None
        return self.items.pop()

    def peek(self):
        if self.is_empty():
            return None
        return self.items[-1]

    def is_empty(self):
        return len(self.items) == 0
```

The list `items` stores the stack's elements.

---

# Testing `Stack`

```python
stack = Stack()
stack.push(1)
stack.push(2)
stack.push(3)

print(stack.peek())
print(stack.pop())
print(stack.pop())
print(stack.pop())
print(stack.pop())
```

Output:

```text
3
3
2
1
None
```

**Question:** Why does `peek()` return `3` without removing it?

---

## Example: Queue

---

# What Is a Queue?

A **queue** is a first-in, first-out (FIFO) data structure.

- `enqueue(item)`: add an item at the back.
- `dequeue()`: remove and return the front item.
- `peek()`: return the front item without removing it.
- `is_empty()`: check whether the queue is empty.

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,thick,every node/.style={font=\small},
 cell/.style={draw,minimum width=1.4cm,minimum height=.85cm,fill=blue!8}]
\node[cell,fill=orange!15] (a) at (-1.5,0) {1};
\node[cell] at (0,0) {2};
\node[cell] (c) at (1.5,0) {3};
\draw[->] (-3.5,0)--(a.west) node[pos=0,above]{dequeue};
\draw[->] (3.5,0)--(c.east) node[pos=0,above]{enqueue};
\node at (0,-1.1) {Front \hspace{3cm} Back};
\end{tikzpicture}
\end{center}
```

---

# Implementing `Queue`

```python
class Queue:
    def __init__(self):
        self.items = []

    def enqueue(self, item):
        self.items.append(item)

    def dequeue(self):
        if self.is_empty():
            return None
        return self.items.pop(0)

    def peek(self):
        if self.is_empty():
            return None
        return self.items[0]

    def is_empty(self):
        return len(self.items) == 0
```

`pop(0)` removes the first element of the list.

---

# Testing `Queue`

```python
queue = Queue()
queue.enqueue(1)
queue.enqueue(2)
queue.enqueue(3)

print(queue.peek())
print(queue.dequeue())
print(queue.dequeue())
print(queue.dequeue())
print(queue.dequeue())
```

Output:

```text
1
1
2
3
None
```

For large queues, `collections.deque` is generally more efficient than `list.pop(0)`.

---

# Stack vs. Queue

| Operation | Stack | Queue |
|---|---|---|
| Add | `push()` | `enqueue()` |
| Remove | `pop()` | `dequeue()` |
| Removal order | LIFO | FIFO |
| List operation | `pop()` | `pop(0)` |

Both classes:

- Maintain internal state using `self.items`.
- Provide a small interface through methods.
- Hide the details of how clients interact with the list.

---

## Operator Overloading

---

# What Is Operator Overloading?

Operators such as `+` have meanings for built-in types:

```python
print(3 + 4)         # 7
print("Hi" + "!")    # Hi!
print([1] + [2])     # [1, 2]
```

We can define how operators work with our own classes.

Python uses **special methods**, such as:

- `__add__()` for `+`.
- `__radd__()` for reflected addition.
- `__iadd__()` for `+=`.
- `__repr__()` for an object's representation.

---

# A Custom Number Class

```python
class MyNumber:
    def __init__(self, value):
        self.value = value

    def __repr__(self):
        return str(self.value)

    def __add__(self, other):
        if isinstance(other, MyNumber):
            return MyNumber(self.value + other.value)
        else:
            return MyNumber(self.value + other)
```

`__add__()` returns a **new `MyNumber` object**.

`__repr__()` determines the representation used when we print the object here.

---

# How `__add__()` Works

```python
num1 = MyNumber(10)
num2 = MyNumber(20)

result = num1 + num2
print(result)  # 30
```

Conceptually:

```python
result = num1.__add__(num2)
```

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,thick,every node/.style={font=\small,align=center},
 box/.style={draw,rounded corners,minimum width=2.4cm,minimum height=1cm,fill=blue!8}]
\node[box] (a) at (-3,0) {num1\\value = 10};
\node[box] (b) at (0,0) {num2\\value = 20};
\node[box,fill=green!10] (c) at (3,0) {result\\value = 30};
\draw[->] (a.south) .. controls (-2,-1.5) and (2,-1.5) .. (c.south);
\draw[->] (b.south) -- (0,-1.05) node[below]{\texttt{\_\_add\_\_}};
\end{tikzpicture}
\end{center}
```

---

# Why Do We Need `__radd__()`?

Our `__add__()` handles:

```python
num1 + num2
num1 + 5
```

But what about:

```python
5 + num1
```

For an ordinary integer on the left, Python can fall back to the right operand's `__radd__()` method.

```python
def __radd__(self, other):
    return MyNumber(self.value + other)
```

This method belongs **inside `MyNumber`**.

---

# `__add__()` vs. `__radd__()`

```python
class MyNumber:
    def __init__(self, value):
        self.value = value

    def __repr__(self):
        return str(self.value)

    def __add__(self, other):
        if isinstance(other, MyNumber):
            return MyNumber(self.value + other.value)
        return MyNumber(self.value + other)

    def __radd__(self, other):
        return MyNumber(self.value + other)
```

```python
n = MyNumber(10)
print(n + 100)  # 110
print(100 + n)  # 110
```

---

# Augmented Assignment: `__iadd__()`

`+=` can be customized with `__iadd__()`.

Add this method to `MyNumber`:

```python
def __iadd__(self, other):
    if isinstance(other, MyNumber):
        self.value += other.value
    else:
        self.value += other
    return self
```

```python
num1 = MyNumber(10)
num2 = MyNumber(20)

num1 += num2
print(num1)  # 30

num1 += 5
print(num1)  # 35
```

Unlike our `__add__()`, this `__iadd__()` **modifies the existing object**.

---

# Predict the Output

Assume `MyNumber` defines `__repr__()`, `__add__()`, `__radd__()`, and `__iadd__()` as shown.

```python
num1 = MyNumber(10)
num2 = MyNumber(20)

num1 += num2
print(num1)
print(num1 + 100)
print(num2 + 100)
print(100 + num1)
print(100 + num2 + 100)
```

Discuss the results before running the code.

---

## Practice and Review

---

# Code It Yourself

Extend the `Stack` class with:

```python
def size(self):
    # Return the number of items.
    ...
```

Then:

1. Create two separate stacks.
2. Push three items onto the first stack.
3. Push one item onto the second stack.
4. Print the size of each stack.
5. Check that popping from one stack does not affect the other.

---

# Today

- `self` refers to the instance receiving a method call.
- Encapsulation combines state and behavior behind a useful interface.
- `__name` triggers name mangling, not absolute privacy.
- Stack and queue classes demonstrate stateful objects.
- `__add__()`, `__radd__()`, and `__iadd__()` customize operators.
- Methods can provide controlled interfaces to object state.

**Key idea:** A class is useful when data and the operations on that data naturally belong together.
