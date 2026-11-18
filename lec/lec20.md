---
subtitle: "- Lec 20: Sort and Search"
header-includes:
  - \usepackage{tikz}
  - \usetikzlibrary{positioning,arrows.meta,shapes.geometric,calc}
---

# Sort and Search

## Learning Objectives

- Explain the purpose of sorting and searching algorithms.
- Trace and implement **selection**, **bubble**, and **insertion** sort.
- Distinguish `sort()` from `sorted()`, including descending order.
- Implement **linear** and **binary** search and identify when each can be used.
- Explain why binary search requires sorted input.
- Apply sorting and searching in functions and classes.

---

# Why Sort and Search?

Suppose we store test scores or student IDs in a list.

```python
scores = [85, 72, 99, 64, 90]
```

- **Sorting:** arrange values in a specified order (e.g., lowest to highest).
- **Searching:** find whether a value exists and, if so, where it occurs.
- Different algorithms solve the same task but can require very different amounts of work.

**Question:** How would you find the score `64`? Does sorting the list first help?

---

## Sorting

---

# What Is Sorting?

**Sorting** arranges elements according to a specified ordering rule.

- **Ascending order:** smaller values appear before larger values.
- **Descending order:** larger values appear before smaller values.
- The rule may instead use names, dates, or another property.

```{=latex}
\begin{center}
\begin{tikzpicture}[x=0.88cm,y=1.0cm,>=Stealth,every node/.style={font=\small}]
\node[anchor=east,font=\scriptsize] at (-.16,0.430) {Original};
\draw[thick,fill=blue!7] (0,-0.000) rectangle (0.89,0.820);
\node at (0.445,0.410) {\texttt{5}};
\draw[thick,fill=blue!7] (1,-0.000) rectangle (1.8900000000000001,0.820);
\node at (1.445,0.410) {\texttt{3}};
\draw[thick,fill=blue!7] (2,-0.000) rectangle (2.89,0.820);
\node at (2.445,0.410) {\texttt{8}};
\draw[thick,fill=blue!7] (3,-0.000) rectangle (3.89,0.820);
\node at (3.445,0.410) {\texttt{4}};
\draw[thick,fill=blue!7] (4,-0.000) rectangle (4.89,0.820);
\node at (4.445,0.410) {\texttt{1}};
\draw[->,thick,gray] (2.000,-0.050) -- (2.000,-0.270);
\node[anchor=east,font=\scriptsize] at (-.16,-0.730) {Ascending};
\draw[thick,fill=blue!7] (0,-1.160) rectangle (0.89,-0.340);
\node at (0.445,-0.750) {\texttt{1}};
\draw[thick,fill=blue!7] (1,-1.160) rectangle (1.8900000000000001,-0.340);
\node at (1.445,-0.750) {\texttt{3}};
\draw[thick,fill=blue!7] (2,-1.160) rectangle (2.89,-0.340);
\node at (2.445,-0.750) {\texttt{4}};
\draw[thick,fill=blue!7] (3,-1.160) rectangle (3.89,-0.340);
\node at (3.445,-0.750) {\texttt{5}};
\draw[thick,fill=blue!7] (4,-1.160) rectangle (4.89,-0.340);
\node at (4.445,-0.750) {\texttt{8}};
\draw[->,thick,gray] (2.000,-1.210) -- (2.000,-1.430);
\node[anchor=east,font=\scriptsize] at (-.16,-1.890) {Descending};
\draw[thick,fill=blue!7] (0,-2.320) rectangle (0.89,-1.500);
\node at (0.445,-1.910) {\texttt{8}};
\draw[thick,fill=blue!7] (1,-2.320) rectangle (1.8900000000000001,-1.500);
\node at (1.445,-1.910) {\texttt{5}};
\draw[thick,fill=blue!7] (2,-2.320) rectangle (2.89,-1.500);
\node at (2.445,-1.910) {\texttt{4}};
\draw[thick,fill=blue!7] (3,-2.320) rectangle (3.89,-1.500);
\node at (3.445,-1.910) {\texttt{3}};
\draw[thick,fill=blue!7] (4,-2.320) rectangle (4.89,-1.500);
\node at (4.445,-1.910) {\texttt{1}};
\end{tikzpicture}
\end{center}
```

---

# Sorting Algorithms: Overview {.shrink}

Several algorithms can sort the same list:

- **Selection sort:** repeatedly select the smallest remaining element.
- **Insertion sort:** take the next element and insert it into the correct position among earlier elements.
- **Bubble sort:** repeatedly compare and swap adjacent elements.
- **Quick sort:** partition around a pivot and recursively sort the partitions.
- **Merge sort:** divide the list, sort the parts, then merge them.
- **TimSort:** Python's practical, stable hybrid sorting algorithm, combining techniques from insertion sort and merge sort.

We will implement the first three and briefly discuss the others.

---

# Selection Sort: The Idea {.shrink}

At each pass, find the **minimum** in the unsorted portion and swap it into the next position.

1. Find the smallest element in the entire list; exchange it with element 0.
2. Find the smallest element among the remaining elements; place it at index 1.
3. Continue until every element is in order.

The sorted prefix grows by one element after each pass.

