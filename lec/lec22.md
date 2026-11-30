---
subtitle: "- Lec 22: GUI Programming I"
slide-level: 1
---

# GUI Programming with `tkinter`

### From text-based programs to interactive windows

- Until now, our programs have mostly used `input()` and `print()`.
- A **graphical user interface (GUI)** allows users to interact through windows, buttons, and graphics.
- We will use Python's built-in **`tkinter`** library.
- In this lecture: create a window, handle user actions, and draw and update graphics.

---

# Text-Based vs. Graphical Interfaces

### Text-based program

```python
name = input("Name: ")
print("Hello,", name)
```

- The program asks for input at a particular point in its execution.

### GUI program

- A window remains open and waits for the user's actions.
- The user may click a button, type text, or press a key.
- **Question:** How does the program know *when* to respond?

---

# GUI Programs Are Event-Driven

- An **event** is something that happens: a mouse click, key press, or timer expiration.
- An **event handler** (or *callback*) is a function or method that responds to an event.
- The program does not repeatedly ask, "Did the user press a key?"
- Instead, `tkinter` delivers an event to the appropriate handler.

```text
User action           Event               Handler (example)
Click a button   ->   Button click   ->   update_label()
Press a key      ->   Key press      ->   on_key(event)
Timer expires    ->   Timer event    ->   update_screen()
```

---

# Creating Your First Window

```python
import tkinter as tk

root = tk.Tk()              # Create the main window
root.title("My First GUI")  # Set the window title
root.mainloop()             # Start the event loop
```

- `tk.Tk()` creates the application's main window.
- `title()` changes the text in its title bar.
- `mainloop()` waits for events and keeps the GUI responsive.
- Code after `mainloop()` runs only after the event loop ends.

---

# Widgets: The Building Blocks of a GUI

A **widget** is a graphical element created inside a window or another widget.

| Widget | Purpose |
|:--|:--|
| `Label` | Display text or an image |
| `Button` | Trigger an action when clicked |
| `Entry` | Receive one line of text |
| `Frame` | Group other widgets |
| `Canvas` | Draw and manipulate 2D graphics |

- A GUI is built by creating widget objects and arranging them.
- We will focus on `Canvas` because interactive games need a drawing area.

---

# Creating and Displaying Widgets

```python
import tkinter as tk

root = tk.Tk()

message = tk.Label(root, text="Hello, GUI!")
message.pack()

button = tk.Button(root, text="Close", command=root.destroy)
button.pack()

root.mainloop()
```

- The first argument (`root`) is the **parent** widget.
- `pack()` places the widget in the window.
- `command=root.destroy` runs `destroy()` when the button is clicked.

---

# Widget Layout with `pack()`

```python
# import ... (omitted)
left = tk.Label(root, text="Left", relief="solid")
left.pack(side="left", padx=(20, 20), pady=(10, 40))

right = tk.Label(root, text="Right", relief="solid")
right.pack(side="left", ipadx=20, ipady=20)
```

- `side` specifies which side of the available space the widget is placed against (`"top"`, `"bottom"`, `"left"`, or `"right"`).
- `padx` and `pady` add horizontal and vertical space **outside** the widget.
- `ipadx` and `ipady` add horizontal and vertical space **inside** the widget.
- The order of `pack()` calls affects the layout.

**Note:** `relief="solid"` draws a solid border around the widget, making the padding easier to see.

---

# Button Clicks and Callbacks

```python
# import ... (omitted)

def say_hello():
    print("Hello!")

button = tk.Button(root, text="Say Hello", command=say_hello)
button.pack()
```

**Note:** Use `command=say_hello`, not `command=say_hello()`

- `say_hello` refers to the function: `tkinter` calls it **later**.
- `say_hello()` calls the function **immediately** while creating the button.

---

# Updating a Label After an Event

```python
import tkinter as tk

root = tk.Tk()
label = tk.Label(root, text="Not clicked yet")
label.pack()

def on_click():
    label.config(text="Button clicked!")

tk.Button(root, text="Click", command=on_click).pack()
root.mainloop()
```

- `config()` (also called `configure()`) changes widget properties.
- We create the label once, then change its existing text.

---

# Using Classes in GUI Programming

- GUI programs may need to maintain data across multiple user interactions.
- Without classes, sharing data among callbacks often leads to global variables:

```python
count = 0

def click():
    global count
    count += 1
    label.config(text=f"Clicks: {count}")
```

- With classes, widgets and application data can be stored as instance variables and accessed by callback methods.

---

# Putting GUI Code in a Class {.shrink}

```python
import tkinter as tk

class ClickCounter:
    def __init__(self, root):
        self.count = 0
        self.label = tk.Label(root, text="Clicks: 0")
        self.label.pack()
        tk.Button(root, text="Click", command=self.click).pack()

    def click(self):
        self.count += 1
        self.label.config(text=f"Clicks: {self.count}")

root = tk.Tk()
app = ClickCounter(root)
root.mainloop()
```

