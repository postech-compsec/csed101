---
subtitle: "- Lec 19: Method Overriding and Design"
---

# Method Overriding and Design

## Learning Objectives

- Override inherited methods in a child class.
- Explain polymorphism through a common method interface.
- Identify classes, attributes, and methods from requirements.
- Design a small object-oriented program.

---

## Method Overriding and Polymorphism

---

# Why Method Overriding?

In the previous lecture,
we learned that child classes can **inherit methods** from a parent class.

But what if different child classes need different behavior?

Suppose we have an `Animal` class with a `speak()` method.

- A `Dog` should say `"Woof!"`.
- A `Cat` should say `"Meow!"`.
- Both are animals, but they should not use the same `speak()` implementation.

**Question:** Can child classes replace an inherited method with their own
implementation?

**Solution:** Method overriding allows each child class to define its own
version of an inherited method.

---

# Different Behavior, Same Method Name

A parent class defines a method that its children can replace.

```python
class Animal:
    def speak(self):
        return "Unknown sound"

class Dog(Animal):
    def speak(self): # overriding by replacement
        return "Woof!"

class Cat(Animal):
    def speak(self): # overriding by replacement
        return "Meow!"
```

Defining `speak()` again in a child class is **method overriding**.

---

# Overriding: Replacing vs. Extending Behavior {.shrink}

A child class can **replace** a parent's method or **extend** its behavior.

```python
class Student:
    def display(self):
        print("Student information")

class Graduate(Student):
    def display(self): # overriding by extension
        super().display()
        print("Graduate information")

Graduate().display()
```

Output:

```text
Student information
Graduate information
```

- **Replacing:** `Dog.speak()` provides its own behavior instead of `Animal.speak()`.
- **Extending:** `Graduate.display()` calls `Student.display()` using `super()`, then adds more behavior.
- `super().__init__()` in Lec 18 is also one form of method overriding.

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

# Practice: Which Method Runs? {.shrink}

```python
class Animal:
    def speak(self):
        return "Unknown"

class Dog(Animal):
    def speak(self):
        return "Woof"

class Puppy(Dog):
    pass

for animal in [Animal(), Dog(), Puppy()]:
    print(animal.speak())
```

1. Predict the output.
2. Which `speak()` method does `Puppy` use?
3. What would change if `Puppy` defined its own `speak()`?

---

# Review: Which Method Runs?

```text
Unknown
Woof
Woof
```

- `Animal()` uses `Animal.speak()`.
- `Dog()` uses the overridden `Dog.speak()`.
- `Puppy()` inherits `Dog.speak()` because it does not override it.
- If `Puppy` defines `speak()`, its own implementation runs.

---

# Why Polymorphism? {.shrink}

Suppose we want to make different animals speak through a single function.

Without a common method interface, we might write:

```python
def make_it_speak(animal):
    if isinstance(animal, Dog):
        print("Woof!")
    elif isinstance(animal, Cat):
        print("Meow!")
    else:
        print("Unknown sound")
```

- The function must know about each specific animal type.
- Adding another animal type requires modifying the function.

**Question:** Can one function work with different animal types without checking their types?

---

# Polymorphism: One Interface, Different Behaviors

**Polymorphism** allows objects of different types to respond to the same operation.

```python
def make_it_speak(animal):
    print(animal.speak())

make_it_speak(Dog())     # Woof!
make_it_speak(Cat())     # Meow!
make_it_speak(Animal())  # Unknown sound
```

- The function calls `speak()` without checking the object's type.
- Each object uses the appropriate implementation of `speak()`.
- The same function works with all three classes.

**Key idea:** The same method call can produce different behavior depending on the object.

---

# Overriding vs. Polymorphism

These concepts are related, but they describe different things.

**Method overriding:**

- A child class defines its own implementation of an inherited method.
- Example: `Dog` overrides `Animal.speak()`.

**Polymorphism:**

- The same calling code works with objects of different classes.
- Example: `make_it_speak()` works with both `Dog` and `Cat`.

**Overriding** provides different implementations;
**polymorphism** lets us use them through a common interface.

---

# Practice: Adding Another Animal

Suppose we introduce another subclass:

```python
class Cow(Animal):
    def speak(self):
        return "Moo!"
```

Recall the existing function:

```python
def make_it_speak(animal):
    print(animal.speak())
```

1. What does `make_it_speak(Cow())` print?
2. Do we need to modify `make_it_speak()`?
3. What happens if `Cow` does not override `speak()`?

---

# Review: Adding Another Animal

1. `make_it_speak(Cow())` prints `Moo!`.
2. No change to `make_it_speak()` is needed: it calls `speak()` on the object it receives.
3. Without an override, `Cow` inherits `Animal.speak()` and prints `Unknown sound`.