```{=latex}
\begin{center}
\begin{tikzpicture}[x=0.88cm,y=1.0cm,>=Stealth,every node/.style={font=\small}]
\node[anchor=east,font=\scriptsize] at (-.16,0.430) {Start};
\draw[thick,fill=blue!7] (0,-0.000) rectangle (0.89,0.820);
\node at (0.445,0.410) {\texttt{5}};
\draw[thick,fill=blue!7] (1,-0.000) rectangle (1.8900000000000001,0.820);
\node at (1.445,0.410) {\texttt{3}};
\draw[thick,fill=blue!7] (2,-0.000) rectangle (2.89,0.820);
\node at (2.445,0.410) {\texttt{8}};
\draw[thick,fill=blue!7] (3,-0.000) rectangle (3.89,0.820);
\node at (3.445,0.410) {\texttt{4}};
\draw[thick,fill=orange!22] (4,-0.000) rectangle (4.89,0.820);
\node at (4.445,0.410) {\texttt{1}};
\draw[->,thick,gray] (2.000,-0.050) -- (2.000,-0.270);
\node[anchor=east,font=\scriptsize] at (-.16,-0.730) {Pass 1};
\draw[thick,fill=blue!7] (0,-1.160) rectangle (0.89,-0.340);
\node at (0.445,-0.750) {\texttt{1}};
\draw[thick,fill=blue!7] (1,-1.160) rectangle (1.8900000000000001,-0.340);
\node at (1.445,-0.750) {\texttt{3}};
\draw[thick,fill=blue!7] (2,-1.160) rectangle (2.89,-0.340);
\node at (2.445,-0.750) {\texttt{8}};
\draw[thick,fill=blue!7] (3,-1.160) rectangle (3.89,-0.340);
\node at (3.445,-0.750) {\texttt{4}};
\draw[thick,fill=blue!7] (4,-1.160) rectangle (4.89,-0.340);
\node at (4.445,-0.750) {\texttt{5}};
\draw[->,thick,gray] (2.000,-1.210) -- (2.000,-1.430);
\node[anchor=east,font=\scriptsize] at (-.16,-1.890) {Pass 2};
\draw[thick,fill=blue!7] (0,-2.320) rectangle (0.89,-1.500);
\node at (0.445,-1.910) {\texttt{1}};
\draw[thick,fill=blue!7] (1,-2.320) rectangle (1.8900000000000001,-1.500);
\node at (1.445,-1.910) {\texttt{3}};
\draw[thick,fill=blue!7] (2,-2.320) rectangle (2.89,-1.500);
\node at (2.445,-1.910) {\texttt{8}};
\draw[thick,fill=blue!7] (3,-2.320) rectangle (3.89,-1.500);
\node at (3.445,-1.910) {\texttt{4}};
\draw[thick,fill=blue!7] (4,-2.320) rectangle (4.89,-1.500);
\node at (4.445,-1.910) {\texttt{5}};
\draw[->,thick,gray] (2.000,-2.370) -- (2.000,-2.590);
\node[anchor=east,font=\scriptsize] at (-.16,-3.050) {Pass 3};
\draw[thick,fill=blue!7] (0,-3.480) rectangle (0.89,-2.660);
\node at (0.445,-3.070) {\texttt{1}};
\draw[thick,fill=blue!7] (1,-3.480) rectangle (1.8900000000000001,-2.660);
\node at (1.445,-3.070) {\texttt{3}};
\draw[thick,fill=blue!7] (2,-3.480) rectangle (2.89,-2.660);
\node at (2.445,-3.070) {\texttt{4}};
\draw[thick,fill=blue!7] (3,-3.480) rectangle (3.89,-2.660);
\node at (3.445,-3.070) {\texttt{8}};
\draw[thick,fill=blue!7] (4,-3.480) rectangle (4.89,-2.660);
\node at (4.445,-3.070) {\texttt{5}};
\draw[->,thick,gray] (2.000,-3.530) -- (2.000,-3.750);
\node[anchor=east,font=\scriptsize] at (-.16,-4.210) {Pass 4};
\draw[thick,fill=green!14] (0,-4.640) rectangle (0.89,-3.820);
\node at (0.445,-4.230) {\texttt{1}};
\draw[thick,fill=green!14] (1,-4.640) rectangle (1.8900000000000001,-3.820);
\node at (1.445,-4.230) {\texttt{3}};
\draw[thick,fill=green!14] (2,-4.640) rectangle (2.89,-3.820);
\node at (2.445,-4.230) {\texttt{4}};
\draw[thick,fill=green!14] (3,-4.640) rectangle (3.89,-3.820);
\node at (3.445,-4.230) {\texttt{5}};
\draw[thick,fill=green!14] (4,-4.640) rectangle (4.89,-3.820);
\node at (4.445,-4.230) {\texttt{8}};
\end{tikzpicture}
\end{center}
```

---

# Implementing Selection Sort {.shrink}

```python
def selection_sort(arr):
    n = len(arr)
    for i in range(n - 1):
        min_index = i
        for j in range(i + 1, n):
            if arr[j] < arr[min_index]:
                min_index = j
        arr[i], arr[min_index] = arr[min_index], arr[i]
    return arr

numbers = [5, 3, 8, 4, 1]
print(selection_sort(numbers))  # [1, 3, 4, 5, 8]
```

- `i` marks the first position in the unsorted portion.
- The inner loop identifies the minimum index; the swap places that value into position `i`.

---

# Selection Sort: Why It Works

At the end of pass `i`:

- `arr[i]` is the smallest element that had remained unsorted.
- The prefix `arr[0:i+1]` is therefore sorted.
- Only the suffix still needs to be considered.

**Observe:** Even if the list is already sorted, selection sort continues checking the remaining elements.

For `n` elements, it makes roughly `n(n-1)/2` comparisons: **O(n²)**.

---

# Insertion Sort: The Idea {.shrink}

Build a sorted prefix one element at a time:

1. Treat the first element as sorted.
2. Take the next element (the **key**).
3. Shift larger elements in the sorted prefix one position to the right.
4. Insert the key in the newly opened position.

This is similar to inserting a playing card into a sorted hand.

