# Modernización de RPG de IBM i con Bob - Repositorio del laboratorio

¡Bienvenido al repositorio del laboratorio de modernización de RPG de IBM i! Este repositorio contiene tanto los **materiales de guía paso a paso** para aprender las capacidades de Bob como un **proyecto de demostración** para presentaciones.

---

## 📚 Contenido del repositorio

### 1. **Materiales de guía paso a paso** (Directorio raíz)
Ejercicios de laboratorio paso a paso para aprender la modernización de RPG de IBM i con Bob:

- **[01-intro_es.md](Walkthrough/01-intro_es.md)** - Introducción a Bob y descripción general del laboratorio
- **[02-project-documentation_es.md](Walkthrough/02-project-documentation_es.md)** - Uso de Bob para documentar código existente
- **[03-database-modernization_es.md](Walkthrough/03-database-modernization_es.md)** - Conversión de DDS a SQL DDL
- **[04-rpg-code-modernization_es.md](Walkthrough/04-rpg-code-modernization_es.md)** - Refactorización a RPG de formato libre
- **[05-feature-implementation_es.md](Walkthrough/05-feature-implementation_es.md)** - Añadir nuevas funciones con Bob
- **[06-unit-test-generation_es.md](Walkthrough/06-unit-test-generation_es.md)** - Generación de pruebas unitarias
- **[07-final-exercise_es.md](Walkthrough/07-final-exercise_es.md)** - Ejercicio final completo

**Imágenes de soporte:** Los archivos `*.png` proporcionan una guía visual a lo largo del recorrido.

### 2. **Proyecto de demostración** (carpeta `demo-project/`)
Un paquete de demostración autónomo y listo para presentación para mostrar las capacidades de Bob:

```
demo-project/
├── README_es.md                   # Descripción general del proyecto de demostración (este archivo)
└── country/                       # Paquete de demostración completo
    ├── README_es.md               # Documentación detallada del proyecto
    ├── docs/                      # Guías de demostración
    │   ├── DEMO_SCRIPT_es.md      # Demostración paso a paso de 20-30 min
    │   └── SETUP_GUIDE_es.md      # Configuración y resolución de problemas
    ├── qddssrc/                   # Archivos de base de datos DDS (heredados)
    │   ├── COUNTRY.PF             # Archivo físico (Physical file)
    │   └── COUNTR1.LF             # Archivo lógico (Logical file)
    ├── qrpglesrc/                 # Código fuente RPG (heredado)
    │   ├── COU300.RPGLE           # Programa de servicio
    │   └── COU301.RPGLE           # Programa interactivo
    ├── qdspfsrc/                  # Archivos de pantalla (Display files)
    │   └── COU301D.DSPF           # Pantalla de selección de país
    └── qilesrvsrc/                # Enlaces de programas de servicio
        └── FCOUNTRY.BND           # Definiciones de exportación
```

---

## 🎯 Cómo usar este repositorio

### Para el aprendizaje (Guía paso a paso)

**Empieza aquí si deseas aprender las capacidades de Bob paso a paso:**

1. **Comienza con la introducción**
   ```bash
   # Abre la raíz del repositorio en VS Code
   code .
   # Lee 01-intro_es.md para comenzar
   ```

2. **Sigue las guías numeradas** (del 01 al 07)
   - Cada guía se basa en la anterior
   - Incluye ejercicios prácticos con Bob
   - Contiene capturas de pantalla y ejemplos
   - Tiempo estimado: 2-3 horas en total

3. **Realiza los ejercicios**
   - Usa Bob en diferentes modos (Preguntar (Ask), Planificar (Plan), Codificar (Code))
   - Practica con patrones de código RPG reales
   - Aprende técnicas de modernización
   - Gana confianza con el desarrollo asistido por IA

**Ideal para:**
- Desarrolladores nuevos en Bob
- Equipos que aprenden la modernización de IBM i
- Aprendizaje a tu propio ritmo
- Talleres de formación

### Para presentaciones (Proyecto de demostración)

**Usa esto para demostraciones en vivo y presentaciones:**

1. **Navega al proyecto de demostración**
   ```bash
   cd demo-project/country
   code .
   ```

2. **Prepárate para tu demostración**
   - Lee `demo-project/country/docs/SETUP_GUIDE_es.md`
   - Revisa `demo-project/country/docs/DEMO_SCRIPT_es.md`
   - Practica el flujo de demostración (20-30 minutos)

