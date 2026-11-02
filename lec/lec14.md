---
subtitle: "- Lec 14: Midterm Exam Review"
---

# Statistics

* Mean: 73.7, Standard deviation: 18.59, Median: 78.75
* Max: 96.5, Min: 24
* Score Distribution:

```{=latex}
\begin{center}
\begin{tikzpicture}
\begin{axis}[
    ybar,
    width=11cm,
    height=4.5cm,
    scale only axis,
    xmin=0, xmax=100,
    ymin=0, ymax=5,
    bar width=0.32cm,
    xtick={0,5,...,100},
    ytick={0,1,...,4},
    ylabel={Number of Students},
    xlabel={Score},
    ymajorgrids=true,
    grid style={gray!25},
    axis lines=left,
    tick label style={font=\scriptsize},
    enlarge x limits=false,
]
% Each bar is centered on its 5-point bin, so ticks match actual scores.
% Bar width is narrower than the bin spacing to leave visible gaps.
\addplot[fill=blue!65,draw=blue!80] coordinates {
    (2.5,0) (7.5,0) (12.5,0) (17.5,0) (22.5,1)
    (27.5,0) (32.5,0) (37.5,0) (42.5,0) (47.5,2)
    (52.5,0) (57.5,1) (62.5,3) (67.5,2) (72.5,0)
    (77.5,2) (82.5,3) (87.5,4) (92.5,3) (97.5,1)
};
\end{axis}
\end{tikzpicture}
\end{center}
```


---

# Questions

- How difficult was the midterm exam compared to your expectations?
- Was two hours enough time to complete the exam?
- Which questions did you find most challenging, and why?
- Did the exam adequately reflect what we covered in class?

---

# Review of Midterm Exam Questions

