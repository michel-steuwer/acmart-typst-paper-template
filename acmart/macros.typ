// =============================================================================
//  acmart for Typst: LaTeX package equivalents shared across papers
//  (mathpartir, algorithmicx, listings, amsmath/natbib/pifont odds and ends).
//  Re-exported by lib.typ: `#import "@local/acmart:0.1.0": *` brings them in.
//
//  Naming: helpers meant for math are hyphen-free (in math `a-b` is a minus)
//  and avoid Typst's own math names (`mid`, `bar`, `colon`, …).
//  All lengths are TeX points (`tpt`); the TeX font parameters are those of
//  acmart's fonts (Libertine text, newtxmath).
// =============================================================================

#import "core.typ": *

#let _baselineskip = baselineskip // (shadowed by parameters below)

/// The (ascent, descent) of `body` set on one line, from the ink bounds of
/// its glyphs (TeX's box height and depth). Call inside `context`.
#let ink-extent(body, width: auto) = {
  let st(x) = text(top-edge: "bounds", bottom-edge: "bounds", x)
  let down = box(width: 0pt, height: 100pt, baseline: 100pt)
  let up = box(width: 0pt, height: 100pt)
  let a = measure(box(st[#body#down]), width: width).height - 100pt
  let d = measure(box(st[#body#up]), width: width).height - 100pt
  (calc.max(a, 0pt), calc.max(d, 0pt))
}

// a formula as a display-style inline equation (mathpartir sets its
// premises and conclusions in \displaystyle)
#let _display(x) = if type(x) == content and x.func() == math.equation {
  math.equation(block: false, math.display(x.body))
} else { x }

#let _label(k) = if type(k) == label { k } else { label(k) }

// -----------------------------------------------------------------------------
//  Text
// -----------------------------------------------------------------------------

/// \indent (\parindent = 10pt). Typst indents only a paragraph that directly
/// follows another one; LaTeX also indents one that starts after a display,
/// list or \medskip when the source has a blank line there. Write `#indent`
/// at the start of such a paragraph (not after an in-text figure: the
/// template indents that paragraph itself).
#let indent = h(10 * tpt)

/// algpseudocode's \textproc: small caps in the text font (also in math).
#let textproc = textsc

/// \fbox{…}: a frame \fboxsep around the tight (ink) extent of `body`, the
/// \fboxrule lying inside the box as in TeX. Horizontal material only.
#let fbox(body, sep: 3 * tpt, rule: 0.4 * tpt) = box(
  stroke: rule,
  inset: sep + rule,
  outset: -rule / 2,
  baseline: 0pt,
  text(top-edge: "bounds", bottom-edge: "bounds", body),
)

/// amsmath's \boxed{…}: a display-style formula in an \fbox.
#let boxed(body, sep: 3 * tpt, rule: 0.4 * tpt) = fbox(
  math.equation(block: false, math.display(body)),
  sep: sep,
  rule: rule,
)

/// \shortstack[c]{a \\ b}: the lines stacked with \lineskip (3pt) between
/// their ink boxes and aligned (`align`) in the widest one; the baseline is
/// that of the last line.
#let shortstack(..lines, align: center, lineskip: 3 * tpt) = {
  let ls = lines.pos()
  set par(first-line-indent: 0pt, justify: false)
  box(baseline: edge-bottom * 1em, stack(
    dir: ttb,
    spacing: lineskip,
    ..ls.enumerate().map(((i, l)) => std.align(align, text(
      top-edge: "bounds",
      bottom-edge: if i == ls.len() - 1 { -edge-bottom * 1em } else { "bounds" },
      l,
    ))),
  ))
}

/// pifont's \ding{n}: ZapfDingbats code 51/52 (✓/✔) or 55/56 (✗/✘), or
/// any character, taken from DejaVu Sans Mono (a font embedded in Typst)
/// and widened to the ZapfDingbats proportions.
#let ding(c) = {
  let c = if type(c) == int { ("51": "✓", "52": "✔", "55": "✗", "56": "✘").at(str(c)) } else { c }
  box(scale(x: 165%, y: 112%, origin: bottom + left, reflow: true, text(font: "DejaVu Sans Mono", c)))
}
/// \ding{51} (✓) and \ding{55} (✗)
#let cmark = ding(51)
#let xmark = ding(55)

// natbib-style citations. Keys are strings (keys containing "/", like
// DBLP's, cannot be written as @key) or labels.
/// \citep{a,b}: one parenthetical citation of all keys.
#let citep(..keys) = keys.pos().map(k => cite(_label(k))).join()
/// \citet{a}: Author (Year); several keys are joined by commas.
#let citet(..keys) = keys.pos().map(k => cite(_label(k), form: "prose")).join([, ])
/// \citeauthor{a}
#let citeauthor(key) = cite(_label(key), form: "author")
/// \citeyear{a}
#let citeyear(key) = cite(_label(key), form: "year")

