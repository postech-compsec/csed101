---
subtitle: "- Lec 01: Introduction"
---


# Course Goals

By the end of this course, you will be able to:

* Translate a problem into a computational solution
* Write clear and correct Python programs
* Break complex problems into manageable pieces
* Test and debug your programs systematically
* Become an independent programmer!

---

# What This Course Is About

This course is not just about learning Python.

We will learn how to:

* Think computationally about problems
* Design solutions step by step
* Express those solutions as programs
* Test whether our solutions actually work
* Improve our solutions when they do not

**Python is our tool for learning how to program.**

---

# Topics

* **First half**
  * Computers, programs, and Python
  * Variables, expressions, and input/output
  * Numbers and computation
  * Functions and abstraction
  * Decision structures
  * Loops
  * Strings

* **Second half**
  * Lists and collections
  * Files and persistent data
  * Program design and testing
  * Classes and objects
  * Algorithms and problem solving
  * Recursion
  * Vibe coding with AI

---

# Course Logistics

* Two 75-minute lectures per week
* Lectures combine:
  * Concepts
  * Examples
  * Live coding
  * “Code It Yourself” activities
* Programming assignments
* Hands-on lab sessions

**Bring a laptop and be ready to write code.**

---

# Textbook

**Python Programming: An Introduction to Computer Science**  
John Zelle, 4th Edition

* Lectures generally follow the textbook
* Slides are not a substitute for programming
* Reading before and after class is strongly recommended

---

# Grading

| Component | Weight |
|---|---:|
| Midterm Exam | 25% |
| Final Exam | 25% |
| Assignments | 30% |
| Lab | 15% |
| Attendance | 5% |

**Total: 100%**

---

# Ways to Succeed in this Course

* Attend lectures and stay engaged
* Review the slides before and after class
* Participate in “Code It Yourself” activities
* Practice hands-on
  * Programming is a skill; you cannot learn it passively
* Get help early
  * Attend TA office hours and ask questions before you fall behind
* Do not cheat
  * Avoid creating technical debt in your learning

---

# Programming Is a Cumulative Skill

Programming concepts build on one another.

```text
variables
    ↓
conditions
    ↓
loops
    ↓
functions
    ↓
data structures
    ↓
larger programs
```

If you skip the fundamentals, later topics become much harder.

**Do not accumulate technical debt in your learning.**

---

# Academic Integrity

Programming is learned by **writing programs yourself**.

* Discussing concepts is encouraged
* Asking for help is encouraged
* Copying solutions is not
* Submitting code you do not understand defeats the purpose

The goal is not just to get the correct output.

**The goal is to learn how to produce it yourself.**

---

# What About AI?

AI tools can generate working code surprisingly well.

But:

> Getting a program is not the same as learning to program.

In this course, the goal is to develop the ability to:

* Understand code
* Reason about code
* Write code
* Debug code

We will revisit AI-assisted programming later in the course.

---

# Enough Administration.

## Let's talk about computers.

---

# Computers Are Everywhere

Computers appear in many different forms:

* Laptops and smartphones
* Cars
* Robots and drones
* Game consoles
* Home appliances
* Medical devices
* Cloud servers

They look very different.

**What do they have in common?**

---

# The Universal Machine

A computer is a **universal machine**.

Unlike a calculator or a microwave oven, a general-purpose computer is not designed for just one task.

The same computer can:

* Browse the web
* Play a game
* Edit a photograph
* Analyze scientific data
* Train an AI model

What determines what the computer does?

**The program.**

---

# Hardware vs. Software

A computer system consists of:

* **Hardware**
  * The physical components of the computer
* **Software**
  * Programs that tell the hardware what to do

The same hardware can perform completely different tasks by running different software.

---

# What Is a Program?

A **program** is a sequence of instructions that tells a computer what to do.

For example, a program might:

1. Get some input
2. Perform a calculation
3. Make a decision
4. Repeat some operations
5. Produce some output

Programming is the process of creating these instructions.

---

# Why Learn Programming?

You use software every day.

But programming allows you to go beyond simply **using** software.

You can:

* Automate repetitive tasks
* Analyze data
* Build applications
* Control hardware
* Solve problems that existing software cannot

Programming turns a computer into a tool for solving **your** problems.

---

# Why Learn Programming in the AI Era?

AI can already generate code...

So why learn programming?

* AI can write code, but **you must know what to ask for**
* You must be able to **read and understand** what it generates
* You must determine whether the code is **correct**
* You must **debug** it when it fails
* You must connect pieces of code into a **complete solution**

**AI changes how we program—not the need to understand programming.**

---

# Programming Is More Than Writing Code

The hard part is often not typing the code.

It is:

1. Understanding the problem
2. Breaking it into smaller problems
3. Designing a solution
4. Expressing the solution precisely
5. Testing whether it actually works

AI can help with Step 4.

**This course is about all five.

---

# What Is Computer Science?

Computer science is not simply:

> “the study of computers”

Computers are the tools.

Computer science is fundamentally about:

**What can be computed, and how can we compute it?**

---

# Computer Science

Computer science includes questions such as:

* How should information be represented?
* How can a problem be solved algorithmically?
* How efficiently can it be solved?
* What problems are difficult to compute?
* Are there problems that cannot be computed at all?

