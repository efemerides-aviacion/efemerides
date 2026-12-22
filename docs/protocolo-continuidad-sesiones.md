# Protocolo de continuidad entre sesiones

> Propuesta operativa preparada el 5 de septiembre de 2026, actualizada el 25 de septiembre de 2026 para versionar el detector de ecos `tools/eco7.py`, actualizada el 29 de septiembre de 2026 para reflejar los rectores vigentes tras la enmienda de asignación única, extensión y metadatos telegráficos, actualizada el 1 de octubre de 2026 para registrar Formato v2.19 y actualizada el 2 de octubre de 2026 para registrar Plantilla Maestra v2.21, Formato v2.20 e Instrucciones de Procesar v2.15 tras la corrección de coherencia del flujo de commit, y actualizada el 10 de octubre de 2026 para anclar la rama en toda consulta al repositorio y registrar la auditoría 11 del linter (bandas por sección), y el 19 de octubre de 2026 para registrar Plantilla Maestra v2.22, Formato v2.21, Procesar v2.16 y Manual de Estilo v1.19 tras la unificación del tamaño de casa en 1.200 × 675 para todas las categorías. el 21 de octubre de 2026 para registrar Plantilla Maestra v2.23, Formato v2.22, Procesar v2.17 y Manual de Estilo v1.20 tras la derogación de la cuenta de años transcurridos (auditoría [AVISO] 12), el 21 de octubre de 2026 para registrar Plantilla Maestra v2.24, Formato v2.23, Procesar v2.18 y Manual de Estilo v1.21 sobre el reparto del trabajo con la imagen y la convención de entrega en `rectores/`, y el 22 de octubre de 2026 para registrar Plantilla Maestra v2.25, Formato v2.24 y Manual de Estilo v1.22 (Procesar v2.18 sin novedad), la auditoría [AVISO] 13 sobre títulos de realeza y nobleza en minúscula (D1-c), el paso a RECTOR del reparto de la imagen en § 5 y la ratificación de `en-proceso/` en § 7, y actualizada el 14 de noviembre de 2026 para registrar Plantilla Maestra v2.26, Formato v2.25 y Manual de Estilo v1.23 (Procesar v2.18 sin novedad) tras la fijación de la regla de fecha canónica y doble cómputo calendárico, que hasta hoy no constaba en ninguno de los once documentos de `docs/` y `tools/`, y actualizada de nuevo el 14 de noviembre de 2026 para registrar Instrucciones de Procesar v2.19 y Manual de Estilo v1.24 tras la aprobación de la regla permanente del barrido obligatorio de enlaces recíprocos, y actualizada el 15 de noviembre de 2026 para registrar Manual de Estilo v1.25 tras la aprobación de la norma del léxico de las justas aeronáuticas (§ 4.9), y actualizada el 16 de noviembre de 2026 para registrar Plantilla Maestra v2.27, Instrucciones de Formato v2.26 y Manual de Estilo v1.26 (Procesar v2.19 sin novedad) tras la enmienda presidencial de D1-a y la comprobación [AVISO] 16 de `tools/efemerides-linter.sh` junto con la quinta excepción de `tools/efemerides-rangos-excepciones.txt` y `docs/excepciones-rangos-y-tratamientos.md`, y actualizada el 20 de noviembre de 2026 para registrar Manual de Estilo v1.27 (Plantilla Maestra v2.27, Formato v2.26 y Procesar v2.19 sin novedad) tras la fijación del léxico del contacto con la superficie y la coherencia entre modelo de aeronave y número de motores, con las comprobaciones [AVISO] 17 y 18 de `tools/efemerides-linter.sh`. Corregida la cifra del censo el 20 de noviembre de 2026 —759 posts del corpus, 760 `.md` en `_posts/`— sin cambio de versión. No modifica por sí sola los seis rectores ni levanta su moratoria. Su finalidad es que cada `AAAA-MM-DD-ESTADO-Y-PENDIENTES.md` permita reconstruir una sesión nueva sin memoria implícita ni archivos locales heredados, y actualizada el 25 de noviembre de 2026 para registrar el verificador de enlaces internos `tools/verifica-enlaces.py` como compañero obligatorio del linter y comprobarlo en el arranque, y actualizada el 2 de diciembre de 2026 para fijar que la comparación de HEAD del paso 2 se declare siempre con dos líneas de SHA y veredicto `EN FASE` antes de presentar cualquier cifra del corpus o del censo, sin prescribir la herramienta que la produce (enmienda del editor del 02-12-2026, motivada por el recuento sobre 792 posts cuando el HEAD tenía 794).
> Corrección del 23-11-2026 (errata sobre la versión vigente, sin cambio de versión; §7.1.6 del Estado): el patrón canónico de los enlaces internos pasa a `https://www.efemeridesdeaviacion.com/…`, conforme a la Fase 2 de migración de dominio (§8.4). Solo se sustituye el prefijo; la fecha en barras, el slug sin guion terminal y el orden de categorías del YAML no cambian.
> Actualización del 06-12-2026 (sin cambio de versión; §7.1.6 del Estado): se actualiza §7 al flujo reconstruible de §0.2 y se formalizan las cuatro reglas permanentes del workspace para todas las sesiones: **copia única del corpus** en `/home/user/` (copia temporal de `eco7.py` en `/tmp` con borrado inmediato y sincronización in situ tras cada commit), **`en-proceso/post/` y `en-proceso/img/`** para altas **y correcciones**, **micro-puerta de cierre por commit** (cotejo obligatorio en tres pasos de cada SHA comunicado; nunca cerrar solo por aviso del editor) y **purga por lista blanca** tras cada publicación verificada, incluidas las descargas de búsqueda de imagen (alineado con `docs/instrucciones-procesar-efemerides-v2.19.md`).
> Actualización del 22-12-2026 (sin cambio de versión; orden del editor): se alinea la lista de rectores vigentes de §2 con el HEAD (`v2.32`, `v2.30`, `v2.23`, `v1.30`) y se refuerza §7 con la prohibición expresa de ubicar `en-proceso/` dentro de `sesion-efemerides-XXXXXX/`, la autoexclusión por `basename` y el rechazo de `--corpus` en `en-proceso/` en `tools/eco7.py`, la receta `mktemp -d /tmp/eco7-XXXXXX` con `trap` para tandas multi-post, la guardia de layout de `tools/efemerides-linter.sh` y el chequeo rápido previo a la entrega.

