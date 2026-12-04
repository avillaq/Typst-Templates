// ==============================================================================
// INFORME ACADÉMICO / TRABAJO DE INVESTIGACIÓN - EPIS UNSA
// Edita aquí los metadatos y el cuerpo de tu informe.
// ==============================================================================

#import "template.typ": *

#show: informe.with(
  titulo: "TÍTULO CLARO Y ATRACTIVO PARA CAPTURAR A LOS LECTORES",
  curso: "NOMBRE DE LA ASIGNATURA - GRUPO Z",
  tipo-trabajo: "TRABAJO DE INVESTIGACIÓN FORMATIVA",
  lema-anual: "AÑO DE LA UNIDAD, LA PAZ Y EL DESARROLLO",
  docentes: "Docente a cargo",
  autores: (
    "Participante Nombre Apellido 1",
    "Participante Nombre Apellido 2",
    "Participante Nombre Apellido 3",
    "Participante Nombre Apellido 4",
    "Participante Nombre Apellido 5",
  ),
  ciudad-ano: "AREQUIPA 2026",
  tabla-contenidos: true, // Cambiar a true si deseas índice automático
)

// ==============================================================================
// CUERPO DEL DOCUMENTO
// ==============================================================================

#heading(numbering: none)[INTRODUCCIÓN]

El presente informe detalla la memoria técnica y los fundamentos de diseño para el trabajo de investigación formativa. La redacción sigue una estructura académica sobria, priorizando la claridad conceptual, la rigurosidad analítica y la presentación ordenada de evidencias empíricas.

A continuación, se describen los módulos centrales implementados, las pruebas de ejecución correspondientes y el análisis comparativo de la solución técnica.

= MARCO METODOLÓGICO Y DISEÑO EXPERIMENTAL

En esta sección se fundamenta el diseño de la arquitectura propuesta y se ilustran los componentes de software clave mediante fragmentos representativos de código fuente.

== Implementación del Módulo Principal
La lógica de procesamiento principal se implementó asegurando tipado estricto y control de excepciones, tal como se muestra en el siguiente bloque de código:

#code-block(
  lang: "Python",
  filename: "src/service.py",
  ```python
  import asyncio
  from dataclasses import dataclass

  @dataclass
  class NodeConfig:
      node_id: str
      endpoint: str
      heartbeat_interval_ms: int = 1000

  async def init_cluster(nodes: list[NodeConfig]) -> bool:
      """Inicializa la topología del clúster y valida la conectividad."""
      print(f"[INIT] Conectando a {len(nodes)} nodos distribuidos...")
      await asyncio.sleep(0.05)
      return True
  ```,
)

== Validación y Pruebas en Consola
Para constatar la correcta inicialización y el paso de pruebas unitarias, se ejecutó la suite de tests en el entorno de desarrollo:

#console-output(
  command: "pytest tests/test_cluster.py -v --tb=short",
  output: "tests/test_cluster.py::test_node_discovery PASSED       [ 50%]\ntests/test_cluster.py::test_heartbeat_sync PASSED       [100%]\n======================= 2 passed in 0.12s =======================",
)

= RESULTADOS Y DISCUSIÓN

== Evidencias Experimentales
A continuación, se presenta la verificación arquitectural del sistema mediante el marco de evidencias:

#evidence(
  placeholder("Diagrama de arquitectura del clúster y flujo de sincronización de estados.", altura: 90pt),
  caption: [Esquema de comunicación y sincronización de nodos distribuidos.],
)

== Evaluación de Rendimiento y Comparativa
Las métricas observadas durante los experimentos de carga se consolidaron en la siguiente tabla:

#custom-table(
  columns: (1.5fr, 1fr, 1fr),
  headers: ("Métrica de Rendimiento", "Baseline", "Propuesta"),
  rows: (
    ("Latencia media P95", "124 ms", "38 ms"),
    ("Throughput sostenido", "1,250 req/s", "3,890 req/s"),
    ("Consumo de memoria", "480 MB", "210 MB"),
  ),
  caption: [Comparación de rendimiento entre la arquitectura base y la solución implementada.],
)

Adicionalmente, se realizó una ponderación técnica de las ventajas y desventajas de la alternativa seleccionada:

#pro-con(
  pros: (
    [Disminución drástica de la latencia en operaciones de lectura y sincronización.],
    [Modularidad que facilita la incorporación de nuevos nodos sin detener el servicio.],
  ),
  cons: (
    [Mayor complejidad en el protocolo de consenso durante escenarios de partición de red.],
    [Curva de aprendizaje inicial superior para el mantenimiento de los servicios.],
  ),
)

#heading(numbering: none)[Referencias]
#set text(size: 11pt)
#set enum(numbering: "[1]")
+ Documento de especificación o fuente primaria consultada.
+ Libro de referencia o paper IEEE / ACM relacionado.
+ Manual técnico o guía de laboratorio.

// Si prefieres usar un archivo .bib con referencias bibliográficas estándar:
// #bibliography("referencias.bib", title: none, style: "ieee")
