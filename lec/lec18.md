---
subtitle: "- Lec 18: Classes and Inheritance"
---

# Classes and Inheritance

## Learning Objectives

- Explain inheritance and distinguish parent and child classes.
- Create subclasses using `class Child(Parent)`.
- Identify inherited attributes and methods.
- Use `super()` to initialize the parent portion of an object.
- Build a small hierarchy of related classes.

---

## Why Inheritance?

---

# Two Related Kinds of Students

Suppose a university manages undergraduate and graduate students.

- All students have a **name** and **grade**.
- Undergraduate students additionally have a **major**.
- Graduate students additionally have an **advisor**.

We could write separate classes, but would repeat the code for common attributes.

**Can one class reuse another class's implementation?**

---

# Reuse Before Inheritance

Imagine two kinds of student, each with a name and an introduction method.

Without inheritance, we might repeat the same code in both classes. With inheritance, we define shared behavior once in `Student` and reuse it.

```python
class Student:
    def __init__(self, name):
        self.name = name

    def introduce(self):
        print("I am", self.name)

class GraduateStudent(Student):
    pass

student = GraduateStudent("Alex")
student.introduce()  # I am Alex
```

- `GraduateStudent(Student)` means **GraduateStudent inherits from Student**.
- `pass` means the child adds nothing yet; it can still use inherited methods.
- A graduate student **is a** student, so this relationship makes sense.

---

# What Is Inheritance?

**Inheritance** lets a new class reuse and extend an existing class.

- **Parent class** (base class / superclass): defines common behavior.
- **Child class** (derived class / subclass): inherits from the parent.
- A child may add its own attributes and methods.

```python
class Student:
    pass

class Undergraduate(Student):
    pass
```

`Undergraduate` is a subclass of `Student`.

---

# An Inheritance Hierarchy

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,thick,every node/.style={font=\small,align=center},
 cls/.style={draw,rounded corners,fill=blue!8,minimum width=3.3cm,minimum height=1.2cm}]
\node[cls] (p) at (0,1.6) {\textbf{Student}\\name, grade};
\node[cls] (u) at (-3,-.8) {\textbf{Undergraduate}\\major};
\node[cls] (g) at (3,-.8) {\textbf{Graduate}\\advisor};
\draw[->] (u.north)--(p.south west);
\draw[->] (g.north)--(p.south east);
\end{tikzpicture}
\end{center}
```

The arrows point toward the parent class.

---

# Start with a Parent Class

```python
class Student:
    def __init__(self, name, grade):
        self.name = name
        self.grade = grade

    def get_info(self):
        return f"{self.name}: {self.grade}"

s = Student("Alice", 90)
print(s.get_info())  # Alice: 90
```

The parent contains information common to all students.

---

# A Child Class Inherits Methods

```python
class Undergraduate(Student):
    pass

u = Undergraduate("Bob", 85)
print(u.name)        # Bob
print(u.grade)       # 85
print(u.get_info())  # Bob: 85
```

- `Undergraduate` has no `__init__()` of its own.
- Python finds the inherited initializer in `Student`.
- The inherited `get_info()` method also works.

---

# Is-a Relationship

Inheritance expresses an **is-a** relationship.

- An `Undergraduate` **is a** `Student`.
- A `Graduate` **is a** `Student`.
- A `Student` is **not necessarily** an `Undergraduate`.

```python
u = Undergraduate("Bob", 85)
print(isinstance(u, Undergraduate))  # True
print(isinstance(u, Student))        # True
```

Use inheritance when the child genuinely represents a specialized kind of parent.

---

## Extending a Parent Class

---

# Adding a Child-Specific Attribute

```python
class Undergraduate(Student):
    def __init__(self, name, grade, major):
        self.name = name
        self.grade = grade
        self.major = major
```

This works, but repeats initialization of `name` and `grade`.

**What if the parent later changes how students are initialized?**

---

# Predict: Which Constructor Runs?

```python
class Student:
    def __init__(self, name):
        self.name = name

class GraduateStudent(Student):
    def __init__(self, name, lab):
        super().__init__(name)
        self.lab = lab

s = GraduateStudent("Alex", "Security")
print(s.name)  # Alex
print(s.lab)   # Security
```

1. `GraduateStudent(...)` creates a new object.
2. Its `__init__` calls `Student.__init__` via `super()` to initialize `name`.
3. The child constructor then initializes `lab`.

**Important:** When a child defines its own `__init__`, Python does not automatically invoke the parent's `__init__`.

---

# Using `super()`

```python
class Undergraduate(Student):
    def __init__(self, name, grade, major):
        super().__init__(name, grade)
        self.major = major

u = Undergraduate("Bob", 85, "Computer Science")
print(u.name)   # Bob
print(u.major)  # Computer Science
```

`super().__init__(...)` delegates initialization to the parent implementation in this simple hierarchy.

---

# Constructor Chaining

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,thick,every node/.style={font=\small,align=center},
 box/.style={draw,rounded corners,fill=blue!8,minimum width=3.4cm,minimum height=1cm}]
\node[box] (call) at (-3,1) {Undergraduate(\dots)};
\node[box] (child) at (2.2,1) {Undergraduate.\_\_init\_\_()};
\node[box,fill=orange!12] (parent) at (2.2,-1) {Student.\_\_init\_\_()};
\draw[->] (call)--(child);
\draw[->] (child)--(parent) node[midway,right]{\texttt{super()}};
\end{tikzpicture}
\end{center}
```

