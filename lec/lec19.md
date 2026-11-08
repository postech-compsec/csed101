---
subtitle: "- Lec 19: Method Overriding and Design"
---

# Method Overriding and Design

## Learning Objectives

- Override inherited methods in a child class.
- Explain polymorphism through a common method interface.
- Identify classes, attributes, and methods from requirements.
- Read and draw UML class diagrams.
- Distinguish inheritance, aggregation, and composition.
- Design a small object-oriented program.

---

## Method Overriding

---

# Different Behavior, Same Method Name

A parent class defines a method that its children can replace.

```python
class Animal:
    def speak(self):
        return "Unknown sound"

class Dog(Animal):
    def speak(self):
        return "Woof!"

class Cat(Animal):
    def speak(self):
        return "Meow!"
```

Defining `speak()` again in a child class is **method overriding**.

---

# Which Method Runs?

```python
animals = [Animal(), Dog(), Cat()]

for animal in animals:
    print(animal.speak())
```

Output:

```text
Unknown sound
Woof!
Meow!
```

Python selects the method according to the actual object's class.

---

# Overriding: Follow the Actual Object

```python
class Animal:
    def speak(self):
        print("Some sound")

class Dog(Animal):
    def speak(self):
        print("Woof")

class Cat(Animal):
    def speak(self):
        print("Meow")

animals = [Dog(), Cat(), Animal()]
for animal in animals:
    animal.speak()
```

Output:

```text
Woof
Meow
Some sound
```

- Each object receives the **same method call**, `speak()`.
- Python chooses the method using the object's actual class.
- **Overriding** supplies a child-specific implementation; **polymorphism** lets the same calling code work with different object types.

---

# Polymorphism

**Polymorphism** allows objects of different types to respond to the same operation.

```python
def make_it_speak(animal):
    print(animal.speak())

make_it_speak(Dog())
make_it_speak(Cat())
```

The function does not need separate branches for dogs and cats.

Python also supports this style through **duck typing**: objects need not share a parent class if they provide the expected method.

---

# Extending Parent Behavior with `super()`

```python
class Student:
    def display(self):
        print("Student information")

class Graduate(Student):
    def display(self):
        super().display()
        print("Graduate information")

Graduate().display()
```

Output:

```text
Student information
Graduate information
```

`super().display()` calls the next implementation in the method resolution order.

---

# Worked Example: Shapes

```python
class Shape:
    def area(self):
        raise NotImplementedError

class Rectangle(Shape):
    def __init__(self, width, height):
        self.width = width
        self.height = height

    def area(self):
        return self.width * self.height
```

`Shape.area()` specifies an operation that subclasses are expected to implement.

---

# Another Shape

```python
class Triangle(Shape):
    def __init__(self, base, height):
        self.base = base
        self.height = height

    def area(self):
        return 0.5 * self.base * self.height

shapes = [Rectangle(2, 3), Triangle(4, 5)]
for shape in shapes:
    print(shape.area())
```

Output:

```text
6
10.0
```

---

## From Requirements to Classes

---

# From a Story to an Object Model

**Requirement:** A parking lot stores several cars. Each car has a color and speed. The lot can report the colors of all parked cars.

Ask three questions:

1. **What are the things?** Cars and a parking lot → candidate classes `Car`, `ParkingLot`.
2. **What do they remember?** `Car`: `color`, `speed`; `ParkingLot`: a list of cars.
3. **What can they do?** `Car.accelerate()`; `ParkingLot.show_colors()`.

```python
class ParkingLot:
    def __init__(self):
        self.cars = []

    def park(self, car):
        self.cars.append(car)

    def show_colors(self):
        for car in self.cars:
            print(car.color)
```

A parking lot **has cars**; it is not a kind of car. This is **composition/association**, not inheritance.

---

# How Do We Identify Classes?

A practical design process:

1. **Analyze requirements:** what must the system do?
2. **Identify concepts:** which entities matter?
3. **Define responsibilities:** what data and operations belong together?
4. **Identify relationships:** inheritance or has-a?
5. **Refine and validate:** remove unnecessary complexity and check requirements.

Class design is iterative; a first design rarely needs to be final.

---

# Example: Rock-Paper-Scissors

Requirements:

- A human plays against a computer.
- The game has multiple rounds.
- Each round determines a winner and updates the score.
- The final scores and winner are displayed.

Potential concepts:

- `Player`: name, score, and choice-making behavior.
- `HumanPlayer` and `ComputerPlayer`: different ways to choose.
- `Game`: controls rounds and scoring.