## Principio

El estado diario es un **puente autosuficiente de reconstrucción**, no solo un resumen narrativo. Debe distinguir con claridad la fuente de verdad remota, las reglas vigentes, lo cerrado, lo pendiente y los elementos locales que podrían no sobrevivir al cambio de chat.

## Estructura obligatoria del estado diario

### 0. Resumen ejecutivo

Debe indicar, de forma breve:

- fecha y condición del cierre;
- rama y HEAD al cierre;
- rama por defecto del repositorio (`default_branch`) y si coincide o no con la rama de trabajo;
- publicaciones o correcciones realizadas;
- número de posts verificado;
- pendientes reales y tareas con fecha;
- incidencias que impidan abrir normalmente la sesión siguiente.

No debe afirmar «sin pendientes» si otro apartado contiene tareas futuras.

### 1. Fuente de verdad: repositorio, rama y HEAD

Debe incluir literalmente:

- sitio: `https://www.efemeridesdeaviacion.com/`;
- repositorio: `https://github.com/efemerides-aviacion/efemerides`;
- rama: `restauracion-efemerides-3`;
- HEAD completo y abreviado;
- fecha y hora de la consulta a la API;
- número de posts y cualquier otro recuento realmente verificado.

**Anclaje de rama en toda consulta al repositorio.** El valor `default_branch` no es una fuente de
verdad ni una señal de estado: puede apuntar a una rama inactiva. Toda consulta a la API de GitHub y
a `raw.githubusercontent.com` debe llevar la rama de forma explícita —`?ref=` en la API, o la rama en
el path en `raw`— y queda prohibido inferir el estado del proyecto a partir de una consulta sin
referencia de rama. El preflight de apertura comprueba que `default_branch` coincida con la rama de
trabajo y lo consigna en §0; una divergencia se anota como incidencia del día, no como un cambio de
norma. *Fotografía verificada: el 10-10-2026, tras el cambio aplicado por el editor, `default_branch`
es `restauracion-efemerides-3` y su HEAD simbólico apunta a `4ca66a3b5066` (comprobado con
`git ls-remote --symref` y con `/repos/…` en la API).*

