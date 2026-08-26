# CLAUDE.md

This repository contains lecture materials for CSED101: Programming & Problem
Solving at POSTECH.

The course is an introductory programming course taught in English using Python.
Lecture materials are authored in Markdown and converted to 16:9 Beamer PDF
slides using Pandoc.

## Repository Structure

```text
.
├── Makefile
├── CLAUDE.md
├── README.md
├── config/
│   ├── header.tex
│   ├── metadata.yaml
│   └── kmbeamer/
├── fig/
│   ├── lec01_*.png
│   ├── lec02_*.png
│   └── ...
├── lec/
│   ├── lec01.md
│   ├── lec02.md
│   └── ...
└── slides/
    ├── lec01.pdf
    ├── lec02.pdf
    └── ...
```

- `lec/` contains Markdown source files for lectures.
  - Naming convention: lec/lecNN.md
- `fig/` contains figures used by lecture slides.
  - Use semantic filenames scoped by lecture: `lecNN_<description>.<ext>`
- `slides/` contains generated PDF files.
  - Do not manually edit files in this directory.
- Do not make modifications directly inside `config/kmbeamer/`.

## Building
Run `make` to build all lecture slides.

## Markdown Slide Format
A level-1 heading starts a new slide:
```md
# Variables and Values

A **variable** associates a name with a value.
```

Use level-2 headings for subsections within a slide when useful:
```md
# Variables

## Assigning a Value
...
```

Slides are separated explicitly with `---`.

Add `{.shrink}` attribute to level-1 heading if the slide is excessively long.

## Itemized Lists
Use `-` for bullet list items, not `*`.

Indent nested items by two spaces per level, not four:
```md
- First half
  - [W01] Computers, programs, and Python
  - [W02] Variables and types
- Second half
  - [W09] File I/O
```

Exception: a bullet nested directly under a numbered list item must stay
indented to match that item's content column (e.g., four spaces under
`1.  `), since less indentation breaks the nesting in Pandoc.

