// =============================================================================
//  acmart for Typst
//  A faithful re-implementation of the LaTeX `acmart` class (v2.20) for Typst.
//  Formats (\documentclass[<format>]{acmart}) are described in formats.typ;
//  implemented: acmsmall (PACMPL, TOPLAS, … and review copies). Code that
//  holds for acmsmall only is marked "acmsmall:".
//
//  All dimensions are expressed in TeX points (1/72.27 in) — `tpt` below — so
//  that every length matches the LaTeX class exactly (Typst's `pt` is 1/72 in).
// =============================================================================

#import "core.typ": *
#import "macros.typ": *
#import "bib-data.typ": bst-journal-abbrev, bst-macros
#import "journals.typ": journals
#import "metrics.typ": tfm-classes
#import "formats.typ": acm-formats, acm-format


/// \textwidth of acmsmall (the page geometry is in formats.typ)
#let text-width = acm-formats.acmsmall.geometry.paper-width - 2 * acm-formats.acmsmall.geometry.margin-x

// -----------------------------------------------------------------------------
//  Copyright texts
// -----------------------------------------------------------------------------

#let copyright-owner(mode) = (
  "none": none,
  acmcopyright: [ACM.],
  acmlicensed: [Copyright held by the owner/author(s). Publication rights licensed to ACM.],
  rightsretained: [Copyright held by the owner/author(s).],
  usgov: none,
  usgovmixed: [Copyright held by the owner/author(s).],
  cagov: [Copyright Crown in Right of Canada.],
  cagovmixed: [Copyright held by the owner/author(s).],
  licensedusgovmixed: [Copyright held by the owner/author(s). Publication rights licensed to ACM.],
  licensedcagov: [Copyright held by the owner/author(s).],
  licensedcagovmixed: [Copyright held by the owner/author(s). Publication rights licensed to ACM.],
  othergov: [Copyright held by the owner/author(s).],
  licensedothergov: [Copyright held by the owner/author(s). Publication rights licensed to ACM.],
  iw3c2w3: [IW3C2 (International World Wide Web Conference Committee), published under Creative Commons CC-BY~4.0 License.],
  iw3c2w3g: [IW3C2 (International World Wide Web Conference Committee), published under Creative Commons CC-BY-NC-ND~4.0 License.],
  cc: [Copyright held by the owner/author(s).],
).at(mode)

#let copyright-permission(mode, cc-type: "by", cc-version: "4.0") = {
  let andor = [and#h(.5 * tpt)/or]
  let ownerauthor = [owner#h(.5 * tpt)/author(s)]
  let standard = [Permission to make digital or hard copies of all or part of this work for personal or classroom use is granted without fee provided that copies are not made or distributed for profit or commercial advantage and that copies bear this notice and the full citation on the first page.]
  (
    "none": none,
    acmcopyright: [#standard Copyrights for components of this work owned by others than ACM must be honored. Abstracting with credit is permitted. To copy otherwise, or republish, to post on servers or to redistribute to lists, requires prior specific permission #andor a fee. Request permissions from permissions\@acm.org.],
    acmlicensed: [#standard Copyrights for components of this work owned by others than the author(s) must be honored. Abstracting with credit is permitted. To copy otherwise, or republish, to post on servers or to redistribute to lists, requires prior specific permission #andor a fee. Request permissions from permissions\@acm.org.],
    rightsretained: [#standard Copyrights for third-party components of this work must be honored. For all other uses, contact the #ownerauthor.],
    usgov: [This paper is authored by an employee(s) of the United States Government and is in the public domain. Non-exclusive copying or redistribution is allowed, provided that the article citation is given and the authors and agency are clearly identified as its source. Request permissions from #ownerauthor.],
    usgovmixed: [ACM acknowledges that this contribution was authored or co-authored by an employee, contractor, or affiliate of the United States government. As such, the United States government retains a nonexclusive, royalty-free right to publish or reproduce this article, or to allow others to do so, for government purposes only. Request permissions from #ownerauthor.],
    cagov: [This article was authored by employees of the Government of Canada. As such, the Canadian government retains all interest in the copyright to this work and grants to ACM a nonexclusive, royalty-free right to publish or reproduce this article, or to allow others to do so, provided that clear attribution is given both to the authors and the Canadian government agency employing them. Permission to make digital or hard copies for personal or classroom use is granted. Copies must bear this notice and the full citation on the first page. Copyrights for components of this work owned by others than the Canadian Government must be honored. To copy otherwise, distribute, republish, or post, requires prior specific permission and/or a fee. Request permissions from #ownerauthor.],
    cagovmixed: [ACM acknowledges that this contribution was co-authored by an affiliate of the national government of Canada. As such, the Crown in Right of Canada retains an equal interest in the copyright. Reprints must include clear attribution to ACM and the author’s government agency affiliation. Permission to make digital or hard copies for personal or classroom use is granted. Copies must bear this notice and the full citation on the first page. Copyrights for components of this work owned by others than ACM must be honored. To copy otherwise, distribute, republish, or post, requires prior specific permission and/or a fee. Request permissions from #ownerauthor.],
    licensedusgovmixed: [Publication rights licensed to ACM. ACM acknowledges that this contribution was authored or co-authored by an employee, contractor or affiliate of the United States government. As such, the Government retains a nonexclusive, royalty-free right to publish or reproduce this article, or to allow others to do so, for Government purposes only. Request permissions from #ownerauthor.],
    licensedcagov: [This article was authored by employees of the Government of Canada. As such, the Canadian government retains all interest in the copyright to this work and grants to ACM a nonexclusive, royalty-free right to publish or reproduce this article, or to allow others to do so, provided that clear attribution is given both to the authors and the Canadian government agency employing them. Permission to make digital or hard copies for personal or classroom use is granted. Copies must bear this notice and the full citation on the first page. Copyrights for components of this work owned by others than the Canadian Government must be honored. To copy otherwise, distribute, republish, or post, requires prior specific permission and/or a fee. Request permissions from #ownerauthor.],
    licensedcagovmixed: [Publication rights licensed to ACM. ACM acknowledges that this contribution was authored or co-authored by an employee, contractor or affiliate of the national government of Canada. As such, the Government retains a nonexclusive, royalty-free right to publish or reproduce this article, or to allow others to do so, for Government purposes only. Request permissions from #ownerauthor.],
    othergov: [ACM acknowledges that this contribution was authored or co-authored by an employee, contractor or affiliate of a national government. As such, the Government retains a nonexclusive, royalty-free right to publish or reproduce this article, or to allow others to do so, for Government purposes only. Request permissions from #ownerauthor.],
    licensedothergov: [Publication rights licensed to ACM. ACM acknowledges that this contribution was authored or co-authored by an employee, contractor or affiliate of a national government. As such, the Government retains a nonexclusive, royalty-free right to publish or reproduce this article, or to allow others to do so, for Government purposes only. Request permissions from #ownerauthor.],
    iw3c2w3: [This paper is published under the Creative Commons Attribution~4.0 International (CC-BY~4.0) license. Authors reserve their rights to disseminate the work on their personal and corporate Web sites with the appropriate attribution.],
    iw3c2w3g: [This paper is published under the Creative Commons Attribution-NonCommercial-NoDerivs~4.0 International (CC-BY-NC-ND~4.0) license. Authors reserve their rights to disseminate the work on their personal and corporate Web sites with the appropriate attribution.],
    cc: {
      let url = if cc-type == "zero" { "https://creativecommons.org/publicdomain/zero/1.0" } else {
        "https://creativecommons.org/licenses/" + cc-type + "/" + cc-version
      }
      let name = (
        zero: "CC0 1.0 Universal",
        by: "Attribution",
        by-sa: "Attribution-ShareAlike",
        by-nd: "Attribution-NoDerivatives",
        by-nc: "Attribution-NonCommercial",
        by-nc-sa: "Attribution-NonCommercial-ShareAlike",
        by-nc-nd: "Attribution-NonCommercial-NoDerivatives",
      ).at(cc-type)
      let version = if cc-type == "zero" { "" } else if cc-version == "4.0" { " 4.0 International" } else { " 3.0 Unported" }
      // doclicense's 88x31 badge, 5ex high, on its own line
      link(url, box(image("images/cc/doclicense-CC-" + cc-type + "-88x31.pdf", height: 5 * 3.43 * tpt)))
      linebreak()
      link(url)[This work is licensed under a Creative Commons #name#version License.]
    },
  ).at(mode)
}

// -----------------------------------------------------------------------------
//  Small helpers
// -----------------------------------------------------------------------------

#let month-names = (
  "January", "February", "March", "April", "May", "June",
  "July", "August", "September", "October", "November", "December",
)

/// "A", "A and B", "A, B, and C" — LaTeX's \andify.
#let andify(items) = {
  let items = items.filter(x => x != none)
  if items.len() == 0 { none } else if items.len() == 1 { items.first() } else if items.len() == 2 {
    items.join(" and ")
  } else {
    items.join(", ", last: ", and ")
  }
}

#let as-array(x) = if x == none { () } else if type(x) == array { x } else { (x,) }

/// Content → plain string (best effort), e.g. for PDF metadata.
#let _plain(it) = {
  if it == none { "" } else if type(it) == str { it } else if type(it) == content {
    if it.has("text") { if type(it.text) == str { it.text } else { _plain(it.text) } } else if it.has("child") { _plain(it.child) } else if it.has("children") { it.children.map(_plain).join() } else if it.has("body") {
      _plain(it.body)
    } else if it == [ ] { " " } else { "" }
  } else { str(it) }
}
/// Content → plain string (zero-width characters removed).
#let plain(it) = _plain(it).replace(regex("[\u{200B}-\u{200D}\u{2060}\u{FEFF}\u{00AD}]"), "")

/// Content → plain string with "\n" for line breaks.
#let plain-lines(it) = {
  if it == none { "" } else if type(it) == str { it } else if type(it) == content {
    if it.func() == linebreak { "\n" } else if it.has("text") {
      if type(it.text) == str { it.text } else { plain-lines(it.text) }
    } else if it.has("children") { it.children.map(plain-lines).join() } else if it.has("body") {
      plain-lines(it.body)
    } else if it == [ ] { " " } else { "" }
  } else { str(it) }
}

// TeX heights and depths (em) of the title-block fonts: char -> value
#let tfm-tables = {
  let out = (:)
  for (name, f) in tfm-classes {
    let (h, d) = ((:), (:))
    for (v, cs) in f.heights { for c in cs.clusters() { h.insert(c, v) } }
    for (v, cs) in f.depths { for c in cs.clusters() { d.insert(c, v) } }
    out.insert(name, (h: h, d: d))
  }
  out
}

/// TeX's height and depth (em) of a line of text in one of the title-block
/// fonts ("title", "sans", "serif"); unknown characters count as capitals.
#let tfm-extent(font, s) = {
  let t = tfm-tables.at(font)
  let (h, d) = (0.0, 0.0)
  if s == none { return (h: h, d: d) }
  for c in s.clusters() {
    if c == " " { continue }
    h = calc.max(h, t.h.at(c, default: t.h.at("H")))
    d = calc.max(d, t.d.at(c, default: 0.0))
  }
  (h: h, d: d)
}

/// The lines a ragged-right paragraph of plain text breaks into (greedy, as
/// Typst breaks non-justified text). `fmt` styles a string for measuring.
/// Needs context.
#let greedy-lines(s, width, fmt) = {
  let lines = ()
  for para in s.split("\n") {
    let cur = ""
    for w in para.split(" ").filter(w => w != "") {
      let cand = if cur == "" { w } else { cur + " " + w }
      if cur != "" and measure(fmt(cand)).width > width { lines.push(cur); cur = w } else { cur = cand }
    }
    lines.push(cur)
  }
  lines
}

/// ZapfDingbats' envelope (\ding{41}) at 8pt, drawn: the fonts available to
/// Typst have none that looks like it (measured from pdfLaTeX output)
#let envelope = box(width: 5.5pt, height: 4.42pt, {
  let s = 0.15pt
  let (x0, x1, y0, y1) = (0.355pt, 5.155pt, 0.075pt, 3.255pt)
  place(top + left, rect(width: x1 - x0, height: y1 - y0, stroke: s), dx: x0, dy: y0)
  place(top + left, line(start: (x0, y0), end: (x1, y1), stroke: s))
  place(top + left, line(start: (x0, y1), end: (x1, y0), stroke: s))
  place(top + left, dx: (x0 + x1) / 2 - 0.66pt, dy: (y0 + y1) / 2 - 0.66pt, circle(radius: 0.66pt, fill: black, stroke: none))
})

/// Footnote symbols used for title/author notes (\@fnsymbol).
#let fnsymbol(n) = ("∗", "†", "‡", "§", "¶", "‖", "∗∗", "††", "‡‡").at(n - 1)

// Global settings that helper functions (anon, acks, …) need to see.
#let acm-config = state("acmart-config", (anonymous: false, review: false, screen: false))

/// \anon[replacement]{text}: hides `body` in anonymous mode.
#let anon(body, replacement: [ANONYMIZED]) = context {
  if acm-config.get().anonymous { text(fill: acm-colors.ACMOrange, replacement) } else { body }
}

/// \begin{anonsuppress}…\end{anonsuppress}
#let anonsuppress(body) = context { if not acm-config.get().anonymous { body } }

/// \begin{screenonly} / \begin{printonly}
#let screenonly(body) = context { if acm-config.get().screen { body } }
#let printonly(body) = context { if not acm-config.get().screen { body } }

// -----------------------------------------------------------------------------
//  Theorem-like environments (acmplain / acmdefinition styles)
// -----------------------------------------------------------------------------

/// Builds a theorem-like environment. Environments sharing `counter` share
/// their numbering (as \newtheorem{lemma}[theorem]{Lemma}). Numbers are
/// prefixed with the section number if `within: "section"` (the default,
/// matching acmart's \newtheorem{theorem}{Theorem}[section]).
/// (`within: none` for \newtheorem{claim}{Claim} without [section])
#let acm-in-appendix = state("acm-in-appendix", false)
#let new-theorem(name, supplement, style: "plain", counter: "theorem", within: "section") = {
  let kind = "acm-thm-" + counter
  (title: none, body) => figure(
    kind: kind,
    supplement: supplement,
    // \thesection.n ("2.1"; in the appendix "A.1"). As with
    // \newtheorem{…}[section], n restarts at every numbered top-level
    // heading (not at unnumbered ones, as with \section*): n is counted from
    // the counter's value at the last such heading
    numbering: if within == none { "1" } else {
      n => {
        let sec = std.counter(heading).get().at(0, default: 0)
        let hs = query(selector(heading.where(level: 1)).before(here())).filter(h => h.numbering != none)
        let base = if hs.len() == 0 { 0 } else { std.counter(figure.where(kind: kind)).at(hs.last().location()).first() }
        (if acm-in-appendix.get() { numbering("A", sec) } else { str(sec) }) + "." + str(n - base)
      }
    },
    outlined: false,
    caption: none,
    {
      // the payload is passed through metadata so that the show rule below
      // can typeset head and body as one paragraph
      metadata((style: style, title: title))
      body
    },
  )
}

#let theorem = new-theorem("theorem", [Theorem])
#let conjecture = new-theorem("conjecture", [Conjecture])
#let proposition = new-theorem("proposition", [Proposition])
#let lemma = new-theorem("lemma", [Lemma])
#let corollary = new-theorem("corollary", [Corollary])
#let example = new-theorem("example", [Example], style: "definition")
#let definition = new-theorem("definition", [Definition], style: "definition")

/// amsthm ends its environments with \@endpefalse: the next paragraph is
/// indented. Typst indents only paragraphs that follow a paragraph, so a
/// block-like environment (with `below: 0pt`) is followed by an empty,
/// zero-height paragraph whose paragraph spacing is the environment's space
/// below. Typst uses a block's own `below`/`above` at block/paragraph
/// boundaries and `par.spacing` only between paragraphs, so a following
/// paragraph or theorem is `below` away, a following heading or figure its
/// own space above. (A list directly after a theorem gets its \topsep only.)
#let acm-end-environment(below) = {
  set par(spacing: below)
  par(box())
}

/// Whether the current element directly follows a display heading (\section,
/// \subsection), from the distance to the heading's end in the last layout
/// iteration (needs context). LaTeX's \@nobreak is then set: a heading gets
/// no space above, and a list-based environment (theorem, proof, list) no
/// \topsep (\@item uses \@nbitem), only the heading's space below (3pt).
#let acm-follows-heading() = {
  let here-pos = here().position()
  let prev = query(selector(<acm-heading-end>).before(here()))
  prev.len() > 0 and {
    let p = prev.last().location().position()
    p.page == here-pos.page and here-pos.y - p.y >= 0pt and here-pos.y - p.y < 20pt
  }
}

/// The QED symbol (□).
#let qed-symbol = text(font: font-math, sym.square.stroked)

/// \begin{proof}[name] … \end{proof}
// amsart's enumerate labels per nesting level; the depth is tracked by the
// template's list/enum show rules
#let acm-enum-patterns = ("(1)", "(a)", "(i)", "(A)")
#let acm-enum-numbering(..n) = context {
  let d = counter("acm-list-depth").get().first()
  numbering(acm-enum-patterns.at(calc.rem(calc.max(d - 1, 0), 4)), ..n.pos().slice(-1))
}