*Causa registrada: el 10-10-2026, antes de ese cambio, una consulta `/repos/…` sin `?ref=` devolvió
el esqueleto de `main` —rama por defecto entonces, con 11 posts y sin `tools/`— y se interpretó como
un movimiento de la rama de trabajo.*

La sesión siguiente debe contrastar el HEAD registrado con:

```text
https://api.github.com/repos/efemerides-aviacion/efemerides/branches/restauracion-efemerides-3
```

### 2. Rectores y herramientas vigentes

Debe enumerar nominalmente los seis rectores y sus versiones:

1. `docs/plantilla-maestra-efemerides-v2.32.md`
2. `docs/instrucciones-formato-efemerides-v2.30.md`
3. `docs/instrucciones-procesar-efemerides-v2.23.md`
4. `docs/manual-estilo-efemerides-v1.30.md`
5. `docs/anexo-comparacion-tratamientos-y-rangos.md`
6. `docs/excepciones-rangos-y-tratamientos.md`

Debe registrar también:

- si sigue vigente la moratoria de versiones;
- ruta y versión del linter: `tools/efemerides-linter.sh`;
- ruta del archivo de excepciones legible por máquina: `tools/efemerides-rangos-excepciones.txt`;
- ruta del detector de ecos versionado: `tools/eco7.py`;
- ruta del verificador de enlaces internos, compañero obligatorio del linter: `tools/verifica-enlaces.py`;
- hash SHA-256 de cada herramienta vigente;
- forma de recuperar cualquier herramienta excepcional que todavía no esté versionada.

Desde la enmienda del 29-09-2026 el linter informa además de tres magnitudes del post, todas en modo `[AVISO]` y sin efecto retroactivo: la extensión narrativa (banda 1.150–1.500 palabras, tope de 1.550; Manual v1.18 § 5.10), las repeticiones de 7-gramas entre secciones fuera del `Resumen Ejecutivo` (Manual v1.18 § 5) y la extensión de `## Metadatos de Control` (tope recomendado de 150 palabras; Manual v1.18 § 10). Los avisos se anotan en el cierre de la jornada solo cuando un alta nueva los activa.
Desde el 10-10-2026 el linter añade una cuarta auditoría en el mismo modo `[AVISO]`, no retroactiva y
sin efecto sobre el veredicto: las **bandas por sección** de Formato v2.20 (Resumen Ejecutivo 100–130,
Datos verificados 140–190, Contexto Histórico 380–480, Desarrollo Cronológico 300–400 con 5–7 hitos
fechados, Consecuencias e Impacto 150–210, Legado 110–160), medidas sin etiquetas HTML y sin URLs.
Se exenta un post añadiendo a `tools/efemerides-rangos-excepciones.txt` una línea
`<archivo>|banda:<sección>|motivo`. Primera fotografía del corpus (`4ca66a3b5066`; 632 posts): 603
posts con al menos una sección fuera de banda y 29 conformes; por sección, Resumen 438, Datos 465,
Contexto 510, Desarrollo 425 más 398 con hitos fuera de 5–7, Consecuencias 443, Legado 433. La
regresión completa sobre los 632 posts dejó 0 diferencias ajenas a la auditoría nueva y ningún cambio
de código de salida.
Desde el 21-10-2026 se añade la auditoría `[AVISO] 12`, no retroactiva, que señala los recuentos de
años anclados al presente (Manual v1.20 § 5.9; 98 posts congelados en el corpus), y desde el
22-10-2026 la auditoría `[AVISO] 13`, no retroactiva, que señala los títulos de realeza, nobleza y
dignidades capitalizados ante nombre propio o denominación nobiliaria (Manual v1.22 § 4.3, decisión
D1-c; 14 posts y 34 ocurrencias congeladas sobre 661 posts en `ef6d75235e30`, con 0 cambios de
código de salida). Desde el 16-11-2026 se retira `Presidente` de `CIVIL_RE` y se incorpora la
comprobación `[AVISO] 16`, no retroactiva, para señalar `presidente`/`presidenta` en minúscula
ante nombre propio (Manual v1.26 § 4.3, enmienda D1-a; 80 posts y 118 ocurrencias de jefe/a de
Estado sobre 744 posts en `5770364266e2`, más 1 exención en `1961-10-20`, con 0 cambios de
código de salida).

