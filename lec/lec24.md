---
subtitle: "- Lec 24: NumPy"
slide-level: 1
header-includes:
  - \usepackage{tikz}
  - \usetikzlibrary{arrows.meta,positioning,calc,matrix}
---

# Numerical Computing with NumPy

### From Python lists to numerical arrays

So far, we have used lists to organize numbers. What if we want to do the **same calculation to thousands of numbers**?

- Represent numbers as vectors and matrices.
- Create and modify multi-dimensional arrays.
- Perform element-wise arithmetic and statistical calculations.
- Multiply matrices to solve a real data-processing problem.

---

# What Is NumPy?

**NumPy** is a widely used Python library for numerical and scientific computing.

- Its central data structure is the **N-dimensional array** (`ndarray`).
- It provides functions for array creation, mathematical operations, statistics, and matrix computations.
- Array operations can process many values without writing an explicit Python loop.
- NumPy is used in scientific computing, data analysis, and machine learning.

Website: <https://numpy.org/>

```python
import numpy as np
```

- `np` is a conventional short name for the `numpy` module.
- If it is not installed, run `python -m pip install numpy` in a terminal.

---

# First Look: A NumPy Array {.shrink}

```python
import numpy as np

arr = np.array([[1, 2, 3],
                [4, 5, 6],
                [7, 8, 9]])

print(arr)
print("Minimum:", np.min(arr))
print("Maximum:", np.max(arr))
print("Sum:", np.sum(arr))
print("Mean:", np.mean(arr))
```

```text
[[1 2 3]
 [4 5 6]
 [7 8 9]]
Minimum: 1
Maximum: 9
Sum: 45
Mean: 5.0
```

- Unlike a list, NumPy prints the array without commas between elements.
- The array above has **3 rows and 3 columns**.

---

# Scalar, Vector, and Matrix

- **Scalar:** one numerical value (e.g., `5`, `3.14`, or a complex number).
- **Vector:** an ordered collection of numbers; in mathematics it can represent magnitude and direction.
- **Matrix:** numbers arranged in **rows and columns**; each position contains a scalar.

```{=latex}
\begin{center}
\begin{tikzpicture}[every node/.style={font=\small},x=1cm,y=1cm]
\node[font=\bfseries] at (1,2.0) {Scalar};
\draw[thick,fill=blue!12] (.55,.75) rectangle (1.45,1.45);
\node at (1,1.1) {5};
\node[font=\bfseries] at (4.1,2.0) {Vector};
\foreach \i/\v in {0/1,1/2,2/3}{\draw[thick,fill=teal!12] (3.0+\i*.78,.75) rectangle (3.78+\i*.78,1.45);\node at (3.39+\i*.78,1.1) {\v};}
\node[font=\bfseries] at (8.8,2.0) {Matrix};
\foreach \r in {0,1}{\foreach \c in {0,1,2}{\draw[thick,fill=orange!13] (7.55+\c*.80,.6+\r*.6) rectangle (8.35+\c*.80,1.2+\r*.6);}}
\foreach \x/\y/\v in {7.95/1.50/1,8.75/1.50/2,9.55/1.50/3,7.95/.90/4,8.75/.90/5,9.55/.90/6}{\node at (\x,\y) {\v};}
\end{tikzpicture}
\end{center}
```

---

# Scalars, Vectors, and Matrices in Python {.shrink}

```python
import numpy as np

# Scalar: an ordinary Python number
x = 5
y = 3.14

# Vector: a one-dimensional NumPy array
v = np.array([1, 2, 3])

# Matrix: a two-dimensional NumPy array
m = np.array([[1, 2],
              [3, 4]])

print(v.shape)  # (3,)
print(m.shape)  # (2, 2)
```

- The arguments to `np.array()` can be ordinary **lists or tuples**.
- Nested lists are a convenient way to specify a matrix.
- `shape` tells us the size along each dimension.

---

# Python Lists: Strengths and Limitations

**Strengths**

- Can hold values of different types (e.g., numbers and strings).
- Can grow and shrink as elements are added or removed.
- Support useful built-in methods such as `append()`, `pop()`, and `sort()`.

**Limitations for numerical computing**

- Arithmetic on every element often requires a Python loop or comprehension.
- Lists store references to Python objects, which requires additional memory.
- Large numerical calculations may be slower than operations on NumPy arrays.

```python
numbers = [1, 2, 3]
squares = [x * x for x in numbers]
```

