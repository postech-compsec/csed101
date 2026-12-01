---
subtitle: "- Lec 23: GUI Programming II"
---

# Interactive GUI Programming

### From static drawings to animated applications

Last lecture, we learned to create Canvas items and change them.

Now we need to make the program respond to **time** and **keyboard input**.

- Keyboard events: react to a key being pressed.
- Timers: update the screen repeatedly with `after()`.
- Animation: change an object's position over time.
- Game logic: track multiple objects, collisions, scores, and states.

---

# Review: Canvas and Canvas Items

```python
canvas = tk.Canvas(root, width=800, height=600, bg="white")
ball_id = canvas.create_oval(60, 50, 100, 90, fill="orange")
canvas.move(ball_id, 50, 0)
canvas.pack()
```

- `canvas` is a `tk.Canvas` widget (a Python object).
- `ball_id` is an **integer ID** identifying one item drawn on that Canvas.
- `canvas.move()` changes that item's graphical position.

---

# Keyboard Events with `bind()`

```python
import tkinter as tk

root = tk.Tk()

def on_key(event):
    print("You pressed:", event.keysym)

root.bind("<KeyPress>", on_key)
root.mainloop()
```

- `bind(event_pattern, handler)` registers a function to handle an event.
- `"<KeyPress>"` matches any key press.
- Tkinter automatically creates an **event object** and passes it to `on_key`.
- The window must have keyboard focus to receive keyboard events.

---

# Keyboard Event Patterns

An **event pattern** specifies which events trigger a handler.

| Event pattern | When the handler is called |
|:--|:--|
| `"<KeyPress>"` | Any key is pressed |
| `"<KeyRelease>"` | Any key is released |
| `"<space>"` | Space bar is pressed |
| `"<Left>"`, `"<Right>"` | Left or right arrow is pressed |
| `"<Return>"` | Enter is pressed |
| `"<Escape>"` | Escape is pressed |
| `"<KeyPress-a>"` | The key produces the keysym `a` |
| `"<Control-a>"` | Ctrl + A is pressed |

- `"<space>"` is shorthand for `"<KeyPress-space>"`.
- Key names are case-sensitive: use `Left`, not `left`.

---

# The Event Object

The event object contains attributes describing what happened.

| Attribute | Description |
|:--|:--|
| `event.keysym` | Symbolic name of the key (e.g., `Left`) |
| `event.char` | Character produced by the key |
| `event.keycode` | Numeric key code (platform-dependent) |
| `event.widget` | Widget that received the event |
| `event.state` | Modifier key and mouse button state |
| `event.type` | Type of event (e.g., key press) |

- Use `event.keysym` to identify keys for game controls.
- Use `event.char` to process typed characters.

---

# Key Names vs. Characters

Typical values when pressing different keys:

| Key pressed | `event.keysym` | `event.char` |
|:--|:--|:--|
| A (without Shift) | `"a"` | `"a"` |
| Shift + A | `"A"` | `"A"` |
| Space | `"space"` | `" "` |
| Left arrow | `"Left"` | `""` |
| Enter | `"Return"` | `"\r"` |
| Escape | `"Escape"` | `"\x1b"` |

- Not every key produces a character.
- `" "` contains one space; `""` is an empty string.
- Some keys produce control characters rather than printable text.

---

# Exploring Event Attributes {.shrink}

```python
import tkinter as tk

root = tk.Tk()

def on_key(event):
    print("keysym:", event.keysym)
    print("char:", repr(event.char))
    print("keycode:", event.keycode)
    print("widget:", event.widget)
    print()

root.bind("<KeyPress>", on_key)
root.mainloop()
```

**Try:** Press A, Shift + A, Space, and the arrow keys.

- `repr()` helps distinguish spaces, empty strings, and control characters.
- Numeric key codes may differ across operating systems.

---

# Responding to a Specific Key

```python
def on_space(event):
    print("Space pressed")

root.bind("<space>", on_space)
```

