# acmart for Typst, version 0.1.0 (copied 2026-12-11)

This folder is a copy of the acmart Typst package, which reproduces the LaTeX
acmart class (format acmsmall). The paper imports it with

    #import "acmart/lib.typ": *

**Do not edit the files here.** Problems with the layout are fixed in the
package, and the copy is then replaced as a whole (`tools/new-paper.sh
--update` in the package's folder). The paper keeps this copy until then, so
a finished paper does not change when the package does.

The documentation is [MANUAL.md](MANUAL.md): the LaTeX commands and their
Typst counterparts, all options of `acmart.with(…)`, the bibliography, and
the helpers for LaTeX packages (mathpartir, booktabs, algorithmicx, …).
