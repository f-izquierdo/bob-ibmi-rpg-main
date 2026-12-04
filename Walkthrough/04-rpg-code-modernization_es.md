# Modernización de código RPG

En esta sección, modernizaremos el código RPG convirtiéndolo de formato fijo a formato libre, mejorando los nombres de las variables y convirtiendo subrutinas en subprocedimientos. Estos cambios harán que el código sea más legible, mantenible y alineado con las prácticas de programación modernas.

## Comprensión de la evolución de RPG

RPG ha evolucionado significativamente a lo largo de los años:
- **RPG III** - Formato dependiente de columnas con capacidades limitadas
- **RPG IV** - Introducido en 1994 con capacidades ampliadas pero aún dependiente de columnas
- **RPG de formato libre (Free-format RPG)** - Sintaxis moderna que no depende de columnas, introducida gradualmente desde 2001
- **RPG totalmente libre (Fully free RPG)** - Capacidades completas de formato libre, incluyendo cálculos y declaraciones

El RPG de formato libre moderno ofrece muchas ventajas:
- Sintaxis más legible e intuitiva
- Sin restricciones por posiciones de columna
- Más fácil de aprender para desarrolladores familiarizados con otros lenguajes
- Mejor soporte para herramientas de desarrollo modernas

## Paso 1: Asegurarse de que el Modo Codificar (Code Mode) esté activo

Asegúrate de que Bob siga en Modo Codificar. Si no es así, cambia al Modo Codificar haciendo clic en el selector de modo y eligiendo "💻 Code"

![Imagen](04-code-mode.png)

## Paso 2: Solicitar la modernización de código RPG

Pidamos a Bob que modernice uno de nuestros programas RPG. Escribe la siguiente instrucción en el chat:

```text
refactor @country/qrpglesrc/CUS200.PGM.SQLRPGLE to fully free RPGLE
```
Es importante que escribas la instrucción directamente para que puedas ver las opciones que Bob te ofrece al escribir `@`:

![Imagen](04-at-option.png)

Bob analizará el código y proporcionará un plan para convertirlo a RPG de formato libre completo:

![Imagen](04-modernization-plan.png)

## Paso 3: Revisar la transformación

Una vez que Bob complete la transformación, revisa los cambios y observa cómo:

- Las declaraciones de formato fijo se han convertido a formato libre
- Las especificaciones de cálculo se han convertido a formato libre
- Las operaciones de archivos se han modernizado
- Las estructuras de control de flujo se han actualizado

Examinemos algunos ejemplos específicos de la transformación:

### Sentencias de declaración
- Declaraciones de formato fijo con columnas específicas para nombre, tipo, longitud, etc.
- Declaraciones de formato libre utilizando sentencias DCL-*

**Original (Formato fijo):**
```rpgle
     D indds           ds
     D  help                   1      1n
     D  exit                   3      3n
     D  prompt                 4      4n
     D  refresh                5      5n
     D  create                 6      6n
```

**Modernizado (Formato libre):**
```rpgle
**free

dcl-ds indds qualified;
  help ind pos(1);
  exit ind pos(3);
  prompt ind pos(4);
  refresh ind pos(5);
  create ind pos(6);
end-ds;
```

### Operaciones de cálculo
- Cálculos de formato fijo con códigos de operación en columnas específicas
- Cálculos de formato libre utilizando operadores y expresiones modernas

Nota: El código original ya utilizaba cálculos en formato libre dentro de una directiva `/free`, pero en el RPG tradicional de formato fijo, se habría visto así:

**Formato fijo tradicional (previo a RPG IV):**
```rpgle
C                     READ      CUSTOME2
C                     DOW       NOT %EOF(CUSTOME2) AND COUNT < 14
C                     ADD       1             RRN01
C                     ADD       1             COUNT
C                     WRITE     SFL01
C                     READ      CUSTOME2
C                     ENDDO
```

