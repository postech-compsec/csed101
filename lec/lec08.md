---
subtitle: "- Lec 09: Repetition Structures (1)"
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

for i in range(1, 101):
    sum_ += i

    if sum_ >= 1000:
        break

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

for i in range(1, 101):
    if i % 3 == 0:
        continue

    sum_ += i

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

# Structure Chart: Rock-Paper-Scissors Game

```{=latex}
\begin{center}
\begin{tikzpicture}[
  node distance=0.7cm and 0.35cm,
  every node/.style={font=\scriptsize, align=center},
  box/.style={draw, rounded corners, inner sep=4pt, minimum height=0.7cm},
  main/.style={box, minimum width=3.8cm},
  func/.style={box, text width=2.35cm},
  line/.style={draw, -latex}
]
\node[main] (main) {\texttt{main()}\\Manage game loop and scores};

\node[func, below left=of main, xshift=-2.7cm] (user)
  {\texttt{get\_user\_choice()}\\Get user input};
\node[func, below left=of main, xshift=0.0cm] (computer)
  {\texttt{get\_computer\_choice()}\\Generate random choice};
\node[func, below right=of main, xshift=0.0cm] (print)
  {\texttt{print\_choice()}\\Print ASCII art};
\node[func, below right=of main, xshift=2.7cm] (winner)
  {\texttt{determine\_winner()}\\Determine winner};

\draw[line] (main) -- (user);
\draw[line] (main) -- (computer);
\draw[line] (main) -- (print);
\draw[line] (main) -- (winner);
\end{tikzpicture}
\end{center}
```

-   `main()` manages the game loop and the win/loss/draw counts.
-   `get_user_choice()` gets user input.
-   `get_computer_choice()` generates a random choice from 1 to 3.
-   `print_choice(choice)` prints ASCII graphics for the selected
    choice.
-   `determine_winner()` decides and returns the winner.

------------------------------------------------------------------------

# Data Flow Diagram: Rock-Paper-Scissors Game

```{=latex}
\begin{center}
\begin{tikzpicture}[
  node distance=0.55cm and 0.9cm,
  every node/.style={font=\scriptsize, align=center},
  box/.style={draw, rounded corners, inner sep=4pt, minimum height=0.65cm},
  line/.style={draw, -latex}
]
\node[box] (user) {User};
\node[box, right=of user] (getuser) {\texttt{get\_user\_choice()}};
\node[box, below=of getuser] (main) {\texttt{main()}\\Game loop};
\node[box, left=of main] (random) {Random\\system};
\node[box, right=of main] (getcomputer) {\texttt{get\_computer\_choice()}};
\node[box, below=of main] (winner) {\texttt{determine\_winner()}};
\node[box, below=of winner] (result) {Win / loss / draw\\counts};
\node[box, right=of winner, xshift=1.0cm] (print) {\texttt{print\_choice()}};
\node[box, right=of print] (screen) {Screen};

\draw[line] (user) -- node[above, font=\tiny] {keyboard input} (getuser);
\draw[line] (getuser) -- (main);
\draw[line] (random) -- (getcomputer);
\draw[line] (getcomputer) -- (main);
\draw[line] (main) -- (winner);
\draw[line] (winner) -- (result);
\draw[line] (main.east) -| (print.north);
\draw[line] (print) -- (screen);
\end{tikzpicture}
\end{center}
```

The game loop obtains the user's choice and the computer's random
choice, determines the winner, updates the win/loss/draw counts, and
uses `print_choice()` to display each choice.

------------------------------------------------------------------------

# Rock-Paper-Scissors Game Structure

``` text
main(): manage the main game logic
|
+-- initialize wins, losses, and draws
|
+-- repeated game loop
|   |
|   +-- get_user_choice(): get the user's choice
|   +-- get_computer_choice(): get the computer's choice
|   +-- print_choice(): graphically print the selected option
|   +-- determine_winner(): determine the winner
|
+-- print the final results

print_choice(choice): graphically print the selected option
get_user_choice(): receive and return the user's choice
get_computer_choice(): return a random number from 1 to 3 as the computer's choice
determine_winner(user_choice, computer_choice): compare the choices and determine the winner
```

------------------------------------------------------------------------

# Rock-Paper-Scissors Game: Algorithm

### Function Definitions

