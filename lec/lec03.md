---
subtitle: "- Lec 03: Variables, Types, and Copying"
---

# Contents

- Variable and Assignment
- Data Types
- Dynamic Typing
- Object Identity: `id()` and `is`
- Mutable & Immutable
- Shallow copy & Deep copy

---

# What is a Variable? {.shrink}

A **variable is a name bound to an object**.

- The **name** lives in a namespace
- The **object** lives in memory and holds the value
- Assignment (`=`) creates or **rebinds** the name

``` python
x = 10
name = "Alice"
pi = 3.14159
print(x, name, pi) # 10 Alice 3.14159
```

**Binding:** name $\rightarrow$ object

```{=latex}
\begin{center}
\begin{tikzpicture}[
  >=Latex,
  var/.style={draw, rounded corners, fill=blue!32, minimum width=1.4cm, minimum height=.65cm, font=\ttfamily},
  obj/.style={draw, rounded corners, fill=black!6, minimum width=2.0cm, minimum height=.85cm},
  every node/.style={font=\small}
]
\node[var] (x) {x};
\node[obj, right=2.2cm of x] (ten) {10};
\draw[->, thick] (x) -- (ten);

\node[var, below=.3cm of x] (name) {name};
\node[obj, right=2.2cm of name] (alice) {"Alice"};
\draw[->, thick] (name) -- (alice);

\node[above=.3cm of x, font=\scriptsize] {name};
\node[above=.3cm of ten, font=\scriptsize] {object in memory};
\node[below=.1cm of alice, align=center, font=\scriptsize] {(the name stores a reference to the object)};

\node[var, minimum width=.8cm, minimum height=.4cm] at (5.8,.25) {\scriptsize name};
\node[obj, minimum width=1.0cm, minimum height=.4cm] at (7.3,.25) {\scriptsize object};
\end{tikzpicture}
\end{center}
```

---

# Variable Naming Rules {.shrink}

**Rules**

- Start with a letter or underscore (`_`)
- Letters, digits, and `_` only
- Case-sensitive: `Score` $\ne$ `score`
- Cannot use reserved keywords

``` python
>>> import keyword
>>> keyword.kwlist
['False', 'None', 'True', 'and', 'as', ...]
```

**Valid names**

``` python
age = 20
_student = "Ponix"
totalScore = 95
score_2026 = 88
MAX_SIZE = 100
```

---

# Variable Naming Examples

Q) Valid or invalid:
``` text
123ponix = 123
s_t_u_d_ent = "Bill Evans"
and = 10.2
diGITs = "0123456789"
__pi__ = 3.141592
```

---

# Variable Naming Examples (cont'd)

A) Valid or invalid:
``` python
123ponix = 123 # invalid; variable name can't start with a digit
s_t_u_d_ent = "Bill Evans" # valid
and = 10.2 # invalid; `and` is a reserved keyword in Python
diGITs = "0123456789" # valid
__pi__ = 3.141592 # valid
```

---

# Assignment Step by Step {.shrink}

Assignment **rebinds the name** --- it does not change the object.

``` python
a = 10   # (1) Assignment
b = a    # (2) Binds 'b' to the same object that 'a' refers to
a = 20   # (3) Rebinds the name `a` to a different object (20)

print(a, b)   # 20 10
```