1. The child's initializer runs.
2. It calls the parent initializer through `super()`.
3. The child initializes its additional attributes.

---

# Adding `Graduate`

```python
class Graduate(Student):
    def __init__(self, name, grade, advisor):
        super().__init__(name, grade)
        self.advisor = advisor

u = Undergraduate("Bob", 85, "CS")
g = Graduate("Carol", 95, "Prof. Kim")

print(u.get_info())  # Bob: 85
print(g.get_info())  # Carol: 95
print(g.advisor)     # Prof. Kim
```

Both child classes reuse `Student.get_info()`.

---

# When Is `super()` Necessary?

```python
class Graduate(Student):
    def __init__(self, name, grade, advisor):
        super().__init__(name, grade)
        self.advisor = advisor
```

- When a child defines its own `__init__()`, the parent's `__init__()` is **not called automatically**.
- Call `super().__init__(...)` when the parent's initialization is needed.
- `super()` follows Python's method resolution order (MRO), which also supports multiple inheritance.

---

# Inspecting the Class Hierarchy

```python
print(issubclass(Undergraduate, Student))  # True
print(issubclass(Student, Undergraduate))  # False

u = Undergraduate("Bob", 85, "CS")
print(type(u).__name__)  # Undergraduate
```

- `issubclass(A, B)` checks whether class `A` derives from `B` (including itself).
- `isinstance(obj, B)` checks whether an object is an instance of `B` or a subclass.

---

## Worked Example: Fruit Classes

---

# Identify Shared Attributes

A fruit shop sells apples and bananas.

All fruits have:

- A **name**.
- A **price**.
- A method to retrieve their price.

Each specific fruit can supply its own name and initial price.

We will define `Fruit` as the parent of `Apple` and `Banana`.

---

# The `Fruit` Parent Class

```python
class Fruit:
    def __init__(self, name, price):
        self._name = name
        self._price = price

    def get_price(self):
        return self._price

    def __str__(self):
        return f"{self._name}: {self._price} won"
```

- A single leading underscore signals a **non-public attribute by convention**.
- It does not prevent external access.
- `__str__()` provides a human-readable string for `print()`.

---

# Specialized Fruits

```python
class Apple(Fruit):
    def __init__(self, price):
        super().__init__("Apple", price)

class Banana(Fruit):
    def __init__(self, price):
        super().__init__("Banana", price)

apple = Apple(1000)
banana = Banana(500)

print(apple)   # Apple: 1000 won
print(banana)  # Banana: 500 won
```

The child classes reuse `Fruit.__str__()` and `Fruit.get_price()`.

---

# Adding Another Child Class

```python
class DiscountedFruit(Fruit):
    def __init__(self, name, price, discount):
        super().__init__(name, price)
        self._discount = discount

    def get_discounted_price(self):
        return self._price * (1 - self._discount)

fruit = DiscountedFruit("Apple", 1000, 0.2)
print(fruit.get_price())             # 1000
print(fruit.get_discounted_price())  # 800.0
```

A child can inherit existing methods and introduce new ones.

---

# The Fruit Hierarchy

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,thick,every node/.style={font=\small,align=center},
 cls/.style={draw,rounded corners,fill=blue!8,minimum width=2.7cm,minimum height=1.1cm}]
\node[cls] (f) at (0,1.5) {\textbf{Fruit}\\name, price};
\node[cls] (a) at (-3,-.8) {\textbf{Apple}};
\node[cls] (b) at (0,-.8) {\textbf{Banana}};
\node[cls] (d) at (3,-.8) {\textbf{DiscountedFruit}\\discount};
\draw[->] (a)--(f);
\draw[->] (b)--(f);
\draw[->] (d)--(f);
\end{tikzpicture}
\end{center}
```

**Question:** Is every `DiscountedFruit` a `Fruit`?

---

# When Should We Use Inheritance?

Use inheritance when:

- Several classes share meaningful behavior.
- The child is genuinely a specialized form of the parent.
- Reusing the parent reduces duplication.

Avoid inheritance merely because two classes happen to have similarly named attributes.

For example, a fruit shop **has fruits**; a fruit shop is not a fruit.

---

# Predict the Output

```python
class A:
    def __init__(self, x):
        self.x = x

    def show(self):
        print(self.x)

class B(A):
    def __init__(self, x, y):
        super().__init__(x)
        self.y = y

b = B(3, 5)
b.show()
print(b.y)
```

What changes if `super().__init__(x)` is removed?

---

# Code It Yourself

Create a `Vehicle` parent class with:

- `name` and `speed` attributes.
- A `get_speed()` method.

Then create `Car` and `Bicycle` subclasses:

- Each subclass calls `super().__init__(...)`.
- Each subclass adds one new attribute.
- Create and print information about two instances.

---

# Today

- A **child class** inherits attributes and methods from a **parent class**.
- Inheritance represents an **is-a** relationship.
- Child classes can introduce additional state and behavior.
- `super().__init__()` reuses initialization logic.
- Inheritance can reduce duplication, but should reflect a meaningful relationship.

**Next:** changing inherited behavior, polymorphism, and class diagrams.
