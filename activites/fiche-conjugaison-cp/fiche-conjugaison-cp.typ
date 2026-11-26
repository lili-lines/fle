// Fiche CP-CE1 : passé, présent, futur ; infinitif et verbe conjugué ; le présent de 6 verbes.
// Compilation : quarto typst compile --font-path polices fiche-conjugaison-cp.typ

#let bleu = rgb("#2f6fb0")
#let bleu-pale = rgb("#e4f0fb")
#let vert = rgb("#2e8b57")
#let vert-pale = rgb("#e3f4ea")
#let orange = rgb("#e07a1f")
#let orange-pale = rgb("#fdeedd")
#let rouge = rgb("#d0433b")
#let violet = rgb("#7a4fb0")
#let violet-pale = rgb("#efe7f8")
#let encre = rgb("#2b2b3a")
#let doux = rgb("#6b6b7e")

#set page(paper: "a4", margin: (x: 1.1cm, y: 0.9cm))
#set text(font: "Andika", size: 10.5pt, lang: "fr", fill: encre)
#set par(leading: 0.5em)

// terminaison en rouge
#let t(s) = text(fill: rouge, weight: "bold", s)
// trou à compléter
#let trou(w: 1.25cm) = box(width: w, height: 0.95em, stroke: (bottom: (paint: doux, thickness: 0.9pt, dash: "densely-dotted")))
// titre de bloc
#let titre(num, s, c) = {
  box(circle(radius: 7pt, fill: c, stroke: none)[#set align(center + horizon); #text(fill: white, weight: "bold", size: 9pt, str(num))])
  h(4pt)
  text(weight: "bold", size: 12pt, fill: c, s)
}
#let bloc(c, fond, corps) = block(width: 100%, inset: 7pt, radius: 8pt, fill: fond, stroke: 1.2pt + c, corps)
#let case = box(width: 9pt, height: 9pt, radius: 2pt, stroke: 1pt + encre, baseline: 1pt)

// ---------- En-tête ----------
#block(width: 100%, inset: (x: 10pt, y: 7pt), radius: 10pt, fill: bleu)[
  #grid(columns: (auto, 1fr, auto), align: horizon, gutter: 10pt,
    // petit soleil
    box(width: 34pt, height: 34pt)[
      #place(center + horizon, circle(radius: 11pt, fill: rgb("#ffd34d"), stroke: none))
      #for a in range(8) {
        let ang = a * 45deg
        place(center + horizon, dx: 15pt * calc.cos(ang), dy: 15pt * calc.sin(ang),
          circle(radius: 2.2pt, fill: rgb("#ffd34d"), stroke: none))
      }
    ],
    [
      #text(fill: white, size: 20pt, weight: "bold")[Les verbes et le temps qui passe] \
      #text(fill: white, size: 10pt)[CP – CE1 · hier, aujourd'hui, demain]
    ],
    text(fill: white, size: 9pt)[Prénom : #box(width: 2.6cm, stroke: (bottom: 0.8pt + white))]
  )
]

#v(4pt)

