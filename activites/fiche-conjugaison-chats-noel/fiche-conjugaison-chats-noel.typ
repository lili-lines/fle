// Fiche CE1 : passé composé, présent et futur avec les chats de Noël.
// Compilation : quarto typst compile --font-path polices fiche-conjugaison-chats-noel.typ

#let vert = rgb("#1f7a4d")
#let vert-pale = rgb("#e2f3ea")
#let bleu = rgb("#2a5d8f")
#let bleu-pale = rgb("#e4f0fb")
#let orange = rgb("#e07a1f")
#let orange-pale = rgb("#fdeedd")
#let rouge = rgb("#b8322a")
#let rouge-pale = rgb("#fbe8e6")
#let violet = rgb("#7a4fb0")
#let violet-pale = rgb("#efe7f8")
#let encre = rgb("#2b2b3a")
#let doux = rgb("#6b6b7e")

#set page(paper: "a4", margin: (x: 1.1cm, y: 0.85cm))
#set text(font: "Andika", size: 10.5pt, lang: "fr", fill: encre)
#set par(leading: 0.5em)
#set block(spacing: 6pt)

#let t(s) = text(fill: rouge, weight: "bold", s)
#let trou(w: 1.9cm) = box(width: w, height: 0.95em, stroke: (bottom: (paint: doux, thickness: 0.9pt, dash: "densely-dotted")))
#let titre(num, s, c) = {
  box(circle(radius: 7pt, fill: c, stroke: none)[#set align(center + horizon); #text(fill: white, weight: "bold", size: 9pt, str(num))])
  h(4pt)
  text(weight: "bold", size: 12pt, fill: c, s)
}
#let bloc(c, fond, corps) = block(width: 100%, inset: 7pt, radius: 8pt, fill: fond, stroke: 1.2pt + c, corps)
#let case(c) = box(width: 9pt, height: 9pt, radius: 2pt, stroke: 1pt + c, baseline: 1pt)

// ---------- En-tête ----------
#block(width: 100%, inset: (x: 10pt, y: 6pt), radius: 10pt, fill: vert, clip: true)[
  #place(dx: -10pt, dy: -6pt, image("img/deco-entete.svg", width: 100% + 20pt, height: 2cm, fit: "stretch"))
  #grid(columns: (auto, 1fr, auto), align: horizon, gutter: 10pt,
    image("img/chat.svg", height: 1.6cm),
    [
      #text(fill: white, size: 20pt, weight: "bold")[Les chats fêtent Noël !] \
      #text(fill: white, size: 10pt)[CE1 · hier, aujourd'hui, demain : le passé composé, le présent et le futur]
    ],
    text(fill: white, size: 9pt)[Prénom : #box(width: 2.6cm, stroke: (bottom: 0.8pt + white))]
  )
]

// ---------- 1. Leçon + 2. Quel temps ? ----------
#grid(columns: (1.08fr, 1fr), gutter: 8pt,
  [#bloc(violet, violet-pale)[
    #titre(1, "Je retiens", violet)
    #v(1pt)
    #let carte(c, quand, phrase, aide) = block(width: 100%, inset: (x: 5pt, y: 3.5pt), radius: 6pt, fill: white, stroke: 1pt + c)[
      #text(weight: "bold", fill: c, size: 9.5pt, quand) \
      #text(size: 10.5pt, phrase) \
      #text(size: 8.5pt, fill: doux, aide)
    ]
    #carte(bleu, "HIER → le passé composé", [Minou *a joué* avec la guirlande.], [avoir + verbe en -é : j'ai joué, il a joué])
    #carte(vert, "AUJOURD'HUI → le présent", [Minou *joue* avec la guirlande.], [je joue, il joue, ils jouent])
    #carte(orange, "DEMAIN → le futur", [Minou *jouera* avec la guirlande.], [jouer + -ai, -as, -a, -ons, -ez, -ont])
  ]
  #bloc(vert, white)[
    #text(weight: "bold", size: 10.5pt, fill: vert)[🐾 Les mots du temps]
    #h(4pt) #text(size: 8.5pt, fill: doux)[Colorie : #text(fill: bleu, weight: "bold")[bleu] = passé, #text(fill: vert, weight: "bold")[vert] = présent, #text(fill: orange, weight: "bold")[orange] = futur.]
    #v(2pt)
    #set par(leading: 0.9em)
    #let m(s) = box(inset: (x: 5pt, y: 2.5pt), radius: 8pt, stroke: 0.9pt + doux, text(size: 9.5pt, s))
    #m[hier] #m[demain] #m[aujourd'hui] #m[la semaine dernière] #m[bientôt] #m[maintenant] #m[l'an prochain] #m[avant-hier] #m[en ce moment] #m[la nuit dernière]
  ]],
  bloc(orange, white)[
    #grid(columns: (1fr, auto), align: horizon,
      titre(2, "Passé, présent ou futur ?", orange),
      image("img/pelote.svg", height: 0.8cm),
    )
    #text(size: 9pt, fill: doux)[Regarde le verbe et coche la bonne case.]
    #v(2pt)
    #set text(size: 10pt)
    #table(
      columns: (1fr, auto, auto, auto),
      align: (left + horizon, center + horizon, center + horizon, center + horizon),
      inset: (x: 3pt, y: 4.2pt),
      stroke: (x, y) => (bottom: 0.5pt + rgb("#f0d2b4")),
      table.header([], text(size: 8pt, fill: bleu, weight: "bold")[passé], text(size: 8pt, fill: vert, weight: "bold")[présent], text(size: 8pt, fill: orange, weight: "bold")[futur]),
      [Minou a décoré le sapin.], case(bleu), case(vert), case(orange),
      [Les chatons dorment sous le sapin.], case(bleu), case(vert), case(orange),
      [Le Père Noël apportera des croquettes.], case(bleu), case(vert), case(orange),
      [Nous avons chanté pour les chats.], case(bleu), case(vert), case(orange),
      [Tu trouveras une souris en chocolat.], case(bleu), case(vert), case(orange),
      [Je mange une bûche à la sardine !], case(bleu), case(vert), case(orange),
      [Vous avez emballé les cadeaux.], case(bleu), case(vert), case(orange),
    )
  ],
)

