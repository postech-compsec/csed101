---
subtitle: "- Lec 01: Computational Thinking and Python"
---

# Lecturer

## Seulbae Kim

* Assistant Professor of Computer Science and Engineering
* **Research:** Computer and Software Security
  * Finding bugs and vulnerabilities in real-world software
  * Fuzzing and program analysis
  * Security of robots and autonomous systems
* Contacts:
  * **Email:** seulbae@postech.ac.kr
  * **Office:** PIAI #434
  * **Web:** https://compsec.postech.ac.kr/

**Come talk to me if you have questions about the course, programming, or
CS in general!**

------------------------------------------------------------------------

# Course Goals

By the end of this course, you will be able to:

-   Translate a problem into a computational solution
-   Write clear and correct Python programs
-   Break complex problems into manageable pieces
-   Test and debug your programs systematically
-   Become an independent programmer!

------------------------------------------------------------------------

# What This Course Is About

This course is not just about learning Python.

We will learn how to:

-   Think computationally about problems
-   Design solutions step by step
-   Express those solutions as programs
-   Test whether our solutions actually work
-   Improve our solutions when they do not

**Python is our tool for learning how to program.**

------------------------------------------------------------------------

# Topics

-   **First half**
    -   Computers, programs, and Python
    -   Variables, expressions, and input/output
    -   Numbers and computation
    -   Functions and abstraction
    -   Decision structures
    -   Loops
    -   Strings
-   **Second half**
    -   Lists and collections
    -   Files and persistent data
    -   Program design and testing
    -   Classes and objects
    -   Algorithms and problem solving
    -   Recursion
    -   Vibe coding with AI

------------------------------------------------------------------------

# Course Logistics

-   Two 75-minute lectures per week that combine:
    -   Concepts
    -   Examples
    -   Live coding
-   Four Programming assignments
-   Weekly hands-on lab sessions

<!-- **Be ready to write code with the computers in front of you!** -->

------------------------------------------------------------------------

# Textbook

**Python Programming: An Introduction to Computer Science**\
John Zelle, 4th Edition

-   Lectures generally follow the textbook
-   Slides are not a substitute for programming
-   Reading before and after class is strongly recommended

------------------------------------------------------------------------

# Grading

  Component        Weight
  -------------- --------
  Midterm Exam        30%
  Final Exam          30%
  Assignments         20%
  Lab                 15%
  Attendance           5%

**Total: 100%**

------------------------------------------------------------------------

# Ways to Succeed in this Course

-   Attend lectures and stay engaged
-   Review the slides before and after class
-   Practice hands-on
    -   Programming is a skill; you cannot learn it passively
-   Get help early
    -   Attend TA office hours and ask questions before you fall behind
-   DO NOT CHEAT
    -   Cheating eventually hurts you

------------------------------------------------------------------------

# Programming Is a Cumulative Skill

Programming concepts build on one another.

``` text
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

------------------------------------------------------------------------

# Academic Integrity

Programming is learned by **writing programs yourself**.

-   Discussing concepts is encouraged
-   Asking for help is encouraged
-   Copying solutions is not
-   Submitting code you do not understand defeats the purpose

The goal is not just to get the correct output.

**The goal is to learn how to produce it yourself.**

------------------------------------------------------------------------

# Why Learn Programming in the AI Era?

AI can already generate code.

So why learn programming?

-   You must know **what to ask for**
-   You must be able to **read and understand** generated code
-   You must determine whether the code is **correct**
-   You must **debug** it when it fails
-   You must connect pieces of code into a **complete solution**

**AI changes how we program---not the need to understand programming.**

------------------------------------------------------------------------

# Programming Is More Than Writing Code

The hard part is often not typing the code.

It is:

1.  Understanding the problem
2.  Breaking it into smaller problems
3.  Designing a solution
4.  Expressing the solution precisely
5.  Testing whether it actually works

AI can help with Step 4.

**This course is about all five.**

------------------------------------------------------------------------

# Enough Administration.

## Let's start with computational thinking.

------------------------------------------------------------------------

# Computational Thinking

**Computational thinking** is the ability to formulate and solve
problems so that a computer can help us perform the work efficiently.

Three central ideas:

-   **Abstraction**
    -   Simplify a complex problem and focus on its essential properties
-   **Algorithm**
    -   Define a clear and concrete procedure for solving the problem
-   **Automation**
    -   Make the solution reproducible by having a computer carry it out

------------------------------------------------------------------------

# Computational Thinking: From Problem to Computation

Some problems take far too long to solve manually.

Computational thinking asks us to:

1.  **Redefine the problem** in a form a computer can handle
    -   Abstraction and modeling
2.  **Specify a method** for solving it
    -   Algorithm
3.  **Make the method repeatable**
    -   Automation

``` text
Real-world problem
       ↓