```{=latex}
\begin{center}
\begin{tikzpicture}[x=0.88cm,y=1.0cm,>=Stealth,every node/.style={font=\small}]
\node[anchor=east,font=\scriptsize] at (-.16,0.430) {Start};
\draw[thick,fill=blue!7] (0,-0.000) rectangle (0.89,0.820);
\node at (0.445,0.410) {\texttt{5}};
\draw[thick,fill=orange!22] (1,-0.000) rectangle (1.8900000000000001,0.820);
\node at (1.445,0.410) {\texttt{3}};
\draw[thick,fill=blue!7] (2,-0.000) rectangle (2.89,0.820);
\node at (2.445,0.410) {\texttt{8}};
\draw[thick,fill=blue!7] (3,-0.000) rectangle (3.89,0.820);
\node at (3.445,0.410) {\texttt{4}};
\draw[thick,fill=blue!7] (4,-0.000) rectangle (4.89,0.820);
\node at (4.445,0.410) {\texttt{1}};
\draw[->,thick,gray] (2.000,-0.050) -- (2.000,-0.270);
\node[anchor=east,font=\scriptsize] at (-.16,-0.730) {Insert 3};
\draw[thick,fill=orange!22] (0,-1.160) rectangle (0.89,-0.340);
\node at (0.445,-0.750) {\texttt{3}};
\draw[thick,fill=orange!22] (1,-1.160) rectangle (1.8900000000000001,-0.340);
\node at (1.445,-0.750) {\texttt{5}};
\draw[thick,fill=blue!7] (2,-1.160) rectangle (2.89,-0.340);
\node at (2.445,-0.750) {\texttt{8}};
\draw[thick,fill=blue!7] (3,-1.160) rectangle (3.89,-0.340);
\node at (3.445,-0.750) {\texttt{4}};
\draw[thick,fill=blue!7] (4,-1.160) rectangle (4.89,-0.340);
\node at (4.445,-0.750) {\texttt{1}};
\draw[->,thick,gray] (2.000,-1.210) -- (2.000,-1.430);
\node[anchor=east,font=\scriptsize] at (-.16,-1.890) {Insert 8};
\draw[thick,fill=blue!7] (0,-2.320) rectangle (0.89,-1.500);
\node at (0.445,-1.910) {\texttt{3}};
\draw[thick,fill=blue!7] (1,-2.320) rectangle (1.8900000000000001,-1.500);
\node at (1.445,-1.910) {\texttt{5}};
\draw[thick,fill=orange!22] (2,-2.320) rectangle (2.89,-1.500);
\node at (2.445,-1.910) {\texttt{8}};
\draw[thick,fill=blue!7] (3,-2.320) rectangle (3.89,-1.500);
\node at (3.445,-1.910) {\texttt{4}};
\draw[thick,fill=blue!7] (4,-2.320) rectangle (4.89,-1.500);
\node at (4.445,-1.910) {\texttt{1}};
\draw[->,thick,gray] (2.000,-2.370) -- (2.000,-2.590);
\node[anchor=east,font=\scriptsize] at (-.16,-3.050) {Insert 4};
\draw[thick,fill=blue!7] (0,-3.480) rectangle (0.89,-2.660);
\node at (0.445,-3.070) {\texttt{3}};
\draw[thick,fill=orange!22] (1,-3.480) rectangle (1.8900000000000001,-2.660);
\node at (1.445,-3.070) {\texttt{4}};
\draw[thick,fill=blue!7] (2,-3.480) rectangle (2.89,-2.660);
\node at (2.445,-3.070) {\texttt{5}};
\draw[thick,fill=blue!7] (3,-3.480) rectangle (3.89,-2.660);
\node at (3.445,-3.070) {\texttt{8}};
\draw[thick,fill=blue!7] (4,-3.480) rectangle (4.89,-2.660);
\node at (4.445,-3.070) {\texttt{1}};
\draw[->,thick,gray] (2.000,-3.530) -- (2.000,-3.750);
\node[anchor=east,font=\scriptsize] at (-.16,-4.210) {Insert 1};
\draw[thick,fill=green!14] (0,-4.640) rectangle (0.89,-3.820);
\node at (0.445,-4.230) {\texttt{1}};
\draw[thick,fill=green!14] (1,-4.640) rectangle (1.8900000000000001,-3.820);
\node at (1.445,-4.230) {\texttt{3}};
\draw[thick,fill=green!14] (2,-4.640) rectangle (2.89,-3.820);
\node at (2.445,-4.230) {\texttt{4}};
\draw[thick,fill=green!14] (3,-4.640) rectangle (3.89,-3.820);
\node at (3.445,-4.230) {\texttt{5}};
\draw[thick,fill=green!14] (4,-4.640) rectangle (4.89,-3.820);
\node at (4.445,-4.230) {\texttt{8}};
\end{tikzpicture}
\end{center}
```

---

# Implementing Insertion Sort {.shrink}

```python
def insertion_sort(arr):
    for i in range(1, len(arr)):
        key = arr[i]
        j = i - 1
        while j >= 0 and arr[j] > key:
            arr[j + 1] = arr[j]
            j -= 1
        arr[j + 1] = key
    return arr

numbers = [5, 3, 8, 4, 1]
print(insertion_sort(numbers))  # [1, 3, 4, 5, 8]
```

- Elements **shift** right to create room for `key`.
- `arr[j + 1] = key` inserts the key at its correct position.

---

# Why Insertion Sort Can Be Fast

Suppose the input is already sorted:

```python
numbers = [1, 2, 3, 4, 5]
```

- Each new key is already at the correct position.
- The inner `while` loop makes no shifts.
- Insertion sort needs only **O(n)** comparisons in this best case.

For a reversed list, many elements must shift: the worst-case running time is **O(n²)**.

Insertion sort is useful for **small or nearly sorted** lists.

---

# Bubble Sort: The Idea

**Bubble sort** compares adjacent elements and swaps them if they are out of order.

- During one left-to-right pass, the largest remaining element moves to the right end.
- Repeat the passes, skipping the already sorted suffix.
- Bubble sort is easy to implement but inefficient on large lists compared with more advanced algorithms.

