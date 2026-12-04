# Modernización de base de datos

En esta sección, modernizaremos la capa de base de datos de nuestra aplicación convirtiéndola de DDS tradicionales (Especificaciones de Descripción de Datos) a SQL DDL moderno (Lenguaje de Definición de Datos). Este es un paso crítico en la modernización de las aplicaciones IBM i.

## Comprensión del desafío

Muchas aplicaciones de IBM i se construyeron utilizando DDS para definir archivos de base de datos:
- Archivos físicos (PF) para almacenar datos
- Archivos lógicos (LF) para proporcionar rutas de acceso alternativas

En cambio, las aplicaciones modernas se benefician del uso de SQL DDL:
- Mejor integración con estándares de la industria
- Funcionalidad y rendimiento mejorados
- Mantenibilidad y legibilidad mejoradas
- Integración más sencilla con herramientas y aplicaciones modernas

## Paso 1: Cambiar al Modo Codificar (Code Mode)

Para esta tarea, utilizaremos el Modo Codificar de Bob, que está optimizado para escribir y modificar código.

Haz clic en el selector de modo en el panel de Bob y elige "💻 Code"

![Imagen](03-code-mode.png)

## Paso 2: Solicitar la modernización de la base de datos

Pidamos a Bob que modernice nuestra capa de base de datos. Esta tarea puede requerir una instrucción (prompt) bien redactada, así que veamos qué puede hacer Bob por nosotros.
Comienza redactando la solicitud (no la envíes todavía, solo escríbela):

```text
Modernize the database layer to use SQL and SQL access using DDL instead of DDS
```

Luego, pide a Bob que perfeccione la instrucción con su comprensión del proyecto haciendo clic en **Enhance prompt with additional context** (Mejorar prompt con contexto adicional):

![Imagen](03-improve-prompt.png)

Revisa la instrucción sugerida y ajústala según sea necesario. Dado que un LLM genera la mejora, cada usuario recibirá una variación única, pero la idea central seguirá siendo consistente. Por ejemplo, la instrucción resultante en este caso fue:

```text
Refactor the database layer to implement a robust SQL architecture, using DDL instead of DDS and embedded SQL access instead of record level access, while ensuring backward compatibility with existing application interfaces
```

Usa esta instrucción, la sugerencia de Bob o tu propia versión modificada. Una vez finalizada, envíala a Bob para comenzar a planificar la modernización de la base de datos.

## Paso 3: Revisar y aprobar el plan de modernización de Bob

Bob analizará la base de código y proporcionará un plan para modernizar la capa de base de datos. Este plan debe incluir:

- Análisis de la estructura actual de la base de datos
- Conversión de archivos DDS (COUNTRY.PF, COUNTR1.LF) a SQL DDL
- Actualización del acceso a nivel de registro para usar sentencias SQL
- Comprobación de la compatibilidad hacia atrás con las interfaces existentes

Entre otras tareas..., revisa este plan cuidadosamente para comprender el enfoque de Bob y apruébalo.  
Bob puede pedirte que apruebes otras acciones, como ejecutar comandos. Esto ayudará a Bob a interactuar con la estructura de tu proyecto, por ejemplo, creando directorios.

## Paso 4: Revisar la implementación de SQL DDL

Deberías ver una nueva carpeta `qsqlsrc` con el nuevo archivo Country DDL:

![Imagen](03-country-ddl.png)

Una vez que Bob genere el archivo SQL DDL, revísalo cuidadosamente y observa las diferencias clave entre DDS y SQL DDL:

### Definiciones de columnas y tipos de datos
- DDS utiliza referencias de campo y tipos de datos específicos de IBM i
- SQL DDL utiliza tipos de datos SQL estándar y definiciones de columna explícitas

### Restricciones y claves
- DDS define las claves por separado
- SQL DDL integra restricciones como PRIMARY KEY directamente en la definición de la tabla

### Comentarios
- DDS utiliza formatos de comentario especiales
- SQL DDL tiene una sintaxis de comentario estándar

Deberías ver un resultado similar a este:

```sql
-- SQL DDL para la tabla COUNTRY
-- Reemplaza el archivo COUNTRY.PF basado en DDS

-- Eliminar tabla si existe
DROP TABLE IF EXISTS COUNTRY;

-- Crear la tabla COUNTRY
CREATE TABLE COUNTRY (
    COID CHAR(2) NOT NULL,
    COUNTR VARCHAR(30) NOT NULL,
    COISO CHAR(3) NOT NULL,
    PRIMARY KEY (COID)
) 
RCDFMT FCOUN
LABEL ON TABLE IS 'Country file'
LABEL ON COLUMN COID IS 'Country Code'
LABEL ON COLUMN COUNTR IS 'Country Name'
LABEL ON COLUMN COISO IS 'ISO-3 Country Code';

-- Añadir encabezados de columna
LABEL ON COLUMN COUNTRY (
    COID TEXT IS 'CO ID',
    COUNTR TEXT IS 'COUNTRY NAME',
    COISO TEXT IS 'ISO'
);

-- Crear un índice en COUNTR para soportar la funcionalidad del archivo lógico
CREATE INDEX COUNTRY_NAME_IDX ON COUNTRY (COUNTR);

-- Comentarios
COMMENT ON TABLE COUNTRY IS 'Country reference table';
COMMENT ON COUNTRY (
    COID IS 'ISO-2 country code',
    COUNTR IS 'Full country name',
    COISO IS 'ISO-3 country code'
);

-- Hecho con Bob
```

