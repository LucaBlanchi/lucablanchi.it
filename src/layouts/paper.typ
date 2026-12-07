#let paper-html(body) = {
  show align: it => it.body
  set heading(numbering: "1.")
  set math.equation(numbering: "(1)")
  show math.equation.where(block: true): it => context {
    html.elem("div", attrs: (class: "paper-equation"))[
      #it
      #if it.numbering != none {
        html.elem("span", attrs: (class: "equation-number"), counter(math.equation).display(it.numbering))
      }
    ]
  }
  html.elem("section", attrs: (class: "paper-toc",))[
    #html.elem("h2")[Contents]
    #outline(title: none, depth: 2)
  ]
  body
}

#let paper(title: none, abstract: none, date: none, body) = {
  assert(type(title) == str and type(abstract) == str and type(date) == str, message: "Expected title, abstract, and ISO date as strings")
  set document(title: title, description: abstract)
  if sys.inputs.at("format", default: "pdf") == "html" {
    return paper-html(body)
  }
  set page(paper: "a4", margin: (x: 25mm, y: 23mm), numbering: "1")
  set text(lang: "en", size: 11pt)
  set par(justify: true, leading: 0.7em)
  set heading(numbering: "1.")
  set math.equation(numbering: "(1)")

  [#metadata((title: title, abstract: abstract, date: date)) <paper-info>]
  align(center)[
    #text(size: 19pt, weight: "bold", title) \
    #v(3pt)
    #date
  ]
  v(8pt)
  block(inset: (x: 8pt, y: 6pt), stroke: (left: 1pt + gray))[
    *AI disclosure.* #sys.inputs.at("notice")
  ]
  v(6pt)
  [*Abstract.* #abstract]
  v(6pt)
  body
}