Programming is one of the fundamental tools we use to explore these questions.

---

# Hardware Basics

A modern computer contains several major components:

* **CPU (Central Processing Unit)**
  * Executes instructions
* **Main memory (RAM)**
  * Stores programs and data currently in use
* **Secondary storage**
  * Stores programs and data persistently
* **Input devices**
  * Keyboard, mouse, sensors, ...
* **Output devices**
  * Display, speakers, actuators, ...

---

# Inside a Computer

Conceptually:

```text
              +----------------+
              |      CPU       |
              +-------+--------+
                      |
              +-------+--------+
              |  Main Memory   |
              +-------+--------+
                      |
       +--------------+--------------+
       |                             |
+------+-------+              +------+-------+
|    Input     |              |    Output    |
+--------------+              +--------------+

             Secondary
              Storage
```

Programs and data move between these components as the computer operates.

---

# The CPU

The CPU performs simple operations such as:

* Arithmetic
* Comparing values
* Moving data
* Reading and writing memory
* Choosing which instruction to execute next

A CPU does not directly understand:

```python
print("Hello!")
```

It executes much simpler **machine instructions**.

---

# The Fetch–Execute Cycle

At a simplified level, the CPU repeatedly:

1. **Fetches** the next instruction from memory
2. **Decodes** the instruction
3. **Executes** the instruction

Then it repeats.

```text
Fetch → Decode → Execute
  ↑                  |
  +------------------+
```

Billions of these simple operations can happen every second.

---

# A Computer Is Surprisingly Simple

At the hardware level, computers perform very simple operations.

Yet they can:

* Render realistic 3D graphics
* Search billions of web pages
* Simulate physical systems
* Understand human language
* Control autonomous robots

How?

**Complex behavior is built from many simple instructions.**

---

# Software

Hardware alone is not very useful.

Software provides the instructions that make the hardware useful.

Two important categories:

* **System software**
  * Operating systems, device drivers, utilities
* **Application software**
  * Browsers, games, editors, scientific programs, ...

---

# The Operating System

The **operating system (OS)** manages the computer's hardware and provides services to programs.

Examples:

* Windows
* macOS
* Linux
* Android
* iOS

The OS manages resources such as:

* CPU
* Memory
* Storage
* Devices

---

# Where Does Our Python Program Fit?

When we write:

```python
print("Hello, world!")
```

many layers are involved.

```text
Your Python Program
        ↓
      Python
        ↓
 Operating System
        ↓
     Hardware
```

Fortunately, we do not need to control the hardware directly.

Programming languages provide a much more convenient way to express computation.

---

# Programming Languages

A computer ultimately executes **machine language**.

Humans generally write programs using **high-level programming languages**.

Examples:

* Python
* C
* C++
* Java
* JavaScript
* Rust

High-level languages allow us to describe computation in a form that humans can understand.

---

# Machine Language vs. High-Level Language

Machine instructions look roughly like:

```text
10110000 01100001
```

A high-level language allows us to write:

```python
print("Hello, world!")
```

Which one would you rather write?

---

# From Program to Execution

A high-level program must eventually be translated into instructions that the computer can execute.

Two traditional approaches are:

* **Compiler**
  * Translates a program into another form before execution
* **Interpreter**
  * Executes a program through another program

Python is commonly used through an interpreter.

We will see this in action next.

---

# Meet Python

Python is a high-level, general-purpose programming language.

It is widely used for:

* Automation
* Web applications
* Scientific computing
* Data analysis
* Artificial intelligence
* Cybersecurity

But for us, its most important property is:

**Python is a good language for learning how to program.**

---

# Your First Interaction with Python

Start Python and try:

```python
>>> 2 + 3
5
```

Now try:

```python
>>> 10 * 20
200
```

Python can evaluate expressions interactively.

---

# Hello, World!

Now try:

```python
>>> print("Hello, world!")
Hello, world!
```

Congratulations.

You have just instructed a computer to do something.

---

# Try It Yourself

Before running each expression, **predict the result**.

```python
>>> 3 + 4 * 5
```

```python
>>> (3 + 4) * 5
```

```python
>>> print("3 + 4")
```

```python
>>> print(3 + 4)
```

Were all of your predictions correct?

---

# Programming Requires Precision

Compare:

```python
print("3 + 4")
```

and:

```python
print(3 + 4)
```

They look similar.

But they mean different things.

**Computers do exactly what the program says.**

Not what you intended it to say.

---

# Making Mistakes Is Part of Programming

Try:

```python
print("Hello, world!"
```

What happens?

Read the error message.

Fix the program.

Run it again.

**Making, understanding, and fixing mistakes is a normal part of programming.**

---

# Today

We learned:

* What this course is about
* How to succeed in this course
* Computers as universal machines
* Hardware and software
* The basic components of a computer
* The fetch–execute cycle
* The role of an operating system
* Programming languages
* Our first interaction with Python

---

# Next Time

## Programming Languages and Python

We will move from individual commands to a **complete Python program**.

And we will meet this:

```python
x = 3.9 * x * (1 - x)
```

A tiny piece of code with surprisingly interesting behavior.