---

# NumPy Arrays: Strengths and Tradeoffs

**Strengths**

- Efficient numerical operations using optimized compiled code.
- Typically compact storage for numerical values of the same type.
- Multi-dimensional arrays and a rich set of mathematical functions.
- **Vectorized operations:** process an entire array using one expression.

**Tradeoffs**

- Elements of a regular array share a common `dtype` (data type).
- Array sizes are not dynamically extended as Python lists are; resizing commonly creates a new array.
- NumPy prioritizes numerical and array operations rather than general-purpose list manipulation.

**Rule of thumb:** lists are flexible containers; NumPy arrays are designed for numerical data.

---

# Behind the Scenes: Lists vs. NumPy Arrays {.shrink}

A simplified picture of how each structure stores numbers (the list diagram shows its first four entries):

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,every node/.style={font=\scriptsize}]
\node[font=\small\bfseries] at (2.1,2.4) {NumPy array};
\draw[thick,rounded corners,fill=blue!9] (.1,.45) rectangle (2.05,1.95);
\node at (1.07,1.58) {metadata};\node at (1.07,1.15) {shape, dtype};\node at (1.07,.71) {data location};
\foreach \i in {0,...,7}{\draw[fill=blue!18] (2.85+\i*.48,.92) rectangle (3.33+\i*.48,1.42);\pgfmathtruncatemacro{\v}{\i+1}\node at (3.09+\i*.48,1.17) {\v};}
\draw[->,thick] (2.05,1.05)--(2.81,1.17);
\node at (4.75,.55) {compact numerical values};
\node[font=\small\bfseries] at (2.1,-.10) {Python list};
\draw[thick,rounded corners,fill=orange!12] (.1,-2.0) rectangle (2.05,-.43);
\node at (1.07,-.82) {length / metadata};\node at (1.07,-1.51) {references};
\foreach \i in {0,...,3}{\draw[fill=orange!16] (2.65+\i*.89,-1.03) rectangle (3.37+\i*.89,-.63);\draw[fill=gray!10] (2.65+\i*.89,-1.94) rectangle (3.37+\i*.89,-1.44);\node at (3.01+\i*.89,-1.69) {\pgfmathparse{int(\i+1)}\pgfmathresult};\draw[->] (3.01+\i*.89,-1.03)--(3.01+\i*.89,-1.43);}
\draw[->,thick] (2.05,-1.34)--(2.62,-.81);
\node at (7.8,-1.3) {Each element refers};\node at (7.8,-1.72) {to a Python object};
\end{tikzpicture}
\end{center}
```

- Actual layouts are more complicated; NumPy arrays can also be **views** into existing data.
- The key contrast is packed numerical values versus references to individual Python objects.

---

# Example: BMI with Python Lists

Body mass index (BMI) is calculated as **weight / height squared**.

```python
height = [1.65, 1.70, 1.75, 1.80]  # meters
weight = [60.50, 65.75, 70.33, 75.50]  # kg

bmi_list = weight / height ** 2
print(bmi_list)
```

**This raises an error:**

```text
TypeError: unsupported operand type(s) for ** or pow():
'list' and 'int'
```

- Python lists do not perform element-wise exponentiation or division.
- We could write a loop, but NumPy provides a more direct solution.

---

# Example: BMI with NumPy Arrays

```python
import numpy as np

height = [1.65, 1.70, 1.75, 1.80]
weight = [60.50, 65.75, 70.33, 75.50]

np_height = np.array(height)
np_weight = np.array(weight)

