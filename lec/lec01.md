---
subtitle: "- Lec 01: Computational Thinking and Python"
---

# Lecturer

## Seulbae Kim

- Assistant Professor of Computer Science and Engineering
- **Research:** Computer and Software Security
  - Finding bugs and vulnerabilities in real-world software
  - Fuzzing and program analysis
  - Security of robots and autonomous systems
- Contacts:
  - **Email:** seulbae@postech.ac.kr
  - **Office:** PIAI #434
  - **Web:** https://compsec.postech.ac.kr/

\vspace{\baselineskip}
**Come talk to me if you have questions about the course, programming, or
CS in general!**

---

# Teaching Assistants

## Eun-Hee Kim (Della)
* della@postech.ac.kr
* Head TA

## Uison Ju
* uison1229@postech.ac.kr

## Geunho Lee
* rootcom4@postech.ac.kr

\vspace{\baselineskip}
Asking questions is highly encouraged, but be sure to respect TA's time!
You should ask concrete and detailed questions.

---

# Course Goals

This course is not just about learning Python. By the end of this
course, you will be able to:

- Think computationally about problems
- Design solutions step by step and express them as programs
- Test and debug your programs systematically
- Become an independent programmer!

**Python is our tool for learning how to program.**

---

# Topics and Schedule {.shrink}

- **First half**
  - [W01] Computers, Programs, and Python
  - [W02] Variables, Types, Input and Output
  - [W03] Functions and Modules
  - [W04] Operators and Decision Structures
  - [W05] Repetition Structures / **Assignment \#1**
  - [W06] Data Structure
  - [W07] File I/O and Exception Handling
  - [W08] **Midterm Exam**
- **Second half**
  - [W09] More Data Structure / **Assignment \#2**
  - [W10] Object-oriented programming (1)
  - [W11] Object-oriented programming (2) / **Assignment \#3**
  - [W12] Sort, Search, and Recursion
  - [W13] GUI Programming and Event Handling / **Assignment \#4**
  - [W14] Numpy and Pandas
  - [W15] Review
  - [W16] **Final Exam**

---

# Course Logistics

- [Mon/Wed] Two 75-minute lectures per week that combine:
  - Concepts
  - Examples
  - Live coding
- [Fri] Weekly hands-on lab sessions
- Four Programming assignments

---

# Textbook

**Python Programming: An Introduction to Computer Science**\
John Zelle, 4th Edition

- Lectures generally follow the textbook
- Slides are not a substitute for programming
- Reading before and after class is strongly recommended

---

# Grading

  Component        Weight
  -------------- --------
  Midterm Exam        20%
  Final Exam          25%
  Lab                 15%
  Assignments         30%
  Quiz                 5%
  Attendance           5%
  **Total**              **100%**

---

# Ways to Succeed in this Course

- Attend lectures and stay engaged
- Review the slides before and after class
- Practice hands-on
  - Programming is a skill; you cannot learn it passively
- Master each topic before moving on
  - Concepts build on one another; skipping fundamentals makes later
    topics much harder
- Get help early
  - Attend TA office hours and ask questions before you fall behind
- DO NOT CHEAT
  - Cheating eventually hurts you

**Do not accumulate technical debt in your learning.**

---

# Academic Integrity

Programming is learned by **writing programs yourself**.

- Discussing concepts is encouraged
- Asking for help is encouraged
- Copying solutions is not
- Submitting code you do not understand defeats the purpose

The goal is not just to get the correct output.

**The goal is to learn how to produce it yourself.**

---

# Why Learn Programming in the AI Era?

AI can already generate code. So why learn programming?

Programming is more than writing code --- it is:

1.  Understanding the problem
2.  Breaking it into smaller problems
3.  Designing a solution
4.  Expressing the solution precisely --- **AI can help here**
5.  Testing whether it actually works

You still need to know what to ask for, judge whether the result is
correct, and debug it when it fails.

**AI changes how we program. It does not eliminate the need to understand programming.**

**This course is about all five steps.**

---

# Enough Administration.

## Let's start with computational thinking.

---

# Computational Thinking

**Computational thinking** is the ability to formulate and solve
problems so that a computer can help us perform the work efficiently.

Three central ideas:

- **Abstraction**
  - Simplify a complex problem and focus on its essential properties
- **Algorithm**
  - Define a clear and concrete procedure for solving the problem
- **Automation**
  - Make the solution reproducible by having a computer carry it out

---

# Computational Thinking: From Problem to Computation {.shrink}

Some problems take far too long to solve manually.

Computational thinking asks us to:

1.  **Redefine the problem** in a form a computer can handle
    - Abstraction and modeling
2.  **Specify a method** for solving it
    - Algorithm
3.  **Make the method repeatable**
    - Automation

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

---

# Example: From Problem to Computation

**Problem:** Who is the top-performing student in the class?

``` text
Alice (F): 82   Bob (M): 91   Carol (F): 76   Dave (M): 91
```

- **Abstraction / Modeling**
  - Represent each student's performance using a score
  - Ignore information that is irrelevant to this problem
  - Decide how to handle ties
- **Algorithm**
  - Keep track of the largest score seen so far
  - Compare it against each new score in turn
- **Automation**
  - Let the computer repeat this comparison for any list of scores

---

# Algorithm vs. Program