```{=latex}
\begin{center}
\begin{tikzpicture}[
  >=Latex,
  var/.style={draw, rounded corners, fill=blue!32, minimum width=1.0cm, minimum height=.55cm, font=\ttfamily},
  obj/.style={draw, rounded corners, fill=black!6, minimum width=1.25cm, minimum height=.65cm},
  diagstep/.style={font=\scriptsize\bfseries},
  every node/.style={font=\small}
]
% step 1
\node[diagstep] at (0,1.0) {(1) \texttt{a = 10}};
\node[var] (a1) at (-.7,0) {a};
\node[obj] (o10a) at (.9,0) {10};
\draw[->,thick] (a1)--(o10a);

% step 2
\node[diagstep] at (4.0,1.0) {(2) \texttt{b = a}};
\node[var] (a2) at (3.0,.25) {a};
\node[var] (b2) at (3.0,-.55) {b};
\node[obj] (o10b) at (4.8,-.15) {10};
\draw[->,thick] (a2)--(o10b);
\draw[->,thick] (b2)--(o10b);

% step 3
\node[diagstep] at (8.0,1.0) {(3) \texttt{a = 20}};
\node[var] (a3) at (7.0,.25) {a};
\node[var] (b3) at (7.0,-.55) {b};
\node[obj] (o20) at (8.8,.25) {20};
\node[obj] (o10c) at (8.8,-.65) {10};
\draw[->,thick] (a3)--(o20);
\draw[->,thick] (b3)--(o10c);
\end{tikzpicture}
\end{center}
```

`b` keeps its own binding to the old object. Rebinding `a` never touches `b`.

---

# Dynamic Typing

Types are determined **at runtime**, from the value assigned.

**The name has no type; the object does.**

``` python
>>> a = 10
>>> type(a)
<class 'int'>

>>> a = 10.5
>>> type(a)
<class 'float'>

>>> a = "hello"
>>> type(a)
<class 'str'>
```

```{=latex}
\begin{center}
\begin{tikzpicture}[
 >=Latex,
 var/.style={draw,rounded corners, fill=blue!32,minimum width=1cm,minimum height=.55cm,font=\ttfamily},
 obj/.style={draw,rounded corners,fill=black!6,minimum width=1.7cm,minimum height=.7cm},
 typ/.style={font=\scriptsize\ttfamily}, every node/.style={font=\small}
]
\node[var] (a1) at (0,0) {a}; \node[obj] (v1) at (1.9,0) {10};
\draw[->,thick] (a1)--(v1); \node[typ,below=.15cm of v1] {int};
\node at (3.2,0) {$\Rightarrow$};
\node[var] (a2) at (4.2,0) {a}; \node[obj] (v2) at (6.1,0) {10.5};
\draw[->,thick] (a2)--(v2); \node[typ,below=.15cm of v2] {float};
\node at (7.4,0) {$\Rightarrow$};
\node[var] (a3) at (8.4,0) {a}; \node[obj] (v3) at (10.3,0) {"hello"};
\draw[->,thick] (a3)--(v3); \node[typ,below=.15cm of v3] {str};
\end{tikzpicture}
\end{center}
```

---

# Basic Data Types {.shrink}

| Type | Meaning | Examples |
|---|---|---|
| `int` | Integer | `42`, `10 ** 20` |
| `float` | Floating point | `3.141592`, `2.5e3` |
| `str` | String (text) | `"Python"`, `"hello"` |
| `bool` | True / False | `True`, `False` |

``` python
>>> type(42), type(3.14)
(<class 'int'>, <class 'float'>)
>>> type("Python"), type(True)
(<class 'str'>, <class 'bool'>)
```

- `int` has unlimited precision
- `float` follows IEEE-754 and may have rounding error

``` python
>>> 0.1 + 0.2
0.30000000000000004
```

---

# Type Conversion (Casting) {.shrink}

Convert explicitly with `int()`, `float()`, `str()`, and `bool()`.

``` python
>>> int("100") + 1
101
>>> float("3.5")
3.5
>>> str(2026) + "s"
'2026s'
>>> int(3.9)
3
```

Invalid conversions raise errors.

``` python
>>> "100" + 1
TypeError: ...
>>> int("3.5")
ValueError: ...
```

`input()` always returns a `str`:

``` python
age = int(input("age? "))
print(age + 1)
```

---

# Data Types (Data Structures)

Container types store several objects in one object.