bmi = np_weight / np_height ** 2
print(bmi)
```

```text
[22.22222222 22.75086505 22.96489796 23.30246914]
```

- `np_height ** 2` squares **each element**.
- `/` divides corresponding elements of the two arrays.
- Both arrays have four elements, so each BMI has a matching height and weight.

---

# Common NumPy Functions: Array Preparation {.shrink}

| Function | Purpose |
|:--|:--|
| `np.array(data)` | Convert a list/tuple into an array |
| `np.zeros(shape)` | Create an array filled with zeros |
| `np.ones(shape)` | Create an array filled with ones |
| `np.arange(start, stop, step)` | Create regularly spaced values, excluding `stop` |
| `np.linspace(start, stop, num)` | Create `num` evenly spaced values, including `stop` by default |
| `np.reshape(a, shape)` | Return an array with a different shape |
| `np.transpose(a)` | Rearrange axes; transpose a matrix |
| `np.concatenate(arrays, axis=0)` | Join arrays along an axis |

The functions above **create or rearrange arrays**; they do not require us to write loops.

---

# Common NumPy Functions: Calculations

| Function | Purpose |
|:--|:--|
| `np.sum(a, axis=...)` | Sum values |
| `np.mean(a, axis=...)` | Compute the arithmetic mean |
| `np.max(a, axis=...)` | Find the maximum value |
| `np.min(a, axis=...)` | Find the minimum value |
| `np.matmul(a, b)` | Perform matrix multiplication |
| `np.sort(a, axis=...)` | Return sorted values |
| `np.argmax(a, axis=...)` | Find index/position of a maximum value |
| `np.argmin(a, axis=...)` | Find index/position of a minimum value |

- For a one-dimensional array, `argmax()` and `argmin()` return one index.
- For a two-dimensional array, `axis` specifies which direction to process.

---

# Creating and Initializing Arrays {.shrink}

```python
import numpy as np

zeros_arr = np.zeros((3, 3))
ones_arr = np.ones((2, 4))
random_arr = np.random.randint(0, 10, size=(2, 3))

print("zeros_arr:\n", zeros_arr)
print("ones_arr:\n", ones_arr)
print("random_arr:\n", random_arr)
```

```text
zeros_arr:                 ones_arr:
[[0. 0. 0.]               [[1. 1. 1. 1.]
 [0. 0. 0.]                [1. 1. 1. 1.]]
 [0. 0. 0.]]
```

- The shape tuple gives `(rows, columns)` for these two-dimensional arrays.
- `randint(0, 10, ...)` produces random integers from **0 through 9**.
- The random array changes across runs; a sample result is `[[9, 0, 8], [6, 6, 5]]`.

---

# Generating Regularly Spaced Values

```python
print(np.arange(1, 10, 2))
print(np.linspace(0, 1, 5))
```

```text
[1 3 5 7 9]
[0.   0.25 0.5  0.75 1.  ]
```

- `arange(start, stop, step)` is similar to `range()` but returns an array.
- `linspace(start, stop, num)` specifies the **number of values**, not the step.
- `np.arange(10)` creates `[0, 1, ..., 9]`.

**Question:** What is different about the meaning of `2` in `arange(0, 10, 2)` and `linspace(0, 10, 2)`?

---

# Reshaping and Transposing Arrays {.shrink}

```python
arr = np.arange(1, 7)
matrix = np.reshape(arr, (2, 3))

print(matrix)
print(np.transpose(matrix))
```

```text
[[1 2 3]
 [4 5 6]]

[[1 4]
 [2 5]
 [3 6]]
```

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,every node/.style={font=\scriptsize}]
\node at (1.3,1.5) {1D: 6 values};
\foreach \i in {0,...,5}{\draw[fill=blue!12] (.1+\i*.45,.5) rectangle (.55+\i*.45,1.0);\pgfmathtruncatemacro{\v}{\i+1}\node at (.325+\i*.45,.75) {\v};}
\draw[->,thick] (3.25,.78)--(4.2,.78) node[midway,above] {reshape};
\node at (5.3,1.5) {2 $\times$ 3};
\foreach \r in {0,1}{\foreach \c in {0,1,2}{\draw[fill=orange!12] (4.4+\c*.56,.35+\r*.56) rectangle (4.96+\c*.56,.91+\r*.56);\pgfmathtruncatemacro{\v}{(1-\r)*3+\c+1}\node at (4.68+\c*.56,.63+\r*.56) {\v};}}
\draw[->,thick] (6.5,.78)--(7.5,.78) node[midway,above] {transpose};
\node at (8.7,1.9) {3 $\times$ 2};
\foreach \r in {0,1,2}{\foreach \c in {0,1}{\draw[fill=teal!10] (8.0+\c*.56,.1+\r*.56) rectangle (8.56+\c*.56,.66+\r*.56);\pgfmathtruncatemacro{\v}{\c*3+(2-\r)+1}\node at (8.28+\c*.56,.38+\r*.56) {\v};}}
\end{tikzpicture}
\end{center}
```

- `reshape` needs the **same total number of elements**.

---

# Joining Arrays with `concatenate()`

