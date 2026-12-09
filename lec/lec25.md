---
subtitle: "- Lec 25: pandas"
---

# Working with Tables Using pandas

### From numerical arrays to labeled data

NumPy let us compute with **arrays** of numbers.

Now imagine a spreadsheet with **student names, ages, and scores**:

- How do we find a particular student's score?
- How do we select rows satisfying a condition?
- How do we sort records or handle missing values?
- How do we summarize a column of data?

**pandas** provides the `Series` and `DataFrame` structures for these tasks.

---

# What Is pandas?

**pandas** is a Python library for data manipulation and analysis.

- Handles labeled, table-like data as well as one-dimensional sequences.
- Supports selecting, filtering, sorting, and transforming data.
- Provides convenient descriptive statistics and missing-data operations.
- Its two primary data structures are **`Series`** and **`DataFrame`**.

---

# Series and DataFrame

- A **Series** is a one-dimensional labeled sequence. Each value has an **index label**.
- A **DataFrame** is a two-dimensional table. Each column has a name, and each row has an index label.
- Different DataFrame columns can have **different data types**.

```{=latex}
\begin{center}
\begin{tikzpicture}[every node/.style={font=\scriptsize}]
\node[font=\small\bfseries] at (1.7,2.7) {Series};
\node at (.75,2.4) {index};\node at (1.9,2.4) {value};
\foreach \r/\idx/\v in {0/0/85,1/1/92,2/2/78}{
  \draw[fill=gray!10] (.4,1.55-\r*.6) rectangle (1.15,2.15-\r*.6);
  \draw[fill=blue!14] (1.15,1.55-\r*.6) rectangle (2.55,2.15-\r*.6);
  \node at (.775,1.85-\r*.6) {\idx};\node at (1.85,1.85-\r*.6) {\v};}
\node[font=\small\bfseries] at (6.2,2.7) {DataFrame};
\foreach \c/\nm in {0/Name,1/Age,2/Score}{\draw[fill=teal!19] (4.05+\c*1.38,1.55) rectangle (5.43+\c*1.38,2.15);\node at (4.74+\c*1.38,1.85) {\nm};}
\foreach \r/\nam/\age/\score in {0/John/25/85,1/Emma/28/92,2/Liam/24/78}{
 \draw[fill=gray!9] (3.35,.95-\r*.6) rectangle (4.05,1.55-\r*.6);
 \node at (3.7,1.25-\r*.6) {\r};
 \foreach \c in {0,1,2}{\draw[fill=teal!8] (4.05+\c*1.38,.95-\r*.6) rectangle (5.43+\c*1.38,1.55-\r*.6);}
 \node at (4.74,1.25-\r*.6) {\nam};\node at (6.12,1.25-\r*.6) {\age};\node at (7.5,1.25-\r*.6) {\score};}
\end{tikzpicture}
\end{center}
```

---

## Series

---

# Creating Your First Series

```python
import pandas as pd

data = [10, 20, 30, 40, 50]
series = pd.Series(data)
print(series)
```

```text
0    10
1    20
2    30
3    40
4    50
dtype: int64
```

- The **left column** displays index labels (`0` through `4`).
- The **right column** displays values.
- `dtype` describes the type used for stored values (here, 64-bit integers).

---

# A Series Can Have Custom Labels {.shrink}

```python
scores = pd.Series([85, 92, 78],
                   index=["John", "Emma", "Liam"])

print(scores)
print(scores.loc["Emma"]) # 92
print(scores.iloc[1])     # 92
```

```text
John    85
Emma    92
Liam    78
dtype: int64
92
92
```

- `.loc[label]` selects by **index label**.
- `.iloc[position]` selects by **integer position**.
- Note: Use square brackets: `.iloc[1]`, not `.iloc(1)`.

---

# Useful Series Attributes and Methods (1/2) {.shrink}

| Attribute or method | What it returns |
|:--|:--|
| `s.head(n)` | First `n` values (default: 5) |
| `s.tail(n)` | Last `n` values (default: 5) |
| `s.index` | Index labels |
| `s.values` | Values as a NumPy array |
| `s.dtype` | Data type of the values |
| `s.size` | Number of values |
| `s.shape` | Shape tuple, e.g., `(5,)` |
| `s.describe()` | Summary statistics |
| `s.mean()` | Mean of numerical values |
| `s.sum()` | Sum of numerical values |

---

