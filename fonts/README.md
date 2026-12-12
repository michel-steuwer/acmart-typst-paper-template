# Fonts

The fonts of the LaTeX acmart class, as OpenType files. Typst finds them with
`--font-path fonts` (the Makefile and the VS Code settings pass it); you do
not need to install them.

| Files | Family | Used for | License |
|---|---|---|---|
| `LinLibertine_*.otf` | Linux Libertine O 5.3 (+ Display, Initials, Mono) | body text | GPL with font exception, or SIL OFL 1.1 ([LICENSE-Libertine-GPL.txt](LICENSE-Libertine-GPL.txt)) |
| `LinBiolinum_*.otf` | Linux Biolinum O 1.3 (+ Keyboard) | title, headings, captions | as Linux Libertine |
| `Inconsolatazi4-*.otf` | Inconsolata zi4 1.015 | code (`\texttt`) | SIL OFL 1.1 ([LICENSE-Inconsolata-OFL.txt](LICENSE-Inconsolata-OFL.txt)) |
| `LibertinusMath-Regular.otf` | Libertinus Math 7.051 | math (as acmart with LuaLaTeX) | SIL OFL 1.1 ([LICENSE-Libertinus-OFL.txt](LICENSE-Libertinus-OFL.txt)) |
| `latinmodern-math.otf` | Latin Modern Math 1.959 | `\mathcal` | GUST Font License ([LICENSE-LatinModern-GUST.txt](LICENSE-LatinModern-GUST.txt)) |

They are the versions that TeX Live 2026 ships (packages `libertine`,
`inconsolata`, `libertinus-fonts`, `lm-math`). The licenses allow copying them along with a
document; the GPL's font exception means that embedding them in a PDF does not
put the PDF under the GPL.

A paper that needs another font (for example for names in other scripts) can
put its `.otf`/`.ttf` files here as well.