- The handler runs only when the specified key is pressed.
- Tkinter still passes the event object, even if the handler does not use it.

We can register different handlers for different keys:

```python
root.bind("<Left>", move_left)
root.bind("<Right>", move_right)
```

---

# Handling Multiple Key Events in One Handler

Alternatively, one handler can respond to several keys:

```python
def on_key(event):
    if event.keysym == "Left":
        canvas.move(ball_id, -10, 0)
    elif event.keysym == "Right":
        canvas.move(ball_id, 10, 0)
    elif event.keysym == "Up":
        canvas.move(ball_id, 0, -10)
    elif event.keysym == "Down":
        canvas.move(ball_id, 0, 10)

root.bind("<KeyPress>", on_key)
```

- Use `event.keysym` to decide which action to perform.
- Here, `canvas` and `ball_id` refer to the Canvas and item created earlier.

---

# Optional Event Arguments

Sometimes we want a method to work **both** as a key handler and as a normal method call.

```python
def flash(self, event=None):
    self.canvas.itemconfigure(self.circle, fill="yellow")

root.bind("<space>", app.flash)  # Tkinter supplies event
app.flash()                      # Direct call, no event needed
```

- `event=None` provides a default when no event is passed.
- This is useful when the same action can be triggered by keyboard input or by another method.

---

# Timers and Animation

So far, our GUI responds to user input through event handlers.

But what if we want objects to move automatically, even without user input?

- How can we move an object continuously?
- How can we control its movement speed?
- How can we keep the GUI responsive while it is animating?

To achieve this, we need timers.

---

# Wrong: Using `time.sleep()`

One might think that animation can be achieved by repeatedly moving an object with a short delay.

```python
import time

while True:
    canvas.move(ball_id, 5, 0)
    time.sleep(0.03)
```

- `time.sleep(seconds)` pauses program execution for `seconds` s.
- `time.sleep(0.03)` pauses execution for 30 milliseconds.
- The loop attempts to move the ball by 5 pixels every 30 milliseconds.

**Problem:** The loop prevents Tkinter from processing other events, such as keyboard input and screen updates. As a result, the GUI becomes unresponsive.

---

# Correct: Scheduling Work with `after()`

```python
canvas.after(1000, say_hello)
```

- `after(delay_ms, callback)` schedules a callback after a delay.
- `1000` milliseconds = `1` second.
- `after()` does **not** pause the current function.
- The callback runs when the event loop processes the scheduled event.

```text
mainloop() -> other events -> timer expires -> say_hello()
```

To animate, the callback schedules **its own next call**.

---

# The Animation Pattern

```python
def animate():
    # Update the displayed scene.
    canvas.move(ball_id, 5, 0)

    # Schedule the next frame.
    canvas.after(30, animate)

animate()  # Start the sequence once
```

- One call makes **one update**.
- `after()` requests another update about 30 milliseconds later.
- There is no blocking `while` loop.
- For a stoppable animation, add a **state check** before scheduling again.

---

# Example: A Moving Circle (1/2)

```python
import tkinter as tk

class MovingCircle:
    def __init__(self, root):
        self.canvas = tk.Canvas(root, width=400, height=160)
        self.canvas.pack()
        self.circle = self.canvas.create_oval(
            20, 60, 60, 100, fill="orange")
        self.dx = 4
        self.running = True
        self.animate()
```

- `self.circle` stores the Canvas item's ID.
- `self.dx` is the horizontal movement **per frame**.
- `self.running` records whether the animation is active.

---

# Example: A Moving Circle (2/2)

```python
    def animate(self):
        if not self.running:
            return
        self.canvas.move(self.circle, self.dx, 0)
        x1, y1, x2, y2 = self.canvas.bbox(self.circle)
        if x1 <= 0 or x2 >= 400:
            self.dx = -self.dx  # Reverse direction
        self.canvas.after(30, self.animate)

root = tk.Tk()
app = MovingCircle(root)
root.mainloop()
```