---

# Design the `Player` Class

```python
class Player:
    def __init__(self, name):
        self.name = name
        self.score = 0

    def add_score(self):
        self.score += 1

    def make_choice(self):
        raise NotImplementedError
```

The parent specifies a shared interface and common state.

---

# Override `make_choice()`

```python
import random

CHOICES = ["rock", "paper", "scissors"]

class HumanPlayer(Player):
    def make_choice(self):
        while True:
            choice = input("rock/paper/scissors: ")
            if choice in CHOICES:
                return choice

class ComputerPlayer(Player):
    def make_choice(self):
        return random.choice(CHOICES)
```

Both subclasses provide `make_choice()`, but use different implementations.

---

# A Game Uses Both Players

```python
class Game:
    def __init__(self, human, computer):
        self.human = human
        self.computer = computer

    def play_round(self):
        a = self.human.make_choice()
        b = self.computer.make_choice()
        print(a, "vs.", b)
        if a == b:
            return "tie"
        wins = {("rock", "scissors"),
                ("paper", "rock"),
                ("scissors", "paper")}
        winner = self.human if (a, b) in wins else self.computer
        winner.add_score()
        return winner.name
```

The game invokes the same method on two different player types.

---

# Try the Game

```python
human = HumanPlayer("Alice")
computer = ComputerPlayer("Computer")
game = Game(human, computer)

for _ in range(3):
    print("Winner:", game.play_round())

print(human.name, human.score)
print(computer.name, computer.score)
```

**Discussion:** Which parts of the code would change if we added a new type of player?

---

## UML Class Diagrams

---

# What Is a Class Diagram?

A **UML class diagram** describes:

- Classes and their responsibilities.
- Attributes and methods.
- Relationships among classes.

A typical class box has three compartments:

```{=latex}
\begin{center}
\begin{tikzpicture}[every node/.style={font=\small}]
\draw[fill=blue!9] (0,1.1) rectangle (5,1.8);
\draw (0,.1) rectangle (5,1.1);
\draw (0,-1) rectangle (5,.1);
\node at (2.5,1.45) {\textbf{Student}};
\node[anchor=west] at (.2,.6) {- name: str};
\node[anchor=west] at (.2,-.3) {+ display(): None};
\end{tikzpicture}
\end{center}
```

- `+` denotes public; `-` denotes private in UML notation.
- These symbols describe the **design**, not automatic Python access enforcement.

---

# Diagramming Inheritance

```{=latex}
\begin{center}
\begin{tikzpicture}[thick,every node/.style={font=\small,align=center},
 cls/.style={draw,rounded corners,fill=blue!8,minimum width=3cm,minimum height=1cm}]
\node[cls] (p) at (0,1.5) {Player};
\node[cls] (h) at (-3,-.8) {HumanPlayer};
\node[cls] (c) at (3,-.8) {ComputerPlayer};
\draw (h.north)--(p.south west);
\draw (c.north)--(p.south east);
\draw[fill=white] (p.south west) -- ++(-.2,-.35) -- ++(.45,.1) -- cycle;
\end{tikzpicture}
\end{center}
```

UML inheritance uses a solid line and a **hollow triangle pointing to the parent**.

---

# Is-a vs. Has-a

- `HumanPlayer` **is a** `Player` → inheritance.
- `Game` **has** two players → association / aggregation, depending on ownership semantics.
- `FruitShop` **has** fruits → aggregation is a possible model.

**Do not use inheritance for every relationship.**

The right relationship depends on the meaning and lifetime of the objects.

---

# Aggregation and Composition

- **Aggregation**: a whole groups parts that can exist independently.
- **Composition**: a whole owns parts whose lifetime is conceptually tied to it.

UML notation:

- Aggregation: **hollow diamond** at the whole.
- Composition: **filled diamond** at the whole.

For example, a university may group classrooms, while a classroom design may own its desk records.

---

# Draw the Two Relationships

```{=latex}
\begin{center}
\begin{tikzpicture}[thick,every node/.style={font=\small,align=center},
 cls/.style={draw,rounded corners,fill=blue!8,minimum width=3cm,minimum height=.85cm}]
\node[cls] (u) at (0,2) {University};
\node[cls] (c) at (0,0) {Classroom};
\node[cls] (d) at (0,-2) {Desk};
\draw (u.south)--(c.north);
\draw[fill=white] (0,1.58)--(-.15,1.36)--(0,1.14)--(.15,1.36)--cycle;
\draw (c.south)--(d.north);
\draw[fill=black] (0,-.42)--(-.15,-.64)--(0,-.86)--(.15,-.64)--cycle;
\node[right] at (.35,1) {Aggregation};
\node[right] at (.35,-1) {Composition};
\end{tikzpicture}
\end{center}
```