// ---------- 3. Tableau ----------
#bloc(bleu, bleu-pale)[
  #grid(columns: (1fr, auto), align: horizon,
    titre(3, "Le verbe jouer à trois temps : complète !", bleu),
    text(size: 8.5pt, fill: doux)[🔎 Aide-toi des autres cases.],
  )
  #v(3pt)
  #let pr(s) = text(fill: doux, s)
  #let entete(q, temps, c) = box(inset: (x: 6pt, y: 3pt), radius: 10pt, fill: c, text(fill: white, weight: "bold", size: 10pt)[#q · #temps])
  #table(
    columns: (auto, 1fr, 1fr, 1fr),
    align: (x, y) => if x == 0 { left + horizon } else { center + horizon },
    inset: (x: 3pt, y: 4.8pt),
    stroke: (x, y) => (bottom: 0.6pt + rgb("#bcd3ea"), left: if x > 1 { 1.5pt + rgb("#bcd3ea") } else { none }),
    fill: (x, y) => if y == 0 { none } else if calc.odd(y) { white } else { rgb("#f5f9fd") },
    table.header([], entete("HIER", "passé composé", bleu), entete("AUJOURD'HUI", "présent", vert), entete("DEMAIN", "futur", orange)),
    pr[je / j'],     [j'#t[ai] jou#t[é]],        [je jou#t[e]],     [je jouer#t[ai]],
    pr[tu],          [tu #t[as] jou#t[é]],       [tu #trou()],      [tu jouer#t[as]],
    pr[il / elle],   [il #trou(w: 2.3cm)],      [il jou#t[e]],     [il #trou()],
    pr[nous],        [nous #t[avons] jou#t[é]],  [nous jou#t[ons]], [nous #trou(w: 2.3cm)],
    pr[vous],        [vous #trou(w: 2.3cm)],    [vous #trou()],    [vous jouer#t[ez]],
    pr[ils / elles], [ils #t[ont] jou#t[é]],     [ils #trou()],     [ils jouer#t[ont]],
  )
]

// ---------- 4. Change le temps ----------
#bloc(vert, vert-pale)[
  #titre(4, "Hier, aujourd'hui, demain : change le temps", vert)
  #v(3pt)
  #set text(size: 10.5pt)
  #set par(leading: 1.05em)
  #let ligne3(a, b, c) = grid(columns: (1fr, 1fr, 1fr), column-gutter: 6pt, a, b, c)
  #ligne3(text(fill: bleu, weight: "bold")[Hier…], text(fill: vert, weight: "bold")[Aujourd'hui…], text(fill: orange, weight: "bold")[Demain…])
  #v(-2pt)
  #ligne3([le chat #trou(w: 2.2cm) le sapin.], [le chat *décore* le sapin.], [le chat #trou(w: 2.2cm) le sapin.])
  #ligne3([les chatons #trou(w: 2cm).], [les chatons *chantent*.], [les chatons #trou(w: 2cm).])
  #ligne3([j'*ai emballé* un cadeau.], [j'#trou(w: 2.3cm) un cadeau.], [j'#trou(w: 2.3cm) un cadeau.])
  #ligne3([nous #trou(w: 2cm) la neige.], [nous #trou(w: 2cm) la neige.], [nous *regarderons* la neige.])
]

// ---------- 5. Petite histoire ----------
#bloc(rouge, rouge-pale)[
  #grid(columns: (1fr, auto), align: horizon, gutter: 8pt,
    [
      #titre(5, "La nuit de Noël de Minou", rouge)
      #h(6pt) #text(size: 9pt, fill: doux)[Conjugue le verbe entre parenthèses. Regarde bien les mots du temps !]
      #v(4pt)
      #set par(leading: 1.15em)
      #set text(size: 10.5pt)
      #text(fill: bleu, weight: "bold")[Hier soir], Minou #text(fill: doux)[(grimper)] #trou(w: 2.4cm) dans le sapin.
      Il #text(fill: doux)[(casser)] #trou(w: 2.4cm) une boule rouge !
      #text(fill: vert, weight: "bold")[Aujourd'hui], Minou #text(fill: doux)[(rester)] #trou(w: 2.2cm) sage sous le sapin.
      Il #text(fill: doux)[(regarder)] #trou(w: 2.2cm) les cadeaux avec sa sœur Pilou.
      #text(fill: orange, weight: "bold")[Demain], c'est Noël : Minou #text(fill: doux)[(trouver)] #trou(w: 2.4cm) une souris en peluche,
      et nous #text(fill: doux)[(fêter)] #trou(w: 2.4cm) Noël tous ensemble !
    ],
    image("img/chat.svg", height: 2.6cm),
  )
]

#v(4pt)
#align(center, text(size: 9pt)[J'ai vérifié : #case(encre) le mot du temps #h(6pt) #case(encre) avoir au passé composé #h(6pt) #case(encre) la terminaison du verbe])