3. **Presenta la demostración**
   - Sigue el guion paso a paso
   - Muestra las capacidades de Bob en vivo
   - Enfatiza el valor de negocio
   - Responde preguntas con confianza

**Ideal para:**
- Presentaciones ejecutivas
- Demostraciones a clientes
- Charlas de conferencias
- Sesiones de prueba de concepto

---

## 🚀 Guía de inicio rápido

### Opción A: Ruta de aprendizaje (Guía paso a paso)

```bash
# 1. Clona/abre este repositorio
git clone <repository-url>
cd <repository-name>

# 2. Abre en VS Code
code .

# 3. Comienza con la introducción
# Abre y lee: 01-intro_es.md

# 4. Sigue las guías numeradas en orden
# Realiza los ejercicios del 01 al 07
```

### Opción B: Ruta de demostración (Presentación)

```bash
# 1. Navega al proyecto de demostración
cd demo-project/country

# 2. Abre en VS Code
code .

# 3. Lee la guía de configuración
# Abre: docs/SETUP_GUIDE_es.md

# 4. Sigue el guion de demostración
# Abre: docs/DEMO_SCRIPT_es.md
```

---

## 📖 Descripción general del recorrido

El recorrido te guiará a través de un viaje completo de modernización de IBM i:

### Módulo 1: Introducción ([01-intro_es.md](Walkthrough/01-intro_es.md))
- Comprensión de Bob y sus modos
- Estructura del laboratorio y objetivos
- Primeros pasos con Bob

### Módulo 2: Documentación del proyecto ([02-project-documentation_es.md](Walkthrough/02-project-documentation_es.md))
- Análisis de aplicaciones RPG existentes
- Generación de diagramas de arquitectura
- Creación de documentación detallada

### Módulo 3: Modernización de base de datos ([03-database-modernization_es.md](Walkthrough/03-database-modernization_es.md))
- Conversión de DDS a SQL DDL
- Creación de vistas SQL desde archivos lógicos
- Actualización de RPG para usar acceso SQL

### Módulo 4: Modernización de código RPG ([04-rpg-code-modernization_es.md](Walkthrough/04-rpg-code-modernization_es.md))
- Conversión de formato fijo a formato libre
- Mejora de nombres de variables
- Conversión de subrutinas a subprocedimientos

### Módulo 5: Implementación de funciones ([05-feature-implementation_es.md](Walkthrough/05-feature-implementation_es.md))
- Añadir nuevas funciones con Bob
- Sigue prácticas modernas de desarrollo
- Integración de nuevas funciones

### Módulo 6: Generación de pruebas unitarias ([06-unit-test-generation_es.md](Walkthrough/06-unit-test-generation_es.md))
- Generación de casos de prueba exhaustivos
- Pruebas del código modernizado
- Garantía de calidad

### Módulo 7: Ejercicio final ([07-final-exercise_es.md](Walkthrough/07-final-exercise_es.md))
- Proyecto práctico completo
- Aplicación de todas las técnicas aprendidas
- Escenario del mundo real

---

## 🎬 Descripción general del proyecto de demostración

La carpeta `demo-project/` contiene un **paquete listo para presentación** que demuestra las capacidades de Bob de manera concisa e impactante.

### Qué lo hace especial

✅ **Autónomo** - Todo lo necesario para una demostración completa
✅ **Código realista** - Patrones heredados reales que los desarrolladores de IBM i reconocerán
✅ **Progresión clara** - Muestra las transformaciones antes/después
✅ **Enfocado en el negocio** - Enfatiza el valor de negocio, no solo los detalles técnicos
✅ **Humano en el bucle** - Demuestra el proceso de revisión y aprobación

### Capacidades demostradas

1. **Comprensión de código** - Bob explica código RPG heredado
2. **Modernización de base de datos** - Conversión de DDS a SQL DDL
3. **Refactorización de código** - RPG de formato fijo a formato libre
4. **Integración de SQL** - Operaciones CHAIN a SQL embebido
5. **Documentación** - Documentación detallada en línea
6. **Preguntas y respuestas** - Exploración interactiva de conceptos RPG

### Duración de la demostración

- **Demostración rápida**: 15 minutos (solo características principales)
- **Demostración estándar**: 20-30 minutos (recomendado)
- **Demostración de duración extendida**: 45 minutos (con preguntas, respuestas y exploración)

---

## 🎯 Elige tu camino