```{=latex}
\begin{center}
\begin{tikzpicture}[x=0.88cm,y=1.0cm,>=Stealth,every node/.style={font=\small}]
\node[anchor=east,font=\scriptsize] at (-.16,0.430) {Start};
\draw[thick,fill=orange!22] (0,-0.000) rectangle (0.89,0.820);
\node at (0.445,0.410) {\texttt{4}};
\draw[thick,fill=orange!22] (1,-0.000) rectangle (1.8900000000000001,0.820);
\node at (1.445,0.410) {\texttt{3}};
\draw[thick,fill=blue!7] (2,-0.000) rectangle (2.89,0.820);
\node at (2.445,0.410) {\texttt{2}};
\draw[thick,fill=blue!7] (3,-0.000) rectangle (3.89,0.820);
\node at (3.445,0.410) {\texttt{1}};
\draw[->,thick,gray] (1.500,-0.050) -- (1.500,-0.270);
\node[anchor=east,font=\scriptsize] at (-.16,-0.730) {Pass 1};
\draw[thick,fill=blue!7] (0,-1.160) rectangle (0.89,-0.340);
\node at (0.445,-0.750) {\texttt{3}};
\draw[thick,fill=blue!7] (1,-1.160) rectangle (1.8900000000000001,-0.340);
\node at (1.445,-0.750) {\texttt{2}};
\draw[thick,fill=blue!7] (2,-1.160) rectangle (2.89,-0.340);
\node at (2.445,-0.750) {\texttt{1}};
\draw[thick,fill=green!14] (3,-1.160) rectangle (3.89,-0.340);
\node at (3.445,-0.750) {\texttt{4}};
\draw[->,thick,gray] (1.500,-1.210) -- (1.500,-1.430);
\node[anchor=east,font=\scriptsize] at (-.16,-1.890) {Pass 2};
\draw[thick,fill=blue!7] (0,-2.320) rectangle (0.89,-1.500);
\node at (0.445,-1.910) {\texttt{2}};
\draw[thick,fill=blue!7] (1,-2.320) rectangle (1.8900000000000001,-1.500);
\node at (1.445,-1.910) {\texttt{1}};
\draw[thick,fill=green!14] (2,-2.320) rectangle (2.89,-1.500);
\node at (2.445,-1.910) {\texttt{3}};
\draw[thick,fill=green!14] (3,-2.320) rectangle (3.89,-1.500);
\node at (3.445,-1.910) {\texttt{4}};
\draw[->,thick,gray] (1.500,-2.370) -- (1.500,-2.590);
\node[anchor=east,font=\scriptsize] at (-.16,-3.050) {Pass 3};
\draw[thick,fill=green!14] (0,-3.480) rectangle (0.89,-2.660);
\node at (0.445,-3.070) {\texttt{1}};
\draw[thick,fill=green!14] (1,-3.480) rectangle (1.8900000000000001,-2.660);
\node at (1.445,-3.070) {\texttt{2}};
\draw[thick,fill=green!14] (2,-3.480) rectangle (2.89,-2.660);
\node at (2.445,-3.070) {\texttt{3}};
\draw[thick,fill=green!14] (3,-3.480) rectangle (3.89,-2.660);
\node at (3.445,-3.070) {\texttt{4}};
\end{tikzpicture}
\end{center}
```

---

# Implementing Bubble Sort {.shrink}

```python
def bubble_sort(arr):
    n = len(arr)
    for i in range(n):
        # The last i elements are already sorted.
        for j in range(n - i - 1):
            if arr[j] > arr[j + 1]:
                arr[j], arr[j + 1] = arr[j + 1], arr[j]
    return arr

arr = [5, 3, 8, 4, 9, 1, 6, 2, 7]
print("Before sorting:", arr)
arr = bubble_sort(arr)
print("After sorting:", arr)
```

```text
Before sorting: [5, 3, 8, 4, 9, 1, 6, 2, 7]
After sorting: [1, 2, 3, 4, 5, 6, 7, 8, 9]
```

---

# Bubble Sort: Trace Individual Swaps

For the input `[4, 3, 2, 1]`, the first pass performs three comparisons and three swaps:

```{=latex}
\begin{center}
\begin{tikzpicture}[x=0.88cm,y=1.0cm,>=Stealth,every node/.style={font=\small}]
\node[anchor=east,font=\scriptsize] at (-.16,0.430) {Initial};
\draw[thick,fill=orange!22] (0,-0.000) rectangle (0.89,0.820);
\node at (0.445,0.410) {\texttt{4}};
\draw[thick,fill=orange!22] (1,-0.000) rectangle (1.8900000000000001,0.820);
\node at (1.445,0.410) {\texttt{3}};
\draw[thick,fill=blue!7] (2,-0.000) rectangle (2.89,0.820);
\node at (2.445,0.410) {\texttt{2}};
\draw[thick,fill=blue!7] (3,-0.000) rectangle (3.89,0.820);
\node at (3.445,0.410) {\texttt{1}};
\draw[->,thick,gray] (1.500,-0.050) -- (1.500,-0.270);
\node[anchor=east,font=\scriptsize] at (-.16,-0.730) {j = 0};
\draw[thick,fill=blue!7] (0,-1.160) rectangle (0.89,-0.340);
\node at (0.445,-0.750) {\texttt{3}};
\draw[thick,fill=orange!22] (1,-1.160) rectangle (1.8900000000000001,-0.340);
\node at (1.445,-0.750) {\texttt{4}};
\draw[thick,fill=orange!22] (2,-1.160) rectangle (2.89,-0.340);
\node at (2.445,-0.750) {\texttt{2}};
\draw[thick,fill=blue!7] (3,-1.160) rectangle (3.89,-0.340);
\node at (3.445,-0.750) {\texttt{1}};
\draw[->,thick,gray] (1.500,-1.210) -- (1.500,-1.430);
\node[anchor=east,font=\scriptsize] at (-.16,-1.890) {j = 1};
\draw[thick,fill=blue!7] (0,-2.320) rectangle (0.89,-1.500);
\node at (0.445,-1.910) {\texttt{3}};
\draw[thick,fill=blue!7] (1,-2.320) rectangle (1.8900000000000001,-1.500);
\node at (1.445,-1.910) {\texttt{2}};
\draw[thick,fill=orange!22] (2,-2.320) rectangle (2.89,-1.500);
\node at (2.445,-1.910) {\texttt{4}};
\draw[thick,fill=orange!22] (3,-2.320) rectangle (3.89,-1.500);
\node at (3.445,-1.910) {\texttt{1}};
\draw[->,thick,gray] (1.500,-2.370) -- (1.500,-2.590);
\node[anchor=east,font=\scriptsize] at (-.16,-3.050) {j = 2};
\draw[thick,fill=blue!7] (0,-3.480) rectangle (0.89,-2.660);
\node at (0.445,-3.070) {\texttt{3}};
\draw[thick,fill=blue!7] (1,-3.480) rectangle (1.8900000000000001,-2.660);
\node at (1.445,-3.070) {\texttt{2}};
\draw[thick,fill=blue!7] (2,-3.480) rectangle (2.89,-2.660);
\node at (2.445,-3.070) {\texttt{1}};
\draw[thick,fill=green!14] (3,-3.480) rectangle (3.89,-2.660);
\node at (3.445,-3.070) {\texttt{4}};
\end{tikzpicture}
\end{center}
```
The final element `4` is now in its permanent position.

