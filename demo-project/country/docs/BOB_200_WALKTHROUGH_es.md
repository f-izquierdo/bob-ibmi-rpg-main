# IBM Bob 2.0.0 — Guía detallada para Knight Swift Transportation
## Demostración de modernización de RPG de IBM i

**Duración:** 35–45 minutos  
**Audiencia:** Desarrolladores de IBM i, arquitectos y tomadores de decisiones  
**Versión de Bob:** 2.0.0  
**Cliente:** Knight Swift Transportation  

---

## Enlaces de referencia

| Recurso | URL |
|---|---|
| Registro de cambios de Bob 2.0.0 | https://public-dev.bob.ibm.com/docs/ide/changelog |
| Guía de migración (desde 1.0) | https://pages.github.ibm.com/Markus-Eisele/bob-book/poster/bob-2-preview/ |
| Subagentes | https://public-dev.bob.ibm.com/docs/ide/features/subagents |
| Gestión de servidores MCP | https://public-dev.bob.ibm.com/docs/ide/configuration/mcp/mcp-in-bob |
| Flujo de trabajo de revisión | https://public-dev.bob.ibm.com/docs/ide/features/code-reviews |
| Modos con alcance de espacio de trabajo | https://public-dev.bob.ibm.com/docs/ide/features/modes |
| Pestaña de configuración de habilidades | https://public-dev.bob.ibm.com/docs/ide/features/skills |

---

## Agenda de hoy

1. **Subagentes** — flujos de trabajo en paralelo para tareas multiarchivo.
2. **Gestión de servidores MCP** — configuración visual de servidores de herramientas.
3. **Flujo de trabajo de revisión** — revisión de código integrada antes de la fusión.
4. **Gestión de modos con alcance de espacio de trabajo** — personalización de modos por proyecto.
5. **Pestaña de configuración de habilidades** — gestionar habilidades especializadas por espacio de trabajo.
6. **Modos predeterminados simplificados + capacidades de Agent ampliadas**
7. **Chat y aprobaciones** — comandos editables, aprobaciones secuenciales, nueva interfaz de usuario.
8. **Generación de HTML integrado** — informes enriquecidos directamente en el chat.

---

## Novedades en Bob 2.0.0 (Antecedentes para el presentador)

| Característica | Qué mostrar |
|---|---|
| Diseño simplificado de 3 modos (Plan / Agent / Ask) | Selector de modo en el encabezado del chat |
| Ventana de contexto ampliada en Agent | Mayor cobertura de archivos en un solo turno |
| Subagentes | Tarea compleja que se divide en flujos de trabajo en paralelo |
| Dirección de Agent y cola de mensajes | Poner en cola un mensaje de seguimiento mientras Bob aún se ejecuta |
| Rediseño de la interfaz de chat | Nueva apariencia, diseño y pastillas (pills) de contexto |
| Comandos editables | Editar un comando de terminal antes de aprobarlo |
| Aprobaciones secuenciales de herramientas | Una solicitud de aprobación a la vez |
| Vista de diferencias (diff) unificada | Diff con resaltado de sintaxis antes de aprobar un cambio |
| Pestaña de configuración de Servidores MCP | Abrir Configuración → Servidores MCP |
| Pestaña de modos con alcance de espacio de trabajo | Abrir Configuración → Modos |
| Pestaña de configuración de habilidades | Abrir Configuración → Habilidades |
| Generación de HTML integrado | Informes y tablas enriquecidos renderizados dentro del chat |
| Paquete IBM Bob Premium para i | Mencionar al cierre de la sesión |

---

## Configuración previa (10 minutos antes)

### Lista de verificación del entorno
- [ ] Bob 2.0.0 instalado y con sesión iniciada.
- [ ] Proyecto de demostración (`demo-project/country/`) abierto en VS Code.
- [ ] Panel de chat de Bob visible (se abre automáticamente en la versión 2.0.0).
- [ ] Sesión de chat limpia — sin historial previo.
- [ ] Autoaprobación **desactivada** (Auto-approve OFF) para que las aprobaciones sean visibles para el público.
- [ ] Resolución de pantalla cómoda para compartir pantalla (≥1280 px de ancho).
- [ ] Este guion abierto en una segunda pantalla o impreso.