Abstraction / Modeling
       ↓
Algorithm
       ↓
Automation
       ↓
Computational solution
```

------------------------------------------------------------------------

# Example: Representing Information

Computers ultimately represent information as numbers.

**ASCII** is one early standard for representing characters numerically.

![An example of digital information and an ASCII reference
table](fig/lec01_digital_information.png){width="42%"} ![ASCII
table](fig/lec01_ascii_table.png){width="36%"}

------------------------------------------------------------------------

# Programming Languages and Operating Systems

Programming languages and operating systems have evolved together with
computing platforms.

![Programming-language and operating-system timeline from the original
lecture](fig/lec01_pl_os_timeline.png){width="90%"}

------------------------------------------------------------------------

# A Simple Problem

## Print "Hello, World!"

The task is simple:

> Make the computer display `Hello, World!`

But we can express the solution using many different programming
languages.

------------------------------------------------------------------------

# One Problem, Different Languages

### C

``` c
#include <stdio.h>

int main(void) {
    printf("Hello, World!\n");
    return 0;
}
```

### C++

``` cpp
#include <iostream>

int main() {
    std::cout << "Hello, World!" << std::endl;
    return 0;
}
```

------------------------------------------------------------------------

# One Problem, Different Languages

### Python

``` python
print("Hello, World!")
```

The problem is the same.

The **language changes how we express the solution**.

------------------------------------------------------------------------

# Educational Programming Languages

Not every programming language is designed for the same purpose.

**Scratch** is a visual programming language developed for learning
programming.

![Scratch programming environment](fig/lec01_scratch.png){width="72%"}

------------------------------------------------------------------------

# Educational Programming Languages

**Entry** is another block-based programming environment designed for
software education.

![Entry programming environment](fig/lec01_entry.png){width="45%"} ![Entry
block example](fig/lec01_entry_blocks.png){width="38%"}

------------------------------------------------------------------------

# Programming Languages

Different languages make different design trade-offs.

  ------------------------------------------------------------------------
  Language                            First appeared Some key
                                                     characteristics
  --------------------- ---------------------------- ---------------------
  C                                             1972 Procedural, low-level
                                                     memory access, high
                                                     performance

  C++                                           1983 Multi-paradigm,
                                                     object-oriented, high
                                                     performance

  Python                                        1991 Interpreted, dynamic
                                                     typing, concise
                                                     syntax, automatic
                                                     memory management
  ------------------------------------------------------------------------

There is no single "best" language for every problem.

------------------------------------------------------------------------

# Where Are Different Languages Used?

-   **C**
    -   Operating systems
    -   Embedded systems
    -   Low-level and performance-critical software
-   **C++**
    -   Games and graphics
    -   Systems and high-performance applications
    -   Embedded systems
-   **Python**
    -   Automation and scripting
    -   Data analysis and AI
    -   Web and application development

------------------------------------------------------------------------

# Why Python?

Python provides several properties that make it useful for both learning
and practical development:

-   **Dynamic typing**
-   **Object-oriented programming**
-   **Large library ecosystem**
-   **Readable and concise syntax**
-   **Cross-platform support**
-   **Extensibility**

For this course, the most important advantage is simple:

**Python lets us focus on problem solving without too much syntactic
overhead.**

------------------------------------------------------------------------

# A General Program Structure

Many programs can be understood using three broad stages:

``` text
Input
  ↓
Processing
  ↓
Output
```

For example:

``` text
Student scores
      ↓
Compute totals / averages / grades
      ↓
Grade report
```

The **algorithm** defines what happens during processing.

------------------------------------------------------------------------

# Example: Input → Processing → Output

Suppose our input contains scores:

``` text
0010 90 90 90
0020 88 90 89
0030 80 82 81
0040 79 79 79
0050 70 70 70
```

Our program can:

1.  Read the scores
2.  Compute totals or averages
3.  Determine grades
4.  Write the result

``` text
0010 90 A
0020 89 B
0030 81 B
0040 79 C
0050 70 C
```

------------------------------------------------------------------------

# Modularizing a Program

As problems become larger, we divide them into smaller units.

``` text
        Problem
           |
    +------+------+ 
    |      |      |
  Input  Process Output
