// Definitions shared by main.typ and the files in sections/.
//
// Typst's #include does not pass definitions on to the included file, so every
// file in sections/ starts with
//   #import "../paper.typ": *
// and so gets the acmart functions (theorem, proof, anon, toprule, …) and the
// macros below.

#import "acmart/lib.typ": *

// Your own macros go here, like \newcommand in LaTeX. For example, the name of
// your system, set in small capitals: write #name in the text.
#let name = textsc[Tool]
