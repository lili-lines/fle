// Fiche CP-CE1 : le présent avec les dragons + écriture créative guidée « J'invente mon dragon ».
// Compilation : quarto typst compile --font-path polices fiche-conjugaison-dragons.typ

#let vert = rgb("#2e8b57")
#let vert-pale = rgb("#e3f4ea")
#let bleu = rgb("#2f6fb0")
#let bleu-pale = rgb("#e4f0fb")
#let orange = rgb("#e07a1f")
#let orange-pale = rgb("#fdeedd")
#let rouge = rgb("#d0433b")
#let violet = rgb("#7a4fb0")
#let violet-pale = rgb("#efe7f8")
#let encre = rgb("#2b2b3a")
#let doux = rgb("#6b6b7e")

#set page(paper: "a4", margin: (x: 1.1cm, y: 0.85cm))
#set text(font: "Andika", size: 10.5pt, lang: "fr", fill: encre)
#set par(leading: 0.5em)
#set block(spacing: 6pt)

#let t(s) = text(fill: rouge, weight: "bold", s)
#let trou(w: 1.25cm) = box(width: w, height: 0.95em, stroke: (bottom: (paint: doux, thickness: 0.9pt, dash: "densely-dotted")))
#let ligne(w) = box(width: w, height: 1em, stroke: (bottom: (paint: doux, thickness: 0.8pt)))
#let titre(num, s, c) = {
  box(circle(radius: 7pt, fill: c, stroke: none)[#set align(center + horizon); #text(fill: white, weight: "bold", size: 9pt, str(num))])
  h(4pt)
  text(weight: "bold", size: 12pt, fill: c, s)
}
#let bloc(c, fond, corps) = block(width: 100%, inset: 7pt, radius: 8pt, fill: fond, stroke: 1.2pt + c, corps)
#let mot(s, c) = box(inset: (x: 4pt, y: 2pt), radius: 8pt, fill: white, stroke: 0.8pt + c, text(size: 9pt, s))

// ---------- En-tête ----------
#block(width: 100%, inset: (x: 10pt, y: 6pt), radius: 10pt, fill: vert)[
  #grid(columns: (auto, 1fr, auto), align: horizon, gutter: 10pt,
    image("img/dragon.svg", height: 1.55cm),
    [
      #text(fill: white, size: 20pt, weight: "bold")[Les dragons conjuguent !] \
      #text(fill: white, size: 10pt)[CP – CE1 · le présent · j'invente mon dragon]
    ],
    text(fill: white, size: 9pt)[Prénom : #box(width: 2.6cm, stroke: (bottom: 0.8pt + white))]
  )
]