### Archivos que deben estar listos en el explorador de archivos
```
demo-project/country/
├── qddssrc/
│   ├── COUNTRY.PF       ← archivo físico (DDS)
│   └── COUNTR1.LF       ← archivo lógico (DDS)
├── qrpglesrc/
│   ├── COU300.RPGLE     ← programa de servicio
│   └── COU301.RPGLE     ← programa interactivo
├── qdspfsrc/
│   └── COU301D.DSPF
└── qilesrvsrc/
    └── FCOUNTRY.BND
```

---

## Parte 1 — Recorrido por la interfaz y modos simplificados (5 minutos)

### 1.1 El chat se abre automáticamente
**DECIR:**
> "Lo primero que notarán en la versión 2.0.0 es que la ventana de chat se abre automáticamente en cuanto se inicia Bob. Ya no hay que buscar el panel, están listos para trabajar de inmediato."

**MOSTRAR:** Panel de Bob abierto con el chat listo.

---

### 1.2 Tres modos enfocados
**DECIR:**
> "Bob 2.0.0 incluye exactamente tres modos predeterminados. Cada uno tiene un propósito claro y definido, sin solapamientos."

**MOSTRAR:** Selector de modo en el encabezado del chat. Haz clic en cada uno:

| Modo | Propósito |
|---|---|
| **Plan** | Planificación basada en especificaciones antes de escribir una línea de código |
| **Agent** | Escritura, edición, refactorización — nuestra herramienta principal de trabajo |
| **Ask** | Explicaciones y análisis, sin modificaciones de archivos |

> "Las versiones anteriores tenían cinco modos. El nuevo diseño de tres modos elimina la sobrecarga en la toma de decisiones: los desarrolladores ya no tienen que preguntarse '¿qué modo debería usar?'. Las capacidades de los modos Advanced y Orchestrator se han integrado directamente en el modo Agent."

**NOTA DE MIGRACIÓN (para clientes en 1.0):**
> "Si su equipo cuenta con modos personalizados de la versión 1.0, estos se mantendrán. La guía de migración en el enlace de referencia cubre exactamente qué cambia y qué permanece."

---

### 1.3 Ventana de contexto ampliada en Agent
**DECIR:**
> "El modo Agent en la versión 2.0.0 cuenta con una ventana de contexto significativamente mayor. En la práctica, esto significa que Bob puede leer y razonar sobre un programa de servicio completo, todos sus archivos de inclusión (copybooks) y su archivo de pruebas en un solo turno; ya no hay que dividir las tareas por falta de contexto."

---

### 1.4 Rediseño de la interfaz de chat
**DECIR:**
> "La interfaz de chat ha sido rediseñada para ofrecer mayor claridad y facilidad de uso. Permítanme destacar dos detalles de inmediato."

**DEMOSTRAR — Pastillas (pills) de contexto:**
1. Copia un fragmento de texto de `COU300.RPGLE`.
2. Pégalo en la entrada de chat de Bob.
3. **MOSTRAR:** Cómo se colapsa en una pastilla compacta.

> "Anteriormente, al pegar texto, el cuadro de entrada se inundaba de contenido. Ahora se colapsa en una pastilla para que puedan ver qué contexto han añadido de un vistazo sin perder su lugar en el chat."

**DEMOSTRAR — Aprobaciones secuenciales de herramientas:**
> "En la versión 1.0, si Bob necesitaba ejecutar tres herramientas consecutivas, las tres solicitudes de aprobación se acumulaban a la vez. En la versión 2.0.0 aparecen una a una: un flujo deliberado y claro. Revisan una decisión, la aprueban y entonces aparece la siguiente. No hay aprobaciones masivas accidentales."

---

## Parte 2 — Gestión de servidores MCP (5 minutos)

> **Por qué esto es importante para Knight Swift:** Los servidores MCP permiten conectar a Bob con sistemas internos (gestores de tareas, pipelines de CI/CD, APIs personalizadas) sin necesidad de escribir código de acoplamiento. La gestión visual es una novedad en la versión 2.0.0.
>
> **Documentación:** https://public-dev.bob.ibm.com/docs/ide/configuration/mcp/mcp-in-bob

### 2.1 Abrir la pestaña Servidores MCP
**ACCIÓN:** Abre Configuración de Bob → pestaña **Servidores MCP** (MCP Servers).