| Type | Literal example | Ordered | Mutable |
|---|---|---:|---:|
| `list` | `[1, 2, 3]` | yes | yes |
| `tuple` | `(1, 2, 3)` | yes | no |
| `dict` | `{"name": "John", "age": 25}` | yes (insertion order) | yes |
| `set` | `{1, 2, 3}` | no | yes |
| `str` | `"apple"` | yes | no |

**Immutable containers:** `tuple`, `str`, `frozenset`  
**Mutable containers:** `list`, `dict`, `set`

---

# Object Identity: `id()`

`id(obj)` returns the **identity** of the object.

Two names may refer to one and the same object.

``` python
>>> a = 1
>>> b = 1
>>> c = 2
>>> id(a), id(b)
(1856682448, 1856682448)
>>> id(c)
1856682480
>>> a is b, a is c
(True, False)
```

```{=latex}
\begin{center}
\begin{tikzpicture}[
 >=Latex,
 var/.style={draw,rounded corners, fill=blue!32,minimum width=1cm,minimum height=.55cm,font=\ttfamily},
 obj/.style={draw,rounded corners,fill=black!6,minimum width=1.4cm,minimum height=.7cm},
 every node/.style={font=\small}
]
\node[var] (a) at (0,.55) {a};
\node[var] (b) at (0,-.55) {b};
\node[obj] (one) at (2.5,0) {1};
\draw[->,thick] (a)--(one); \draw[->,thick] (b)--(one);
\node[above=.12cm of one,font=\scriptsize\ttfamily] {id = 1856682448};

\node[var] (c) at (5.3,0) {c};
\node[obj] (two) at (7.8,0) {2};
\draw[->,thick] (c)--(two);
\node[above=.12cm of two,font=\scriptsize\ttfamily] {id = 1856682480};
\end{tikzpicture}
\end{center}
```

Small integers and some strings may be cached, so equal literals can share one object.

---

# `is` vs. `==`

`==` compares **values**, `is` compares **identity**.

``` python
>>> a = [1, 2, 3]
>>> b = [1, 2, 3]     # new object
>>> c = a             # alias

>>> a == b, a is b
(True, False)
>>> a == c, a is c
(True, True)
```

Two different objects can hold equal values.

**Use `is` for identity checks such as:**

``` python
if x is None:
    ...
```

---

# Mutable & Immutable

Every object is either **immutable** or **mutable**.

```{=latex}
\begin{center}
\begin{tikzpicture}[
 box/.style={draw,rounded corners,minimum width=4.0cm,minimum height=2.1cm,align=center},
 every node/.style={font=\small}
]
\node[font=\bfseries] at (0,1.7) {Objects};
\node[box] (imm) at (-2.6,0) {\textbf{Immutable}\\[.3em]
  \texttt{int, float, bool}\\\texttt{str, tuple, frozenset}\\[.4em]
  \scriptsize value cannot change after creation};
\node[box] (mut) at (2.6,0) {\textbf{Mutable}\\[.3em]
  \texttt{list, dict, set}\\[.9em]
  \scriptsize content can be changed in place};
\draw[-{Latex},thick] (-.3,1.35)--(-2.1,1.05);
\draw[-{Latex},thick] (.3,1.35)--(2.1,1.05);
\end{tikzpicture}
\end{center}
```

- **Immutable:** value cannot change after creation
- **Mutable:** content can be changed in place

---

# Immutable --- `int`

An immutable object **cannot be changed after it is created**.

``` python
>>> x = 5
>>> id(x)
1856682576
>>> x = 10
>>> id(x)
1856682736
```

`x = 10` does not change the object `5`.
It rebinds the name `x` to a different object, `10`.

---

# Immutable --- `str`

An immutable object **cannot be changed after it is created**.

``` python
>>> s = "abc"
>>> s[0] = "A"
TypeError: 'str' object does not support item assignment
```

Operation on an immutable object may create a new object:

``` python
s = "abc"
t = s
s = s + "d"

print(s)       # abcd
print(t)       # abc
print(s is t)  # False
```

