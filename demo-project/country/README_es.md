# Demostración de modernización de RPG de IBM i con Bob/Claude

Un proyecto de demostración detallado que muestra cómo Bob/Claude puede ayudar a modernizar aplicaciones RPG heredadas de IBM i a través de análisis inteligente de código, refactorización y documentación.

## 🎯 Propósito

Este proyecto de demostración proporciona una aplicación real de IBM i que ilustra patrones heredados comunes y muestra cómo Bob puede ayudar a modernizarlos. Está diseñado para:

- **Demostraciones en vivo** de las capacidades de Bob con código RPG de IBM i.
- **Sesiones de capacitación** para equipos que aprenden a utilizar Bob para la modernización.
- **Pruebas de concepto** y evaluaciones para organizaciones que consideran el uso de Bob.
- **Implementación de referencia** que muestra las mejores prácticas de modernización.

## 📋 Qué incluye

### Aplicación de ejemplo: Sistema de gestión de países

Una aplicación típica de IBM i con patrones heredados intencionales:

```
demo-project/
├── country/
│   ├── qddssrc/          # Definiciones de base de datos DDS (heredado)
│   │   ├── COUNTRY.PF    # Archivo físico para datos de países
│   │   └── COUNTR1.LF    # Archivo lógico (ordenado por nombre)
│   ├── qrpglesrc/        # Código fuente RPG (formato heredado)
│   │   ├── COU300.RPGLE  # Programa de servicio con funciones de países
│   │   └── COU301.RPGLE  # Programa interactivo de selección de países
│   ├── qdspfsrc/         # Archivos de pantalla
│   │   └── COU301D.DSPF  # Pantalla de selección de países
│   └── qilesrvsrc/       # Enlaces de programas de servicio
│       └── FCOUNTRY.BND  # Definiciones de exportación
└── docs/
    ├── DEMO_SCRIPT_es.md # Guía de demostración paso a paso completa (20-30 min)
    └── SETUP_GUIDE_es.md # Instrucciones de configuración y preparación
```

### Documentación

- **[DEMO_SCRIPT_es.md](docs/DEMO_SCRIPT_es.md)** - Guía de demostración paso a paso con puntos de conversación, instrucciones (prompts) y resultados esperados.
- **[SETUP_GUIDE_es.md](docs/SETUP_GUIDE_es.md)** - Instrucciones completas de configuración y consejos para la resolución de problemas.

## 🚀 Inicio rápido

### Requisitos previos

- VS Code (1.85 o posterior)
- Extensión de Bob para VS Code (instalada y configurada)
- Git (opcional, para la clonación)

### Configuración (5 minutos)

1. **Clonar o descargar este proyecto**
   ```bash
   git clone <repository-url>
   cd demo-project
   ```

2. **Abrir en VS Code**
   ```bash
   code .
   ```

3. **Verificar que Bob esté activo**
   - Abre el panel de Bob en la barra lateral de VS Code
   - Prueba con: "¿Hola, puedes ver los archivos del proyecto?"

4. **Revisar el guion de la demostración**
   - Abre `docs/DEMO_SCRIPT_es.md`
   - Sigue las instrucciones paso a paso

### Ejecutar la demostración (20-30 minutos)

Sigue la guía detallada de **[DEMO_SCRIPT_es.md](docs/DEMO_SCRIPT_es.md)**, que cubre:

1. **Comprensión de código** - Deja que Bob explique el código RPG heredado
2. **Modernización de base de datos** - Convierte DDS a SQL DDL
3. **Modernización de RPG** - Transforma a formato libre con acceso SQL
4. **Documentación** - Genera documentación detallada en línea
5. **Escenarios de preguntas y respuestas** - Exploración interactiva

## 💡 Qué puede demostrar Bob

### 1. Análisis y explicación de código
- Comprender la sintaxis y los patrones de RPG heredado
- Explicar la lógica de negocio en un lenguaje claro
- Identificar patrones de acceso a datos y operaciones con archivos
- Documentar la estructura del código y las relaciones entre componentes

