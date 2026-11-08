---
subtitle: "- Lec 16: Object-Oriented Programming"
---

# Object-Oriented Programming

## Learning Objectives

- Explain the ideas behind object-oriented programming (OOP).
- Distinguish a **class** from an **object** (instance).
- Define **attributes** and **methods** in a class.
- Create multiple objects with independent states.
- Use `__init__()` to initialize objects.
- Distinguish **instance variables** from **class variables**.

---

## Why Object-Oriented Programming (OOP)?

---

# Representing Cars with Variables without OOP

Imagine a game with several cars. Each car has a **color** and a **speed**.

```python
car1_color = "red"
car1_speed = 0
car2_color = "blue"
car2_speed = 0
```

- The red car's speed is stored in `car1_speed`.
- The blue car's speed is stored in `car2_speed`.
- We use variable names to keep each car's information together.

**Question:** What new variables would we need for a third car?
What about a fourth, a fifth, or even a tenth car?

---

# Managing Multiple Cars without OOP

Suppose the game now has 100 cars.

- Each car needs its own color and speed.
- We must keep track of which variables describe the same car.

```python
car3_color = "..."
car3_speed = 0
# ...
car100_color = "..."
car100_speed = 0
```

As the number of cars increases, we need more variables and must carefully
track which variables belong to which car.

**Question: Can we better organize the information for each car?**

---

# Changing a Car's Speed without OOP

So far, we have represented each car using separate variables.
Now suppose we want to increase a car's speed.

We can define a function to perform this operation:
```python
def increase_speed(speed, amount):
    return speed + amount

car1_speed = increase_speed(car1_speed, 20)
car2_speed = increase_speed(car2_speed, 10)
```

* The function calculates a new speed but does not know which car it belongs to.
* We must explicitly pass each car's speed to the function and assign the result
  back to the correct variable.

**Question: Can we organize each car's data and the relevant functions together?**

---

# A Better Way to Organize Programs

What if each car could keep track of *its own* data and the actions it can perform?

For example, a car would have:

- **Data:** its color and current speed.
- **Actions:** speed up and slow down.

We want to create many cars with the same kinds of data and actions, but with **different values**.

This is the motivation for **object-oriented programming (OOP)**.

---

# What Is an Object?

An **object** is a programming entity that combines related **data** and **operations**.

For example, a car object can maintain:

- **Data (attributes):** its color and current speed.
- **Operations (methods):** increasing or decreasing its speed.

```text
car1                       car2
------------------         ------------------
color = "red"              color = "blue"
speed = 20                 speed = 50

increase_speed()           increase_speed()
decrease_speed()           decrease_speed()
```

- Both objects support the same operations.
- However, changing one car's speed does not affect the other car.

---

# Classes and Objects

- A **class** defines a new kind of object.
- An **object** (or **instance**) is created from a class.
- A class specifies the attributes and methods its instances can use.

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,thick,
 every node/.style={font=\small,align=center},
 cls/.style={draw,rounded corners,fill=blue!10,minimum width=3.5cm,minimum height=1.25cm},
 obj/.style={draw,rounded corners,fill=green!10,minimum width=2.8cm,minimum height=1.1cm}]
\node[cls] (car) at (0,1.8) {\textbf{Car class}\\color, speed, upSpeed()};
\node[obj] (a) at (-3,-.6) {car1\\red, 20};
\node[obj] (b) at (0,-.6) {car2\\blue, 50};
\node[obj] (c) at (3,-.6) {car3\\white, 0};
\draw[->] (car)--(a) node[midway,above left]{creates};
\draw[->] (car)--(b);
\draw[->] (car)--(c);
\end{tikzpicture}
\end{center}
```

Each instance can have its own state.

---

# Defining a Class

A **class** describes a kind of object. In Python, we define one using the `class` keyword.

```python
class Car:
    pass
```

- `Car` is the name of our new class.
- The indented block is the **class body**.
- `pass` means the class body is empty for now; we will add to it shortly.

A class is a definition, not an individual car. Next, we will create cars from it.

---

# Creating Car Objects

We create an **object** (or **instance**) by calling the class name.

```python
class Car:
    pass