```python
a = np.array([[1, 2], [3, 4]])
b = np.array([[5, 6], [7, 8]])

print(np.concatenate((a, b), axis=0))
print(np.concatenate((a, b), axis=1))
```

```text
[[1 2]       [[1 2 5 6]
 [3 4]        [3 4 7 8]]
 [5 6]
 [7 8]]
```

- `axis=0`: combine by adding **rows**.
- `axis=1`: combine by adding **columns**.
- Except on the joining axis, dimensions must match.

---

# Element-Wise Array Arithmetic

```python
arr1 = np.array([1, 2, 3])
arr2 = np.array([4, 5, 6])

print(arr1 + arr2)
print(arr1 * arr2)
print(np.multiply(arr1, arr2))
```

```text
[5 7 9]
[ 4 10 18]
[ 4 10 18]
```

- `+` adds corresponding values.
- `*` and `np.multiply()` multiply corresponding values.
- For compatible array shapes, NumPy applies these operations **element by element**.

---

# Dot Product of Two Vectors

For two one-dimensional arrays, `np.dot()` computes the **sum of matching products**.

```python
arr1 = np.array([1, 2, 3])
arr2 = np.array([4, 5, 6])

print(np.dot(arr1, arr2))  # 32
```

$$
  1\times4 + 2\times5 + 3\times6 = 32
$$

- The dot product returns **one number**, not an array of three numbers.
- Compare with `arr1 * arr2`, whose result is `[4, 10, 18]`.

---

# Transposing a Matrix {.shrink}

To **transpose** a matrix, exchange its rows and columns.

```python
arr = np.array([[1, 2],
                [3, 4]])

print(arr.T)
# Equivalent to np.transpose(arr)
```

```text
[[1 3]
 [2 4]]
```

$$
\begin{bmatrix}1 & 2\\3 & 4\end{bmatrix}^{T}
=
\begin{bmatrix}1 & 3\\2 & 4\end{bmatrix}
$$

- The transposed shape is `(columns, rows)` for a two-dimensional matrix.
- `.T` is a convenient attribute for transposition.

---

# Element-Wise vs. Matrix Multiplication

```python
A = np.array([[1, 2], [3, 4]])
B = np.array([[5, 6], [7, 8]])

print(A * B)
print(np.dot(A, B))   # same as np.matmul(A, B) here
```

```text
[[ 5 12]      [[19 22]
 [21 32]]      [43 50]]
```

- `A * B` multiplies corresponding cells: e.g., `2 * 6 = 12`.
- `np.dot(A, B)` **combines rows of A with columns of B**.

$$
(AB)_{1,1}=1\times5+2\times7=19
$$

---

# One-Dimensional vs. Two-Dimensional Arrays

```python
one_d = np.array([10, 20, 30])
two_d = np.array([[1, 2, 3, 4],
                  [5, 6, 7, 8],
                  [9, 10, 11, 12]])
```

```{=latex}
\begin{center}
\begin{tikzpicture}[every node/.style={font=\scriptsize},>=Stealth]
\node[anchor=east] at (1.05,1.5) {1D};
\foreach \c/\v in {0/10,1/20,2/30}{\draw[fill=blue!14] (1.2+\c*.7,1.18) rectangle (1.9+\c*.7,1.82);\node at (1.55+\c*.7,1.5) {\v};}
\node[anchor=east] at (1.05,.05) {2D};
\foreach \r in {0,1,2}{\foreach \c in {0,1,2,3}{\draw[fill=teal!12] (1.2+\c*.76,.2-\r*.65) rectangle (1.96+\c*.76,.85-\r*.65);\pgfmathtruncatemacro{\v}{\r*4+\c+1}\node at (1.58+\c*.76,.525-\r*.65) {\v};}}
\foreach \r in {0,1,2}{\node[anchor=east] at (1.08,.525-\r*.65) {\texttt{row \r}};}
\end{tikzpicture}
\end{center}
```

- A two-dimensional array uses **two indices**: `[row, column]`.
- Counting indices starts at **0** in both dimensions.

---

# Indexing and Slicing a 2D Array

```python
arr = np.array([[1, 2, 3, 4],
                [5, 6, 7, 8],
                [9, 10, 11, 12]])

print(arr[1, 2])       # 7
print(arr[0, :])       # [1 2 3 4]
print(arr[:, 2])       # [ 3  7 11]
print(arr[1:3, 1:4])
```

```text
[[ 6  7  8]
 [10 11 12]]
```

