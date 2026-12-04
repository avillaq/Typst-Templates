// ==============================================================================
// INFORME DE LABORATORIO (TYPST) - EPIS UNSA
// Edita aquí los metadatos y el cuerpo de tu informe de laboratorio.
// ==============================================================================

#import "template.typ": *

#show: laboratorio.with(
  curso: "Sistemas Distribuidos",
  titulo: "Despliegue de Servicios y Comunicación Interprocesos",
  numero-practica: "01",
  ano-lectivo: "2026 - B",
  semestre: "VIII",
  fecha: "30 / 10 / 2026",
  hora: "23:59 PM",
  autores: (
    "Participante Nombre Apellido 1",
    "Participante Nombre Apellido 2",
    "Participante Nombre Apellido 3",
    "Participante Nombre Apellido 4",
  ),
  docentes: (
    "Dr(a). Docente a cargo",
  ),
)

// ==============================================================================
// CUERPO DEL INFORME
// ==============================================================================

#banner("SOLUCIÓN Y RESULTADOS")   ////////////// NO BORRAR ESTA LINEA //////////////

#fila-tabla("I. SOLUCIÓN DE EJERCICIOS/PROBLEMAS ")   ////////////// NO BORRAR ESTA LINEA //////////////

#outline(title: "Índice de Actividades del Laboratorio", indent: 1.5em)
#v(1em)

#outline(title: "Índice de Figuras", target: figure.where(kind: image))
#v(1em)

#outline(title: "Índice de Tablas", target: figure.where(kind: table))
#v(1.2em)

A continuación se detalla la secuencia de ejecución y las soluciones implementadas para las actividades del laboratorio:

= Actividad 1: Preparación del Entorno y Compilación

== 1.1 Compilación del Módulo C
Configuración del compilador y verificación del código fuente habilitando las banderas de optimización y diagnóstico `-Wall` y `-Wextra`:

#code-block(
  lang: "C",
  filename: "src/main.c",
  ```c
  #include <stdio.h>

  int main(int argc, char *argv[]) {
      printf("Laboratorio EPIS - UNSA en ejecución...\n");
      return 0;
  }
  ```,
)

== 1.2 Validación de Salida en Terminal
Una vez compilado el módulo, se comprobó la ejecución en la terminal del sistema:

#console-output(
  command: "gcc -Wall -o build/main src/main.c && ./build/main",
  output: "Laboratorio EPIS - UNSA en ejecución...\n[OK] Proceso terminado con código de salida 0",
)

= Actividad 2: Evidencias de Soporte y Análisis

== 2.1 Verificación de Infraestructura
Como evidencia de la infraestructura de soporte, la siguiente figura ilustra la verificación del entorno:

#evidence(
  image("img/logo-episunsa.png", width: 45%),
  caption: [Verificación de conectividad y entorno en el sistema anfitrión.],
)

== 2.2 Evaluación Comparativa de la Solución

=== 2.2.1 Métricas de Compilación y Rendimiento

#custom-table(
  columns: (1fr, 1fr),
  headers: ("Ventajas", "Desventajas"),
  rows: (
    (
      [• Compilación incremental en menos de 50ms.\ • Tipografía limpia y sintaxis concisa.],
      [• Ecosistema de paquetes más joven que LaTeX.\ • Requiere fuentes locales para glifos especiales.],
    ),
  ),
  caption: [Análisis de ventajas y limitaciones observadas durante la práctica.],
)

#fila-tabla("II. SOLUCIÓN DEL CUESTIONARIO")   ////////////// NO BORRAR ESTA LINEA //////////////

1. *¿Cómo se organiza la estructura desacoplada del informe de laboratorio?*

  Se divide de forma modular entre `template.typ` (diseño, membrete oficial ABET y configuración tipográfica) y `main.typ` (donde el estudiante redacta el contenido técnico auxiliado por los componentes de `components.typ`).

#fila-tabla("III. CONCLUSIONES")   ////////////// NO BORRAR ESTA LINEA //////////////

Typst simplifica la elaboración de informes técnicos y académicos manteniendo una alta calidad tipográfica y estética consistente.

// #banner("RETROALIMENTACIÓN GENERAL")   ////////////// NO BORRAR ESTA LINEA //////////////

//  Este apartado se reserva para las observaciones y correcciones del docente

#banner("REFERENCIAS Y BIBLIOGRAFÍA")    ////////////// NO BORRAR ESTA LINEA //////////////

#set text(fill: rgb("#0056b3"), style: "italic", size: 11pt)
#set enum(numbering: "[1]")
+ 