---

# Bubble Sort: Complete Debug Trace {.shrink}

Instrument the loops to see every comparison and list update:

```python
def bubble_sort(arr):
    n = len(arr)
    for i in range(n):
        print("i : ", i)
        for j in range(n-i-1):
            print("i, j : ", i, j)
            print(arr)
            if arr[j] > arr[j+1]:
                arr[j], arr[j+1] = arr[j+1], arr[j]
            print(arr)
    return arr

arr = [4, 3, 2, 1]
print("Before sorting:", arr)
arr = bubble_sort(arr)
print("After sorting:", arr)
```

---

# Debug Trace: Passes 0 and 1 {.shrink}

```text
Before sorting: [4, 3, 2, 1]
i :  0
i, j :  0 0
[4, 3, 2, 1]
[3, 4, 2, 1]
i, j :  0 1
[3, 4, 2, 1]
[3, 2, 4, 1]
i, j :  0 2
[3, 2, 4, 1]
[3, 2, 1, 4]
i :  1
i, j :  1 0
[3, 2, 1, 4]
[2, 3, 1, 4]
i, j :  1 1
[2, 3, 1, 4]
[2, 1, 3, 4]
```

The largest element reaches its final position in each pass.

---

# Debug Trace: Passes 2 and 3

```text
i :  2
i, j :  2 0
[2, 1, 3, 4]
[1, 2, 3, 4]
i :  3
After sorting: [1, 2, 3, 4]
```
Why does pass `i = 3` perform **no comparisons**?

- The inner range is `range(n - i - 1) = range(0)`.
- Only the first `n - 1` passes can compare elements.
- We can change the outer loop to `for i in range(n - 1)` without changing the result.

---

# Bubble Sort: Avoid the Empty Final Pass {.shrink}

Improved outer-loop bound, with the same debugging statements:

```python
def bubble_sort(arr):
    n = len(arr)
    for i in range(n - 1):
        print("i : ", i)
        for j in range(n - i - 1):
            print("i, j : ", i, j)
            print(arr)
            if arr[j] > arr[j + 1]:
                arr[j], arr[j + 1] = arr[j + 1], arr[j]
            print(arr)
    return arr
```
For `[4, 3, 2, 1]`, the output is identical to the preceding trace **except** it has no `i :  3` line.

---

# Bubble Sort: Stop When Already Sorted {.shrink}

If a complete pass makes **no swaps**, the list is sorted.

```python
def bubble_sort(arr):
    n = len(arr)
    for i in range(n):
        swapped = False
        for j in range(n - i - 1):
            if arr[j] > arr[j + 1]:
                arr[j], arr[j + 1] = arr[j + 1], arr[j]
                swapped = True
        if not swapped:
            break
    return arr
```
This optimization can terminate early on sorted or nearly sorted input.

---

# Class Example: `BubbleSort` {.shrink}

The same algorithm can be implemented as a class, building on our OOP lessons.

```python
class BubbleSort:
    def __init__(self, data):
        self.data = data  # Store the list to be sorted.

    def sort(self):
        n = len(self.data)
        for i in range(n):
            swapped = False
            for j in range(n - i - 1):
                if self.data[j] > self.data[j + 1]:
                    self.data[j], self.data[j + 1] = (
                        self.data[j + 1], self.data[j]
                    )
                    swapped = True
            if not swapped:
                break
```

---

# Class Example: `BubbleSort` (continued) {.shrink}

Add a string representation to the same class:

```python
def __str__(self):
    return "Sorted Data: " + str(self.data)
```
Then create an instance, sort, and print it:

```python
data = [64, 34, 25, 12, 22, 11, 90]
bubble_sort = BubbleSort(data)
print("Before sorting:", data)
bubble_sort.sort()
print(bubble_sort)
```

```text
Before sorting: [64, 34, 25, 12, 22, 11, 90]
Sorted Data: [11, 12, 22, 25, 34, 64, 90]
```

---

# Understanding the `BubbleSort` Class

- `__init__(self, data)` stores the provided list in `self.data`.
- `sort()` runs the bubble sort loop on the stored list.
- At the start of each pass, `swapped = False` records whether a swap occurs.
- The inner loop compares adjacent elements, excluding the sorted suffix.
- If `swapped` remains `False`, there is nothing left to sort.
- `__str__()` customizes the output of `print(bubble_sort)`.

**Important:** `self.data` refers to the original list; this implementation mutates that list rather than making a copy.

---

# Comparing the Three Elementary Sorts

| Algorithm | Main operation | Best case | Worst case |
|:--|:--|:--|:--|
| Selection | Find minimum, then swap | O(n²) | O(n²) |
| Bubble (early stop) | Swap adjacent elements | O(n) | O(n²) |
| Insertion | Shift elements and insert key | O(n) | O(n²) |