- This continues the class on the previous slide.
- `bbox()` finds the drawn circle's edges.
- Negating `dx` reverses its direction when it reaches a boundary.

---

# Understanding One Animation Frame

For each frame, an animated program generally:

1. Checks whether it should continue.
2. Updates positions or other state.
3. Checks what happened (boundaries, interactions, collisions).
4. Updates any affected text or graphics.
5. Schedules the **next** frame with `after()`.

**Question:** What happens if we forget Step 5? What if we schedule the next frame *twice*?

---

# Time and Speed

Suppose a shape moves `6` pixels every `30` milliseconds.

- Each callback moves the shape by `6` pixels.
- About `1000 / 30 = 33` frames can occur in one second.
- That is approximately `6 × 33 = 198` pixels per second **if** scheduling keeps up.
- Actual timing may vary because `after()` is not an exact real-time clock.

In our exercises, we use **pixels per frame** to keep the movement calculations simple.

---

# Moving in Two Dimensions

```python
canvas.move(item_id, dx, dy)
```

| `(dx, dy)` | Effect |
|:--|:--|
| `(5, 0)` | Right by 5 pixels |
| `(-5, 0)` | Left by 5 pixels |
| `(0, -5)` | Up by 5 pixels |
| `(0, 5)` | Down by 5 pixels |

- A Canvas image normally has a center position `[x, y]`.
- `canvas.coords(image_id)` reads that position.
- Movement is **relative**; repeated calls produce animation.

---

# Simulating Vertical Motion

Recall: **increasing `y` moves downward**.

Imagine a ball thrown upward:

- Give it an initial vertical velocity `vy` that is **negative**.
- Each frame, move the ball by `vy` pixels vertically.
- Increase `vy` by a small positive amount (gravity).

```python
# Conceptual update for one frame
canvas.move(ball_id, 0, vy)
vy += gravity
```

As `vy` changes from negative to positive, the ball rises, slows, and falls.

---

# Vertical Motion: A Trace

Example: initial `vy = -8`, gravity `= 2` per frame.

| Frame | `vy` used to move | Direction |
|--:|--:|:--|
| 1 | -8 | Up |
| 2 | -6 | Up |
| 3 | -4 | Up |
| 4 | -2 | Up |
| 5 | 0 | No vertical movement |
| 6 | 2 | Down |
| 7 | 4 | Down |

- **Practice:** Predict the movement in frames 8 and 9.
- A real animation also needs to stop the object from passing through the ground.

---

# Landing and Repeated Key Presses

A controlled vertical movement needs more than velocity.

- Keep an `is_moving` or `is_airborne` **Boolean**.
- Ignore another start command while the object is already airborne.
- When it reaches the ground, set its position to the **ground level**.
- Reset its velocity and Boolean state so a future key press works.

**Why explicitly place it on the ground?** Frame-by-frame movement may overshoot the exact landing position.

---

# Working with Multiple Moving Objects

One Canvas can contain many separate items.

```python
items = []

for x in (100, 200, 300):
    item_id = canvas.create_rectangle(
        x, 50, x + 20, 80, fill="navy")
    items.append(item_id)

for item_id in items:
    canvas.move(item_id, -4, 0)
```

- A list allows us to update **all** items each frame.
- In an object-oriented program, the list can hold **instances** instead of IDs.
- Do not confuse an instance with the Canvas ID stored inside it.

---

# Removing Off-Screen Items Safely

```python
for item_id in items[:]:
    canvas.move(item_id, -4, 0)
    x1, y1, x2, y2 = canvas.bbox(item_id)
    if x2 < 0:
        canvas.delete(item_id)
        items.remove(item_id)
```

- An item is fully left of the screen when its **right edge** is less than `0`.
- `items[:]` makes a **shallow copy** of the list for iteration.
- Removing from the original list is then safe.
- Deleting a Canvas item does **not** automatically remove its ID or object from a Python list.

---

# Creating Objects as the Animation Runs

A program can add new items after it starts.

