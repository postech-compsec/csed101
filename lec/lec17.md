---
subtitle: "- Lec 17: self, Encapsulation, Operator Overloading"
---

# Announcements

* Scores have been released for:
    * Labs 1-6
    * Assignment #1

* Midterm exam scores have been updated following the review process.


---

## Learning Objectives

- Explain what `self` refers to in an instance method.
- Use methods to control access to an object's state.
- Implement a stack class to practice encapsulation.
- Understand encapsulation and Python's attribute naming conventions.
- Use special methods to overload operators.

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

# How Python Passes `self`

These calls have the same effect:

```python
alice.introduce()         # Python automatically sets self to alice
Student.introduce(alice)  # alice is explicitly passed as self
```

```{=latex}
\begin{center}
\begin{tikzpicture}[
  >=Stealth,
  every node/.style={font=\small,align=center},
  box/.style={
    draw,rounded corners=3pt,
    minimum width=4.4cm,
    minimum height=1cm
  }
]
\node[box,fill=blue!8] (a) at (-3.5,1)
  {\texttt{alice.introduce()}};

\node[box,fill=green!9] (b) at (3.5,1)
  {\texttt{Student.introduce(alice)}};

\draw[->] (a) -- (b)
  node[midway,above] {\footnotesize Equivalent};

\node[draw,rounded corners=3pt,fill=orange!12,
      minimum width=5cm,minimum height=1cm] (method) at (0,-1)
  {\texttt{def introduce(self):}};

\draw[->,thick] (b.south) -- (method.north east)
  node[midway,right] {\texttt{alice} becomes \texttt{self}};

\end{tikzpicture}
\end{center}
```

---

# Using `self` to Access Attributes {.shrink}

The same method works for different instances because `self` refers to the object receiving the call.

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

- When `alice.introduce()` runs, `self.name` means `alice.name`.
- When `bob.introduce()` runs, `self.name` means `bob.name`.

---

# Using `self` to Modify Attributes {.shrink}

An instance method can also change the state of the object receiving the call.

```python
class Student:
    def __init__(self, name):
        self.name = name

    def change_name(self, new_name):
        self.name = new_name

alice = Student("Alice")
bob = Student("Bob")

alice.change_name("Amy")
print(alice.name)  # Amy
print(bob.name)    # Bob
```

- `self.name = new_name` changes the name of **that instance only**.
- `new_name` is the argument supplied to the method; `self.name` is an instance attribute.

---

# Using `self` to Call Another Method {.shrink}

A method can call another method on the **same object** using `self`.

```python
class Student:
    def __init__(self, name):
        self.name = name

    def introduce(self):
        print("I am", self.name)

    def greet(self):
        print("Hello!", end=" ")
        self.introduce()

alice = Student("Alice")
alice.greet()
```

Output:

```text
Hello! I am Alice
```

- Inside `greet()`, `self.introduce()` calls `introduce()` on the same student.
- Writing `introduce()` alone would not find the instance method as a local function.

---

## Encapsulation

---

# What Is Encapsulation?

**Encapsulation** means grouping an object's data and the methods that operate on it into a class.

Recall our `Student` class:

```python
class Student:
    def __init__(self, name):
        self.name = name

    def change_name(self, new_name):
        self.name = new_name
```

- `name` stores the student's state.
- `change_name()` provides an operation for updating that state.
- A class brings the data and its related operations together.

---

# Why Control Access to Attributes?

In Python, attributes are **public by default**:

```python
alice = Student("Alice")
alice.name = "Amy"  # Directly changes the attribute
```

But what if we need to enforce a rule, such as **a bank account balance must not become negative**?

```python
account.balance = -100  # No validation!
```

- Direct modification can bypass rules that the class is supposed to maintain.
- Methods can provide a controlled way to update an object's state.

---

# Controlling Access Through Methods {.shrink}

```python
class BankAccount:
    def __init__(self, balance):
        if balance < 0:
            raise ValueError("Balance cannot be negative")
        self._balance = balance

    def withdraw(self, amount):
        if 0 < amount <= self._balance:
            self._balance -= amount
            return True
        return False
```

