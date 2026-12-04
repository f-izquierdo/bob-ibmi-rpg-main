# Guion de demostración de 5 minutos — IBM Bob v2 (Decir → Mostrar → Decir)

**Formato:** Decir / Mostrar / Decir  
**Duración:** ~5 minutos  
**Audiencia:** Desarrolladores de IBM i, arquitectos o tomadores de decisiones  
**Modo utilizado:** Agent (v2 — reemplaza al modo Code de la v1)

---

## Configuración previa (antes de la sesión)

- [ ] Carpeta `demo-project/country/` abierta como raíz del espacio de trabajo en VS Code.
- [ ] Panel de chat de Bob visible — sesión limpia, sin historial previo.
- [ ] Autoaprobación **desactivada** (Auto-approve OFF) para mostrar el concepto de "humano en el bucle".
- [ ] Selector de modo visible — confirma que muestra **Agent** (Agente).

---

## El Guion

---

### DECIR — Preparar el escenario (60 segundos)

**DECIR:**
> "Todas las empresas que utilizan IBM i tienen archivos como estos: un archivo físico DDS que describe una
> tabla de base de datos, un programa de servicio RPG que la lee con operaciones CHAIN,
> todo ello escrito con una sintaxis de formato fijo que es anterior a la llegada de la mayoría de los
> desarrolladores de nuestro equipo.
>
> Modernizar esto significa tocar tres cosas a la vez: la definición de la base de datos,
> la capa de acceso a datos y la estructura del programa. Hacer esto a mano requiere
> días de trabajo y conlleva riesgos reales. Quiero mostrarles cómo Bob lo hace en unos dos
> minutos, en paralelo, y con un humano revisando cada uno de los cambios."

**MOSTRAR:** Estructura del proyecto en el explorador de VS Code:
```
demo-project/country/
├── qddssrc/   COUNTRY.PF   COUNTR1.LF
├── qrpglesrc/ COU300.RPGLE  COU301.RPGLE
└── qilesrvsrc/ FCOUNTRY.BND
```

---

### MOSTRAR — La Demostración (~3 minutos)

#### Paso 1 — Un único prompt, dos flujos de trabajo en paralelo

**ACCIÓN:** Confirma que el selector de modo indica **Agent**.

**ESCRIBIR EN EL CHAT DE BOB:**
```
Modernise the RPG layer. Work on both files in parallel:
1. Update COU300.RPGLE — replace CHAIN operations with embedded SQL
2. Convert COU301.RPGLE — rewrite to fully free-format RPG (**free)
```

**DECIR MIENTRAS BOB PLANIFICA:**
> "Observen que Bob produce inmediatamente una lista de tareas (todo list): un plan totalmente transparente antes de
> tocar un solo archivo. Este es el momento del humano en el bucle. Lo leemos,
> lo ajustamos si es necesario y luego lo aprobamos."

**ACCIÓN:** Aprueba el plan.

**DECIR MIENTRAS LOS SUBAGENTES TRABAJAN:**
> "Bob se divide en dos subagentes que se ejecutan en paralelo: uno se encarga de COU300 y el
> otro de COU301. Trabajan simultáneamente y luego informan de sus resultados. El tiempo de espera es
> mucho menor que si los procesáramos de forma secuencial."

---

#### Paso 2 — Revisar la migración a SQL (COU300)

**MOSTRAR** la diferencia (diff) para `COU300`:

```rpgle
// Antes — acceso a nivel de registro
chain K_COID COUNTRY;
if %found(COUNTRY);
  return COUNTR;
endif;

// Después — SQL embebido
exec sql
  SELECT COUNTR INTO :wCountrName
  FROM COUNTRY
  WHERE COID = :P_COID;

if SQLCODE = 0;
  return wCountrName;
endif;
```

**DECIR:**
> "La operación CHAIN se ha sustituido por un SELECT de SQL. El motor de consultas SQL (SQE) puede optimizar esta
> ruta; SQLCODE nos brinda un manejo de errores estandarizado. Cualquier herramienta que hable
> SQL — como Db2 Web Query, JDBC o cualquier capa de informes moderna — ahora puede acceder a estos
> datos directamente."