---

# Immutable --- `tuple` {.shrink}

A tuple's **elements cannot be replaced, added, or removed** after creation.

``` python
>>> t = (1, 2, 3)
>>> t[0] = 10
TypeError: ...

>>> t = t + (4,)       # creates a new tuple and rebinds `t`
>>> t
(1, 2, 3, 4)
```

However, a tuple can refer to `mutable objects`:

``` python
>>> t = (1, [2, 3])
>>> t[1].append(4)
>>> t
(1, [2, 3, 4])
```

The tuple's element itself did not change; `t[1]` still refers to the same list object.
The list object has changed.

---

# Mutable --- `list`

In-place change: the object changes, while its `id` stays the same.

``` python
>>> my_list = [1, 2, 3]
>>> before = id(my_list)
>>> my_list.append(4)
>>> my_list[0] = 0
>>> my_list
[0, 2, 3, 4]
>>> id(my_list) == before
True
```

Methods such as `append()`, `sort()`, and item assignment mutate the object itself.

---

# Mutable --- `dict`, `set` {.shrink}

``` python
>>> d = {"name": "John", "age": 25}
>>> d["age"] = 26
>>> d["major"] = "CSE"
>>> del d["name"]
>>> d
{'age': 26, 'major': 'CSE'}
```

``` python
>>> s = {1, 2, 3}
>>> s.add(4)
>>> s.remove(1)
>>> s
{2, 3, 4}
```

Both `dict` and `set` are mutable. Their contents can change
without creating a new container object.

---

# Aliasing --- Multiple Names, One Object

Assignment does **not copy the object**; it can bind another name to the same object.

``` python
>>> list1 = [1, 2, 3]
>>> list2 = list1        # alias
>>> list2.append(4)
>>> list1
[1, 2, 3, 4]
>>> list1 is list2
True
```

```{=latex}
\begin{center}
\begin{tikzpicture}[
 >=Latex,
 var/.style={draw,rounded corners, fill=blue!32,minimum width=1.6cm,minimum height=.55cm,font=\ttfamily},
 obj/.style={draw,rounded corners, fill=black!6,minimum width=3.1cm,minimum height=.8cm,font=\ttfamily},
 every node/.style={font=\small}
]
\node[var] (l1) at (0,.55) {list1};
\node[var] (l2) at (0,-.55) {list2};
\node[obj] (list) at (3.2,0) {[1, 2, 3, 4]};
\draw[->,thick] (l1)--(list); \draw[->,thick] (l2)--(list);
\node[below=.18cm of list,font=\scriptsize] {one object, two names};
\end{tikzpicture}
\end{center}
```

Aliasing is especially important for mutable objects,
because mutation through one name is visible through the others.


---

# [IMPORTANT] Mutability of Function Arguments {.shrink}

Function parameters are **local names bound to the same objects** as the arguments.

**Immutable argument --- rebinding is local**

``` python
def add_one(n):
    n = n + 1
    return n

x = 10
add_one(x)
print(x)             # 10
```

**Mutable argument --- mutation affects the caller's object**

``` python
def add_item(lst):
    lst.append(4)

L = [1, 2, 3]
add_item(L)
print(L)             # [1, 2, 3, 4]
```

---

# Pitfall --- Mutable Default Arguments {.shrink}

A default argument is created **once**, when the function is defined,
not each time the function is called.

**Wrong**

``` python
def add(item, box=[]):
    box.append(item)
    return box

print(add(1))    # prints [1]
print(add(2))    # prints [1, 2] <- Why is 1 still here?
```

What happens?

1. When Python defines `add_item`, it creates the default list `[]` once.
2. The first call uses that list and changes it to `[1]`.
3. The second call uses the same list object, not a new `[]`.
4. It appends `2` to that list, producing `[1, 2]`.

---

# Pitfall --- Mutable Default Arguments (cont'd) {.shrink}

Use `None` to mean **no list was provided**.

