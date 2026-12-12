// =============================================================================
//  acmart for Typst: units, fonts and sizes (shared by lib.typ and macros.typ)
// =============================================================================

// -----------------------------------------------------------------------------
//  Units, fonts, colors
// -----------------------------------------------------------------------------

/// One TeX point (1/72.27 inch).
#let tpt = 1in / 72.27

#let font-serif = "Linux Libertine O"
#let font-sans = "Linux Biolinum O"
#let font-mono = "Inconsolatazi4"
#let font-math = "Libertinus Math"

/// The named colors defined by acmart.
#let acm-colors = (
  ACMBlue: cmyk(100%, 10%, 0%, 10%),
  ACMYellow: cmyk(0%, 16%, 100%, 0%),
  ACMOrange: cmyk(0%, 42%, 100%, 1%),
  ACMRed: cmyk(0%, 90%, 86%, 0%),
  ACMLightBlue: cmyk(49%, 1%, 0%, 0%),
  ACMGreen: cmyk(20%, 0%, 100%, 19%),
  ACMPurple: cmyk(55%, 100%, 0%, 15%),
  ACMDarkBlue: cmyk(100%, 58%, 0%, 21%),
)

// -----------------------------------------------------------------------------
//  Font sizes (amsart, 10pt option) and the vertical rhythm
// -----------------------------------------------------------------------------
//
// LaTeX places consecutive lines exactly \baselineskip apart. Typst instead
// stacks line boxes (whose extent is given by `top-edge`/`bottom-edge`) and puts
// `leading` between them. We fix the line box to 0.86em above and 0.30em below
// the baseline (generous enough for ordinary inline math) and choose the leading
// so that baselines end up exactly \baselineskip apart.

/// (font size, baselineskip) in TeX points, per LaTeX size command.
#let sizes = (
  tiny: (6, 7),
  scriptsize: (7, 8),
  footnotesize: (8, 10),
  small: (9, 11),
  normalsize: (10, 12),
  large: (10.95, 13),
  Large: (12, 14),
  LARGE: (14.4, 17),
  huge: (17.28, 20),
  Huge: (20.74, 24),
)

#let edge-top = 0.86
#let edge-bottom = 0.3

/// Leading (gap between line boxes) that yields the LaTeX baselineskip.
#let leading-for(size, baselineskip) = baselineskip - (edge-top + edge-bottom) * size

#let size-leading(name) = {
  let (s, b) = sizes.at(name)
  leading-for(s * tpt, b * tpt)
}

/// Typesets `body` in one of the LaTeX sizes, e.g. `fontsize("small")[...]`.
#let fontsize(name, body) = {
  let (s, b) = sizes.at(name)
  let lead = leading-for(s * tpt, b * tpt)
  set text(size: s * tpt)
  set par(leading: lead, spacing: lead)
  body
}

#let tiny = fontsize.with("tiny")
#let scriptsize = fontsize.with("scriptsize")
#let footnotesize = fontsize.with("footnotesize")
#let small = fontsize.with("small")
#let normalsize = fontsize.with("normalsize")
#let large = fontsize.with("large")
#let Large = fontsize.with("Large")
#let LARGE = fontsize.with("LARGE")
#let huge = fontsize.with("huge")
#let Huge = fontsize.with("Huge")

/// Converts a TeX vertical skip between two lines of size `size` into the
/// Typst block spacing that reproduces the same baseline-to-baseline distance.
#let texskip(amount, size: "normalsize") = amount + size-leading(size)

/// \smallskip, \medskip, \bigskip (amsart: 0.7·baselineskip based).
#let smallskip = v(texskip(2.1 * tpt), weak: true)
#let medskip = v(texskip(4.2 * tpt), weak: true)
#let bigskip = v(texskip(8.4 * tpt), weak: true)

// Font family switches (as in \sffamily, \ttfamily, \scshape …)
#let textsf(body) = text(font: font-sans, body)
#let textrm(body) = text(font: font-serif, body)
#let texttt(body) = text(font: font-mono, body)
// (in math, text is set in the math font unless a font is given: \textsc
// takes the font of the surrounding text, i.e. the serif)
#let textsc(body) = context {
  let f = if type(text.font) == array { text.font.first() } else { text.font }
  if type(f) == dictionary { f = f.name }
  if type(f) == str and lower(f) == lower(font-math) {
    text(font: font-serif, smallcaps(body))
  } else { smallcaps(body) }
}

#let tabcolsep = 5 * tpt // amsart: \tabcolsep = \labelsep = 5pt

/// The \baselineskip of the current font size (from the size table; sizes
/// that are not in it get 1.2 × the size).
#let baselineskip() = {
  let s = text.size
  for (_, (sz, b)) in sizes { if calc.abs((sz * tpt - s) / tpt) < 0.01 { return b * tpt } }
  1.2 * s
}