The diamond is placed at the **whole** end of the relationship.

---

# University and Classroom Example

```python
class Desk:
    def __init__(self, number):
        self.number = number

class Classroom:
    def __init__(self, name):
        self.name = name
        self.desks = [Desk(i) for i in range(1, 101)]

class University:
    def __init__(self, name):
        self.name = name
        self.classrooms = []

    def add_classroom(self, classroom):
        self.classrooms.append(classroom)
```

A university holds references to classrooms; each classroom creates its own desks.

---

# Run the University Example

```python
university = University("POSTECH")
room1 = Classroom("506")
room2 = Classroom("502")

university.add_classroom(room1)
university.add_classroom(room2)

for room in university.classrooms:
    print(room.name, len(room.desks))
```

Output:

```text
506 100
502 100
```

---

## Worked Design: Fruit Shop

---

# Fruit Shop Requirements

We want to:

- Store fruits with names and prices.
- Add and sell quantities of fruits.
- Refuse sales when stock is insufficient.
- Apply discounts to selected fruits.
- Show current inventory.

Candidate classes: `Fruit`, `Apple`, `Banana`, `DiscountedFruit`, `FruitShop`.

**Question:** Which relationships are inheritance? Which are has-a?

---

# Fruit Shop Class Diagram

```{=latex}
\begin{center}
\begin{tikzpicture}[thick,every node/.style={font=\scriptsize,align=center},
 cls/.style={draw,rounded corners,fill=blue!8,minimum width=2.65cm,minimum height=.9cm}]
\node[cls] (shop) at (0,2.7) {\textbf{FruitShop}\\inventory};
\node[cls] (fruit) at (0,.7) {\textbf{Fruit}\\name, price};
\node[cls] (a) at (-3,-1.5) {\textbf{Apple}};
\node[cls] (b) at (0,-1.5) {\textbf{Banana}};
\node[cls] (d) at (3,-1.5) {\textbf{DiscountedFruit}\\discount};
\draw (shop)--(fruit);
\draw[fill=white] (0,2.25)--(-.15,2.03)--(0,1.81)--(.15,2.03)--cycle;
\foreach \x in {a,b,d}{\draw[->] (\x.north)--(fruit.south);}
\end{tikzpicture}
\end{center}
```

The shop contains references to fruits, but is not itself a fruit.

---

# Designing `FruitShop`

```python
class FruitShop:
    def __init__(self):
        self.inventory = {}

    def add_fruit(self, fruit, quantity):
        name = fruit._name
        if name in self.inventory:
            self.inventory[name]["quantity"] += quantity
        else:
            self.inventory[name] = {
                "fruit": fruit, "quantity": quantity
            }

    def sell_fruit(self, name, quantity):
        if name not in self.inventory:
            return False
        entry = self.inventory[name]
        if quantity < 0 or entry["quantity"] < quantity:
            return False
        entry["quantity"] -= quantity
        return True
```

This design tracks inventory by fruit name; a larger system may need product IDs.

---

# Validate Against Requirements

```python
shop = FruitShop()
shop.add_fruit(Apple(1000), 30)
shop.add_fruit(Banana(500), 20)

print(shop.sell_fruit("Apple", 5))   # True
print(shop.sell_fruit("Banana", 25)) # False
print(shop.inventory["Apple"]["quantity"]) # 25
```

Further design questions:

- Where should discount information live?
- Should the shop return `True`/`False` or raise an exception?
- How should prices be displayed?

---

# Design Exercise

Design a simple **library lending system**.

Requirements:

- Books have titles and authors.
- Members can borrow and return books.
- The library tracks which books are available.

Draw a class diagram showing:

1. At least three classes.
2. Their important attributes and methods.
3. At least one relationship.

Explain why you chose each relationship.

---

# Today

- **Method overriding** replaces inherited behavior in a child class.
- **Polymorphism** allows one interface to work with multiple object types.
- Class design starts with requirements and responsibilities.
- UML class diagrams represent attributes, methods, and relationships.
- **Inheritance** models is-a; **aggregation/composition** model has-a relationships.

**Good design makes responsibilities and relationships clear.**