car1 = Car()
car2 = Car()
```

- `Car()` creates a new car object.
- `car1` and `car2` refer to **different objects** of the same class.
- Neither car has a color or speed yet; we will add these next.

---

# Implementing the Car Example: Adding Attributes

An **attribute** is data associated with an object. We use **dot notation** to assign and access it.

```python
car1.color = "red"
car1.speed = 0

car2.color = "blue"
car2.speed = 0

print(car1.color, car1.speed)  # red 0
print(car2.color, car2.speed)  # blue 0
```

- `car1.color` and `car1.speed` belong to `car1`.
- `car2.color` and `car2.speed` belong to `car2`.
- Unlike `car1_color` and `car1_speed`, these values are grouped **within each object**.

---

# Instance State

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,thick,
 every node/.style={font=\small},
 box/.style={draw,rounded corners,fill=blue!7,minimum width=3.5cm,minimum height=2cm,align=left}]
\node[box] (a) at (-2.6,0) {\textbf{car1}\\color = "red"\\speed = 20};
\node[box] (b) at (2.6,0) {\textbf{car2}\\color = "blue"\\speed = 50};
\node at (0,-1.7) {Different instances hold different values.};
\end{tikzpicture}
\end{center}
```

Changing one instance does not automatically change another.

```python
car1.speed = 30
print(car1.speed)  # 30
print(car2.speed)  # 50
```

---

# Adding Behavior: Methods {.shrink}

So far, we have defined attributes to represent a car's data.
Now, let's define an operation that increases its speed.
A **method** is a function defined inside a class.

```python
class Car:
    def upSpeed(self, amount):
        self.speed += amount

car1 = Car()
car1.speed = 0
car1.upSpeed(20)
print(car1.speed)  # 20
```

- `car1.upSpeed(20)` calls the method on `car1`.
- `self` refers to the object receiving the method call (here, `car1`).
- `self.speed += amount` updates **that object's** speed.

We will examine `self` in more detail in the next lecture.

---

# Procedural vs. Object-Oriented Programming

- **Procedural programming:** Organize a program around functions that operate on data.
- **Object-oriented programming:** Organize a program around objects that combine data and related operations.
- Both approaches are useful; the choice depends on the problem.

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,thick,
  every node/.style={font=\small},
  data/.style={draw,rounded corners,fill=blue!8,minimum width=2.4cm,minimum height=.8cm},
  func/.style={draw,rounded corners,fill=orange!12,minimum width=2.4cm,minimum height=.8cm}]
\node at (-3,2.1) {\textbf{Procedural}};
\node[data] (d) at (-3,1) {Data};
\node[func] (f) at (-3,-.5) {Functions};
\draw[<->] (d)--(f);
\node at (2.5,2.1) {\textbf{Object-oriented}};
\node[draw,rounded corners,fill=gray!7,minimum width=3.7cm,minimum height=3cm] (o) at (2.5,.2) {};
\node[data] at (2.5,1) {Attributes};
\node[func] at (2.5,-.5) {Methods};
\node at (2.5,-1.65) {\small One object};
\end{tikzpicture}
\end{center}
```

---

# The Problem with Manual Initialization

```python
car1 = Car()
car1.speed = 0

car2 = Car()
# Forgot to set car2.speed!

car2.upSpeed(10)  # AttributeError
```

Every car should start with valid attributes.

**Can we initialize the object automatically when we create it?**

---

## Constructors and Initialization

---

# The `__init__()` Method

Python calls `__init__()` automatically when a new class instance is initialized.

```python
class Car:
    def __init__(self):
        self.color = "white"
        self.speed = 0

car1 = Car()
car2 = Car()

print(car1.color, car1.speed)  # white 0
print(car2.color, car2.speed)  # white 0
```

- `__init__` has **two underscores** before and after `init`.
- It initializes the instance's attributes.
- More precisely, `__new__()` creates the object; `__init__()` initializes it.

---

# Initialization with Parameters

We can supply initial values when creating an object.

```python
class Car:
    def __init__(self, color, speed):
        self.color = color
        self.speed = speed

car1 = Car("red", 20)
car2 = Car("blue", 50)