#let proof(name: [Proof], qed: true, body) = context {
  block(above: if acm-follows-heading() { texskip(0pt) } else { texskip(6 * tpt) }, below: 0pt, breakable: true, width: 100%, {
    set par(first-line-indent: 0pt)
    h(10 * tpt) // \parindent
    smallcaps(name)
    if plain(name).ends-with(".") == false [.]
    h(if acm-config.get().review { 5 * tpt } else { 4 * tpt }) // \labelsep (see the lists)
    body
    if qed {
      h(1fr)
      qed-symbol
    }
  })
  acm-end-environment(texskip(6 * tpt))
}

// -----------------------------------------------------------------------------
//  booktabs-like rules for tables
// -----------------------------------------------------------------------------

// -----------------------------------------------------------------------------
//  Tables: LaTeX tabular geometry + booktabs
// -----------------------------------------------------------------------------

// booktabs fixes its dimensions when it is loaded (at \normalsize, 10pt)
#let booktabs = (
  heavy: 0.8 * tpt,   // \heavyrulewidth = .08em
  light: 0.5 * tpt,   // \lightrulewidth = .05em
  cmid: 0.3 * tpt,    // \cmidrulewidth = .03em
  above: 1.72 * tpt,  // \aboverulesep = .4ex
  below: 2.79 * tpt,  // \belowrulesep = .65ex
  kern: 5 * tpt,      // \cmidrulekern = .5em
)

// The rules are markers that the template's table show rule turns into rows
// with booktabs' spacing (a rule is a row of its own in booktabs, too).
#let booktabs-rule(kind, ..args) = table.cell(metadata((acm-rule: kind, ..args.named())))
/// \toprule
#let toprule() = booktabs-rule("top")
/// \midrule
#let midrule() = booktabs-rule("mid")
/// \bottomrule
#let bottomrule() = booktabs-rule("bottom")
/// \cmidrule(trim){a-b}: columns `start` (0-based) up to `end` (exclusive),
/// i.e. \cmidrule(lr){3-7} is cmidrule(start: 2, end: 7, trim: "lr").
/// Several cmidrules in a row share one rule row.
#let cmidrule(start: 0, end: none, trim: "") = booktabs-rule("cmid", start: start, end: end, trim: trim)

#let is-booktabs-rule(child) = (
  child.func() == table.cell and child.body.func() == metadata
    and type(child.body.value) == dictionary and "acm-rule" in child.body.value
)

// The cells of one booktabs rule row at grid row `y`; `blocked` are the
// columns covered by row-spanning cells from above (\multirow overlaps rules).
#let booktabs-row(rules, ncols, y, blocked) = {
  // no width of its own: the rule must not widen auto-sized columns
  let rule-block(above, w, below) = block(height: above + w + below, above: 0pt, below: 0pt,
    place(top + left, dy: above + w / 2, line(length: 100%, stroke: (thickness: w, cap: "butt"))))
  let cell(x, span, body) = table.cell(x: x, y: y, colspan: span, inset: 0pt, stroke: none, fill: none, align: left + top, body)
  // maximal runs of free columns within [a, b)
  let runs(a, b) = {
    let out = ()
    let k = a
    while k < b {
      if k in blocked { k += 1; continue }
      let e = k
      while e < b and e not in blocked { e += 1 }
      out.push((k, e))
      k = e
    }
    out
  }
  let full = rules.find(r => r.acm-rule != "cmid")
  if full != none {
    let (above, w, below) = if full.acm-rule == "top" { (0pt, booktabs.heavy, booktabs.below) }
      else if full.acm-rule == "bottom" { (booktabs.above, booktabs.heavy, 0pt) }
      else { (booktabs.above, booktabs.light, booktabs.below) }
    runs(0, ncols).map(((a, e)) => cell(a, e - a, rule-block(above, w, below)))
  } else {
    let h = booktabs.above + booktabs.cmid + booktabs.below
    let cells = ()
    let c = 0
    for r in rules.sorted(key: r => r.start) {
      let end = if r.end == none { ncols } else { r.end }
      for (a, e) in runs(c, r.start) { cells.push(cell(a, e - a, block(height: h))) }
      cells.push(cell(r.start, end - r.start,
        pad(left: if "l" in r.trim { booktabs.kern } else { 0pt }, right: if "r" in r.trim { booktabs.kern } else { 0pt },
          rule-block(booktabs.above, booktabs.cmid, booktabs.below))))
      c = end
    }
    for (a, e) in runs(c, ncols) { cells.push(cell(a, e - a, block(height: h))) }
    cells
  }
}

// Walks table children in grid order, replacing booktabs markers by rule
// rows. `occ` maps "row,col" of occupied grid slots to the index (in `out`,
// or -1) of the cell occupying it.
#let booktabs-walk(children, ncols, r, c, occ, out: ()) = {
  let key(r, c) = str(r) + "," + str(c)
  let i = 0
  while i < children.len() {
    let ch = children.at(i)
    if is-booktabs-rule(ch) {
      let rules = ()
      while i < children.len() and is-booktabs-rule(children.at(i)) {
        rules.push(children.at(i).body.value)
        i += 1
      }
      if c > 0 { r += 1; c = 0 }
      // row-spanning cells that cover this row are extended over the rule row
      let blocked = range(ncols).filter(k => key(r, k) in occ)
      let extended = ()
      for k in blocked {
        let idx = occ.at(key(r, k))
        if idx < 0 or idx in extended { continue }
        extended.push(idx)
        let cell = out.at(idx)
        let rs = cell.at("rowspan", default: 1)
        let fields = cell.fields()
        let body = fields.remove("body")
        fields.rowspan = rs + 1
        out.at(idx) = table.cell(..fields, body)
      }
      // everything occupied below the rule row moves down by one row
      let shifted = (:)
      for (k, v) in occ {
        let (rr, cc) = k.split(",").map(int)
        shifted.insert(key(if rr >= r { rr + 1 } else { rr }, cc), v)
      }
      occ = shifted
      for k in blocked { occ.insert(key(r, k), occ.at(key(r + 1, k))) }
      out += booktabs-row(rules, ncols, r, blocked)
      for k in range(ncols) { if key(r, k) not in occ { occ.insert(key(r, k), -1) } }
      r += 1
      continue
    }
    let f = ch.func()
    if f == table.header or f == table.footer {
      let res = booktabs-walk(ch.children, ncols, r, c, occ)
      r = res.r; c = res.c; occ = res.occ
      let named = ch.fields()
      let _ = named.remove("children")
      out.push(f(..named, ..res.out))
    } else if f == table.cell {
      let cs = ch.at("colspan", default: 1)
      let rs = ch.at("rowspan", default: 1)
      let x = ch.at("x", default: auto)
      let y = ch.at("y", default: auto)
      if x == auto and y == auto {
        // automatic placement: next free slot where the cell fits
        let placed = false
        while not placed {
          if c + cs > ncols { r += 1; c = 0 }
          if range(c, c + cs).any(k => key(r, k) in occ) { c += 1 } else { placed = true }
        }
        for rr in range(r, r + rs) { for k in range(c, c + cs) { occ.insert(key(rr, k), out.len()) } }
        c += cs
      } else if x != auto and y != auto {
        for rr in range(y, y + rs) { for k in range(x, x + cs) { occ.insert(key(rr, k), out.len()) } }
      }
      out.push(ch)
    } else {
      out.push(ch)
    }
    i += 1
  }
  (out: out, r: r, c: c, occ: occ)
}

// The default inset marks tables whose geometry the template controls.
#let acm-table-inset = (x: tabcolsep, y: 0pt)

#let acm-table(it) = {
  if it.at("label", default: none) == <acm-tabular> { return it }
  let ncols = if type(it.columns) == int { it.columns } else if type(it.columns) == array { it.columns.len() } else { 1 }
  let res = booktabs-walk(it.children, ncols, 0, 0, (:))
  let fields = it.fields()
  let _ = fields.remove("children")
  let _ = fields.remove("label", default: none)
  context {
    let default-inset = (left: 0% + tabcolsep, top: 0% + 0pt, right: 0% + tabcolsep, bottom: 0% + 0pt)
    let inset = it.inset
    if inset == default-inset {
      // rows are \strut-high: height .7\baselineskip, depth .3\baselineskip
      let size = text.size
      let match = sizes.values().find(v => calc.abs((v.at(0) * tpt - size).pt()) < 0.01)
      let bs = if match != none { match.at(1) * tpt } else { 1.2 * size }
      inset = (x: tabcolsep, top: 0.7 * bs - edge-top * size, bottom: 0.3 * bs - edge-bottom * size)
    }
    [#table(..fields, inset: inset, ..res.out)<acm-tabular>]
  }
}

// -----------------------------------------------------------------------------
//  Subfigures (subcaption)
// -----------------------------------------------------------------------------

