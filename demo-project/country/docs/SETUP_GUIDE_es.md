# Guía de configuración del proyecto de demostración

## Descripción general
Esta guía te ayudará a configurar el proyecto de demostración de modernización de RPG de IBM i para su uso con Bob/Claude en VS Code.

---

## Requisitos previos

### Software requerido
- **VS Code** (versión 1.85 o posterior)
- **Extensión de Bob** para VS Code (instalada y configurada)
- **Git** (para la clonación del repositorio)

### Opcional (para la compilación real en IBM i)
- Acceso a un sistema IBM i (para la compilación y pruebas reales)
- IBM i Access Client Solutions (ACS)
- Extensión "Code for IBM i" (para la integración directa con IBM i)

---

## Pasos para la instalación

### Paso 1: Clonar o descargar el proyecto de demostración

**Opción A: Clonar con Git**
```bash
git clone <repository-url>
cd demo-project
```

**Opción B: Descargar el archivo ZIP**
1. Descarga el archivo `demo-project.zip`
2. Extráelo en la ubicación deseada
3. Navega a la carpeta extraída

### Paso 2: Abrir en VS Code

1. Inicia VS Code
2. Archivo → Abrir carpeta (File → Open Folder)
3. Selecciona la carpeta `demo-project`
4. Haz clic en "Abrir" (Open)

### Paso 3: Verificar la estructura del proyecto

Asegúrate de ver la siguiente estructura en el explorador:
```
demo-project/
├── country/
│   ├── qddssrc/          # Definiciones de base de datos DDS
│   │   ├── COUNTRY.PF    # Archivo físico para datos de países
│   │   └── COUNTR1.LF    # Archivo lógico (ordenado por nombre)
│   ├── qrpglesrc/        # Código fuente RPG
│   │   ├── COU300.RPGLE  # Módulo de programa de servicio de países
│   │   └── COU301.RPGLE  # Programa de selección de países
│   ├── qdspfsrc/         # Archivos de pantalla (Display files)
│   │   └── COU301D.DSPF  # Pantalla de selección de países
│   └── qilesrvsrc/       # Enlaces de programas de servicio
│       └── FCOUNTRY.BND  # Exportaciones del programa de servicio de países
└── docs/
    ├── DEMO_SCRIPT_es.md # Guía de demostración paso a paso
    └── SETUP_GUIDE_es.md # Este archivo
```

### Paso 4: Configurar la extensión de Bob

1. **Abrir el panel de Bob**
   - Haz clic en el icono de Bob en la barra lateral de VS Code
   - O utiliza la paleta de comandos (Command Palette): `Bob: Focus on Bob View`

2. **Verificar que Bob esté activo**
   - Deberías ver la interfaz de chat de Bob
   - Haz una prueba con un mensaje simple: "Hola"

3. **Establecer el modo inicial**
   - Haz clic en el selector de modo en el panel de Bob
   - Elige "❓ Ask Mode" (Modo Preguntar) para comenzar

4. **Configurar ajustes adicionales (Opcional)**
   - Abre la configuración de VS Code (Cmd/Ctrl + ,)
   - Busca "Bob"
   - Ajusta tus preferencias según sea necesario:
     - Configuración de autoaprobación (Auto-approve settings)
     - Selección de modelo (Model selection)
     - Tamaño de la ventana de contexto (Context window size)

---

## Comprensión del proyecto de demostración

### Componentes del proyecto

#### 1. Capa de base de datos (qddssrc/)
- **COUNTRY.PF**: Archivo físico que almacena los datos de los países.
  - Campos: COID (código de 2 caracteres), COUNTR (nombre), COISO (código ISO-3)
  - Clave: COID
  
- **COUNTR1.LF**: Archivo lógico que proporciona acceso ordenado por nombre.
  - Basado en COUNTRY.PF
  - Clave: COUNTR (nombre del país)

#### 2. Lógica de negocio (qrpglesrc/)
- **COU300.RPGLE**: Módulo de programa de servicio con funciones de países.
  - `GetCountryName()`: Devuelve el nombre del país para un código dado.
  - `GetCountryIso3()`: Devuelve el código ISO-3.
  - `ExistCountry()`: Verifica si el país existe.
  - Utiliza operaciones tradicionales CHAIN (a modernizar).

