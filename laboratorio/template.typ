// ==============================================================================
// PLANTILLA DE INFORME DE LABORATORIO - EPIS UNSA
// Configuración global del documento, formato institucional y membrete ABET
// ==============================================================================

#import "components.typ": *

// ------------------------------------------------------------------------------
// FUNCIÓN PRINCIPAL DE PLANTILLA (laboratorio)
// ------------------------------------------------------------------------------
#let laboratorio(
  curso: "Nombre del Curso del Informe",
  titulo: "Título de tu Informe",
  numero-practica: "01",
  ano-lectivo: "2026 - B",
  semestre: "VIII",
  fecha: "?? / ?? / 2026",
  hora: "23:59 PM",
  autores: (
    "Participante 1",
    "Participante 2",
    "Participante 3",
    "Participante 4",
  ),
  docentes: (
    "Dr(a). Docente a cargo",
  ),
  universidad: "UNIVERSIDAD NACIONAL DE SAN AGUSTIN",
  facultad: "FACULTAD DE INGENIERÍA DE PRODUCCIÓN Y SERVICIOS",
  escuela: "ESCUELA PROFESIONAL DE INGENIERÍA DE SISTEMA",
  codigo: "GUIA-PRLD-001",
  aprobacion: "2022/03/01",
  formato: "Guía de Práctica de Laboratorio / Talleres / Centros de Simulación",
  logo-epis: "img/logo-episunsa.png",
  logo-abet: "img/logo-abet.png",
  fuente-principal: (
    "Calibri",
  ),
  fuente-institucional: "Calibri",
  tamano-caption: 10pt,
  body,
) = {
  // Normalización de listas de metadatos
  let autList = if type(autores) == array { autores } else { (autores,) }
  let docList = if type(docentes) == array { docentes } else { (docentes,) }

  // Metadatos del documento PDF
  set document(
    title: titulo,
    author: autList,
  )

  // Encabezado institucional (Membrete superior ABET)
  let docHeader = context {
    set text(size: 7.5pt, font: fuente-institucional, fill: black)
    show strong: it => text(fill: black, weight: "bold")[#it.body]
    table(
      columns: (5.5cm, 1fr, 3.9cm),
      stroke: 0.5pt + black,
      align: center + horizon,
      inset: (x: 4pt, y: 5pt),

      // Fila 1: Logo EPIS | Institución | Logo ABET
      image(logo-epis, height: 1.3cm),
      table.cell()[
        #strong(universidad) \
        #strong(facultad) \
        #strong(escuela)
      ],
      image(logo-abet, height: 1.5cm),

      // Fila 2: Formato
      table.cell(colspan: 3)[
        #strong("Formato: ") #formato
      ],

      // Fila 3: Aprobación | Código | Página
      table.cell()[
        #strong("Aprobación: " + aprobacion)
      ],
      [
        #strong("Código: " + codigo)
      ],
      table.cell()[
        #strong("Página: ") #counter(page).display("1")
      ],
    )
  }

  // Configuración de página y márgenes con membrete
  set page(
    paper: "a4",
    fill: white,
    margin: (top: 4.6cm, bottom: 2.5cm, left: 1.4cm, right: 1.4cm),
    header-ascent: 18%,
    header: docHeader,
  )

  // Configuración de tipografía base y párrafos
  set text(
    font: fuente-principal,
    size: 12pt,
    lang: "es",
    region: "PE",
  )

  set par(
    justify: true,
    leading: 0.75em,
    spacing: 1.15em,
  )

  // Listas, líneas y enlaces generales
  show link: it => underline(stroke: 0.6pt + rgb("#0056b3"))[#text(fill: rgb("#0056b3"))[#it]]

  set list(
    marker: [•],
    spacing: 1.15em,
  )

  set enum(
    spacing: 1.15em,
  )

  show line: it => block(above: 1.1em, below: 0.9em, it)

  // Formato académico de leyendas de figuras y tablas
  show figure.caption: it => [
    #set text(size: tamano-caption)
    #strong[#it.supplement #context it.counter.display(it.numbering):]
    #h(0.3em)
    #emph[#it.body]
  ]

  // Permitir que las tablas dentro de figuras puedan dividirse entre páginas (evita solapamiento)
  show figure.where(kind: table): set block(breakable: true)

  // Formato de código fuente (en línea y bloques)
  show raw.where(block: false): it => box(
    fill: luma(245),
    inset: (x: 3.5pt, y: 1pt),
    outset: (y: 1.5pt),
    radius: 3pt,
    stroke: 0.5pt + luma(210),
    text(size: 0.9em, it),
  )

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
          text(fill: luma(130), size: 7.5pt)[#(i + 1)],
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
                    text(size: 7.5pt, fill: rgb("#0056b3"))[#it.lang],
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

  // Encabezados técnicos del estudiante
  show heading.where(level: 1): set text(size: 13pt, weight: "bold")
  show heading.where(level: 1): set block(above: 1.5em, below: 0.8em)

  show heading.where(level: 2): set text(size: 11.5pt, weight: "bold")
  show heading.where(level: 2): set block(above: 1.3em, below: 0.7em)

  show heading.where(level: 3): set text(size: 11.5pt, weight: "bold")
  show heading.where(level: 3): set block(above: 1.1em, below: 0.6em)

  show heading.where(level: 4): set text(size: 10pt, weight: "bold", style: "italic")
  show heading.where(level: 4): set block(above: 0.9em, below: 0.5em)

  // Configuración de índice de contenidos (Outline)
  show outline: it => {
    show link: l => text(fill: black)[#l.body]
    it
  }

  // Tabla de información básica (Primera página)
  let basicInfoTable = {
    set text(size: 11pt, font: fuente-institucional, fill: black, hyphenate: false)
    show strong: it => text(fill: black, weight: "bold")[#it.body]
    let infoValue(content) = text(fill: rgb("#2f5496"), style: "italic")[#content]

    table(
      columns: (3.22cm, 1fr, 3.22cm, 1fr, 3.22cm, 1fr),
      stroke: 0.7pt + black,
      inset: (x: 5pt, y: 6.5pt),
      align: horizon,

      // Banner
      table.cell(colspan: 6, fill: tableBackground, align: center + horizon)[
        #text(fill: white, weight: "bold", size: 12pt)[INFORMACION BASICA]
      ],

      // Asignatura
      table.cell()[#strong("ASIGNATURA:")],
      table.cell(colspan: 5)[#curso],

      // Titulo de la practica
      table.cell()[#strong("TITULO DE LA\nPRACTICA:")],
      table.cell(colspan: 5)[#infoValue(titulo)],

      // Numero practica | Año | Semestre
      table.cell()[#strong("NUMERO DE LA\nPRACTICA:")],
      [#infoValue(numero-practica)],
      table.cell()[#strong("AÑO LECTIVO:")],
      [#infoValue(ano-lectivo)],
      table.cell()[#strong("N° SEMESTRE:")],
      [#infoValue(semestre)],

      // Fecha presentacion | Hora presentacion
      table.cell()[#strong("FECHA DE\nPRESENTACION:")],
      [#infoValue(fecha)],
      table.cell()[#strong("HORA DE\nPRESENTACION:")],
      table.cell(colspan: 3)[#infoValue(hora)],

      // Integrantes | Nota
      table.cell(colspan: 4, align: if autList.len() <= 1 { horizon + left } else { top + left })[
        #if autList.len() <= 1 [
          #strong("INTEGRANTE (s):") #h(0.4em) #if autList.len() == 1 [#infoValue(autList.first())]
        ] else [
          #v(2pt)
          #text(weight: "bold")[INTEGRANTE (s):]
          #v(2pt)
          #list(
            marker: [-],
            tight: true,
            ..autList.map(a => infoValue(a)),
          )
          #v(2pt)
        ]
      ],
      table.cell(align: center + horizon)[#strong("NOTA:")],
      table.cell(align: center + horizon)[],

      // Docentes
      table.cell(colspan: 6, align: if docList.len() <= 1 { horizon + left } else { top + left })[
        #if docList.len() <= 1 [
          #strong("DOCENTE (s):") #h(0.4em) #if docList.len() == 1 [#infoValue(docList.first())]
        ] else [
          #v(2pt)
          #text(weight: "bold")[DOCENTE (s):]
          #v(2pt)
          #list(
            marker: [-],
            tight: true,
            ..docList.map(d => infoValue(d)),
          )
          #v(2pt)
        ]
      ],
    )
  }

  // Renderizado de la primera página institucional
  align(center)[
    #text(font: fuente-institucional, size: 15pt, fill: black, weight: "bold")[INFORME DE LABORATORIO]
  ]

  basicInfoTable

  // Renderizado del cuerpo del informe
  body

  // Cierre delimitador final del informe
  v(0.6em)
  line(length: 100%, stroke: 0.5pt + black)
}