// ==============================================================================
// PLANTILLA DE INFORME ACADÉMICO / MEMORIA TÉCNICA (TYPST) - EPIS UNSA
// Configuración de portada institucional, tipografía, código y componentes
// ==============================================================================

#import "components.typ": *

#let informe(
  titulo: "TÍTULO CLARO Y ATRACTIVO DEL INFORME",
  curso: "NOMBRE DE LA ASIGNATURA - GRUPO Z",
  tipo-trabajo: "TRABAJO DE INVESTIGACIÓN FORMATIVA",
  lema-anual: "AÑO DE LA UNIDAD, LA PAZ Y EL DESARROLLO",
  universidad: "Universidad Nacional de San Agustín de Arequipa",
  facultad: "Facultad de Ingeniería de Producción y Servicios",
  escuela: "Escuela Profesional de Ingeniería de Sistemas",
  docentes: "Docente a cargo",
  autores: (),
  ciudad-ano: "AREQUIPA 2026",
  logo: "img/escudo-unsa.jpg",
  fuente: "Times New Roman",
  tamano-fuente: 12pt,
  tamano-caption: 10pt,
  tabla-contenidos: false,
  color-institucional: rgb(130, 20, 25),
  body,
) = {
  // Normalización de listas
  let docList = if type(docentes) == array { docentes } else { (docentes,) }
  let autList = if type(autores) == array { autores } else { (autores,) }

  // ------------------------------------------------------------------------------
  // METADATOS DEL DOCUMENTO PDF
  // ------------------------------------------------------------------------------
  set document(
    title: titulo,
    author: autList,
  )

  // ------------------------------------------------------------------------------
  // CONFIGURACIÓN TIPOGRÁFICA BASE
  // ------------------------------------------------------------------------------
  set text(
    font: fuente,
    size: tamano-fuente,
    lang: "es",
    region: "PE",
  )

  // ------------------------------------------------------------------------------
  // PORTADA INSTITUCIONAL
  // ------------------------------------------------------------------------------
  page(
    paper: "a4",
    margin: (top: 2.5cm, bottom: 2.2cm, left: 2.5cm, right: 2.5cm),
    header: none,
    footer: none,
  )[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center)[
      #if lema-anual != none and lema-anual != "" [
        #text(size: 12.5pt)[“#lema-anual”] \
        #v(0.35cm)
      ]
      #text(size: 13pt)[#smallcaps(universidad)] \
      #v(0.15cm)
      #text(size: 11pt)[#smallcaps(facultad)] \
      #v(0.1cm)
      #text(size: 11pt)[#smallcaps(escuela)]
      
      #v(0.5cm)
      #if logo != none [
        #image(logo, width: 4.8cm)
        #v(0.5cm)
      ]
      
      #text(size: 11pt)[#tipo-trabajo] \
      #v(0.3cm)
      #text(size: 10.5pt)[#smallcaps("Tema:")] \
      #v(0.3cm)
      #text(size: 13.5pt, weight: "bold")[#smallcaps(titulo)]
      
      #v(0.5cm)
      #text(size: 10.5pt)[#smallcaps("Asignatura:")] \
      #v(0.15cm)
      #text(size: 11pt)[#curso]
      
      #v(0.45cm)
      #text(size: 10.5pt)[#smallcaps(if docList.len() > 1 { "Docentes:" } else { "Ingeniero(a):" })] \
      #v(0.15cm)
      #for d in docList [
        #text(size: 11pt)[#d] \
      ]
      
      #v(0.3cm)
    ]
    
    #align(left)[
      #text(size: 10.5pt)[#smallcaps(if autList.len() > 1 { "Integrantes:" } else { "Integrante:" })]
      #v(0.2cm)
      
      #{
        let total = autList.len()
        if total <= 2 {
          align(center)[
            #box(align(left)[#list(marker: [•], tight: true, ..autList)])
          ]
        } else {
          let half = calc.ceil(total / 2)
          let col1 = autList.slice(0, half)
          let col2 = autList.slice(half)
          align(center)[
            #grid(
              columns: (auto, auto),
              gutter: 2.5cm,
              align: left,
              list(marker: [•], tight: true, ..col1),
              list(marker: [•], tight: true, ..col2),
            )
          ]
        }
      }
    ]
    
    #v(1fr)
    #align(center)[
      #text(size: 11pt)[#ciudad-ano]
    ]
  ]

  // ------------------------------------------------------------------------------
  // CONFIGURACIÓN DE PÁGINAS DE CONTENIDO
  // ------------------------------------------------------------------------------
  set page(
    paper: "a4",
    margin: (top: 2.5cm, bottom: 2.5cm, left: 2.5cm, right: 2.5cm),
    header: none,
    footer: context align(center)[#counter(page).display("1")],
  )
  counter(page).update(1)

  // Espaciado moderno entre párrafos y sin sangría de primera línea
  set par(
    justify: true,
    leading: 0.75em,
    spacing: 1.15em,
    first-line-indent: 0pt,
  )

  // Listas, enumeraciones y líneas
  set list(
    marker: [•],
    spacing: 1.15em,
  )

  set enum(
    spacing: 1.15em,
  )

  show line: it => block(above: 1.1em, below: 0.9em, it)

  // Hipervínculos accesibles
  show link: it => underline(stroke: 0.6pt + rgb("#0056b3"))[#text(fill: rgb("#0056b3"))[#it]]

  // Jerarquía y formato de encabezados numerados
  set heading(numbering: "1.")

  show heading.where(level: 1): set text(size: 13pt, weight: "bold")
  show heading.where(level: 1): set block(above: 1.5em, below: 0.8em)

  show heading.where(level: 2): set text(size: 11.5pt, weight: "bold")
  show heading.where(level: 2): set block(above: 1.3em, below: 0.7em)

  show heading.where(level: 3): set text(size: 10.5pt, weight: "bold")
  show heading.where(level: 3): set block(above: 1.1em, below: 0.6em)

  // Formato académico estándar de leyendas para figuras y tablas
  show figure.caption: it => [
    #set text(size: tamano-caption)
    #strong[#it.supplement #context it.counter.display(it.numbering):]
    #h(0.3em)
    #emph[#it.body]
  ]

  // Permitir división entre páginas de tablas dentro de figuras
  show figure.where(kind: table): set block(breakable: true)

  // ------------------------------------------------------------------------------
  // FORMATEO ROBUSTO DE CÓDIGO FUENTE
  // ------------------------------------------------------------------------------
  show raw: set text(font: "Consolas")

  // Código en línea
  show raw.where(block: false): it => box(
    fill: luma(245),
    inset: (x: 3.5pt, y: 1pt),
    outset: (y: 1.5pt),
    radius: 3pt,
    stroke: 0.5pt + luma(210),
    text(font: "Consolas", size: 0.9em, it),
  )

  // Bloques de código nativos con numeración de líneas y semáforo macOS
  show raw.where(block: true): it => context {
    let isNested = inCodeBlockState.get()
    let innerTable = table(
      columns: (auto, 1fr),
      stroke: none,
      inset: (x: 4pt, y: 1.5pt),
      align: (right, left),
      ..it
        .lines
        .enumerate()
        .map(((i, line)) => (
          text(font: "Consolas", fill: luma(130), size: 7.5pt)[#(i + 1)],
          line,
        ))
        .flatten()
    )

    if isNested {
      innerTable
    } else {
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
                align: (horizon, left + horizon, horizon),
                gutter: 8pt,
                box(grid(
                  columns: (auto, auto, auto),
                  gutter: 3pt,
                  circle(radius: 3pt, fill: rgb("#ff5f56")),
                  circle(radius: 3pt, fill: rgb("#ffbd2e")),
                  circle(radius: 3pt, fill: rgb("#27c93f")),
                )),
                if it.lang != none {
                  box(
                    fill: white,
                    radius: 2pt,
                    inset: (x: 5pt, y: 1.5pt),
                    stroke: 0.5pt + luma(200),
                    text(font: "Consolas", size: 7.5pt, fill: rgb("#0056b3"))[#it.lang],
                  )
                } else { none },
                none,
              )
            ],
          )
          #pad(top: 2.5pt, bottom: 4.5pt, left: 8pt, right: 8pt)[
            #innerTable
          ]
        ],
      )
    }
  }

  // ------------------------------------------------------------------------------
  // TABLA DE CONTENIDOS (OUTLINE)
  // ------------------------------------------------------------------------------
  show outline: it => {
    show link: l => text(fill: black)[#l.body]
    it
  }

  if tabla-contenidos [
    #outline(title: [Tabla de Contenidos], depth: 3, indent: auto)
    #pagebreak()
  ]

  body
}
