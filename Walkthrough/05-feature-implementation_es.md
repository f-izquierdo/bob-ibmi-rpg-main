# Implementación de funciones RPG

En esta sección, implementaremos una nueva característica para mejorar nuestra aplicación: validación y enriquecimiento de datos de países. Esta función agregará validación para códigos de país ISO, formateará números de teléfono según los códigos de país y validará direcciones de correo electrónico.

## Comprensión de la necesidad

La validación y el enriquecimiento de datos son fundamentales para garantizar la calidad de los datos y proporcionar una mejor experiencia al usuario. Para nuestra aplicación de gestión de países, podemos mejorarla de la siguiente manera:

- Validar los códigos de país ISO con estándares internacionales
- Formatear los números de teléfono según patrones específicos de cada país
- Validar las direcciones de correo electrónico para asegurar que siguen el formato correcto

Estas mejoras incrementarán la calidad de los datos y la experiencia del usuario sin requerir cambios importantes en la estructura de la aplicación.

## Paso 1: Asegurarse de que el Modo Codificar (Code Mode) esté activo

Asegúrate de que Bob siga en Modo Codificar. Si no es así, cambia al Modo Codificar haciendo clic en el selector de modo y eligiendo "💻 Code"

![Imagen](04-code-mode.png)

## Paso 2: Solicitar la implementación de la función

Pidamos a Bob que implemente nuestra nueva característica:

```text
Add a new feature to validate and enrich country data in the application. Specifically:
   - Add validation for ISO country codes to ensure they match international standards
   - Create a new subprocedure to format phone numbers based on country codes
   - Add a function to validate email addresses
Do not create tests, that will be done later on
```

Bob analizará la solicitud y proporcionará un plan para implementar estas características.

## Paso 3: Revisar el plan de implementación de Bob

Bob propondrá un plan que probablemente incluirá:

- Creación de un nuevo programa de servicio para las funciones de validación
- Adición de la validación ISO al manejo de códigos de país existente
- Implementación del formateo de números de teléfono basado en los estándares del país
- Adición de la funcionalidad de validación de correo electrónico

Revisa este plan cuidadosamente para comprender el enfoque de Bob.

![Imagen](05-feature-plan.png)

## Paso 4: Revisar la implementación de la validación ISO

Deberías ver un archivo similar bajo `qrpglesrc`:

![Imagen](05-couval.png)

Revisa el código y observa un sistema integral de validación de países ISO:

- Se ha creado una estructura de datos con los códigos de país ISO e información relacionada
- Se han implementado funciones de validación que verifican los datos contra esta tabla
- Se ha agregado la recuperación de información detallada del país

Aquí está la implementación de la validación de países ISO:

```rpgle
**free

// Tabla de validación de códigos de país ISO
dcl-ds iso_country_codes qualified dim(250) ctdata;
  country_code char(2);
  country_name varchar(50);
  iso3_code char(3);
  phone_code varchar(5);
  phone_format varchar(20);
end-ds;

// IsValidIsoCountry - Valida si un código de país es un código ISO válido
dcl-proc IsValidIsoCountry export;
  dcl-pi *n ind;
    p_country_code char(2) const;
  end-pi;
  
  dcl-s i int(10);
  dcl-s found ind inz(*off);
  
  // Convertir a mayúsculas para la comparación
  dcl-s country_code char(2);
  country_code = %xlate(%lower:%upper:p_country_code);
  
  // Buscar el código de país en la tabla ISO
  for i = 1 to iso_country_count;
    if iso_country_codes(i).country_code = country_code;
      found = *on;
      leave;
    endif;
  endfor;
  
  return found;
end-proc;
```

La implementación incluye una tabla de códigos de país ISO cargada mediante la palabra clave CTDATA, que es una característica elegante de RPG para incluir datos directamente en el código fuente:

```rpgle
**free

**CTDATA iso_country_codes
US United States                                  USA 1     (###) ###-####
CA Canada                                         CAN 1     (###) ###-####
MX Mexico                                         MEX 52    ## #### ####
GB United Kingdom                                 GBR 44    #### ######
FR France                                         FRA 33    # ## ## ## ##
```

## Paso 5: Revisar la implementación del formato de teléfono

La función de formateo de teléfono demuestra la capacidad de Bob para implementar manipulaciones de cadenas complejas en RPG. La implementación:

- Utiliza patrones de formato específicos de cada país
- Maneja diferentes formatos de números de teléfono internacionales
- Agrega códigos de llamada de país automáticamente

Aquí está la implementación del formateo de números de teléfono:

```rpgle
**free

dcl-proc FormatPhoneNumber export;
  dcl-pi *n varchar(30);
    p_country_code char(2) const;
    p_phone_number varchar(20) const;
  end-pi;
  
  dcl-ds country_info likeds(GetIsoCountryInfo(p_country_code));
  dcl-s formatted_number varchar(30);
  dcl-s digits varchar(20);
  
  // Si no se encuentra el país, devuelve el número original
  if not country_info.valid;
    return p_phone_number;
  endif;
  
  // Extraer solo dígitos del número de teléfono
  digits = '';
  for i = 1 to %len(%trimr(p_phone_number));
    if %subst(p_phone_number:i:1) >= '0' and %subst(p_phone_number:i:1) <= '9';
      digits += %subst(p_phone_number:i:1);
    endif;
  endfor;
  
  // Aplicar el formato
  formatted_number = '';
  format_pos = 1;
  digit_pos = 1;
  
  for i = 1 to %len(%trimr(country_info.phone_format));
    if %subst(country_info.phone_format:i:1) = '#';
      if digit_pos <= %len(digits);
        formatted_number += %subst(digits:digit_pos:1);
        digit_pos += 1;
      endif;
    else;
      formatted_number += %subst(country_info.phone_format:i:1);
    endif;
  endfor;
  
  // Agregar el prefijo del código de país
  formatted_number = '+' + %trimr(country_info.phone_code) + ' ' + formatted_number;
  
  return formatted_number;
end-proc;
```

Esta función utiliza un enfoque basado en plantillas donde los caracteres '#' en la cadena de formato se reemplazan por dígitos reales del número de teléfono, creando números de teléfono internacionales formateados correctamente.

## Paso 6: Revisar la implementación de la validación de correo electrónico

La función de validación de correo electrónico demuestra capacidades modernas de manejo de cadenas en RPG:

- Validación exhaustiva del formato de correo electrónico
- Comprobación de caracteres válidos en las partes local y de dominio
- Validación de la estructura del dominio

Aquí está la implementación de la validación de correo electrónico:

```rpgle
**free

dcl-proc IsValidEmail export;
  dcl-pi *n ind;
    p_email varchar(100) const;
  end-pi;
  
  dcl-s email varchar(100);
  dcl-s at_pos int(10);
  dcl-s dot_pos int(10);
  dcl-s local_part varchar(64);
  dcl-s domain_part varchar(255);
  
  // Eliminar espacios del correo electrónico
  email = %trimr(p_email);
  
  // Buscar el símbolo @
  at_pos = %scan('@':email);
  if at_pos <= 1 or at_pos = %len(email);
    return *off;
  endif;
  
  // Extraer la parte local y la parte del dominio
  local_part = %subst(email:1:at_pos-1);
  domain_part = %subst(email:at_pos+1);
  
  // Comprobar si hay un punto en la parte del dominio
  dot_pos = %scan('.':domain_part);
  if dot_pos <= 1 or dot_pos = %len(domain_part);
    return *off;
  endif;
  
  // Comprobar caracteres no válidos en la parte local
  if %check('ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz' +
            '0123456789!#$%&''*+-/=?^_`{|}~.':local_part) > 0;
    return *off;
  endif;
  
  return *on;
