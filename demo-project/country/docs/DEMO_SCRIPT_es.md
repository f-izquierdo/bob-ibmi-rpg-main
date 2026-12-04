# Guion de demostración de modernización de RPG de IBM i con Bob/Claude

## Descripción general de la demostración
Esta demostración muestra cómo Bob/Claude puede ayudar a modernizar aplicaciones RPG heredadas de IBM i a través de:
- Análisis de código y documentación.
- Modernización de base de datos (de DDS a SQL DDL).
- Refactorización de código RPG (de formato fijo a formato libre).
- Explicación de código y documentación integrada en línea.
- Mejoras de legibilidad.

**Duración:** 20-30 minutos  
**Audiencia:** Desarrolladores de IBM i, arquitectos y tomadores de decisiones.

---

## Configuración previa (5 minutos antes de la demostración)

### 1. Verificación del entorno
- [ ] VS Code con la extensión de Bob instalada y configurada.
- [ ] Proyecto de demostración abierto en el espacio de trabajo de VS Code.
- [ ] Panel de chat de Bob visible.
- [ ] Terminal lista (si se desea mostrar la compilación).

### 2. Preparar a Bob
- [ ] Inicia una nueva sesión de chat.
- [ ] Establece a Bob inicialmente en **Modo Preguntar (Ask Mode)**.
- [ ] Desactiva la autoaprobación (Auto-approve OFF) para mostrar el concepto de "humano en el bucle".

### 3. Tener a mano
- [ ] Este guion de demostración abierto.
- [ ] Los archivos de ejemplo visibles en el explorador de archivos.
- [ ] Pestaña del navegador con la documentación de IBM i (opcional).

---

## Flujo de la demostración

## Parte 1: Introducción y comprensión del código (5 minutos)

### 1.1 Presentar la aplicación heredada
**DECIR:**
> "Tenemos una aplicación típica de IBM i escrita en RPG. Gestiona los datos de los países utilizando archivos DDS tradicionales y RPG de formato fijo. Veamos cómo Bob puede ayudarnos a comprender y modernizar este código."

**MOSTRAR:** Estructura del proyecto en el explorador de VS Code:
```
demo-project/
└── country/
    ├── qddssrc/      # Definiciones de base de datos DDS
    ├── qrpglesrc/    # Código fuente RPG
    ├── qdspfsrc/     # Archivos de pantalla (Display files)
    └── qilesrvsrc/   # Enlaces de programas de servicio
```

### 1.2 Pedir a Bob que explique el código
**ACCIÓN:** Cambia a Bob al **Modo Preguntar (Ask Mode)** (❓).

**ESCRIBIR EN EL CHAT DE BOB:**
```
Can you explain what the COU300.RPGLE program does? Focus on the business logic and data access patterns.
```

**DECIR MIENTRAS BOB ANALIZA:**
> "Observen cómo Bob lee el archivo, comprende la sintaxis de RPG, identifica los procedimientos y explica la lógica de negocio en un lenguaje claro y sencillo."

**DESTACAR EN LA RESPUESTA DE BOB:**
- El reconocimiento del patrón de programa de servicio.
- La comprensión de las operaciones CHAIN.
- La identificación de los patrones de flujo de entrada/salida (I/O) de archivos.
- La explicación de la lógica de negocio (funciones de búsqueda de países).

**PUNTO CLAVE:**
> "Bob comprende la estructura del código RPG heredado y puede explicárselo a nuevos miembros del equipo o documentarlo para la transferencia de conocimientos."

---

## Parte 2: Modernización de la base de datos (8 minutos)

### 2.1 Analizar el diseño actual de la base de datos
**ACCIÓN:** Cambia a Bob al **Modo Codificar (Code Mode)** (💻).

**ESCRIBIR EN EL CHAT DE BOB:**
```
Analyze the database files in @country/qddssrc/ and explain the current DDS-based design.
```

**DECIR:**
> "Bob reconoce la estructura del archivo físico DDS (COUNTRY.PF) y del archivo lógico (COUNTR1.LF). Esto es lo típico que encontramos en las aplicaciones heredadas de IBM i."