### Usa la guía paso a paso cuando:
- ✅ Estés aprendiendo Bob por primera vez
- ✅ Estés capacitando a un equipo de desarrollo
- ✅ Desees desarrollar habilidades prácticas paso a paso
- ✅ Quieras entender técnicas de modernización
- ✅ Prefieras avanzar por los ejercicios a tu propio ritmo

### Usa el proyecto de demostración cuando:
- ✅ Presentes a ejecutivos o partes interesadas (stakeholders)
- ✅ Demuestres las capacidades de Bob en vivo
- ✅ Realices sesiones de prueba de concepto
- ✅ Expongas en conferencias o eventos
- ✅ Necesites una demostración rápida e impactante

### Usa ambos cuando:
- ✅ Dirijas programas de formación integral
- ✅ Realices la inducción (onboarding) de nuevos miembros del equipo
- ✅ Evalúes Bob para tu organización
- ✅ Busques ganar promotores internos de la herramienta

---

## 💡 Conceptos clave cubiertos

### Habilidades técnicas
- Comprensión de patrones heredados de RPG
- Modernización de bases de datos (de DDS a SQL)
- Técnicas de refactorización de código
- SQL embebido en RPG
- Sintaxis de RPG en formato libre
- Diseño de programas de servicio
- Enfoques para pruebas unitarias

### Habilidades de Bob
- Uso efectivo de los distintos modos de Bob
- Redacción de instrucciones (prompts) eficaces
- Revisión y aprobación de cambios
- Iteración sobre sugerencias de la IA
- Personalización del comportamiento de Bob
- Integración de Bob en flujos de trabajo

### Valor de negocio
- Reducción de la deuda técnica
- Mejora de la mantenibilidad del código
- Aceleración del desarrollo
- Preservación del conocimiento
- Facilitación de la modernización
- Soporte para la transformación digital

---

## 📋 Requisitos previos

### Requeridos
- **VS Code** (versión 1.85 o posterior)
- **Extensión de Bob** para VS Code (instalada y configurada)
- **Conocimiento básico de RPG** (útil pero no obligatorio)

### Opcionales
- **Acceso a un sistema IBM i** (para la compilación real)
- **Git** (para el control de versiones)
- **Extensión "Code for IBM i"** (para la integración directa con IBM i)

---

## 🤝 Soporte y recursos

### Documentación
- **Guías del recorrido**: Archivos Markdown numerados (del 01 al 07)
- **Documentación de la demo**: En `demo-project/country/docs/`
- **Documentación de Bob**: https://docs.bob.build
- **Recursos de IBM i**: IBM Knowledge Center

### Cómo obtener ayuda
- Revisa la guía o documentación pertinente
- Consulta las secciones de resolución de problemas
- Remítete a la documentación oficial de Bob
- Consulta recursos de la comunidad de IBM i

---

## 📊 Métricas de éxito

Después de completar la guía o la demostración, deberías ser capaz de:

- ✅ Explicar las capacidades de Bob para la modernización de RPG de IBM i
- ✅ Usar Bob de manera efectiva en sus diferentes modos
- ✅ Modernizar DDS a SQL DDL
- ✅ Refactorizar RPG a formato libre moderno
- ✅ Generar documentación y pruebas unitarias
- ✅ Articular el valor de negocio ante partes interesadas
- ✅ Integrar a Bob en tus flujos de trabajo de desarrollo

---

## 🚀 Siguientes pasos

### Después del recorrido paso a paso
1. Aplica las técnicas a tu propio código
2. Comparte el conocimiento con tu equipo
3. Identifica candidatos de modernización
4. Planifica proyectos piloto
5. Mide y comunica los resultados

### Después de la demostración
1. Recopila comentarios de los asistentes
2. Programa reuniones de seguimiento
3. Planifica proyectos de prueba de concepto
4. Desarrolla una hoja de ruta (roadmap) de implementación
5. Consolida promotores internos

---

## 📝 Historial de versiones

- **v1.0** (15-01-2024) - Versión inicial
  - Materiales completos de guía paso a paso (01-07)
  - Proyecto de demostración con sistema de gestión de países
  - Documentación detallada

---

**¿Listo para modernizar tus aplicaciones IBM i con Bob? ¡Elige tu camino y comienza! 🚀**

- 📚 **¿Estás aprendiendo?** Empieza con [01-intro_es.md](Walkthrough/01-intro_es.md)
- 🎬 **¿Vas a presentar?** Ve a [demo-project/country/](demo-project/country/)