```

A **module** is a program unit that:

-   Handles a specific part of the larger problem
-   Can be understood and developed more independently

**Decomposition is a fundamental problem-solving technique.**

------------------------------------------------------------------------

# Functions as Modules

In C, a program is typically organized as a collection of functions.

``` c
#include <stdio.h>

int add(int x, int y);

int main(void) {
    int a, b, sum;
    scanf("%d %d", &a, &b);
    sum = add(a, b);
    printf("%d", sum);
    return 0;
}

int add(int x, int y) {
    return x + y;
}
```

The program begins execution from `main()`.

------------------------------------------------------------------------

# Python Supports Multiple Programming Styles

Python is a **multi-paradigm** language.

We can organize Python programs using several styles:

-   Procedural programming
-   Object-oriented programming
-   Functional programming

You do **not** need to understand all of them today.

This is a preview of what Python programs can look like.

------------------------------------------------------------------------

# Procedural Programming

Procedural programming organizes a solution as a sequence of operations,
often divided into functions.

``` python
def add(x, y):
    return x + y

result = add(10, 20)
print(result)
```

We will learn functions in detail later.

------------------------------------------------------------------------

# Object-Oriented Programming

Object-oriented programming groups related **data** and **behavior**
into objects.

``` python
class Car:
    speed = 0

    def upspeed(self, value):
        self.speed += value
```

A class acts as a template for creating objects.

We will return to classes in the second half of the course.

------------------------------------------------------------------------

# Functional Programming

Python also supports functional programming techniques.

For example, a small anonymous function can be written with `lambda`:

``` python
add = lambda x, y: x + y
print(add(30, 50))
```

For now, just recognize that Python supports more than one way to
organize programs.

------------------------------------------------------------------------

# How a Python Program Runs

A Python file may contain:

-   Function definitions
-   Class definitions
-   Other executable statements

Example:

``` python
def add(num1, num2):
    return num1 + num2

class Car:
    speed = 0

    def upspeed(self, value):
        self.speed += value

total = add(100, 200)
print(total)
```

Python executes top-level statements in order.

------------------------------------------------------------------------

# Python Execution Environment

A Python installation normally provides an **interpreter**.

IDLE provides two useful modes:

-   **Python Shell**
    -   Good for short, interactive experiments
-   **Code editor**
    -   Better for longer programs saved as files

We will use both interactive experimentation and program files.

------------------------------------------------------------------------

# Python.org

Python can be downloaded from the official Python distribution.

![Python download page shown in the original
lecture](fig/lec01_python_download.png){width="80%"}

------------------------------------------------------------------------

# Python Development Environments

There are many ways to write Python.

Examples include:

-   IDLE
-   Visual Studio Code
-   Jupyter Notebook
-   PyCharm
-   Other text editors and IDEs

The environment is a tool.

**The Python language is what we are learning.**

------------------------------------------------------------------------

# Examples of Python Environments

![Python IDLE](fig/lec01_idle.png){width="45%"} ![Visual Studio
Code](fig/lec01_vscode.png){width="38%"}

------------------------------------------------------------------------

# More Python Environments

![Jupyter Notebook](fig/lec01_jupyter.png){width="45%"}
![PyCharm](fig/lec01_pycharm.png){width="42%"}

------------------------------------------------------------------------

# Live Coding: Your First Python Session

Start Python and try:

``` python
>>> 2 + 3
5
```

Then:

``` python
>>> print("Hello, World!")
Hello, World!
```

Try changing the text and the expression.

------------------------------------------------------------------------

# Code It Yourself

Before running each expression, **predict the result**.

``` python
>>> 3 + 4 * 5
```

``` python
>>> (3 + 4) * 5
```

``` python
>>> print("3 + 4")
```

``` python
>>> print(3 + 4)
```

Then run them and compare your predictions.

------------------------------------------------------------------------

# Today

We covered:

-   Computational thinking
    -   Abstraction
    -   Algorithms
    -   Automation
-   Programming languages
-   Why we use Python
-   Input → processing → output
-   Modular program structure
-   Several styles of Python programming
-   Python execution environments

Next: **a rapid tour of Python basics**