// ---------- 1. Quand ? + 3. Le bon verbe ----------
#grid(columns: (1fr, 1.55fr), gutter: 8pt,
  bloc(violet, violet-pale)[
    #titre(1, "Le verbe dit QUAND", violet)
    #v(1pt)
    #let carte(c, mot, phrase) = block(width: 100%, inset: (x: 5pt, y: 3.5pt), radius: 6pt, fill: white, stroke: 1pt + c)[
      #grid(columns: (2.75cm, 1fr), align: horizon, text(weight: "bold", fill: c, size: 10pt, mot), text(size: 10pt, phrase))
    ]
    #carte(bleu, "HIER", [Il *a volé*.])
    #carte(vert, "AUJOURD'HUI", [Il *vole*.])
    #carte(orange, "DEMAIN", [Il *va voler*.])
    #v(2pt)
    #align(center, image("img/dragon.svg", height: 1.15cm))
  ],
  bloc(orange, white)[
    #grid(columns: (1fr, auto), align: horizon,
      titre(2, "Entoure le bon verbe", orange),
      image("img/tresor.svg", height: 0.8cm),
    )
    #set text(size: 10.5pt)
    #let choix(a, b) = [#box(inset: (x: 3pt, y: 1pt), radius: 4pt, stroke: 0.7pt + doux, a) / #box(inset: (x: 3pt, y: 1pt), radius: 4pt, stroke: 0.7pt + doux, b)]
    #grid(columns: (1fr,), row-gutter: 5.5pt,
      [Le dragon #choix[souffle][souffles] du feu.],
      [Les dragons #choix[dort][dorment] dans la grotte.],
      [Tu #choix[as][a] de grandes ailes.],
      [Nous #choix[allons][allez] au volcan.],
      [Je #choix[suis][es] un dragon gentil.],
      [Vous #choix[gardez][gardons] le trésor.],
    )
  ],
)

// ---------- 2. Tableau du présent ----------
#bloc(bleu, bleu-pale)[
  #grid(columns: (1fr, auto), align: horizon,
    titre(3, "Le présent des dragons : complète !", bleu),
    text(size: 8.5pt, fill: doux)[🔎 Aide-toi des autres cases.],
  )
  #v(3pt)
  #let pr(s) = text(fill: doux, s)
  #let entete(v, c) = box(inset: (x: 6pt, y: 3pt), radius: 10pt, fill: c, text(fill: white, weight: "bold", size: 11pt, v))
  #table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
    align: (x, y) => if x == 0 { left + horizon } else { center + horizon },
    inset: (x: 3pt, y: 4.6pt),
    stroke: (x, y) => (
      bottom: 0.6pt + rgb("#bcd3ea"),
      left: if x == 4 { 2pt + bleu } else { none },
    ),
    fill: (x, y) => if y == 0 { none } else if calc.odd(y) { white } else { rgb("#f5f9fd") },
    table.header(
      [],
      entete("voler", vert), entete("souffler", vert), entete("garder", vert),
      entete("être", orange), entete("avoir", orange), entete("aller", orange),
    ),
    pr[je / j'],     [je vol#t[e]],    [je souffl#t[e]],    [je gard#t[e]],    [je suis],    [j'ai],       [je #trou()],
    pr[tu],          [tu vol#t[es]],   [tu #trou()],       [tu gard#t[es]],   [tu #trou()], [tu as],      [tu vas],
    pr[il / elle],   [il #trou()],     [il souffl#t[e]],    [il gard#t[e]],    [il est],     [il #trou()], [il va],
    pr[nous],        [nous vol#t[ons]], [nous souffl#t[ons]], [nous #trou()],   [nous sommes], [nous avons], [nous allons],
    pr[vous],        [vous #trou()],   [vous souffl#t[ez]], [vous gard#t[ez]], [vous êtes],  [vous avez],  [vous #trou()],
    pr[ils / elles], [ils vol#t[ent]], [ils #trou()],      [ils gard#t[ent]], [ils #trou()], [ils ont],   [ils vont],
  )
  #v(1pt)
  #block(inset: 5pt, radius: 6pt, fill: white, width: 100%)[
    #text(size: 9.5pt)[#text(fill: vert, weight: "bold")[Verbes en -er :] -#t[e] -#t[es] -#t[e] -#t[ons] -#t[ez] -#t[ent] #h(1fr) #text(fill: orange, weight: "bold")[être, avoir, aller :] par cœur !]
  ]
]


// ---------- 4. J'invente mon dragon ----------
#bloc(vert, vert-pale)[
  #titre(4, "J'invente mon dragon", vert)
  #h(6pt) #text(size: 9pt, fill: doux)[Choisis des mots dans la boîte ou invente !]
  #v(3pt)
  #grid(columns: (4.6cm, 1fr), gutter: 8pt,
    // cadre pour dessiner
    block(width: 100%, height: 6.9cm, radius: 8pt, fill: white, stroke: (paint: vert, thickness: 1.2pt, dash: "dashed"), inset: 6pt)[
      #text(size: 9pt, fill: doux)[✏️ Dessine ton dragon.]
    ],
    // phrases guidées
    block(width: 100%, radius: 8pt, fill: white, inset: 7pt)[
      #set par(leading: 0.98em)
      #set text(size: 10.5pt)
      Mon dragon s'appelle #ligne(4.5cm). \
      Il est #ligne(2.6cm) et #ligne(2.6cm). \
      Il a #ligne(5.6cm). \
      Il habite #ligne(5cm). \
      #text(fill: vert, weight: "bold")[Aujourd'hui], il #ligne(5.2cm). \
      #text(fill: bleu, weight: "bold")[Hier], il a #ligne(5.2cm). \
      #text(fill: orange, weight: "bold")[Demain], il va #ligne(4.9cm). \
      #text(fill: violet, weight: "bold")[Et toi ?] #ligne(7.2cm) \
      #ligne(9.6cm)
    ],
  )
  #v(4pt)
  // boîte à mots
  #block(width: 100%, radius: 8pt, fill: white, stroke: 1pt + vert, inset: 6pt)[
    #set par(leading: 0.85em)
    #grid(columns: (auto, 1fr), row-gutter: 4pt, column-gutter: 6pt, align: (right + horizon, left + horizon),
      text(size: 9pt, weight: "bold", fill: vert)[Il est…], [#mot("rouge", vert) #mot("doré", vert) #mot("violet", vert) #mot("géant", vert) #mot("tout petit", vert) #mot("gentil", vert) #mot("timide", vert)],
      text(size: 9pt, weight: "bold", fill: vert)[Il a…], [#mot("de grandes ailes", vert) #mot("des cornes", vert) #mot("une longue queue", vert) #mot("des écailles", vert)],
      text(size: 9pt, weight: "bold", fill: vert)[Il habite…], [#mot("dans une grotte", vert) #mot("sur un volcan", vert) #mot("dans un château", vert) #mot("sous la mer", vert)],
      text(size: 9pt, weight: "bold", fill: vert)[Aujourd'hui, il…], [#mot("vole", vert) #mot("souffle du feu", vert) #mot("joue avec les nuages", vert) #mot("garde son trésor", vert)],
      text(size: 9pt, weight: "bold", fill: bleu)[Hier, il a…], [#mot("volé", bleu) #mot("mangé une pizza", bleu) #mot("chanté", bleu) #mot("rencontré un chevalier", bleu)],
      text(size: 9pt, weight: "bold", fill: orange)[Demain, il va…], [#mot("voler", orange) #mot("dormir", orange) #mot("nager", orange) #mot("aller à l'école", orange)],
    )
  ]
  #v(3pt)
  #align(center, text(size: 9pt)[J'ai vérifié : #box(width: 8pt, height: 8pt, radius: 2pt, stroke: 1pt + encre) les majuscules #h(6pt) #box(width: 8pt, height: 8pt, radius: 2pt, stroke: 1pt + encre) les points #h(6pt) #box(width: 8pt, height: 8pt, radius: 2pt, stroke: 1pt + encre) les verbes])
]

#v(1fr)
