#import "../paper.typ": *

// A heading with a label (<…>) that the text can refer to: @sec:intro.
= Introduction <sec:intro>

// Writing one sentence per line makes git diffs and merges easier;
// as in LaTeX, only an empty line starts a new paragraph.
Typst markup is close to Markdown: _emphasis_, *bold* and `code`.
Cite with @knuth84 or, as part of the sentence, #cite(<lamport94>, form: "prose").
References to sections, figures and tables use their labels:
@sec:approach presents #name, @fig:overview gives an overview,
and @tab:results shows the results.#footnote[Footnotes work like this.]

Our contributions are:
- the first contribution (@sec:approach);
- the second contribution, an evaluation (@sec:evaluation).