/// \footnotetext{…}: the footnote text without a mark at this point, for a
/// \footnotemark set elsewhere (e.g. in a table): `#footnotetext(<fn:x>)[…]`.
#let footnotetext(key, body) = box(width: 0pt, hide[#footnote(body)#_label(key)])
/// \footnotemark: the number of the footnote `key` (see `footnotetext`).
#let footnotemark(key) = ref(_label(key))

// -----------------------------------------------------------------------------
//  Math alphabets (newtxmath takes \mathit, \mathsf, \mathbf, \mathtt from
//  the text fonts; \text and \mathrm are `textrm`)
// -----------------------------------------------------------------------------

/// \mathit{…}: text italic (multi-letter words keep text spacing).
#let mathit(body) = text(font: font-serif, style: "italic", body)
/// \mathsf{…}
#let mathsf(body) = text(font: font-sans, style: "normal", body)
/// \mathbf{…}: text bold, upright.
#let mathbf(body) = text(font: font-serif, weight: "bold", style: "normal", body)
/// \mathtt{…}
#let mathtt(body) = text(font: font-mono, style: "normal", body)

#let _cal = "𝒜ℬ𝒞𝒟ℰℱ𝒢ℋℐ𝒥𝒦ℒℳ𝒩𝒪𝒫𝒬ℛ𝒮𝒯𝒰𝒱𝒲𝒳𝒴𝒵".clusters()
/// \mathcal{A}: newtxmath's \mathcal is a Computer-Modern-like calligraphic
/// alphabet; Libertinus Math only has a florid script, so the letters come
/// from Latin Modern Math (bundled in fonts/). Capital letters, as \mathcal.
#let mathcal(s) = {
  let s = if type(s) == content and s.has("text") { s.text } else { s }
  text(font: "Latin Modern Math", s.clusters().map(c => {
    let i = "ABCDEFGHIJKLMNOPQRSTUVWXYZ".position(c)
    if i == none { c } else { _cal.at(i) }
  }).join())
}

// -----------------------------------------------------------------------------
//  Math spacing and symbols
// -----------------------------------------------------------------------------
// TeX keeps an atom's class spacing (thin after punctuation, medium around a
// binary operator, thick around a relation) next to explicit glue such as
// `~`; Typst drops it next to explicit `h()`. The *tsp spaces put it back.

/// `\ ` or `~` in math: an interword space of the text font (.25em;
/// Typst's `space` is wider).
#let tsp = h(0.25em)
/// `~` next to a relation: thick space + interword space.
#let reltsp = h(5em / 18 + 0.25em)
/// `~` next to a binary operator: medium space + interword space.
#let bintsp = h(4em / 18 + 0.25em)
/// `,~`: the thin space after punctuation + interword space.
#let punctsp = h(1em / 6 + 0.25em)
/// `, \quad`
#let punctquad = h(1em / 6 + 1em)

/// \iff = \;\Longleftrightarrow\; (the relation's thick spaces and \;).
#let iff = $thick thick <==> thick thick$
/// amsmath's \colon: an ordinary colon, 2mu before and 6mu after.
#let tcolon = [#h(1em / 9)#math.class("normal", ":")#h(1em / 3)]
/// \mid: a bar with relation spacing (Typst's `mid` is lr's middle delimiter).
#let vmid = math.class("relation", sym.divides)
/// \vert: `|` as an ordinary symbol (Typst's `|` is a fence).
#let vert = math.class("normal", "|")
/// \neg: an ordinary symbol.
#let neg = math.class("normal", sym.not)
/// `::=`: three relations without space between them (one relation atom).
#let bnf = math.class("relation", [#math.class("normal", ":")#math.class("normal", ":")#math.class("normal", "=")])

/// \ldots in math: three \ldotp with thin spaces between them and after them
/// (the space before the following comma); `ldotsb` without the space after
/// (between binary operators: `a + ldotsb + b`).
#let ldotsb = [#math.class("normal", ".")#h(1em / 6)#math.class("normal", ".")#h(1em / 6)#math.class("normal", ".")]
#let ldots = [#ldotsb#h(1em / 6)]
/// \cdots: three \cdotp (punctuation: a thin space after each).
#let cdots = $dot.c thin dot.c thin dot.c thin$