**DECIR:**
> "Antes, agregar un servidor de herramientas implicaba editar manualmente un archivo de configuración JSON. En la versión 2.0.0 disponemos de una pestaña dedicada para los Servidores MCP. Pueden agregar, eliminar, activar o desactivar servidores de herramientas sin tocar ningún archivo de configuración a mano."

**MOSTRAR:** El panel de Servidores MCP — lista de servidores instalados, selectores de activar/desactivar y el botón de agregar (Add).

---

### 2.2 Qué permiten los servidores MCP
**DECIR:**
> "Un servidor MCP es un puente entre Bob y cualquier sistema o capacidad externa: un proyecto de Jira, un repositorio de GitHub, una cola de trabajos de IBM i o una wiki corporativa. Una vez conectados, Bob puede leer y escribir en esos sistemas como parte de cualquier tarea."

**EJEMPLO — relevante para Knight Swift:**
> "Imaginen que Bob pueda consultar directamente su sistema de gestión de transporte (TMS) para buscar registros de envíos mientras escribe una actualización en RPG. Eso es lo que permite una conexión con un servidor MCP: Bob dispone de contexto en vivo, no solo de código."

---

### 2.3 Ámbito y seguridad
**DECIR:**
> "Los servidores MCP tienen un alcance limitado al espacio de trabajo. Un servidor configurado en este proyecto no estará disponible en otro a menos que lo agreguen allí, garantizando que no haya fugas accidentales de datos entre proyectos."

---

## Parte 3 — Gestión de modos con alcance de espacio de trabajo (4 minutos)

> **Documentación:** https://public-dev.bob.ibm.com/docs/ide/features/modes

### 3.1 Abrir la pestaña de Modos
**ACCIÓN:** Abre Configuración de Bob → pestaña **Modos** (Modes).

**DECIR:**
> "In la versión 2.0.0, los modos se gestionan por espacio de trabajo. Al abrir la pestaña Modos verán todos los modos disponibles en este proyecto: los tres predeterminados del sistema más los personalizados que su equipo haya definido."

**MOSTRAR:** La pestaña Modos con los tres modos predeterminados en la lista.

---

### 3.2 Modos personalizados con alcance de espacio de trabajo
**DECIR:**
> "Pueden crear un modo específico para este proyecto; por ejemplo, un modo 'Revisor RPG' que aplique siempre los estándares de codificación de su equipo, o un modo 'Analista DDS' que solo lea archivos y nunca los edite."
>
> "Los modos personalizados viven en el espacio de trabajo: se controlan por versiones junto con el código fuente. Los nuevos miembros del equipo obtienen estos modos automáticamente al clonar el repositorio."

**PUNTO CLAVE:**
> "Así es como se integra el conocimiento institucional en Bob. El modo incorpora las convenciones de su equipo y las reglas específicas del proyecto para que todos los desarrolladores utilicen Bob de manera consistente."

---

## Parte 4 — Pestaña de configuración de habilidades (3 minutos)

> **Documentación:** https://public-dev.bob.ibm.com/docs/ide/features/skills

### 4.1 Abrir la pestaña Habilidades
**ACCIÓN:** Abre Configuración de Bob → pestaña **Habilidades** (Skills).

**DECIR:**
> "Las habilidades son paquetes de instrucciones enfocados que Bob carga bajo demanda. Piensen en ellas como experiencia especializada que pueden asociar a Bob para un proyecto o tarea específica."

**MOSTRAR:** La pestaña Habilidades — lista de habilidades disponibles y selector para activarlas por espacio de trabajo.

---

### 4.2 Cómo se ven las habilidades en la práctica
**DECIR:**
> "Para trabajar en IBM i, existen habilidades que codifican aspectos como las convenciones de RPG en formato libre, las particularidades del dialecto SQL de IBM i Db2 o las mejores prácticas de comandos CL. Al activarlas, Bob aplica ese conocimiento de forma automática sin necesidad de que lo expliquen en cada instrucción."
>
> "Las habilidades también tienen alcance de espacio de trabajo, por lo que el equipo comparte una base consistente. Y al ser archivos en el repositorio, se pueden revisar por pares y controlar por versiones igual que el código."

---

## Parte 5 — Subagentes (10 minutos)