### 2.2 Solicitar la modernización de la base de datos
**ESCRIBIR EN EL CHAT DE BOB:**
```
Modernize the database layer by converting DDS files to SQL DDL. Create:
1. SQL table definition for COUNTRY.PF
2. SQL view for COUNTR1.LF
3. Keep the same record format names for compatibility
```

**DECIR MIENTRAS BOB TRABAJA:**
> "Observen cómo Bob crea un plan de modernización. Este es el momento clave de tener al 'humano en el bucle', donde revisamos todo antes de aprobar la acción."

**ACCIÓN:** Revisa el plan de Bob y luego haz clic en aprobar (Approve).

**DESTACAR AL FINALIZAR:**
- Abre el archivo SQL DDL generado.
- Señala:
  - Los tipos de datos estándar de SQL.
  - La restricción de clave primaria (PRIMARY KEY).
  - Las etiquetas (labels) de columna y los comentarios.
  - La creación del índice para la vista.

**MOSTRAR COMPARATIVA LADO A LADO:**
```
DDS (Antiguo):                SQL DDL (Nuevo):
-------------                 ----------------
A  COID  2A                   COID CHAR(2) NOT NULL
A  K COID                     PRIMARY KEY (COID)
```

**PUNTO CLAVE:**
> "SQL DDL es un estándar de la industria, es mucho más fácil de mantener y se integra mejor con herramientas y aplicaciones modernas."

---

## Parte 3: Modernización del código RPG (8 minutos)

### 3.1 Convertir al acceso mediante SQL
**ESCRIBIR EN EL CHAT DE BOB:**
```
Update @country/qrpglesrc/COU300.RPGLE to use embedded SQL instead of record-level access (CHAIN operations).
```

**DECIR:**
> "Ahora Bob modernizará la capa de acceso a datos para utilizar sentencias SELECT de SQL en lugar de las operaciones de archivos tradicionales."

**ACCIÓN:** Aprueba el plan de Bob.

**MOSTRAR EL ANTES Y EL DESPUÉS:**

**Antes (Acceso a nivel de registro):**
```rpgle
chain K_COID COUNTRY;
if %found(COUNTRY);
  return COUNTR;
endif;
```

**Después (Acceso SQL):**
```rpgle
exec sql 
  SELECT COUNTR INTO :COUNTR
  FROM COUNTRY
  WHERE COID = :P_COID;
  
if SQLCODE = '00000';
  return COUNTR;
endif;
```

**PUNTO CLAVE:**
> "El acceso mediante SQL es más legible, puede aprovechar el motor de consultas SQL (SQE) para obtener un mejor rendimiento y proporciona un manejo de errores muy superior."

### 3.2 Convertir a RPG de formato libre
**ESCRIBIR EN EL CHAT DE BOB:**
```
Convert @country/qrpglesrc/COU301.RPGLE to fully free-format RPG (**free format).
```

**DECIR:**
> "El RPG tradicional depende de las posiciones de columna y es difícil de leer. Vamos a modernizarlo a formato libre."

**ACCIÓN:** Aprueba la acción y muestra la transformación en pantalla.

**DESTACAR:**
- La directiva `**free` en la parte superior del archivo.
- `dcl-f` para las declaraciones de archivos.
- `dcl-ds` para las estructuras de datos.
- `dcl-proc` para los procedimientos.
- La desaparición de las restricciones de columna.

**MOSTRAR EJEMPLO:**
```rpgle
Antes:                        Después:
------                        --------
D RRN01  S  4  0             dcl-s RRN01 int(10);
     /free                    **free
       dow not exit;          dow not exit;
         exsr lod01;            lod01();
       enddo;                   enddo;
     /free
```

**PUNTO CLAVE:**
> "El RPG de formato libre es mucho más fácil de leer, escribir y mantener. Es muy similar a otros lenguajes modernos, lo que facilita enormemente el aprendizaje para los nuevos desarrolladores."

---

## Parte 4: Documentación y legibilidad del código (5 minutos)

### 4.1 Mejorar los nombres de variables
**ESCRIBIR EN EL CHAT DE BOB:**
```
Review the variable names in the modernized COU301 program and suggest improvements for readability while keeping them concise.
```