/// amsmath's \xrightarrow{label}: the arrow is 14mu (script style) longer
/// than the label and at least as long as \rightarrowfill's natural width;
/// it is built like \rightarrowfill (\relbar, \mkern-7mu, \relbar pieces
/// overlapping by 2mu + 2mu, \mkern-7mu, \rightarrow), so that it has
/// exactly that length. (Lengths are computed in em, which scale with the
/// script level.)
#let xrightarrow(label) = context {
  let fs = text.size // the size of text, also in scripts; em lengths scale
  let w(x) = measure(math.equation(block: false, x)).width / fs
  let mu = 1 / 18
  let aw = w(sym.arrow.r)
  let rw = w(sym.minus)
  let len = calc.max(w(math.script(label)) + 14 * mu * 0.7, rw + aw - 14 * mu)
  // \relbar pieces covering [0, e]; the arrow head overlaps the last by 7mu
  let e = len - aw + 7 * mu
  let xs = if e <= rw { (0,) } else {
    let n = calc.ceil((e - rw) / (rw - 4 * mu)) + 1
    range(n).map(i => i * (e - rw) / (n - 1))
  }
  let bar = math.class("normal", sym.minus)
  let x = 0
  let arrow = ()
  for x1 in xs {
    arrow.push(h((x1 - x) * 1em))
    arrow.push(bar)
    x = x1 + rw
  }
  arrow.push(h((len - aw - x) * 1em))
  arrow.push(math.class("normal", sym.arrow.r))
  math.class("relation", math.attach(math.limits(arrow.join()), t: label))
}
/// Short for `xrightarrow`.
#let xto = xrightarrow

// amsmath's \big@size: 1.2 × the height + depth of a parenthesis.
#let _big(f, d) = math.lr(size: f * 1.2em, d)
/// \big( … : the delimiter `d` at amsmath's \big size (`big(\()`).
#let big(d) = _big(1, d)
#let Big(d) = _big(1.5, d)
#let bigg(d) = _big(2, d)
#let Bigg(d) = _big(2.5, d)
/// \bigl, \bigr, \bigm: \big delimiters as opening, closing, relation.
#let bigl(d) = math.class("opening", big(d))
#let bigr(d) = math.class("closing", big(d))
#let bigm(d) = math.class("relation", big(d))

// -----------------------------------------------------------------------------
//  mathpartir: \inferrule and the mathpar environment
// -----------------------------------------------------------------------------

/// mathpartir's \TirNameStyle (\small\textsc), the default rule-name style.
#let rule-name(it) = text(font: font-serif, size: 9 * tpt, smallcaps(it))