> **Por qué este es el momento estrella de la demostración:** Los subagentes permiten a Bob dividir una tarea compleja en flujos de trabajo paralelos. Muestra a Knight Swift algo que antes requería múltiples pasos manuales o varios desarrolladores.
>
> **Documentación:** https://public-dev.bob.ibm.com/docs/ide/features/subagents

### 5.1 Preparar el escenario — la tarea de modernización
**DECIR:**
> "Tenemos una aplicación típica de IBM i: archivos físicos y lógicos DDS, RPG de formato fijo, operaciones CHAIN a nivel de registro y documentación mínima. En Knight Swift reconocerán este patrón de inmediato."

**MOSTRAR:** Estructura del proyecto en el explorador de VS Code.

---

### 5.2 Desencadenar una tarea que requiera subagentes
**ACCIÓN:** Cambia al modo **Agent**.

**ESCRIBIR EN EL CHAT DE BOB:**
```
Modernise the RPG layer. I need two things done:
1. Update COU300.RPGLE to use embedded SQL instead of CHAIN operations
2. Convert COU301.RPGLE to fully free-format RPG (**free)

These are independent — work on them in parallel.
```

**DECIR:**
> "Esto es Subagentes. Bob va a dividir esto en dos flujos de trabajo en paralelo (uno centrado en COU300 y otro en COU301) en lugar de procesarlos secuencialmente. Observen las solicitudes de aprobación."

---

### 5.3 Guiar en las aprobaciones de los subagentes
**CUANDO APAREZCA LA SOLICITUD DE APROBACIÓN DEL SUBAGENTE:**
> "Bob solicita permiso antes de iniciar cada subagente: ustedes siempre tienen el control. Pueden ver en qué modo se ejecutará cada subagente y exactamente qué se propone hacer. Apruébenlos uno a uno."

**ACCIÓN:** Aprueba ambos subagentes.

**DECIR MIENTRAS SE EJECUTAN:**
> "Cada subagente trabaja en su propio contexto enfocado. Uno se encarga de la migración a SQL, mientras el otro maneja la conversión a formato libre. Los resultados se reportan a la sesión principal de Bob y se combinan."

---

### 5.4 Mostrar los resultados
**MOSTRAR EL ANTES Y DESPUÉS para COU300 (CHAIN → SQL):**
```rpgle
// Antes — acceso a nivel de registro
chain K_COID COUNTRY;
if %found(COUNTRY);
  return COUNTR;
endif;

// Después — SQL embebido
exec sql
  SELECT COUNTR INTO :wCountrName
  FROM COUNTRY
  WHERE COID = :P_COID;

if SQLCODE = 0;
  return wCountrName;
endif;
```

**MOSTRAR EL ANTES Y DESPUÉS para COU301 (formato fijo → formato libre):**
```rpgle
// Antes — formato fijo con fragmentos /free
D RRN01  S  4  0
     /free
       dow not exit;
         exsr lod01;
       enddo;
     /end-free

// Después — formato totalmente libre
**free
dcl-s subfileRRN int(10);

dow not exitProgram;
  lod01();
enddo;
```

**PUNTOS CLAVE:**
> "El acceso mediante SQL aprovecha el motor de consultas SQL: mejor rendimiento, manejo de errores más rico a través de SQLCODE y compatibilidad con cualquier herramienta moderna de IBM i. El RPG de formato libre elimina la restricción de las 80 columnas y es legible por cualquier desarrollador que conozca un lenguaje de estilo C."

---

## Parte 6 — Flujo de trabajo de revisión (5 minutos)

> **Documentación:** https://public-dev.bob.ibm.com/docs/ide/features/code-reviews

### 6.1 Introducir el flujo de trabajo
**DECIR:**
> "La versión 2.0.0 incluye un flujo de trabajo de revisión integrado. Analiza sus cambios, muestra los hallazgos categorizados por severidad y presenta comentarios estructurados; todo dentro de VS Code, antes de realizar una solicitud de extracción (pull request)."

**ACCIÓN:** Abre la paleta de comandos → `Bob: Open Review Panel` (o haz clic en el icono del panel de revisión).

---

### 6.2 Ejecutar una revisión sobre los archivos modernizados
**DECIR:**
> "Bob lee la diferencia (diff) de lo que se acaba de modificar (la migración a SQL y la conversión a formato libre) y comprueba si existen problemas."