- `:` selects every index on that axis.
- `1:3` selects rows `1` and `2` (**not** row `3`).
- `1:4` selects columns `1`, `2`, and `3`.

---

# Visualizing a Two-Dimensional Slice

`arr[1:3, 1:4]` selects the **bottom two rows** and **rightmost three columns**.

```{=latex}
\begin{center}
\begin{tikzpicture}[every node/.style={font=\small}]
\foreach \r in {0,1,2}{\foreach \c in {0,1,2,3}{
  \pgfmathtruncatemacro{\v}{\r*4+\c+1}
  \ifnum\r>0
    \ifnum\c>0 \draw[fill=orange!26,thick] (1+\c*1.05,2-\r*.75) rectangle (2.05+\c*1.05,2.75-\r*.75);
    \else \draw[fill=blue!7] (1+\c*1.05,2-\r*.75) rectangle (2.05+\c*1.05,2.75-\r*.75);\fi
  \else \draw[fill=blue!7] (1+\c*1.05,2-\r*.75) rectangle (2.05+\c*1.05,2.75-\r*.75);\fi
  \node at (1.525+\c*1.05,2.375-\r*.75) {\v};
}}
\foreach \c in {0,1,2,3}{\node at (1.525+\c*1.05,3.03) {\texttt{\c}};}
\foreach \r in {0,1,2}{\node at (.72,2.375-\r*.75) {\texttt{\r}};}
\node[anchor=west] at (6,1.8) {\texttt{arr[1:3, 1:4]}};
\node[anchor=west] at (6,1.2) {$=\begin{bmatrix}6&7&8\\10&11&12\end{bmatrix}$};
\end{tikzpicture}
\end{center}
```

**Remember:** row index first; column index second.

---

# Summarizing a Matrix

```python
arr = np.array([[1, 2, 3],
                [4, 5, 6],
                [7, 8, 9]])

print(np.min(arr))     # 1
print(np.max(arr))     # 9
print(np.sum(arr))     # 45
print(np.mean(arr))    # 5.0
```

These functions inspect **every element** by default.

- What if we want one sum for **each row**?
- What if we want one mean for **each column**?

Use the optional `axis` argument.

---

# Understanding `axis=0` and `axis=1`

```python
print(np.sum(arr, axis=0))   # [12 15 18]
print(np.sum(arr, axis=1))   # [ 6 15 24]
print(np.mean(arr, axis=0))  # [4. 5. 6.]
```

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,every node/.style={font=\scriptsize}]
\foreach \r in {0,1,2}{\foreach \c in {0,1,2}{\draw[fill=blue!8] (1+\c*.67,1.2-\r*.57) rectangle (1.67+\c*.67,1.77-\r*.57);\pgfmathtruncatemacro{\v}{\r*3+\c+1}\node at (1.335+\c*.67,1.485-\r*.57) {\v};}}
\foreach \c/\v in {0/12,1/15,2/18}{\draw[->,very thick,teal] (1.335+\c*.67,-.52)--(1.335+\c*.67,-1.10);\node[teal] at (1.335+\c*.67,-1.35) {\v};}
\node[teal,anchor=west] at (3.5,-1.08) {\texttt{axis=0}: one result per column};
\foreach \r/\v in {0/6,1/15,2/24}{\draw[->,very thick,orange!85!black] (3.2,1.485-\r*.57)--(3.8,1.485-\r*.57);\node[orange!85!black] at (4.1,1.485-\r*.57) {\v};}
\node[orange!85!black,anchor=west] at (5,1.1) {\texttt{axis=1}:};
\node[orange!85!black,anchor=west] at (5,.68) {one result per row};
\end{tikzpicture}
\end{center}
```

- `axis=0`: combine values **down the rows** (for each column).
- `axis=1`: combine values **across the columns** (for each row).

---

# Additional Statistics and Cumulative Sum

```python
print(np.std(arr))      # standard deviation
print(np.var(arr))      # variance
print(np.median(arr))   # median
print(np.cumsum(arr))   # cumulative sum
```

For `arr = [[1, 2, 3], [4, 5, 6], [7, 8, 9]]`:

```text
2.581988897471611
6.666666666666667
5.0
[ 1  3  6 10 15 21 28 36 45]
```

- Standard deviation describes how spread out the numbers are.
- Variance is the squared standard deviation (with NumPy's default settings).
- `cumsum()` keeps a **running total**, following flattened array order by default.

---

# Sorting Values and Finding Their Indices

```python
values = np.array([34, 12, 90, 25])