/// mathpartir's \inferrule[label]{premises}{conclusion}: all positional
/// arguments but the last are premises, the last is the conclusion.
///
/// The rule is a display-style TeX fraction: the rule (newtxmath: .056em) on
/// the math axis, 3 rule thicknesses of clearance to the premise and
/// conclusion lines (which contain a \strut), \nulldelimiterspace on both
/// sides; its baseline is the math baseline.
///
/// - Premises are items set 2em (`sep`) apart on one line; `linebreak()`
///   (mathpartir's `\\\\`) starts a new line, an array is a line of its own,
///   `stack: true` puts every premise on its own line. Lines are stacked
///   from the bottom up without interline glue (mathpartir's vbox). A
///   `none` premise is an empty one (\inferrule{ }{…}: the rule is drawn).
/// - `label`: the name above the rule (\inferrule[…]); `right`: a name to
///   the right after \; (\inferrule*[right=…]); `Right`: the same without
///   taking width. Names are set in `name-style` (default \small\textsc;
///   `none` for names that are styled already).
/// - `star`: \inferrule* (the box is raised so that its depth is a \strut's).
#let inferrule(
  label: none,
  right: none,
  Right: none,
  star: false,
  sep: 2em,
  stack: false,
  name-style: auto,
  ..args,
) = context {
  let fs = text.size
  let B = baselineskip()
  let th = 0.056 * fs // default rule thickness (\fontdimen8 of the extension font)
  let ax = 0.257 * fs // math axis
  let num1 = 0.677 * fs
  let denom1 = 0.686 * fs
  let nd = 1.2 * tpt // \nulldelimiterspace
  let style = if name-style == auto { rule-name } else if name-style == none { x => x } else { name-style }
  let pos = args.pos()
  assert(pos.len() >= 1, message: "inferrule: needs at least a conclusion")
  let concl = _display(pos.last())
  let prems = pos.slice(0, -1)
  let has-prem = prems.len() > 0
  // premise lines
  let lines = ()
  let cur = ()
  for p in prems {
    if p == none { continue }
    if p == linebreak() {
      if cur.len() > 0 { lines.push(cur); cur = () }
    } else if type(p) == array {
      if cur.len() > 0 { lines.push(cur); cur = () }
      lines.push(p.map(_display))
    } else if stack {
      if cur.len() > 0 { lines.push(cur); cur = () }
      lines.push((_display(p),))
    } else {
      cur.push(_display(p))
    }
  }
  if cur.len() > 0 { lines.push(cur) }
  let plines = lines.map(l => l.join(h(sep)))
  // every line has at least the height and depth of a \strut; the lines
  // touch (no interline glue), so baselines are depth + height apart
  let strut(ad) = (calc.max(ad.at(0), 0.7 * B), calc.max(ad.at(1), 0.3 * B))
  let pads = plines.map(l => strut(ink-extent(l)))
  let pbase = (0pt,) // baselines relative to the first line
  for k in range(1, plines.len()) {
    pbase.push(pbase.last() + pads.at(k - 1).at(1) + pads.at(k).at(0))
  }
  let (pa, pd) = if plines.len() > 0 { (pads.first().at(0) + pbase.last(), pads.last().at(1)) } else { (0pt, 0pt) }
  let (ca, cd) = strut(ink-extent(concl))
  let pws = plines.map(l => measure(l).width)
  let pw = if plines.len() > 0 { calc.max(..pws) } else { 0pt }
  let cw = measure(concl).width
  let w = calc.max(pw, cw)
  // TeX's generalized fraction (display style), relative to the math baseline
  let u = calc.max(num1, ax + 3.5 * th + pd) // last premise baseline above
  let v = calc.max(denom1, ca + 3.5 * th - ax) // conclusion baseline below
  let H0 = u + pa
  // the name stacked above: \baselineskip, or \lineskip .2em when closer than
  // \lineskiplimit .3em (mathpartir's \mpr@rulelineskip)
  let lab = if label != none { style(label) }
  let (la, ld) = if lab != none { ink-extent(lab) } else { (0pt, 0pt) }
  let wl = if lab != none { measure(lab).width } else { 0pt }
  let lab-base = if lab == none { 0pt } else if B - ld - H0 >= 0.3 * fs { B } else { H0 + 0.2 * fs + ld }
  let btop = if lab != none { lab-base + la } else { H0 }
  // right name on the math baseline after \;
  let rl = if right != none { style(right) } else if Right != none { style(Right) } else { none }
  let thick = 5 / 18 * fs
  let (ra, rd) = if rl != none { ink-extent(rl) } else { (0pt, 0pt) }
  let rw = if rl != none { measure(rl).width } else { 0pt }
  let fw = w + 2 * nd
  let width = calc.max(fw + (if right != none { thick + rw } else { 0pt }), wl)
  let depth = calc.max(v + cd, rd)
  let raise = if star { depth - 0.3 * B } else { 0pt }
  let y(base) = btop + base // from the box top
  let place-line(yb, x, body) = {
    let (a, _) = ink-extent(body)
    place(top + left, dx: x, dy: yb - a, box(text(top-edge: "bounds", bottom-edge: "baseline", body)))
  }
  box(width: width, height: btop + depth, baseline: depth - raise, {
    if lab != none { place-line(y(-lab-base), 0pt, lab) }
    for (k, l) in plines.enumerate() {
      place-line(y(-u - pbase.last() + pbase.at(k)), nd + (w - pws.at(k)) / 2, l)
    }
    if has-prem { place(top + left, dx: nd, dy: y(-ax) - th / 2, line(length: w, stroke: th)) }
    place-line(y(v), nd + (w - cw) / 2, concl)
    if rl != none { place-line(y(0pt), fw + thick, rl) }
  })
}

/// One row of a mathpar, `width` wide: the items on a common baseline, set
/// like a centred TeX line with \and = \hskip 20pt plus .5fil minus 5pt
/// between them (mathpartir fixes \mpr@andskip = 2em plus .5fil minus .5em
/// when it is loaded, at 10pt) and \centering's 0pt plus 1fil at both ends.
/// Call inside `context`.
#let mathpar-row(items, width, andskip: 20 * tpt, andshrink: 5 * tpt) = {
  let its = items.map(_display)
  let natural = its.map(i => measure(i).width).sum(default: 0pt)
  let k = its.len()
  let left = width - natural - (k - 1) * andskip
  let fil = 2 + 0.5 * (k - 1)
  let (outer, inner) = if left >= 0pt { (left / fil, andskip + left * 0.5 / fil) } else {
    (0pt, calc.max(andskip - andshrink, andskip + left / calc.max(k - 1, 1)))
  }
  box(width: width, {
    h(outer)
    its.join(h(inner))
    h(outer)
  })
}