- **COU301.RPGLE**: Programa interactivo para la selección de países.
  - Muestra un subarchivo (subfile) de países.
  - Utiliza subrutinas tradicionales (a modernizar).
  - RPG de formato fijo (a convertir a formato libre).

#### 3. Interfaz de usuario (qdspfsrc/)
- **COU301D.DSPF**: Archivo de pantalla para la selección de países.
  - Subarchivo para listar países.
  - Teclas de función: F3=Salir, F5=Actualizar.

#### 4. Programa de servicio (qilesrvsrc/)
- **FCOUNTRY.BND**: Definiciones de exportación para el programa de servicio.
  - Exporta las tres funciones de países.

### Oportunidades de modernización

Este proyecto de demostración utiliza intencionadamente patrones heredados para mostrar las capacidades de modernización de Bob:

1. **Base de datos**: Archivos DDS → Tablas y vistas SQL DDL
2. **Acceso a datos**: Operaciones CHAIN → SQL embebido
3. **Formato de código**: Formato fijo → RPG en formato libre
4. **Estructura de código**: Subrutinas → Subprocedimientos
5. **Documentación**: Mínima → Documentación detallada integrada en el código
6. **Nombres de variables**: Crípticos → Significativos

---

## Lista de verificación para la preparación de la demostración

### Antes de comenzar la demostración

- [ ] **Sesión limpia de VS Code**
  - Cierra todos los archivos abiertos.
  - Limpia el historial de chat de Bob.
  - Restablece el entorno a un estado limpio.

- [ ] **Configuración de Bob**
  - Asegúrate de que la extensión de Bob esté activa y responda.
  - Selecciónala inicialmente en Modo Preguntar (Ask Mode).
  - Desactiva la autoaprobación (Auto-approve OFF) para mostrar el proceso de "humano en el bucle".

- [ ] **Archivos listos**
  - Ten abierto el guion de demostración (`DEMO_SCRIPT_es.md`).
  - Asegúrate de que la estructura del proyecto sea visible en el explorador de archivos.
  - Ten la terminal lista (si es necesaria).

- [ ] **Compartir pantalla**
  - Prueba compartir pantalla si es una demostración remota.
  - Ajusta el nivel de zoom para una lectura óptima.
  - Cierra aplicaciones innecesarias.

### Durante la demostración

- [ ] **Seguir el guion**
  - Utiliza `DEMO_SCRIPT_es.md` como tu guía.
  - Mantén un buen ritmo de presentación - no te apresures.
  - Haz pausas para responder preguntas.

- [ ] **Mostrar, no solo contar**
  - Deja que Bob realice el trabajo en pantalla.
  - Muestra las comparaciones antes/después.
  - Destaca las transformaciones clave.

- [ ] **Enfatizar puntos clave**
  - El proceso de revisión del "humano en el bucle".
  - El valor de negocio de la modernización.
  - Las mejoras en la calidad del código.

### Después de la demostración

- [ ] **Compartir materiales**
  - Proporciona acceso al proyecto de demostración.
  - Comparte los enlaces de la documentación.
  - Envía recursos de seguimiento.

- [ ] **Recopilar comentarios**
  - Toma nota de las preguntas realizadas.
  - Documenta las dudas planteadas.
  - Identifica nuevas oportunidades de seguimiento.

---

## Resolución de problemas

### Problemas con la extensión de Bob

**Problema**: Bob no responde.
- **Solución**: Reinicia VS Code, verifica el estado de la extensión y comprueba la clave de API.

**Problema**: Bob proporciona resultados inesperados.
- **Solución**: Limpia el historial de chat, reformula la instrucción (prompt) o comprueba la configuración de modo de Bob.

**Problema**: Bob tarda en responder.
- **Solución**: Es normal para análisis complejos; aprovecha ese tiempo para explicar lo que Bob está analizando en segundo plano.

### Problemas con el proyecto

**Problema**: Los archivos no se ven en el explorador.
- **Solución**: Asegúrate de haber abierto la carpeta `demo-project` y no un directorio raíz padre.

**Problema**: El resaltado de sintaxis no funciona.
- **Solución**: Instala la extensión de lenguaje RPG (opcional, no es obligatoria para la demostración).