- `self.count` stores the application's state; `self.label` stores its widget.
- The callback changes both the state and what the user sees.

---

# Reading Text with an `Entry` Widget

```python
entry = tk.Entry(root)
entry.pack()
label = tk.Label(root)
label.pack()

def show_input():
    text = entry.get()           # Always returns a string
    label.config(text=text)
    entry.delete(0, tk.END)      # Clear the input field

butto = tk.Button(root, text="Show", command=show_input)
button.pack()
```

- `get()` reads the current text.
- `delete(0, tk.END)` clears the text from beginning to end.
- If a number is needed, convert the string (for example, with `int()`).

---

# Example: A Stack GUI

Implement a GUI for a stack that supports **push** and **pop**.

```text
Input: [  Apple  ]   # (widget: Entry)

       [ Push ]      # (widget: Button)
       [ Pop  ]      # (widget: Button)

Stack: Apple, Banana # (widget: Label)
```

- The data is stored in an ordinary Python list.
- The **buttons** change the list.
- A **label** displays the current list contents.
- The GUI is just another way to interact with a data structure.
- Tip: Implement the functionality first, then introduce the GUI.

---

# Stack GUI: Connecting Data and Widgets {.shrink}

```python
class StackGUI:
    def __init__(self, root):
        self.stack = []
        self.entry = tk.Entry(root)
        self.entry.pack()
        tk.Button(root, text="Push", command=self.push).pack()
        tk.Button(root, text="Pop", command=self.pop).pack()
        self.label = tk.Label(root, text="Stack:")
        self.label.pack()

    def update(self):
        self.label.config(text="Stack: " + ", ".join(self.stack))
```

- `self.stack` is program data, not a widget.
- `self.label` is a widget, not the data itself.
- `update()` method keeps the display consistent with the data.

---

# Stack GUI: Responding to Buttons {.shrink}

```python
    def push(self):
        value = self.entry.get()
        if value:
            self.stack.append(value)
            self.entry.delete(0, tk.END)
            self.update()

    def pop(self):
        if self.stack:
            self.stack.pop()
            self.update()
```

- Notice that both callbacks (`push` and `pop`) reuse `update()`.
- Run the example with `root = tk.Tk()`, `app = StackGUI(root)`, and `root.mainloop()`.
- **Practice:** What would happen if `pop()` did not check `if self.stack`?

---

# `Canvas`

`Label`, `Button`, and `Entry` are useful for forms. What about games?

- A game needs objects at **specific pixel positions**.
- Objects may need to **move** from frame to frame.
- We may need to check whether two objects **overlap**.

`tk.Canvas` provides a drawing area and methods to create, update, move, and delete graphical **items**.

---

# Canvas Coordinates

```text
(0, 0) ----------------------------------> +x
  |
  |
  |       (100, 80)
  |           *
  |
  v
 +y
```

- The origin `(0, 0)` is at the **top-left**.
- Increasing `x` moves **right**.
- Increasing `y` moves **down**.
- For example, moving upward requires a **negative** change in `y`.

---

# Creating a Canvas

```python
import tkinter as tk

root = tk.Tk()
canvas = tk.Canvas(root, width=400, height=250,
                   bg="white")
canvas.pack()
# root.update_idletasks() # if the canvas doesn't appear immediately
root.mainloop()
```

- `width` and `height` specify the drawing area's dimensions in pixels.
- `pack()` places the Canvas **widget** inside the window.
- Items drawn *on* the Canvas use `(x, y)` coordinates.
- The Canvas and its graphical items are different objects.

---

# Drawing Lines and Shapes

```python
canvas.create_line(20, 200, 380, 200,
                   fill="gray", width=2)

canvas.create_rectangle(40, 80, 120, 160,
                        outline="blue", width=3)

canvas.create_oval(200, 80, 280, 160,
                   fill="yellow", outline="orange")
```

- The line uses **start** and **end** points.
- A rectangle and an oval use **top-left** and **bottom-right** bounds.
- Common options include `fill`, `outline`, and `width`.

---

# Displaying Text on the Canvas

```python
score_id = canvas.create_text(
    380, 20, text="Points: 0",
    anchor="ne", fill="black",
    font=("Arial", 16, "bold"))

message_id = canvas.create_text(
    200, 125, text="Ready?",
    fill="gray", font=("Arial", 24, "bold"))
```

- `create_text()` draws **Canvas text**, not a `Label` widget.
- Without an `anchor`, `(x, y)` is the text's **center**.
- `anchor="ne"` places the **top-right** of the text at `(x, y)`.
- Possible anchor values: nw, n, ne, e, se, s, sw, w, and center.
- Both calls return an **item ID** for later updates.

---

# Canvas Item IDs

```python
square_id = canvas.create_rectangle(
    50, 50, 90, 90, fill="skyblue")

canvas.move(square_id, 30, 0)
canvas.itemconfigure(square_id, fill="tomato")
# canvas.delete(square_id) # uncomment to delete the square
```

