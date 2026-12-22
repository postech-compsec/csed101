---
subtitle: "- Lec 08: Repetition Structures (1)"
---

# `while` Statement

A `while` loop repeats as long as a condition is true.

``` python
while condition:
    statements
```

-   The condition is checked before each iteration.
-   If the condition is `True`, the loop body executes.
-   After each iteration, the condition is checked again.
-   The loop stops when the condition becomes `False`.

------------------------------------------------------------------------

# Sum from 1 to 10 Using `while`

``` python
sum_ = 0

i = 1
while i < 11:
    sum_ = sum_ + i
    i = i + 1

print("Sum from 1 to 10: %d" % sum_)
```

``` text
Sum from 1 to 10: 55
```

------------------------------------------------------------------------

# Basic `while` Example

Print the numbers from 1 to 5.

``` python
i = 1
while i <= 5:
    print(i)
    i += 1
```

``` text
1
2
3
4
5
```

1.  Set `i = 1`.
2.  Check whether `i <= 5` is `True`.
3.  Execute `print(i)`, then increment `i` by 1.
4.  The loop ends when the condition becomes `False`.

------------------------------------------------------------------------

# Repeat Until User Input is "exit"

Repeat until the user enters `exit`.

``` python
command = ""
while command != "exit":
    command = input("Enter command: ")
    print(f"You entered: {command}")
```

``` text
Enter command: hello
You entered: hello
Enter command: exit
You entered: exit
```

-   The loop terminates when the user enters `exit`.

------------------------------------------------------------------------

# Infinite Loop (`while True`) {.shrink}

`while True` creates an infinite loop because its condition is always
`True`. Use `break` to terminate the loop when needed.

``` python
count = 0
while True:
    print(f"Count: {count}")
    count += 1
    if count == 5:
        break
```

``` text
Count: 0
Count: 1
Count: 2
Count: 3
Count: 4
```

-   `while True` is always true.
-   When `count == 5`, `break` terminates the loop.

------------------------------------------------------------------------

# Using `break`

Use `break` to terminate a loop immediately.

``` python
i = 0
while i < 10:
    print(i)
    if i == 5:
        break
    i += 1
```

``` text
0
1
2
3
4
5
```

-   When `i == 5`, `break` terminates the loop.

------------------------------------------------------------------------

# Practice: `break`

Add consecutive integers starting from 1, and find the first integer at
which the cumulative sum (`sum_`) reaches or exceeds 1000.

``` python
sum_ = 0

while True:
    sum_ += i

    if sum_ >= 1000:
        break

    i += 1

print("First position where the sum from 1 exceeds 1000: %d" % i)
```

``` text
First position where the sum from 1 exceeds 1000: 45
```

------------------------------------------------------------------------

# Using `continue`

When `continue`is encountered, the rest of the current iteration is skipped
and execution proceeds to the next iteration.

``` python
i = 0
while i < 5:
    i += 1
    if i == 3:
        continue
    print(i)
```

``` text
1
2
4
5
```

-   When `i == 3`, `continue` skips to the next iteration.

------------------------------------------------------------------------

# Practice `continue`

Compute the sum from 1 to 100 while skipping multiples of 3: `1 + 2 + 4 + 5 + 7 + 8 + 10 + ...`.

``` python
sum_ = 0
i = 0

while i < 100:
    i += 1
    if i % 3 == 0:
        continue
    print(f"adding {i} to {sum_}", end=" ")
    sum_ += i
    print(f"new sum: {sum_}")

print("Sum from 1 to 100 excluding multiples of 3: %d" % sum_)
```

``` text
Sum from 1 to 100 excluding multiples of 3: 3367
```

------------------------------------------------------------------------

# Using `else` with `while`

Use an `else` block to execute code after the loop terminates normally,
without encountering `break`.

``` python
i = 1
while i <= 3:
    print(i)
    i += 1
else:
    print("Loop finished!")
```

``` text
1
2
3
Loop finished!
```