`tools/eco7.py` es la fuente de verdad del detector de ecos desde su incorporación al repositorio el 25 de septiembre de 2026. No debe depender de una copia única en `/home/user/herramientas/`, de un adjunto ni de un equipo local. La copia versionada se recupera con el sparse-checkout de `tools/`. Si el archivo falta, su hash difiere del registrado o no supera las comprobaciones de apertura, debe reconstruirse el clon desde el HEAD remoto antes de auditar contenido.

### 3. Trabajo cerrado y publicado en la jornada

Por cada alta, corrección o actualización:

- identificación del trabajo;
- commit;
- estado de publicación;
- resultado del cotejo del post;
- resultado del cotejo visual y dimensional de la imagen;
- enlaces verificados por el editor;
- incidencias relevantes y su resolución.

No se repite aquí toda la investigación del post.

### 4. Pendientes y frentes suspendidos

Debe separar:

- tareas activas;
- tareas con fecha;
- frentes suspendidos por falta de fuentes;
- entregables pendientes de revisión o publicación;
- enlaces recíprocos pendientes;
- acciones que corresponden al editor.

Todo elemento resuelto debe salir de este apartado en el siguiente cierre.

### 5. Criterios editoriales consolidados

Solo se registran decisiones que afecten sesiones futuras. Cada una se marca como:

- **RECTOR:** ya incorporada a documentación normativa;
- **PROVISIONAL:** acordada, pero todavía no incorporada;
- **TÉCNICA:** lección del entorno que no altera el estilo público.

No se arrastran indefinidamente reglas ya localizables y claras en los rectores; basta la remisión correspondiente.

#### Reparto del trabajo con la imagen — RECTOR (directiva del editor, 21-10-2026)

Incorporado a los cuatro rectores en el commit `3e3ae21dd8d9` (Plantilla Maestra v2.24+, regla
maestra 12; Instrucciones de Formato v2.23+; Instrucciones de Procesar v2.18; Manual de Estilo
v1.21+, § 7.6):

- **El investigador elige la imagen**, acredita fuente y licencia y consigna siempre en el
  `<figcaption>` el **enlace al archivo de origen**; sin ese enlace la alta queda bloqueada por
  omisión del investigador.
- **El editor encuadra y exporta a 1.200 × 675** en Photopea en todas las altas; no se entrega
  recorte propio ni se mide la calidad de la imagen publicada por el editor.

#### Títulos de realeza, nobleza y dignidades — RECTOR (decisión D1-c del editor, 22-10-2026)

Incorporado en Manual de Estilo v1.22 (§ 4.3), Plantilla Maestra v2.25 (regla maestra 5),
Instrucciones de Formato v2.24 y auditoría `[AVISO] 13` de `tools/efemerides-linter.sh`: los
títulos reales, nobiliarios y dignidades caballerescas o tradicionales (*rey*, *reina*,
*emperador*, *príncipe*, *conde*, *marqués*, *barón*, *lord*, *lady*, *sir*, *jeque*…) se escriben
con minúscula inicial ante nombre propio o denominación nobiliaria, conforme a la *Ortografía* de
la RAE y a D1-a, sin efecto retroactivo sobre cierres comunicados.

#### Fecha canónica y doble cómputo calendárico — RECTOR (orden del editor, 14-11-2026)