- Selection sort uses relatively few swaps.
- Bubble sort is simple for learning but often inefficient.
- Insertion sort works well on small or nearly sorted lists.

These are not generally the best choice for very large lists.

---

# Other Important Sorting Algorithms

**Quick sort** (divide and conquer):

1. Choose a **pivot** element.
2. Partition elements into smaller and larger groups around the pivot.
3. Recursively sort each group.

**Merge sort** (divide and conquer):

1. Divide the list into two parts.
2. Sort each part.
3. Merge the sorted parts into one sorted list.

Both are generally much more efficient than elementary O(n²) sorting on large datasets, but quick sort can degrade to O(n²) in its worst case.

---

# How Merge Sort and Quick Sort Divide Work

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,every node/.style={font=\small},box/.style={draw,rounded corners,fill=blue!7,minimum width=2.0cm,minimum height=.65cm}]
\node[box] (a) at (0,2.25) {5, 2, 8, 1};
\node[box] (b) at (-2.15,.9) {5, 2};
\node[box] (c) at (2.15,.9) {8, 1};
\node[box] (d) at (0,-.65) {1, 2, 5, 8};
\draw[->] (a) -- (b) node[midway,left,font=\scriptsize]{split};
\draw[->] (a) -- (c);
\draw[->] (b) -- (d) node[midway,left,font=\scriptsize]{sort + merge};
\draw[->] (c) -- (d);
\node[above] at (0,2.72) {Merge sort (illustrative decomposition)};
\end{tikzpicture}
\end{center}
```

Quick sort partitions according to a **pivot** instead of merging sorted halves.

---

# What Is TimSort?

**TimSort**, the algorithm used by Python for list sorting, is a **stable hybrid** sorting method.

- It can exploit runs (portions already ordered) in the input.
- It sorts short portions with insertion-sort-like techniques.
- It then merges sorted portions efficiently.
- This makes it especially effective when data is already sorted or nearly sorted.

**Stable** means items with equal sort keys retain their original relative order.

For normal Python programs, prefer the built-in sorting operations rather than implementing an elementary sort.

---

# Python Sorting: `sort()` vs. `sorted()`

Python provides two standard sorting operations:

- `numbers.sort()` is a **list method**: it sorts that list in place and returns `None`.
- `sorted(numbers)` is a **built-in function**: it returns a new sorted list without modifying the original iterable.

```python
numbers = [3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5]
result = numbers.sort()
print(numbers)
print(result)
```

```text
[1, 1, 2, 3, 3, 4, 5, 5, 5, 6, 9]
None
```

---

# Example: `sorted()` Preserves the Original

```python
numbers = [3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5]
sorted_numbers = sorted(numbers)
print(sorted_numbers)
print(numbers)
```

```text
[1, 1, 2, 3, 3, 4, 5, 5, 5, 6, 9]
[3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5]
```

**Question:** Which operation would you use if you still need the original order?

---

# Descending Order with `reverse=True` {.shrink}

```python
numbers = [3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5]
numbers.sort(reverse=True)
print(numbers)

numbers = [3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5]
sorted_numbers = sorted(numbers, reverse=True)
print(sorted_numbers)
print(numbers)
```

```text
[9, 6, 5, 5, 5, 4, 3, 3, 2, 1, 1]
[9, 6, 5, 5, 5, 4, 3, 3, 2, 1, 1]
[3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5]
```

---

## Searching

---

# What Is Searching?

A **search algorithm** tries to find a desired value (the **target**) in a collection.

- **Linear search** (also called *sequential search*): examine each item in order.
- **Binary search:** repeatedly discard half of a sorted search range.
- A search can return the index of a match or a sentinel such as `-1` if no match exists.

**Question:** Can we use binary search if the list is not sorted?

---

# Linear (Sequential) Search

Linear search starts at the beginning and compares elements one at a time until the target is found.

- Works on sorted **and unsorted** lists.
- If the list has many elements, it may require examining all of them.

```{=latex}
\begin{center}
\begin{tikzpicture}[x=0.88cm,y=1.0cm,>=Stealth,every node/.style={font=\small}]
\node[anchor=east,font=\scriptsize] at (-.16,0.430) {Search for 12};
\draw[thick,fill=orange!22] (0,-0.000) rectangle (0.89,0.820);
\node at (0.445,0.410) {\texttt{2}};
\draw[thick,fill=orange!22] (1,-0.000) rectangle (1.8900000000000001,0.820);
\node at (1.445,0.410) {\texttt{4}};
\draw[thick,fill=orange!22] (2,-0.000) rectangle (2.89,0.820);
\node at (2.445,0.410) {\texttt{6}};
\draw[thick,fill=orange!22] (3,-0.000) rectangle (3.89,0.820);
\node at (3.445,0.410) {\texttt{8}};
\draw[thick,fill=orange!22] (4,-0.000) rectangle (4.89,0.820);
\node at (4.445,0.410) {\texttt{10}};
\draw[thick,fill=orange!22] (5,-0.000) rectangle (5.89,0.820);
\node at (5.445,0.410) {\texttt{12}};
\draw[thick,fill=blue!7] (6,-0.000) rectangle (6.89,0.820);
\node at (6.445,0.410) {\texttt{14}};
\draw[thick,fill=blue!7] (7,-0.000) rectangle (7.89,0.820);
\node at (7.445,0.410) {\texttt{16}};
\draw[thick,fill=blue!7] (8,-0.000) rectangle (8.89,0.820);
\node at (8.445,0.410) {\texttt{18}};
\draw[thick,fill=blue!7] (9,-0.000) rectangle (9.89,0.820);
\node at (9.445,0.410) {\texttt{20}};
\end{tikzpicture}
\end{center}
```
The target `12` is at **index 5**.

---

# Implementing Linear Search

```python
def sequential_search(arr, target):
    for i in range(len(arr)):
        if arr[i] == target:
            return i
    return -1