**Correct**

``` python
def add(item, box=None):
    if box is None:
        box = []     # new list for each call
    box.append(item)
    return box

print(add(1))    # prints [1]
print(add(2))    # prints [2]

items = [10, 20]
print(add(30, items)) # prints [10, 20, 30]
```

If no list is provided, the function creates a new list for that call.
If a list is provided, the function uses that list.

---

## Copying in Python

---

# A Copy That Isn't Independent?

Suppose we want to make a copy of a list.

```python
>>> a = [[1, 2], 3]
>>> b = a[:] # `a` sliced from the beginning to the end

>>> b is a
False
```

So `a` and `b` are **different lists**.

What do you expect this to print?

```python
>>> b[0].append(9)
>>> a
???
```

---

# A Copy That Isn't Independent? (cont'd)

Surprisingly:

```python
>>> a
[[1, 2, 9], 3]

>>> b
[[1, 2, 9], 3]
```

Q) Why did changing `b` also affect `a`,
even if `a` and `b` are different objects?

```python
>>> a is b
False

>>> a[0] is b[0]
True
```

A) The **outer lists are different**, but the **inner list is shared**.

---

# Shallow Copy

`a[:]` makes a **shallow copy**.

A shallow copy creates a **new outer container**, but does not
copy the objects inside it.

```python
>>> a = [[1, 2], 3]
>>> b = a[:]
>>> a is b
False

>>> a[0] is b[0]
True
```

Therefore, mutating a shared inner object is visible through both lists.

---

# Shallow Copy

For lists, there are several ways to make a shallow copy:

```python
b = a[:]
b = list(a)
b = a.copy()

import copy
b = copy.copy(a)
```

Similarly for dicts:

```python
a = {"age": 22, "name": "John"}
b = dict(a)
b = a.copy()

import copy
b = copy.copy(a)
```


---

# When Is a Shallow Copy Enough?

For a **flat (non-nested) list**, a shallow copy is usually enough:

```python
>>> a = [1, 2, 3]
>>> b = a.copy()

>>> b[0] = 99

>>> a
[1, 2, 3]
>>> b
[99, 2, 3]
```

---

# Deep Copy {.shrink}

If we want nested mutable objects to be copied as well, we can use a deep copy.

```python
>>> import copy
>>> a = [[1, 2], 3]
>>> b = copy.deepcopy(a)
>>> b[0].append(9)

>>> a
[[1, 2], 3]
>>> b
[[1, 2, 9], 3]

>>> a is b # container is copied
False
>>> a[0] is b[0] # mutable object is copied
False
>>> a[1] is b[1] # immutable object is shared
True
```

---

# Assignment vs. Shallow vs. Deep Copy {.shrink}