Incorporado en Instrucciones de Formato v2.25 (§ «Fecha canónica y doble cómputo calendárico»),
Manual de Estilo v1.23 (§ 4.8) y Plantilla Maestra v2.26 (regla maestra 1): la fecha canónica
—campo `date:`, título, nombre del archivo y URL— es la del calendario **gregoriano**; la juliana se
convierte con la tabla de desfases por centuria (+10 hasta 28-02-1700; +11 hasta 28-02-1800; +12
hasta 28-02-1900; +13 hasta el 13-02-1918) y la equivalencia se declara en la primera mención del
cuerpo. No se presume conversión si la fuente institucional no declara calendario, nada anterior al
15-10-1582 se convierte y la Nota aclaratoria explica la diferencia cuando los repertorios difunden
la fecha antigua. Sin efecto retroactivo y sin auditorías nuevas en `tools/efemerides-linter.sh`.

#### Enmienda presidencial de D1-a — RECTOR (decisión del editor, 16-11-2026)

Incorporado en Manual de Estilo v1.26 (§ 4.3), Plantilla Maestra v2.27 (regla maestra 5),
Instrucciones de Formato v2.26, `tools/efemerides-linter.sh` (`CIVIL_RE` sin `Presidente` y
comprobación `[AVISO] 16`), `tools/efemerides-rangos-excepciones.txt` y
`docs/excepciones-rangos-y-tratamientos.md`: **«Presidente» y «Presidenta» referidos a un jefe
o jefa de Estado se escriben con mayúscula inicial ante nombre propio** (*el Presidente Juan Pablo
Rojas Paúl*, *el Presidente Francisco I. Madero*, *la Presidenta Claudia Sheinbaum*); conservan la
minúscula el uso genérico sin nombre propio, *vicepresidente*/*vicepresidenta*,
*expresidente*/*expresidenta* y la presidencia de empresas o asociaciones civiles (*su presidente
Hans Thau* en IFATCA). Sin efecto retroactivo sobre cierres comunicados.

#### Léxico del contacto y configuración de motores — RECTOR (decisiones del editor, 20-11-2026)

Incorporado en Manual de Estilo v1.27 y en `tools/efemerides-linter.sh`, con dos normas y sus dos
comprobaciones:

1. **Léxico del contacto con la superficie** (§ 4.2, viñeta nueva; § 13; § 14; comprobación
   `[AVISO] 17`): el contacto de la aeronave con la superficie se nombra con el verbo técnico y no
   con el de uso general —*aterrizar* en tierra, *amerizar* (o *amarizar*) en el agua y *apontar*
   en la cubierta de un buque—, con sus sustantivos *aterrizaje*, *amerizaje* y *apontaje*; en la
   Antártida se conservan *anevizaje* y *anevizar*. Se proscriben *toma tierra*, *el avión toma en
   el aeropuerto*, *toma en la pista* y *toma sobre la cubierta*. La norma anterior solo alcanzaba
   a *tomar tierra*, de ahí que los demás usos pasaran inadvertidos. Fotografía: **50 posts con
   aviso y 56 ocurrencias** sobre los 759 del corpus de verificación en el HEAD `111105ceb1`.
2. **Configuración de motores** (§ 4.10 nueva; § 13; § 14; comprobación `[AVISO] 18`): el recuento
   de motores atribuido a una aeronave debe coincidir con su configuración. Se documentan los dos
   errores observados —llamar cuatrimotor a un bimotor por contagio del modelo comparado, y
   confundir el número de aparatos con el de motores— y tres cautelas de redacción: cifra pegada al
   modelo, recuento explícito de cada aparato cuando el párrafo los contrasta, y no extender el
   recuento de una versión a otra del mismo modelo. Origen: el alta 2023-11-28 se publicó con
   «cuatro motores Rolls-Royce Trent 1000» para un Boeing 787-9, bimotor; detectado por el editor y
   corregido en el commit `5ca32099`. Fotografía: **0 avisos** sobre los 759 posts del corpus de verificación y sobre el alta del día (760 en `_posts/`).

Ambas normas son **no retroactivas**: los posts censados conservan su redacción y solo se ajustan si
se revisan por otro motivo o si el editor encarga una tanda.

### 6. Observaciones sin acción y asuntos reservados al editor

Incluye candidatos futuros y hechos conocidos que no constituyen una tarea inmediata. Debe explicar expresamente quién decide su activación.

