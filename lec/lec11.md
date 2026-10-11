
---

# Aliasing: Two Names for One List

Assigning a list variable to another variable does **not** copy the list.

```python
a = [1, 2, 3]
b = a
b[0] = 99

print(a)  # [99, 2, 3]
print(b)  # [99, 2, 3]
```

- `a` and `b` refer to the **same list object**.
- A modification through either name is visible through the other.

---

# Copying a List

Use slicing or `copy()` to create a separate list.

```python
a = [1, 2, 3]
b = a[:]
c = a.copy()

b[0] = 99
print(a)  # [1, 2, 3]
print(b)  # [99, 2, 3]
print(c)  # [1, 2, 3]
```

- Changes to `b` do not affect `a`.
- These are **shallow copies**: nested mutable objects may still be shared.

---

# Aliasing vs. Copying: Object References

**Aliasing:** `b = a` creates a second name for the *same* list.

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Latex,node distance=12mm and 18mm,every node/.style={font=\small},varbox/.style={draw,rounded corners,fill=blue!15,minimum width=13mm,minimum height=7mm},obj/.style={draw,fill=teal!8,minimum width=42mm,minimum height=11mm}]
\node[varbox] (a) {\texttt{a}};
\node[varbox,below=of a] (b) {\texttt{b}};
\node[obj,right=of a,yshift=-6mm] (lst) {\texttt{[1, 2, 3]}};
\draw[->,thick] (a.east)--(lst.north west);
\draw[->,thick] (b.east)--(lst.south west);
\end{tikzpicture}
\end{center}
```

**Copying:** `b = a.copy()` creates a *different* outer list object.

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Latex,every node/.style={font=\small},varbox/.style={draw,rounded corners,fill=blue!15,minimum width=13mm,minimum height=7mm},obj/.style={draw,fill=teal!8,minimum width=42mm,minimum height=9mm}]
\node[varbox] (a) at (0,1) {\texttt{a}};
\node[varbox] (b) at (0,0) {\texttt{b}};
\node[obj] (x) at (4,1) {\texttt{[1, 2, 3]}};
\node[obj] (y) at (4,0) {\texttt{[1, 2, 3]}};
\draw[->,thick] (a)--(x);
\draw[->,thick] (b)--(y);
\end{tikzpicture}
\end{center}
```

---

# Shallow Copies of Nested Lists

A shallow copy duplicates the **outer list**, but the inner lists are still shared.

```python
a = [[1, 2], [3, 4]]
b = a.copy()
b[0][0] = 99
print(a)  # [[99, 2], [3, 4]]
```

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Latex,every node/.style={font=\small},nm/.style={draw,rounded corners,fill=blue!12,minimum width=12mm,minimum height=7mm},ob/.style={draw,fill=teal!8,minimum width=25mm,minimum height=8mm}]
\node[nm] (a) at (0,1) {\texttt{a}};
\node[nm] (b) at (0,-1) {\texttt{b}};
\node[ob] (oa) at (2,1) {outer list A};
\node[ob] (ob) at (2,-1) {outer list B};
\node[ob] (i1) at (6,1) {\texttt{[99, 2]}};
\node[ob] (i2) at (6,-1) {\texttt{[3, 4]}};
\draw[->] (a)--(oa); \draw[->] (b)--(ob);
\draw[->] (oa.east)--(i1.west); \draw[->] (oa.east)--(i2.west);
\draw[->] (ob.east)--(i1.west); \draw[->] (ob.east)--(i2.west);
\end{tikzpicture}
\end{center}
```