# Useful Series Attributes and Methods (2/2)

| Attribute or method | What it returns |
|:--|:--|
| `s.min()` / `s.max()` | Minimum / maximum |
| `s.std()` | Standard deviation |
| `s.median()` | Median |
| `s.value_counts()` | Frequency of each value |
| `s.sort_values()` | New Series ordered by value |
| `s.iloc[position]` | Values at integer positions |
| `s.isnull()` | Boolean mask for missing values |
| `s.fillna(value)` | Series with missing values filled |

- `s.std()` uses the **sample** convention (`N - 1`) by default.
- Unlike NumPy's default `np.std()`, this distinction matters for small datasets.

---

# Student Scores in a Series {.shrink}

```python
import pandas as pd

scores = pd.Series([85, 92, 78, 90, 88])

print("Student scores:")
print(scores)
print("First score:", scores[0])
print("Third score:", scores[2])
```

```text
0    85
1    92
2    78
3    90
4    88
dtype: int64
First score: 85
Third score: 78
```

- With the default index, both `[]` and `.iloc[]` can be used to access individual series elements.

---

# Series: Statistics and Filtering

```python
print("Minimum:", scores.min())
print("Maximum:", scores.max())
print("Mean:", scores.mean())

high_scores_indices = scores[scores >= 90].index
print("Indices with score >= 90:",
      high_scores_indices)
```

```text
Minimum: 78
Maximum: 92
Mean: 86.6
Indices with score >= 90: Index([1, 3], dtype='int64')
```

- `scores >= 90` builds a **Boolean Series**.
- `scores[condition]` selects values where the condition is `True`.
- `.index` obtains the labels of the selected students.

---

# Series: A Boolean Mask

```python
print(scores >= 90)
print(scores[scores >= 90])
```

```text
0    False        1    92
1     True        3    90
2    False        dtype: int64
3     True
4    False
```

```{=latex}
\begin{center}
\begin{tikzpicture}[every node/.style={font=\scriptsize}]
\node at (1.2,1.55) {Score};\node at (3.1,1.55) {\texttt{>= 90}?};\node at (5.45,1.55) {Selected};
\foreach \r/\v/\truth in {0/85/false,1/92/true,2/78/false,3/90/true,4/88/false}{
\draw[fill=gray!8] (.7,1.0-\r*.36) rectangle (1.7,1.36-\r*.36);\node at (1.2,1.18-\r*.36) {\v};
\node at (3.1,1.18-\r*.36) {\texttt{\truth}};
}
\foreach \r in {1,3}{\draw[orange!85!black,very thick] (.68,1.0-\r*.36) rectangle (1.72,1.36-\r*.36);}
\draw[->,thick] (3.75,.33)--(4.65,.33);
\draw[fill=orange!16] (4.9,.55) rectangle (5.95,1.0);\node at (5.425,.775) {92};
\draw[fill=orange!16] (4.9,-.05) rectangle (5.95,.40);\node at (5.425,.175) {90};
\end{tikzpicture}
\end{center}
```

---

# Series: Sorting and Counting Values

```python
ratings = pd.Series([5, 3, 5, 4, 3, 5])

print(ratings.value_counts())
print(ratings.sort_values())
print(ratings.head(3))
print(ratings.tail(2))
```

```text
value_counts():   5    3
                  3    2
                  4    1

head(3):  [5, 3, 5]     tail(2): [3, 5]
```

- `value_counts()` counts occurrences of each distinct value.
- `sort_values()` **retains the original index labels**, unless we reset them.
- `.head()` and `.tail()` return smaller Series, preserving their indices.

---

# Series: Missing Values

```python
s = pd.Series([10, None, 30, None, 50])

print(s.isnull())
print(s.fillna(0))
print(s.describe())
```

- pandas uses missing-value markers such as `NaN`.
- `isnull()` returns `True` at each missing position.
- `fillna(0)` returns a version in which missing values become `0`.
- `describe()` summarizes the non-missing numerical values: count, mean, std, min, quartiles, and max.

---

## DataFrame

---

# What Is a DataFrame?

A **DataFrame** is a two-dimensional table of labeled data.

- **Rows:** records (e.g., one record per student).
- **Columns:** named fields (e.g., `Name`, `Age`, `Score`).
- **Index:** a label attached to each row.
- Columns may contain different types, such as strings and integers.

