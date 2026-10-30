---
subtitle: "- Lec 14: Midterm Exam Review"
---

# Statistics

* Average: 73.7, Max: 96.5, Min: 24
* Score Distribution:

```{=latex}
\begin{center}
\begin{tikzpicture}
\begin{axis}[
    ybar,
    width=11cm,
    height=5cm,
    ymin=0,
    ymax=10,
    bar width=12pt,
    ylabel={Number of Students},
    xlabel={Score Range},
    symbolic x coords={
        0--20,20--30,30--40,40--50,50--60,
        60--70,70--80,80--90,90--100
    },
    xtick=data,
    x tick label style={rotate=45,anchor=east,font=\scriptsize},
    ytick={0,2,4,6,8,10},
    ymajorgrids=true,
    grid style={gray!25},
    axis lines=left,
    enlarge x limits=0.08,
    nodes near coords,
    every node near coord/.append style={font=\scriptsize},
]
\addplot[fill=blue!65,draw=none] coordinates {
    (0--20,0)
    (20--30,1)
    (30--40,0)
    (40--50,2)
    (50--60,1)
    (60--70,5)
    (70--80,2)
    (80--90,7)
    (90--100,4)
};
\end{axis}
\end{tikzpicture}
\end{center}
```


---

# Questions

Difficulty, time, expectation, ...

---

# Review of Midterm Exam Questions