/// mathpartir's mathpar environment: the items (usually `inferrule`s) are
/// packed into centred rows (`mathpar-row`); `linebreak()` forces a new row
/// (\\); an empty item `[]` is an extra \and (in mathpar, every blank line
/// of the LaTeX source is one: two blank lines leave a trailing \and at the
/// end of a row). Rows are \baselineskip apart, or \lineskip (`lineskip`, mathpartir's
/// \MathparLineskip: 1.2em) between their boxes when closer. As a display it
/// has \abovedisplayskip + \lineskip (.35\baselineskip + 1pt) above and
/// \belowdisplayskip + \lineskip below by default.
#let mathpar(andskip: 20 * tpt, andshrink: 5 * tpt, lineskip: 1.2em, above: auto, below: auto, ..items) = context {
  let B = baselineskip()
  let skip = 0.35 * B + 1 * tpt
  let ls = lineskip.to-absolute()
  block(width: 100%, above: if above == auto { skip } else { above }, below: if below == auto { skip } else { below }, layout(size => {
    // greedy packing; a row may use the shrink of its \and glue
    let rows = ((),)
    let width = 0pt
    for it in items.pos() {
      if it == linebreak() {
        if rows.last().len() > 0 { rows.push(()) }
        width = 0pt
        continue
      }
      let it = _display(it)
      let w = measure(it).width
      let n = rows.last().len()
      if n > 0 and width + andskip - andshrink * n + w > size.width {
        rows.push(())
        width = 0pt
      }
      width += w + (if rows.last().len() > 0 { andskip } else { 0pt })
      rows.last().push(it)
    }
    let boxes = rows.filter(r => r.len() > 0).map(r => mathpar-row(r, size.width, andskip: andskip, andshrink: andshrink))
    let ads = boxes.map(b => ink-extent(b))
    set par(justify: false, first-line-indent: 0pt, hanging-indent: 0pt, leading: 0pt)
    set text(top-edge: "baseline", bottom-edge: "baseline")
    let out = ()
    for (i, b) in boxes.enumerate() {
      if i > 0 { out.push(v(calc.max(B - ads.at(i - 1).at(1) - ads.at(i).at(0), ls))) }
      out.push(b)
    }
    std.stack(dir: ttb, ..out)
  }))
}

// -----------------------------------------------------------------------------
//  algorithmicx (algpseudocode with [noend]) and the algorithm float
// -----------------------------------------------------------------------------
//  Usage:
//    #algorithmic(
//      Procedure("Name", $x, y$,
//        State[$R <- emptyset$],
//        ForAll($g in S$, If($r = 0$, State[#Return $r$]), Else(...)),
//      ),
//    )
//  Every statement is a list item: numbered lines carry a right-aligned
//  \footnotesize "n:" in a 1.2em label box and \labelsep .5em, the text is
//  indented by \algorithmicindent per block level; \Statex lines have neither
//  number nor indentation. Baselines are \baselineskip apart (\lineskip if
//  lines would touch). With [noend] every \End… is an empty item set with
//  \nointerlineskip, so the next baseline is \baselineskip below the
//  *bottom* of the previous line; this is reproduced. Lines never wrap.

/// \Return, \Call{name}{args}
#let Return = [*return* ]
#let Call(name, args) = [#textproc(name)$(args)$]

/// \State, \Statex (an unnumbered line)
#let State(body) = (kind: "state", body: body)
#let Statex(body) = (kind: "statex", body: body)
#let _alg-block(head, body, cont: false) = (kind: "block", head: head, body: body, cont: cont)
/// \Procedure{name}{args} … \EndProcedure, \Function, \For, \ForAll,
/// \While, \Loop, \If, \ElsIf, \Else, \Repeat … \Until{cond}
#let Procedure(name, args, ..body) = _alg-block([*procedure* #textproc(name)#"("#args#")"], body.pos())
#let Function(name, args, ..body) = _alg-block([*function* #textproc(name)#"("#args#")"], body.pos())
#let For(cond, ..body) = _alg-block([*for* #cond *do*], body.pos())
#let ForAll(cond, ..body) = _alg-block([*for all* #cond *do*], body.pos())
#let While(cond, ..body) = _alg-block([*while* #cond *do*], body.pos())
#let Loop(..body) = _alg-block([*loop*], body.pos())
#let If(cond, ..body) = _alg-block([*if* #cond *then*], body.pos())
#let ElsIf(cond, ..body) = _alg-block([*else if* #cond *then*], body.pos(), cont: true)
#let Else(..body) = _alg-block([*else*], body.pos(), cont: true)
#let Repeat(..body) = _alg-block([*repeat*], body.pos())
/// \Until{cond} closes a \Repeat (a numbered line at the \Repeat's level).
#let Until(cond) = (kind: "until", body: [*until* #cond])
/// \Require, \Ensure (unnumbered, unindented)
#let Require(body) = Statex([*Require:* #body])
#let Ensure(body) = Statex([*Ensure:* #body])
/// \Comment{text}: `State[… #Comment[text]]` (pushed to the right margin).
#let Comment(body) = [#h(1fr)$triangle.r$ #body]