- **Algorithm**
  - A language-independent procedure for solving a problem
- **Program**
  - An algorithm expressed in a form a computer can execute
- **Programming language**
  - A notation for expressing programs

``` text
Problem → Algorithm → Programming Language → Program → Computer
```

---

# A Simple Problem

## Print "Hello, World!"

The task is simple:

> Make the computer display `Hello, World!`

But we can express the solution using many different programming
languages.

---

# One Problem, Different Languages (1)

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

---

# One Problem, Different Languages (2)

### Rust

``` rust
fn main() {
    println!("Hello, World!");
}
```

### Python

``` python
print("Hello, World!")
```

The problem is the same.

The **language changes how we express the solution**.

---

# Where Are Different Languages Used?

- **C** and Rust
  - Operating systems
  - Embedded systems
  - Low-level and performance-critical software
- **C++**
  - Games and graphics
  - Systems and high-performance applications
  - Embedded systems
- **Python**
  - Automation and scripting
  - Data analysis and AI
  - Web and application development

There is no single "best" language for every problem.

---

# Why Python?

Python has several properties that make it useful for both learning and
practical development:

- **Readable syntax**
  - Programs are relatively close to pseudocode
- **Concise syntax**
  - Less boilerplate for simple programs
- **Interactive execution**
  - Easy to experiment and get immediate feedback
- **Large ecosystem**
  - Widely used in AI, data science, automation, and many other areas
- **General-purpose and cross-platform**
  - Useful far beyond this course

For this course, the most important advantage is simple:

**Python lets us focus on problem solving without too much syntactic
overhead.**

---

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

---

# Example: Input → Processing → Output {.shrink}

Suppose our input contains scores:

``` text
ID  Exam 1   Exam 2   Exam 3
01      90       90       90
02      88       90       89
03      80       82       81
04      79       79       79
05      70       70       70
```

Our program can:

1.  Read the scores
2.  Compute totals or averages
3.  Determine grades
4.  Write the result

``` text
01 90 A
02 89 B
03 81 B
04 79 C
05 70 C
```

---

# Decomposing a Problem

As problems become larger, we divide them into **smaller, manageable tasks**.

Suppose we want to write a program that processes student scores:

\begin{center}
\begin{tikzpicture}[
  >=Latex,
  task/.style={
    draw,
    rounded corners,
    minimum width=31mm,
    minimum height=10mm,
    align=center
  },
  problem/.style={
    draw,
    rounded corners,
    minimum width=45mm,
    minimum height=11mm,
    align=center
  },
  every node/.style={font=\small}
]

\node[problem] (problem) {\textbf{Process Student Scores}};

\node[task, below=15mm of problem, xshift=-51mm] (read)
  {Read\\scores};

\node[task, below=15mm of problem, xshift=-17mm] (average)
  {Compute\\average};

\node[task, below=15mm of problem, xshift=17mm] (grade)
  {Determine\\grade};

\node[task, below=15mm of problem, xshift=51mm] (output)
  {Display\\result};

\draw[->] (problem.south) -- ++(0,-5mm) -| (read.north);
\draw[->] (problem.south) -- ++(0,-5mm) -| (average.north);
\draw[->] (problem.south) -- ++(0,-5mm) -| (grade.north);
\draw[->] (problem.south) -- ++(0,-5mm) -| (output.north);

\end{tikzpicture}
\end{center}

Instead of solving the entire problem at once, we can think about
each task separately.

**This process is called decomposition.**


---

# Functions as Building Blocks

One way to decompose a Python program is to use **functions**.

``` python
def add(x, y):
    return x + y

a = 10
b = 20
sum = add(a, b)

print(sum)
```

The details are not important yet. For now, notice that `add()` packages a
specific task into a reusable unit.

We will learn how functions work later in the course.

---

# Python Execution Environment

A Python installation provides a **Python interpreter**, which executes
Python programs.

You can start the interpreter from a terminal and use it interactively:

``` python
$ python3
Python 3.9.6 (default, May 22 2026, 11:13:45)
[Clang 21.0.0 (clang-2100.1.1.101)] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> print("Hello world!")
Hello world!
>>> 1 + 2
3
```

The standard Python distribution also includes **IDLE**, a simple development
environment with an interactive Python Shell.

For larger programs and projects, you can use other development environments.

---

# Python Development Environments

Python can be downloaded from the official distribution at
**python.org**, which also includes **IDLE**.

Other ways to write Python code include:

- Visual Studio Code
- Jupyter Notebook
- PyCharm
- Other text editors and IDEs

The environment is a tool. **The Python language is what we are learning.**

## This week's lab will cover the setup!

---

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

---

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

---

# Code It Yourself: A Tiny Program

Try this small interactive program:

``` python
name = input("What is your name? ")
print("Hello,", name)
```

Then extend it:

``` python
age = int(input("How old are you? "))
print("Next year, you will be", age + 1)
```

You do not need to understand every piece yet.

**Over the next few lectures, we will unpack exactly what is happening here.**

---

# Today

We covered:

- Computational thinking
  - Abstraction
  - Algorithms
  - Automation
- Algorithms, programs, and programming languages
- Why we use Python
- Input → processing → output
- Program decomposition and functions
- Python execution environments
- Our first interactive Python programs

Next: **a rapid tour of Python basics**

