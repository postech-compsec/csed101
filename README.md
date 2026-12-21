# CSED101: Programming & Problem Solving

Course materials for POSTECH's **CSED101: Programming & Problem Solving**.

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

## Lecture Schedule (Fall 2026)

| Week | Lectures | Topics |
|---|---|---|
| 1 | `lec01`, `lec02` | Computational Thinking and Python; A Tour of Python Basics |
| 2 | `lec03`, `lec04` | Variables, Types, and Copying; Input and Output |
| 3 | `lec05`, `lec06` | Functions; Scope Rules and Modules |
| 4 | `lec07`, `lec08` | Operators and Decision Structures; Repetition Structures (1) |
| 5 | `lec09` | Repetition Structures (2) (Monday: holiday) |
| 6 | `lec10`, `lec11` | Lists and Tuples; Strings and Dictionaries |
| 7 | `lec12`, `lec13` | Files and Exceptions; Midterm Exam Preparation |
| 8 | - | **Midterm Exam** |
| 9 | `lec14`, `lec15` | Midterm Exam Review; Sets and Data Structures Wrap-Up |
| 10 | `lec16`, `lec17` | Object-Oriented Programming; `self`, Encapsulation, Operator Overloading |
| 11 | `lec18`, `lec19` | Classes and Inheritance; Method Overriding and Design |
| 12 | `lec20`, `lec21` | Sorting and Searching; Recursion |
| 13 | `lec22`, `lec23` | GUI Programming I and II (`tkinter`) |
| 14 | `lec24`, `lec25` | NumPy; pandas |
| 15 | `lec26`, `lec27` | Quiz (`quiz/`) and Final Exam Preparation |
| 16 | - | **Final Exam** |

## Repo Structure

```text
.
+-- Makefile            # Builds every lec/lecNN.md into slides/csed101-lecNN.pdf
+-- README.md
+-- lec/                # Lecture sources (Pandoc Markdown), lec01.md ... lec27.md
+-- slides/             # Generated PDF slides (build output, git-ignored)
+-- assets/             # Images referenced from lectures
+-- config/
|   +-- metadata.yaml   # Title, author, institute, semester shown on every title slide
|   +-- header.tex      # Beamer theme selection, colors, and LaTeX packages
|   +-- kmbeamer/       # Beamer theme files (LightConsole etc.), found via TEXINPUTS
+-- quiz/               # Quiz source (LaTeX) and its own Makefile
```

## Building the Slides

The slides are written in Markdown and converted to Beamer PDFs by Pandoc,
which runs `pdflatex` under the hood. Each `lec/lecNN.md` becomes
`slides/csed101-lecNN.pdf`.

### 1. Install the Requirements

You need:

- **Pandoc** 3.x (tested with 3.10)
- **A LaTeX distribution** with `pdflatex` and these packages: `beamer`,
  `pgf` (TikZ), `pgfplots`, `framed`, `svgcolor`
- **GNU Make**

The simplest route is a full TeX Live / MacTeX install, which already includes
every package above.

**macOS (Homebrew):**

```bash
brew install pandoc
brew install --cask mactex-no-gui      # full TeX Live, ~5 GB
# Open a new terminal afterwards so /Library/TeX/texbin is on PATH
```

If disk space matters, use BasicTeX instead and add the needed packages:

```bash
brew install --cask basictex
sudo tlmgr update --self
sudo tlmgr install beamer pgf pgfplots framed svgcolor
```

**Ubuntu / Debian:**

```bash
sudo apt install make pandoc texlive-latex-extra texlive-pictures texlive-fonts-recommended
```

(If the distro's Pandoc is older than 3.x, install a release `.deb` from
<https://github.com/jgm/pandoc/releases>.)

**Windows:** use WSL and follow the Ubuntu instructions.

Check the toolchain:

```bash
pandoc --version
pdflatex --version
kpsewhich beamer.cls pgfplots.sty framed.sty svgcolor.sty   # each should print a path
```

### 2. Build

Run these from the repository root (the Makefile uses relative paths).

Build all slides (only lectures whose sources changed are rebuilt):

```bash
make
```

Build a single lecture:

```bash
make slides/csed101-lec01.pdf
```

Force a rebuild, for example after editing files under `config/kmbeamer/`
(the Makefile only tracks `lec/*.md` and `config/header.tex`):

```bash
make -B slides/csed101-lec01.pdf   # or: make clean && make
```

Remove generated PDFs:

```bash
make clean
```

## Writing and Editing Lectures

- Each lecture file starts with YAML front matter giving its subtitle:

  ```markdown
  ---
  subtitle: "- Lec 07: Operators and Decision Structures"
  ---
  ```

- Separate slides with a line containing exactly three dashes (`---`).
- `# Title` starts a slide. Add `{.shrink}` to the heading
  (`# Long Slide {.shrink}`) to scale down content that overflows.
- Raw LaTeX works inline (e.g. `\vspace{\baselineskip}`), and TikZ/pgfplots
  are preloaded with common libraries in `config/header.tex`. Lecture-specific
  packages can go in that lecture's front matter under `header-includes:`.
- Images live in `assets/` and are referenced relative to the repo root,
  e.g. `![](assets/cat.png)`.
- To add a lecture, create `lec/lecNN.md` (two-digit number); `make` picks
  it up automatically.

## Reusing the Course in a New Semester

1. Update `config/metadata.yaml` (`author`, `institute`, `date`, e.g.
   `"Spring 2027"`). These appear on every title slide.
2. Update instructor-specific content, in particular the "Lecturer" slide
   and announcements in `lec/lec01.md`, plus any dated announcements in
   other lectures (search for `# Announcement`).
3. Update the schedule table above if the topic order changes.
4. To change the look, edit `config/header.tex`: `\usetheme{...}` /
   `\usecolortheme{...}` choose among the themes in `config/kmbeamer/`, and
   the `denim` color override sets the accent color (POSTECH red by default).
5. Rebuild everything with `make clean && make`.

## Building the Quiz

The quiz is a standalone LaTeX document:

```bash
cd quiz
make          # builds 26fa.pdf with pdflatex
make clean
```

For a new semester, copy `26fa.tex` to a new name (e.g. `27sp.tex`) and set
`TARGET` in `quiz/Makefile` to match.