// Flattens the statement tree into lines (level, numbered, body, end).
#let _alg-flatten(items, level) = {
  let out = ()
  let n = items.len()
  for (i, it) in items.enumerate() {
    if it.kind == "state" {
      out.push((level: level, numbered: true, body: it.body, end: false))
    } else if it.kind == "statex" {
      out.push((level: 0, numbered: false, body: it.body, end: false))
    } else if it.kind == "until" {
      out.push((level: calc.max(level - 1, 0), numbered: true, body: it.body, end: false))
    } else {
      out.push((level: level, numbered: true, body: it.head, end: false))
      out += _alg-flatten(it.body, level + 1)
      // the block is closed by an (invisible) \End… unless an \ElsIf/\Else
      // continues it or an \Until closes it
      let next = if i + 1 < n { items.at(i + 1) } else { none }
      let continued = next != none and next.kind == "block" and next.cont
      let until = it.body.len() > 0 and it.body.last().kind == "until"
      if not continued and not until { out.push((end: true)) }
    }
  }
  out
}

/// The algorithmic environment. `numbered`: algorithmic's [1] option;
/// `indent`: \algorithmicindent; `size`/`baselineskip`: the text size and
/// its \baselineskip (default: the current ones).
#let algorithmic(
  numbered: true,
  indent: 1.5em,
  size: auto,
  baselineskip: auto,
  lineskip: 1 * tpt,
  number-size: 8 * tpt,
  ..items,
) = {
  set text(size: size) if size != auto
  let labelwidth = if numbered { 1.2em } else { 0.5em }
  let labelsep = 0.5em
  let raw-lines = _alg-flatten(items.pos(), 0)
  // merge the end markers into the following line
  let lines = ()
  let pending-end = false
  for l in raw-lines {
    if l.end { pending-end = true } else {
      l.end = pending-end
      lines.push(l)
      pending-end = false
    }
  }
  context {
    let B = if baselineskip == auto { _baselineskip() } else { baselineskip }
    let lw = labelwidth.to-absolute()
    let ls = labelsep.to-absolute()
    let ind = indent.to-absolute()
    let num = 0
    let rendered = ()
    for l in lines {
      let label = if l.numbered {
        num += 1
        box(width: lw, align(right, text(size: number-size)[#num:]))
      } else { h(lw) }
      let body = {
        label
        h(ls)
        if l.numbered { h(l.level * ind) }
        l.body
      }
      // the line's real height and depth (glyph bounds, as TeX's boxes)
      let tight(b) = {
        set par(first-line-indent: 0pt, hanging-indent: 0pt, justify: false, leading: 0pt)
        set text(top-edge: "bounds", bottom-edge: "bounds")
        box(width: 100em, b) // lines never wrap
      }
      let total = measure(tight(body)).height
      let depth = measure({
        set text(top-edge: 100pt, bottom-edge: "bounds")
        set par(leading: 0pt)
        box(width: 100em, body)
      }).height - 100pt
      depth = calc.max(depth, 0pt)
      let height = total - depth
      rendered.push((body: tight(body), h: height, d: depth, end: l.end))
    }
    // stack the lines with TeX's interline glue
    set par(first-line-indent: 0pt, hanging-indent: 0pt, justify: false)
    block(width: 100%, spacing: 0pt, {
      for (i, r) in rendered.enumerate() {
        if i > 0 {
          let prev = rendered.at(i - 1)
          let glue = B - prev.d - r.h
          if r.end {
            // the empty \item[] with \nointerlineskip sits right below the
            // previous line; the next line gets interline glue relative to
            // that empty (zero-depth) line
            glue = calc.max(B - r.h, lineskip)
          } else if glue < 0pt { glue = lineskip }
          v(glue, weak: false)
        }
        block(spacing: 0pt, height: r.h + r.d, width: 100%, clip: false, r.body)
      }
    })
  }
}

#let _rule(t) = block(width: 100%, height: t, spacing: 0pt, above: 0pt, below: 0pt, fill: black)

/// The algorithm float (algorithm.sty) in float.sty's "ruled" style:
/// .8pt rule, 2pt, caption, 2pt, .4pt rule, 2pt, body, 2pt, .4pt rule.
/// Needs `#show: ruled-algorithms` once (for the caption). The rules around
/// the body belong to the figure body and the top rule to the caption, so
/// the template's float placement and clearance stay intact.
#let algorithm(body, caption: none, placement: top, scope: "column") = figure(
  kind: "algorithm",
  supplement: [Algorithm],
  numbering: "1",
  caption: caption,
  placement: placement,
  scope: scope,
  block(width: 100%, spacing: 0pt, {
    set par(first-line-indent: 0pt, hanging-indent: 0pt, justify: false)
    set align(left)
    _rule(0.4 * tpt)
    v(2 * tpt)
    block(spacing: 0pt, width: 100%, body)
    v(2 * tpt)
    _rule(0.4 * tpt)
  }),
)

/// Show rule for the ruled `algorithm` float: `#show: ruled-algorithms`.
#let ruled-algorithms(doc) = {
  show figure.where(kind: "algorithm"): set figure(gap: 0pt)
  show figure.where(kind: "algorithm"): set figure.caption(position: top)
  show figure.where(kind: "algorithm"): set block(breakable: false)
  show figure.caption.where(kind: "algorithm"): it => block(width: 100%, spacing: 0pt, {
    set par(first-line-indent: 0pt, hanging-indent: 0pt, justify: false)
    _rule(0.8 * tpt)
    v(2 * tpt)
    block(spacing: 0pt, width: 100%, {
      set text(top-edge: "bounds", bottom-edge: "bounds")
      set align(left)
      [*#it.supplement #context it.counter.display(it.numbering)* #it.body]
    })
    v(2 * tpt)
  })
  doc
}

// -----------------------------------------------------------------------------
//  listings
// -----------------------------------------------------------------------------

#let _lst-tokens(s, keywords, keywordstyle, mathescape) = {
  // listings "letters" are a-z A-Z _ @ (and $ unless it escapes to math)
  let re = if mathescape { regex("\$[^$]*\$|[A-Za-z_@][A-Za-z0-9_@]*|[^$A-Za-z_@]+") } else {
    regex("[A-Za-z_@$][A-Za-z0-9_@$]*|[^A-Za-z_@$]+")
  }
  for m in s.matches(re) {
    let t = m.text
    if mathescape and t.starts-with("$") {
      eval(t, mode: "markup")
    } else if t in keywords {
      keywordstyle(t)
    } else {
      text(t)
    }
  }
}

#let _lst-line(line, keywords, keywordstyle, comment, commentstyle, mathescape) = {
  // a line comment starts outside of math escapes
  let pos = none
  if comment != none {
    let in-math = false
    let i = 0
    while i < line.len() {
      let c = line.at(i)
      if mathescape and c == "$" { in-math = not in-math } else if not in-math and line.slice(i).starts-with(comment) {
        pos = i
        break
      }
      i += c.len()
    }
  }
  let (code, cmt) = if pos == none { (line, none) } else { (line.slice(0, pos), line.slice(pos)) }
  // leading spaces: the columns are 0.5em wide (Inconsolata)
  let stripped = code.trim(at: start)
  let nspace = code.len() - stripped.len()
  if nspace > 0 { h(nspace * 0.5em) }
  _lst-tokens(stripped, keywords, keywordstyle, mathescape)
  if cmt != none { commentstyle(cmt) }
}