print(np.sort(values))       # [12 25 34 90]
print(np.argmax(values))     # 2
print(np.argmin(values))     # 1
```

- `sort()` returns values in ascending order by default.
- `argmax()` returns the **index** of the largest value (`90` is at index `2`).
- `argmin()` returns the **index** of the smallest value (`12` is at index `1`).
- With multiple dimensions, `axis` can control which direction is sorted or searched.

---

# Case Study: Korean Birth Rates (2011--2022)

The original example provides the following annual birth-rate data:

```python
birth_rates = np.array([
    1.24, 1.30, 1.19, 1.21, 1.24, 1.17,
    1.05, 0.98, 0.92, 0.84, 0.81, 0.78
])

mean = np.mean(birth_rates)
median = np.median(birth_rates)
max_value = np.max(birth_rates)
min_value = np.min(birth_rates)
std_dev = np.std(birth_rates)
variance = np.var(birth_rates)
```

- Each value corresponds to one year, in chronological order.
- All six calculations operate on the same NumPy array.

---

# Birth-Rate Statistics: Output

```python
print("Mean:", mean)
print("Median:", median)
print("Maximum:", max_value)
print("Minimum:", min_value)
print("Standard deviation:", std_dev)
print("Variance:", variance)
```

```text
Mean: 1.0608333333333333
Median: 1.1099999999999999
Maximum: 1.3
Minimum: 0.78
Standard deviation: 0.18011377577026755
Variance: 0.03244097222222222
```

- NumPy's default `std()` and `var()` divide by **N** (population convention).
- Notice that the **mean is below the median** in these data.

---

# A Stack Using a NumPy Array {.shrink}

Recall the **stack** data structure: the most recently pushed item is popped first (**LIFO**).

```python
import numpy as np

class Stack:
    def __init__(self, size):
        self.size = size
        self.stack = np.empty(size, dtype=object)
        self.top = -1

    def is_empty(self):
        return self.top == -1

    def is_full(self):
        return self.top == self.size - 1
```

- `np.empty(size, dtype=object)` reserves slots without initializing their values.
- `top` tracks the index of the current top element; `-1` means empty.

---

# Stack: Adding an Element (`push`) {.shrink}

Continue the `Stack` class from the previous slide:

```python
    def push(self, element):
        if self.is_full():
            print("Stack is full. Cannot push element.")
        else:
            self.top += 1
            self.stack[self.top] = element
```

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,every node/.style={font=\scriptsize}]
\foreach \i/\v in {0/10,1/20,2/30,3/40,4/empty}{\draw[thick,fill=blue!10] (1+\i*1.17,.25) rectangle (2.17+\i*1.17,.85);\node at (1.585+\i*1.17,.55) {\v};\node at (1.585+\i*1.17,.06) {\i};}
\draw[->,very thick,orange!85!black] (5.10,1.65)--(5.10,.93);
\node[orange!85!black] at (5.10,1.95) {\texttt{top = 3}};
\end{tikzpicture}
\end{center}
```

- A push increments `top` **before** storing the new value.
- Full condition: the final valid index is `size - 1`.

---

# Stack: Removing or Reading the Top {.shrink}

Continue the same class:

```python
    def pop(self):
        if self.is_empty():
            print("Stack is empty. Cannot pop element.")
        else:
            element = self.stack[self.top]
            self.stack[self.top] = None
            self.top -= 1
            return element

    def peek(self):
        if self.is_empty():
            print("Stack is empty.")
        else:
            return self.stack[self.top]
```

- `pop()` removes **and returns** the top value.
- `peek()` returns the top value **without removing it**.
- `None` marks an unused slot after a pop.

---

# Stack: Putting the Methods Together {.shrink}

```python
stack = Stack(5)

stack.push(10)
stack.push(20)
stack.push(30)
stack.push(40)

popped_element = stack.pop()
print("Popped element:", popped_element)

top_element = stack.peek()
print("Top element:", top_element)
```

```text
Popped element: 40
Top element: 30
```

- Four pushes make `top == 3`; one pop changes it to `2`.
- This example revisits **classes**, **instance attributes**, and **methods** using a NumPy array.

---

# Bubble Sort on a NumPy Array {.shrink}

We can use the bubble-sort algorithm from our sorting lecture on a NumPy array, too.