```python
import random

next_gap = random.choice([60, 90, 120])
new_id = canvas.create_rectangle(
    420, 40, 445, 65, fill="purple")
items.append(new_id)
```

- `random.choice()` selects one element of a sequence.
- A newly created item should be added to the list of active objects.
- An item can start **outside** the visible Canvas and later move into view.

**Question:** How could we prevent new objects from appearing too close together?

---

# Distance-Based Spacing

There are two different ways to decide **when** to create another moving object.

- **Time-based:** create one every `N` milliseconds.
- **Distance-based:** create one after the previous object has traveled `D` pixels.

For distance-based spacing:

- Remember the previous object's starting position.
- Compare it with that object's current position.
- Spawn another object only after the traveled distance reaches the selected gap.

This remains meaningful even when the movement speed changes.

---

# Counting an Event Only Once

Imagine a moving rectangle crossing a vertical finish line.

- Add one point **after** the rectangle is fully past the line.
- Do not add points again on later frames.

A Boolean flag solves the repeated-count problem:

```python
already_counted = False

# Once the rectangle has passed the line:
if passed_line and not already_counted:
    points += 1
    already_counted = True
```

For multiple objects, each object needs **its own** flag.

---

# Updating Text and Increasing Speed

```python
canvas.itemconfigure(points_id, text=f"Points: {points}")
```

- Update existing Canvas text when its value **changes**.
- Do not create another text item every frame.

For changing difficulty, we can calculate a speed from the score:

```python
speed = min(8, 3 + points // 4)
```

- `//` performs integer division.
- `min()` places a maximum limit on the speed.
- If several objects move together, use the **same current speed** for each.

---

# What Is a Bounding Box?

An **axis-aligned bounding box (AABB)** is the smallest rectangle aligned with the axes that surrounds a Canvas item.

```text
   (left, top) +---------------+
               |     object    |
               |               |
               +---------------+ (right, bottom)
```

```python
left, top, right, bottom = canvas.bbox(item_id)
```

- `bbox()` returns the **outer bounds** of the displayed item.
- It works for images as well as drawn shapes.
- It is simpler than testing the exact visible shape or image pixels.

---

# When Do Two Rectangles Overlap?

Let boxes A and B have coordinates `(left, top, right, bottom)`.

They overlap **only if both conditions hold**:

1. Their horizontal (`x`) ranges overlap.
2. Their vertical (`y`) ranges overlap.

```python
x_overlap = a_left < b_right and b_left < a_right
y_overlap = a_top < b_bottom and b_top < a_bottom

colliding = x_overlap and y_overlap
```

With these strict comparisons, **touching edges alone** do not count as overlap.

---

# Bounding-Box Collision Check

```python
box_a = canvas.bbox(shape_a_id)
box_b = canvas.bbox(shape_b_id)

if box_a is not None and box_b is not None:
    ax1, ay1, ax2, ay2 = box_a
    bx1, by1, bx2, by2 = box_b

    overlap_x = ax1 < bx2 and bx1 < ax2
    overlap_y = ay1 < by2 and by1 < ay2
    print("Collision:", overlap_x and overlap_y)
```

- `bbox()` can return `None` for an invalid or nonexistent item.
- The collision test needs **both** axes, not just horizontal distance.
- A bounding-box collision is an **approximation** for irregular shapes.

---

# Managing Application States

A game may behave differently depending on its current **state**.

| State | Meaning | Possible response to a key |
|:--|:--|:--|
| `idle` | Waiting to start | Start |
| `playing` | Animation in progress | Perform an action |
| `gameover` | Finished | Reset and restart |

```text
         start              collision
  idle ----------> playing ----------> gameover
                       ^                  |
                       +----- restart ----+
```

- Store the current state in one instance variable, such as `self.state`.
- The **same key** can have different meanings in different states.

---

# Responding According to State

```python
def on_key(self, event):
    if self.state == "idle":
        self.begin_session()
    elif self.state == "playing":
        self.perform_action()
    elif self.state == "gameover":
        self.begin_session()
```