## Paso 5: Revisar la implementación de la vista SQL

Deberías ver el archivo de la vista dentro de la misma carpeta `qsqlsrc`:

![Imagen](03-country-view.png)

Revísalo y observa cómo:

- Las vistas SQL reemplazan a los archivos lógicos para proporcionar rutas de acceso alternativas
- Las vistas pueden ser más flexibles que los archivos lógicos
- Las vistas se integran mejor con las herramientas y aplicaciones de SQL estándar

Deberías ver un resultado similar a este:

```sql
-- Vista SQL para el archivo lógico COUNTR1
-- Reemplaza el archivo COUNTR1.LF basado en DDS

-- Eliminar vista si existe
DROP VIEW IF EXISTS COUNTR1;

-- Crear la vista COUNTR1
-- Esta vista proporciona la misma funcionalidad que el archivo lógico COUNTR1
-- que permite acceder a los registros de países por nombre de país
CREATE VIEW COUNTR1 
AS SELECT 
    COID,
    COUNTR,
    COISO
FROM COUNTRY
ORDER BY COUNTR;

-- Establecer el nombre del formato de registro para que coincida con el archivo lógico original
LABEL ON TABLE COUNTR1 IS 'Country file by name';

-- Añadir nombre de formato de registro
ALTER VIEW COUNTR1 ADD RCDFMT FCOUN;

-- Comentarios
COMMENT ON TABLE COUNTR1 IS 'View of countries ordered by name';

-- Hecho con Bob
```

## Paso 6: Revisar los programas RPG actualizados para usar acceso SQL

Deberías ver creados los siguientes tres archivos, bajo `qrpglesrc` y `qilesrvsrc`:

![Imagen](03-sqlrpgle.png)

Revisa los cambios que Bob realizó en los programas RPG y observa:

### Nueva extensión de archivo
- Para permitir código SQL en RPG, los programas ahora están bajo la extensión `sqlrpgle`.
- Se ha creado un programa de servicio SQL que reemplaza al programa de servicio original `FCOUNTRY`.

### Legibilidad del código mejorada
- Las sentencias SQL suelen ser más autoexplicativas que el acceso a nivel de registro
- La intención de las operaciones de base de datos es más clara

### Consideraciones de rendimiento
- SQL puede aprovechar el motor de consultas SQL (SQE) para un mejor rendimiento
- Las operaciones de conjunto a la vez (set-at-a-time) pueden ser más eficientes que el procesamiento registro por registro

### Mejoras en el manejo de errores
- SQL proporciona mecanismos más robustos para el manejo de errores
- SQLSTATE y SQLCODE proporcionan información estandarizada de errores

En lugar de abrir, encadenar (CHAIN) y cerrar manualmente archivos físicos, el nuevo enfoque utiliza SQL `SELECT` para obtener datos directamente y elimina la necesidad de una gestión explícita de archivos.  

A continuación se muestran los fragmentos clave que ilustran la diferencia. Código RPG antiguo:

```rpgle
    /free
        if not %open(COUNTRY);
          open COUNTRY;
        endif;
         if P_COID <> COID;
           K_COID =  P_COID;
           clear *all FCOUN;
           chain kf COUNTRY;
         endif;
    /end-free
```

Nuevo código SQL RPG:

```rpgle
**free

        if P_COID <> K_COID;
            K_COID = P_COID;
            
            // Usar SQL embebido para recuperar datos del país
            exec sql 
               SELECT COUNTR, COISO
               INTO :COUNTR, :COISO
               FROM COUNTRY
               WHERE COID = :P_COID;
               
            // Comprobar si se encontró el registro
            if SQLCODE = '00000' or SQLCODE = '01000';
               Found = *ON;
            endif;
         endif;
```

## Paso 7: Revisar la prueba de compatibilidad hacia atrás

Bob ha creado un programa de prueba (TESTCOU.SQLRPGLE) y un script de datos de ejemplo (COUNTRY_DATA.sql) para verificar que la implementación SQL mantiene la compatibilidad hacia atrás con las interfaces existentes:

![Imagen](03-test-compatibility.png)

El programa de prueba (TESTCOU.SQLRPGLE) incluye:

- **Pruebas exhaustivas**: Prueba todas las funciones de países con códigos de país tanto existentes como inexistentes
- **Verificación de funciones**: Valida que GetCountryName, GetCountryIso3 y ExistCountry funcionen correctamente
- **Pruebas de selección**: Prueba la interfaz de selección de países
- **Visualización clara de resultados**: Muestra indicadores de éxito/error para cada prueba

Secciones clave del programa de prueba:

```rpgle
**free

// Probar con un país existente
TestCountry('US');
          
// Probar con un país inexistente
TestCountry('ZZ');
          
// Probar la selección de países
TestSelection('CA');
```

