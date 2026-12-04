---
name: rpg-modernize
description: Utilícese cuando el usuario desee modernizar un archivo RPG de IBM i: convierte archivos físicos/lógicos DDS a tablas/vistas SQL DDL, refactoriza RPGLE de formato fijo o mixto a formato completamente libre y actualiza el acceso a archivos a SQL embebido. Se activa con frases como "modernize", "convert DDS to SQL", "refactor to free-format RPG", "convert to SQLRPGLE".
---

# Modernizar RPG

Sigue estos pasos en orden al modernizar un archivo de código fuente RPG de IBM i o un archivo de base de datos DDS.

## Paso 1 — Identificar el objetivo

Utiliza `ask_followup_question` si el archivo objetivo no está claro en la conversación. Necesitas saber:
- Qué archivo(s) modernizar (código fuente DDS, código fuente RPGLE o ambos)
- Si se debe mantener la compatibilidad hacia atrás con los programas llamadores existentes

## Paso 2 — Leer y analizar el código fuente

Utiliza `read_file` para leer todos los archivos involucrados antes de generar cualquier resultado:
- El o los archivos DDS `.PF` y/o `.LF` si se solicita la modernización de la base de datos
- El código fuente `.RPGLE` o `.SQLRPGLE` si se solicita la modernización de RPG
- Cualquier archivo de enlace del programa de servicio relacionado (`.BND`) para comprender los símbolos exportados

No omitas este paso. Nunca asumas nombres de campos, estructuras de claves o firmas de procedimientos.

## Paso 3 — Modernización de base de datos (DDS → SQL)

Realiza este paso únicamente si los archivos DDS están dentro del alcance de la tarea.

**Archivo físico → Tabla SQL DDL:**
- Archivo de salida: `qsqlsrc/<FILENAME>.sql` (extensión `.sql` en minúsculas, nombre del miembro en mayúsculas)
- Utiliza `CREATE TABLE` con tipos de datos SQL estándar (`CHAR`, `VARCHAR`, `DECIMAL`)
- Preserva el nombre del formato de registro original con `RCDFMT`
- Añade la clave primaria `PRIMARY KEY` que coincida con los campos clave del DDS
- Añade entradas `LABEL ON COLUMN` para preservar los encabezados de columna del DDS `COLHDG`
- Añade entradas `COMMENT ON TABLE` y `COMMENT ON COLUMN`
- Incluye `DROP TABLE IF EXISTS` antes del `CREATE TABLE`

**Archivo lógico → Vista SQL:**
- Archivo de salida: `qsqlsrc/<FILENAME>.sql`
- Utiliza `CREATE VIEW … AS SELECT … FROM <base-table> ORDER BY <key-field>`
- Añade la etiqueta `RCDFMT` para que coincida con el formato de registro del archivo lógico original
- Incluye `DROP VIEW IF EXISTS` antes del `CREATE VIEW`

## Paso 4 — Modernización de RPG (formato fijo → formato totalmente libre)

Realiza este paso únicamente si un archivo RPGLE está dentro del alcance de la tarea.

**Reglas de nomenclatura de archivos — crítico, no desviarse:**
- Si se convierte un archivo `.RPGLE` para usar SQL embebido: renombrar a `.SQLRPGLE`
- Nunca utilices extensiones como `.RPGUNIT`, `.FREEF`, `.FREE` o cualquier otra que no sea reconocida por CRTSQLRPGI/CRTBNDRPG
- Extensiones de salida válidas: `.RPGLE`, `.SQLRPGLE`

**Reglas de conversión:**
- Reemplaza el encabezado de especificación `H` con `**free` en la parte superior del archivo
- Convierte todas las especificaciones `F` en sentencias `dcl-f`
- Convierte todas las especificaciones `D` en sentencias `dcl-s`, `dcl-ds` o `dcl-pr`/`dcl-pi` según corresponda
- Utiliza `pos(n)` para los campos de la estructura de datos de indicadores asignados a posiciones de indicador
- Convierte las subrutinas `begsr`/`endsr` en subprocedimientos `dcl-proc`/`end-proc`
- Reemplaza las llamadas `exsr <nombre>` con llamadas al procedimiento `<nombre>()`
- Reemplaza el acceso a nivel de registro `chain <clave> <archivo>` con SQL embebido `EXEC SQL SELECT … INTO … FROM … WHERE …`
- Reemplaza los bucles `setll`/`read` con cursores SQL o `EXEC SQL SELECT … INTO … FROM … ORDER BY …`
- Verifica el éxito de SQL con `SQLCODE = 0` (encontrado) / `SQLCODE = 100` (no encontrado); no utilices `%found()` después de operaciones SQL
- Elimina operaciones explícitas de apertura/cierre de archivos (`open`/`close`) al reemplazarlas con SQL
- Mantén `*inlr = *on` y `return` al final del procedimiento principal

**Exportaciones del programa de servicio:**
- Si el archivo `.BND` lista símbolos exportados, asegúrate de que cada procedimiento exportado permanezca presente con el mismo nombre e interfaz de parámetros después de la modernización.

## Paso 5 — Generar una guía de implementación

Crea `qsqlsrc/DEPLOY.md` (o añádelo a uno existente) con:
1. Comandos para ejecutar los scripts SQL DDL: `RUNSQLSTM SRCFILE(QSQLSRC) SRCMBR(<miembro>)`
2. Comandos para compilar los módulos actualizados: `CRTSQLRPGI OBJ(<nombre>) SRCFILE(QRPGLESRC) SRCMBR(<miembro>)`
3. Comandos para recrear el programa de servicio si aplica: `CRTSRVPGM …`
4. Una sección de reversión (rollback) que describa cómo volver a los objetos DDS/RPGLE originales

## Paso 6 — Lista de verificación antes de finalizar

Antes de reportar la finalización, verifica que:
- [ ] Todas las extensiones de archivos de salida sean `.sql`, `.RPGLE` o `.SQLRPGLE` (ninguna otra).
- [ ] No queden operaciones `chain`/`setll`/`read` en ningún archivo `.SQLRPGLE`.
- [ ] Cada símbolo listado en el archivo `.BND` continúe exportándose con la misma firma.
- [ ] `DROP … IF EXISTS` preceda a cada `CREATE` en los archivos SQL.
- [ ] `**free` sea la primera línea de cada archivo RPG modernizado (sin líneas en blanco antes).