**DESTACAR EN EL RESULTADO DE LA REVISIÓN:**
- Hallazgos agrupados por archivo y severidad.
- Referencias de línea específicas con explicación.
- Sugerencias accionables, no simples advertencias.

**PUNTO CLAVE:**
> "Para diferencias grandes, Bob divide automáticamente la revisión en varias pasadas y combina los resultados. Ya no se quedarán sin contexto en una pull request de gran tamaño; todo el conjunto de cambios se revisa de manera integral."

---

### 6.3 Actuar sobre un hallazgo
**DECIR:**
> "Pueden hacer clic en cualquier hallazgo y Bob les llevará a esa línea. Pueden pedirle a Bob que lo solucione directamente desde el panel de revisión: cierran el ciclo sin cambiar de contexto."

---

## Parte 7 — Chat y aprobaciones en profundidad (5 minutos)

### 7.1 Comandos editables
**DECIR:**
> "Cuando Bob propone un comando de terminal, ahora pueden editarlo directamente en el cuadro de aprobación antes de ejecutarlo."

**ESCRIBIR EN EL CHAT DE BOB:**
```
Show me the line count of each RPG source file using a shell command.
```

**CUANDO APAREZCA EL CUADRO DE APROBACIÓN DEL COMANDO:**
> "El comando aparece en un campo editable. Si Bob se equivocó levemente en la ruta o desean añadir un parámetro, pueden cambiarlo directamente aquí, sin necesidad de cancelar y reescribir el prompt."

---

### 7.2 Aprobaciones secuenciales — una a la vez
**DECIR:**
> "Observen que las aprobaciones aparecen de una en una. Esto es intencional. En la versión 1.0, múltiples llamadas de herramientas acumulaban las aprobaciones, facilitando que hiciéramos clic rápido sin leer cada una. En la versión 2.0.0 ven una decisión, actúan y entonces aparece la siguiente. Un proceso más consciente y con menos margen de error."

---

### 7.3 Cola de mensajes y dirección de Agent
**ACCIÓN:** Mientras Bob aún está procesando, escribe un mensaje de seguimiento:

**ESCRIBIR EN EL CHAT DE BOB:**
```
Also add inline documentation to the GetCountryName procedure — 
purpose, parameters, return value, and a usage example.
```

**DECIR:**
> "El mensaje se ha unido a una cola. Bob no se ha detenido; procesará esta tarea en cuanto termine el paso actual. Pueden poner en cola múltiples mensajes y arrastrarlos para reordenarlos. La cola se mantiene incluso si cierran y vuelven a abrir el panel."

---

## Parte 8 — Generación de HTML integrado (3 minutos)

> **Qué es:** Bob puede generar y renderizar informes, tablas y resúmenes detallados en HTML directamente en el chat, no solo texto markdown común.

### 8.1 Desencadenar un informe HTML
**ESCRIBIR EN EL CHAT DE BOB:**
```
Generate an HTML summary of the country application — what it does, 
the files it contains, and the modernisation changes we just made. 
Format it as a structured report I could share with a stakeholder.
```

**DECIR:**
> "Bob genera un documento HTML autónomo y lo renderiza directamente en el chat. Pueden abrirlo en una pestaña del navegador o guardarlo; es un artefacto de entrega completo y listo para compartir."

---

### 8.2 Por qué es importante
**DECIR:**
> "Para Knight Swift, esto significa que Bob puede producir entregables —resúmenes de cambios, informes de migración, descripciones de arquitectura— en un formato que un gerente o auditor puede leer sin necesidad de abrir VS Code. Es documentación que surge como subproducto del trabajo, no como una tarea adicional separada."

**EJEMPLOS de informes que Bob puede generar:**
- Una tabla de todos los procedimientos modernizados con un resumen antes/después.
- Un diccionario de datos generado a partir de SQL DDL.
- Un registro de cambios formateado para un tique de gestión de proyectos.

---

## Parte 9 — Paquete IBM Bob Premium para i (2 minutos)

**DECIR:**
> "Todo lo que les he mostrado hoy está disponible de fábrica. Para los equipos que realizan trabajos importantes en IBM i, ofrecemos el Paquete Premium para i."

**DESTACAR lo que añade:**
- Modos, habilidades y flujos de trabajo seleccionados y diseñados específicamente para IBM i.
- Conectividad directa con su entorno de IBM i.
- Cobertura completa para RPG, SQL, Db2 para i, CL, DDS y COBOL.
- Documentación oficial de IBM i integrada como contexto.

