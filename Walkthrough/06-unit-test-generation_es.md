# Generación de pruebas unitarias RPG

En esta sección, crearemos pruebas unitarias para las funciones de validación y enriquecimiento de datos de países que implementamos en la sección anterior. Las pruebas unitarias son una práctica crítica para garantizar la calidad y confiabilidad del código, incluso en entornos tradicionales de RPG.

## Comprensión de las pruebas unitarias en RPG

Tradicionalmente, las pruebas unitarias en RPG han sido un desafío, pero las herramientas modernas como RPGUnit hacen posible aplicar prácticas de desarrollo guiado por pruebas (TDD) al código RPG. Los beneficios incluyen:

- Verificar que el código funcione de la manera esperada
- Documentar el comportamiento esperado
- Hacer que sea más seguro refactorizar o modificar el código
- Detectar regresiones de forma temprana
- Mejorar la calidad general del código

## Paso 1: Asegurarse de que el Modo Codificar (Code Mode) esté activo

Asegúrate de que Bob siga en Modo Codificar. Si no es así, cambia al Modo Codificar haciendo clic en el selector de modo y eligiendo "💻 Code"

![Imagen](04-code-mode.png)

## Paso 2: Solicitar la generación de pruebas unitarias

Pidamos a Bob que genere pruebas unitarias para nuestras nuevas funciones de validación y formateo. Utiliza la siguiente instrucción dentro de la misma conversación de la tarea anterior:

```text
Generate unit test cases using the RPGUnit Framework code for the country data validation and enrichment functions we just implemented. Include test code for ISO country code validation, phone number formatting, and email validation. We won’t be executing these tests, but we want to see how you would structure them.
```

Bob analizará las funciones de validación y formato y generará las pruebas unitarias adecuadas.

![Imagen](06-test-plan.png)

## Paso 3: Revisar la estructura de las pruebas

Una vez que Bob genere el código de prueba, revisa su estructura general y observa:

- Cómo se organizan las pruebas en módulos
- La configuración de los datos de prueba y entornos (fixtures)
- Las aserciones (assertions) utilizadas para verificar el comportamiento esperado
- Los comentarios que explican el enfoque de las pruebas

La estructura resultante en nuestro caso es:

![Imagen](06-test-structure.png)

**Nota**: Observa la extensión del archivo, en nuestro caso es `.RPGUNIT`, la cual no existe realmente. Este es un escenario típico de "alucinación del modelo", por lo que es importante mantener siempre a un humano en el bucle. Si esto ocurre, pídele a Bob que renombre las extensiones de los archivos.

## Paso 4: Examinar las pruebas de validación ISO

Observa cómo Bob ha:
- Creado pruebas para códigos de país tanto válidos como no válidos
- Incluido pruebas para casos límite, como la sensibilidad a mayúsculas y minúsculas
- Agregado pruebas para la función de recuperación de información de países
- Utilizado mensajes de aserción claros que explican el comportamiento esperado

Aquí tienes un ejemplo de las pruebas de validación ISO:

```rpgle
**FREE

dcl-proc test_valid_country_codes export;
  // Probar con códigos de país válidos conocidos
  assert(IsValidIsoCountry('US') : 'US debería ser un código de país válido');
  assert(IsValidIsoCountry('CA') : 'CA debería ser un código de país válido');
  assert(IsValidIsoCountry('MX') : 'MX debería ser un código de país válido');
  assert(IsValidIsoCountry('GB') : 'GB debería ser un código de país válido');
  assert(IsValidIsoCountry('JP') : 'JP debería ser un código de país válido');
  
  // Probar la insensibilidad a mayúsculas y minúsculas
  assert(IsValidIsoCountry('us') : 'us (minúsculas) debería ser un código de país válido');
  assert(IsValidIsoCountry('Ca') : 'Ca (combinación) debería ser un código de país válido');
end-proc;
```

## Paso 5: Examinar las pruebas de formato de teléfono

Observa cómo Bob ha:
- Creado pruebas para formatos de números de teléfono de EE. UU. e internacionales
- Incluido pruebas para diferentes formatos de entrada (con guiones, espacios, etc.)
- Agregado pruebas para casos límite, como códigos de país no válidos
- Probado la sensibilidad a mayúsculas y minúsculas en los códigos de país
- Verificado el manejo de números de teléfono con diferentes longitudes

Aquí tienes un ejemplo de las pruebas de formato de teléfono:

```rpgle
**FREE

dcl-proc test_us_phone_formatting export;
  // Probar con varios formatos de números de teléfono de EE. UU.
  assert(FormatPhoneNumber('US': '1234567890') = '+1 (123) 456-7890' :
         'Un número de EE. UU. de 10 dígitos debería formatearse correctamente');
         
  assert(FormatPhoneNumber('US': '123-456-7890') = '+1 (123) 456-7890' :
         'Un número de EE. UU. con guiones debería formatearse correctamente');
         
  assert(FormatPhoneNumber('US': '(123) 456-7890') = '+1 (123) 456-7890' :
         'Un número de EE. UU. con paréntesis debería formatearse correctamente');
         
  assert(FormatPhoneNumber('US': '123 456 7890') = '+1 (123) 456-7890' :
         'Un número de EE. UU. con espacios debería formatearse correctamente');
end-proc;
```

## Paso 6: Examinar las pruebas de validación de correo electrónico

Por último, veamos las pruebas para la función de validación de correo electrónico:

- Se crearon pruebas para varios formatos de correo electrónico válidos
- Se incluyeron pruebas para formatos de correo electrónico no válidos
- Se agregaron pruebas para límites de longitud del correo electrónico
- Se probó el manejo de caracteres especiales
- Se verificó el manejo de espacios en blanco
- Se incluyeron pruebas para reglas específicas del dominio

Aquí tienes un ejemplo de las pruebas de validación de correo electrónico:

```rpgle
**FREE

dcl-proc test_valid_emails export;
  // Probar con formatos de correo electrónico estándar
  assert(IsValidEmail('user@example.com') :
         'Un correo electrónico estándar debería ser válido');
         
  assert(IsValidEmail('first.last@example.com') :
         'Un correo electrónico con un punto en la parte local debería ser válido');
         
  assert(IsValidEmail('user+tag@example.com') :
         'Un correo electrónico con un símbolo de suma en la parte local debería ser válido');
         
  assert(IsValidEmail('user-name@example.co.uk') :
         'Un correo electrónico con guion y subdominio debería ser válido');
end-proc;
```

## Paso 7: Revisar la organización de las pruebas

Bob ha creado un conjunto de pruebas principal (test suite) que ejecuta cada uno de los casos de prueba individuales:

```rpgle
**FREE

// Procedimiento principal
dcl-proc TCOUNTRY;
  dcl-pi *n;
  end-pi;
  
  // Mostrar encabezado
  dsply '======================================================';
  dsply 'Ejecutando el conjunto de pruebas de validación de países';
  dsply '======================================================';
  
  // Ejecutar pruebas de validación de códigos de país ISO
  dsply ' ';
  dsply 'Ejecutando pruebas de validación de códigos de país ISO...';
  run_test_iso_validation();
  
  // Ejecutar pruebas de formato de números de teléfono
  dsply ' ';
  dsply 'Ejecutando pruebas de formato de números de teléfono...';
  run_test_phone_formatting();
  
  // Ejecutar pruebas de validación de correo electrónico
  dsply ' ';
  dsply 'Ejecutando pruebas de validación de correo electrónico...';
  run_test_email_validation();
  
  // Mostrar pie de página
  dsply ' ';
  dsply '======================================================';
  dsply 'Conjunto de pruebas de validación de países completado';
  dsply '======================================================';
  
  return;
end-proc;
```

Esta organización proporciona varios beneficios:
- Las pruebas se agrupan por funcionalidad.
- Cada módulo de prueba se centra en una característica específica.
- El conjunto de pruebas principal proporciona un único punto de entrada para ejecutar todas las pruebas.
- Los resultados de las pruebas se muestran claramente con encabezados y pies de página.
- Los casos de prueba individuales se pueden ejecutar por separado o como parte del conjunto completo.

Esta documentación garantiza que los desarrolladores puedan comprender cómo ejecutar y mantener las pruebas, incluso si no participaron en su creación.

## Beneficios de las pruebas unitarias en RPG

Las pruebas unitarias aportan varios beneficios al desarrollo de RPG:

- **Calidad de código mejorada** - Las pruebas ayudan a identificar problemas a tiempo.
- **Documentación del comportamiento** - Las pruebas sirven como documentación ejecutable.
- **Refactorización más segura** - Las pruebas detectan regresiones cuando se realizan cambios en el código.
- **Mantenimiento más sencillo** - El código bien probado es más fácil de mantener.
- **Prácticas modernas** - Aplicación de estándares de la industria al desarrollo en RPG.

## Qué hemos aprendido

En esta sección, hemos visto cómo Bob puede:
- Generar pruebas unitarias exhaustivas para código RPG
- Estructurar pruebas con la configuración y aserciones adecuadas
- Crear pruebas para diversos escenarios, incluidos casos límite
- Aplicar prácticas de prueba modernas al código RPG tradicional
- Documentar el comportamiento esperado a través de casos de prueba
