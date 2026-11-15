---
subtitle: "- Lec 18: Classes and Inheritance"
---

# Classes and Inheritance

## Learning Objectives

- Explain inheritance and distinguish parent and child classes.
- Create subclasses using `class Child(Parent)`.
- Explain how subclasses reuse inherited methods and initialize instance attributes.
- Use `super().__init__()` to reuse a parent's initialization logic.
- Recognize when inheritance represents a meaningful **is-a** relationship.

---

## Why Inheritance?

---

# Two Related Kinds of Students

Suppose a university manages undergraduate and graduate students.

- All students have a **name** and can **introduce themselves**.
- Undergraduate students additionally have a **major**.
- Graduate students additionally have an **advisor**.

**Question:** How can we share the common code without writing it twice?

---

# The Problem: Repeated Code {.shrink}

Without inheritance, we might define two separate classes:

```python
class Undergraduate:
    def __init__(self, name):
        self.name = name

    def introduce(self):
        print("I am", self.name)

class Graduate:
    def __init__(self, name):
        self.name = name

    def introduce(self):
        print("I am", self.name)
```

Both classes repeat the same initialization and method.

**Question:** What if we want to change how *all* students introduce themselves?

---

# The Solution: Inheritance {.shrink}

Define the common behavior once in a parent class:

```python
class Student:
    def __init__(self, name):
        self.name = name

    def introduce(self):
        print("I am", self.name)

class Undergraduate(Student):
    pass

class Graduate(Student):
    pass
```

```python
u = Undergraduate("Alice")
g = Graduate("Bob")
u.introduce()  # I am Alice
g.introduce()  # I am Bob
```

Both subclasses reuse `Student.__init__()` and `Student.introduce()`.

---

# What Is Inheritance?

**Inheritance** lets a new class reuse and extend an existing class.

- **Parent class** (base class / superclass): defines shared behavior.
- **Child class** (derived class / subclass): inherits from the parent.
- A child class can add its own attributes and methods.

```python
class Undergraduate(Student):
    pass
```

- `Undergraduate(Student)` declares `Undergraduate` as a subclass of `Student`.
- `pass` means the class body has no additional definitions yet.

---

# A Child Class Inherits Methods

Using the `Student` class from the previous slides:

```python
class Undergraduate(Student):
    pass

u = Undergraduate("Alice")
print(u.name)  # Alice
u.introduce()  # I am Alice
```

- `Undergraduate` does not define its own `__init__()` or `introduce()`.
- Python uses the methods inherited from `Student`.
- The inherited initializer creates the `name` attribute **on `u`**.

---

# Practice: Inherited Methods

Using the `Student` class from the previous slides, predict the output:

```python
class Graduate(Student):
    pass

g = Graduate("Carol")
print(g.name)
g.introduce()
```

**Questions:**

- Which class provides `introduce()`?
- Where is the `name` attribute created?

---

# Review: Inherited Methods

```text
Carol
I am Carol
```

- `Graduate` inherits `Student.__init__()` and `Student.introduce()`.
- The inherited initializer creates `name` on the new `Graduate` object.
- `pass` does not prevent a subclass from using inherited methods.

---

# The Is-a Relationship

Inheritance expresses an **is-a** relationship.

- An `Undergraduate` **is a** `Student`.
- A `Graduate` **is a** `Student`.
- A `Student` is **not necessarily** an `Undergraduate`.

```python
u = Undergraduate("Alice")
print(isinstance(u, Undergraduate))  # True
print(isinstance(u, Student))        # True
```

Use inheritance when the child genuinely represents a specialized kind of parent.

---

# Practice: Is-a or Has-a?

For each relationship, decide whether inheritance is appropriate.

1. A `Dog` is an `Animal`.
2. A `Library` contains `Book` objects.
3. A `TeachingAssistant` is a `Student`.
4. A `Computer` contains a `Processor`.

**Question:** Which pairs could be modeled using inheritance?

---

# Review: Is-a or Has-a?

- `Dog` → `Animal`: **is-a**; inheritance makes sense.
- `Library` → `Book`: **has-a**; inheritance is not appropriate.
- `TeachingAssistant` → `Student`: **is-a**, assuming teaching assistants are students.
- `Computer` → `Processor`: **has-a**; inheritance is not appropriate.

Use inheritance for specialization, not simply to connect related objects.

---

## Extending a Parent Class

---

# A Parent Class with Shared Attributes

For the next example, students have both a name and a grade:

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

The parent class handles information common to all students.

---

# Adding a Child-Specific Attribute

An undergraduate student also has a `major`:

```python
class Undergraduate(Student):
    def __init__(self, name, grade, major):
        self.name = name
        self.grade = grade
        self.major = major
```

This works, but repeats the parent's initialization of `name` and `grade`.

**Question:** Can the child reuse `Student.__init__()` instead?

---

# Using `super()`

Call the parent's initializer instead of repeating its code:

```python
class Undergraduate(Student):
    def __init__(self, name, grade, major):
        super().__init__(name, grade)
        self.major = major

u = Undergraduate("Bob", 85, "Computer Science")
print(u.get_info())  # Bob: 85
print(u.major)       # Computer Science
```

- `super().__init__(name, grade)` reuses the parent initializer.
- `self.major = major` initializes the additional attribute.
- Both steps above initialize the **same `Undergraduate` object**; no separate `Student` object is created.

---

# What Happens Without `super()`?

```python
class Undergraduate(Student):
    def __init__(self, name, grade, major):
        self.major = major

u = Undergraduate("Bob", 85, "CS")
print(u.major)  # CS
print(u.name)   # AttributeError
```

- The child defines its own `__init__()`.
- Python does **not** automatically call `Student.__init__()`.
- `name` and `grade` are never initialized in this example.

**Fix:** Add `super().__init__(name, grade)` to the child initializer.

---

# Practice: Fix the Missing Attributes

The following program raises an `AttributeError`:

```python
class Graduate(Student):
    def __init__(self, name, grade, advisor):
        self.advisor = advisor

g = Graduate("Carol", 95, "Prof. Kim")
print(g.get_info())
```

**Tasks:**

1. Explain why `get_info()` fails even though it is inherited.
2. Fix `Graduate.__init__()` without duplicating the parent's code.

---

# Review: Fix the Missing Attributes

```python
class Graduate(Student):
    def __init__(self, name, grade, advisor):
        super().__init__(name, grade)
        self.advisor = advisor
```

- `get_info()` accesses `self.name` and `self.grade`.
- Without the parent initializer, those attributes are missing.
- `super().__init__(name, grade)` initializes them on the same object.

---

# Another Subclass: `Graduate`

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

Both subclasses reuse `Student.get_info()` and the parent's initialization logic.

---

# When Should We Use Inheritance?

Use inheritance when:

- The child represents a specialized kind of parent (**is-a**).
- Several related classes share meaningful behavior.
- Reusing the parent reduces duplicated code.

Do **not** use inheritance merely because classes have similarly named attributes.

For example:

- A `Car` **is a** `Vehicle`.
- A `Garage` **has** vehicles; a garage is **not** a vehicle.

---

## Practice and Review

---

# Predict the Output {.shrink}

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

1. What does the program print?
2. What happens if `super().__init__(x)` is removed?

---

# Practice: Vehicle Inheritance {.shrink}

Given the parent class:

```python
class Vehicle:
    def __init__(self, name, speed):
        self.name = name
        self.speed = speed

    def get_speed(self):
        return self.speed
```

Create two subclasses using `super().__init__()`:

- `Car` adds a `fuel_type` attribute.
- `Bicycle` adds a `gear_count` attribute.

**Goal:** Both subclasses should inherit `get_speed()`.

---

# Practice: Expected Behavior

Your subclasses should support the following code:

```python
car = Car("Sedan", 100, "Gasoline")
bike = Bicycle("Road Bike", 25, 18)

print(car.get_speed())   # 100
print(car.fuel_type)     # Gasoline
print(bike.get_speed())  # 25
print(bike.gear_count)   # 18
```

**Questions:**

- Which attributes should the parent initializer set?
- Which attributes should each child initializer set?

---

# Review: A Possible Solution {.shrink}

```python
class Car(Vehicle):
    def __init__(self, name, speed, fuel_type):
        super().__init__(name, speed)
        self.fuel_type = fuel_type

class Bicycle(Vehicle):
    def __init__(self, name, speed, gear_count):
        super().__init__(name, speed)
        self.gear_count = gear_count
```

- Both child classes reuse `Vehicle.__init__()` and `get_speed()`.
- Each child adds only the attribute specific to that kind of vehicle.
- `Car` and `Bicycle` are both kinds of `Vehicle`.

---

# Additional Practice: Extend `Vehicle`

Using the `Vehicle` and `Car` classes from the previous slides, add a method to `Car`:

```python
car = Car("Sedan", 100, "Gasoline")
print(car.describe())
# Sedan runs on Gasoline
```

**Requirements:**

- Implement `describe()` in `Car` only.
- Use attributes already initialized by `Vehicle` and `Car`.
- Do not modify the `Vehicle` class.

---

# Review: Extend `Vehicle`

Add this method inside `Car`:

```python
    def describe(self):
        return f"{self.name} runs on {self.fuel_type}"
```

- `self.name` was initialized by `Vehicle.__init__()`.
- `self.fuel_type` was initialized by `Car.__init__()`.
- The child can use both attributes in its own methods.

---

# Today

- **Inheritance** lets a child class reuse and extend a parent class.
- Inheritance should represent a meaningful **is-a** relationship.
- Subclasses inherit methods, including `__init__()` when they do not define their own.
- A subclass's own `__init__()` does not automatically run the parent's initializer.
- `super().__init__()` reuses the parent's initialization logic on the same object.

**Next:** overriding inherited methods and polymorphism.
