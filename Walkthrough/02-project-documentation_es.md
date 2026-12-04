# Documentación del proyecto

Ahora que estamos familiarizados con Bob y la estructura del laboratorio, comencemos por comprender la aplicación RPG existente. Utilizaremos el Modo Planificar (Plan Mode) de Bob para analizar la base de código y crear una documentación detallada.

## Comprensión del Modo Planificar (Plan Mode)

El Modo Planificar está diseñado específicamente para tareas como:
- Comprender bases de código existentes
- Crear documentación técnica
- Diseñar la arquitectura del sistema
- Planificar estrategias de implementación

Este modo es perfecto para nuestra primera tarea de documentar la aplicación.

## Paso 1: Cambiar al Modo Planificar (Plan Mode)

Primero, cambia al Modo Planificar haciendo clic en el selector de modo en el panel de Bob y eligiendo "🏗️ Plan"

![Imagen](02-arch-mode.png)

## Paso 2: Generar la documentación del proyecto

Pide a Bob que analice la base de código y cree documentación con un diagrama de arquitectura:

[Pide a Bob que documente el proyecto](command:bob-walkthroughs.chat.startPrompt?%5B%22Provide%20a%20summary%20of%20the%20code%20in%20this%20workspace%20%28samco%29%20including%20an%20architecture%20diagram%20in%20a%20README.md%20file%22%5D)

## Paso 3: Revisar el análisis de Bob

No hagas clic en "Approve" (Aprobar) todavía. Bob analizará la base de código y generará un plan (lista de tareas) para crear un archivo README.md que contenga:

- Un resumen del propósito y la estructura de la aplicación
- Identificación de los componentes clave (programas, programas de servicio, archivos de pantalla)
- Análisis del diseño de la base de datos (archivos físicos y lógicos)
- Un diagrama de arquitectura que muestre las relaciones entre los componentes

Presta atención a cómo Bob:
- Comprende la estructura de la aplicación RPG
- Identifica las relaciones entre los diferentes componentes
- Reconoce los patrones de diseño de la base de datos
- Interpreta la funcionalidad del código RPG

### Componentes clave que debes buscar

En el análisis de Bob, deberías ver información sobre:

1. **Archivos de base de datos**:
   - COUNTRY.PF - Archivo físico para datos de países
   - COUNTR1.LF - Archivo lógico para acceder a países por nombre
   - SAMREF.PF - Archivo de referencia con definiciones de campos

2. **Programas RPG**:
   - COU300.RPGLE - Programa de servicio con funciones de países
   - COU301.RPGLE - Programa para seleccionar códigos de país
   - CUS200.PGM.SQLRPGLE - Programa para trabajar con clientes

3. **Archivos de pantalla**:
   - COU301D.DSPF - Archivo de pantalla para seleccionar países
   - COU200D.DSPF - Archivo de pantalla para trabajar con países

## Paso 4: Aprobar el plan

Procede a aprobar el plan de Bob:

![Imagen](02-approve.png)

Sigue aprobando las decisiones de Bob. Verás que escribe en un archivo markdown. En este punto, guarda el archivo:

![Imagen](02-create-readme.png)

## Paso 5: Vista previa de la documentación

Una vez que Bob haya actualizado el archivo README.md, abre su vista previa para ver el diagrama de Mermaid renderizado:

1. Abre el archivo README.md
2. Haz clic en el botón "Preview" (Vista previa) en la esquina superior derecha del editor. Este icono aparecerá cuando se abra un archivo markdown:
![Imagen](02-preview-md.png)
3. Observa cómo el diagrama de arquitectura visualiza los componentes de la aplicación y sus relaciones.

## Beneficios de la documentación de Bob

El análisis arquitectónico de Bob proporciona varios beneficios:

- **Inducción (onboarding) de nuevos desarrolladores** - La documentación exhaustiva ayuda a los nuevos miembros del equipo a comprender la base de código rápidamente.
- **Planificación de mejoras** - El diagrama de arquitectura facilita la identificación de dónde deben realizarse los cambios.
- **Identificación de áreas de mejora** - El análisis de Bob puede resaltar áreas que se beneficiarían de las técnicas de modernización.
- **Preservación del conocimiento** - Documentar los sistemas heredados ayuda a preservar el conocimiento institucional.

## Qué hemos aprendido

In esta sección, hemos visto cómo Bob puede:
- Analizar y comprender aplicaciones RPG complejas
- Generar documentación detallada con diagramas de arquitectura
- Adaptarse a los cambios en la base de código
- Ayudar a los desarrolladores a comprender rápidamente los sistemas heredados