```{=latex}
\begin{center}
\begin{tikzpicture}[
 >=Latex,
 var/.style={draw,rounded corners, fill=blue!32,minimum width=.5cm,minimum height=.5cm,font=\ttfamily},
 outer/.style={draw,rounded corners, fill=black!6,minimum width=1cm,minimum height=.8cm},
 inner/.style={draw,rounded corners, fill=black!6,minimum width=1.1cm,minimum height=.55cm,font=\ttfamily},
 atom/.style={draw,rounded corners, fill=black!6,minimum width=.5cm,minimum height=.55cm,font=\ttfamily},
 title/.style={font=\scriptsize\bfseries},
 every node/.style={font=\scriptsize}
]

% Assignment
\node[title] at (0,1.55) {Assignment: \texttt{b = a}};
\node[var] (aa) at (-.8,.55) {a};
\node[var] (ab) at (-.8,-.15) {b};
\node[outer] (ao) at (.55,.2) {$[\bullet,\,\diamond]$};
\node[inner] (ai) at (2.05,.65) {[1, 2]};
\node[atom] (a3) at (2.05,-.35) {3};
\draw[->] (aa)--(ao);
\draw[->] (ab)--(ao);
\draw[->] (ao.east) ++(0,.16) -- (ai.west);
\draw[->] (ao.east) ++(0,-.16) -- (a3.west);

% Shallow copy
\begin{scope}[xshift=3.9cm]
\node[title] at (0,1.55) {Shallow copy};
\node[var] (sa) at (-.8,.65) {a};
\node[var] (sb) at (-.8,-.45) {b};
\node[outer] (so1) at (.45,.65) {$[\bullet,\,\diamond]$};
\node[outer] (so2) at (.45,-.45) {$[\bullet,\,\diamond]$};
\node[inner] (si) at (1.95,.45) {[1, 2]};
\node[atom] (s3) at (1.95,-.45) {3};
\draw[->] (sa)--(so1);
\draw[->] (sb)--(so2);
\draw[->] (so1.east) ++(0,.16) -- (si.west);
\draw[->] (so2.east) ++(0,.16) -- (si.west);
\draw[->] (so1.east) ++(0,-.16) -- (s3.west);
\draw[->] (so2.east) ++(0,-.16) -- (s3.west);
\node[below=.02cm of s3] {shared element objects};
\end{scope}

% Deep copy
\begin{scope}[xshift=8.0cm]
\node[title] at (0,1.55) {Deep copy};
\node[var] (da) at (-.8,.65) {a};
\node[var] (db) at (-.8,-.45) {b};
\node[outer] (do1) at (.45,.65) {$[\bullet,\,\diamond]$};
\node[outer] (do2) at (.45,-.45) {$[\bullet,\,\diamond]$};
\node[inner] (di1) at (1.95,.85) {[1, 2]};
\node[inner] (di2) at (1.95,-.45) {[1, 2]};
\node[atom] (d3) at (3.05,.18) {3};
\draw[->] (da)--(do1);
\draw[->] (db)--(do2);
\draw[->] (do1.east) ++(0,.16) -- (di1.west);
\draw[->] (do2.east) ++(0,.16) -- (di2.west);
\draw[->] (do1.east) ++(0,-.16) -- (d3.west);
\draw[->] (do2.east) ++(0,-.16) -- (d3.west);
\node[right=.02cm of d3] {immutable: shared};
\end{scope}
\end{tikzpicture}
\end{center}

$\bullet$ $\rightarrow$ [1, 2] \qquad $\diamond$ $\rightarrow$ 3
```

- **Assignment:** no copy; both names refer to the same outer object
- **Shallow copy:** new outer object; element objects are shared
- **Deep copy:** nested mutable objects are copied recursively

---

# How to Copy --- Summary {.shrink}

| Statement | New outer? | Inner mutables shared?
|---|---:|---:
| `b = a` | no | ---
| `b = a[:]` | yes | yes
| `b = list(a)` | yes | yes
| `b = a.copy()` | yes | yes
| `b = copy.copy(a)` | yes | yes
| `b = copy.deepcopy(a)` | yes | no

Immutable objects never need a copy to protect them from mutation --- they cannot change in place.

---

# [Advanced] Augmented Assignment --- `+=` {.shrink}

`x += y` may either **mutate an object in place** or **create a new object and rebind `x`**.

**Mutable object --- changes in place**

``` python
a = [1, 2]
b = a
b += [3]
print(a, b)      # [1, 2, 3] [1, 2, 3]
print(a is b)    # True
```

**Immutable object --- creates a new object**

``` python
x = "abc"
y = x
y += "d"
print(x, y)      # abc abcd
print(x is y)    # False
```

`+=` is therefore **not always equivalent to `x = x + y` in its effect on aliases**.

---

# Exercise --- Predict the Output (1)

What does the code print?

``` python
a = [1, 2, 3]
b = a
b += [4]
print(a)
```

---

# Exercise --- Answer (1)

``` text
[1, 2, 3, 4]
```

`a` and `b` refer to the **same list**. For a list, `+=` mutates that list in place.