/// A sub-figure with a "(a) caption" label, referenced as "1a".
#let subfigure(body, caption: none, kind: image) = figure(
  body,
  caption: caption,
  kind: "acm-subfigure",
  supplement: if kind == table [Table] else [Figure],
  numbering: n => {
    let parent = counter(figure.where(kind: kind)).get().first()
    numbering("1a", parent, n)
  },
  outlined: false,
)

// -----------------------------------------------------------------------------
//  Acknowledgments and appendix
// -----------------------------------------------------------------------------

/// \begin{acks} … \end{acks} — suppressed in anonymous mode.
#let acks(body, title: [Acknowledgments]) = context {
  if not acm-config.get().anonymous {
    heading(level: 1, numbering: none, outlined: true, title)
    body
  }
}

/// \intextsep for the in-text figures in `body` (LaTeX: 12pt):
/// `#intextsep(5pt)[ … ]`, like `\setlength\intextsep{5pt}` in a group.
#let acm-intextsep = state("acm-intextsep", 12 * tpt)
#let intextsep(amount, body) = {
  let before = state("acm-intextsep-before", none)
  context before.update(acm-intextsep.get())
  acm-intextsep.update(amount)
  body
  context acm-intextsep.update(before.get())
}

/// true while the teaser figure is set (it is part of the title block, not
/// an in-text figure)
#let acm-in-teaser = state("acm-in-teaser", false)

/// Put at the start of a multi-line display to set it as one box, like
/// `\[ \begin{aligned} … \end{aligned} \]`: `$ aligned a &= b \ &= c $`.
#let aligned = metadata("acm-aligned")

// a field's value in the text of a bib entry: (start, end, value), where
// start..end covers the delimited value ({...}, "..." or a bare word)
#let _bib-field(e, name) = {
  let m = e.match(regex("(?i)(?:^|[,\\s])" + name + "\\s*=\\s*"))
  if m == none { return none }
  let a = m.end
  let rest = e.slice(a)
  if rest.starts-with("{") or rest.starts-with("\"") {
    let close = if rest.starts-with("{") { "}" } else { "\"" }
    let (depth, j) = (0, 0)
    for c in rest.clusters() {
      if c == "{" { depth += 1 } else if c == "}" { depth -= 1 }
      j += c.len()
      if j > 1 and depth == 0 and c == close { break }
    }
    (start: a, end: a + j, value: rest.slice(1, j - 1))
  } else {
    let w = rest.match(regex("^[^,}\\s]*"))
    (start: a, end: a + w.end, value: w.text)
  }
}

/// Typst's BibTeX reader (hayagriva) ignores several fields that
/// ACM-Reference-Format.bst prints. `acm-bib` rewrites the text of a .bib
/// file so that the template's bibliography styles print them as the bst
/// does:
/// - `articleno` and `numpages`: “Article 12”, “20 pages” (renamed to
///   `chapter` and `edition` -- `pagetotal` for books -- which the styles
///   print in their place)
/// - `eprint` (+ `archivePrefix`/`eprinttype`, `primaryClass`/`eprintclass`):
///   “arXiv:ID [class]” before the DOI or URL
/// - `location` of a paper in proceedings: after the booktitle, in parentheses
/// - `howpublished` of a @misc entry (unless it is a URL): after the title
/// - `lastaccessed` (“November 2, 2026”): the access date (`urldate`)
/// - `\_` in `url` and `doi`: a plain underscore
///   #bibliography(acm-bib(read("refs.bib")))
// --- BibTeX's sort order (ACM-Reference-Format.bst's presort) -------------
// purify$ + lowercase: accents and commands go, letters stay
#let _bib-sortify(x) = lower(
  x
    .replace(regex("\\\\(ss|ae|AE|oe|OE|aa|AA|o|O|l|L|i|j)\\b"), m => m.captures.first())
    .replace(regex("\\\\[a-zA-Z]+\\s*"), "")
    .replace(regex("\\\\[^a-zA-Z]"), "")
    .replace(regex("[-~]"), " ")
    .replace(regex("[^\\p{L}\\p{N}\\s]"), ""),
)
// split a name list at top-level "and"
#let _bib-name-list(names) = {
  let (parts, depth, cur) = ((), 0, "")
  for w in names.trim().split(regex("\\s+")) {
    if depth == 0 and w == "and" { parts.push(cur.trim()); cur = "" } else {
      depth += w.matches("{").len() - w.matches("}").len()
      cur += w + " "
    }
  }
  parts.push(cur.trim())
  parts.filter(n => n != "")
}
// (first, von, last, jr) of a BibTeX name, as lists of tokens
#let _bib-name-parts(name) = {
  let parts = ((),)
  let (depth, cur) = (0, "")
  for c in name.clusters() {
    if c == "{" { depth += 1; cur += c } else if c == "}" { depth -= 1; cur += c } else if depth == 0 and c == "," {
      if cur != "" { parts.at(-1).push(cur); cur = "" }
      parts.push(())
    } else if depth == 0 and c.match(regex("^[\\s~]$")) != none {
      if cur != "" { parts.at(-1).push(cur); cur = "" }
    } else { cur += c }
  }
  if cur != "" { parts.at(-1).push(cur) }
  // a token is lower case if its first letter is ({\"o}: the special
  // character's letter; other brace groups are caseless)
  let is-lower(t) = {
    let t = if t.starts-with("{\\") { t.replace(regex("^\\{\\\\[a-zA-Z]+\\s*|^\\{\\\\[^a-zA-Z]"), "") } else if t.starts-with("{") { return false } else { t }
    let m = t.replace(regex("\\\\[a-zA-Z]+\\s*|\\\\[^a-zA-Z]|[{}]"), "").match(regex("\\p{L}"))
    m != none and lower(m.text) == m.text and upper(m.text) != m.text
  }
  // "von Last" -> (von, last): the von part ends at the last lower-case
  // token before the final one
  let von-last(ts) = {
    let k = range(ts.len() - 1).filter(i => is-lower(ts.at(i)))
    if k.len() == 0 { ((), ts) } else { (ts.slice(0, k.last() + 1), ts.slice(k.last() + 1)) }
  }
  if parts.len() == 1 {
    let ts = parts.first()
    let k = range(calc.max(ts.len() - 1, 0)).find(i => is-lower(ts.at(i)))
    if ts.len() <= 1 { ((), (), ts, ()) } else if k == none { (ts.slice(0, -1), (), ts.slice(-1), ()) } else {
      let (v, l) = von-last(ts.slice(k))
      (ts.slice(0, k), v, l, ())
    }
  } else {
    let (v, l) = von-last(parts.first())
    if parts.len() == 2 { (parts.at(1), v, l, ()) } else { (parts.at(2), v, l, parts.at(1)) }
  }
}
// the bst's final sort key (bib.sort.order): the names as
// "{vv{ } }{ll{ }}{  f{ }}{  jj{ }}" (author, or editor, organization, key by
// entry type), the year and the title without a leading article
#let _bib-sort-key(kind, get) = {
  let names(field) = { let v = get(field); if v != none and v.trim() != "" { _bib-name-list(v) } }
  let first-of(..fields) = fields.pos().map(f => if f in ("key", "organization") { let v = get(f); if v != none and v.trim() != "" { v } } else { names(f) }).find(x => x != none)
  let who = if kind in ("book", "inbook", "article") { first-of("author", "editor", "key") } else if kind in ("proceedings", "periodical") {
    first-of("editor", "organization", "key")
  } else if kind == "manual" { first-of("author", "editor", "organization", "key") } else { first-of("author", "key") }
  let sorted-names = if who == none { "" } else if type(who) == str { _bib-sortify(who) } else {
    who.enumerate().map(((k, n)) => {
      if n == "others" and k == who.len() - 1 { return " et al" }
      let (f, v, l, j) = _bib-name-parts(n)
      let initials = f.map(t => t.split("-").map(p => { let q = _bib-sortify(p).trim(); if q.len() > 0 { q.clusters().first() } else { "" } }).join(" ")).join(" ")
      _bib-sortify(((v + l).join(" "), initials, j.join(" ")).filter(x => x != "").join("  "))
    }).join("   ")
  }
  let year = get("year")
  let year = if year != none { _bib-sortify(year) } else { "" }
  let title = { let t = get("title"); if t != none { t } else { "" } }
  let title = _bib-sortify(title.replace(regex("^\\{*(A|An|The) "), ""))
  sorted-names + "    " + year + "    " + title
}

#let acm-bib(source) = {
  let books = ("book", "booklet", "manual", "proceedings", "mvbook", "collection", "mvcollection")
  let reports = ("techreport", "report", "phdthesis", "mastersthesis", "thesis")
  let months = ("january", "february", "march", "april", "may", "june", "july", "august", "september", "october", "november", "december")
  let has(e, field) = e.contains(regex("(?i)(?:^|[,\\s])" + field + "\\s*="))
  let value(e, name) = { let f = _bib-field(e, name); if f != none { f.value } }
  // replace a field's value (keeping its delimiters)
  let set-value(e, name, v) = {
    let f = _bib-field(e, name)
    let braced = e.slice(f.start).starts-with("{") or e.slice(f.start).starts-with("\"")
    if braced { e.slice(0, f.start + 1) + v + e.slice(f.end - 1) } else { e.slice(0, f.start) + "{" + v + "}" + e.slice(f.end) }
  }
  let rename(e, old, new) = e.replace(regex("(?i)((?:^|[,\\s]))" + old + "(\\s*=)"), m => m.captures.first() + new + m.captures.last())
  // entries start at "@type{" (not necessarily at the start of a line)
  let starts = source.matches(regex("@\\w+\\s*\\{")).map(m => m.start)
  if starts.len() == 0 { return bytes(source) }
  // the bst's @string abbreviations (cacm, ...) that the file does not define
  let out = bst-macros.pairs().filter(((k, v)) => not source.contains(regex("(?i)@string\\s*\\{\\s*" + k + "\\s*="))).map(((k, v)) => "@string{" + k + " = {" + v + "}}\n").join() + source.slice(0, starts.first())
  let entries = ()
  for (i, a) in starts.enumerate() {
    let e = source.slice(a + 1, starts.at(i + 1, default: source.len()))
    let kind = lower(e.split("{").first().trim())
    if kind in ("string", "preamble", "comment") { entries.push((e, kind)); continue }
    if has(e, "articleno") and not has(e, "chapter") { e = rename(e, "articleno", "chapter") }
    // the bst's eprint output, "arXiv:ID [class]" before the DOI: carried in
    // `type` (CSL genre), which the styles use only for reports and theses
    let id = value(e, "eprint")
    if id != none and kind not in reports and not has(e, "type") {
      let prefix = value(e, "archiveprefix")
      let prefix = if prefix != none { lower(prefix) } else { value(e, "eprinttype") }
      let class = value(e, "primaryclass")
      let class = if class != none { class } else { value(e, "eprintclass") }
      let shown = (if prefix == none or lower(prefix) == "arxiv" { "arXiv" } else { prefix }) + ":" + id + if class != none { "\u{a0}[" + class + "]" }
      e = e.replace(regex("^(\\w+\\s*\\{[^,]*,)"), m => m.text + "\n  type = {" + shown + "},")
    }
    // the bst's thesis types
    if kind in ("phdthesis", "mastersthesis") and not has(e, "type") {
      let t = if kind == "phdthesis" { "Ph.\u{2009}D. Dissertation" } else { "Master's thesis" }
      e = e.replace(regex("^(\\w+\\s*\\{[^,]*,)"), m => m.text + "\n  type = {" + t + "},")
    }
    let pages-field = if kind in books { "pagetotal" } else { "edition" }
    if has(e, "numpages") and not has(e, pages-field) { e = rename(e, "numpages", pages-field) }
    // "In Proceedings of ... (Location) (Series)"
    if kind in ("inproceedings", "conference") and has(e, "location") and has(e, "booktitle") {
      e = set-value(e, "booktitle", value(e, "booktitle") + " (" + value(e, "location") + ")")
      e = rename(e, "location", "acm-location")
    }
    // @misc: "Title. howpublished." (a \\url{...} in it: the URL)
    let how = value(e, "howpublished")
    if kind == "misc" and how != none {
      let u = how.match(regex("^\\s*\\\\url\\s*\\{([^}]*)\\}\\s*$"))
      if u != none {
        if not has(e, "url") { e = e.replace(regex("^(\\w+\\s*\\{[^,]*,)"), m => m.text + "\n  url = {" + u.captures.first().trim() + "},") }
        e = rename(e, "howpublished", "acm-howpublished")
      } else if has(e, "title") and not how.contains(regex("\\\\url|https?:")) {
        let t = value(e, "title")
        // (add.period$: no period after ? or !)
        e = set-value(e, "title", t + (if t.trim().ends-with(regex("[.?!]\\}*")) { " " } else { ". " }) + how)
        e = rename(e, "howpublished", "acm-howpublished")
      }
    }
    // the bst's canonical journal abbreviations ("Commun. ACM")
    let journal = value(e, "journal")
    let journal = if journal != none and journal.trim() in bst-macros { bst-macros.at(journal.trim()) } else { journal }
    if journal != none and journal.trim() in bst-journal-abbrev { e = set-value(e, "journal", bst-journal-abbrev.at(journal.trim())) }
    // the bst ignores urldate and prints lastaccessed ("Retrieved ... from")
    if has(e, "urldate") { e = rename(e, "urldate", "acm-urldate") }
    let accessed = value(e, "lastaccessed")
    if accessed != none {
      let m = lower(accessed.trim()).match(regex("^([a-z]+)\\.?\\s+(\\d{1,2}),?\\s+(\\d{4})$"))
      let k = if m != none { months.position(x => x.starts-with(m.captures.at(0))) }
      let iso = if k != none {
        m.captures.at(2) + "-" + (if k < 9 { "0" }) + str(k + 1) + "-" + (if m.captures.at(1).len() < 2 { "0" }) + m.captures.at(1)
      } else if accessed.trim().match(regex("^\\d{4}-\\d{2}(-\\d{2})?$")) != none { accessed.trim() }
      if iso != none { e = rename(e, "lastaccessed", "urldate"); e = set-value(e, "urldate", iso) }
    }
    for name in ("url", "doi") {
      let v = value(e, name)
      if v != none and v.contains("\\_") { e = set-value(e, name, v.replace("\\_", "_")) }
    }
    // inproceedings: "organization, publisher, address" after the booktitle
    if kind in ("inproceedings", "conference") and has(e, "organization") and not has(e, "crossref") {
      let org = value(e, "organization")
      let pub = value(e, "publisher")
      e = rename(e, "organization", "acm-organization")
      if org != none and org.trim() != "" {
        if pub == none { e = e.replace(regex("\\s*\\}\\s*$"), m => ",\n  publisher = {" + org + "}" + m.text) } else { e = set-value(e, "publisher", org + ", " + pub) }
      }
    }
    // strip.doi: a DOI given as a web address ("https://doi.org/10....")
    // is reduced to the bare DOI (everything after the address's host)
    let doi = value(e, "doi")
    if doi != none and not doi.trim().starts-with("10.") and doi.trim().starts-with(regex("(?i)https?://")) {
      let m = doi.trim().match(regex("(?i)^https?://[^/]*/(.*)$"))
      if m != none { e = set-value(e, "doi", m.captures.first()) }
    }
    entries.push((e, kind))
  }
  // the bibliography order of BibTeX (stored for `acm-bibliography`)
  let keyed = entries.enumerate().map(((n, (e, kind))) => {
    if kind in ("string", "preamble", "comment") { return (n, none) }
    (n, _bib-sort-key(kind, f => value(e, f)))
  })
  let order = keyed.filter(k => k.last() != none).sorted(key: k => k.last()).map(k => k.first())
  let rank = (:)
  for (r, n) in order.enumerate() { rank.insert(str(n), r) }
  for (n, (e, kind)) in entries.enumerate() {
    if str(n) in rank {
      if has(e, "abstract") { e = rename(e, "abstract", "acm-abstract") }
      let r = str(rank.at(str(n)) + 10000)
      // the bst's labels keep the von part ("de Moura [1]"); hayagriva's
      // short name form would drop it, so it becomes part of the last name
      for f in ("author", "editor") {
        let v = value(e, f)
        if v == none { continue }
        let names = _bib-name-list(v)
        let parts = names.map(_bib-name-parts)
        if parts.all(p => p.at(1).len() == 0) { continue }
        e = set-value(e, f, names.zip(parts).map(((nm, (first, von, last, jr))) => {
          if von.len() == 0 { return nm }
          "{" + (von + last).join(" ") + "}" + (if jr.len() > 0 { ", " + jr.join(" ") } else if first.len() > 0 { "" } else { "" }) + (if first.len() > 0 { ", " + first.join(" ") } else { "" })
        }).join(" and "))
      }
      e = e.replace(regex("^(\\w+\\s*\\{[^,]*,)"), m => m.text + "\n  abstract = {" + r + "},")
    }
    out += "@" + e
  }
  bytes(out)
}