```python
data = {
    "Name": ["John", "Emma", "Liam", "Olivia", "Noah"],
    "Age": [25, 28, 24, 27, 26],
    "Score": [85, 92, 78, 90, 88]
}
df = pd.DataFrame(data)
```

---

# Displaying a DataFrame {.shrink}

```python
print(df)
```

```text
     Name  Age  Score
0    John   25     85
1    Emma   28     92
2    Liam   24     78
3  Olivia   27     90
4    Noah   26     88
```

```{=latex}
\begin{center}
\begin{tikzpicture}[every node/.style={font=\scriptsize}]
\foreach \c/\lab in {0/Name,1/Age,2/Score}{\draw[fill=blue!17] (1.1+\c*1.85,1.35) rectangle (2.95+\c*1.85,1.85);\node at (2.025+\c*1.85,1.6) {\lab};}
\foreach \r/\nm/\age/\score in {0/John/25/85,1/Emma/28/92,2/Liam/24/78,3/Olivia/27/90,4/Noah/26/88}{
 \node at (.7,1.1-\r*.48) {\r};
 \foreach \c in {0,1,2}{\draw[fill=gray!7] (1.1+\c*1.85,.86-\r*.48) rectangle (2.95+\c*1.85,1.34-\r*.48);}
 \node at (2.025,1.1-\r*.48) {\nm};\node at (3.875,1.1-\r*.48) {\age};\node at (5.725,1.1-\r*.48) {\score};
}
\end{tikzpicture}
\end{center}
```

The row indices `0, 1, 2, 3, 4` are separate from the named data columns.

---

# DataFrame Attributes and Methods (1/2) {.shrink}

| Operation | Purpose |
|:--|:--|
| `pd.DataFrame(...)` | Construct a table |
| `df.head(n)` | First `n` rows (default: 5) |
| `df.tail(n)` | Last `n` rows (default: 5) |
| `df.info()` | Column types, counts, and memory |
| `df.describe()` | Numeric statistics: mean, quartiles, etc. |
| `df.shape` | Tuple: `(rows, columns)` |
| `df.columns` | Column labels |

- Data can come from a dictionary, list, NumPy array, or similar structure.
- `index` sets row labels; `columns` sets or selects column names.

---

# DataFrame Attributes and Methods (2/2)

| Operation | Purpose |
|:--|:--|
| `df.index` | Row labels |
| `df.values` | Values as a 2D NumPy array |
| `df.loc[rows, cols]` | Select by **labels** |
| `df.iloc[rows, cols]` | Select by **integer positions** |
| `df.isnull()` | Boolean table of missing positions |
| `df.dropna()` | Remove rows with missing data (default) |
| `df.fillna(value)` | Replace missing values |
| `df.sort_values(column)` | Sort rows by a column |

- Sorting defaults to **ascending** order.
- `ascending=False` requests **descending** order.

---

# Inspecting the First or Last Rows

```python
print(df.head(3))
print(df.tail(2))
```

```text
# First three rows
   Name  Age  Score
0  John   25     85
1  Emma   28     92
2  Liam   24     78

# Last two rows
     Name  Age  Score
3  Olivia   27     90
4    Noah   26     88
```

- `head()` and `tail()` are useful when a dataset contains many records.
- They **do not change** the original DataFrame.

---

# Descriptive Statistics with `describe()` {.shrink}

```python
print(df.describe())
```

| Statistic | Age | Score |
|:--|--:|--:|
| count | 5 | 5 |
| mean | 26.0 | 86.6 |
| std | 1.581139 | 5.458938 |
| min | 24 | 78 |
| 25% | 25 | 85 |
| 50% (median) | 26 | 88 |
| 75% | 27 | 90 |
| max | 28 | 92 |

- `describe()` summarizes **numeric columns** by default.
- Standard deviation here uses the sample convention (`N - 1`).
- The `25%`, `50%`, and `75%` rows describe **quartiles**.

---

# Getting Basic DataFrame Information

```python
print(df.shape)
print(df.columns)
print(df.index)
print(df.values)
df.info()
```

```text
(5, 3)
Index(['Name', 'Age', 'Score'], dtype='object')
RangeIndex(start=0, stop=5, step=1)
```

- `shape == (5, 3)` means **5 rows and 3 columns**.
- `columns` names the fields.
- `index` identifies the rows.
- `values` returns the table values as a two-dimensional NumPy array.
- `info()` reports column types, counts of non-missing values, and approximate memory usage.

