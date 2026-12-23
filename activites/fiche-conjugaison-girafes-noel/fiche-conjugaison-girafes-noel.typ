// Fiche CE1 : passé composé, présent et futur avec les girafes de Noël (suite de la fiche des chats).
// Page 1 : conjugaison. Page 2 : écriture créative.
// Compilation : quarto typst compile --font-path polices fiche-conjugaison-girafes-noel.typ

#let nuit = rgb("#33307a")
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
#let jaune-pale = rgb("#fff4d6")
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
#let entete(grand, petit) = block(width: 100%, inset: (x: 10pt, y: 6pt), radius: 10pt, fill: nuit, clip: true)[
  #place(dx: -10pt, dy: -6pt, image("img/deco-entete.svg", width: 100% + 20pt, height: 2cm, fit: "stretch"))
  #grid(columns: (auto, 1fr, auto), align: horizon, gutter: 10pt,
    image("img/girafe.svg", height: 1.7cm),
    [
      #text(fill: white, size: 20pt, weight: "bold", grand) \
      #text(fill: white, size: 10pt, petit)
    ],
    text(fill: white, size: 9pt)[Prénom : #box(width: 2.6cm, stroke: (bottom: 0.8pt + white))]
  )
]

// =====================================================================
// PAGE 1 : CONJUGAISON
// =====================================================================
#entete[Noël sur la planète des girafes !][CE1 · hier, aujourd'hui, demain : le passé composé, le présent et le futur]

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
    #carte(bleu, "HIER → le passé composé", [Gigi *a décoré* le sapin géant.], [avoir + verbe en -é : j'ai décoré, il a décoré])
    #carte(vert, "AUJOURD'HUI → le présent", [Gigi *décore* le sapin géant.], [je décore, il décore, ils décorent])
    #carte(orange, "DEMAIN → le futur", [Gigi *décorera* le sapin géant.], [décorer + -ai, -as, -a, -ons, -ez, -ont])
  ]
  #bloc(vert, white)[
    #text(weight: "bold", size: 10.5pt, fill: vert)[🪐 Les mots du temps]
    #h(4pt) #text(size: 8.5pt, fill: doux)[Colorie : #text(fill: bleu, weight: "bold")[bleu] = passé, #text(fill: vert, weight: "bold")[vert] = présent, #text(fill: orange, weight: "bold")[orange] = futur.]
    #v(2pt)
    #set par(leading: 0.9em)
    #let m(s) = box(inset: (x: 5pt, y: 2.5pt), radius: 8pt, stroke: 0.9pt + doux, text(size: 9.5pt, s))
    #m[hier soir] #m[demain] #m[aujourd'hui] #m[l'an dernier] #m[bientôt] #m[en ce moment] #m[dans deux jours] #m[avant-hier] #m[maintenant] #m[plus tard]
  ]],
  [#bloc(orange, white)[
    #grid(columns: (1fr, auto), align: horizon,
      titre(2, "Passé, présent ou futur ?", orange),
      image("img/planete.svg", height: 0.8cm),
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
      [Gigi a tricoté une écharpe.], case(bleu), case(vert), case(orange),
      [Les girafes chantent fort.], case(bleu), case(vert), case(orange),
      [Le Père Noël arrivera.], case(bleu), case(vert), case(orange),
      [Nous avons accroché l'étoile.], case(bleu), case(vert), case(orange),
      [Tu mangeras un gâteau.], case(bleu), case(vert), case(orange),
      [Je glisse sur la neige bleue !], case(bleu), case(vert), case(orange),
      [Vous avez emballé un cadeau.], case(bleu), case(vert), case(orange),
    )
  ]
  #v(2pt)
  #image("img/bandeau.svg", width: 100%)],
)