### 2. Modernización de base de datos
- Convertir archivos físicos DDS en tablas SQL DDL
- Transformar archivos lógicos en vistas SQL
- Agregar restricciones e índices adecuados
- Mantener la compatibilidad hacia atrás

### 3. Refactorización de código RPG
- Convertir RPG de formato fijo a formato libre
- Reemplazar el acceso a nivel de registro con SQL embebido
- Transformar subrutinas en subprocedimientos
- Mejorar los nombres de variables y la estructura del código

### 4. Generación de documentación
- Crear documentación detallada integrada en el código
- Generar diagramas de arquitectura
- Producir guías de implementación (deployment)
- Documentar las decisiones de modernización

### 5. Mejoras en la calidad del código
- Sugerir un manejo de errores más robusto
- Recomendar optimizaciones de rendimiento
- Identificar oportunidades de refactorización
- Aplicar las mejores prácticas modernas

## 🎓 Objetivos de aprendizaje

Al finalizar esta demostración, los participantes comprenderán:

- ✅ Cómo Bob analiza y comprende el código RPG heredado.
- ✅ El proceso de modernización de DDS a SQL DDL.
- ✅ La conversión de RPG de formato fijo a formato libre.
- ✅ El reemplazo del flujo de entrada/salida (I/O) tradicional de archivos con SQL.
- ✅ La importancia de la revisión del "humano en el bucle" (human-in-the-loop).
- ✅ Los beneficios de negocio de la modernización de código.
- ✅ Cómo integrar a Bob en los flujos de trabajo de desarrollo.

## 📊 Descripción general del flujo de demostración

```mermaid
graph TD
    A[Inicio: Aplicación RPG heredada] --> B[Comprensión de código]
    B --> C[Modernización de base de datos]
    C --> D[DDS → SQL DDL]
    D --> E[Modernización de código RPG]
    E --> F[Formato fijo → Formato libre]
    F --> G[CHAIN → SQL]
    G --> H[Documentación y limpieza]
    H --> I[Preguntas y respuestas / Exploración]
    I --> J[Fin: Aplicación modernizada]
    
    style A fill:#f9f,stroke:#333,stroke-width:2px
    style J fill:#9f9,stroke:#333,stroke-width:2px
    style D fill:#ff9,stroke:#333,stroke-width:2px
    style F fill:#ff9,stroke:#333,stroke-width:2px
    style G fill:#ff9,stroke:#333,stroke-width:2px
```

## 🔑 Características clave de esta demostración

### Patrones heredados realistas
- Definiciones tradicionales de base de datos DDS
- RPG de formato fijo con dependencia de columnas
- Acceso a archivos a nivel de registro (operaciones CHAIN)
- Subrutinas en lugar de subprocedimientos
- Documentación mínima
- Nombres de variables crípticos

### Ruta de modernización clara
- SQL DDL con restricciones adecuadas
- RPG de formato libre (**free)
- SQL embebido para acceso a datos
- Subprocedimientos adecuados con parámetros
- Documentación detallada integrada en el código
- Nombres de variables significativos

### Énfasis en el "Humano en el Bucle"
- Pasos de revisión y aprobación integrados en la demo
- Muestra el razonamiento y la planificación de Bob
- Demuestra la corrección de errores
- Destaca la importancia de la supervisión humana

## 💼 Valor de negocio

Esta demostración ayuda a comunicar:

### Beneficios técnicos
- **Mantenibilidad mejorada** - Código más limpio y documentado.
- **Mejor rendimiento** - Optimización del motor de consultas de SQL (SQE).
- **Integración más fácil** - Interfaces estándar de SQL.
- **Complejidad reducida** - Sintaxis moderna y legible.
- **Protección para el futuro** - Alineación con la dirección tecnológica de IBM.