**ACCIÓN:** Aprueba la escritura del archivo.

---

#### Paso 3 — Revisar la conversión a formato libre (COU301)

**MOSTRAR** la diferencia (diff) para `COU301`:

```rpgle
// Antes — formato mixto fijo/libre
D RRN01  S  4  0
     /free
       dow not exit;
         exsr lod01;
       enddo;
     /end-free

// Después — formato totalmente libre
**free
dcl-s subfileRRN int(10);

dow not exitProgram;
  lod01();
enddo;
```

**DECIR:**
> "La restricción de las 80 columnas ha desaparecido. Con `dcl-s`, `dcl-f`, `dcl-proc`, cualquier
> desarrollador que conozca un lenguaje de estilo C puede leer esto perfectamente. Las nuevas incorporaciones no necesitan
> una capacitación exhaustiva en IBM i antes de poder empezar a aportar valor al equipo."

**ACCIÓN:** Aprueba la escritura del archivo.

---

#### Paso 4 — Pedir a Bob que revise su propio trabajo

**ESCRIBIR EN EL CHAT DE BOB:**
```
Review the two files you just changed. List any issues by severity.
```

**DECIR:**
> "Bob tiene un flujo de trabajo de revisión integrado. Compara lo que ha cambiado y muestra los
> hallazgos clasificados por severidad, con referencias de línea y correcciones sugeridas,
> todo antes de que realicemos una solicitud de extracción (pull request). Cerramos el ciclo sin salir de
> VS Code."

---

### DECIR — ¿Y qué significa esto? (60 segundos)

**DECIR:**
> "En menos de tres minutos, Bob ha realizado lo que solía ser una tarea de varios días:
>
> - Reemplazó el acceso CHAIN a nivel de registro con SQL embebido: mejor
>   rendimiento, manejo estándar de errores y apertura a cualquier herramienta moderna.
> - Convirtió declaraciones de formato fijo a formato libre: legible por
>   cualquier desarrollador, no solo por veteranos de RPG.
> - Hizo ambas tareas en paralelo utilizando subagentes, no de forma secuencial.
> - Revisó su propio código generado antes de fusionar nada.
>
> Y en cada paso (el plan, la escritura de cada archivo, la revisión), un humano
> se mantuvo en el bucle. Nada ocurrió de forma automática.
>
> Ese es el gran cambio que permite Bob v2: la modernización se convierte en un proceso estructurado,
> revisable y repetible, en lugar de un esfuerzo manual de alto riesgo."

---

## Instrucciones alternativas (si el tiempo lo permite o el público quiere más)

```
Generate an HTML summary of everything that changed — 
suitable for sharing with a project manager.
```

```
Add inline documentation to the GetCountryName procedure — 
purpose, parameters, return value, and a usage example.
```

```
Create a test program for the country service program that 
covers all three exported functions including edge cases.
```

---

## Resolución de problemas

| Situación | Respuesta |
|---|---|
| Bob propone un subagente | "Bob está siendo transparente: les muestra el modo y el alcance que utilizará cada subagente antes de que se ejecute. Apruébenlos uno a uno." |
| Bob comete un error | "Este es el gran valor de revisar antes de aprobar. Reclácenlo, denle comentarios correctivos y Bob lo intentará de nuevo." |
| Preguntan sobre la compilación | "Bob genera el código fuente. La compilación se ejecuta en IBM i: `CRTSQLRPGI`, `CRTSRVPGM`. Bob también puede generar el script de implementación." |
| Preguntan sobre los modos v1 vs v2 | "v1 tenía cinco modos, incluyendo Code y Advanced. v2 se simplifica a tres: Plan, Agent y Ask. El modo Agent absorbe lo que hacían Code y Advanced, con una ventana de contexto mucho mayor." |

---

*Versión del guion: Bob v2 — Demo de 5 min Decir/Mostrar/Decir — 2025*