### Problemas con el flujo de la demostración

**Problema**: El público pregunta sobre la compilación.
- **Solución**: Explica que esta herramienta se enfoca en la generación de código fuente; la compilación real se realiza en IBM i.
- **Muestra**: Enseña los comandos CL de ejemplo provistos en el guion de la demo.

**Problema**: Bob comete un error.
- **Solución**: Aprovéchalo como un excelente momento de aprendizaje para destacar la importancia de tener un humano en el bucle.
- **Acción**: Rechaza la sugerencia de la IA y proporciónale comentarios correctivos en el chat.

**Problema**: Te estás quedando sin tiempo.
- **Solución**: Omite las secciones opcionales y concéntrate en las demostraciones de modernización del núcleo.

---

## Consejos para una demostración exitosa

### Preparación
1. **Practica primero**: Realiza la demostración de principio a fin al menos una vez antes de la presentación real.
2. **Conoce a tu audiencia**: Ajusta la profundidad técnica de la explicación según el nivel de experiencia del público.
3. **Ten instrucciones alternativas**: Prepara prompts de respaldo si fuese necesario.
4. **Verifica tu entorno**: Comprueba que todo funciona correctamente 30 minutos antes de comenzar.

### Durante la demostración
1. **Empieza simple**: Comienza con una explicación de código básica antes de pasar a la modernización.
2. **Muestra el proceso**: Deja que la audiencia vea cómo Bob razona y planifica las tareas.
3. **Destaca la revisión**: Enfatiza el paso de aprobación y la supervisión humana de cada acción.
4. **Usa comparaciones**: Muestra el código antes y después lado a lado.
5. **Explica los beneficios**: Conecta los cambios técnicos directamente con el valor de negocio.

### Interacción
1. **Haz pausas para preguntas**: No te apresures con el material.
2. **Fomenta la participación**: Pregunta si la audiencia trabaja con patrones de código similares.
3. **Sé honesto**: Reconoce las limitaciones de Bob cuando sea pertinente.
4. **Muestra entusiasmo**: Tu energía se transmitirá directamente a los espectadores.

---

## Recursos adicionales

### Documentación
- **Documentación de Bob**: https://docs.bob.build
- **Referencia de IBM i RPG**: IBM Knowledge Center
- **SQL en IBM i**: Documentación de IBM Db2 para i

### Instrucciones (Prompts) de ejemplo para explorar

Después de la demostración principal, prueba estos prompts para explorar más a fondo:

```
Genera pruebas unitarias para las funciones del programa de servicio de países
```

```
Crea una guía de implementación para migrar a la arquitectura basada en SQL
```

```
Analiza las implicaciones de rendimiento entre las operaciones SQL y CHAIN
```

```
Sugiere mejoras adicionales de manejo de errores en este código
```

```
Crea un diagrama de arquitectura para el sistema de gestión de países
```

### Comunidad
- Foros de la comunidad de IBM i
- Grupos de desarrolladores de RPG
- Comunidad de usuarios de Bob

---

## Siguientes pasos

Después de completar la demostración:

1. **Evaluar el ajuste**: Analiza cómo Bob podría ayudar con tus aplicaciones específicas.
2. **Identificar casos de uso**: Busca código heredado que se beneficiaría más de la modernización.
3. **Planificar un piloto**: Considera realizar un pequeño proyecto piloto para probar Bob en tu entorno.
4. **Capacitación**: Asegúrate de que los miembros del equipo comprendan cómo trabajar eficazmente con Bob.
5. **Integración**: Planifica cómo incorporar a Bob en tu flujo de trabajo de desarrollo habitual.

---

## Soporte

Para preguntas o incidencias:
- **Proyecto de demostración**: [Información de contacto]
- **Extensión de Bob**: https://support.bob.build
- **Preguntas sobre IBM i**: [Canal de soporte de tu organización]

---

## Historial de versiones

- **v1.0** (15-01-2024): Configuración inicial del proyecto de demostración
- Creado por: Equipo de Demostración
- Última actualización: 15-01-2024

---

**¿Listo para modernizar tus aplicaciones IBM i? ¡Comencemos! 🚀**