**DECIR:**
> "El código heredado suele tener nombres de variables crípticos. Bob puede proponer nombres mucho más significativos."

**MOSTRAR LAS SUGERENCIAS DE BOB:**
- `RRN01` → `subfileRRN` o `recordNumber`
- `opt01` → `option` o `userOption`
- `count` → `recordCount`

**ACCIÓN:** Pide a Bob que aplique las mejoras seleccionadas.

### 4.2 Agregar documentación integrada (Inline)
**ESCRIBIR EN EL CHAT DE BOB:**
```
Add comprehensive inline documentation to the GetCountryName procedure in the modernized COU300 program. Include purpose, parameters, return value, and business logic explanation.
```

**MOSTRAR EL RESULTADO:**
```rpgle
//==============================================================================
// Obtener nombre del país
//==============================================================================
// Propósito: Recupera el nombre completo del país para un código de país dado
//
// Parámetros:
//   P_COID - Código de país ISO de dos caracteres (ej. 'US', 'CA')
//
// Devuelve:
//   Nombre del país (hasta 30 caracteres) si se encuentra, en blanco si no se encuentra
//
// Lógica de negocio:
//   1. Consulta la tabla COUNTRY utilizando el código de país provisto
//   2. Devuelve el nombre del país si el registro existe
//   3. Devuelve espacios en blanco si el código de país no se encuentra
//
// Ejemplo:
//   countryName = GetCountryName('US');  // Devuelve 'United States'
//==============================================================================
```

**PUNTO CLAVE:**
> "Bob genera una documentación detallada que es de gran ayuda para la inducción de nuevos desarrolladores, las labores de mantenimiento y la transferencia de conocimientos."

---

## Parte 5: Escenarios de demostración para preguntas y respuestas (3-5 minutos)

### Escenario 1: Comprensión de indicadores
**ESCRIBIR EN EL CHAT DE BOB:**
```
What are indicators in RPG and how are they used in the COU301 program?
```

**DECIR:**
> "Bob puede explicar conceptos específicos de RPG a desarrolladores que son nuevos en la plataforma."

### Escenario 2: Sugerencias de refactorización
**ESCRIBIR EN EL CHAT DE BOB:**
```
What are the main benefits of converting subroutines (BEGSR/ENDSR) to subprocedures in RPG?
```

**DECIR:**
> "Bob comprende las mejores prácticas de RPG y puede explicar con claridad los beneficios de la modernización."

### Escenario 3: Manejo de errores
**ESCRIBIR EN EL CHAT DE BOB:**
```
How should I improve error handling in the SQL-based version of COU300?
```

**DECIR:**
> "Bob puede proporcionar recomendaciones específicas para mejorar la calidad del código."

---

## Parte 6: Cierre y conclusiones clave (2 minutos)

### Puntos de resumen
**DECIR:**
> "En esta demostración, hemos visto cómo Bob puede asistir en la modernización de RPG de IBM i a través de:
> 
> 1. **Comprensión de código heredado** - Analizando y explicando aplicaciones RPG existentes.
> 2. **Modernización de base de datos** - Convirtiendo DDS a SQL DDL con restricciones adecuadas.
> 3. **Refactorización de código** - Transformando RPG de formato fijo a formato libre.
> 4. **Integración de SQL** - Reemplazando el acceso a nivel de registro con SQL embebido.
> 5. **Documentación** - Generando documentación exhaustiva integrada en el código.
> 6. **Transferencia de conocimientos** - Explicando conceptos de RPG y mejores prácticas.
> 
> Todo esto mientras se mantiene siempre al humano en el bucle para revisar y aprobar cada uno de los cambios sugeridos."

### Beneficios de negocio
- **Reducción de la deuda técnica** - Moderniza el código heredado de forma sistemática.
- **Inducción más rápida** - Los nuevos desarrolladores pueden comprender la lógica del código rápidamente.
- **Mantenibilidad mejorada** - El código más limpio y documentado es mucho más fácil de mantener.
- **Mejor integración** - El enfoque basado en SQL se integra perfectamente con las herramientas modernas.
- **Preservación del conocimiento** - Documenta el conocimiento tácito antes de que se pierda con el tiempo.