This is a **generic state-handling example**, not a game implementation.

- Input handling decides what action is permitted.
- State prevents an action from occurring at the wrong time.
- The actual action methods can be organized elsewhere in the class.

---

# Ending an Animation

```python
def animate(self):
    if self.state != "playing":
        return

    # Perform one frame of updates here.

    if self.state == "playing":
        self.canvas.after(30, self.animate)
```

- When the program leaves `playing`, the next frame is **not scheduled**.
- Avoid creating multiple independent animation chains when restarting.
- If other callbacks are scheduled separately, those callbacks also need appropriate checks or cancellation.

---

# Resetting an Interactive Program

Restarting means returning to a **consistent initial state**.

Think through all the pieces that may have changed:

- Object positions, velocities, and airborne/moving flags.
- Active objects and the Canvas items representing them.
- Score, speed, and next-spawn settings.
- Message text or visibility.
- State and any outstanding scheduled callbacks.

**Important:** Resetting a variable is not enough if its old graphic is still on the screen.

---

# Separating Responsibilities with Classes

Consider an interactive program with several moving objects.

- A **base class** can hold information shared by graphical objects, such as a Canvas reference.
- **Subclasses** can describe their own movement and behavior.
- An **application/controller class** can manage input, active-object lists, score, and state.

```text
       Shared graphical-object class
                  /      \
         Moving shape   Stationary shape

       Application/controller
         creates and manages objects
```

Use `super()` to initialize inherited attributes, and `self` to access each instance's own data.

---

# Practice 1: Keyboard-Controlled Square

Build a Canvas application with a single colored square.

1. Draw a square and save its Canvas item ID.
2. Bind the Left and Right arrow keys.
3. On each key press, move the square by `10` pixels.
4. Prevent the square from moving completely outside the Canvas.

**Think:** Which method tells us the square's current boundaries?

---

# Practice 2: An Animated Obstacle Course

Start with a circle that moves across the screen automatically.

1. Use `after()` to update the circle periodically.
2. Use a list to manage several moving circles.
3. Add another circle when the previous one has traveled far enough.
4. Count each circle once after it crosses a marked line.
5. Stop the animation if a circle overlaps a stationary rectangle.

This exercise combines **timers, coordinates, lists, scoring, and bounding boxes** without building the assignment game.

---

# Assignment 4: Concepts You Need

Before writing your own solution, make sure you understand how to:

- Create and update Canvas lines, text, and PNG images.
- Store Canvas item IDs inside objects and use `coords()`, `bbox()`, `move()`, and `delete()`.
- Bind the Space key, pass callback references, and use `after()` without blocking.
- Animate vertical motion and handle landing without repeated midair actions.
- Update multiple objects, choose random spacing, and remove off-screen items.
- Count each passed object once, vary speed, and detect AABB collisions.
- Separate responsibilities using classes, inheritance, and game states.

---

# Common Bugs to Watch For

- **Window freezes:** a blocking loop or `sleep()` prevents events from running.
- **Animation speeds up unexpectedly:** multiple callbacks are scheduling new frames.
- **Image disappears:** the `PhotoImage` reference was not kept.
- **Object appears at the wrong position:** center coordinates were mistaken for edges.
- **Score increases repeatedly:** there is no per-object counted flag.
- **Objects remain in memory:** Canvas deletion and list removal were not both performed.
- **Restart behaves strangely:** some state or scheduled callbacks were not reset.

---

# Recap: GUI Programming II

- `bind()` handles keyboard input through callbacks with event arguments.
- `after()` schedules one future callback; repeated scheduling makes animation.
- Velocity and frame-by-frame updates control movement.
- Lists and classes manage multiple independent objects.
- `bbox()` supports axis-aligned bounding-box collision detection.
- Boolean flags prevent repeated actions, and state variables control program behavior.
- A reliable restart restores **both Python state and Canvas state**.

**You now have the GUI concepts needed to approach Assignment 4 independently.**