- `withdraw()` checks the rule before updating the balance.
- Users should call `withdraw()` rather than modify `_balance` directly.
- The leading underscore signals **internal use**; it does not prevent access.

---

# Python's Attribute Naming Conventions

Python does not enforce private instance attributes in the same way as some other languages.

- `name`: public attribute; can be accessed directly.
- `_name`: convention indicating an internal attribute. Can still be accessed directly.

```python
class Student:
    def __init__(self, name):
        self._name = name  # Not to be accessed directly

student = Student("Alice")
print(student._name)  # This does not raise an exception
```

---

# Accessing Internal State Through Methods

```python
class Student:
    def __init__(self, name):
        self._name = name

    def introduce(self):
        print("I am", self._name)

student = Student("Alice")
student.introduce()  # I am Alice
```

- The public method `introduce()` accesses the name internally.
- Callers need not know how the name is stored.
- This allows the implementation to change without changing how callers use the object.

---

## Practical Example: Implementing a Stack

---

# What Is a Stack?

A **stack** is a last-in, first-out (LIFO) data structure.
Required operations are:

- `push(item)`: add an item to the top.
- `pop()`: remove and return the top item.
- `peek()`: return the top item without removing it.
- `is_empty()`: check whether the stack is empty.

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,thick,
  every node/.style={font=\small},
  cell/.style={draw,minimum width=1.35cm,minimum height=.65cm,fill=blue!8}]
% Three snapshots of the stack.
\foreach \x/\label in {0/Initial,4/After push,8/After pop} {
  \draw (\x-.8,1.45) -- (\x-.8,-.1) -- (\x+.8,-.1) -- (\x+.8,1.45);
  \node at (\x,2.1) {\label};
  \node[cell] at (\x,.25) {1};
}
\node[cell,fill=orange!15] at (4,.93) {2};
\draw[->] (1.05,.8) -- (2.95,.8)
  node[midway,above] {\texttt{push(2)}};
\draw[->] (5.05,.8) -- (6.95,.8)
  node[midway,above] {\texttt{pop()}}
  node[midway,below] {returns 2};
\end{tikzpicture}
\end{center}
```

---

# Implementing `Stack` {.shrink}

```python
class Stack:
    def __init__(self):
        self._items = [] # an internal list that stores the stack's elements

    def push(self, item):
        self._items.append(item)

    def pop(self):
        if self.is_empty():
            return None
        return self._items.pop()

    def peek(self):
        if self.is_empty():
            return None
        return self._items[-1]

    def is_empty(self):
        return len(self._items) == 0
```

---

# Testing `Stack`

```python
stack = Stack()
stack.push(1)
stack.push(2)
stack.push(3)

print(stack.peek()) # 3
print(stack.pop())  # 3
print(stack.pop())  # 2
print(stack.pop())  # 1
print(stack.pop())  # None
```

---

# How Does `Stack` Demonstrate Encapsulation?

Our `Stack` class combines **state** and **methods** in one object.

- **Internal state:** `self._items` stores the elements of each stack.
- **Public interface:** `push()`, `pop()`, `peek()`, and `is_empty()` provide operations on that state.
- **Controlled access:** Users work through these methods instead of modifying `_items` directly.

```python
stack = Stack()
stack.push(10)
stack.push(20)
print(stack.pop())  # 20
```

The caller does not need to know that the stack uses a Python list internally.

---

## Operator Overloading

---

# What Is Operator Overloading?

Operators such as `+` have meanings for built-in types:

```python
print(3 + 4)         # 7 (integer addition)
print("Hi" + "!")    # Hi! (string concatenation)
print([1] + [2])     # [1, 2] (list merging)
```

We can define how operators work with our own classes through overloading.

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

    def __repr__(self): # overloaded
        return str(self.value)

    def __add__(self, other): #  overloaded
        if isinstance(other, MyNumber): # see next slide
            return MyNumber(self.value + other.value)
        else:
            return MyNumber(self.value + other)
```

`__add__()` returns a **new `MyNumber` object**.

`__repr__()` determines the representation used when we print the object here.

---