**Modernizado (Formato totalmente libre):**
```rpgle
**free

dcl-proc s01lod;
  s01rst();
  rrb01 = rrn01 + 1;
  opt01 = 0;
  count = 0;
  read custome2;
  dow not %eof(custome2) and count < 14;
    rrn01 += 1;
    count += 1;
    write sfl01;
    read custome2;
  enddo;
  indds.sflend = %eof(custome2);
  step01 = dsp;
  s01sav();
end-proc;
```

### Operaciones de archivos
- Operaciones de archivos en formato fijo con códigos de operación específicos
- Operaciones de archivos en formato libre con una sintaxis más clara

**Original (Formato fijo):**
```rpgle
     fcustome2  if   e           k disk    rename(fcust:fcust2)
     fcustome1  uf a e           k disk
     fcus200d   cf   e             workstn
     F                                     indds(indds)
     F                                     sfile(sfl01:rrn01)
     F                                     Infds(Info)
```

**Modernizado (Formato libre):**
```rpgle
**free

dcl-f custome2 if e keyed disk rename(fcust:fcust2);
dcl-f custome1 usage(*update) keyed disk;
dcl-f cus200d cf e workstn indds(indds) sfile(sfl01:rrn01) infds(info);
```

### Subrutinas a subprocedimientos

**Original (Subrutina):**
```rpgle
**free

begsr pnl01;
  select ;
  when step01 = prp ;
    exsr s01prp;
  when step01 = lod ;
    exsr s01lod;
  when step01 = dsp ;
    exsr s01dsp;
  when step01 = key ;
    exsr s01key;
  when step01 = chk ;
    exsr s01chk;
  when step01 = act ;
    exsr s01act ;
  endsl;
endsr;
```

**Modernizado (Subprocedimiento):**
```rpgle
**free

dcl-proc pnl01;
  select;
    when step01 = prp;
      s01prp();
    when step01 = lod;
      s01lod();
    when step01 = dsp;
      s01dsp();
    when step01 = key;
      s01key();
    when step01 = chk;
      s01chk();
    when step01 = act;
      s01act();
  endsl;
end-proc;
```

## Paso 4: Mejorar los nombres de variables

Ahora pidamos a Bob que mejore los nombres de las variables en el código:

```text
replace variable names for the file @country/qrpglesrc/CUS200.FREEF.SQLRPGLE with more meaningful ones, but keep them as short as possible while being explainable
```

Siéntete libre de usar a Bob para mejorar esta instrucción y enviarla.

## Paso 5: Revisar el renombrado de variables

Bob analizará todas las variables y solo considerará aquellas que puedan beneficiarse de un cambio:

![Imagen](04-variable-review.png)

Una vez que Bob complete el renombrado de las variables, revisa los cambios y observa cómo:

- Las abreviaturas crípticas se han reemplazado por nombres más descriptivos
- Los nombres ahora reflejan mejor su propósito y uso
- El código es más autodocumentado
- Se ha mantenido el equilibrio entre brevedad y claridad

![Imagen](04-variable-review-applied.png)

## Paso 6: (Opcional) Convertir subrutinas a subprocedimientos

A veces Bob no convertirá las subrutinas a subprocedimientos en el Paso 2, ya que no se le pide explícitamente que lo haga. Si este es el caso, intenta modernizar el código solicitando convertir las subrutinas a subprocedimientos y permitiendo que Bob adapte todo el código a ello.

[Convertir subrutinas](command:bob-walkthroughs.chat.startPrompt?%5B%22convert%20subroutines%20to%20subprocedures%20and%20use%20parameters%20where%20possible%22%5D)

Bob analizará el código y convertirá las subrutinas en subprocedimientos adecuados con parámetros.

## Paso 7: Documentar subprocedimientos

Por último, vamos a crear la documentación para el subprocedimiento [s02chk](command:bob-walkthroughs.openDocument?%5B%22country%2Fqrpglesrc%2FCUS200.FREE.SQLRPGLE%22%2C%22330-358%22%5D).