// The bibliography style: `ranked` puts acm-bib's BibTeX order (stored in
// `abstract`) first among the sort keys; `doi-url` prints DOIs as
// https://doi.org/ links (acmart before 2.0: \showDOI with \url).
#let _acm-style(author-year: false, ranked: false, doi-url: false) = {
  let style = read(if author-year { "csl/acm-author-year.csl" } else { "csl/acm-numeric.csl" })
  if ranked {
    style = style.replace(regex("<sort>(\\s*)<key variable=\"author\"/>"), m => "<sort>" + m.captures.first() + "<key variable=\"abstract\"/>" + m.captures.first() + "<key variable=\"author\"/>")
  }
  if doi-url { style = style.replace("<text variable=\"DOI\" prefix=\"doi:\"/>", "<text variable=\"DOI\" prefix=\"https://doi.org/\"/>") }
  bytes(style)
}

/// `bibliography` for a .bib file in BibTeX's order: the entries pass through
/// `acm-bib`, and they are sorted as ACM-Reference-Format.bst sorts them
/// (accents ignored, "von" parts included, ...), which Typst's own sorting
/// does not reproduce.
///   #acm-bibliography(read("refs.bib"))
#let acm-bibliography(source, ..args) = context {
  let cfg = acm-config.get()
  let style = _acm-style(
    author-year: cfg.at("citation-style", default: "numeric") == "author-year",
    ranked: true,
    doi-url: cfg.at("doi-style", default: "doi") == "url",
  )
  bibliography(acm-bib(source), style: style, ..args)
}

/// `#show: appendix` — switches section numbering to A, B, …
#let appendix(body) = {
  counter(heading).update(0)
  acm-in-appendix.update(true)
  // cleveref calls every sectioning level in the appendix "Appendix";
  // hyperref's \autoref only the top level
  set heading(supplement: el => context {
    let style = acm-config.get().at("ref-style", default: "cleveref")
    let level = if el.has("location") and el.location() != none { counter(heading).at(el.location()).len() } else { el.at("depth", default: 1) }
    if level == 1 or style == "cleveref" [Appendix] else [Section]
  })
  set heading(numbering: (..n) => {
    let n = n.pos()
    if n.len() == 1 { numbering("A", ..n) } else { numbering("A.1", ..n) }
  })
  body
}

// -----------------------------------------------------------------------------
//  The template
// -----------------------------------------------------------------------------