> "Acelera exactamente el tipo de trabajo que hemos realizado hoy y lo extiende a CL, COBOL y conectividad directa con el sistema desde VS Code."

---

## Parte 10 — Resumen y conclusiones clave (2 minutos)

**DECIR:**
> "Permítanme resumir lo que la versión 2.0.0 aporta a un flujo de trabajo de modernización de IBM i en Knight Swift:
>
> 1. **Subagentes** — flujos de trabajo en paralelo para tareas independientes, resultados más rápidos.
> 2. **Gestión de servidores MCP** — conecten visualmente a Bob con sus sistemas internos, sin archivos JSON.
> 3. **Flujo de trabajo de revisión** — revisión estructurada de código antes de cada fusión, dentro de VS Code.
> 4. **Modos con alcance de espacio de trabajo** — integren los estándares de su equipo y contrólenlos por versiones junto con el código.
> 5. **Pestaña de habilidades** — asocien experiencia de dominio a Bob por proyecto, compartida por todo el equipo.
> 6. **Tres modos simplificados** — Plan, Agent, Ask — menor sobrecarga de decisión, mayor ventana de contexto.
> 7. **Chat y aprobaciones** — comandos editables, aprobaciones individuales y cola de mensajes.
> 8. **Generación de HTML integrado** — informes listos para partes interesadas como subproducto natural del desarrollo.
>
> Y todo ello manteniendo siempre al ser humano en el bucle en cada punto clave de decisión."

---

## Notas de resolución de problemas

| Situación | Qué decir / hacer |
|---|---|
| Bob realiza un cambio incorrecto | "Esto es precisamente por lo que revisamos antes de aprobar. Permítanme rechazar este cambio y proporcionarle comentarios correctivos a Bob." Rechaza la acción y escribe la corrección en el chat. |
| La aprobación del subagente es confusa | "Bob es totalmente transparente: les muestra el modo y el alcance que utilizará cada subagente antes de que se ejecute." |
| Bob responde lentamente | "Bob está ejecutando llamadas a herramientas en paralelo sobre varios archivos simultáneamente. El tiempo de espera es menor que el de las llamadas secuenciales, pero se percibe con archivos de gran tamaño." |
| Preguntan sobre la compilación | "Bob genera el código fuente. La compilación se ejecuta en IBM i con CRTSQLRPGI, CRTSRVPGM, etc. Bob también puede generar el script de implementación." |
| Preguntan sobre las pruebas | Escribe en el chat: `Create a test program for the country service program that covers all three functions including edge cases.` |
| Preguntan sobre la migración desde 1.0 | Dirígelos a: https://pages.githubibm.com/Markus-Eisele/bob-book/poster/bob-2-preview/ |

---

## Lista de verificación post-demostración

**Después de la sesión:**
- [ ] Comparte el enlace del repositorio del proyecto de demostración.
- [ ] Comparte las notas de lanzamiento de Bob 2.0.0: https://public-dev.bob.ibm.com/docs/ide/changelog
- [ ] Comparte la guía de migración (si proceden de 1.0): https://pages.github.ibm.com/Markus-Eisele/bob-book/poster/bob-2-preview/
- [ ] Toma nota de las preguntas, especialmente las relacionadas con el Paquete Premium para i y las integraciones MCP.
- [ ] Programa un seguimiento técnico si surgieron dudas sobre compilación, implementación o conectividad MCP.
- [ ] Recopila comentarios de los asistentes.

---

## Prompts de seguimiento opcionales

Utiliza estos prompts si el tiempo lo permite o si el cliente Knight Swift desea explorar más:

```
Generate a full deployment guide with rollback steps for migrating 
from DDS-based to SQL-based COUNTRY.
```

```
Analyse performance differences between the CHAIN-based and 
SQL-based implementations of GetCountryName.
```

```
Create a comprehensive unit test program for the modernised 
country service program, covering edge cases and error conditions.
```

```
Create an architecture diagram showing all component relationships 
in the country management system after modernisation.
```

```
Generate an HTML report summarising all changes made during this 
session — suitable for sharing with the project manager.
```

---

*Versión del guion: Bob 2.0.0 — Knight Swift Transportation — Junio 2026*