Pregunta a Bob lo siguiente:

```text
Create the subprocedure documentation for the s02chk subprocedure, in file @country/qrpglesrc/CUS200.FREE.SQLRPGLE. Add the changes in the file documentation.
```
**Nota**: si estás utilizando el mismo chat para todo el laboratorio, no necesitas especificar el archivo cada vez que preguntes algo que hace referencia al mismo archivo, Bob lo deducirá de la conversación.

Observa el nivel de explicación de la documentación del subprocedimiento:

```rpgle
**free

//==============================================================================
// Comprobar la validez de los datos del cliente
//==============================================================================
// Propósito: Valida los datos del cliente antes de guardarlos en la base de datos
//
// Reglas de validación:
// 1. El código de país debe existir en la tabla de países
// 2. El nombre del cliente no puede estar en blanco
// 3. El número de teléfono no puede estar en blanco y debe contener solo dígitos
// 4. La combinación de nombre de cliente + teléfono debe ser única en la base de datos
//
// Entrada:
//   - cucoun - Código de país
//   - custnm - Nombre del cliente
//   - cuphone - Número de teléfono del cliente
//   - mode - Modo de operación (CRT o UPD)
//
// Efectos secundarios:
//   - Activa indicadores de error si la validación falla
//   - Establece panel2Step en 'dsp' si falla alguna validación, de lo contrario en 'act'
//   - Elimina espacios en blanco del número de teléfono
//   - Establece errData con el nombre de cliente + teléfono si se encuentra un duplicado
//
// Dependencias:
//   - Función ExistCountry() del programa de servicio de países
//   - Tabla CUSTOMER para la comprobación de duplicados
//==============================================================================
dcl-proc s02chk;
```

Además, los cambios se documentan en la documentación a nivel de archivo, tal como los ejecutó `Bob`:

```rpgle
**free

//==============================================================================
// Autor:      VTAQUIN    16/12/2016 10:10  01.02.02
// Modifs:      04 BOB      25/09/2025 15:48  01.02.13    00/
//                =====> Nombres de variables refactorizados para mayor claridad =====
//              03 VTAQUIN    20/05/2020 10:50  01.02.12    00/
//              02 VTAQUIN    20/05/2020 00:00  01.02.10    00/
//              01 VTAQUIN    16/01/2017 11:39  01.02.04    00/
//              02 VTAQUIN    16/12/2016 10:10  01.02.02    00/
//                =====> Tipo RPGLE cambiado a SQLRPGLE =====
//              01 VTAQUIN    03/11/2016 17:19  01.01.00    00/
//==============================================================================
```

### Personalizar los modos de Bob
En la práctica, este tipo de instrucciones se pueden integrar en uno de los modos de Bob. Para este ejemplo, puedes modificar el modo `Code` para agregar esta instrucción de modo que no tengas que especificarla cada vez que Bob realice un cambio en el código:

![Imagen](04-custom-instruction.png)

## Beneficios de la modernización de código RPG

Esta modernización aporta varios beneficios:

- **Legibilidad mejorada** - El código es más fácil de entender y mantener
- **Mejor organización** - Código modular con interfaces claras
- **Mantenibilidad mejorada** - Más fácil de modificar y ampliar
- **Depuración más sencilla** - Una estructura más clara facilita la identificación de problemas
- **Transferibilidad de habilidades** - El RPG moderno es más similar a otros lenguajes
- **Protección para el futuro** - Alineación con la dirección de IBM para RPG

## Qué hemos aprendido

En esta sección, hemos visto cómo Bob puede:
- Convertir RPG de formato fijo a formato libre
- Mejorar los nombres de variables para una mejor legibilidad
- Transformar subrutinas en subprocedimientos adecuados
- Mejorar la modularidad y reutilización del código
- Mantener la funcionalidad mientras se moderniza la estructura