#let acmart(
  // Class options --------------------------------------------------------------
  // \documentclass[<format>]{acmart}: see formats.typ. Implemented: "acmsmall".
  // (LaTeX's default, "manuscript", is not implemented: give it explicitly.)
  format: "acmsmall",
  review: false, // line numbers + page numbers
  anonymous: false, // hide authors
  nonacm: false, // no ACM footer, copyright block and reference format
  screen: auto, // colored links (auto: on for journals that require it)
  authorversion: false,
  // "Unpublished working draft" watermark, grey copyright block; implies
  // review and timestamp (as in LaTeX)
  authordraft: false,
  // footer "Submission ID: …. <date time>. Page n of 1–N.": true (today;
  // Typst cannot read the clock: pass the time with
  // --input timestamp="$(date '+%Y-%m-%d %H:%M')"), a datetime, or a string
  timestamp: false,
  // \settopmatter -------------------------------------------------------------
  print-ccs: true,
  print-acmref: auto, // default: not nonacm
  print-folios: auto, // default: true for journals and in review mode
  // Front matter --------------------------------------------------------------
  title: none,
  short-title: none,
  subtitle: none,
  authors: (),
  short-authors: none,
  abstract: none,
  // teaserfigure: a figure set after the authors, e.g.
  // [#figure(image("teaser.png", width: 100%), caption: […]) <fig:teaser>]
  teaser: none,
  ccs: (), // array of (significance, "General~Specific") or (significance, "General", "Specific")
  keywords: none,
  // Publication information -----------------------------------------------------
  journal: none, // acmart journal code, e.g. "PACMPL"
  conference: none, // (short-name:, name:, date:, venue:)
  booktitle: none,
  editors: (),
  volume: 1,
  number: 1,
  article: none,
  year: none,
  month: none,
  doi: "10.1145/nnnnnnn.nnnnnnn",
  isbn: "978-x-xxxx-xxxx-x/YYYY/MM",
  submission-id: none,
  copyright: "acmlicensed",
  copyright-year: auto,
  cc-type: "by",
  cc-version: "4.0",
  received: (),
  // Misc ----------------------------------------------------------------------------
  citation-style: "numeric", // or "author-year"
  // DOIs in the bibliography: "doi" (doi:10.1145/...; acmart >= 2.0) or
  // "url" (https://doi.org/10.1145/...; earlier acmart versions)
  doi-style: "doi",
  equation-numbers: "labelled", // "all", "none"
  // how references are coloured: "cleveref" (also \ref): only the number is a
  // link; "autoref" (hyperref's \autoref): "Section 4.1" is one link
  ref-style: "cleveref",
  // TeX does not grow plain delimiters with their contents (only \left…\right);
  // true: Typst's automatic growth of matched delimiters
  auto-delimiters: false,
  // multi-line displays without a number: "align" (amsmath's align*: rows
  // placed like text lines) or "aligned" (\[ \begin{aligned} … \]: one box).
  // Numbered ones are always "aligned" (equation + aligned/split); start a
  // display with `aligned` to choose it for that display.
  multiline-displays: "align",
  // does the LaTeX document load the caption package (e.g. through
  // subcaption)? It changes the space above a caption set below a table.
  // auto: yes if the document has subfigures
  caption-package: auto,
  link-emails: true, // acmart ≥ 2.20 links e-mail addresses; set false to mimic older versions
  thanks: none,
  // \authorsaddresses{…}: replaces the generated "Authors' Contact
  // Information" (`none` suppresses it, as \authorsaddresses{})
  authors-addresses: auto,
  body,
) = {
  let fmt = acm-format(format)
  let geo = fmt.geometry
  let is-journal = fmt.journal
  // authordraft switches on review and timestamp
  let review = review or authordraft
  let timestamp = if authordraft and timestamp == false { true } else { timestamp }

  let journal-info = if journal != none {
    assert(journal in journals, message: "acmart: unknown journal code " + journal)
    journals.at(journal)
  } else { (name: "", short: "", issn-print: "XXXX-XXXX", issn-online: "XXXX-XXXX", screen: false) }

  // \acmConference turns acmsmall into a "proceedings" style (headers, footers)
  let bibstrip = is-journal and conference == none // \if@ACM@journal@bibstrip
  let bibstrip-or-tog = bibstrip
  if journal != none { bibstrip = true; bibstrip-or-tog = true }

  let screen = if screen == auto { journal-info.screen } else { screen }
  if journal-info.screen { screen = true }
  let print-acmref = if print-acmref == auto { not nonacm } else { print-acmref }
  let print-folios = if print-folios == auto { (is-journal and conference == none) or review } else { print-folios }
  if review { print-folios = true }

  let today = datetime.today()
  let year = if year == none { today.year() } else { year }
  let month = if month == none { today.month() } else { month }
  let copyright-year = if copyright-year == auto { year } else { copyright-year }
  let pub-date = month-names.at(month - 1) + " " + str(year)

  let booktitle = if booktitle != none { booktitle } else if conference != none {
    let short = conference.at("short-name", default: conference.name)
    [Proceedings of #conference.name#if short != conference.name [ (#short)]]
  } else { none }

  // ---------------------------------------------------------------------------
  //  Authors: group consecutive authors that share one affiliation.
  //  An author without an `affiliation` key belongs to the group of the next
  //  author that has one (exactly like \author{A}\author{B}\affiliation{X}).
  // ---------------------------------------------------------------------------
  let authors = as-array(authors).map(a => if type(a) == str { (name: a) } else { a })
  let groups = ()
  let current = ()
  for a in authors {
    current.push(a)
    if "affiliation" in a {
      groups.push((authors: current, affiliations: as-array(a.affiliation)))
      current = ()
    }
  }
  if current.len() > 0 { groups.push((authors: current, affiliations: ())) }

  let author-names = authors.map(a => a.name)
  let short-authors = if anonymous {
    // acmart's \@shortauthors has a line end after "Anon." -> a (nonfrench,
    // sentence-end) space, which also trails it in the right-aligned head.
    [Anon.#h(0.2917em)#if submission-id != none [Submission Id: #submission-id]]
  } else if short-authors != none { short-authors } else {
    andify(authors.map(a => a.at("short", default: a.name)))
  }
  let short-title = if short-title != none { short-title } else { title }

  // Author notes get footnote symbols in order of appearance.
  let notes = ()
  for a in authors {
    for n in as-array(a.at("note", default: none)) { notes.push(n) }
  }

  // Link wrapper respecting `screen`
  let url-color = if screen { acm-colors.ACMDarkBlue } else { black }
  let link-color = if screen { acm-colors.ACMPurple } else { black }

  acm-config.update((anonymous: anonymous, review: review, screen: screen, ref-style: ref-style, citation-style: citation-style, doi-style: doi-style))

  // ---------------------------------------------------------------------------
  //  Document & page setup
  // ---------------------------------------------------------------------------
  set document(
    title: plain(title),
    // hyperref's pdfauthor (acmart: "Anonymous Author(s)" when anonymous)
    author: if anonymous { ("Anonymous Author(s)",) } else { author-names.map(plain) },
    keywords: if keywords == none { () } else { as-array(keywords).map(plain) },
  )

  let text-width = geo.paper-width - 2 * geo.margin-x
  let first-baseline = geo.body-top + geo.topskip
  let body-bottom = geo.body-top + geo.text-height

  // places a single line of text with its baseline at `y`
  let at-baseline(y, alignment, body) = place(top + left, dx: geo.margin-x, dy: y, block(width: text-width, {
    // fancyhdr ends every part with \strut, so microtype never protrudes the
    // last character: no hanging punctuation either.
    set text(top-edge: "baseline", bottom-edge: "baseline", overhang: false)
    set par(leading: 0pt, first-line-indent: 0pt, justify: false)
    align(alignment, body)
  }))

  let headfoot-font(body) = text(font: font-sans, size: 8 * tpt, body)

  let page-decorations = context {
    let p = here().page()
    let is-first = p == 1
    let pg = counter(page).display()
    let even = calc.even(counter(page).get().first())
    let article-page = if article != none {
      [#article#if print-folios [:#pg]]
    } else if print-folios { pg } else { none }

    // running heads ------------------------------------------------------------
    // acmsmall: the journal heads, or the proceedings heads with a conference
    if not is-first {
      // fancyhdr appends \strut (in the font current at the end) to every
      // non-empty part and bottom-aligns the parts. In the proceedings style
      // with nonacm, LE/RO hold only the line-count picture, so their strut is
      // a \normalsize one (depth 3.6pt instead of 3pt): the head moves up 0.6pt.
      let head-y = if not bibstrip-or-tog and nonacm { geo.head-baseline - 0.6 * tpt } else { geo.head-baseline }
      let head(l, r) = {
        if l != none { at-baseline(head-y, left, headfoot-font(l)) }
        if r != none { at-baseline(head-y, right, headfoot-font(r)) }
      }
      if bibstrip-or-tog {
        if even { head(article-page, short-authors) } else { head(short-title, article-page) }
      } else {
        // proceedings style
        let conf-line = if nonacm or conference == none { none } else {
          [#conference.at("short-name", default: conference.name), #conference.date, #conference.venue]
        }
        if even { head(conf-line, short-authors) } else { head(short-title, conf-line) }
      }
    }

    // footers ------------------------------------------------------------------
    if bibstrip-or-tog {
      if not nonacm {
        // fancyhdr typesets the footer with \nonfrenchspacing: sentence
        // punctuation gets the font's extra space (0.0417em for Libertine).
        let foot = {
          set text(size: 8 * tpt)
          // (TeX: not after a capital letter, whose space factor is 999)
          show regex("[^\\p{Lu}][.:] "): it => it + h(0.0417em)
          [#journal-info.short, Vol. #volume, No. #number, Article #article. Publication date: #pub-date.]
        }
        at-baseline(geo.foot-baseline, if even { left } else { right }, foot)
      }
    } else if print-folios {
      at-baseline(geo.foot-baseline, center, text(size: 8 * tpt, pg))
    }

    // timestamp: \fancyfoot[LO,RE] (opposite the journal footer) ------------------
    if timestamp != false and timestamp != none {
      let stamp = if type(timestamp) == str { timestamp } else if type(timestamp) == datetime {
        if timestamp.hour() != none { timestamp.display("[year]-[month]-[day] [hour]:[minute]") } else { timestamp.display("[year]-[month]-[day]") }
      } else { sys.inputs.at("timestamp", default: today.display("[year]-[month]-[day]")) }
      let last = counter(page).final().first()
      let foot = {
        set text(size: 8 * tpt)
        show regex("[^\\p{Lu}][.:] "): it => it + h(0.0417em) // \nonfrenchspacing, as above
        [#if submission-id != none [Submission ID: #submission-id. ]#stamp. Page #pg of 1–#last.]
      }
      at-baseline(geo.foot-baseline, if even { right } else { left }, foot)
    }

    // authordraft: draftwatermark ("Unpublished working draft." in a 12em
    // \parbox, 0.5in, gray .9, 45°, centred on the page; the page centre lies
    // 9.44pt below the first baseline and 33.75pt above the second: measured)
    if authordraft {
      // (a page-wide box, rotated about its top centre: the page centre)
      place(top + left, dy: geo.paper-height / 2, rotate(-45deg, origin: top + center, box(width: geo.paper-width, height: 0pt, {
        set text(font: font-serif, size: 0.5in, fill: luma(90%), top-edge: "baseline", bottom-edge: "baseline", hyphenate: false)
        set par(justify: false)
        place(top + center, dy: -9.44pt, [Unpublished working draft.])
        place(top + center, dy: 33.75pt, [Not for distribution.])
      })))
    }

    // review mode: line numbers ----------------------------------------------------
    if review {
      let per-page = 49
      // (on every page after the first, LaTeX sets them 0.6pt lower: measured)
      let y0 = geo.linecount-y + if p > 1 { 0.6pt } else { 0pt }
      for i in range(per-page) {
        let n = (p - 1) * per-page + i + 1
        place(top + left, dx: geo.linecount-x, dy: y0 + i * 12 * tpt, {
          set text(top-edge: "baseline", bottom-edge: "baseline", size: 7 * tpt, fill: rgb(255, 0, 0), font: font-serif)
          str(n)
        })
      }
    }
  }

  set page(
    width: geo.paper-width,
    height: geo.paper-height,
    margin: (
      left: geo.margin-x,
      right: geo.margin-x,
      top: first-baseline - edge-top * 10 * tpt,
      bottom: geo.paper-height - body-bottom - edge-bottom * 10 * tpt,
    ),
    header: none,
    footer: none,
    background: page-decorations,
  )

  // ---------------------------------------------------------------------------
  //  Base text style
  // ---------------------------------------------------------------------------
  // acmsmall: 10pt class (fmt.font-size); core.typ's `sizes` are the size
  // commands of amsart's 10pt option, used throughout
  set text(
    font: font-serif,
    size: fmt.font-size * tpt,
    lang: "en",
    region: "US",
    top-edge: edge-top * 1em,
    bottom-edge: -edge-bottom * 1em,
    hyphenate: auto,
    costs: (hyphenation: 50%),
  )
  // microtype's font expansion (±2%) is emulated by character-level
  // justification; this makes Typst choose the same line breaks as pdfTeX in
  // ~90% of the lines.
  set par(
    justify: true,
    justification-limits: (tracking: (min: -0.015em, max: 0.015em)),
    leading: size-leading("normalsize"),
    spacing: size-leading("normalsize"),
    first-line-indent: 10 * tpt,
  )

  // `~`: Libertine's U+00A0 glyph is narrower than an interword space; use a
  // widen it to the width of a normal space (like LaTeX's \nobreakspace).
  show "\u{a0}": set text(tracking: 0.035em)

  // Links --------------------------------------------------------------------------
  // (without screen, hyperref leaves links in the surrounding colour, e.g.
  // the grey copyright block of authordraft)
  show link: it => {
    if not screen { it } else if type(it.dest) == str { text(fill: url-color, it) } else { text(fill: link-color, it) }
  }
  // References: as with hyperref/cleveref only the number is a coloured
  // link ("Figure 1", "Section 2"); \eqref's parentheses are not part of it.
  show ref: it => {
    let el = it.element
    // citations: coloured by the cite rule below
    if el == none { return it }
    // a bare number (also what this rule produces below)
    if it.supplement == none or it.at("form", default: "normal") != "normal" or not el.has("numbering") or el.numbering == none {
      return text(fill: link-color, it)
    }
    if ref-style == "autoref" { return text(fill: link-color, it) }
    let sup = if it.supplement == auto { el.at("supplement", default: none) } else { it.supplement }
    if type(sup) == function { sup = sup(el) }
    let num = if el.func() == math.equation {
      // the number without "(…)"
      let n = counter(math.equation).at(el.location())
      [(#link(el.location(), text(fill: link-color, numbering("1", ..n))))]
    } else {
      ref(it.target, supplement: none)
    }
    if sup == none or sup == [] { num } else [#sup~#num]
  }
  // Like hyperref, only the citation's number (numeric) or author-year text
  // is a coloured link, not the brackets: the CSL styles mark that part with
  // an underline, turned into colour here.
  show cite: it => {
    show underline: u => text(fill: link-color, u.body)
    it
  }
  // footnote marks are hyperref links, too
  show footnote: set text(fill: link-color)

  // Raw text: Inconsolata at the surrounding size (Typst scales raw to 0.8em by default)
  show raw: set text(font: font-mono, size: 1.25em)
  show raw.where(block: true): it => {
    set par(justify: false, first-line-indent: 0pt)
    block(width: 100%, above: texskip(0pt), below: texskip(0pt), it)
  }

  // Math ------------------------------------------------------------------------------
  show math.equation: set text(font: font-math)
  set math.lr(size: 0pt) if not auto-delimiters
  // Like LaTeX's equation vs. \[ \]: by default only labelled displays get a
  // number "(1)". equation-numbers: "all" numbers every display (turn single
  // ones off with math.equation(numbering: none, ...)), "none" none at all.
  // The number is set in the text font, as in LaTeX.
  // (microtype lets the closing parenthesis protrude by 20% of its width)
  let eq-numbering = n => text(font: font-serif, numbering("(1)", n) + h(-0.0594em))
  set math.equation(numbering: if equation-numbers == "none" { none } else { eq-numbering }, number-align: end + horizon, supplement: [Equation])
  // Display math: TeX puts the baseline of a display \abovedisplayskip +
  // \baselineskip below the previous baseline unless the display is taller
  // than a text line. An invisible strut with the text line's extent gives
  // the equation frame the same minimum height and depth as a text line.
  let eq-strut = box(width: 0pt, height: (edge-top + edge-bottom) * 1em, baseline: edge-bottom * 1em)
  // marks a display that is only measured (see below)
  let eq-measure-mark = box(width: 0pt, height: 0.001pt)
  // marks a rebuilt display that has its own struts
  let eq-done = box(width: 0pt, height: 0.002pt)
  // amsart's \@adjustvertspacing (\normalsize, \small, \footnotesize,
  // \large, \Large) sets \abovedisplayskip = \medskipamount = 0.35 B and
  // \jot = B/4 for the size's \baselineskip B; the other sizes keep the
  // values of the size around them (assumed \normalsize).
  let display-params() = {
    let B = baselineskip()
    let adjusts = sizes.pairs().any(((name, (sz, b))) => name in ("normalsize", "small", "footnotesize", "large", "Large") and calc.abs((sz * tpt - text.size) / tpt) < 0.01)
    if adjusts { (B: B, skip: 0.35 * B, jot: B / 4) } else { (B: B, skip: 4.2 * tpt, jot: 3 * tpt) }
  }
  // Multi-line displays: amsmath sets each row with \strut@ (\strutbox
  // 0.7B/0.3B, shortened by \normallineskiplimit and lowered by half of it:
  // 6.9pt/4.1pt at 10pt) and \openup\jot, so consecutive rows are
  // max(B + jot, depth + height + \lineskip (1pt) + jot) apart. Typst puts
  // `leading` between the rows' extents; a zero-width strut at the end of
  // each row (class "closing": no math spacing) gives every row the extent
  // that reproduces TeX's distances.
  let row-extents(row) = {
    let z = 50pt
    let eq(x) = measure(math.equation(block: true, numbering: none, eq-measure-mark + x)).height
    let height = eq(row + box(width: 0pt, height: z, baseline: z)) - z
    // Typst measures the glyphs' outlines, TeX the boxes of its metric
    // files: Libertinus Math's ( ) [ ] | reach 0.73em, the newtxmath glyphs
    // that acmart's LaTeX output uses are 0.7075em high
    let em = 1em.to-absolute()
    if height > 0.71 * em and height < 0.735 * em { height = 0.7075 * em }
    (height: height, depth: eq(row + box(width: 0pt, height: z)) - z)
  }
  // `aligned`: the rows form one box (amsmath's aligned/split inside a
  // display): its first row starts at the row's height (at least \strut@'s)
  // and its last row ends at the row's depth (at least \strut@'s)
  let row-struts(rows, aligned: false) = {
    let leading = par.leading.to-absolute()
    let ext = rows.map(r => row-extents(r.join()))
    let (B, jot) = { let p = display-params(); (p.B, p.jot) }
    let (sh, sd) = (0.7 * B - 1.5 * tpt, 0.3 * B + 0.5 * tpt)
    let struts = ()
    let prev-depth = none
    for (k, e) in ext.enumerate() {
      let height = if k == 0 { if aligned { calc.max(e.height, sh) } else { e.height } } else {
        let (d, h) = (calc.max(prev-depth, sd), calc.max(e.height, sh))
        let dist = calc.max(B + jot, d + h + 1 * tpt + jot)
        dist - d - leading
      }
      // last row of an align: like a single-line display (the text after it
      // is placed by \baselineskip, independent of the strut's depth)
      let depth = if k == ext.len() - 1 and not aligned { calc.max(e.depth, edge-bottom * 1em.to-absolute()) } else { calc.max(e.depth, sd) }
      prev-depth = depth
      struts.push(math.class("closing", box(width: 0pt, height: height + depth, baseline: depth)))
    }
    struts
  }
  show math.equation.where(block: true): it => {
    let body = it.body
    let children = if body.func() == [].func() { body.children } else { (body,) }
    if children.len() > 0 and children.first() in (eq-strut, eq-measure-mark, eq-done) { return it }
    let numbered = it.numbering != none and not (equation-numbers == "labelled" and not it.has("label"))
    // `aligned` at the start of the body selects the aligned geometry
    let forced = children.len() > 0 and children.first() == aligned
    if forced { children = children.slice(1) }
    // rows separated by top-level line breaks
    let rows = ((),)
    for c in children {
      if c.func() == linebreak { rows.push(()) } else { rows.last().push(c) }
    }
    // a single display box (one number for several rows: equation + aligned)
    // or a display alignment (align*)
    let boxed = forced or (rows.len() > 1 and (numbered or multiline-displays == "aligned"))
    let body = children.join()
    // the replacement equation counts itself again
    if it.numbering != none { counter(math.equation).update(n => n - 1) }
    let rebuild(body, strut: eq-strut) = math.equation(
      block: true,
      numbering: if numbered { it.numbering } else { none },
      number-align: it.number-align,
      supplement: it.supplement,
      alt: it.alt,
      strut + body,
    )
    if rows.len() < 2 or boxed {
      context {
        let here-pos = here().position()
        let params = display-params()
        let leading = par.leading.to-absolute()
        let w = measure(math.equation(block: true, numbering: none, eq-measure-mark + body)).width
        // the display's container (narrower in lists)
        let z = text-width - (here-pos.x - geo.margin-x)
        // TeX's \eqno placement (TeXbook p. 188): when a display centred in
        // the line would come closer than twice the number's width e to it,
        // it is centred in the line width less e instead
        let e = if numbered { measure(eq-numbering(..counter(math.equation).at(it.location()))).width } else { 0pt }
        let shift = numbered and (z - w) / 2 < 2 * e
        let d = if shift { (z - w - e) / 2 } else { (z - w) / 2 }
        // TeX uses \abovedisplayshortskip (0pt) and \belowdisplayshortskip
        // (\smallskipamount) when the display starts 2em (quad of the math
        // symbol font) right of the end of the line before it: that end is
        // marked in every paragraph (see the par rule)
        let prev = query(selector(<acm-par-end>).before(here()))
        let short = prev.len() > 0 and {
          let p = prev.last().location().position()
          p.page == here-pos.page and here-pos.y >= p.y and here-pos.y - p.y < 15pt and p.x + 20 * tpt <= here-pos.x + d
        }
        let (above, below) = if short { (0pt, params.skip / 2) } else { (params.skip, params.skip) }
        let body = if shift { body + h(e) } else { body }
        if rows.len() < 2 and not forced {
          set block(above: above + leading, below: below + leading)
          rebuild(body)
        } else {
          // the box is taller than \baselineskip allows: \lineskip (1pt)
          // separates it from the depth of the line before (assumed 0.23em,
          // a line with descenders) and from the height of the line after
          // (assumed 0.68em, a line with ascenders)
          let em = 1em.to-absolute()
          set block(above: above + 1 * tpt + 0.23 * em - edge-bottom * em, below: below + 1 * tpt + 0.68 * em - edge-top * em)
          let struts = row-struts(rows, aligned: true)
          rebuild(rows.zip(struts).map(((r, s)) => r.join() + s).join(linebreak()), strut: eq-done)
        }
      }
    } else {
      // (TeX's display alignments always get the long skips)
      context {
        let skip = display-params().skip + par.leading.to-absolute()
        set block(above: skip, below: skip)
        let struts = row-struts(rows)
        rebuild(rows.zip(struts).map(((r, s)) => r.join() + s).join(linebreak()))
      }
    }
  }
  // Marks the end of every paragraph's last line (for the display skips)
  let par-end = box(width: 0pt, [#metadata(none)<acm-par-end>])
  show par: it => {
    let ch = it.body.at("children", default: ())
    if ch.len() > 0 and ch.last() == par-end { return it }
    // (rebuilding a paragraph that lies entirely inside one element, e.g. a
    // paragraph that is just a link, trips Typst 0.15's PDF tagging:
    // "expected link ancestor in logical tree")
    let is-tag(c) = repr(c.func()) == "tag"
    if it.body.func() == link or (ch.len() > 0 and is-tag(ch.first()) and is-tag(ch.last())) { return it }
    let f = it.fields()
    let body = f.remove("body")
    par(..f, body + h(0pt, weak: true) + par-end)
  }

  // Lists ---------------------------------------------------------------------------
  // \leftmargini = 30.26pt, \labelsep = 5pt, \topsep = \smallskipamount
  // labels: \textbullet (newtxmath's \bullet), \bfseries\textendash,
  // \textasteriskcentered, \textperiodcentered; amsart enumerates (1), (a), (i), (A)
  // newtxmath's bullet is bigger than Libertine's: scaled Libertinus bullet
  // (ink 3.66pt, centred 2.6pt above the baseline, advance 4.95pt)
  let acm-bullet = box(width: 4.97 * tpt, align(center,
    move(dy: -0.6 * tpt, scale(162.7%, text(font: font-math, "•")))))
  // acmart sets \leftmargini 24.5pt, \leftmarginii 8.5pt, \labelsep 4pt at
  // \begin{document}; with `review` the lists keep amsart's 30.26pt (2.5em +
  // labelsep), 18.86pt and 5pt (measured, acmart 2.20 with pdfLaTeX)
  let (list-margins, labelsep) = if review { ((30.26 * tpt, 18.86 * tpt), 5 * tpt) } else { ((24.5 * tpt, 8.5 * tpt), 4 * tpt) }
  set list(marker: (acm-bullet, text(weight: "bold")[–], $ast$, $dot.c$), indent: 0pt, body-indent: labelsep, spacing: size-leading("normalsize"))
  set enum(numbering: acm-enum-numbering, indent: 0pt, body-indent: labelsep, number-align: end + top, spacing: size-leading("normalsize"))
  show list: it => context {
    let depth = counter("acm-list-depth").get().first()
    let lm = if depth == 0 { list-margins.first() } else { list-margins.last() }
    let m = it.marker
    let marker = if type(m) == array { m.at(calc.rem(depth, m.len())) } else if type(m) == function { m(depth) } else { m }
    counter("acm-list-depth").step()
    // nested lists: \topsep = 0
    set block(above: texskip(0pt), below: texskip(0pt)) if depth > 0
    pad(left: calc.max(0pt, lm - labelsep - measure(marker).width), it)
    counter("acm-list-depth").update(n => n - 1)
  }
  show enum: it => context {
    let depth = counter("acm-list-depth").get().first()
    let lm = if depth == 0 { list-margins.first() } else { list-margins.last() }
    let n = it.children.len() + (if it.start == auto { 0 } else { it.start - 1 })
    let pattern = if it.numbering == acm-enum-numbering { acm-enum-patterns.at(calc.rem(depth, 4)) } else { it.numbering }
    let widest = calc.max(..range(1, n + 1).map(i => measure(numbering(pattern, i)).width))
    counter("acm-list-depth").step()
    set block(above: texskip(0pt), below: texskip(0pt)) if depth > 0
    pad(left: calc.max(0pt, lm - labelsep - widest), it)
    counter("acm-list-depth").update(n => n - 1)
  }
  show list: set block(above: texskip(2.1 * tpt), below: texskip(2.1 * tpt))
  show enum: set block(above: texskip(2.1 * tpt), below: texskip(2.1 * tpt))
  set terms(separator: h(5 * tpt), hanging-indent: 0pt, indent: 0pt)
  show terms.item: it => par(first-line-indent: 0pt, hanging-indent: 0pt)[#strong(it.term)#h(5 * tpt)#it.description]

  // Headings --------------------------------------------------------------------------
  // acmsmall: journal heading styles (sigconf/sigplan set sections in caps)
  set heading(numbering: "1.1")
  show heading: set text(weight: "regular", size: 10 * tpt)
  // (a plain set rule, so that appendix() can override it)
  set heading(supplement: [Section])
  // hyperref bookmarks stop at \subsubsection
  show heading.where(level: 4): set heading(bookmarked: false)
  show heading: it => context {
    let num = if it.numbering != none { counter(heading).display(it.numbering) } else { none }
    // A heading directly after another one gets no space above it in LaTeX,
    // only the previous heading's space below (3pt). (Run-in headings are
    // followed by text on their line.)
    let follows-heading = acm-follows-heading()
    let end-mark = [#metadata(none)<acm-heading-end>]
    if it.level <= 2 {
      // \section, \subsection: block, sans bold, ragged right
      block(above: if follows-heading { texskip(3 * tpt) } else { texskip(9 * tpt) }, below: texskip(3 * tpt), sticky: true, width: 100%, {
        set par(justify: false, first-line-indent: 0pt, hanging-indent: 0pt)
        set text(font: font-sans, weight: "bold")
        if num != none { num; h(1em) }
        it.body
        end-mark
      })
    } else {
      // \subsubsection (sans italic) and \paragraph (serif italic, indented): run-in
      block(above: if follows-heading { texskip(3 * tpt) } else { texskip(6 * tpt) }, below: 0pt, height: 0pt, sticky: true, width: 100%)
      if it.level >= 4 { h(10 * tpt) }
      {
        set text(font: if it.level == 3 { font-sans } else { font-serif }, style: "italic")
        if num != none and it.level == 3 { num; h(1em) }
        it.body
        let s = plain(it.body)
        if s.len() == 0 or not (s.ends-with(".") or s.ends-with("?") or s.ends-with("!") or s.ends-with(":")) [.]
      }
      h(3.5 * tpt, weak: true)
    }
  }
  set heading(numbering: (..n) => {
    let n = n.pos()
    if n.len() <= 3 { numbering("1.1", ..n) } else { none }
  })

  // Footnotes -------------------------------------------------------------------------
  // LaTeX: \skip\footins (7pt), \footnoterule (\kern-3pt, 4pc x .4pt rule,
  // \kern2.6pt); each footnote starts with a \footnotesep (6.6pt) strut and
  // ends with a \strut (depth 3pt): footnote lines get exactly these extents,
  // so consecutive footnotes are 9.6pt apart, lines 10pt, and the last
  // baseline sits on the bottom of the text block.
  set footnote.entry(
    separator: block(height: 3.21 * tpt, above: 0pt, below: 0pt,
      place(top + left, line(length: 4 * 12 * tpt, stroke: 0.4 * tpt))),
    clearance: 4.2 * tpt,
    gap: 0pt,
    indent: 0pt,
  )
  // \textsuperscript: scaled-down regular digits (\sf@size), raised by the
  // math font's sup1 (7.3pt raised 3.62pt in 10pt text; 6pt / 2.91pt in 8pt)
  set super(typographic: false, size: 0.73em, baseline: -0.362em)
  show footnote.entry: it => {
    set text(size: 8 * tpt, top-edge: 6.6 * tpt, bottom-edge: -3 * tpt)
    set super(typographic: false, size: 0.75em, baseline: -0.364em)
    set par(leading: 0.4 * tpt, spacing: 0.4 * tpt, first-line-indent: 0pt, hanging-indent: 0pt)
    let loc = it.note.location()
    super(numbering(it.note.numbering, ..counter(footnote).at(loc)))
    it.note.body
  }

  // Figures & captions -------------------------------------------------------------------
  // \abovecaptionskip (12pt) + the caption's \small strut height (7.7pt)
  // from the bottom of the figure to the caption's first baseline
  set figure(gap: 12 * tpt + 7.7 * tpt - edge-top * 9 * tpt, placement: none)
  // table captions sit above: caption depth + \abovecaptionskip to the table top
  show figure.where(kind: table): set figure(gap: 12.6 * tpt)
  set figure.caption(position: bottom)
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: image): set figure(supplement: [Figure])
  // in-text floats: see below
  // Floats. LaTeX's float boxes start at the top of the text block (85pt),
  // resp. end at its bottom (659pt); Typst's content area is the block of
  // line boxes (86.4pt to 662pt), so floats are shifted by `dy` and the
  // clearance compensates.
  show figure: it => context {
    if type(it.kind) == str and (it.kind.starts-with("acm-thm-") or it.kind == "acm-subfigure") { return it }
    if acm-in-teaser.get() { return it }
    // A float box ending with a caption ends with the caption's \small strut
    // (depth 3.3pt), Typst's frame with the caption line's box (0.3em).
    let ends-with-caption = it.caption != none and figure.caption.position == bottom
    let box-depth = if ends-with-caption { 3.3 * tpt - edge-bottom * 9 * tpt } else { 0pt }
    // a table caption set below the table keeps \abovecaptionskip (12pt) below
    if ends-with-caption and it.kind == table { box-depth += 12 * tpt }
    if it.placement == none {
      // In-text float (LaTeX inserts it from the output routine):
      // \intextsep (12pt) after the depth of the previous text line, and
      // \intextsep + \baselineskip − that depth from the bottom of the box
      // to the next baseline. TeX uses the actual depth of the line; Typst's
      // line boxes always reach 3pt below the baseline: assume a line with
      // descenders (measured: 2.35pt above, 2.37pt below). A paragraph after
      // it is indented (it is a new paragraph in LaTeX when the float stands
      // between blank lines).
      let sep = acm-intextsep.get()
      let below = box-depth + sep + 12 * tpt - 2.37 * tpt - edge-top * 10 * tpt
      block(above: sep + 2.35 * tpt - edge-bottom * 10 * tpt, below: 0pt, width: 100%, it)
      acm-end-environment(below)
      return
    }
    // (`place`s in the figure's body are inside its block: reset them)
    show block: set place(dy: 0pt, clearance: 1.5em)
    // Floats in the same area are \floatsep (12pt) apart. Typst puts a top
    // float's clearance below it and a bottom float's above it: find the
    // neighbouring float on the page with markers inside the float boxes
    // (from the previous layout iteration).
    let marks = query(<acm-float-mark>)
    let i = marks.position(m => m.value.loc == it.location())
    let neighbour = if i != none {
      let page = marks.at(i).location().page()
      let j = if it.placement == top { i + 1 } else { i - 1 }
      if j >= 0 and j < marks.len() {
        let m = marks.at(j)
        if m.value.placement == it.placement and m.location().page() == page { m.value }
      }
    }
    let marked(body) = {
      show figure.caption: c => [#metadata((loc: it.location(), placement: it.placement, depth: box-depth))<acm-float-mark>#c]
      body
    }
    if it.placement == bottom {
      // the bottom of the float box is the bottom of the text block; text
      // baseline (+ its 3pt line box) + \textfloatsep (15pt) above
      let dy = -(edge-bottom * 10 * tpt + box-depth)
      let clearance = if neighbour != none { neighbour.depth + 12 * tpt } else { 15 * tpt - dy }
      set place(dy: dy, clearance: clearance)
      marked(it)
    } else {
      // \textfloatsep (15pt) + \topskip to the text
      let dy = geo.body-top - (first-baseline - edge-top * 10 * tpt)
      let clearance = if neighbour != none { box-depth + 12 * tpt } else { box-depth + 15 * tpt + 10 * tpt - edge-top * 10 * tpt + dy }
      set place(dy: dy, clearance: clearance)
      marked(it)
    }
  }
  // tables: LaTeX tabular geometry, booktabs rules
  set table(stroke: none, inset: acm-table-inset)
  show table: acm-table
  // sub-figures: reset their counter in every figure, caption "(a) text"
  show figure.where(kind: image): it => {
    counter(figure.where(kind: "acm-subfigure")).update(0)
    it
  }
  show figure.where(kind: table): it => {
    counter(figure.where(kind: "acm-subfigure")).update(0)
    it
  }
  show figure.where(kind: "acm-subfigure"): set figure(gap: 6 * tpt)
  show figure.where(kind: "acm-subfigure"): set block(above: 0pt, below: 0pt)
  // acmsmall: journal caption style ("Fig. 1." in sans \small); the
  // proceedings formats use "Figure 1:"
  show figure.caption: it => {
    set text(font: font-sans, size: 9 * tpt)
    set par(leading: size-leading("small"), spacing: size-leading("small"), first-line-indent: 0pt, justify: true)
    let label = if it.kind == image { [Fig.] } else { it.supplement }
    let full = if it.kind == "acm-subfigure" {
      [(#context numbering("a", it.counter.get().first())) #it.body]
    } else {
      // acmart's label separator is an \enspace (0.5em)
      [#label~#context it.counter.display(it.numbering).#h(0.5em)#it.body]
    }
    // a caption below a table (acmart sets table captions on top): the
    // \abovecaptionskip goes below it (see the figure rule); its baseline is
    // 11.96pt below the table (measured)
    if it.kind == table and figure.caption.position == bottom {
      // (with the caption package -- loaded by subcaption -- 8.67pt)
      let with-package = if caption-package == auto { query(figure.where(kind: "acm-subfigure")).len() > 0 } else { caption-package }
      v((if with-package { 8.67 } else { 11.96 }) * tpt - edge-top * 9 * tpt - 12.6 * tpt)
    }
    layout(size => {
      let m = measure(full)
      // a single-line caption is an \hbox in LaTeX: centered, no protrusion;
      // longer captions (or ones with a forced break) are justified paragraphs
      if m.width <= size.width and m.height < 1.5 * 9 * tpt {
        align(center, text(overhang: false, full))
      } else {
        block(width: 100%, align(left, full))
      }
    })
  }

  // Theorems --------------------------------------------------------------------------
  show figure: it => context {
    if not (type(it.kind) == str and it.kind.starts-with("acm-thm-")) { return it }
    let children = if it.body.has("children") { it.body.children } else { (it.body,) }
    let meta = children.find(c => c.func() == metadata)
    let style = if meta != none { meta.value.style } else { "plain" }
    let title = if meta != none { meta.value.title } else { none }
    let body = children.filter(c => c.func() != metadata).join()
    // acmplain / acmdefinition: .5\baselineskip above and below (none above
    // directly after a heading), head indented by \parindent
    block(above: if acm-follows-heading() { texskip(0pt) } else { texskip(6 * tpt) }, below: 0pt, breakable: true, width: 100%, sticky: false, {
      set par(first-line-indent: 0pt)
      set align(left)
      h(10 * tpt)
      let head = [#it.supplement #context it.counter.display(it.numbering)#if title != none [ (#title)].]
      if style == "plain" { smallcaps(head) } else { emph(head) }
      h(0.5em)
      if style == "plain" { emph(body) } else { body }
    })
    acm-end-environment(texskip(6 * tpt))
  }

  // Bibliography -------------------------------------------------------------------------
  set bibliography(
    title: [References],
    style: _acm-style(author-year: citation-style == "author-year", doi-url: doi-style == "url"),
  )
  show bibliography: it => {
    show "'": "’" // bibtex output gets TeX's curly apostrophes
    // numeric labels "[n]" as in LaTeX's thebibliography: every line starts
    // at the widest label + \labelsep (4pt, with `review` 5pt: see the
    // lists); the label is pulled back into that space and right-aligned
    // (the widest label is that of the last entry: number of cited keys)
    let label-width() = {
      let n = if it.full { 99 } else { query(cite).map(c => c.key).dedup().len() }
      // measured piecewise: "[n]" itself would match the label rule below
      ("[", str(calc.max(n, 1)), "]").map(t => measure(text(size: 8 * tpt, t)).width).sum()
    }
    show regex("^\[\d+\]"): l => {
      context {
        h(-label-width() - labelsep)
        box(width: label-width(), align(right, l))
        h(labelsep)
      }
    }
    // author-year: hanging indent 10pt; the CSL marks each entry's start
    show underline: u => if _plain(u.body) == "\u{200B}" { h(-10 * tpt) } else { u }
    let indent() = if citation-style == "numeric" { label-width() + labelsep } else { 10 * tpt }
    show heading: h => context pad(left: -indent(), h)
    set text(size: 8 * tpt)
    set par(leading: size-leading("footnotesize"), spacing: size-leading("footnotesize"), first-line-indent: 0pt, justify: true)
    show heading: set text(size: 10 * tpt)
    show heading: set par(leading: size-leading("normalsize"))
    // heading baseline -> first entry: 3pt + the entries' 10pt baselineskip
    show heading: set block(below: 3 * tpt + 10 * tpt - edge-bottom * 10 * tpt - edge-top * 8 * tpt)
    // the heading's space above would be lost at the start of the pad
    context block(above: texskip(9 * tpt), below: 0pt, width: 100%, pad(left: indent(), it))
  }

  // ---------------------------------------------------------------------------
  //  Title block
  //  acmsmall: the journal title block, one column (two-column formats put it
  //  above both columns, \twocolumn[…])
  // ---------------------------------------------------------------------------
  let author-link(a, body) = {
    if "orcid" in a and a.orcid != none {
      let url = if a.orcid.starts-with("http") { a.orcid } else { "https://orcid.org/" + a.orcid }
      link(url, body)
    } else { body }
  }

  // footnote marks for author notes
  let note-index = 0
  let author-marks = ()
  for a in authors {
    let marks = ()
    for n in as-array(a.at("note", default: none)) {
      note-index += 1
      marks.push(note-index)
    }
    for m in as-array(a.at("note-mark", default: none)) { marks.push(m) }
    author-marks.push(marks)
  }

  // LaTeX stacks the title block by the TeX heights and depths of the
  // characters in its lines (no struts): the title is a top-aligned \parbox
  // whose first baseline lies the first line's height below the top of the
  // text block, and the authors and the abstract follow at a fixed distance
  // from the depth of the previous line to the height of the next one.
  let title-metrics() = {
    let size = 14.4 * tpt
    let lines = greedy-lines(plain-lines(title), text-width,
      s => text(font: font-sans, weight: "bold", size: size, s))
    let first = tfm-extent("title", lines.first())
    let last = if subtitle != none {
      let sub = greedy-lines(plain-lines(subtitle), text-width, s => text(font: font-sans, size: 10 * tpt, s))
      (d: tfm-extent("sans", sub.last()).d * 10 * tpt, size: 10 * tpt)
    } else { (d: tfm-extent("title", lines.last()).d * size, size: size) }
    (height: first.h * size, depth: last.d, last-size: last.size)
  }
  let group-text(g) = {
    let names = g.authors.map(a => upper(plain(a.name))).join(", ") + ","
    let affs = g.affiliations.map(aff => (aff.at("institution", default: none), aff.at("country", default: none))
      .filter(x => x != none).map(plain).join(", ")).join(", ")
    (names: names, affs: affs)
  }
  let author-metrics() = {
    let anon = "ANONYMOUS AUTHOR(S)"
    if anonymous {
      let last = if submission-id != none { "Submission Id: " + plain(submission-id) } else { anon }
      (height: tfm-extent("sans", anon).h * 10.95 * tpt, depth: tfm-extent("sans", last).d * 10.95 * tpt)
    } else if groups.len() > 0 {
      let (f, l) = (group-text(groups.first()), group-text(groups.last()))
      // superscript marks on the first line reach above the capitals: tops
      // measured relative to those of "ANN ALPHA" (8pt marks raised 3.97pt)
      let cap = tfm-extent("sans", "ANN ALPHA,").h * 10.95 * tpt
      let extra = ("∗": 0, "✉": 1.154, "†": 2.329, "‡": 2.329, "§": 3.975, "¶": 3.975, "‖": 3.975)
      let marks-top = 0pt
      for a in groups.first().authors {
        let i = authors.position(x => x == a)
        let syms = author-marks.at(i).map(m => fnsymbol(m).clusters().first())
        if a.at("corresponding", default: false) { syms.push("✉") }
        for m in syms { marks-top = calc.max(marks-top, cap + extra.at(m, default: 3.975) * tpt) }
      }
      (
        height: calc.max(tfm-extent("sans", f.names).h * 10.95 * tpt, tfm-extent("serif", f.affs).h * 9 * tpt, marks-top),
        depth: calc.max(tfm-extent("sans", l.names).d * 10.95 * tpt, tfm-extent("serif", l.affs).d * 9 * tpt),
      )
    } else { (height: 0.657 * 10.95 * tpt, depth: 0.205 * 10.95 * tpt) }
  }

  let title-block = context {
    let title-metrics = title-metrics()
    let author-metrics = author-metrics()
    set par(justify: false, first-line-indent: 0pt, hanging-indent: 0pt)
    // Title (\LARGE\sffamily\bfseries, ragged right)
    {
      set text(font: font-sans, weight: "bold", size: 14.4 * tpt)
      set par(leading: size-leading("LARGE"), spacing: size-leading("LARGE"))
      // the fixed placement corresponds to a first line of height 0.6935em
      v(title-metrics.height - 0.6935 * 14.4 * tpt - 0.02pt)
      block(above: 0pt, below: 0pt, {
        title
        if subtitle != none {
          // the subtitle's paragraph ends outside its font group, so its
          // lines keep the title's 17pt \baselineskip
          set text(size: 10 * tpt, weight: "regular")
          set par(leading: 17 * tpt - (edge-top + edge-bottom) * 10 * tpt)
          block(above: 17 * tpt - edge-bottom * 14.4 * tpt - edge-top * 10 * tpt, below: 0pt, par(subtitle))
        }
      })
    }

    // Authors (\large\sffamily, uppercase) with affiliations (\small\rmfamily)
    // title box (\par\bigskip) to the first author line: 12.55pt
    let first-author-skip = (title-metrics.depth + 12.55pt + author-metrics.height
      - edge-bottom * title-metrics.last-size - edge-top * 10.95 * tpt)
    block(above: first-author-skip, below: 0pt, {
      set text(font: font-sans, size: 10.95 * tpt)
      set par(leading: size-leading("large"), spacing: size-leading("large"))
      if anonymous {
        upper[Anonymous Author(s)]
        if submission-id != none [\ Submission Id: #submission-id]
      } else {
        let idx = 0
        for g in groups {
          let names = ()
          for a in g.authors {
            let i = authors.position(x => x == a)
            let marks = author-marks.at(i)
            names.push({
              author-link(a, upper(a.name))
              // \correspondingauthor: \textsuperscript{\ding{41}} (acmart 2.20)
              // every mark is a math superscript: \scriptspace (0.5pt) after it
              for m in marks { super(fnsymbol(m)); h(0.5 * tpt) }
              if a.at("corresponding", default: false) { super(envelope); h(0.5 * tpt) }
            })
          }
          let affs = g.affiliations.map(aff => {
            let parts = ()
            for (k, v) in aff {
              if k == "institution" { parts.push(v) } else if k == "country" { parts.push(v) }
            }
            parts.join(", ")
          })
          par({
            andify(names)
            if affs.len() > 0 {
              [,]
              text(font: font-serif, size: 9 * tpt)[~#andify(affs)]
            }
          })
        }
      }
    })

    // Teaser (\@mkteasers: \par\bigskip, the figure, \par … \medskip):
    // its top lies the authors' depth + 13pt below their last baseline
    // (\bigskip + \lineskip; measured)
    if teaser != none {
      block(above: author-metrics.depth + 13 * tpt - edge-bottom * 10.95 * tpt, below: 0pt, width: 100%, {
        acm-in-teaser.update(true)
        teaser
        acm-in-teaser.update(false)
      })
    }

    // Abstract (\small, first paragraph not indented)
    // last author line to the abstract's first line: 9.33pt
    let abstract-height = if abstract == none { 0pt } else {
      let lines = greedy-lines(plain-lines(abstract), text-width, s => text(font: font-serif, size: 9 * tpt, s))
      tfm-extent("serif", lines.first()).h * 9 * tpt
    }
    // after a teaser: from the caption's last baseline (its \small strut has
    // depth 3.3pt) + \medskip … (measured)
    let after-authors = if teaser != none {
      3.3 * tpt + 9 * tpt + abstract-height - edge-bottom * 9 * tpt - edge-top * 9 * tpt
    } else {
      author-metrics.depth + 9.33pt + abstract-height - edge-bottom * 10.95 * tpt - edge-top * 9 * tpt
    }
    let small-skip(d) = d - (edge-bottom + edge-top) * 9 * tpt
    set text(size: 9 * tpt)
    set par(leading: size-leading("small"), spacing: size-leading("small"), justify: true)
    if abstract != none {
      place(hide(heading(level: 1, numbering: none, outlined: false, bookmarked: true)[Abstract]))
      block(above: after-authors, below: 0pt, width: 100%, {
        set par(first-line-indent: (amount: 10 * tpt, all: false))
        abstract
      })
    }

    // CCS concepts
    let concepts = ()
    for c in ccs {
      let (sig, desc) = if type(c) == array { (c.at(0), c.slice(1)) } else { (100, (c,)) }
      let parts = if desc.len() == 1 and type(desc.first()) == str { desc.first().split("~") } else { desc }
      let general = parts.at(0)
      let specific = parts.at(1, default: none)
      let pos = concepts.position(x => x.general == general)
      if pos == none {
        concepts.push((general: general, specifics: ()))
        pos = concepts.len() - 1
      }
      if specific != none { concepts.at(pos).specifics.push((sig, specific)) }
    }
    // \@specialsection: \par\medskip\small -> baselineskip 11pt + 4.2pt
    if print-ccs and concepts.len() > 0 {
      block(above: small-skip(15.2 * tpt), below: 0pt, width: 100%, par(first-line-indent: 0pt, {
        [CCS Concepts: ]
        let items = concepts.map(c => {
          [• *#c.general*]
          if c.specifics.len() > 0 {
            [ #sym.arrow.r ]
            c
              .specifics
              .map(((sig, s)) => if sig > 499 { strong(s) } else if sig > 299 { emph(s) } else { s })
              .join("; ")
          }
        })
        items.join("; ")
        [.]
      }))
    }

    // Keywords
    if keywords != none {
      let kw = if type(keywords) == array { keywords.join(", ") } else { keywords }
      block(above: small-skip(15.2 * tpt), below: 0pt, width: 100%, par(first-line-indent: 0pt)[#if is-journal [Additional Key Words and Phrases] else [Keywords]: #kw])
    }

    // ACM Reference Format (\par\medskip\small, as the CCS concepts)
    if print-acmref {
      block(above: small-skip(15.2 * tpt), below: 0pt, width: 100%, {
        set par(first-line-indent: 0pt)
        // \@mkbibcitation: \def\\{\unskip{} \ignorespaces}
        show linebreak: [ ]
        par(strong[ACM Reference Format:])
        par({
          if anonymous [Anonymous Author(s)] else { andify(author-names) }
          [. #year. ]
          title
          if subtitle == none [. ] else [: #subtitle. ]
          if not nonacm {
            if bibstrip {
              [#emph(journal-info.short) #volume, #number#if article != none [, Article~#article] (#pub-date), ]
              context {
                let n = counter(page).final().first()
                link(locate(<acmart-last-page>).position())[#n]
                if n == 1 [~page.] else [~pages.]
              }
            } else {
              [In #emph(booktitle)]
              if editors.len() == 0 [_._] else [_,_ #andify(editors) #if editors.len() > 1 [(Eds.)] else [(Ed.)].]
              [ ACM, New York, NY, USA#if article != none [, Article~#article]]
              context {
                let n = counter(page).final().first()
                [, ]
                link(locate(<acmart-last-page>).position())[#n]
                if n == 1 [~page.] else [~pages.]
              }
            }
          }
          if doi != none [ #link("https://doi.org/" + doi)]
        })
      })
    }
  }

  // ---------------------------------------------------------------------------
  //  First-page footnote block: author notes, contact information, copyright
  // ---------------------------------------------------------------------------
  let contact-info = if anonymous or not bibstrip-or-tog { none } else if authors-addresses != auto { authors-addresses } else if authors.len() > 0 {
    let entries = ()
    for a in authors {
      let s = ()
      s.push(author-link(a, a.name))
      for (k, v) in a {
        if k == "email" {
          for e in as-array(v) { s.push((", ", if link-emails { link("mailto:" + e, e) } else { e })) }
        } else if k == "affiliation" {
          // \institution is preceded by ", " the first time and by " and "
          // after that; the other fields by ", "
          let first = true
          for aff in as-array(v) {
            for (ak, av) in aff {
              if ak == "institution" {
                s.push((if first { ", " } else { " and " }, av))
                first = false
              } else if ak in ("department", "city", "state", "country") { s.push((", ", av)) }
            }
          }
        }
      }
      entries.push(s.first() + s.slice(1).map(((sep, x)) => sep + x).join())
    }
    [#if authors.len() > 1 [Authors’] else [Author’s] Contact Information: #entries.join("; ").]
  } else { none }

  let permission-block = if nonacm {
    if copyright == "cc" { copyright-permission(copyright, cc-type: cc-type, cc-version: cc-version) } else { none }
  } else {
    let owner = copyright-owner(copyright)
    let perm = if not authorversion { copyright-permission(copyright, cc-type: cc-type, cc-version: cc-version) } else { none }
    // (above: the paragraph spacing the other footnote parts start with: every
    // part's first baseline lies 9.36pt below its rule, as in LaTeX)
    block(above: size-leading("footnotesize"), below: 0pt, width: 100%, {
      set par(spacing: size-leading("footnotesize") + 1 * tpt)
      if authordraft {
        // \raisebox{-2ex}[0pt][0pt]{\makebox[0pt][l]{\large\bfseries …}} in
        // black over the first line, then the block in gray .9
        place(top + left, dy: edge-top * 8 * tpt + 2 * 3.43 * tpt, text(size: 10.95 * tpt, weight: "bold", top-edge: "baseline", bottom-edge: "baseline")[Unpublished working draft. Not for distribution.])
      }
      set text(fill: luma(90%)) if authordraft
      if perm != none { par(perm) }
      if not bibstrip and conference != none {
        par(emph[#conference.at("short-name", default: conference.name), #conference.venue])
      }
      par({
        if owner != none { [© #copyright-year #owner]; linebreak() } else if copyright-year != none [#copyright-year. ]
        if authorversion {
          [This is the author’s version of the work. It is posted here for your personal use. Not for redistribution. The definitive Version of Record was published in #if bibstrip { emph(journal-info.name) } else { emph(booktitle) }#if doi != none [, #link("https://doi.org/" + doi)].]
        } else if bibstrip {
          [ACM~#journal-info.issn-online/#year/#month\-ART#article]
          linebreak()
          link("https://doi.org/" + doi)
        } else {
          if isbn != none { [ACM~ISBN~#isbn]; linebreak() }
          if doi != none { link("https://doi.org/" + doi) }
        }
      })
      // the authorversion text ends with \\: an empty last line
      if authorversion { v(size-leading("footnotesize") + 8 * tpt) }
    })
  }

  let fn-rule-full = line(length: 100%, stroke: 0.4 * tpt)
  let fn-rule-short = line(length: 4 * 12 * tpt, stroke: 0.4 * tpt)
  let rule-to-baseline = 9.05 * tpt
  let baseline-to-rule = 8.7 * tpt
  let fn-top = edge-top * 8 * tpt
  let fn-bot = edge-bottom * 8 * tpt

  // acmsmall: first-page footnotes of the one-column journal formats
  let first-page-notes = {
    let parts = ()
    if not anonymous and notes.len() > 0 {
      parts.push((rule: fn-rule-short, body: {
        for (i, n) in notes.enumerate() {
          // \@makefnmark: a 6pt superscript, then \scriptspace (0.5pt)
          par[#super(size: 6 * tpt, fnsymbol(i + 1))#h(0.5 * tpt)#n]
        }
      }))
    }
    // \thanks goes into the contact information's footnote, each one a
    // paragraph closed by \@addpunct.; "A note" when anonymous
    let add-punct(t) = {
      let last = plain(t).trim().trim(regex("[)\]’”'\"]"), at: end, repeat: true)
      if last.len() > 0 and last.clusters().last() in (".", "?", "!", ":", ";", ",") { t } else { t + [.] }
    }
    let addresses = as-array(thanks).map(t => par(add-punct(if anonymous [A note] else { t })))
    // a separate footnote: its \footnotesep strut follows the \thanks'
    // final strut, 9.56pt instead of a baselineskip (measured)
    if contact-info != none {
      if addresses.len() > 0 { addresses.push(v(-0.41pt)) }
      addresses.push(par(contact-info))
    }
    if addresses.len() > 0 { parts.push((rule: fn-rule-full, body: addresses.join())) }
    if permission-block != none { parts.push((rule: fn-rule-full, body: permission-block)) }
    parts
  }

  let first-page-block = if first-page-notes.len() > 0 {
    place(bottom, float: true, clearance: 4 * tpt, dy: -0.8 * tpt, block(width: 100%, {
      set text(size: 8 * tpt)
      set par(leading: size-leading("footnotesize"), spacing: size-leading("footnotesize"), first-line-indent: 0pt, justify: true)
      for (i, part) in first-page-notes.enumerate() {
        if i > 0 { v(baseline-to-rule - fn-bot, weak: false) }
        part.rule
        v(rule-to-baseline - fn-top - 0.4 * tpt)
        part.body
      }
    }))
  } else { none }

  // ---------------------------------------------------------------------------
  //  Output
  // ---------------------------------------------------------------------------
  first-page-block
  // The top matter is the first top float of page 1: figures anchored on the
  // first page then end up below it (LaTeX would defer them to page 2).
  // Its first baseline sits \topskip below the top of the text body. The
  // last line of the top matter is followed by the first line of the body
  // 20.32pt (bp) below, whether that is text or a \section (whose space
  // above is absorbed); LaTeX often stretches this gap on page 1.
  // Without abstract, CCS, keywords and reference format, the top matter ends
  // with the authors (\large): then the gap is 27.09pt.
  let ends-with-authors = abstract == none and not (print-ccs and ccs.len() > 0) and keywords == none and not print-acmref
  place(
    top,
    float: true,
    clearance: if ends-with-authors {
      27.09pt - edge-bottom * 10.95 * tpt - edge-top * 10 * tpt - edge-top * (14.4 - 10) * tpt
    } else {
      20.32pt - edge-bottom * 9 * tpt - edge-top * 10 * tpt - edge-top * (14.4 - 10) * tpt
    },
    dy: -edge-top * (14.4 - 10) * tpt,
    block(width: 100%, title-block),
  )
  body

  // Received dates (\received) at the very end
  if received.len() > 0 {
    let parts = ()
    for (i, r) in received.enumerate() {
      if type(r) == array {
        parts.push([#r.at(0) #r.at(1)])
      } else if i == 0 { parts.push([Received #r]) } else { parts.push([revised #r]) }
    }
    block(above: texskip(8.4 * tpt, size: "small"), width: 100%, {
      set text(size: 9 * tpt)
      set par(first-line-indent: 0pt)
      parts.join("; ")
    })
  }
  [#metadata(none)<acmart-last-page>]
}