-   If the loop finishes without `break`, the `else` block is executed.

------------------------------------------------------------------------

## Example: Rock-Paper-Scissors

------------------------------------------------------------------------

# Rock-Paper-Scissors Game

### 1. Game Overview

Implement a Rock-Paper-Scissors game in which the user plays against the
computer.

### 2. Main Components

-   **User's choice:** The user selects rock, paper, or scissors.
-   **Computer's choice:** The computer randomly selects rock, paper, or
    scissors.
-   **Result display:** Compare the two choices, determine whether the
    user wins, loses, or draws, and display the result.

### 3. Starting the Game

At the start of each round, prompt the user to choose rock, paper, or
scissors.

------------------------------------------------------------------------

# Rock-Paper-Scissors Game

### 4. Functions to Implement

-   `get_user_choice()` receives the user's input.
-   `get_computer_choice()` randomly generates a number from 1 to 3 for
    the computer's choice.
-   `determine_winner()` compares the user's and computer's choices to
    determine the winner.
-   `print_choice()` displays each choice graphically on the screen (using
    ASCII art)

### 5. Repeating the Game

After each round, ask whether the user wants to continue. Repeat the
game until the user chooses to stop.

### 6. Ending the Game

When the game ends, display the total numbers of wins, losses, and
draws.

------------------------------------------------------------------------

# Structure Chart for RPS Game

```{=latex}
\begin{center}
\begin{tikzpicture}[
  node distance=0.7cm and 0.1cm,
  every node/.style={font=\scriptsize, align=center},
  box/.style={draw, rounded corners, inner sep=4pt, minimum height=0.7cm},
  main/.style={box, minimum width=4.2cm},
  func/.style={box, text width=3.3cm},
  line/.style={draw, -latex}
]
\node[main] (main) {\texttt{main()}\\Manage game loop and scores};

\node[func, below left=of main, xshift=0.0cm] (user)
  {\texttt{get\_user\_choice()}\\Get user input};
\node[func, right=of user, xshift=0.0cm] (computer)
  {\texttt{get\_computer\_choice()}\\Generate random choice};
\node[func, right=of computer, xshift=0.0cm] (print)
  {\texttt{print\_choice()}\\Print ASCII art};
\node[func, right=of print, xshift=0.0cm] (winner)
  {\texttt{determine\_winner()}\\Determine winner};

\draw[line] (main) -- (user);
\draw[line] (main) -- (computer);
\draw[line] (main) -- (print);
\draw[line] (main) -- (winner);
\end{tikzpicture}
\end{center}
```

- `main()` manages the game loop and the win/loss/draw counts.
- `get_user_choice()` gets user input.
- `get_computer_choice()` generates a random choice from 1 to 3.
- `print_choice(choice)` prints ASCII graphics for the selected
  choice.
- `determine_winner()` decides and returns the winner.

------------------------------------------------------------------------

# Data Flow Diagram for RPS Game {.shrink}

