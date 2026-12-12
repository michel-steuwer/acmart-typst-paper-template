# An ACM paper in Typst

This repository is a paper in ACM's `acmsmall` format (PACMPL, TOPLAS and
other ACM journals). It is written in [Typst](https://typst.app), a typesetting
system that does what LaTeX does, with a simpler markup and compile times of
about a second. The template in `acmart/` reproduces the LaTeX acmart class,
so the PDF looks like one made with LaTeX.

Everything needed to build the paper is in this repository, including the
fonts. You need to install only Typst, and ideally an editor extension for
it.

## What to install

1. **Typst 0.15 or newer** (the command-line program `typst`):

   | System | Command |
   |---|---|
   | macOS | `brew install typst` (with [Homebrew](https://brew.sh)) |
   | Windows | `winget install --id Typst.Typst` |
   | Linux | your distribution's package (versions on [Repology](https://repology.org/project/typst/versions)), `snap install typst`, or a binary from the [releases page](https://github.com/typst/typst/releases) |
   | anywhere with Rust | `cargo install --locked typst-cli` |

   Check with `typst --version`: it should say 0.15 or higher. Package managers
   sometimes lag behind; the releases page always has the latest version.

2. **An editor with live preview** (recommended): [VS Code](https://code.visualstudio.com)
   (or a fork such as VSCodium or Cursor) with the **Tinymist** extension
   (`myriad-dreamin.tinymist`). VS Code offers to install it when you open this
   folder. Tinymist shows the PDF next to the source and updates it as you
   type, completes commands, labels and citation keys, and jumps from a click
   in the preview to the source line. This repository's `.vscode/settings.json`
   tells it to use the fonts in `fonts/`.

   Tinymist also works as a language server in other editors (Neovim, Emacs,
   Helix, Zed, …; see [its documentation](https://myriad-dreamin.github.io/tinymist/)).
   Or use any editor with `make watch` and a PDF viewer that reloads files
   when they change (Skim on macOS, SumatraPDF on Windows, Okular or Zathura on Linux).

3. **make** (optional): already there on Linux, and on macOS with the Xcode
   command line tools (`xcode-select --install`). Without it, run the `typst`
   commands below yourself.

You do *not* need LaTeX, or to install fonts or Typst packages.

## Building the paper

| Command | What it builds |
|---|---|
| `make` | the draft, with line numbers for discussing it → `main.pdf` |
| `make watch` | the draft, rebuilt whenever you save a file (stop with Ctrl-C) |
| `make submission` | the anonymous version for reviewing, with line numbers → `main-submission.pdf` |
| `make camera-ready` | the final version → `main-camera-ready.pdf` |
| `make sample` | the sample paper (see below) → `sample.pdf` |

Without make (for example on Windows):

```sh
typst compile --font-path fonts --ignore-system-fonts main.typ
typst watch   --font-path fonts --ignore-system-fonts main.typ
typst compile --font-path fonts --ignore-system-fonts --input mode=submission main.typ main-submission.pdf
```

`--font-path fonts` makes Typst use the fonts in this repository;
`--ignore-system-fonts` makes sure that no font installed on your computer is
used instead, so the PDF is the same on everyone's computer.

**In VS Code:** open this folder (*File → Open Folder*, not just a file),
open `main.typ` and click the preview button at the top right of the editor
(or search for “preview” in the command palette). Then run the command
*Typst Pin Main* (search for “pin main”) once while `main.typ` is the open
file: Tinymist then always compiles the whole paper while you work on a file
in `sections/`, instead of trying to compile that file on its own. The
preview shows the draft version.

## The files

```
main.typ         title, authors, abstract, ACM metadata; includes the sections
paper.typ        definitions shared by all files: the acmart import and your own macros
sections/        the sections, one file each
figures/         images: SVG, PDF, PNG or JPEG
refs.bib         the bibliography, an ordinary BibTeX file (as used with LaTeX)
sample.typ       a sample paper showing most features (sample.bib is its bibliography)
acmart/          the template: do not edit (see acmart/README.md)
fonts/           the fonts of the ACM template (see fonts/README.md)
Makefile         the build commands
```

Edit `main.typ`, `paper.typ`, `sections/`, `figures/` and `refs.bib`. Once
you no longer need the sample, delete `sample.typ` and `sample.bib`.

**Three things that differ from LaTeX:**

* *Every file in `sections/` starts with `#import "../paper.typ": *`.*
  Typst's `#include` does not pass definitions on to the included file, so
  without the import a section cannot use `#theorem`, `#anon` or your macros.
  A new section file needs this line and an `#include` line in `main.typ`.
* *Paths are relative to the file they are written in,* unless they start with
  `/`, which means the folder of `main.typ`. So write `image("/figures/x.svg")`
  in a section file.
* *Definitions must come before their use,* in each file. Typst has no second
  run as LaTeX has; it resolves references and citations by itself, however,
  so you never need to compile twice.

## Typst for LaTeX users

Start with the official [guide for LaTeX users](https://typst.app/docs/guides/guide-for-latex-users/)
(20 minutes); the [tutorial](https://typst.app/docs/tutorial/) and the
[reference](https://typst.app/docs/reference/) cover the rest. For everything
ACM-specific (author lists, CCS concepts, theorems, inference rules,
algorithms, listings, anonymization, the bibliography) see
**[acmart/MANUAL.md](acmart/MANUAL.md)**, which lists each LaTeX command
next to its Typst counterpart. `sample.typ` shows most of them in use, and
the files in `sections/` show the common ones.

The everyday things:

| LaTeX | Typst |
|---|---|
| `\section{Intro}\label{sec:intro}` | `= Intro <sec:intro>` |
| `\subsection{…}`, `\subsubsection{…}`, `\paragraph{…}` | `== …`, `=== …`, `==== …` |
| `\emph{x}`, `\textbf{x}`, `\texttt{x}` | `_x_`, `*x*`, `` `x` `` |
| `\cite{knuth84}`, `\citet{knuth84}` | `@knuth84`, `#cite(<knuth84>, form: "prose")` |
| `\cref{sec:intro}`, `\ref{sec:intro}` | `@sec:intro` (“Section 1”), `@sec:intro[]` (“1”) |
| `\footnote{…}` | `#footnote[…]` |
| `itemize` / `enumerate` | lines starting with `- ` / `+ ` (indent for nesting) |
| `$x^2$`, `\[ x^2 \]` | `$x^2$`, `$ x^2 $` (spaces inside the dollars make a display) |
| `equation` with `\label{eq:x}` | `$ … $ <eq:x>` (numbered because of the label) |
| `\alpha`, `\to`, `\mathbb{N}`, `\text{if}` | `alpha`, `->`, `NN`, `"if"` |
| `\frac{a}{b}`, `x_{ij}` | `a / b` (or `frac(a, b)`), `x_(i j)` |
| `\begin{figure}[t] … \end{figure}` | `#figure(…, caption: […], placement: top) <fig:x>` |
| `\includegraphics[width=.5\linewidth]{f}` | `image("/figures/f.svg", width: 50%)` |
| `\url{…}`, `\href{u}{text}` | `#link("…")`, `#link("u")[text]` |
| `~`, `--`, `---`, ``` ``quotes'' ``` | `~`, `--`, `---`, `"quotes"` |
| `% comment` | `// comment` or `/* … */` (`%` is just a percent sign) |
| `\newcommand{\name}{\textsc{Tool}}` | `#let name = textsc[Tool]` in `paper.typ`, used as `#name` |
| `\begin{theorem} … \end{theorem}`, `proof` | `#theorem[…]`, `#proof[…]` |
| `\appendix` | `#show: appendix` |

To write `#`, `$`, `*`, `_`, `@`, `<` or a backtick literally, put a
backslash before it (`\#`). In math, letters written together form one name,
so write `$a b$` for a product, not `$ab$`. Citation keys with `:` or `/`
(e.g. from DBLP) are written `#cite(label("DBLP:conf/pldi/X21"))`.

When something goes wrong, Typst's error message points to the line; the
[Typst forum](https://forum.typst.app) and the documentation's search help
with the rest.

## Writing together

* Pull before you start, commit and push small steps.
* One sentence per line keeps diffs readable and merge conflicts rare.
* The PDFs are not committed (see `.gitignore`); everyone builds their own.
  GitHub also builds them on every push (`.github/workflows/build.yml`):
  under *Actions*, open the run of a commit and download the PDFs under
  *Artifacts*. GitHub deletes them after 90 days.
* Text that would reveal the authors (“in our earlier work [12]”) goes into
  `#anon[…]`; it is replaced by “ANONYMIZED” in the submission.
* Figures need alt text (`image(…, alt: "…")`): ACM requires descriptions of
  all figures for accessibility.

## Submitting

* **Submission:** `make submission`, and check `main-submission.pdf`: no
  author names, no acknowledgments, no `#anon` text.
* **Camera-ready:** fill in the publication data in `main.typ` from the ACM
  rights form (journal, volume, number, article, DOI, copyright, received
  dates) and run `make camera-ready`.
* ACM's publication system (TAPS) takes LaTeX or Word sources, not PDFs.
  Check with the venue how the final version is to be delivered before
  relying on the Typst PDF for it.

## The template

`acmart/` is a copy of the acmart Typst template, kept in this repository on
purpose: the paper never changes because the template changed. Its version
is in `acmart/README.md`. If you find a place where the layout differs from
LaTeX's acmart, tell whoever maintains the template rather than editing
`acmart/`: it is fixed there and then copied into the papers that want the
fix.

Typst also has a web app, [typst.app](https://typst.app), with live
collaboration. You can upload this whole folder there (including `acmart/`
and `fonts/`), but keeping it in step with this git repository is then up
to you.