---

# Selecting Rows and Columns with `loc`

```python
print(df.loc[2:3, ["Name", "Score"]])
```

```text
     Name  Score
2    Liam     78
3  Olivia     90
```

```{=latex}
\begin{center}
\begin{tikzpicture}[every node/.style={font=\scriptsize}]
\foreach \c/\lab in {0/Name,1/Age,2/Score}{\draw[fill=blue!17] (1.2+\c*1.5,1.2) rectangle (2.7+\c*1.5,1.68);\node at (1.95+\c*1.5,1.44) {\lab};}
\foreach \r/\nam/\age/\score in {0/John/25/85,1/Emma/28/92,2/Liam/24/78,3/Olivia/27/90,4/Noah/26/88}{
\node at (.85,.96-\r*.42) {\r};
\foreach \c in {0,1,2}{
\ifnum\r>1 \ifnum\r<4 \ifnum\c=1 \draw[fill=gray!7] (1.2+\c*1.5,.75-\r*.42) rectangle (2.7+\c*1.5,1.17-\r*.42);\else \draw[fill=orange!25] (1.2+\c*1.5,.75-\r*.42) rectangle (2.7+\c*1.5,1.17-\r*.42);\fi
\else \draw[fill=gray!7] (1.2+\c*1.5,.75-\r*.42) rectangle (2.7+\c*1.5,1.17-\r*.42);\fi
\else \draw[fill=gray!7] (1.2+\c*1.5,.75-\r*.42) rectangle (2.7+\c*1.5,1.17-\r*.42);\fi}
\node at (1.95,.96-\r*.42) {\nam};\node at (3.45,.96-\r*.42) {\age};\node at (4.95,.96-\r*.42) {\score};}
\end{tikzpicture}
\end{center}
```

- A label slice with `.loc[2:3]` **includes** both labels `2` and `3`.

---

# `loc` vs. `iloc`

```python
# Select rows with labels 2 and 3,
# plus the Name and Score columns.
print(df.loc[2:3, ["Name", "Score"]])

# Select rows at positions 2 and 3,
# plus columns at positions 0 and 2.
print(df.iloc[2:4, [0, 2]])
```

Both print the same two rows **in this particular DataFrame**.

- `.loc` uses row and column **labels**; its label slice includes the end label.
- `.iloc` uses **positions**; its position slice excludes the end position.
- If the row labels are not `0, 1, 2, ...`, these expressions may select different records.

---

# Sorting Students by Score

```python
df_sorted = df.sort_values("Score", ascending=False)
print(df_sorted)
```

```text
     Name  Age  Score
1    Emma   28     92
3  Olivia   27     90
4    Noah   26     88
0    John   25     85
2    Liam   24     78
```

- `ascending=False` sorts from **largest to smallest**.
- `sort_values()` returns a sorted DataFrame; it does not reorder `df` unless assigned back or used with `inplace=True`.
- The original **row labels stay attached** to their records.

---

# Finding and Handling Missing Data

```python
records = pd.DataFrame({
    "Name": ["John", "Emma", "Liam"],
    "Score": [85, None, 78]
})

print(records.isnull())
print(records.dropna())
print(records.fillna(0))
```

- `isnull()`: identify missing entries with `True`.
- `dropna()`: return rows with no missing values.
- `fillna(0)`: return a table with missing values replaced by `0`.
- `dropna()` can also remove columns using `axis=1`.

**Important:** Whether to drop or fill a missing value depends on what that value means.

---

# Example: A Student Management System

We can use a DataFrame as the internal storage of a class.

The class needs to:

1. **Add** a student record.
2. **Remove** a student by student ID.
3. **Search** for a student by student ID.
4. **Display** all registered students.

Each row stores four pieces of information: **Student ID, Name, Department, Grade**.

---

# Student Management: Initialization

```python
import pandas as pd

class StudentManagement:
    def __init__(self):
        self.df = pd.DataFrame(columns=[
            "Student ID", "Name", "Department", "Grade"
        ])
```

- The DataFrame begins with named columns and **no records**.
- The table is stored in an **instance attribute**: `self.df`.

---

# Student Management: Adding a Student

Continue the class:

```python
    def add_student(self, student_id, name, department, grade):
        new_student = pd.DataFrame([{
            "Student ID": student_id,
            "Name": name,
            "Department": department,
            "Grade": grade
        }])
        self.df = pd.concat(
            [self.df, new_student], ignore_index=True)
        print(f"{name} was added.")
```