`print_choice(choice)`:

-   If `choice` is 1, print the scissors graphic.
-   If `choice` is 2, print the rock graphic.
-   Otherwise, print the paper graphic.

`get_user_choice()`:

-   Ask the user to choose scissors, rock, or paper.
-   Return the user's choice.

`get_computer_choice()`:

-   Select a random number from 1 to 3, representing scissors, rock, or
    paper.
-   Return the selected number.

`determine_winner(user_choice, computer_choice)`:

-   If the choices are the same, return `0` (draw).
-   If the user has a winning combination, return `1` (user wins).
-   Otherwise, return `-1` (computer wins).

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

# Rock-Paper-Scissors Game: `print_choice()`

``` python
import random

def print_choice(choice):
    if choice == 1:  # scissors
        # Print the scissors ASCII graphic.
        ...
    elif choice == 2:  # rock
        # Print the rock ASCII graphic.
        ...
```

The function prints an ASCII-art representation of the selected choice.

------------------------------------------------------------------------

# Rock-Paper-Scissors Game: Helper Functions

``` python
    else:  # paper
        # Print the paper ASCII graphic.
        ...

def get_user_choice():
    print("Rock-Paper-Scissors Game")
    print("1: Scissors, 2: Rock, 3: Paper")
    choice = int(input("Your choice: "))
    return choice

def get_computer_choice():
    return random.randint(1, 3)

def determine_winner(user_choice, computer_choice):
    if user_choice == computer_choice:
        return 0  # draw
    elif ((user_choice == 1 and computer_choice == 3) or
          (user_choice == 2 and computer_choice == 1) or
          (user_choice == 3 and computer_choice == 2)):
        return 1  # user wins
    else:
        return -1  # computer wins
```

------------------------------------------------------------------------

# Rock-Paper-Scissors Game: `main()`

``` python
def main():
    wins, losses, draws = 0, 0, 0

    while True:
        user_choice = get_user_choice()
        computer_choice = get_computer_choice()

        print("\nYour choice:")
        print_choice(user_choice)
        print("\nComputer's choice:")
        print_choice(computer_choice)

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

        print(f"Current score - Wins: {wins}, Losses: {losses}, Draws: {draws}")
        continue_game = input("Continue? (Y/N): ").lower()
        if continue_game != 'y':
            break

    print(f"Game over. Final score - Wins: {wins}, Losses: {losses}, Draws: {draws}")

if __name__ == "__main__":
    main()
```

------------------------------------------------------------------------

# Rock-Paper-Scissors Game: Execution Example

The original slide shows three stages of an execution:

1.  The user selects **scissors** and the computer also selects
    **scissors** -\> draw.
2.  The user selects **rock** and the computer selects **scissors** -\>
    user wins.
3.  The user selects **paper** and the computer selects **rock** -\>
    user wins.

The final score shown is:

``` text
Wins: 2, Losses: 0, Draws: 1
```

------------------------------------------------------------------------

# `if __name__ == "__main__":`

### The `__name__` Variable

-   In Python, every module internally has a built-in variable named
    `__name__`.
-   When a Python file (module) is executed directly, `__name__` is set
    to `"__main__"`.
-   When a Python file is imported by another file, `__name__` is set to
    the module's name.
-   `if __name__ == "__main__":` is a conditional statement that
    executes particular code only when the file is run directly.

------------------------------------------------------------------------

# `if __name__ == "__main__":`

### 1. Use as Both a Script and a Module

-   A Python file can be executed directly as a script or imported into
    another script as a module.
-   With `if __name__ == "__main__":`, particular code executes only
    when the file is run directly. That code does not execute when the
    file is imported by another script.

### 2. Code Organization and Readability

This pattern makes the starting point of a script clear and improves
code organization and readability.

------------------------------------------------------------------------

# `if __name__ == "__main__":` Example

``` python
# example.py

def function_a():
    print("Function A")

def function_b():
    print("Function B")

if __name__ == "__main__":
    function_a()
    function_b()
```

1.  If `example.py` is executed directly, `__name__` becomes
    `"__main__"`, so both `function_a()` and `function_b()` are
    executed.
2.  If another script imports it with `import example`, the two
    functions are not automatically executed. They can instead be called
    explicitly, for example with `example.function_a()`.

