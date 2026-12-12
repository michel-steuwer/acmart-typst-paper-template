// The paper. Build it with `make` (see README.md). The settings below are
// those of the LaTeX acmart class; acmart/MANUAL.md lists them all, next to
// the LaTeX commands they replace.

#import "paper.typ": *

// Which version to build: `make` builds the draft (with line numbers, for
// discussing it), `make submission` the anonymous version for reviewing,
// `make camera-ready` the final version. Without make, choose one with
//   typst compile --font-path fonts --input mode=submission main.typ
#let mode = sys.inputs.at("mode", default: "draft")

#show: acmart.with(
  // \documentclass[acmsmall]{acmart}: ACM's one-column journal format
  // (PACMPL, TOPLAS, …), the format implemented so far
  format: "acmsmall",
  review: mode != "camera-ready",   // line numbers in the margin
  anonymous: mode == "submission",  // hides authors, #acks and #anon[…]

  title: [The Title of the Paper],
  short-title: [Short Title], // running head of odd pages

  authors: (
    (
      name: "First Author",
      orcid: "0000-0000-0000-0000",
      email: "first.author@example.org",
      affiliation: (institution: "University", city: "City", country: "Country"),
    ),
    // Authors with the same affiliation: give it only to the last of them.
    (
      name: "Second Author",
      email: "second.author@example.org",
    ),
    (
      name: "Third Author",
      email: "third.author@example.org",
      affiliation: (institution: "Other University", city: "City", country: "Country"),
    ),
  ),
  short-authors: [First Author et al.], // running head of even pages

  abstract: [
    One paragraph: the problem, why it matters, what you did and what you found.
  ],

  // CCS concepts: choose them at https://dl.acm.org/ccs, then turn every
  // \ccsdesc[500]{A~B} it gives into (500, "A~B").
  ccs: (
    (500, "Software and its engineering~Compilers"),
  ),
  keywords: ("first keyword", "second keyword"),

  // Publication data. Before acceptance, keep these placeholders; for the
  // camera-ready version copy them from the ACM rights form and the
  // publisher's instructions.
  journal: "PACMPL",
  volume: 1,
  number: "OOPSLA",
  article: 1,
  year: 2027,
  month: 10,
  doi: "10.1145/nnnnnnn.nnnnnnn",
  copyright: "rightsretained",
  // received: ("2027-03-20", ("revised", "2027-07-12"), ("accepted", "2027-08-05")),

  citation-style: "author-year", // PACMPL; "numeric" for most other ACM journals
)

// The sections, one file each (fewer merge conflicts when writing together).
#include "sections/introduction.typ"
#include "sections/approach.typ"
#include "sections/evaluation.typ"
#include "sections/related-work.typ"
#include "sections/conclusion.typ"

// Left out of the anonymous submission automatically.
#acks[
  We thank the anonymous reviewers for their comments.
  This work was supported by …
]

// The bibliography: refs.bib is an ordinary BibTeX file, formatted as by
// ACM-Reference-Format.bst.
#acm-bibliography(read("refs.bib"))

// Appendices come after the references and are numbered A, B, …
// #show: appendix
// #include "sections/appendix.typ"