---

## Resolución de problemas y consejos prácticos

### Si Bob comete un error
- **No entres en pánico** - Esto sirve para demostrar de manera práctica la importancia de tener un humano en el bucle.
- **DECIR:** "Observen que Bob ha cometido un pequeño error aquí. Es precisamente por eso por lo que siempre debemos revisar todo antes de aprobar los cambios."
- **ACCIÓN:** Rechaza el cambio y escribe un comentario correctivo en el chat.
- **EJEMPLO:** "El formato de registro (RCDFMT) debería ser FCOUN, no COUNTRY. Por favor, corrígelo."

### Si Bob tarda en responder
- **DECIR:** "Bob está analizando múltiples archivos y evaluando las relaciones que existen entre ellos."
- **APROVECHA EL TIEMPO:** Explica brevemente lo que es probable que Bob esté analizando en segundo plano (lectura de archivos, análisis de dependencias, etc.).

### Si te preguntan sobre la compilación
- **DECIR:** "Bob se encarga de generar el código fuente modernizado. La compilación final se realiza en el sistema IBM i utilizando los comandos estándar como CRTSQLRPGI, CRTSRVPGM, etc."
- **MOSTRAR:** La guía de implementación que Bob puede generar, que incluye todos los comandos de compilación detallados.

### Si te preguntan sobre las pruebas
- **DECIR:** "Bob también es capaz de generar programas y datos de prueba. Permítanme mostrarles..."
- **ESCRIBIR EN EL CHAT DE BOB:** "Create a test program to verify the SQL-based country functions work correctly."

---

## Demostraciones avanzadas opcionales

### Generar pruebas unitarias
```
Create a comprehensive test program for the country service program that tests all three functions with various scenarios including edge cases.
```

### Crear guía de implementación (Deployment Guide)
```
Create a step-by-step deployment guide for migrating from the DDS-based to SQL-based implementation in a production environment.
```

### Documentación de arquitectura
```
Create an architecture diagram showing the relationships between all components in the country management system.
```

---

## Recursos post-demostración

### Para los asistentes
- Repositorio del proyecto de demostración: [proveer enlace]
- Documentación oficial de Bob: https://docs.bob.build
- Guía de modernización de RPG de IBM i: [proveer enlace]

### Preguntas de seguimiento para fomentar
- "¿Cómo puede ayudarnos Bob con nuestras aplicaciones heredadas específicas?"
- "¿Puede Bob trabajar con otros lenguajes de IBM i como CL o COBOL?"
- "¿Cómo podemos integrar a Bob en nuestro flujo de trabajo de desarrollo actual?"
- "¿Cómo se gestionan los procesos de seguridad y revisión de código?"

---

## Lista de verificación de la demostración

**Antes de la demo:**
- [ ] Sesión limpia en VS Code.
- [ ] Extensión de Bob activa y funcionando.
- [ ] Proyecto de demostración cargado.
- [ ] Historial de chat limpio.
- [ ] Compartir pantalla probado.
- [ ] Ejemplos de respaldo listos.

**Durante la demo:**
- [ ] Habla con claridad y tómate tu tiempo.
- [ ] Muestra el funcionamiento práctico, no solo lo expliques.
- [ ] Haz pausas para responder preguntas.
- [ ] Resalta el valor del "humano en el bucle".
- [ ] Enfatiza el valor de negocio.

**Después de la demo:**
- [ ] Comparte los materiales de la demostración.
- [ ] Recopila comentarios de los asistentes.
- [ ] Agenda reuniones de seguimiento.
- [ ] Documenta las preguntas realizadas.

---

## Métricas de éxito

Una demostración exitosa debe lograr:
- ✅ Que la audiencia comprenda claramente las capacidades de Bob.
- ✅ Haber demostrado un valor de negocio claro y conciso.
- ✅ Mostrar la importancia de tener un humano en el bucle.
- ✅ Identificar casos de uso específicos en el público.
- ✅ Haber definido los siguientes pasos a seguir.

---

**¡Mucho éxito con tu demostración! 🚀**