El script de datos de ejemplo (COUNTRY_DATA.sql) proporciona:

- **Configuración de datos limpia**: Elimina los datos existentes antes de insertar nuevos registros
- **Datos de ejemplo exhaustivos**: Inserta 20 países comunes con sus códigos ISO
- **Consultas de verificación**: Incluye consultas para verificar que los datos se insertaron correctamente

```sql
-- Insertar datos de muestra de países
INSERT INTO COUNTRY (COID, COUNTR, COISO) VALUES
('US', 'United States', 'USA'),
('CA', 'Canada', 'CAN'),
('MX', 'Mexico', 'MEX'),
...
```

Este enfoque de prueba garantiza que la implementación SQL modernizada funcione exactamente igual que la implementación original basada en DDS, lo que permite una transición sin problemas.

## Paso 8: Revisar la guía de modernización

Bob ha creado una guía de implementación detallada (DEPLOY_SQL.md) que describe los pasos para implementar la arquitectura de base de datos basada en SQL.

![Imagen](03-deployment-guide.png)

La guía incluye:

- **Instrucciones paso a paso**: Comandos claros para crear tablas, vistas y compilar módulos
- **Plan de reversión**: Instrucciones para volver a la implementación original basada en DDS si es necesario
- **Pasos de verificación**: Métodos para verificar que la implementación funciona correctamente

Secciones clave de la guía de implementación:

1. **Crear tablas y vistas SQL**:
   ```sql
   RUNSQLSTM SRCFILE(QSQLSRC) SRCMBR(COUNTRY_DDL)
   RUNSQLSTM SRCFILE(QSQLSRC) SRCMBR(COUNTR1_VIEW)
   RUNSQLSTM SRCFILE(QSQLSRC) SRCMBR(COUNTRY_DATA)
   ```

2. **Compilar módulos basados en SQL**:
   ```
   CRTSQLRPGI OBJ(COU300) SRCFILE(QRPGLESRC) SRCMBR(COU300.SQLRPGLE)
   CRTSQLRPGI OBJ(COU301) SRCFILE(QRPGLESRC) SRCMBR(COU301.SQLRPGLE)
   ```

3. **Crear el programa de servicio basado en SQL**:
   ```
   CRTSRVPGM SRVPGM(FCOUNTRY) MODULE(COU300 COU301) EXPORT(*SRCFILE) SRCFILE(QILESRVSRC) SRCMBR(FCOUNTRY.SQLSRVPGM)
   ```

Esta guía proporciona una hoja de ruta clara para implementar la modernización de la base de datos en un entorno de producción, garantizando una transición fluida de DDS a SQL.

## Paso 9: Revisar la documentación actualizada

Bob ha actualizado automáticamente el archivo README.md principal para reflejar los cambios de modernización de la base de datos, proporcionando una documentación detallada de la nueva arquitectura.

Las actualizaciones clave de la documentación incluyen:

- **Diagrama de arquitectura actualizado**: Muestra los nuevos componentes basados en SQL y sus relaciones
- **Tablas y vistas SQL**: Documenta la nueva estructura de base de datos basada en SQL DDL
- **Módulos basados en SQL**: Describe los módulos actualizados que utilizan SQL embebido
- **Sección de modernización de base de datos**: Explica el enfoque de modernización y sus beneficios
- **Referencia de implementación**: Enlaces a la guía detallada de implementación

El diagrama de arquitectura actualizado muestra claramente la transición de DDS a SQL:

```mermaid
graph TD
    %% Archivos de base de datos
    SAMREF["SAMREF.PF<br>(Archivo de referencia)"]
    COUNTRY["Tabla COUNTRY<br>(SQL DDL)"]
    COUNTR1["Vista COUNTR1<br>(Vista SQL)"]
    
    %% Programas de servicio y módulos
    COU300["COU300.SQLRPGLE<br>(Funciones de países)"]
    COU301["COU301.SQLRPGLE<br>(Selección de países)"]
    FCOUNTRY["FCOUNTRY.SQLSRVPGM<br>(Prog. servicio de países)"]
    ...
```

La documentación refleja ahora con precisión el estado modernizado de la aplicación, lo que facilita a los desarrolladores la comprensión de la nueva arquitectura basada en SQL, al tiempo que resalta los beneficios de la modernización.

## Beneficios de la modernización de la base de datos

Esta modernización aporta varios beneficios:

- **Mejor integración** con herramientas y estándares modernos
- **Rendimiento mejorado** mediante la optimización de SQL
- **Mantenibilidad y legibilidad mejoradas**
- **Integración más sencilla** con aplicaciones web y móviles
- **Protección para el futuro** de tu aplicación

## Qué hemos aprendido

En esta sección, hemos visto cómo Bob puede:
- Analizar definiciones de bases de datos DDS existentes
- Convertirlas a SQL DDL moderno
- Transformar archivos lógicos en vistas SQL
- Actualizar el código RPG para usar acceso SQL
- Mantener la compatibilidad hacia atrás con las interfaces existentes