### Beneficios de negocio
- **Inducción (onboarding) más rápida** - Los nuevos desarrolladores comprenden el código rápidamente.
- **Reducción de deuda técnica** - Enfoque sistemático de modernización.
- **Preservación del conocimiento** - Documentación del conocimiento tácito ("tribal").
- **Costos de mantenimiento más bajos** - Más fácil de modificar y ampliar.
- **Ventaja competitiva** - Pila tecnológica moderna.

## 🛠️ Personalización

### Adaptación para tu organización

Puedes personalizar esta demostración de la siguiente manera:

1. **Añadir tus propios patrones de código**
   - Reemplaza los archivos de ejemplo con tu código heredado real.
   - Mantén la misma estructura de directorios.
   - Actualiza el guion de demostración con tus ejemplos específicos.

2. **Centrarse en áreas específicas**
   - Omite las secciones que no sean relevantes para tu audiencia.
   - Profundiza en los aspectos que más interesen.
   - Añade escenarios de preguntas y respuestas personalizados.

3. **Ajustar el nivel técnico**
   - Simplifica el contenido para audiencias ejecutivas.
   - Añade detalles técnicos para desarrolladores.
   - Incluye pasos de compilación para talleres prácticos.

## 📚 Recursos adicionales

### Documentación
- [Documentación oficial de Bob](https://docs.bob.build)
- [Referencia de IBM i RPG](https://www.ibm.com/docs/en/i)
- [SQL en IBM i](https://www.ibm.com/docs/en/i/7.5?topic=services-sql)

### Instrucciones (Prompts) de ejemplo para mayor exploración

Prueba estas instrucciones con Bob después de finalizar la demostración principal:

```
Genera pruebas unitarias completas para el programa de servicio de países
```

```
Crea una guía de implementación con procedimientos de reversión (rollback)
```

```
Analiza las diferencias de rendimiento entre CHAIN y SQL SELECT
```

```
Sugiere oportunidades de modernización adicionales en esta base de código
```

```
Crea un diagrama de arquitectura que muestre todas las relaciones entre componentes
```

## 🤝 Contribuciones

¡Cualquier sugerencia para mejorar este proyecto de demostración es bienvenida! Considera proponer:

- Patrones heredados adicionales para demostrar.
- Código de ejemplo más completo.
- Enfoques alternativos de modernización.
- Mejoras en la documentación o ejemplos.
- Escenarios de resolución de problemas.

## 📝 Historial de versiones

- **v1.0** (15-01-2024) - Lanzamiento inicial
  - Aplicación básica de gestión de países
  - Guion de demostración completo y guía de configuración
  - Ejemplos de DDS y RPG de formato fijo

## 📞 Soporte

Para preguntas o incidencias:

- **Proyecto de demostración**: [Tu información de contacto]
- **Extensión de Bob**: https://support.bob.build
- **Comunidad de IBM i**: [Foros o grupos pertinentes]

## ⚖️ Licencia

[Especifica tu licencia aquí]

## 🙏 Agradecimientos

- Comunidad de desarrollo de IBM i
- Equipo de desarrollo de Bob/Claude
- Colaboradores y probadores

---

## 🎬 ¿Listo para comenzar?

1. **Leer**: [SETUP_GUIDE_es.md](docs/SETUP_GUIDE_es.md) para la preparación.
2. **Seguir**: [DEMO_SCRIPT_es.md](docs/DEMO_SCRIPT_es.md) para realizar la demostración.
3. **Explorar**: Prueba tus propios prompts y escenarios.
4. **Compartir**: ¡Tus comentarios y mejoras son bienvenidos!

**¡Vamos a modernizar algo de código de IBM i! 🚀**

---

*Este proyecto de demostración está diseñado para mostrar las capacidades de Bob para la modernización de RPG en IBM i. Representa patrones heredados comunes y demuestra enfoques prácticos de modernización utilizando el desarrollo asistido por IA.*