- `pd.concat()` appends the new row to the existing table.
- `ignore_index=True` creates sequential row labels for the combined table.

---

# Student Management: Removing a Student

Continue the same class:

```python
    def remove_student(self, student_id):
        if student_id in self.df["Student ID"].values:
            self.df = self.df[
                self.df["Student ID"] != student_id
            ]
            print(f"Student {student_id} was removed.")
        else:
            print(f"Student {student_id} does not exist.")
```

- `self.df["Student ID"]` selects one column as a Series.
- The comparison `!= student_id` creates a Boolean mask.
- Keeping rows with a different ID **excludes** the matching record.
- Filtering does not automatically reset row index labels.

---

# Student Management: Searching for a Student {.shrink}

Continue the class:

```python
    def search_student(self, student_id):
        if student_id in self.df["Student ID"].values:
            student = self.df.loc[
                self.df["Student ID"] == student_id
            ]
            print("Student ID:", student_id)
            print("Name:", student["Name"].values[0])
            print("Department:", student["Department"].values[0])
            print("Grade:", student["Grade"].values[0])
        else:
            print(f"Student {student_id} does not exist.")
```

- The Boolean mask selects the matching row.
- `student["Name"].values[0]` reads a value from the resulting one-row table.
- This example assumes student IDs are unique.

---

# Student Management: Displaying Students

Complete the class:

```python
    def display_students(self):
        if len(self.df) > 0:
            print("All students:")
            print(self.df)
        else:
            print("No students are registered.")
```

- `len(self.df)` returns the **number of rows**.
- The method handles the empty-table case.
- All five methods of `StudentManagement` have now been defined.

---

# Student Management: Registering Students

```python
management = StudentManagement()

management.add_student(
    20231001, "Kim Cheol-su", "Computer Science", "A+")
management.add_student(
    20231002, "Lee Young-hee", "Chemical Engineering", "B+")
management.add_student(
    20231003, "Park Min-ji", "Life Sciences", "A-")
management.add_student(
    20231004, "Choi Seong-jun", "Semiconductor Engineering", "A-")
```

- Four calls create **four student records**.

---

# Student Management: Testing the Operations

```python
management.display_students()
management.search_student(20231002)
management.remove_student(20231003)
management.display_students()
```

- The first display lists **four students**.
- The search finds Lee Young-hee's details.
- After removing student `20231003`, the last display lists **three students**.

---

# Student Management: Expected Results {.shrink}

The search and deletion generate messages such as:

```text
Student ID: 20231002
Name: Lee Young-hee
Department: Chemical Engineering
Grade: B+
Student 20231003 was removed.
```

After the deletion, the DataFrame contains:

| Row label | Student ID | Name | Grade |
|--:|--:|:--|:--|
| 0 | 20231001 | Kim Cheol-su | A+ |
| 1 | 20231002 | Lee Young-hee | B+ |
| 3 | 20231004 | Choi Seong-jun | A- |

- The **original row index `3` remains `3`** after filtering.
- A row index is not the same thing as the student ID.

---

# Revisit: Comparing Shopping Costs {.shrink}

In the NumPy lecture, we calculated the total shopping cost for each customer at each store using matrix multiplication.

```{=latex}
\begin{columns}[T,onlytextwidth]
\begin{column}{0.58\textwidth}
\textbf{Shopping lists (quantities)}

\vspace{0.3em}

\begin{tabular}{lrrr}
\hline
Customer & Apples & Bananas & Oranges \\
\hline
Alice   & 2 & 3 & 1 \\
Bob     & 1 & 2 & 4 \\
Charlie & 3 & 1 & 2 \\
David   & 2 & 4 & 3 \\
\hline
\end{tabular}
\end{column}

\begin{column}{0.38\textwidth}
\textbf{Unit prices (\$)}

\vspace{0.3em}

\begin{tabular}{lrr}
\hline
Product & Store A & Store B \\
\hline
Apples  & 3 & 2 \\
Bananas & 2 & 3 \\
Oranges & 4 & 3 \\
\hline
\end{tabular}
\end{column}
\end{columns}
```

\vspace{0.8em}

**Question:** Can we calculate the same costs while keeping the customer, product, and store labels?

---

# Matrix Multiplication with Labeled DataFrames {.shrink}