```{=latex}
\begin{center}
\begin{tikzpicture}[
    font=\small,
    >=Stealth,
    process/.style={
        draw=blue!70!black,
        fill=blue!10,
        very thick,
        minimum width=4.2cm,
        minimum height=1.05cm,
        align=center
    },
    main/.style={
        process,
        minimum width=4.8cm,
        minimum height=1.3cm
    },
    entity/.style={
        draw=teal!70!black,
        fill=teal!8,
        very thick,
        double,
        minimum width=2.2cm,
        minimum height=1.0cm,
        align=center
    },
    output/.style={
        draw=violet!80!black,
        fill=violet!8,
        very thick,
        double,
        minimum width=2.2cm,
        minimum height=1.0cm,
        align=center
    },
    flow/.style={
        ->,
        very thick,
        draw=orange!80!black
    },
    flowlabel/.style={
        font=\scriptsize\itshape,
        text=orange!80!black,
        fill=white,
        inner sep=2pt
    }
]

% Main process
\node[main] (main) at (0,0) {
    \texttt{main()}\\
    \footnotesize Manage the game loop and scores
};

% Choice generation
\node[process] (userchoice) at (-2.2,2.5) {
    \texttt{get\_user\_choice()}\\
    \footnotesize Get the user's choice
};

\node[process] (computer) at (2.2,2.5) {
    \texttt{get\_computer\_choice()}\\
    \footnotesize Generate a random choice
};

% External input
\node[entity] (user) at (-7.0,2.5) {
    \textbf{User}
};

% Processing
\node[process] (winner) at (-2.2,-2.5) {
    \texttt{determine\_winner()}\\
    \footnotesize Compare the two choices
};

\node[process] (print) at (2.2,-2.5) {
    \texttt{print\_choice()}\\
    \footnotesize Render the selected choice
};

% Output
\node[output] (screen) at (7.0,-2.5) {
    \textbf{Screen}
};

\coordinate (main-in-left)  at ($(main.north west)!0.30!(main.north east)$);
\coordinate (main-in-right) at ($(main.north west)!0.70!(main.north east)$);

% User -> get_user_choice
\draw[flow]
    (user) --
    node[flowlabel, above=16pt] {keyboard input}
    (userchoice);

% get_user_choice -> main
\draw[flow]
    (userchoice.south) -- ++(0,-0.5) -|
    node[flowlabel, near end, left, yshift=4pt] {user\_choice}
    (main-in-left);

% get_computer_choice -> main
\draw[flow]
    (computer.south) -- ++(0,-0.5) -|
    node[flowlabel, near end, right, yshift=4pt] {computer\_choice}
    (main-in-right);

% main -> determine_winner
\draw[flow]
    (main.south) -- ++(0,-0.5) -|
    node[flowlabel, near end, above]
        {user\_choice, computer\_choice}
    (winner.north);

% determine_winner -> main
% Route from the LEFT side of determine_winner back to main
\draw[flow]
    (winner.west) -- ++(-0.7,0) |-
    node[flowlabel, near end, left] {result}
    (main.west);

% main -> print_choice
\draw[flow]
    (main.south) -- ++(0,-0.5) -|
    node[flowlabel, near end, above] {choice}
    (print.north);

% print_choice -> screen
\draw[flow]
    (print) --
    node[flowlabel, above=5pt] {ASCII art}
    (screen);

% Final result
\draw[flow]
    (main.east) -|
    node[flowlabel, near start, above]
        {final wins, losses, draws}
    (screen.north);

\end{tikzpicture}
\end{center}
```

A data flow diagram (DFD) shows how data moves through a system, including
where the data comes from, how it is processed, and where it goes.

------------------------------------------------------------------------

# Program Structure of RPS Game {.shrink}

``` text
main(): manage the main game logic
|
+-- initialize wins, losses, and draws
|
+-- repeated game loop
|   |
|   +-- get_user_choice(choice)
|   +-- get_computer_choice()
|   +-- print_choice()
|   +-- determine_winner(user_choice, computer_choice)
|
+-- print the final results

```

------------------------------------------------------------------------

# Algorithm of RPS Game

### Function Definitions

`get_user_choice()`:

- Ask the user to choose rock, scissors, or paper.
- Encode the choice as an integer: rock = 1, scissors = 2, paper = 3.
- Return the encoded choice.

`print_choice(choice)`:

- If `choice` is 1, print the rock graphic.
- If `choice` is 2, print the scissors graphic.
- Otherwise, print the paper graphic.

`get_computer_choice()`:

- Generate a random integer from 1 to 3: rock = 1, scissors = 2, paper = 3.
- Return the generated choice.

`determine_winner(user_choice, computer_choice)`:

- If the choices are the same, return `0` (draw).
- If the user has a winning combination, return `1` (user wins).
- Otherwise, return `-1` (computer wins).

------------------------------------------------------------------------

# Rock-Paper-Scissors Game: Algorithm

### Main Function