No debe mezclar elementos «resueltos y publicados» con pendientes. Los cerrados pasan al historial de la jornada y salen en el siguiente estado.

### 7. Espacio de trabajo y conservación

Configuración reconstruible vigente (mediante §0.2 del Estado; el clon disperso queda como respaldo cuando la cuota de la API esté agotada):

```text
/home/user/
  uploads/                             adjuntos del editor (INTACTO; nunca se modifica)
  sesion-efemerides-XXXXXX/            ÚNICA carpeta de sesión activa
    arranque.py                        script extraído de §0.2
    rectores/                          catálogo N/N descargado y cotejado por blob
    corpus/                            ÚNICA copia del corpus en /home/user/
      _posts/                          .md cotejados con HEAD
      SHA-local.txt                    SHA de 40 hex en fase con HEAD
  en-proceso/                          solo mientras haya un alta o corrección activa
    post/                              entregables de texto (altas y correcciones)
    img/                               imágenes (originales y recortes)
```

**Prohibición expresa de ubicación (22-12-2026):** `en-proceso/` **nunca** se crea dentro de `sesion-efemerides-XXXXXX/`, ni se crea un segundo `corpus/` o `_posts/` dentro de `en-proceso/`. `tools/eco7.py` rechaza cualquier `--corpus` cuya ruta contenga `en-proceso` y cualquier post ubicado en `sesion-efemerides-*/en-proceso/`, y `tools/efemerides-linter.sh` falla (`[FALLECE]`) si detecta `sesion-efemerides-*/en-proceso` o más de un directorio `_posts/` bajo `/home/user/`.

Respaldo por clon disperso (solo si la API devuelve `403 rate limit exceeded`, **sin coexistir** con otro `corpus/` en `/home/user/`):

```bash
git clone --filter=blob:none --no-checkout \
  --branch restauracion-efemerides-3 \
  https://github.com/efemerides-aviacion/efemerides.git efemerides

git -C efemerides sparse-checkout init --cone
git -C efemerides sparse-checkout set docs _posts tools
git -C efemerides checkout restauracion-efemerides-3
```

Reglas permanentes (aplican a **todas** las sesiones):