// ---------- 3. Tableau ----------
#bloc(bleu, bleu-pale)[
  #grid(columns: (1fr, auto), align: horizon,
    titre(3, "Le verbe chanter à trois temps : complète !", bleu),
    text(size: 8.5pt, fill: doux)[🔎 Aide-toi des autres cases.],
  )
  #v(3pt)
  #let pr(s) = text(fill: doux, s)
  #let ent(q, temps, c) = box(inset: (x: 6pt, y: 3pt), radius: 10pt, fill: c, text(fill: white, weight: "bold", size: 10pt)[#q · #temps])
  #table(
    columns: (auto, 1fr, 1fr, 1fr),
    align: (x, y) => if x == 0 { left + horizon } else { center + horizon },
    inset: (x: 3pt, y: 4.3pt),
    stroke: (x, y) => (bottom: 0.6pt + rgb("#bcd3ea"), left: if x > 1 { 1.5pt + rgb("#bcd3ea") } else { none }),
    fill: (x, y) => if y == 0 { none } else if calc.odd(y) { white } else { rgb("#f5f9fd") },
    table.header([], ent("HIER", "passé composé", bleu), ent("AUJOURD'HUI", "présent", vert), ent("DEMAIN", "futur", orange)),
    pr[je / j'],     [j'#t[ai] chant#t[é]],        [je chant#t[e]],     [je #trou()],
    pr[tu],          [tu #trou(w: 2.3cm)],         [tu chant#t[es]],    [tu chanter#t[as]],
    pr[il / elle],   [il #t[a] chant#t[é]],        [il #trou()],        [il chanter#t[a]],
    pr[nous],        [nous #trou(w: 2.3cm)],       [nous chant#t[ons]], [nous #trou(w: 2.3cm)],
    pr[vous],        [vous #t[avez] chant#t[é]],   [vous #trou()],      [vous chanter#t[ez]],
    pr[ils / elles], [ils #trou(w: 2.3cm)],        [ils chant#t[ent]],  [ils #trou()],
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
  #ligne3([la girafe #trou(w: 2.2cm) l'étoile.], [la girafe *accroche* l'étoile.], [la girafe #trou(w: 2.2cm) l'étoile.])
  #ligne3([les girafons #trou(w: 2cm).], [les girafons *dansent*.], [les girafons #trou(w: 2cm).])
  #ligne3([j'*ai tricoté* une écharpe.], [je #trou(w: 2.3cm) une écharpe.], [je #trou(w: 2.3cm) une écharpe.])
  #ligne3([nous #trou(w: 2cm) les lunes.], [nous #trou(w: 2cm) les lunes.], [nous *regarderons* les lunes.])
  #v(-1pt)
  #text(size: 8.5pt, fill: doux)[💡 Un *girafon*, c'est un bébé girafe.]
]

// ---------- 5. Petite histoire ----------
#bloc(rouge, rouge-pale)[
  #grid(columns: (1fr, auto), align: horizon, gutter: 8pt,
    [
      #titre(5, "Le Noël de Gigi la girafe", rouge)
      #h(6pt) #text(size: 9pt, fill: doux)[Conjugue le verbe. Regarde les mots du temps !]
      #v(2pt)
      #set par(leading: 1.0em)
      #set text(size: 10.5pt)
      #text(fill: bleu, weight: "bold")[Hier soir], Gigi #text(fill: doux)[(allumer)] #trou(w: 2.4cm) les guirlandes du sapin géant.
      Avec son long cou, elle #text(fill: doux)[(toucher)] #trou(w: 2.4cm) la lune !
      #text(fill: vert, weight: "bold")[Aujourd'hui], Gigi #text(fill: doux)[(préparer)] #trou(w: 2.2cm) un gâteau aux feuilles d'acacia.
      Ses amis #text(fill: doux)[(apporter)] #trou(w: 2.2cm) des cadeaux.
      #text(fill: orange, weight: "bold")[Demain], c'est Noël : le Père Noël #text(fill: doux)[(arriver)] #trou(w: 2.4cm) en fusée,
      et nous #text(fill: doux)[(danser)] #trou(w: 2.4cm) sur la neige bleue !
    ],
    image("img/girafe.svg", height: 2.5cm),
  )
]

#v(4pt)
#align(center, text(size: 9pt)[J'ai vérifié : #case(encre) le mot du temps #h(6pt) #case(encre) avoir au passé composé #h(6pt) #case(encre) la terminaison du verbe])

// =====================================================================
// PAGE 2 : ÉCRITURE CRÉATIVE
// =====================================================================
#pagebreak()
#entete[Mon journal de bord sur Girafia][CE1 · écriture créative : j'écris au passé composé, au présent et au futur]

#grid(columns: (1.45fr, 1fr), gutter: 8pt,
  block(width: 100%, radius: 10pt, clip: true, stroke: 1.2pt + nuit, image("img/scene.svg", width: 100%)),
  block(width: 100%, height: 3.7cm, inset: 7pt, radius: 8pt, fill: jaune-pale, stroke: 1.2pt + nuit)[
    #set text(size: 10pt)
    #text(weight: "bold", fill: nuit)[🚀 L'histoire] \
    Tu es astronaute. Le 24 décembre, ta fusée se pose sur *Girafia*, la planète des girafes.
    Là-bas, la neige est bleue, il y a deux lunes et les sapins sont géants !
    Les girafes t'invitent à fêter Noël. Raconte ton aventure dans ton *journal de bord*.
  ],
)

// ---------- Étape 1 : invente ta girafe ----------
#grid(columns: (1.2fr, 1fr), rows: 4.3cm, gutter: 8pt,
  block(width: 100%, height: 100%, inset: 7pt, radius: 8pt, fill: violet-pale, stroke: 1.2pt + violet)[
    #titre(1, "J'invente ma girafe", violet)
    #v(4pt)
    #set par(leading: 1.25em)
    Elle s'appelle #trou(w: 4.2cm) . \
    Ses taches sont #trou(w: 4cm) . \
    Son écharpe mesure #trou(w: 1.6cm) mètres. \
    Pour Noël, elle voudrait #trou(w: 3.6cm) .
  ],
  block(width: 100%, height: 100%, inset: 7pt, radius: 8pt, fill: white, stroke: 1.2pt + violet)[
    #text(weight: "bold", fill: violet)[✏️ Je la dessine !]
  ],
)

// ---------- Étape 2 : la boîte à mots ----------
#bloc(orange, orange-pale)[
  #titre(2, "La boîte à mots", orange)
  #h(6pt) #text(size: 9pt, fill: doux)[Tu peux utiliser ces mots dans ton journal.]
  #v(3pt)
  #set par(leading: 0.85em)
  #let m(s, c) = box(inset: (x: 5pt, y: 2pt), radius: 8pt, fill: white, stroke: 0.9pt + c, text(size: 9.5pt, s))
  #text(weight: "bold", size: 9.5pt)[Verbes :]
  #for v in ("décorer", "chanter", "danser", "glisser", "regarder", "manger", "tricoter", "accrocher", "emballer", "trouver", "rêver", "voyager") [#m(v, orange) ]
  \
  #text(weight: "bold", size: 9.5pt)[Noms :]
  #for n in ("la fusée", "le sapin géant", "les deux lunes", "la neige bleue", "l'écharpe", "l'étoile", "le girafon", "le cadeau", "le télescope", "les feuilles d'acacia") [#m(n, violet) ]
]