-   Initialize the numbers of wins, losses, and draws to 0.
-   Infinite loop:
    -   Get the user's choice.
    -   Randomly determine the computer's choice.
    -   Display both choices graphically.
    -   Use the winner-determination function to decide the winner.
    -   Update the numbers of wins, losses, and draws.
    -   Ask the user whether to continue.
    -   If the user decides not to continue, terminate the loop.
-   Print the game-ending message, including the final numbers of wins,
    losses, and draws.
-   Execute the main function.

------------------------------------------------------------------------

## Implementation Example

---

# Helper Functions {.shrink}

```python
def get_user_choice():
    print("Rock-Paper-Scissors Game")
    print("1: Rock, 2: Scissors, 3: Paper")
    choice = int(input("Your choice: "))
    return choice

def get_computer_choice():
    # 1: Rock, 2: Scissors, 3: Paper
    return random.randint(1, 3)

def determine_winner(user_choice, computer_choice):
    if user_choice == computer_choice:
        return 0  # draw
    elif ((user_choice == 1 and computer_choice == 2) or
          (user_choice == 2 and computer_choice == 3) or
          (user_choice == 3 and computer_choice == 1)):
        return 1  # user wins
    else:
        return -1  # computer wins
```

---

# `print_choice`

``` python
import random

def print_choice(choice):
    if choice == 1:
        # Print the rock ASCII graphic.

    elif choice == 2:
        # Print the scissors ASCII graphic.

    elif choice == 3:
        # Print the paper ASCII graphic.

```

------------------------------------------------------------------------

# RPS ASCII art {.shrink}

```python
print("   ______        ")
print("--'   ___)       ")
print("     (____)      ")
print("     (____)      ")
print("     (___)       ")
print("--.__(__)        ")

print("   _________     ")
print("--'   ______)__  ")
print("         ______) ")
print("         _______)")
print("         _______)")
print("--.___________)  ")

print("   ______        ")
print("--'   ___)_____  ")
print("         ______) ")
print("       _________)")
print("     (____)      ")
print("--.__(___)       ")
```


------------------------------------------------------------------------

# `main()` {.shrink}

``` python
def main():
    wins, losses, draws = 0, 0, 0

    while True:
        user_choice = get_user_choice()
        computer_choice = get_computer_choice()

        print("\nYour choice:", print_choice(user_choice))
        print("\nComputer's choice:", print_choice(computer_choice))

        result = determine_winner(user_choice, computer_choice)
        if result == 0:
            print("It's a draw!")
            draws += 1
        elif result == 1:
            print("You won!")
            wins += 1
        else:
            print("The computer won!")
            losses += 1

        print(f"Current Wins/Losses/Draws: {wins}/{losses}/{draws}")
        continue_game = input("Continue? (Y/N): ").lower()
        if continue_game != 'y':
            break

    print(f"Game over. Final Wins/Losses/Draws: {wins}/{losses}/{draws}")

if __name__ == "__main__":
    main()
```

------------------------------------------------------------------------

# Note: `if __name__ == "__main__":`

### The `__name__` Variable

- Every Python module has a special variable named `__name__`.
- When a file is **run directly**, Python sets `__name__` to `"__main__"`.
- When a file is **imported**, Python sets `__name__` to the module's name.
- Therefore, the following condition is `True` only when the file is run
  directly:

```python
if __name__ == "__main__":
    main()
```

This allows `main()` to run when the file is executed, but **not when the
file is imported**.

------------------------------------------------------------------------

# `if __name__ == "__main__":` Example

```python
# example.py

def function_a():
    print("Function A")

def function_b():
    print("Function B")

if __name__ == "__main__":
    function_a()
    function_b()
```

------------------------------------------------------------------------

### Running `example.py` Directly

```text
$ python example.py
Function A
Function B
```

`__name__` is `"__main__"`, so the two functions are called.

### Importing `example.py`

```python
import example
example.function_a()
```

```text
Function A
```

Importing the module **does not automatically call the functions**.
They can still be called explicitly through the module.