# Checking an Object's Type: `isinstance()` {.shrink}

The `isinstance()` function checks whether an object is an instance of a specified class.

```python
isinstance(object, class_or_type)
```

- Returns `True` if the object is an instance of the specified class (or its subclasses).
- Returns `False` otherwise.

For example:

```python
num = MyNumber(10)
print(isinstance(num, MyNumber))  # True
print(isinstance(10, MyNumber))   # False
print(isinstance(10, int))        # True
```

In our `MyNumber` class:

```python
if isinstance(other, MyNumber):
    return MyNumber(self.value + other.value)
else:
    return MyNumber(self.value + other)
```

- If `other` is a `MyNumber` object, we access its `value` attribute.
- Otherwise, we assume `other` is a number and add it directly.

---

# How `__add__()` Works

```python
num1 = MyNumber(10)
num2 = MyNumber(20)

result = num1 + num2
print(result)  # 30
```

This is conceptually equivalent to:

```python
result = num1.__add__(num2)
```

---

# A Problem with Addition

Our `MyNumber` class supports addition when a `MyNumber` object is on the left:

```python
num1 = MyNumber(10)
num2 = MyNumber(20)

print(num1 + num2)  # 30
print(num1 + 5)     # 15
```

But what happens if we reverse the operands?

```python
print(5 + num1)
```

Output:

```text
TypeError: unsupported operand type(s) for +: 'int' and 'MyNumber'
```

- `num1 + 5` invokes `num1.__add__(5)`.
- `5 + num1` cannot be handled by our existing `__add__()` method.

---

# Reflected Addition: `__radd__()`

Python provides `__radd__()` to handle addition from the **right-hand operand**.

When evaluating `5 + num1`:

1. Python first tries the left operand's `__add__()` method.
2. If the operation is unsupported, Python tries `num1.__radd__(5)`.

Add the following method to `MyNumber`:

```python
def __radd__(self, other):
    return MyNumber(self.value + other)
```

Now both expressions work:

```python
print(num1 + 5)  # 15
print(5 + num1)  # 15
```

---

# Predict the Output

Assume `MyNumber` defines `__repr__()`, `__add__()`, and `__radd__()` as shown.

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

# Practice: Adding Two Stacks

Suppose we want to combine two stacks using the `+` operator.

```python
s1 = Stack()
s1.push(1)
s1.push(2)
s2 = Stack()
s2.push(3)

s3 = s1 + s2
```

**Expected behavior:**

- `s3` contains `[1, 2, 3]` (bottom to top).
- `s1` and `s2` remain unchanged.
- `s3` is a new `Stack` object.

We have to overload the `+` operator in our `Stack` class.

---

# Practice: Implementing `__add__()` {.shrink}

Complete the `__add__()` method in our `Stack` class:

```python
class Stack:
    def __init__(self):
        self._items = []

    # ...

    def __add__(self, other):
        # Create a new Stack, copy the items from self and other.
        # Return the new Stack.
        ...
```

**Requirements:**

- `s1 + s2` combines the elements of both stacks.
- The original stacks must remain unchanged.
- The result must be a `Stack` instance.

**Hint:** Use `isinstance(other, Stack)` to check the operand's type.

---

# Practice: Example Implementation {.shrink}

```python
def __add__(self, other):
    if not isinstance(other, Stack):
        return NotImplemented

    result = Stack()
    result._items = self._items + other._items
    return result
```

Test the implementation:

```python
s3 = s1 + s2

print(s3._items)  # [1, 2, 3]
print(s1._items)  # [1, 2]
print(s2._items)  # [3]
```

- `self`: `s1`, `other`: `s2`.
- `__add__()` creates a new stack without modifying either operand.
- `NotImplemented` tells Python that this operand type is unsupported.

---

# Today

- `self` refers to the instance receiving a method call.
- Encapsulation combines state and behavior behind a useful interface.
- Methods can provide controlled interfaces to object state.
- A leading underscore indicates an attribute intended for internal use.
- Overload existing operators to customize their behaviors.

**Key idea:** A class is useful when data and the operations on that data naturally belong together.