- **Copia única del corpus en `/home/user/`:** no debe haber más de una copia de `corpus/` (ni coexistir un clon adicional con `_posts/`) en el workspace. Para bajar un WebP puntual con `arranque.py`, usar `--sin-corpus --imagen ARCHIVO.md` y purgar el directorio auxiliar al terminar. Desde el 22-12-2026, `tools/eco7.py` autoexcluye el post por **nombre base (`basename`)**, de modo que un candidato individual en `/home/user/en-proceso/post/` puede auditarse directamente con `--corpus corpus/_posts` sin duplicar el corpus. Para tandas multi-post (donde varios candidatos pueden ecoarse entre sí), la copia temporal del corpus superpuesto se crea **fuera del workspace** con `TMP_ECO="$(mktemp -d /tmp/eco7-XXXXXX)"` y `trap 'rm -rf "$TMP_ECO"' EXIT`, garantizando su borrado inmediato al salir. Tras cada commit verificado, se actualiza **in situ** el único `corpus/_posts/` y `corpus/SHA-local.txt` al nuevo `HEAD`, en lugar de descargar otro corpus.
- **Chequeo rápido de layout antes de entregar (22-12-2026):** comprobar y conservar en la verificación previa a la entrega que `find /home/user -maxdepth 4 -type d -name '_posts' ! -path '*/.git/*'` devuelva una única ruta (`sesion-efemerides-XXXXXX/corpus/_posts`), que no exista `/home/user/sesion-efemerides-*/en-proceso` y que no queden directorios residuales `/tmp/eco7-*`.
- **Carpeta `en-proceso/` para altas y correcciones:** toda alta, corrección o saneamiento se procesa en `/home/user/en-proceso/` con sus dos subcarpetas obligatorias **`en-proceso/post/`** y **`en-proceso/img/`** (ratificada el 22-10-2026 para altas y extendida expresamente a correcciones el 06-12-2026). Un solo archivo se entrega suelto (sin ZIP); las tandas multi-post o varios recíprocos van en `.zip` con los `.md` bajo `_posts/` y `COMMIT.md` en la raíz.
- **Verificación obligatoria de cada SHA (micro-puerta de cierre por commit):** no se da por cerrada un alta ni una corrección —ni suma `R4`— por el solo aviso del editor de que ejecutó el commit. Ante **cada SHA suministrado** (o detectado en `restauracion-efemerides-3`), ejecutar y mostrar en terminal el **cotejo en tres pasos** (orden del 28-11-2026): (1) API y blob (`git hash-object` sobre `raw@<SHA de 40 hex>` y texto exacto del mensaje de commit entre corchetes); (2) contenido real del fichero entregado y publicado (**la coincidencia de blob no acredita el contenido**; en imágenes reexportadas, cotejar escena, encuadre y dimensiones); (3) HTML canónico y WebP servidos en producción (con confirmación visual final del navegador del editor). A continuación, sincronizar **in situ** `corpus/_posts/` y `SHA-local.txt` → `EN FASE`.
- **Purga completa por lista blanca tras cada publicación verificada** (orden del 25-11-2026, explicitada el 06-12-2026): solo **después** de verificar el SHA y el despliegue de cada alta o corrección, purgar todo lo relativo a esa publicación —`en-proceso/`, `.zip`, originales, recortes, **archivos descargados por búsquedas de imagen** (p. ej. `image_search`), enlaces internos, recíprocos y temporales— y mostrar el listado limpio de `/home/user/`. Tras cada purga, el workspace conserva **únicamente**: `uploads/` (intacto), la única carpeta de sesión (`arranque.py`, `rectores/` y el único `corpus/`) y los entregables de cierre (solo si el editor ordenó cierre). Al cierre de jornada se purga también la carpeta de sesión.
- nunca materializar `assets/img` completo;
- no asumir que el `.git` o los archivos locales sobreviven a un chat nuevo; las herramientas obligatorias deben recuperarse desde `tools/` en el HEAD remoto;
- las carpetas de resguardo solo se eliminan por orden del editor;
- el agente no hace commit ni push;
- el editor publica mediante GitHub Desktop.

**Entrega de rectores.** Convención recuperada el 21-10-2026 a petición del editor: cuando una
enmienda modifique rectores o herramientas, se entrega una carpeta **`rectores/`** en el espacio
de trabajo, con dos subcarpetas que reproducen las del repositorio.

```text
/home/user/rectores/
  docs/     rectores y guías MODIFICADOS, con su nombre definitivo
  tools/    herramientas MODIFICADAS
  _ENTREGA.md   nota: qué se copia, qué se borra y qué queda fuera
```

Reglas de la entrega:

- **Solo se incluye lo modificado o nuevo.** Lo que ya esté en el HEAD remoto sin cambios no
  viaja: si no está en la carpeta, no hace falta en el repositorio.
- Antes de armarla se **coteja cada candidato contra el HEAD remoto por sha256** y se descarta
  el que resulte idéntico. La duda sobre si un archivo «va o no va» se resuelve comparando,
  nunca suponiendo.
- Como **la versión va en el nombre del fichero**, el editor copia cada subcarpeta sobre la de
  su clon y **borra el de nombre anterior**: el cambio es un renombre.
- La nota `_ENTREGA.md` vive en la raíz de `rectores/`, fuera de `docs/` y `tools/`, para que
  no acabe copiada en el repositorio.

El estado debe inventariar cualquier archivo local único y explicar si debe adjuntarse en la próxima apertura.

### 8. Calendario vivo

Debe limitarse a:

- fechas próximas con trabajo activo;
- efemérides recientemente publicadas que afecten enlaces nuevos;
- huecos, duplicidades o compromisos expresos;
- frentes suspendidos con posible fecha de reanudación.

No debe convertirse en un historial acumulativo de todo el proyecto.

### 9. Protocolos obligatorios de apertura y cierre

#### Apertura

