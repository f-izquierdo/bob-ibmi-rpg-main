# Modernización de RPG de IBM i con Bob

¡Bienvenido al laboratorio de modernización de RPG de IBM i! En esta experiencia práctica, aprenderás cómo Bob puede ayudarte a comprender, modernizar y mejorar las aplicaciones RPG heredadas que se ejecutan en IBM i.

## Descripción general del laboratorio

En este laboratorio, realizarás lo siguiente:

1. **Comprender y documentar** una aplicación RPG existente
2. **Modernizar la capa de base de datos** de DDS a SQL DDL
3. **Refactorizar el código RPG** a un RPG moderno de formato libre
4. **Implementar nuevas funciones** para mejorar la aplicación
5. **Generar pruebas unitarias** para la nueva funcionalidad

## Acerca de la aplicación de ejemplo

La aplicación de ejemplo con la que trabajaremos es un sistema sencillo de gestión de clientes y países escrito en RPG. Incluye:

- Archivos físicos y lógicos para almacenar datos de países y clientes
- Programas RPG para gestionar estos datos
- Archivos de pantalla para la interfaz de usuario
- Programas de servicio con funciones reutilizables

Esta aplicación representa una aplicación típica de IBM i que se beneficiaría de las técnicas de modernización.

## Primeros pasos con Bob

Bob es tu asistente de codificación de IA en VS Code. Antes de sumergirnos en el laboratorio, asegurémonos de que sepas cómo interactuar con Bob de manera efectiva:

### Cómo chatear con Bob

1. **Inicia una conversación** - Haz clic en el icono de Bob en la barra lateral o usa el panel de chat
2. **Sé específico** - Proporciona un contexto claro sobre lo que estás intentando lograr
3. **Usa diferentes modos** - Bob tiene diferentes modos optimizados para tareas específicas:
   - 🏗️ **Modo Planificar (Plan Mode)** - Para planificar, diseñar y documentar
   - 💻 **Modo Codificar (Code Mode)** - Para escribir, modificar y refactorizar código
   - ❓ **Modo Preguntar (Ask Mode)** - Para explicaciones y preguntas
   - 🛠️ **Modo Avanzado (Advanced Mode)** - Para tareas complejas de codificación

[Enfocar en Bob](command:bob-walkthroughs.views.focusSidebar)  

Cambia el modo de Bob a **Modo Preguntar (Ask Mode)** haciendo clic en el selector de modo en el panel de Bob y eligiendo "❓ Ask Mode"

![Imagen](01-ask-mode.png)

y... [¡Di hola!](command:bob-walkthroughs.chat.startPrompt?%5B%22Hello%21%20How%20are%20you%3F%22%5D)

Observa que Bob no es un simple chatbot. Expone su razonamiento y entorno antes de responder a un saludo. Este comportamiento es lo que hace de Bob un asistente altamente capacitado, como lo demostrará este laboratorio.

## Estructura del laboratorio

Este laboratorio está dividido en varias secciones:

1. **Documentación del proyecto** - Comprensión de la aplicación existente
2. **Modernización de bases de datos** - Conversión de DDS a SQL DDL
3. **Modernización de código RPG** - Refactorización a RPG de formato libre
4. **Implementación de funciones** - Adición de nueva funcionalidad
5. **Generación de pruebas unitarias** - Creación de pruebas para las nuevas funciones
6. **Actualización de la documentación** - Documentación de todos los cambios

## Notas generales

Para comprender el comportamiento de Bob, concéntrate en leer y analizar su razonamiento. La supervisión humana es esencial para guiar a la IA y garantizar resultados exitosos.

Antes de ejecutar cualquier acción, Bob solicitará la aprobación de su plan. Este es el momento de revisar y ajustar el plan manualmente si es necesario. Existe una opción para autoaprobar las acciones de Bob:

![Imagen](01-auto-approve.png)

Por defecto, solo está seleccionado "View". Para este laboratorio, mantén esta configuración predeterminada.

## Posibles alucinaciones
Ten en cuenta que Bob puede generar código no válido en algunos casos, nombres de archivos no deseados o extensiones de archivo incorrectas, por lo que es importante contar siempre con un humano en el bucle para revisar cualquier contenido generado. Si notas errores comunes, intenta pedirle a Bob que los corrija o modifica tu prompt original para evitar tales inconvenientes. Si observas que comete constantemente el mismo error, intenta actualizar las pautas de comportamiento del modo que estés utilizando. Aprenderás a automatizar esto en la sección [Personalizar los modos de Bob](04-rpg-code-modernization_es.md#customize-bob-modes).