- Each `create_...()` method returns an ID identifying one Canvas item.
- `move(item, dx, dy)` changes its position **relative** to the current position.
- `itemconfigure(item, ...)` changes the item's appearance.
- `delete(item)` removes the item from the Canvas.

---

# Getting Coordinates and Bounding Boxes

```python
box_id = canvas.create_rectangle(40, 60, 100, 120)

print(canvas.coords(box_id))  # [40.0, 60.0, 100.0, 120.0]
print(canvas.bbox(box_id))    # Bounding rectangle (may include outline)

canvas.move(box_id, 10, -20)
```

- `coords(item)` **reads** the coordinates that define the item.
- For a **rectangle**, it returns four coordinates.
- For a **Canvas image**, it normally returns its center `[x, y]`.
- `bbox(item)` returns `(left, top, right, bottom)` around the item.
- `coords(item, ...)` can also **set** new coordinates (useful when resetting).

---

# Displaying PNG Images

```python
image = tk.PhotoImage(file="icon.png")
image_id = canvas.create_image(100, 120, image=image)
```

- `PhotoImage` loads a supported image file, including PNG.
- `create_image()` places it at a Canvas coordinate.
- The coordinate refers to the image's **center** by default.
- **Keep a Python reference** to the image (such as `self.image`), or it may disappear.
- Load a reusable image **once** and display it through multiple Canvas items.

---

# Image Positions and Sizes

Suppose a PNG image is `40` pixels wide and `30` pixels high.

```text
               center (100, 80)
                      *
           +-------------------+
           |                   |
           +-------------------+
      left = 80             right = 120
      top  = 65             bottom = 95
```

- The default `create_image(100, 80, ...)` places its center at `(100, 80)`.
- Its approximate rectangle is `(80, 65, 120, 95)`.
- The **center**, the **edges**, and the **Canvas item ID** are different pieces of information.

---

# Showing and Hiding Canvas Items

```python
banner_id = canvas.create_text(200, 100, text="Ready")

canvas.itemconfigure(banner_id, state="hidden")
canvas.itemconfigure(banner_id, state="normal")
canvas.itemconfigure(banner_id, text="Finished!")
```

- `state="hidden"` temporarily hides an item without deleting it.
- `state="normal"` makes the item visible again.
- An existing item can be reused for multiple status messages.
- `canvas.itemconfigure(...)` changes an **item**, while `widget.config(...)` changes a **widget**.

---

# Absolute Position vs. Relative Movement

```python
image_id = canvas.create_image(80, 90, image=image)

canvas.move(image_id, 10, -5)  # Move relative to current position
canvas.coords(image_id, 80, 90)  # Put image center back at (80, 90)
```

- `move(item, dx, dy)` adds **offsets** to the current coordinates.
- `coords(item, x, y)` gives a Canvas **image** a new absolute center position.
- For a rectangle, setting coordinates needs **four** values instead.
- An animated program often uses `move()` during motion and `coords()` when resetting an object.

---

# Classes for Graphical Objects {.shrink}

From our OOP lectures: inheritance lets related objects share data and behavior.

```python
class Shape:
    def __init__(self, canvas):
        self.canvas = canvas

class Circle(Shape):
    def __init__(self, canvas):
        super().__init__(canvas)

    def draw(self):
        self.item = self.canvas.create_oval(
            30, 30, 130, 130, outline="red", width=2)
```

- `super().__init__(canvas)` initializes the inherited `canvas` attribute.
- `Circle.draw()` draws one shape and stores the resulting **item ID**.
- A class instance and the Canvas item it creates are **not the same thing**.

---

# Object State vs. Canvas State

Consider a moving square displayed on a Canvas.

- **Python object state:** its direction, speed, and whether it is active.
- **Canvas state:** its current screen position and appearance.
- An event handler modifies Python state and/or calls Canvas methods.
- Keep related data in **instance variables** rather than unrelated globals.

**Question:** If `self.speed` changes but we never move the Canvas item, what changes on screen?

---

# Practice: A Simple Drawing App

Create a GUI with one Canvas and two buttons.

1. The first button draws a colored circle at `(100, 100)`.
2. The second button moves that circle `20` pixels to the right.
3. Add a Canvas text item showing how many times it moved.

Think about:

- Which variables need to survive between button clicks?
- Why should you store the Canvas item's ID?
- Would you create new text each time, or update the existing text?

---

# Recap: GUI Programming I

- `Tk()` creates a window; `mainloop()` processes events.
- Widgets include `Label`, `Button`, `Entry`, and `Canvas`.
- Callbacks respond to user actions and update program state.
- Canvas graphics have coordinates, item IDs, and bounding boxes.
- Use `create_line()`, `create_text()`, `create_image()`, `move()`, `coords()`, `bbox()`, `itemconfigure()`, and `delete()`.
- Classes help organize graphical objects and their state.

**Next lecture:** keyboard controls, animation, collisions, and interactive programs.