arr = [2, 4, 6, 8, 10, 12, 14, 16, 18, 20]
result = sequential_search(arr, 12)
print(result)
result = sequential_search(arr, 13)
print(result)
```

```text
5
-1
```
If there is no match, the loop finishes and the function returns `-1`.

---

# Binary Search: The Key Idea

**Binary search requires the input to be sorted.**

1. Compare the target with the middle element.
2. If equal, return its index.
3. If the target is larger, continue only in the **right half**.
4. If smaller, continue only in the **left half**.
5. Repeat until found or no possible elements remain.

By discarding about half of the candidates each time, binary search uses **O(log n)** comparisons in the worst case.

---

# Binary Search: Trace for `12` {.shrink}

Search the sorted list `[2, 4, 6, 8, 10, 12, 14, 16, 18, 20]`.

```{=latex}
\begin{center}
\begin{tikzpicture}[x=0.88cm,y=1.0cm,>=Stealth,every node/.style={font=\small}]
\node[anchor=east,font=\scriptsize] at (-.16,0.430) {mid=4: 10};
\draw[thick,fill=blue!7] (0,-0.000) rectangle (0.89,0.820);
\node at (0.445,0.410) {\texttt{2}};
\draw[thick,fill=blue!7] (1,-0.000) rectangle (1.8900000000000001,0.820);
\node at (1.445,0.410) {\texttt{4}};
\draw[thick,fill=blue!7] (2,-0.000) rectangle (2.89,0.820);
\node at (2.445,0.410) {\texttt{6}};
\draw[thick,fill=blue!7] (3,-0.000) rectangle (3.89,0.820);
\node at (3.445,0.410) {\texttt{8}};
\draw[thick,fill=orange!22] (4,-0.000) rectangle (4.89,0.820);
\node at (4.445,0.410) {\texttt{10}};
\draw[thick,fill=blue!7] (5,-0.000) rectangle (5.89,0.820);
\node at (5.445,0.410) {\texttt{12}};
\draw[thick,fill=blue!7] (6,-0.000) rectangle (6.89,0.820);
\node at (6.445,0.410) {\texttt{14}};
\draw[thick,fill=blue!7] (7,-0.000) rectangle (7.89,0.820);
\node at (7.445,0.410) {\texttt{16}};
\draw[thick,fill=blue!7] (8,-0.000) rectangle (8.89,0.820);
\node at (8.445,0.410) {\texttt{18}};
\draw[thick,fill=blue!7] (9,-0.000) rectangle (9.89,0.820);
\node at (9.445,0.410) {\texttt{20}};
\draw[->,thick,gray] (4.500,-0.050) -- (4.500,-0.270);
\node[anchor=east,font=\scriptsize] at (-.16,-0.730) {mid=7: 16};
\draw[thick,fill=blue!7] (0,-1.160) rectangle (0.89,-0.340);
\node at (0.445,-0.750) {\texttt{2}};
\draw[thick,fill=blue!7] (1,-1.160) rectangle (1.8900000000000001,-0.340);
\node at (1.445,-0.750) {\texttt{4}};
\draw[thick,fill=blue!7] (2,-1.160) rectangle (2.89,-0.340);
\node at (2.445,-0.750) {\texttt{6}};
\draw[thick,fill=blue!7] (3,-1.160) rectangle (3.89,-0.340);
\node at (3.445,-0.750) {\texttt{8}};
\draw[thick,fill=blue!7] (4,-1.160) rectangle (4.89,-0.340);
\node at (4.445,-0.750) {\texttt{10}};
\draw[thick,fill=blue!7] (5,-1.160) rectangle (5.89,-0.340);
\node at (5.445,-0.750) {\texttt{12}};
\draw[thick,fill=blue!7] (6,-1.160) rectangle (6.89,-0.340);
\node at (6.445,-0.750) {\texttt{14}};
\draw[thick,fill=orange!22] (7,-1.160) rectangle (7.89,-0.340);
\node at (7.445,-0.750) {\texttt{16}};
\draw[thick,fill=blue!7] (8,-1.160) rectangle (8.89,-0.340);
\node at (8.445,-0.750) {\texttt{18}};
\draw[thick,fill=blue!7] (9,-1.160) rectangle (9.89,-0.340);
\node at (9.445,-0.750) {\texttt{20}};
\draw[->,thick,gray] (4.500,-1.210) -- (4.500,-1.430);
\node[anchor=east,font=\scriptsize] at (-.16,-1.890) {mid=5: 12};
\draw[thick,fill=blue!7] (0,-2.320) rectangle (0.89,-1.500);
\node at (0.445,-1.910) {\texttt{2}};
\draw[thick,fill=blue!7] (1,-2.320) rectangle (1.8900000000000001,-1.500);
\node at (1.445,-1.910) {\texttt{4}};
\draw[thick,fill=blue!7] (2,-2.320) rectangle (2.89,-1.500);
\node at (2.445,-1.910) {\texttt{6}};
\draw[thick,fill=blue!7] (3,-2.320) rectangle (3.89,-1.500);
\node at (3.445,-1.910) {\texttt{8}};
\draw[thick,fill=blue!7] (4,-2.320) rectangle (4.89,-1.500);
\node at (4.445,-1.910) {\texttt{10}};
\draw[thick,fill=orange!22] (5,-2.320) rectangle (5.89,-1.500);
\node at (5.445,-1.910) {\texttt{12}};
\draw[thick,fill=blue!7] (6,-2.320) rectangle (6.89,-1.500);
\node at (6.445,-1.910) {\texttt{14}};
\draw[thick,fill=blue!7] (7,-2.320) rectangle (7.89,-1.500);
\node at (7.445,-1.910) {\texttt{16}};
\draw[thick,fill=blue!7] (8,-2.320) rectangle (8.89,-1.500);
\node at (8.445,-1.910) {\texttt{18}};
\draw[thick,fill=blue!7] (9,-2.320) rectangle (9.89,-1.500);
\node at (9.445,-1.910) {\texttt{20}};
\end{tikzpicture}
\end{center}
```
- Compare with 10: `12 > 10`, so set `left = 5`.
- Compare with 16: `12 < 16`, so set `right = 6`.
- Compare with 12: found at index **5**.

The initial `left` and `right` are **0** and **9**.

---

# Implementing Binary Search {.shrink}

```python
def binary_search(arr, target):
    left = 0
    right = len(arr) - 1
    while left <= right:
        mid = (left + right) // 2
        if arr[mid] == target:
            return mid
        elif arr[mid] < target:
            left = mid + 1
        else:
            right = mid - 1
    return -1

