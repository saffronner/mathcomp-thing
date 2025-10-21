#let include-problem(name, show-solution: false) = [
  #import "../../problems/" + name + "/" + name + ".typ" as problem

  == Problem
  _Difficulty: #problem.difficulty #h(1em) Source: #problem.source _

  #v(1em)
  #align(center)[
    #box(width: 40%)[
      #set align(left)
      #problem.problem
    ]
  ]
  #v(10em)

  #if show-solution [
    == Solution
    #problem.solution
  ]
  #pagebreak(weak: true)
]

#let yaml-include-problem(name, show-solution: false) = [
  #import "../../problems/" + name + "/" + name + ".typ" as problem
  #let problem-data = yaml("../../problems/" + name + "/" + name + ".yaml")

  == Problem
  _Difficulty: #problem-data.difficulty #h(1em) Source: #problem-data.source _

  #v(1em)
  #align(center)[
    #box(width: 40%)[
      #set align(left)
      #problem.problem
    ]
  ]
  #v(10em)

  #if show-solution [
    == Solution
    #problem.solution
  ]
  #pagebreak(weak: true)
]

#let conf(body) = [
  #set text(font: "CMU Serif")

  #set page(
    margin: (left: 2in, right: 2in), 
    paper: "us-letter",
    numbering: "1"
  )

  #align(center + horizon)[
    #box(inset: 1in, stroke: black)[
      = 99-123 Exam 3

      January 1, 1970

      #set par(justify: true)
      #set align(left)
      You have 10 minutes to complete this exam. Make an attempt on every question. Extra credit for whoever draws the best moose.
    ]
  ]
  #pagebreak()

  #body
]