// ---------- Étape 3 : le journal ----------
#let ligne(debut: none, c: doux) = block(width: 100%, height: 0.92cm, spacing: 0pt, stroke: (bottom: 0.8pt + c.lighten(35%)))[
  #if debut != none { place(bottom + left, dy: -3pt, debut) }
]
#let partie(c, fond, quand, temps, debut, n) = block(width: 100%, inset: (x: 7pt, y: 5pt), radius: 8pt, fill: fond, stroke: 1pt + c)[
  #text(weight: "bold", fill: c)[#quand] #text(size: 9pt, fill: c)[→ #temps]
  #ligne(debut: text(size: 11pt, fill: doux, debut), c: c)
  #for i in range(n - 1) { ligne(c: c) }
]
#bloc(nuit, white)[
  #titre(3, "J'écris mon journal de bord", nuit)
  #h(6pt) #text(size: 9pt, fill: doux)[Écris au moins 2 phrases dans chaque partie.]
  #v(3pt)
  #partie(bleu, bleu-pale, "HIER", "le passé composé", [Hier, j'ai…], 3)
  #partie(vert, vert-pale, "AUJOURD'HUI", "le présent", [Aujourd'hui, les girafes…], 3)
  #partie(orange, orange-pale, "DEMAIN", "le futur", [Demain, c'est Noël ! Nous…], 3)
]

#v(3pt)
#align(center, text(size: 9pt)[
  J'ai vérifié : #case(encre) au moins 6 phrases #h(5pt) #case(encre) une majuscule et un point #h(5pt) #case(encre) les verbes au bon temps \
  #text(fill: doux)[Bonus : souligne tes verbes en #text(fill: bleu, weight: "bold")[bleu] (passé), #text(fill: vert, weight: "bold")[vert] (présent) et #text(fill: orange, weight: "bold")[orange] (futur).]
])
