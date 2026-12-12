// =============================================================================
//  The formats of acmart: \documentclass[<format>]{acmart}
//
//  Data from acmart.cls (v2.20). `implemented: true` marks the formats this
//  package typesets; the entries of the others record what the class says
//  about them, as the starting point for adding them (README: "Adding a
//  format").
//
//  Common fields:
//    implemented  this package can typeset the format
//    journal      \if@ACM@journal: journal-style title block, running heads,
//                 footer, bibstrip and "Additional Key Words and Phrases"
//    font-size    \ACM@fontsize, the amsart size option (in pt)
//    columns      1, or 2 (\twocolumn[title block])
//    paper        (width, height)
//    latex-geometry  the class's \geometry call
//  Implemented formats also carry `geometry`, the page layout in TeX points,
//  partly measured from LaTeX output.
// =============================================================================

#import "core.typ": tpt

#let acm-formats = (
  manuscript: (
    implemented: false,
    journal: true,
    font-size: 9,
    columns: 1,
    paper: (8.5in, 11in),
    latex-geometry: "letterpaper, head=13pt, marginparwidth=6pc, heightrounded",
  ),
  acmsmall: (
    implemented: true,
    journal: true,
    font-size: 10,
    columns: 1,
    paper: (6.75in, 10in),
    latex-geometry: "twoside, includeheadfoot, head=13pt, foot=2pc, paperwidth=6.75in, paperheight=10in, top=58pt, bottom=44pt, inner=46pt, outer=46pt, marginparwidth=2pc, heightrounded",
    geometry: (
      paper-width: 6.75in,
      paper-height: 10in,
      margin-x: 46 * tpt,
      body-top: 85 * tpt, // 58pt top + 13pt head + 14pt headsep
      text-height: 574 * tpt,
      topskip: 10 * tpt,
      head-baseline: 68 * tpt, // measured from LaTeX output
      foot-baseline: 683 * tpt, // body bottom (659pt) + footskip (24pt)
      linecount-x: 20 * tpt, // \put(-26,-22) relative to the header
      linecount-y: 93.72 * tpt,
    ),
  ),
  acmlarge: (
    implemented: false,
    journal: true,
    font-size: 10,
    columns: 1,
    paper: (8.5in, 11in),
    latex-geometry: "twoside, includeheadfoot, head=13pt, foot=2pc, paperwidth=8.5in, paperheight=11in, top=78pt, bottom=114pt, inner=81pt, outer=81pt, marginparwidth=4pc, heightrounded",
  ),
  acmtog: (
    implemented: false,
    journal: true,
    font-size: 9,
    columns: 2,
    paper: (8.5in, 11in),
    latex-geometry: "twoside, includeheadfoot, head=13pt, foot=2pc, paperwidth=8.5in, paperheight=11in, columnsep=24pt, top=52pt, bottom=75pt, inner=52pt, outer=52pt, marginparwidth=2pc, heightrounded",
  ),
  sigconf: (
    implemented: false,
    journal: false,
    font-size: 9,
    columns: 2,
    paper: (8.5in, 11in),
    latex-geometry: "twoside, includeheadfoot, head=13pt, paperwidth=8.5in, paperheight=11in, columnsep=2pc, top=57pt, bottom=73pt, inner=54pt, outer=54pt, marginparwidth=2pc, heightrounded",
  ),
  sigplan: (
    implemented: false,
    journal: false,
    font-size: 10,
    columns: 2,
    paper: (8.5in, 11in),
    latex-geometry: "twoside, includeheadfoot=false, head=13pt, paperwidth=8.5in, paperheight=11in, columnsep=2pc, top=1in, bottom=1in, inner=0.75in, outer=0.75in, marginparwidth=2pc, heightrounded",
  ),
  acmengage: (
    implemented: false,
    journal: false,
    font-size: 10,
    columns: 2,
    paper: (8.5in, 11in),
    latex-geometry: "twoside, includeheadfoot, head=13pt, paperwidth=8.5in, paperheight=11in, columnsep=2pc, top=57pt, bottom=73pt, inner=54pt, outer=54pt, marginparwidth=2pc, heightrounded",
  ),
  acmcp: (
    implemented: false,
    journal: true,
    font-size: 9,
    columns: 1,
    paper: (6.75in, 10in),
    latex-geometry: "twoside, includeheadfoot, head=13pt, foot=2pc, paperwidth=6.75in, paperheight=10in, top=58pt, bottom=44pt, inner=46pt, outer=46pt, marginparwidth=2pc, heightrounded",
  ),
  "sigchi-a": (
    implemented: false,
    journal: false,
    font-size: 10,
    columns: 1,
    paper: (11in, 8.5in),
    latex-geometry: "head=13pt, paperwidth=11in, paperheight=8.5in, includeheadfoot, marginparsep=72pt, marginparwidth=170pt, columnsep=20pt, top=72pt, bottom=72pt, left=314pt, right=72pt",
    retired: true, // the class warns: legacy documents only
  ),
)

/// Formats the class replaces (with a warning) by another one.
#let acm-format-aliases = (siggraph: "sigconf", sigchi: "sigconf")

/// The record of `format` (after aliases); fails for unknown formats and
/// for formats this package does not implement yet.
#let acm-format(format) = {
  let name = acm-format-aliases.at(format, default: format)
  assert(
    name in acm-formats,
    message: "acmart: unknown format \"" + format + "\"; acmart's formats are " + acm-formats.keys().join(", ") + " (and the obsolete siggraph and sigchi)",
  )
  let f = acm-formats.at(name)
  assert(
    f.implemented,
    message: "acmart: format \"" + name + "\" is not implemented yet; implemented: "
      + acm-formats.pairs().filter(((k, v)) => v.implemented).map(((k, v)) => k).join(", "),
  )
  f + (name: name)
}