arr = [2, 4, 6, 8, 10, 12, 14, 16, 18, 20]
print(binary_search(arr, 12))  # 5
print(binary_search(arr, 13))  # -1
```

---

# Binary Search: Why the Bounds Change

Maintain an inclusive candidate interval from `left` to `right`.

- `mid = (left + right) // 2`: index of its middle element.
- If `arr[mid] < target`, indices up to `mid` are too small: set `left = mid + 1`.
- If `arr[mid] > target`, indices from `mid` onward are too large: set `right = mid - 1`.
- If `left > right`, no candidates remain: return `-1`.

**Common error:** Use `while left <= right`, not `while left < right`; the final single candidate must also be checked.

---

# What Happens for a Missing Target?

Searching for `13` in the same sorted list:

| Step | `left` | `right` | `mid` | `arr[mid]` | Decision |
|:--:|:--:|:--:|:--:|:--:|:--|
| 1 | 0 | 9 | 4 | 10 | Move `left` to 5 |
| 2 | 5 | 9 | 7 | 16 | Move `right` to 6 |
| 3 | 5 | 6 | 5 | 12 | Move `left` to 6 |
| 4 | 6 | 6 | 6 | 14 | Move `right` to 5 |

Now `left = 6` and `right = 5`: the search fails and returns `-1`.

---

# Linear vs. Binary Search

| Property | Linear search | Binary search |
|:--|:--|:--|
| Sorted list required? | No | **Yes** |
| Strategy | Check elements one by one | Halve candidate range |
| Worst-case comparisons | O(n) | O(log n) |
| Easy to implement? | Yes | Slightly more complex |

**Trade-off:** Binary search is faster *once the data is sorted*, but sorting unsorted data first also takes time.

If only one search is needed, sorting may not be worthwhile.

---

# Class Example: `SearchAlgorithms` {.shrink}

A class can store the list and offer both search methods.

```python
class SearchAlgorithms:
    def __init__(self, data):
        self.data = data

    def linear_search(self, target):
        """Return the index of target, or -1."""
        for index, value in enumerate(self.data):
            if value == target:
                return index
        return -1
```
- `enumerate(self.data)` produces index–value pairs.
- The method returns the first matching index, or `-1`.

---

# Class Example: Binary Search Method {.shrink}

Continue the definition of `SearchAlgorithms`:

```python
def binary_search(self, target):
    """Search a sorted list for target."""
    self.data.sort()  # Sort before searching.
    left, right = 0, len(self.data) - 1

    while left <= right:
        mid = (left + right) // 2
        if self.data[mid] == target:
            return mid
        elif self.data[mid] < target:
            left = mid + 1
        else:
            right = mid - 1

    return -1
```
**Important:** `self.data.sort()` modifies the stored list; its indices can therefore change before the search.

---

# Class Example: Printing Search Data {.shrink}

Complete the class with `__str__()`:

```python
def __str__(self):
    return "Data: " + str(self.data)
```
Run both search methods:

```python
data = [34, 7, 23, 32, 5, 62]
search_algorithms = SearchAlgorithms(data)
target = 23
print(f"Linear search for {target}: "
      f"{search_algorithms.linear_search(target)}")
print(f"Binary search for {target}: "
      f"{search_algorithms.binary_search(target)}")
print(search_algorithms)
```

---

# Class Example: Output and Explanation

```text
Linear search for 23: 2
Binary search for 23: 2
Data: [5, 7, 23, 32, 34, 62]
```
- `__init__()` stores the list under `self.data`.
- `linear_search()` compares the elements in their **original order**.
- `binary_search()` sorts the list, then narrows the search range by comparing with `mid`.
- `__str__()` returns a readable representation of the stored list.
- The same index (`2`) happens to be returned in both cases here; in general the indices **can differ** after sorting.

Why did the printed list change from its original order?

---

# Built-in Search: `index()` and Membership {.shrink}

Python already supports finding elements in lists:

```python
my_list = [1, 3, 5, 7, 9]
index = my_list.index(5)
print(index)  # 2

if 3 in my_list:
    print("3 is in my_list.")

if 10 not in my_list:
    print("10 is not in my_list.")
```

```text
2
3 is in my_list.
10 is not in my_list.
```

`index()` returns the first matching position; unlike our search functions, it raises `ValueError` if the element is absent.

---

# Practice: Which Algorithm?

1. You need to find an ID in an **unsorted** list: linear or binary search?
2. You repeatedly search a **large, sorted** list: linear or binary search?
3. You need to arrange a list that is **almost sorted**: which of the three elementary sorts is promising?
4. You need a sorted **copy** while preserving the input order: `sort()` or `sorted()`?
5. You want to stop bubble sort as soon as no changes occur: what should you track?

For `[4, 1, 3, 2]`, write the list after each pass of **selection sort**.

---

# Review: Sort and Search

- **Sorting** organizes values; **searching** locates values.
- **Selection sort:** select the smallest remaining element and swap.
- **Insertion sort:** shift larger elements to insert each key.
- **Bubble sort:** compare adjacent elements; sorted values accumulate at the right.
- Python's `sort()` changes the list; `sorted()` returns a new list.
- **Linear search** works on unsorted data; **binary search** requires sorted data and halves the candidate range.
- Search functions can return an index or `-1`; `list.index()` raises `ValueError` when no value is found.

