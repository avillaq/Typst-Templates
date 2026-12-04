// ==============================================================================
// COMPONENTES VISUALES PARA INFORME DE LABORATORIO (TYPST) - EPIS UNSA
// Biblioteca de componentes estructurados para reportes técnicos universitarios
// ==============================================================================



#let tableBackground = rgb(200, 49, 14) // Rojo institucional UNSA
#let grayA = rgb(247, 247, 247)          // Gris claro para celdas

// ------------------------------------------------------------------------------
// COMPONENTES INSTITUCIONALES DEL CUADRO ABET (ESTRUCTURA DE MAQUETACIÓN)
// ------------------------------------------------------------------------------
#let banner(titulo, cerrar-anterior: auto) = {
  let s = upper(titulo).trim()
  let es-primero = s.starts-with("SOLUCI")
  let cerrar = if cerrar-anterior == auto { not es-primero } else { cerrar-anterior }

  if cerrar {
    v(0.8em)
    line(length: 100%, stroke: 0.5pt + black)
    v(0.8em)
  } else {
    v(0.8em)
  }

  block(
    width: 100%,
    stroke: 0.5pt + black,
    fill: tableBackground,
    radius: 0pt,
    inset: (y: 5pt, x: 8pt),
    align(center)[
      #text(fill: white, size: 13pt, weight: "bold")[#titulo]
    ],
  )
  v(0.7em)
}

#let fila-tabla(titulo) = {
  let s = upper(titulo).trim()
  let es-primero = s.starts-with("I.") or s.starts-with("I ") or s.starts-with("EJERCICIOS")

  if not es-primero {
    v(0.8em)
    line(length: 100%, stroke: 0.5pt + black)
    v(0.6em)
  } else {
    v(0.6em)
  }

  block(width: 100%, below: 0.8em)[
    #text(weight: "bold")[#titulo]
  ]
}

// Alias de conveniencia
#let seccion = banner
#let fila = fila-tabla


// Variable de estado para evitar anidación de ventanas de código
#let inCodeBlockState = state("in-code-block", false)

// ------------------------------------------------------------------------------
// BLOQUE DE CÓDIGO CON CABECERA DE VENTANA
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
    stroke: 0.5pt + luma(210),
    radius: 4pt,
    fill: luma(250),
    clip: true,
    breakable: false,
    [
      #block(
        width: 100%,
        fill: luma(240),
        inset: (x: 8pt, y: 4.5pt),
        stroke: (bottom: 0.5pt + luma(210)),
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
              text(size: 8.5pt, fill: luma(80), weight: "bold")[#filename]
            } else { none },
            if detected-lang != none {
              box(
                fill: white,
                radius: 2pt,
                inset: (x: 5pt, y: 1.5pt),
                stroke: 0.5pt + luma(200),
                text(size: 7.5pt, fill: rgb("#0056b3"))[#detected-lang],
              )
            } else { none },
          )
        ],
      )
      #pad(top: 2.5pt, bottom: 4.5pt, left: 8pt, right: 8pt)[
        #set text(size: 9.5pt)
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
        #show raw.where(block: false): it => text(fill: rgb("#cccccc"), font: "Consolas", it.text)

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
// MARCO ACADÉMICO PARA CAPTURAS / EVIDENCIAS (FIGURE WRAPPER)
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
// Componente visual para delimitar los espacios de capturas de pantalla pendientes
// ------------------------------------------------------------------------------
#let placeholder(descripcion, altura: 85pt) = block(
  width: 100%,
  height: altura,
  fill: rgb("#f8fafc"),
  stroke: (paint: rgb("#94a3b8"), thickness: 1pt, dash: "dashed"),
  radius: 1pt,
  inset: 10pt,
  align(center + horizon)[
    #text(size: 9.5pt, fill: rgb("#334155"), weight: "bold")[#sym.triangle.stroked.t Espacio reservado para captura de pantalla] \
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

  let header-content = if headers.len() > 0 {
    (
      table.header(
        repeat: false,
        ..headers.map(h => text(weight: "bold", size: 9.5pt)[#h]),
      ),
    )
  } else {
    ()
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
    rendered,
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
// COMPARATIVA DE PROS Y CONTRAS (SOBRIA / FORMAL)
// ------------------------------------------------------------------------------
#let pro-con(pros: (), cons: ()) = {
  block(
    width: 100%,
    above: 0.9em,
    below: 0.9em,
    columns-2(
      block(
        width: 100%,
        fill: luma(252),
        stroke: 0.5pt + luma(210),
        radius: 2pt,
        inset: 6pt,
        [
          #text(weight: "bold", size: 9.5pt)[Ventajas]
          #v(2pt)
          #list(..pros.map(p => text(size: 9pt)[#p]))
        ],
      ),
      block(
        width: 100%,
        fill: luma(252),
        stroke: 0.5pt + luma(210),
        radius: 2pt,
        inset: 6pt,
        [
          #text(weight: "bold", size: 9.5pt)[Desventajas]
          #v(2pt)
          #list(..cons.map(c => text(size: 9pt)[#c]))
        ],
      ),
    ),
  )
}