// ---------- 1. Frise + 2. Infinitif / conjugué ----------
#grid(columns: (1.35fr, 1fr), gutter: 8pt,
  bloc(violet, violet-pale)[
    #titre(1, "Le verbe dit QUAND", violet)
    #v(2pt)
    #let etape(c, mot, temps, phrase) = block(width: 100%, height: 2.2cm, inset: 5pt, radius: 6pt, fill: white, stroke: 1pt + c)[
      #set align(center)
      #text(weight: "bold", fill: c, size: 11pt, mot) \
      #text(size: 8.5pt, fill: doux, temps) \
      #v(1pt)
      #text(size: 9.5pt, phrase)
    ]
    #grid(columns: (1fr, 1fr, 1fr), gutter: 5pt,
      etape(bleu, "HIER", "passé", [J'*ai joué* au ballon.]),
      etape(vert, "AUJOURD'HUI", "présent", [Je *joue* au ballon.]),
      etape(orange, "DEMAIN", "futur", [Je *vais jouer* au ballon.]),
    )
    #v(2pt)
    #layout(size => {
      let w = size.width
      let cw = (w - 10pt) / 3
      let y = 6pt
      box(width: w, height: 12pt, {
        place(line(start: (0pt, y), end: (w - 6pt, y), stroke: 2pt + violet))
        place(polygon(fill: violet, (w - 10pt, y - 5pt), (w, y), (w - 10pt, y + 5pt)))
        for (i, c) in ((0, bleu), (1, vert), (2, orange)) {
          place(dx: i * (cw + 5pt) + cw / 2 - 4.5pt, dy: y - 4.5pt, circle(radius: 4.5pt, fill: c, stroke: 1.5pt + white))
        }
      })
    })
    #align(center, text(size: 9.5pt)[Demain : #text(fill: orange, weight: "bold")[je vais] + #text(fill: vert, weight: "bold")[infinitif]])
  ],
  bloc(vert, vert-pale)[
    #titre(2, "Infinitif ou conjugué ?", vert)
    #v(3pt)
    #grid(columns: (auto, 1fr), gutter: 6pt, align: horizon,
      box(inset: (x: 7pt, y: 4pt), radius: 12pt, fill: white, stroke: 1.2pt + vert, text(weight: "bold", size: 12pt)[jouer]),
      text(size: 9.5pt)[*infinitif* \ = le nom du verbe],
      box(inset: (x: 7pt, y: 4pt), radius: 4pt, fill: white, stroke: 1.2pt + orange, text(weight: "bold", size: 12pt)[tu jou#t[es]]),
      text(size: 9.5pt)[*conjugué* \ = il change avec je, tu, il…],
    )
    #v(4pt)
    #block(inset: 5pt, radius: 6pt, fill: white, width: 100%)[
      #text(size: 9.5pt)[💡 tu manges → il faut *manger*]
    ]
  ],
)

#v(5pt)