1. Leer íntegramente el estado adjunto.
2. Consultar la API y comparar el HEAD remoto con el registrado. La comparación se
   declara siempre con dos líneas —`SHA local: <sha corto>` y `SHA remoto: <sha corto>
   → EN FASE | DESFASADO`—, y **ninguna cifra del corpus ni del censo se presenta sin
   esa declaración y sin el veredicto `EN FASE`**. El medio es libre (la API, `git` o un
   script de apoyo): lo que se prescribe es la salida, no la herramienta. Si los dos SHA
   no coinciden, se sincroniza antes de medir; si no es posible sincronizar, se declara y
   se suspende la entrega que dependa de esa cifra.
3. Ejecutar §0.2 del Estado en una única carpeta de sesión limpia (o, si la API está agotada por cuota, reconstruir el clon disperso con la rama explícita), garantizando **una sola copia** del corpus en `/home/user/`.
4. Confirmar que `assets/img` no se materializó.
5. Leer íntegramente los seis rectores antes de aceptar una efeméride.
6. Comprobar el linter, su archivo de excepciones, el detector versionado `tools/eco7.py` y el verificador de enlaces `tools/verifica-enlaces.py`, y anotar el `default_branch` del repositorio.
7. Verificar la sintaxis y ayuda del detector con `python3 -m py_compile tools/eco7.py` y `python3 tools/eco7.py --help`; contrastar su SHA-256 con el estado vigente.
8. Verificar recuento de `_posts`, calendario y pendientes.
9. Informar cualquier ausencia o divergencia antes de producir contenido.

Si no es posible acceder al repositorio, los rectores o una herramienta obligatoria, debe indicarse expresamente y suspenderse cualquier entrega que dependa de ellos.

#### Cierre

1. Confirmar con la API el HEAD publicado final (verificando de oficio cualquier commit posterior y su mensaje exacto entre corchetes).
2. Aplicar el cotejo en tres pasos (API/blob con `git hash-object` sobre `raw@<SHA de 40 hex>`, contenido real de lo entregado y publicado aceptando las ediciones del editor como estado vigente, y HTML/WebP servidos en producción).
3. Cotejar imágenes por escena, encuadre y dimensiones; no objetar la recomprensión del editor.
4. Registrar commits, publicaciones, incidencias y pendientes reales.
5. Depurar del estado los asuntos ya resueltos.
6. Inventariar archivos locales únicos y mecanismos de recuperación.
7. Generar el estado con esta estructura.
8. Sellarlo con `TZ=America/Mexico_City date` después de la última edición.
9. Si el estado cambia después del sello, volver a sellarlo.
10. Purgar la carpeta de sesión (`arranque.py`, `rectores/`, `corpus/`) y cualquier resto de trabajo, conservando intacto `/home/user/uploads/` y los entregables sellados del cierre.

## Control mínimo de coherencia del estado

Antes de entregarlo debe comprobarse:

- el número de commits mencionado coincide con la lista;
- «sin pendientes» no contradice apartados posteriores;
- todo pendiente tiene estado y responsable;
- los nombres y versiones de rectores coinciden con la rama;
- el HEAD coincide con la API;
- las rutas de recuperación son completas;
- ninguna herramienta obligatoria queda referida solo por una ruta local efímera; `tools/eco7.py` está presente, su sintaxis es válida y su SHA-256 coincide con el estado vigente;
- el documento sustituido queda identificado claramente.

---

## Versiones vigentes y remisiones — REGLA OPERATIVA (orden del editor, 14-11-2026)

La lista de rectores del § 2 de este documento, la cabecera «Normas auditadas» de
`tools/efemerides-linter.sh` y el catálogo del § 2 del `ESTADO-Y-PENDIENTES-DEFINITIVO` son los
únicos lugares donde se declara qué versión de cada rector está en vigor. Toda otra mención de un
número de versión en `docs/` y `tools/` es registro fechado de una alineación o de una
incorporación, se conserva sin actualizar (R2) y no se persigue en revisiones posteriores. Por eso
una remisión normativa a un rector cita la sección —`Manual de Estilo, § 4.8`— y el número de
versión que consta junto a ella indica cuándo se incorporó, no cuál está vigente.