```python
import numpy as np

def bubble_sort(arr):
    n = len(arr)
    for i in range(n - 1):
        for j in range(n - i - 1):
            if arr[j] > arr[j + 1]:
                arr[j], arr[j + 1] = arr[j + 1], arr[j]

arr = np.array([64, 34, 25, 12, 22, 11, 90])
bubble_sort(arr)
print("Sorted array:", arr)
```

```text
Sorted array: [11 12 22 25 34 64 90]
```

- Array element access and assignment work much like list indexing.
- For everyday use, NumPy also provides `np.sort(arr)`.

---

# Adding Matrices

**Matrix addition** adds elements at the **same row and column**.

$$
A=\begin{bmatrix}1&2\\3&4\end{bmatrix},\quad
B=\begin{bmatrix}2&3\\4&5\end{bmatrix}
$$

$$
A+B=\begin{bmatrix}1+2&2+3\\3+4&4+5\end{bmatrix}
=\begin{bmatrix}3&5\\7&9\end{bmatrix}
$$

```python
print(np.array([[1, 2], [3, 4]]) +
      np.array([[2, 3], [4, 5]]))
```

- The matrices must have the same shape for this element-wise example.
- This differs from **matrix multiplication**, which follows different rules.

---

# Matrix Addition: A 3-by-3 Example

```python
array1 = np.array([[1, 2, 3],
                   [4, 5, 6],
                   [7, 8, 9]])
array2 = np.array([[10, 11, 12],
                   [13, 14, 15],
                   [16, 17, 18]])

array_sum = array1 + array2
print(array_sum)
```

```text
[[11 13 15]
 [17 19 21]
 [23 25 27]]
```

- Each element in `array_sum` is the sum of the elements in the same position.
- For example, `array_sum[2, 1] == 8 + 17 == 25`.

---

# Matrix Multiplication: Shape Rule

For matrices to be multiplied, the **inner dimensions** must match.

$$
(m\times n)\;\cdot\;(n\times r)\;=\;(m\times r)
$$

```{=latex}
\begin{center}
\begin{tikzpicture}[>=Stealth,every node/.style={font=\small}]
\draw[thick,fill=blue!15] (0,.1) rectangle (2.15,2.45);
\node at (1.075,1.27) {$A$};\node at (1.075,-.25) {$m\times n$};
\node at (2.55,1.27) {$\cdot$};
\draw[thick,fill=orange!18] (3,0.5) rectangle (5.55,2.0);
\node at (4.275,1.27) {$B$};\node at (4.275,-.25) {$n\times r$};
\node at (5.95,1.27) {$=$};
\draw[thick,fill=teal!17] (6.4,.1) rectangle (8.0,2.45);
\node at (7.2,1.27) {$AB$};\node at (7.2,-.25) {$m\times r$};
\draw[very thick,red!80!black,<->] (2.15,2.7)--(5.55,2.7);
\node[red!80!black,above] at (3.85,2.74) {the two $n$ dimensions must match};
\end{tikzpicture}
\end{center}
```

- `np.matmul(A, B)` performs matrix multiplication.
- A `(4, 3)` matrix times a `(3, 2)` matrix produces a `(4, 2)` matrix.

---

# How One Product Element Is Computed {.shrink}

Take a row of the first matrix and a column of the second matrix.

$$
A=\begin{bmatrix}1&2&3\\4&5&6\end{bmatrix},\qquad
B=\begin{bmatrix}7&8\\9&1\\2&3\end{bmatrix}
$$

Top-left element:

$$
1\times 7 + 2\times 9 + 3\times 2 = 31
$$

Top-right element:

$$
1\times 8 + 2\times 1 + 3\times 3 = 19
$$

In general, for output cell `(i, j)`:

$$
(AB)_{ij}=\sum_{k=1}^{n} A_{ik} B_{kj}
$$

---

# Matrix Multiplication: A 2-by-3 Example

```python
A = np.array([[1, 2, 3],
              [4, 5, 6]])
B = np.array([[7, 8],
              [9, 1],
              [2, 3]])

result = np.matmul(A, B)
print(result)
```

```text
[[31 19]
 [85 55]]
```

- For example, `result[1, 0] = 4*7 + 5*9 + 6*2 = 85`.
- `np.dot(A, B)` produces the same result for these 2D arrays.

---

# Case Study: Weighted Student Scores