``` python
a is b   # True
```

---

# Exercise --- Predict the Output (2)

What does the code print?

``` python
t = (1, [2, 3])
t[1] += [4]
print(t)
```

---

# Exercise --- Answer (2) {.shrink}

It **does not reach `print(t)`**. Python raises:

``` text
TypeError: 'tuple' object does not support item assignment
```

But there is a subtle side effect:

``` python
>>> t
(1, [2, 3, 4])
```

Why?

1. `t[1]` refers to the mutable list `[2, 3]`.
2. List `+=` mutates it to `[2, 3, 4]`.
3. Python then tries to assign the result back to `t[1]`.
4. A tuple does not allow item assignment, so the assignment fails --- **after the list has already changed**.

---

# Exercise --- Predict the Output (3)

What does the code print?

``` python
import copy
a = [[1], [2]]
b = copy.copy(a)
b[0].append(9)
b.append([3])
print(a)
```

---

# Exercise --- Answer (3)

``` text
[[1, 9], [2]]
```

The outer lists `a` and `b` are different, but their original inner lists are shared.

- `b[0].append(9)` mutates the shared inner list.
- `b.append([3])` changes only `b`'s outer list.

---

# Exercise --- Predict the Output (4)

What does the code print?

``` python
x = "abc"
y = x
y += "d"
print(x, y)
```

---

# Exercise --- Answer (4)

``` text
abc abcd
```

Strings are immutable. `y += "d"` creates a **new string object** and rebinds `y`; `x` still refers to the original string.

---

# Live Coding --- Follow the Bindings {.shrink}

Predict first, then run it.

``` python
a = 100
b = a

print(a is b)
print(id(a), id(b))

a = 200
print(a, b)
print(a is b)
```

Try changing the objects to strings, lists, and tuples.

**Questions**

- Which statements create a new binding?
- When do two names refer to the same object?

---

# Live Coding --- Mutation or Rebinding? {.shrink}

Run each pair and explain the difference.

``` python
# Case A
a = [1, 2]
b = a
b.append(3)
print(a, b)

# Case B
a = [1, 2]
b = a
b = b + [3]
print(a, b)

# Case C
a = [1, 2]
b = a
b += [3]
print(a, b)
```

Then check `a is b` in each case.

---

# Live Coding --- Fix the Accidental Alias {.shrink}

We want `backup` to preserve the original scores. What is wrong?

``` python
scores = [70, 80, 90]
backup = scores

scores.append(100)
print(backup)
```

Try these fixes:

``` python
backup = scores[:]
backup = scores.copy()
backup = list(scores)
```

Now make `scores` nested:

``` python
scores = [[70, 80], [90, 100]]
```

Does the same fix still make the nested lists independent?

---

# Live Coding --- Shallow vs. Deep Copy {.shrink}

Start with:

``` python
import copy

a = [[1, 2], [3, 4]]
b = copy.copy(a)
c = copy.deepcopy(a)
```

Then experiment:

``` python
a[0].append(99)
a.append([5, 6])

print("a =", a)
print("b =", b)
print("c =", c)
```

Before running it, draw the objects and arrows for `a`, `b`, and `c`.

---

# Live Coding --- Function Arguments {.shrink}

What changes outside the function?

``` python
def experiment(n, items):
    n += 1
    items += [99]
    print("inside:", n, items)

x = 10
L = [1, 2]

experiment(x, L)
print("outside:", x, L)
```

Then replace:

``` python
items += [99]
```

with:

``` python
items = items + [99]
```

Why does the result change?

---

# Summary

- A variable is a **name bound to an object**
- Types belong to **objects**, not names: **dynamic typing**
- **Immutable:** `int`, `float`, `bool`, `str`, `tuple`
- **Mutable:** `list`, `dict`, `set`
- Assignment shares a **reference** --- it never copies
- **Shallow copy:** outer new, inner shared
- **Deep copy:** nested mutable objects become independent