Instead of NumPy arrays, represent the same data using DataFrames.

```python
quantities = pd.DataFrame({
    "Apples": [2, 1, 3, 2],
    "Bananas": [3, 2, 1, 4],
    "Oranges": [1, 4, 2, 3]
}, index=["Alice", "Bob", "Charlie", "David"])

prices = pd.DataFrame({
    "Store A": [3, 2, 4],
    "Store B": [2, 3, 3]
}, index=["Apples", "Bananas", "Oranges"])
```

- Rows of `quantities` represent customers.
- Columns of `quantities` match row labels of `prices`.

---

# Calculating Shopping Costs with `.dot()` {.shrink}

```python
costs = quantities.dot(prices)
print(costs)
```

```text
         Store A  Store B
Alice         16       16
Bob           23       20
Charlie       19       15
David         26       25
```

For Alice:

- Store A: $2\times3 + 3\times2 + 1\times4 = 16$
- Store B: $2\times2 + 3\times3 + 1\times3 = 16$

- The numerical results are identical to those from `np.matmul()` in Lecture 24.
- The resulting DataFrame retains the customer names and store names.
- `costs.loc["Bob", "Store B"]` returns `20`.

---

# Matrix Multiplication: Automatic Label Alignment {.shrink}

What if the products in the price table appear in a different order?

```python
reordered_prices = prices.loc[["Oranges", "Apples", "Bananas"]]
print(reordered_prices)
print(quantities.dot(reordered_prices))
```

```text
         Store A  Store B
Oranges        4        3
Apples         3        2
Bananas        2        3
```

- `.dot()` matches the column labels of `quantities` with the row labels of `reordered_prices`.
- Apples are still paired with apples, bananas with bananas, and oranges with oranges.
- The resulting costs are unchanged, even though the row order of the price table has changed.
- NumPy matrix multiplication, in contrast, pairs values by position.

---

# Why Use pandas for This Calculation? {.shrink}

Both NumPy and pandas can calculate the same shopping costs.

```python
# NumPy: numerical arrays (from Lecture 24)
costs = np.matmul(quantities, prices)

# pandas: labeled DataFrames (from this lecture)
costs = quantities.dot(prices)
```

```{=latex}
\begin{center}
\begin{tikzpicture}[every node/.style={font=\scriptsize}]
\node[draw,rounded corners,fill=blue!12,align=center,minimum width=2.6cm,minimum height=1.2cm] (a) at (0,0) {Quantities\\Customers $\times$ Products\\$(4\times3)$};
\node[font=\large] at (1.65,0) {$\times$};
\node[draw,rounded corners,fill=orange!14,align=center,minimum width=2.6cm,minimum height=1.2cm] (b) at (3.3,0) {Unit prices\\Products $\times$ Stores\\$(3\times2)$};
\node[font=\large] at (4.95,0) {$=$};
\node[draw,rounded corners,fill=teal!15,align=center,minimum width=2.6cm,minimum height=1.2cm] (c) at (6.6,0) {Total costs\\Customers $\times$ Stores\\$(4\times2)$};
\end{tikzpicture}
\end{center}
```

- NumPy matches values by their positions.
- pandas matches the shared product labels and preserves customer and store labels in the result.

---

# Practice: Filtering and Sorting a DataFrame

Using the earlier `df` containing Name, Age, and Score:

1. Display just the `Name` and `Score` columns.
2. Select the students whose scores are at least `90`.
3. Sort students by `Age` in ascending order.
4. Calculate the average `Score`.
5. Print the Name of the student with the highest score.

**Challenge:** When a student is removed from `StudentManagement`, how could you reset the row labels to `0, 1, 2, ...`?

---

# Recap: pandas

- **Series:** one-dimensional values with index labels.
- **DataFrame:** rows and named columns; supports mixed data types across columns.
- `head`, `tail`, `info`, `describe`, `shape`, `index`, `columns`, `values` help inspect data.
- Use `.loc[...]` for **labels** and `.iloc[...]` for **positions**.
- Boolean masks filter records; `sort_values()` sorts them.
- `isnull()`, `dropna()`, and `fillna()` help handle missing values.
- `pd.concat()` combines Series or DataFrames.
- `DataFrame.dot()` performs matrix multiplication while preserving useful labels.

**NumPy handles numerical arrays; pandas makes structured data easier to organize, explore, and analyze.**
