# acmart for Typst: manual

How to write an acmart paper (format `acmsmall`) with this Typst package: the
LaTeX commands and their Typst counterparts, the options of `acmart.with(…)`,
the bibliography, the helpers for LaTeX packages, and where the output still
differs from LaTeX. The package's README.md says how to install it; a paper
created with `tools/new-paper.sh` imports it as `#import "acmart/lib.typ": *`.

## Mapping from LaTeX

| LaTeX | Typst |
|---|---|
| `\documentclass[acmsmall,review,anonymous,nonacm,screen]{acmart}` | `acmart.with(format: "acmsmall", review: true, anonymous: true, nonacm: true, screen: true)` |
| `\documentclass[acmsmall,authordraft]{acmart}` / `timestamp` | `authordraft: true` (watermark, grey copyright block, line numbers, timestamp) / `timestamp: true` |
| `\settopmatter{printccs=false, printacmref=false, printfolios=true}` | `print-ccs: false, print-acmref: false, print-folios: true` |
| `\title[short]{Title}` / `\subtitle{…}` | `title: [Title], short-title: [short]`, `subtitle: […]` |
| `\author[short]{Name}` `\orcid{…}` `\email{…}` `\affiliation{\institution{…}\city{…}\country{…}}` | an entry of `authors: ((name:, short:, orcid:, email:, affiliation: (institution:, department:, city:, state:, country:)),)`; several `\email`s / `\affiliation`s: arrays. The contact information lists the fields in the order you write them, like LaTeX, so put `email:` after `affiliation:` as in `\affiliation{…}\email{…}` |
| several `\author`s followed by one `\affiliation` | give only the *last* author of the group an `affiliation`; authors without one join the next author's group (exactly LaTeX's semantics) |
| `\authornote{…}` / `\authornotemark[n]` | `note: […]` / `note-mark: n` on the author |
| `\correspondingauthor` | `corresponding: true` on the author (a superscript ✉, as acmart 2.20) |
| `\begin{teaserfigure} … \caption{…} \end{teaserfigure}` | `teaser: [#figure(image(…), caption: […]) <fig:teaser>]`: set after the authors, numbered as the first figure |
| `\renewcommand{\shortauthors}{…}` | `short-authors: […]` |
| `\begin{abstract}` | `abstract: […]` |
| `\ccsdesc[500]{General~Specific}` | `ccs: ((500, "General~Specific"), …)` |
| `\keywords{a, b}` | `keywords: ("a", "b")` |
| `\acmJournal{PACMPL}` `\acmVolume` `\acmNumber` `\acmArticle` `\acmYear` `\acmMonth` `\acmDOI` | `journal:`, `volume:`, `number:`, `article:`, `year:`, `month:`, `doi:` |
| `\acmConference[short]{name}{date}{venue}` `\acmBooktitle` `\acmISBN` | `conference: (short-name:, name:, date:, venue:)`, `booktitle:`, `isbn:` |
| `\acmSubmissionID{…}` | `submission-id:` |
| `\setcopyright{rightsretained}` `\copyrightyear{…}` `\setcctype[4.0]{by}` | `copyright: "rightsretained"`, `copyright-year:`, `cc-type:`, `cc-version:` |
| `\received{…}` `\received[accepted]{…}` | `received: ("…", ("accepted", "…"))` |
| `\citestyle{acmauthoryear}` | `citation-style: "author-year"` (default `"numeric"`) |
| `\section`, `\subsection`, `\subsubsection`, `\paragraph` | `=`, `==`, `===` (run-in, numbered), `====` (run-in) |
| `\section*{…}` | `#heading(numbering: none)[…]` |
| `\appendix` | `#show: appendix` |
| `\begin{acks}` | `#acks[…]` (suppressed when anonymous) |
| `\anon{…}` / `anonsuppress` / `screenonly` / `printonly` | `#anon[…]`, `#anonsuppress[…]`, `#screenonly[…]`, `#printonly[…]` |
| `\Description{…}` (alt text, required by ACM) | `image("…", alt: "…")` or `figure(…, alt: "…")`: written to the PDF as `/Alt` |
| `theorem`, `lemma`, `corollary`, `proposition`, `conjecture` (acmplain), `definition`, `example` (acmdefinition) | `#theorem[…]`, `#lemma(title: [Name])[…]`, … — all share one counter numbered within sections (“Theorem A.1” in the appendix), as in acmart |
| `\newtheorem{claim}{Claim}[section]` / `\newtheorem{claim}{Claim}` / `\newtheorem{claim}[theorem]{Claim}` | `#let claim = new-theorem("claim", [Claim], counter: "claim")` / add `within: none` / `counter: "theorem"` (the default: shares the theorems' numbers) |
| `\begin{proof}` | `#proof[…]` (QED box appended; `qed: false` to omit) |
| `figure` / `figure*` `[t]` | `#figure(…, caption: […], placement: top)` (single column: `figure*` = `figure`) |
| `figure` `[h]`/`[H]` | `#figure(…, placement: none)` (the default) |
| `table` | `#figure(table(…), caption: […])` — caption is placed above |
| `\begin{subfigure}` + `\caption` | `#subfigure(body, caption: […])` inside a figure; referenced as “Figure 1a” |
| `tabular` | `table(columns: …, align: …)` — gets tabular's geometry automatically (`\tabcolsep` 5pt, `\strut`-high rows) |
| booktabs `\toprule` `\midrule` `\bottomrule` `\cmidrule(lr){3-7}` | `toprule()`, `midrule()`, `bottomrule()`, `cmidrule(start: 2, end: 7, trim: "lr")` as children of `table(…)` (0-based start, exclusive end) |
| `\multirow{2}{*}{…}` / `\multicolumn{3}{c}{…}` | `table.cell(rowspan: 2, align: horizon)[…]` / `table.cell(colspan: 3, align: center)[…]` |
| mathpartir `\inferrule[Name]{A \\ B}{C}` | `#inferrule(label: [Name], $A$, $B$, $C$)` |
| `\begin{mathpar} … \and … \end{mathpar}` | `#mathpar(rule1, rule2, …)` (`linebreak()` forces a new row) |
| `\begin{equation}…\label{e}` / `\[ … \]` | `$ … $ <e>` (numbered) / `$ … $` (unnumbered); `equation-numbers: "all"` numbers every display |
| `align*` / `\[ \begin{aligned} … \end{aligned} \]` | `$ a &= b \ &= c $` (rows placed like `align*`) / `$ aligned a &= b \ &= c $` (one box, like `aligned`); `multiline-displays: "aligned"` makes the box the default. Numbered multi-row displays are always boxes (`equation` + `aligned`/`split`) |
| `\eqref{e}` | `@e[]` gives “(1)”; `@e` gives “Equation (1)” |
| `\text{…}` in math | `#textrm[…]` (Libertine, as `\text`) |
| `\small`, `\footnotesize`, … | `#small[…]`, `#footnotesize[…]`, … (size *and* baselineskip) |
| `\smallskip`, `\medskip`, `\bigskip` | `#smallskip`, `#medskip`, `#bigskip` |
| `\setlength\intextsep{5pt}` in a group | `#intextsep(5 * tpt)[…]` (in-text figures inside) |
| `\textsf`, `\texttt`, `\textsc` | `#textsf[…]`, `#texttt[…]`, `#textsc[…]` |
| `\cite{k}`, `\citet{k}`, `\citeauthor{k}`, `\citeyear{k}` | `@k`, `#cite(<k>, form: "prose")`, `form: "author"`, `form: "year"` |
| `\ref{fig}` / `\cref{fig}` | `@fig[]` gives just the number (`1`); `@fig` gives “Figure 1”, “Section 2”, “Table 3”, “Appendix A”, … (only the number is a link, like cleveref; `ref-style: "autoref"` makes the whole “Figure 1” the link, like `\autoref`) |
| colors `ACMPurple`, `ACMDarkBlue`, … | `acm-colors.ACMPurple`, … |

## Options reference (`acmart.with(...)`)

* `format`: `"acmsmall"`, the only implemented format so far (see [Formats](#formats)). It is also the default, but LaTeX's default is `manuscript`: name it explicitly.
* `review`: line numbers in the margin (49 per page, continuing across pages) and page numbers. As in pdfLaTeX output, lists then keep amsart's wider indentation (`\leftmargini` 30.26pt instead of acmart's 24.5pt).
* `anonymous`: replaces authors by “Anonymous Author(s)” (+ submission id), running head “Anon.”, hides author notes, contact information and `acks`.
* `nonacm`: no journal footer, no copyright/permission block, no ACM Reference Format.
* `screen`: colored links (citations and cross references in ACMPurple, URLs in ACMDarkBlue). `auto` turns it on for journals that require it (e.g. PACMPL).
* `authorversion`: replaces the permission text by the author's-version notice.
* `authordraft`: “Unpublished working draft. Not for distribution.” as a grey watermark on every page and over the (greyed) copyright block; switches on `review` and `timestamp`, as in LaTeX.
* `timestamp`: the footer “Submission ID: 123. 2026-12-10 11:09. Page 1 of 1–20.” opposite the journal footer. `true` prints today's date; Typst cannot read the clock, so pass the time with `typst compile --input timestamp="$(date '+%Y-%m-%d %H:%M')" …`, or give a `datetime` or a string.
* `teaser`: a figure (with label) set after the authors, like `teaserfigure`.
* `print-ccs`, `print-acmref`, `print-folios`: as `\settopmatter`.
* `link-emails`: acmart 2.20 renders e-mail addresses in the contact information as `mailto:` links; set `false` to mimic acmart ≤ 2.10.
* `thanks`: content (or an array, one per `\thanks`) printed above the contact information, closed with a period; “A note.” when anonymous.
* `authors-addresses`: like `\authorsaddresses{…}`, replaces the generated “Authors' Contact Information: …” text; `none` suppresses it (`\authorsaddresses{}`).
* `equation-numbers`: `"labelled"` (default: only displays with a label get a number, like `equation` vs. `\[ \]`), `"all"` or `"none"`.
* `citation-style`: `"numeric"` (default) or `"author-year"` (`\citestyle{acmauthoryear}`; required by PACMPL).
* `ref-style`: `"cleveref"` (default; `\ref`/`\cref`: only the number is a link, every heading in the appendix is an “Appendix”) or `"autoref"` (hyperref's `\autoref`: “Section 4.1” is one link; only top-level appendix headings are “Appendix”).
* `auto-delimiters`: `false` (default): like TeX, plain parentheses, brackets and bars keep their natural size; write `lr(…, size: 100%)` (or `#math.lr(size: …)`) for `\left…\right`. `true`: Typst's automatic growth of matched delimiters.
* `multiline-displays`: `"align"` (default; an unnumbered display with `\` rows is placed like amsmath's `align*`) or `"aligned"` (like `\[ \begin{aligned} … \end{aligned} \]`: one box). Start a display with `aligned` to choose the box for that display only.
* `caption-package`: whether the LaTeX document loads the `caption` package (directly or through `subcaption`), which changes the space above a caption set below a table. `auto` (default): yes if the document has subfigures.
* `doi-style`: `"doi"` (default; `doi:10.1145/…`, acmart ≥ 2.0) or `"url"` (`https://doi.org/10.1145/…`, as earlier acmart versions print DOIs).

Other exports: `text-width` (`\textwidth`), `tabcolsep`, the size commands and skips of `core.typ`, `baselineskip()` (of the current font size), and the helpers of `macros.typ` (below).

## Formats

acmart's formats (`\documentclass[<format>]{acmart}`) are listed in
`formats.typ` with what the class says about each: journal or proceedings
style, font size, columns, paper size and its `\geometry` call.
`format: "sigconf"` (or any other unimplemented format) stops with an error
naming the implemented ones.

Adding a format means: its `geometry` (page layout in TeX points, partly
measured from LaTeX output) and `implemented: true` in `formats.typ`, and the
format-specific parts of `lib.typ`, which are marked `acmsmall:` — base font
size and `core.typ`'s size table (10pt), heading styles, caption style, title
block (one column; two-column formats set it above both columns), running
heads and footers, and the first-page footnotes. A LaTeX build of a small
document in the new format is the reference to calibrate against (see
“Comparing with LaTeX” in the package's README.md).

## Bibliography

`csl/acm-numeric.csl` and `csl/acm-author-year.csl` reproduce
`ACM-Reference-Format.bst` (numeric resp. `\citestyle{acmauthoryear}`); the
template selects one through `citation-style` and lays out the list like
LaTeX's `thebibliography` (right-aligned `[n]` labels resp. a 10pt hanging
indent, 8/10pt type). As with hyperref, only the numbers / author-year texts of
citations are coloured links, not the brackets.

| LaTeX (natbib) | Typst |
|---|---|
| `\cite{a,b}` | `@a @b` (adjacent citations are grouped: [1, 3]) |
| `\citet{a}` | `#cite(<a>, form: "prose")` → Wu et al. [9] / Wu et al. [2020] |
| `\citeauthor{a}`, `\citeyear{a}` | `form: "author"`, `form: "year"` |
| `\cite[p.~5]{a}` | `@a[p. 5]` |
| `\cite{DBLP:conf/x/Y}` | `#cite(label("DBLP:conf/x/Y"))` (keys with `/` or `:` cannot use `@`) |
| `\nocite{*}` | `#bibliography("refs.bib", full: true)` |

Typst's bibliography engine (hayagriva) reads BibTeX differently from bibtex.
Load the bibliography with `acm-bibliography`, and the unmodified `.bib` file
of a LaTeX paper gives the same entries, in the same order — and, with numeric
citations, the same numbers:

```typ
#acm-bibliography(read("refs.bib"))             // \bibliography{refs}
#acm-bibliography(read("refs.bib"), full: true) // \nocite{*}
```

(Typst reads the file relative to your document, which is why you pass
`read(…)`.) It runs the text through `acm-bib`, which rewrites the fields that
`ACM-Reference-Format.bst` prints but hayagriva does not read:

* `articleno`, `numpages` → “Article 12 (June 2024), 20 pages”;
* `eprint` + `archivePrefix`/`eprinttype` + `primaryClass` → “arXiv:2602.22631 [cs.MS]” before the DOI;
* `location` of an `@inproceedings` → “In Proceedings of … (Boston, MA, USA)”;
* `howpublished` of a `@misc` → after the title (a `\url{…}` in it becomes the URL);
* `lastaccessed` → “Retrieved November 2, 2026 from https://…” (biblatex's `urldate`, which the bst ignores, is ignored);
* the bst's journal abbreviations (“Communications of the ACM” → “Commun. ACM”) and all its `@string` macros (`journal = pacmpl`, `toplas`, `cacm`, …);
* `organization` of an `@inproceedings` → “In CGO. IEEE, IEEE Press, 2–14.”;
* a DOI given as a web address (`https://doi.org/10.…`) → the bare DOI;
* name particles: “de Moura and Bjørner [1]” keeps the “de” in citations;
* “Ph. D. Dissertation” / “Master's thesis” for `@phdthesis` / `@mastersthesis`;
* `\_` in `url` and `doi`.

It also computes the bst's sort order (names as “von Last  initials”,
accents ignored, then year and title), which `acm-bibliography` sorts by:
Typst on its own sorts “de Moura” under M and “Köhler” after “Kourta”. A plain
`#bibliography(acm-bib(read("refs.bib")))` gets the field rewriting but
Typst's order; `#bibliography("refs.bib")` works too, without either.

Known differences: an author list ending in `and others` prints “and others”
instead of “et al.”; “Jean de la Fontaine, Jr.” loses the comma before
“Jr.”; `\noopsort` sorts correctly but is printed; and the rarer bst
features — `key` as the label of author-less entries, `distinctURL`,
`archived`, `advisor`, `eid`, `bookpages`, `issue`, `@presentation`,
`@periodical`, the organization/address of `@software`/`@dataset` — are not
reproduced.

With author-year citations, the works of one citation are listed in
bibliography order, as natbib does.

## How faithful is it?

* All lengths are expressed in TeX points (`tpt`, 1/72.27 in): page geometry
  (6.75 × 10 in, 46pt margins, 574pt text height, header/footer baselines),
  fonts and sizes (amsart's 10pt size table), skips around headings, lists,
  theorems, captions, displays and the first-page footnotes are taken from
  `acmart.cls`/`amsart.cls` and checked against LaTeX output.
* Typst lays lines out by stacking line boxes; the template fixes the line box
  to 0.86em above / 0.30em below the baseline and sets the leading so that
  baselines are exactly `\baselineskip` apart — 12pt for body text — even when
  lines contain ordinary inline math. Use the size helpers (`small`, …) so the
  leading is adjusted, too.
* pdfTeX's font expansion (microtype) is emulated with character-level
  justification (`par.justification-limits`); in our tests Typst then breaks
  ~90% of the lines at the same place as LaTeX.
* Display math is spaced like TeX's: for formulas of normal height the
  baseline of the display is `\abovedisplayskip` + `\baselineskip` below the
  previous baseline; the skips follow the font size (amsart: 0.35 ×
  `\baselineskip`), and a display that starts right of the end of the line
  before it gets TeX's short skips. Multi-line displays (`\` rows) are spaced
  like amsmath's `align*` (`\strut@` rows, `\openup\jot`) or as one `aligned`
  box (see `multiline-displays`). Row heights use TeX's metrics for ( ) [ ] |
  (Libertinus Math's outlines are 0.02em taller than newtxmath's boxes).
  Equation numbers sit where TeX's `\eqno` puts them (including the shift of
  wide displays, and microtype's protrusion of the closing parenthesis).
* Tables reproduce `tabular` + booktabs exactly: rule widths, `\aboverulesep`,
  `\belowrulesep`, `\cmidrule` trimming, row heights. A table with an explicit
  `inset` is left alone (only the booktabs rules are converted).
* Running heads and footers reproduce fancyhdr's details (strut depths,
  sentence spacing, the trailing space after “Anon.”).
* Floats: captions (`\abovecaptionskip`, strut), `\intextsep`,
  `\textfloatsep`, `\floatsep` between stacked floats and the position of
  top/bottom floats at the edges of the text block are LaTeX's. Table captions
  go above the table (acmart's rule); a caption placed below a table gets
  LaTeX's spacing for that case, too (with or without the `caption` package). In-text figures (`placement: none`, like
  `[h]`) assume the line before them has descenders (TeX uses the actual depth
  of that line, ±2pt), and the paragraph after them is indented.
* Headings directly after a heading get only the first heading's space below,
  as in LaTeX. Bookmarks: sections to subsubsections plus “Abstract”, like
  hyperref.
* Footnotes: rule, `\footnotesep`, mark size and position are LaTeX's; the
  last footnote line sits on the bottom of the text block.
* Remaining, unavoidable differences: LaTeX stretches all vertical glue to fill
  pages (acmart's `\@textbottom` has finite stretch), Typst does not; float
  placement and page breaking use different algorithms; Typst's math layout
  and Libertinus Math differ slightly from newtxmath; figures anchored on the
  first page are placed below the title block instead of being deferred to
  page 2 — move such figures further down in the source; on the first page
  of a non-`nonacm` paper, footnotes of the text appear below the copyright
  block (LaTeX puts them above “Authors' Contact Information”).

## Macros (`macros.typ`)

Equivalents of LaTeX packages and commands that the four ported papers use,
re-exported by the package (`lib.typ`), so the import of the package brings them in:

| LaTeX | Typst |
|---|---|
| `\indent`, `\textproc{…}`, `\fbox`, `\boxed`, `\shortstack` | `#indent`, `#textproc[…]`, `#fbox[…]`, `#boxed[…]`, `#shortstack(a, b)` |
| pifont `\ding{51}`, ✓/✗ | `#ding(51)`, `#cmark`, `#xmark` |
| natbib `\citep`, `\citet`, `\citeauthor`, `\citeyear` | `#citep(<a>, <b>)`, `#citet(<a>)`, `#citeauthor(<a>)`, `#citeyear(<a>)` |
| `\footnotemark` + `\footnotetext` | `#footnotemark("k")`, `#footnotetext("k")[…]` |
| `\mathit`, `\mathsf`, `\mathbf`, `\mathtt`, `\mathcal` (Latin Modern) | `mathit(…)`, `mathsf(…)`, `mathbf(…)`, `mathtt(…)`, `mathcal("R")` |
| text-like spaces in math (`\;` around words, relations, punctuation) | `tsp`, `reltsp`, `bintsp`, `punctsp`, `punctquad` |
| `\iff`, `\colon`, `\mid`, `\vert`, `\neg`, `::=` | `iff`, `tcolon`, `vmid`, `vert`, `neg`, `bnf` |
| `\ldots`, `\cdots` (amsmath spacing) | `ldots`, `ldotsb`, `cdots` |
| `\xrightarrow{…}`, `\big(` … `\Bigg)`, `\bigl`, `\bigr`, `\bigm` | `xrightarrow[…]`, `xto`, `big("(")`, `bigg`, `bigl`, `bigr`, `bigm` |
| mathpartir `\inferrule*[right=…]`, `mathpar` | `inferrule(label:, right:, star:, ..premises, conclusion)`, `mathpar(…)`, `mathpar-row`, `rule-name` |
| algorithmicx `algorithmic` / `algorithm` float, `\State`, `\If`, … | `algorithmic(…)`, `algorithm(body, caption:)`, `#show: ruled-algorithms` |
| listings `lstlisting`, minted `listing` float | `lstlisting(…)`, `listing(body, caption:)` |
| wrapfig | `wrapfig(fig, body, width:, side:)` |
| a tabular with changed `\tabcolsep` / size | `table(inset: tabular-inset(ncols, size:, baselineskip:, sep:))` |
| TeX box extents | `ink-extent(body)`, `with-clearance(extra, body)` |

The comment above each helper in `macros.typ` names the LaTeX it reproduces.

## Fonts and math fonts

acmart's fonts are Linux Libertine (serif), Linux Biolinum (sans) and
Inconsolata (mono): the template uses the OpenType versions (Libertine O,
Biolinum O, Inconsolata zi4) of exactly these fonts.

Math is the one place where an exact match is impossible. With **pdfLaTeX**
acmart loads `newtxmath` with the `libertine` option: Libertine letters plus
newtx symbols (`txsys`, `txmia`…) and TeX's math layout parameters for them —
an 8-bit font setup that has no OpenType equivalent. With **LuaLaTeX/XeLaTeX**
acmart itself (v2.20, `acmart.cls` lines 786–798) loads `unicode-math` with **Libertinus Math**
(`Scale=MatchUppercase`, which is 1.0 here) and takes `\mathcal` from **Latin
Modern Math**. The template follows acmart's own Unicode setup, so formulas
look like a LuaLaTeX build of acmart; compared with pdfLaTeX builds, glyph
shapes of a few symbols, fraction and sub/superscript positions differ
slightly (e.g. a display fraction is about 1pt shorter). See the acmart issue
tracker (e.g. issues 398, 441, 550, 574, 575) for the background of acmart's
math font choices.
