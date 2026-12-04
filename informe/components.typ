// ==============================================================================
// COMPONENTES VISUALES PARA INFORME ACADÉMICO / TIF (TYPST) - EPIS UNSA
// Biblioteca de componentes estructurados para memorias técnicas y de investigación
// ==============================================================================

// Paleta institucional UNSA (Sobria y editorial)
#let unsaWine = rgb(130, 20, 25)    // Granate institucional UNSA
#let unsaAccent = rgb(175, 35, 40) // Acento complementario
#let grayLight = luma(250)         // Gris neutro suave
#let borderGray = luma(210)        // Borde fino tenue

// Variable de estado para prevenir anidación no deseada en bloques de código
#let inCodeBlockState = state("in-code-block", false)

// ------------------------------------------------------------------------------
// BLOQUE DE CÓDIGO CON CABECERA DE VENTANA (CODE BLOCK)
// ------------------------------------------------------------------------------
#let code-block(
  code,
  lang: none,
  filename: none,
) = {
  let detected-lang = if lang != none {
    lang
  } else if type(code) == content and code.has("lang") {
    code.lang
  } else {
    none
  }

  block(
    width: 100%,
    above: 0.85em,
    below: 0.85em,
    stroke: 0.5pt + borderGray,
    radius: 4pt,
    fill: grayLight,
    clip: true,
    breakable: false,
    [
      #set par(first-line-indent: 0pt)
      #block(
        width: 100%,
        fill: luma(240),
        inset: (x: 8pt, y: 4.5pt),
        stroke: (bottom: 0.5pt + borderGray),
        [
          #grid(
            columns: (auto, 1fr, auto),
            align: (horizon, center + horizon, horizon),
            gutter: 8pt,
            box(grid(
              columns: (auto, auto, auto),
              gutter: 3pt,
              circle(radius: 3pt, fill: rgb("#ff5f56")),
              circle(radius: 3pt, fill: rgb("#ffbd2e")),
              circle(radius: 3pt, fill: rgb("#27c93f")),
            )),
            if filename != none {
              text(font: "Consolas", size: 8.5pt, fill: luma(80), weight: "bold")[#filename]
            } else { none },
            if detected-lang != none {
              box(
                fill: white,
                radius: 2pt,
                inset: (x: 5pt, y: 1.5pt),
                stroke: 0.5pt + luma(200),
                text(font: "Consolas", size: 7.5pt, fill: rgb("#0056b3"))[#detected-lang],
              )
            } else { none },
          )
        ],
      )
      #pad(top: 2.5pt, bottom: 4.5pt, left: 8pt, right: 8pt)[
        #set text(font: "Consolas", size: 9.5pt)
        #inCodeBlockState.update(true)
        #code
        #inCodeBlockState.update(false)
      ]
    ],
  )
}

// ------------------------------------------------------------------------------
// SALIDA DE TERMINAL REAL (CLI OUTPUT)
// ------------------------------------------------------------------------------
#let console-output(
  command: none,
  output: none,
  title: "Terminal",
) = {
  block(
    width: 100%,
    above: 0.85em,
    below: 0.85em,
    fill: rgb("#141414"),
    stroke: 0.5pt + rgb("#282828"),
    radius: 4pt,
    clip: true,
    breakable: false,
    [
      #set par(first-line-indent: 0pt)
      // Barra superior de la terminal
      #block(
        width: 100%,
        fill: rgb("#202020"),
        inset: (x: 9pt, y: 4.5pt),
        stroke: (bottom: 0.5pt + rgb("#2a2a2a")),
        [
          #grid(
            columns: (auto, 1fr),
            gutter: 8pt,
            align: horizon,
            box(grid(
              columns: (auto, auto, auto),
              gutter: 3.5pt,
              circle(radius: 2.5pt, fill: rgb("#ff5f56")),
              circle(radius: 2.5pt, fill: rgb("#ffbd2e")),
              circle(radius: 2.5pt, fill: rgb("#27c93f")),
            )),
            text(size: 7.5pt, fill: rgb("#888888"), font: "Consolas", weight: "bold")[#title],
          )
        ],
      )
      // Cuerpo de la terminal
      #pad(x: 10pt, top: 7pt, bottom: 8pt)[
        #set par(leading: 0.45em, justify: false, first-line-indent: 0pt)
        #set text(font: "Consolas", size: 8.5pt, fill: rgb("#cccccc"))
        #show raw: set text(fill: rgb("#cccccc"), font: "Consolas")

        #if command != none [
          #text(fill: rgb("#4ec9b0"), weight: "bold")[\$ ]
          #text(fill: rgb("#ffffff"), weight: "bold")[#command]
          #v(3pt)
        ]

        #if output != none [
          #if type(output) == str [
            #{
              let lines = output.split("\n")
              lines.map(line => text(fill: rgb("#cccccc"))[#line]).join([\ ])
            }
          ] else [
            #output
          ]
        ]
      ]
    ],
  )
}

