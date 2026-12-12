#import "../paper.typ": *

= Approach <sec:approach>

// A figure from an image file. A path starting with / is relative to the
// folder of main.typ, so it works the same in every file. The alt text is
// the description that ACM requires for accessibility (\Description).
#figure(
  image("/figures/overview.svg", width: 70%, alt: "Three boxes connected by arrows: source program, Tool, and output."),
  caption: [Overview of #name.],
  placement: top, // like [t]; leave it out for "here"
) <fig:overview>

@fig:overview shows how #name works.

== Formalization

Inline math is written between dollar signs: $f(x) = x^2 + 1$.
With spaces inside the dollar signs, the formula is set as a display,
and a label gives it a number:
$ sum_(i=1)^n i = (n (n + 1)) / 2 $ <eq:sum>
Refer to it as @eq:sum, or with just the number: @eq:sum[].

#theorem[Every natural number is either even or odd.] <thm:parity>

#proof[By induction on the number.]

Inference rules, as with mathpartir:
#mathpar(
  inferrule(label: [Var], $x : tau in Gamma$, $Gamma tack.r x : tau$),
  inferrule(label: [App], $Gamma tack.r e_1 : tau_1 -> tau_2$, $Gamma tack.r e_2 : tau_1$, $Gamma tack.r e_1 med e_2 : tau_2$),
)