/// A listings `lstlisting`. `code` is a string or a raw block (its first and
/// last empty lines are dropped). Options as the listings keys:
/// - `size`: basicstyle (\ttfamily + a size name or length); `baselineskip`:
///   the line pitch (default: that of the size). Every line has a \strut.
/// - `keywords`, `keywordstyle` (a function), `comment` (the line-comment
///   delimiter, e.g. "#"), `commentstyle` (Inconsolata has no italic, so
///   listings' \itshape comments are upright), `mathescape` ($…$ is Typst math).
/// - `numbers`: "left" or none; `numberstyle`; `numbersep`; `xleftmargin`
///   (the code starts there; the numbers are right-aligned left of it).
/// - `frame`: none or "single" (\fboxsep `framesep`, \fboxrule `framerule`
///   outside the listing, which fills the line width; the frame encloses
///   the numbers as with framexleftmargin = xleftmargin).
/// - `breaklines` (continuation lines indented by `breakindent`).
/// - `aboveskip`/`belowskip`: space from the block edges to the first line's
///   strut top and from the last line's strut bottom.
#let lstlisting(
  code,
  size: "scriptsize",
  baselineskip: auto,
  keywords: (),
  keywordstyle: strong,
  comment: none,
  commentstyle: text.with(fill: luma(50%)),
  mathescape: false,
  numbers: "left",
  numberstyle: n => text(font: font-serif, size: 6 * tpt, n),
  numbersep: 4 * tpt,
  xleftmargin: 0pt,
  frame: none,
  framesep: 3 * tpt,
  framerule: 0.4 * tpt,
  breaklines: false,
  breakindent: 20 * tpt,
  aboveskip: 0pt,
  belowskip: 0pt,
) = {
  let code = if type(code) == content { code.text } else { code }
  let lines = code.split("\n")
  if lines.len() > 0 and lines.first().trim() == "" { lines = lines.slice(1) }
  if lines.len() > 0 and lines.last().trim() == "" { lines = lines.slice(0, -1) }
  let (fs, B) = if type(size) == str { sizes.at(size).map(x => x * tpt) } else { (size, 1.2 * size) }
  if baselineskip != auto { B = baselineskip }
  let body = {
    set text(font: font-mono, size: fs, top-edge: 0.7 * B, bottom-edge: -0.3 * B, hyphenate: false, overhang: false)
    set par(justify: false, leading: 0pt, spacing: 0pt, first-line-indent: 0pt, hanging-indent: 0pt)
    set align(left)
    if aboveskip != 0pt { v(aboveskip) }
    grid(
      columns: (xleftmargin, 1fr),
      row-gutter: 0pt,
      ..lines
        .enumerate()
        .map(((i, l)) => (
          if numbers == none { [] } else { align(right, numberstyle(str(i + 1)) + h(numbersep)) },
          {
            let ln = _lst-line(l, keywords, keywordstyle, comment, commentstyle, mathescape)
            if breaklines { par(hanging-indent: breakindent, ln) } else { box(ln) }
          },
        ))
        .flatten(),
    )
    if belowskip != 0pt { v(belowskip) }
  }
  if frame == "single" {
    block(
      width: 100%,
      spacing: 0pt,
      breakable: false,
      stroke: framerule,
      inset: (x: 0pt, y: framesep + framerule),
      outset: (x: framesep + framerule / 2, y: -framerule / 2),
      body,
    )
  } else {
    block(width: 100%, spacing: 0pt, breakable: false, body)
  }
}