// ---------- 3. Tableau du présent ----------
#bloc(bleu, bleu-pale)[
  #grid(columns: (1fr, auto), align: horizon,
    titre(3, "Le présent : complète !", bleu),
    text(size: 8.5pt, fill: doux)[🔎 Aide-toi de la fiche.],
  )
  #v(3pt)
  #let pr(s) = text(fill: doux, s)
  #let entete(v, c) = box(inset: (x: 6pt, y: 3pt), radius: 10pt, fill: c, text(fill: white, weight: "bold", size: 11pt, v))
  #table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
    align: (x, y) => if x == 0 { left + horizon } else { center + horizon },
    inset: (x: 3pt, y: 5pt),
    stroke: (x, y) => (
      bottom: 0.6pt + rgb("#bcd3ea"),
      left: if x == 4 { 2pt + bleu } else { none },
    ),
    fill: (x, y) => if y == 0 { none } else if calc.odd(y) { white } else { rgb("#f5f9fd") },
    table.header(
      [],
      entete("jouer", vert), entete("aimer", vert), entete("manger", vert),
      entete("être", orange), entete("avoir", orange), entete("aller", orange),
    ),
    pr[je / j'],  [je jou#t[e]],   [j'aim#t[e]],    [je mang#t[e]],    [je suis],    [j'ai],       [je vais],
    pr[tu],       [tu jou#t[es]],  [tu #trou()],    [tu mang#t[es]],   [tu es],      [tu as],      [tu vas],
    pr[il / elle],[il jou#t[e]],   [il aim#t[e]],   [il #trou()],      [il #trou(w: 1.2cm)], [il a], [il va],
    pr[nous],     [nous jou#t[ons]], [nous #trou()], [nous mang#text(fill: rouge, weight: "bold")[#strong[e]ons]], [nous sommes], [nous #trou()], [nous allons],
    pr[vous],     [vous jou#t[ez]], [vous aim#t[ez]], [vous #trou()],  [vous êtes],  [vous avez],  [vous #trou()],
    pr[ils / elles], [ils jou#t[ent]], [ils #trou()], [ils mang#t[ent]], [ils sont], [ils ont], [ils vont],
  )
  #v(1pt)
  #grid(columns: (1.15fr, 1fr), gutter: 8pt,
    block(inset: 5pt, radius: 6pt, fill: white, width: 100%)[
      #text(size: 9.5pt)[#text(fill: vert, weight: "bold")[Verbes en -er :] -#t[e] -#t[es] -#t[e] -#t[ons] -#t[ez] -#t[ent]]
    ],
    block(inset: 5pt, radius: 6pt, fill: white, width: 100%)[
      #text(size: 9.5pt)[#text(fill: orange, weight: "bold")[être, avoir, aller :] par cœur ! #text(fill: doux)[(indices : 4 et 5)]]
    ],
  )
]

#v(5pt)

// ---------- 4. Hier, aujourd'hui, demain ? + 5. Relie ----------
#grid(columns: (1.4fr, 1fr), gutter: 8pt,
  bloc(violet, white)[
    #titre(4, "Hier, aujourd'hui ou demain ?", violet)
    #v(2pt)
    #table(
      columns: (1fr, auto, auto, auto),
      align: (x, y) => if x == 0 { left + horizon } else { center + horizon },
      inset: (x: 4pt, y: 4.2pt),
      stroke: (bottom: 0.5pt + rgb("#ddd2ec")),
      table.header([], text(size: 8.5pt, fill: bleu, weight: "bold")[hier], text(size: 8.5pt, fill: vert, weight: "bold")[aujourd'hui], text(size: 8.5pt, fill: orange, weight: "bold")[demain]),
      [Maintenant, *nous avons* faim.], case, case, case,
      [Hier, Sami *a mangé* une glace.], case, case, case,
      [Demain, *nous allons nager* à la piscine.], case, case, case,
      [En ce moment, *il est* dans la cour.], case, case, case,
      [Demain, Lou *va jouer* avec moi.], case, case, case,
    )
  ],
  bloc(orange, white)[
    #titre(5, "Relie", orange)
    #v(3pt)
    #let pt = box(circle(radius: 2.6pt, fill: encre, stroke: none), baseline: -1pt)
    #grid(columns: (1fr, 2.2cm, 1fr), row-gutter: 7pt, align: (right, center, left),
      [je #pt], [], [#pt allez],
      [tu #pt], [], [#pt aimes],
      [nous #pt], [], [#pt vais],
      [vous #pt], [], [#pt ont],
      [ils #pt], [], [#pt jouons],
    )
  ],
)

#v(5pt)

// ---------- 6. Les ballons ----------
#bloc(vert, white)[
  #grid(columns: (1fr, auto), align: horizon,
    titre(6, "Colorie les ballons", vert),
    text(size: 9pt)[#text(fill: vert, weight: "bold")[vert] = infinitif · #text(fill: orange, weight: "bold")[orange] = conjugué],
  )
  #v(3pt)
  #let ballon(mot) = box(width: 100%)[
    #set align(center)
    #box(width: 100%, height: 1.15cm, radius: 50%, stroke: 1.3pt + encre)[#set align(center + horizon); #text(size: 9.5pt, weight: "bold", mot)]
    #v(-4pt)
    #box(width: 1pt, height: 16pt)[#place(center, curve(stroke: 0.8pt + doux, curve.move((0pt, 0pt)), curve.cubic((4pt, 5pt), (-4pt, 10pt), (0pt, 16pt))))]
  ]
  #grid(columns: (1fr,) * 10, gutter: 2pt,
    ballon[manger], ballon[il est], ballon[aimer], ballon[vous\ allez], ballon[être],
    ballon[je joue], ballon[avoir], ballon[tu aimes], ballon[aller], ballon[jouer],
  )
]

#v(1fr)