print(car1.color, car1.speed)  # red 20
print(car2.color, car2.speed)  # blue 50
```

`self.color = color` stores the argument `color` in the current object's attribute.

---

# A Complete `Car` Class

```python
class Car:
    def __init__(self, name, speed=0):
        self.name = name
        self.speed = speed

    def upSpeed(self, amount):
        self.speed += amount

    def downSpeed(self, amount):
        self.speed -= amount

    def getSpeed(self):
        return self.speed
```

- `speed=0` gives the parameter a default value.
- Each car has its own `name` and `speed`.

---

# Using the `Car` Class

```python
car1 = Car("Sedan")
car2 = Car("Truck", 40)

car1.upSpeed(30)
car2.downSpeed(10)

print(car1.name, car1.getSpeed())
print(car2.name, car2.getSpeed())
```

Output:

```text
Sedan 30
Truck 30
```

**Question:** What happens if we call `car1.upSpeed(5)` twice?

---

# Trace Two Cars: Independent State {.shrink}

```python
class Car:
    def __init__(self, color):
        self.color = color
        self.speed = 0

    def accelerate(self, amount):
        self.speed += amount

red = Car("red")
blue = Car("blue")
red.accelerate(20)
print(red.color, red.speed)    # red 20
print(blue.color, blue.speed)  # blue 0
```

**Trace:** `red.accelerate(20)` changes `red.speed`, not `blue.speed`.

**Check:** What would `blue.accelerate(5)` change? Predict the next two printed speeds before running the code.

---

# Instance Variables vs. Class Variables {.shrink}

- An **instance variable** belongs to an individual instance.
- A **class variable** belongs to the class and is shared unless shadowed by an instance attribute.

```python
class Car:
    count = 0  # class variable

    def __init__(self, name):
        self.name = name  # instance variable
        Car.count += 1

car1 = Car("Sedan")
car2 = Car("Truck")

print(car1.name)  # Sedan
print(car2.name)  # Truck
print(Car.count)  # 2
```

---

# Visualizing Class and Instance Variables

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,thick,
 every node/.style={font=\small,align=center},
 cls/.style={draw,rounded corners,fill=orange!13,minimum width=3cm,minimum height=1.1cm},
 obj/.style={draw,rounded corners,fill=blue!8,minimum width=3.2cm,minimum height=1.2cm}]
\node[cls] (c) at (0,1.6) {\textbf{Car}\\count = 2};
\node[obj] (a) at (-2.8,-.8) {\textbf{car1}\\name = "Sedan"};
\node[obj] (b) at (2.8,-.8) {\textbf{car2}\\name = "Truck"};
\draw[->] (a.north) -- (c.south west) node[midway,left]{class};
\draw[->] (b.north) -- (c.south east);
\end{tikzpicture}
\end{center}
```

Prefer `Car.count` when accessing or updating the shared class variable.

---

# Class Variables: A Common Pitfall

```python
class Car:
    count = 0

car1 = Car()
car2 = Car()

car1.count = 10

print(car1.count)  # 10
print(car2.count)  # 0
print(Car.count)   # 0
```

`car1.count = 10` creates an **instance attribute**; it does not change `Car.count`.

To change the shared value, use `Car.count = 10`.

---

# Check Your Understanding

```python
class Student:
    school = "POSTECH"

    def __init__(self, name):
        self.name = name

a = Student("Alice")
b = Student("Bob")
a.name = "Amy"
```

Predict:

1. What does `print(a.name, b.name)` display?
2. What does `print(Student.school)` display?
3. How many `Student` instances were created?

---

# Code It Yourself: `BankAccount`

Define a `BankAccount` class with:

- An `owner` attribute.
- A `balance` attribute, initially `0`.
- A `deposit(amount)` method that increases the balance.
- A `getBalance()` method that returns the balance.

Test it:

```python
a = BankAccount("Alice")
a.deposit(100)
a.deposit(50)
print(a.getBalance())  # 150
```

---

# Today

- **Class:** a definition for creating objects.
- **Object/instance:** an individual value created from a class.
- **Attribute:** data associated with an object.
- **Method:** a function associated with a class/object.
- **`__init__()`:** initializes a new instance.
- **Instance variable:** belongs to one instance.
- **Class variable:** shared through the class.

**Next:** `self`, encapsulation, and operator overloading through practical examples.