/// A `listing` float (minted's / float.sty's listing environment).
#let listing(body, caption: none, placement: top, ..args) = figure(
  body,
  kind: "listing",
  supplement: [Listing],
  caption: caption,
  placement: placement,
  ..args,
)

// -----------------------------------------------------------------------------
//  Floats and tables
// -----------------------------------------------------------------------------

/// wrapfig's wrapfigure/wraptable: `fig` (a non-floating figure) beside
/// `body`, top-aligned; `width` is the figure's width and `gap` the space
/// between figure and text. LaTeX continues the paragraph below the figure;
/// here the text that follows the grid must be split off by hand.
#let wrapfig(fig, body, width: 50%, gap: 10 * tpt, side: right) = {
  let fig = {
    show figure: set block(above: 0pt, below: 0pt)
    fig
  }
  grid(
    columns: if side == right { (1fr, gap, width) } else { (width, gap, 1fr) },
    align: top,
    ..if side == right { (body, [], fig) } else { (fig, [], body) },
  )
}

/// Extra space between a float and the text: the caption is followed by
/// `extra` (a caption ending in \\[x], or the stretch that \flushbottom
/// gives the float separation on an underfull page).
#let with-clearance(extra, body) = {
  show figure.caption: it => {
    it
    v(extra)
  }
  body
}

/// Cell insets of a LaTeX tabular for `table(inset: …)`: \tabcolsep `sep` on
/// both sides of every column, except the outer sides unless `outer`
/// (`@{}…@{}`), and rows of \strut height (.7/.3 \baselineskip) for text of
/// `size` (default \baselineskip: that of the size, else 1.2 × size).
#let tabular-inset(ncols, size: 10 * tpt, baselineskip: auto, sep: tabcolsep, outer: false) = {
  let B = if baselineskip != auto { baselineskip } else {
    let m = sizes.values().find(v => calc.abs(((v.at(0) * tpt - size) / tpt)) < 0.01)
    if m != none { m.at(1) * tpt } else { 1.2 * size }
  }
  (x, y) => (
    left: if x == 0 and not outer { 0pt } else { sep },
    right: if x == ncols - 1 and not outer { 0pt } else { sep },
    top: 0.7 * B - edge-top * size,
    bottom: 0.3 * B - edge-bottom * size,
  )
}