A school has two special programs: an **Honors Program** and a **Math Program**.

Every student has scores in Korean, Math, and English. Each program weights the subjects differently.

| Student | Korean | Math | English |
|:--|--:|--:|--:|
| Kim | 80 | 90 | 60 |
| Lee | 75 | 80 | 90 |
| Park | 90 | 95 | 65 |
| Choi | 99 | 70 | 70 |

| Subject | Honors | Math Program |
|:--|--:|--:|
| Korean | 3 | 1 |
| Math | 3 | 8 |
| English | 4 | 1 |

Each weighted total is the **sum of (score $\times$ weight)** for the three subjects.

---

# Weighted Scores as Matrix Multiplication

$$
\underbrace{\begin{bmatrix}
80&90&60\\75&80&90\\90&95&65\\99&70&70
\end{bmatrix}}_{\text{Student scores }(4\times3)}
\quad
\underbrace{\begin{bmatrix}3&1\\3&8\\4&1\end{bmatrix}}_{\text{Program weights }(3\times2)}
$$

- **Kim's Honors total:** `80*3 + 90*3 + 60*4 = 750`.
- **Kim's Math Program total:** `80*1 + 90*8 + 60*1 = 860`.
- We repeat the same kind of calculation for **four students** and **two programs**.

$$
\text{Result}=\begin{bmatrix}750&860\\825&805\\815&915\\787&729\end{bmatrix}
$$

---

# Weighted Scores with `np.matmul()`

```python
import numpy as np

scores = np.array([[80, 90, 60],
                   [75, 80, 90],
                   [90, 95, 65],
                   [99, 70, 70]])

weightings = np.array([[3, 1],
                       [3, 8],
                       [4, 1]])

result = np.matmul(scores, weightings)

for i, student_result in enumerate(result):
    print(f"Student {i + 1}: {student_result}")
```

---

# Weighted Scores: Interpreting the Result

```text
Student 1: [750 860]
Student 2: [825 805]
Student 3: [815 915]
Student 4: [787 729]
```

```{=latex}
\begin{center}
\begin{tikzpicture}[every node/.style={font=\scriptsize},x=1cm,y=1cm]
\node[font=\bfseries] at (3.0,1.75) {Result: 4 rows $\times$ 2 columns};
\foreach \r in {0,1,2,3}{\foreach \c in {0,1}{\draw[fill=teal!12] (2.0+\c*1.55,1.1-\r*.52) rectangle (3.55+\c*1.55,1.62-\r*.52);}}
\foreach \r/\lab in {0/Kim,1/Lee,2/Park,3/Choi}{\node[anchor=east] at (1.85,1.36-\r*.52) {\lab};}
\foreach \r/\a/\b in {0/750/860,1/825/805,2/815/915,3/787/729}{\node at (2.775,1.36-\r*.52) {\a};\node at (4.325,1.36-\r*.52) {\b};}
\node at (2.775,2.12) {Honors};\node at (4.325,2.12) {Math Program};
\end{tikzpicture}
\end{center}
```

- `scores.shape` is `(4, 3)` and `weightings.shape` is `(3, 2)`.
- `enumerate(result)` provides both the row index and that student's two weighted totals.

---

# Practice: Choosing NumPy Operations

Suppose you have:

```python
arr = np.array([[5, 9, 2],
                [8, 3, 7]])
```

1. What does `arr.shape` return?
2. How do you select the value `7`?
3. Find the **sum of each row**, and the **maximum of each column**.
4. What is the difference between `arr * 2` and `np.matmul(arr, arr.T)`?
5. Which NumPy function would return the sorted values from each row?

---

# Recap: NumPy

- `np.array()` turns lists or tuples into numerical arrays.
- NumPy arrays support **element-wise operations** and multi-dimensional indexing.
- Creation and reshaping: `zeros`, `ones`, `arange`, `linspace`, `reshape`, `transpose`, `concatenate`.
- Statistics and search: `sum`, `mean`, `min`, `max`, `median`, `std`, `var`, `cumsum`, `sort`, `argmax`, `argmin`.
- Use `axis=0` for a result per **column** and `axis=1` for a result per **row**.
- Use `np.matmul()` (or 2D `np.dot()`) for **matrix multiplication**; `*` is element-wise.
- Matrix computations can express a whole family of repeated weighted calculations.

**Next lecture:** pandas adds **labels and table operations** to data analysis.