**Benefit:** We can add new subclasses without changing code that uses the common method interface.

---

# Example: Shapes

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

`NotImplementedError` indicates that the base method is intentionally unfinished; subclasses are expected to implement `area()`.

---

# Example: Adding Another Shape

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

## Designing Object-Oriented Programs

---

# Why Object-Oriented Design?

So far, we have learned how to define classes, create objects, use inheritance, and override methods.

But in a programming problem, **the classes are not usually given to us**.

We must decide:

- What classes are needed?
- What data and behavior should each class contain?
- How should the classes relate to one another?

**Object-oriented design** is the process of making these decisions.

---

# From Requirements to Classes

A practical design process:

1. **Understand requirements:** What should the program do?
2. **Identify classes:** What are the important entities?
3. **Assign responsibilities:** What does each class know and do?
4. **Choose relationships:** Which classes inherit from or use others?
5. **Check the design:** Does it satisfy the requirements?

We will apply these steps to a Rock-Paper-Scissors game.

---

# Example: Rock-Paper-Scissors

**Requirements:**

- A human plays against a computer.
- The game has multiple rounds.
- Each round determines a winner and updates the score.
- The final scores and winner are displayed.

**Question:** Which classes would help us organize this program?

---

# Identifying Classes and Responsibilities

A possible design:

- **`Player`:** Stores a player's name and score; provides a way to make a choice and add earned point.
- **`HumanPlayer`:** Gets a choice from the user.
- **`ComputerPlayer`:** Chooses randomly.
- **`Game`:** Manages rounds, determines winners, and updates scores.

**Relationships:**

- `HumanPlayer` and `ComputerPlayer` **are** kinds of `Player` (inheritance).
- `Game` **has** players (association).

Next, we implement these responsibilities as classes.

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

# A Game Uses Both Players {.shrink}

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

# Try the Game {.shrink}

```python
human = HumanPlayer("Alice")
computer = ComputerPlayer("Computer")
game = Game(human, computer)

for _ in range(3):
    print("Winner:", game.play_round())

print(human.name, human.score)
print(computer.name, computer.score)
if human.score > computer.score:
    print("Overall winner:", human.name)
elif computer.score > human.score:
    print("Overall winner:", computer.name)
else:
    print("Overall result: Tie")
```

**Discussion:** Which parts of the code would change if we added a new type of player?

---

## Practice and Review

---

# Practice: Override `calculate_pay()`

```python
class Employee:
    def __init__(self, name, salary):
        self.name = name
        self.salary = salary

    def calculate_pay(self):
        return self.salary
```

Create `PartTimeEmployee(Employee)` that:

- Accepts `name`, `hourly_rate`, and `hours`.
- Uses `super().__init__(name, 0)` to initialize the common attributes.
- Overrides `calculate_pay()` to return `hourly_rate * hours`.

---

# Practice: Expected Behavior

```python
employees = [
    Employee("Alice", 3000),
    PartTimeEmployee("Bob", 20, 30)
]

for employee in employees:
    print(employee.name, employee.calculate_pay())
```

Expected output:

```text
Alice 3000
Bob 600
```

**Question:** Why can the loop use the same method call for both objects?

---

# Review: A Possible Solution

```python
class PartTimeEmployee(Employee):
    def __init__(self, name, hourly_rate, hours):
        super().__init__(name, 0)
        self.hourly_rate = hourly_rate
        self.hours = hours

    def calculate_pay(self):
        return self.hourly_rate * self.hours
```

- The child reuses the parent's name initialization.
- `calculate_pay()` is overridden for hourly pay.
- The common loop demonstrates **polymorphism**.

---

# Design Exercise: Library Lending System

Requirements:

- Books have titles and authors.
- Members can borrow and return books.
- The library tracks which books are available.

**Tasks:**

1. Identify three candidate classes.
2. Propose their attributes and methods.
3. Explain whether each relationship is **is-a** or **has-a**.

---

# Review: One Possible Library Design

| Class | Attributes | Methods |
|---|---|---|
| `Book` | `title`, `author`, `available` | — |
| `Member` | `name`, `borrowed_books` | `borrow()`, `return_book()` |
| `Library` | `books`, `members` | `add_book()`, `find_available()` |

- A `Library` **has** books and members.
- A `Member` **has** a collection of borrowed books.
- None of these relationships requires inheritance.

**Discussion:** Which class should update `Book.available` when a book is borrowed?

---

# Today

- **Method overriding** replaces inherited behavior in a child class.
- **Polymorphism** allows one interface to work with multiple object types.
- Object-oriented design identifies classes, responsibilities, and relationships from requirements.
- **Inheritance** models is-a; **associations** can model has-a relationships.

**Good design makes responsibilities and relationships clear.**