end-proc;
```

Esta función utiliza funciones integradas de RPG como `%scan`, `%subst` y `%check` para realizar una validación sofisticada de cadenas, mostrando cómo el RPG moderno puede manejar tareas complejas de procesamiento de texto.

## Paso 7: Revisar la integración

La integración de estas nuevas características en la aplicación existente muestra la capacidad de Bob para mejorar el código heredado sin alterar su estructura:

- Se agregaron llamadas de validación en los lugares apropiados
- Se mejoró la estructura de datos con nuevos indicadores de error
- Se agregó documentación para explicar las reglas de validación

En lugar de sobrescribir el archivo existente, Bob puede generar uno separado. En este caso:

![Imagen](05-integration.png)

Bob no siempre sigue las convenciones de nomenclatura estándar. Aquí produjo un nombre legible y reconocible, pero no uno que se use típicamente en la práctica. Ajusta los nombres de archivo según sea necesario o define la convención de nomenclatura directamente en la instrucción.

Así es como se integran las nuevas características en el procedimiento de validación del cliente:

```rpgle
**free

dcl-proc s02chk;
  panel2Step = act;
  
  // Validar el código de país utilizando la nueva validación ISO
  if not IsValidIsoCountry(cucoun);
    indds.errCountry = *on;
    panel2Step = dsp;
  endif;
  
  // Validar el nombre del cliente
  if custnm = *blanks;
    indds.errName = *on;
    panel2Step = dsp;
  endif;
  
  // Validar el número de teléfono
  if cuphone = *blanks;
    indds.errPhone = *on;
    panel2Step = dsp;
  else;
    cuphone = %trim(cuphone);
    if %check('0123456789':%trim(cuphone)) > 0;
      indds.errPhoneNum = *on;
      panel2Step = dsp;
    else;
      // Formatear el número de teléfono según el formato del país
      formattedPhone = FormatPhoneNumber(cucoun: cuphone);
    endif;
  endif;
  
  // Validar correo electrónico si se proporciona
  if cuemail <> *blanks and not IsValidEmail(%trim(cuemail));
    indds.ErrEmail = *on;
    panel2Step = dsp;
  endif;
end-proc;
```

La integración también incluye documentación detallada que explica las reglas de validación y las dependencias:

```rpgle
**free

//==============================================================================
// Comprobar la validez de los datos del cliente
//==============================================================================
// Propósito: Valida los datos del cliente antes de guardarlos en la base de datos
//
// Reglas de validación:
// 1. El código de país debe ser un código de país ISO válido
// 2. El nombre del cliente no puede estar en blanco
// 3. El número de teléfono no puede estar en blanco y debe contener solo dígitos
// 4. La dirección de correo electrónico debe ser válida si se proporciona
// 5. La combinación de nombre de cliente + teléfono debe ser única en la base de datos
//
// Dependencias:
// - Función IsValidIsoCountry() del programa de servicio de países
// - Función IsValidEmail() del programa de servicio de países
// - Función FormatPhoneNumber() del programa de servicio de países
//==============================================================================
```

Esta documentación detallada ayuda a los futuros desarrolladores a comprender la lógica de validación y sus dependencias.

## Beneficios de la nueva función

Esta nueva característica aporta varios beneficios:

- **Calidad de datos mejorada** - La validación garantiza que los datos cumplan con los estándares.
- **Mejor experiencia de usuario** - Los números de teléfono formateados son más fáciles de leer.
- **Integridad de datos mejorada** - La validación evita la entrada de datos no válidos.
- **Funcionalidad moderna** - Validación avanzada integrada en una aplicación heredada.

## Qué hemos aprendido

En esta sección, hemos visto cómo Bob puede:
- Analizar requisitos para nuevas características
- Crear nuevos programas de servicio con funciones especializadas
- Implementar la lógica de validación y formato
- Integrar nuevas funciones en las aplicaciones existentes
- Mantener la compatibilidad hacia atrás al tiempo que agrega nuevas funciones
