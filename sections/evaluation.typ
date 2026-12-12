#import "../paper.typ": *

= Evaluation <sec:evaluation>

// A table with booktabs rules; table captions go above the table.
#figure(
  table(
    columns: 3,
    align: (left, right, right),
    toprule(),
    table.header[*Benchmark*][*Time (ms)*][*Speedup*],
    midrule(),
    [matmul], [12.3], [1.8×],
    [conv2d], [45.1], [2.4×],
    bottomrule(),
  ),
  caption: [Running times.],
  placement: top,
) <tab:results>

@tab:results shows the running times.
