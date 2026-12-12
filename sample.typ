// The sample paper of the acmart template: it shows most features on a few
// pages. Build it with `make sample`; the source shows how each is written.

#import "acmart/lib.typ": *

#show: acmart.with(
  // \documentclass[acmsmall]{acmart}: the format (formats.typ lists all of
  // acmart's; acmsmall is the one implemented so far)
  format: "acmsmall",
  // Class options. For a submission: review: true, anonymous: true.
  // For a preprint without ACM boilerplate: nonacm: true.
  // For drafts: authordraft: true (watermark, line numbers, timestamp).
  review: false,
  anonymous: false,

  title: [The Name of the Title Is Hope],
  short-title: [The Name of the Title Is Hope],
  authors: (
    // Authors sharing an affiliation: give it only to the last of them.
    (
      name: "Ben Trovato",
      orcid: "0000-0000-0000-0000",
      email: "trovato@corporation.com",
      note: [Both authors contributed equally to this research.],
      // corresponding: true, // \correspondingauthor
    ),
    (
      name: "G.K.M. Tobin",
      email: "webmaster@marysville-ohio.com",
      note-mark: 1, // refers to the first author note
      affiliation: (institution: "Institute for Clarity in Documentation", city: "Dublin", state: "Ohio", country: "USA"),
    ),
    (
      name: "Lars Thørväld",
      email: "larst@affiliation.org",
      affiliation: (institution: "The Thørväld Group", city: "Hekla", country: "Iceland"),
    ),
  ),
  short-authors: [Trovato et al.],

  abstract: [
    A clear and well-documented Typst document is presented as an article
    formatted for publication by ACM in a journal. The `acmart` template
    reproduces the look of the LaTeX class: fonts, page geometry, title block,
    running heads, captions, theorems and the bibliography format.
  ],
  ccs: (
    (500, "Software and its engineering~Compilers"),
    (300, "Theory of computation~Program semantics"),
  ),
  keywords: ("typesetting", "Typst", "templates"),
  // teaserfigure, set after the authors:
  // teaser: [#figure(image("teaser.png", width: 100%), caption: […], alt: "…") <fig:teaser>],

  // Bibliographic data (from the rights form / the publisher)
  journal: "PACMPL",
  volume: 1,
  number: "OOPSLA",
  article: 1,
  year: 2025,
  month: 10,
  doi: "10.1145/nnnnnnn.nnnnnnn",
  copyright: "rightsretained",
  received: ("2025-03-20", ("revised", "2025-07-12"), ("accepted", "2025-08-05")),
  citation-style: "author-year", // PACMPL requires author-year citations
)

= Introduction
ACM's consolidated article template, `acmart`, is used by all ACM
publications. This document shows the most important features of its Typst
counterpart. Citations look like this: @knuth84 or #cite(<lamport94>, form: "prose").

The text is set in Linux Libertine at 10pt on a 12pt baseline grid.#footnote[Footnotes
are set at 8pt.] Inline math such as $sum_(i=1)^n i = n(n+1)/2$ does not
disturb the line spacing.

== Lists and Displays
- Bulleted lists use the acmart indentation.
- Numbered lists, too:
  + first item,
  + second item.

Display math is numbered only when you give it a label:
$ integral_0^infinity e^(-x^2) dif x = sqrt(pi) / 2 $ <eq-gauss>
@eq-gauss is the Gaussian integral. Displays with several rows (`\`) align
at `&`. With a label they get one number, like `equation` + `aligned`; without
one they are spaced like `align*` (start one with `aligned` for
`\[\begin{aligned}…\]`):
$ f(x) &= (x + 1)^2 \
       &= x^2 + 2x + 1 $ <eq-expand>

=== Run-in subsubsections
Level-3 headings are run-in and numbered, as in acmart.

==== Paragraphs
Level-4 headings correspond to `\paragraph`.

= Figures, Tables and Code

#figure(
  rect(width: 60%, height: 3cm, fill: luma(240)),
  caption: [A figure. Figures are labelled "Fig." in captions and "Figure" in references.],
  placement: top,
) <fig-example>

#figure(
  table(
    columns: 3,
    stroke: none,
    align: (left, right, right),
    toprule(),
    table.header[*Benchmark*][*Time (ms)*][*Speedup*],
    midrule(),
    [matmul], [12.3], [1.8×],
    [conv2d], [45.1], [2.4×],
    bottomrule(),
  ),
  caption: [A table with booktabs rules. Table captions go above the table.],
) <tab-example>

@fig-example and @tab-example are referenced like this; `@fig-example[]` gives
just the number: Figure~@fig-example[].

```rust
fn main() {
    println!("Hello, world!");
}
```

= Theorems and Rules

#definition(title: [Monoid])[A monoid is a set with an associative binary operation and an identity element.]

#theorem[Every monoid has exactly one identity element.] <thm-unique>

#proof[If $e$ and $e'$ are identities, then $e = e e' = e'$.]

@thm-unique uses the shared acmart theorem counter.

#mathpar(
  inferrule(label: [Var], $x : tau in Gamma$, $Gamma tack.r x : tau$),
  inferrule(label: [App], $Gamma tack.r e_1 : tau_1 -> tau_2$, $Gamma tack.r e_2 : tau_1$, $Gamma tack.r e_1 med e_2 : tau_2$),
)

#acks[
  We thank the anonymous reviewers. This work was supported by …
]

#acm-bibliography(read("sample.bib"))

#show: appendix

= Additional Material
The appendix comes after the references; sections are numbered A, B, …