// ------------------------------------------------------------------------------
// MARCO ACADÉMICO PARA FIGURAS Y EVIDENCIAS TÉCNICAS (FIGURE WRAPPER)
// ------------------------------------------------------------------------------
#let evidence(
  body,
  caption: none,
  width: 100%,
) = {
  let framed = block(
    width: width,
    stroke: 0.5pt + luma(200),
    radius: 1pt,
    inset: 3pt,
    fill: luma(253),
    align(center)[#body],
  )

  block(
    width: 100%,
    above: 1.1em,
    below: 1.1em,
    align(center)[
      #if caption != none {
        figure(framed, caption: caption)
      } else {
        framed
      }
    ],
  )
}

// ------------------------------------------------------------------------------
// ESPACIO RESERVADO PARA CAPTURAS PENDIENTES (DRAFTING AID)
// ------------------------------------------------------------------------------
#let placeholder(descripcion, altura: 85pt) = block(
  width: 100%,
  height: altura,
  fill: rgb("#f8fafc"),
  stroke: (paint: rgb("#94a3b8"), thickness: 1pt, dash: "dashed"),
  radius: 1pt,
  inset: 10pt,
  align(center + horizon)[
    #set par(first-line-indent: 0pt)
    #text(size: 9.5pt, fill: rgb("#334155"), weight: "bold")[#sym.triangle.stroked.t Espacio reservado para evidencia visual] \
    #v(3pt)
    #text(size: 8.5pt, fill: rgb("#64748b"), style: "italic")[#descripcion]
  ]
)

// ------------------------------------------------------------------------------
// TABLA ESTILIZADA CON ALINEACIÓN Y CAPTION ACADÉMICO
// ------------------------------------------------------------------------------
#let custom-table(
  columns: (1fr, 1fr),
  headers: (),
  rows: (),
  align: auto,
  caption: none,
) = {
  show figure.where(kind: table): set block(breakable: true)

  let default-align = (col, row) => if row == 0 {
    center + horizon
  } else if type(align) == array {
    align.at(col, default: left) + horizon
  } else if align != auto {
    align + horizon
  } else {
    left + horizon
  }

  let tbl = table(
    columns: columns,
    stroke: 0.5pt + luma(200),
    fill: (col, row) => if row == 0 {
      luma(240)
    } else {
      white
    },
    inset: (x: 8pt, y: 6pt),
    align: default-align,
    ..headers.map(h => text(weight: "bold", size: 9.5pt)[#h]),
    ..rows.flatten().map(cell => text(size: 9pt)[#cell]),
  )

  let rendered = if caption != none {
    figure(tbl, caption: caption)
  } else {
    tbl
  }

  block(
    width: 100%,
    above: 1.1em,
    below: 1.1em,
    [
      #set par(first-line-indent: 0pt)
      #rendered
    ],
  )
}

// ------------------------------------------------------------------------------
// DISTRIBUCIÓN EN COLUMNAS
// ------------------------------------------------------------------------------
#let columns-2(left, right, ratio: (1fr, 1fr), gutter: 12pt) = {
  grid(
    columns: ratio,
    gutter: gutter,
    left,
    right,
  )
}

#let columns-3(col1, col2, col3, gutter: 10pt) = {
  grid(
    columns: (1fr, 1fr, 1fr),
    gutter: gutter,
    col1, col2, col3,
  )
}

// ------------------------------------------------------------------------------
// COMPARATIVA DE PROS Y CONTRAS (SOBRIA / FORMAL CON ACENTO UNSA)
// ------------------------------------------------------------------------------
#let pro-con(pros: (), cons: ()) = {
  block(
    width: 100%,
    above: 0.9em,
    below: 0.9em,
    [
      #set par(first-line-indent: 0pt)
      #columns-2(
        block(
          width: 100%,
          fill: luma(252),
          stroke: 0.5pt + borderGray,
          radius: 4pt,
          inset: 9pt,
          [
            #text(weight: "bold", size: 9.5pt, fill: unsaWine)[Ventajas]
            #v(3pt)
            #list(..pros.map(p => text(size: 9pt)[#p]))
          ],
        ),
        block(
          width: 100%,
          fill: luma(252),
          stroke: 0.5pt + borderGray,
          radius: 4pt,
          inset: 9pt,
          [
            #text(weight: "bold", size: 9.5pt, fill: unsaWine)[Desventajas]
            #v(3pt)
            #list(..cons.map(c => text(size: 9pt)[#c]))
          ],
        ),
      )
    ],
  )
}

