# CSED101: Programming & Problem Solving

Course materials for **CSED101: Programming & Problem Solving**.

## Course Structure

The course consists of two 75-minute lectures per week.

Lectures combine:
- Conceptual explanations
- Worked examples
- Live coding
- **Code It Yourself** exercises

## Textbook

The course broadly follows:

> John Zelle, *Python Programming: An Introduction to Computer Science*, 4th Edition.

## Lecture Schedule (tentative)

| Week | Topic |
|---|---|
| 1 | Computers, Programs, and Python |
| 2 | Variables, Expressions, and I/O |
| 3 | Numbers and Computation |
| 4 | Functions and Abstraction |
| 5 | Decision Structures |
| 6 | Loops |
| 7 | Strings |
| 8 | Midterm Exam |
| 9 | Lists and Collections |
| 10 | Files and Persistent Data |
| 11 | Program Design and Testing |
| 12 | Classes and Objects |
| 13 | Algorithms and Problem Solving |
| 14 | Recursion |
| 15 | Vibe Coding |
| 16 | Final Exam |

## Repo Structure

```text
.
+-- Makefile
+-- README.md
+-- lec/        # Lecture sources (Markdown)
    +-- lec01.md
+-- slides/     # Generated PDF slides
+-- code/       # Code used in lectures
+-- figures/    # Figures and other assets
+-- config/     # Style config
    +-- header.tex
```

## Building the Slides

### Requirements

- Pandoc
- LaTeX with Beamer support

### Build All Slides

```bash
make
```

Generated PDFs are placed in `slides/`.

### Build a Single Lecture

For example:

```bash
make slides/lec01.pdf
```

### Clean Generated Files

```bash
make clean
```
