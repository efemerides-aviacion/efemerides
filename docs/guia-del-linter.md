# Guía del validador estructural de efemérides
> Última actualización: 2026-12-22 (guardia operativa de layout de workspace en `tools/efemerides-linter.sh`, alineación de cabecera con `v2.32`/`v1.30`/`v2.23`/`v2.30`; en entorno limpio o fuera de `/home/user` no imprime salida extra ni altera el recuento de `[OK]` ni el código de salida).
> Actualización anterior: 2026-12-12 (auditoría 20: URL repetida dentro de un mismo compartimento —lista de referencias o un mismo pie de foto—; alineación con Formato v2.28, Manual v1.28, Plantilla v2.30 y Procesar v2.21; filtro `[AVISO]`, no retroactivo y sin efecto en el veredicto. Censo sobre los `823` posts del HEAD `be1b7eb3`: `0` posts con URL repetida en la lista, `0` con URL repetida en un mismo pie y `0` diferencias de código de salida entre los linters anterior y nuevo; la prueba sintética de control —un `<li>` duplicado— sí dispara el aviso con su URL.)
> Actualización anterior: 2026-12-07 (auditoría 19: texto ancla de enlaces cruzados; filtro `[AVISO]` no retroactivo y sin efecto en el veredicto. En el HEAD `f0144b55d48234ceff3ed497706dafecbb0f4534` —807 posts— el filtro señala 40 candidatos en 31 posts, incluidos 3 anclas exactamente «ver efeméride» en 2 posts. Se retiró la asociación metatextual con la línea completa que señalaba falsamente `RB-45C`; ese post ya no recibe el aviso. Son candidatos heurísticos, no infracciones confirmadas; regresión de 8 posts (incluido ese control): 0 diferencias de código de salida.)
> Actualización anterior: 2026-12-02 (auditorías 15–18: separación tras `<hr>`, posición de la nota, enlace de fuente en el pie y texto plano en el YAML; detalle y cifras en «Auditoría 15–18».)
> Actualización anterior: 2026-11-25 (orden del editor: la **auditoría 11** de enlaces internos deja de limitarse a la forma de la URL y verifica además categoría —incluidas las **categorías dobles**, `/espacial/accidente/…`—, fecha y existencia del destino, mediante `tools/verifica-enlaces.py`, que debe copiarse junto al linter; el autoenlace y la fecha con guiones se siguen comprobando en el propio script para los posts aún no publicados, y si falta el verificador, `python3` o el corpus la auditoría se degrada a la comprobación anterior con un `[AVISO]`. No añade comprobaciones: en la fotografía del corpus de trabajo (774 posts, 1.592 enlaces internos distintos, de ellos 9 de categoría doble) el recuento de `[OK]` por post y los **códigos de salida son idénticos** a los de la versión anterior —0 diferencias en los 771 posts—, de modo que la comprobación **no es retroactiva** ni reabre cierres. El único post que falla en ese corpus (`1886-11-14`, con las H2 normativas ausentes) ya fallaba antes,
de modo que el reparto de veredictos es 773 aprobados y 1 fallo previo.)
> Última actualización anterior: 2026-11-16 (enmienda presidencial de D1-a y nueva comprobación **16** en modo `[AVISO]`: retirada de `Presidente` de `CIVIL_RE` —de modo que `Presidente` y `Presidenta` ante nombre propio ya no disparan `[FALLECE]`— y aviso cuando `presidente`/`presidenta` va en minúscula ante nombre propio como jefe/a de Estado; Manual de Estilo v1.26 § 4.3, Plantilla Maestra v2.28, Instrucciones de Formato v2.26. Censo sobre los `744` posts del HEAD `5770364266e2`: **80** posts y **118** ocurrencias en minúscula de jefe/a de Estado, más **1** exención documentada en `1961-10-20` —cargo directivo de asociación civil— y **664** posts conformes; **0** cambios de código de salida en los `744` posts.)
> Última actualización anterior: 2026-11-01 (nueva comprobación **15**: extensión del `<figcaption class="post-caption">` — banda de **20 a 30 palabras** de texto visible, descontadas las etiquetas HTML y, con ellas, las URL; señala tanto el pie recargado como el que no llega al mínimo descriptivo. Censo sobre los `697` posts del HEAD `49b3f51e`: **134** en banda, **538** por encima de 30 y **25** por debajo de 20; mediana de `38` palabras, máximo de `131`. En modo `[AVISO]`, no retroactiva, sin cambios de veredicto: **0** diferencias de código de salida en los `697` posts. Orden del editor del `01-11-2026` para que el pie breve se respete siempre.)
> Última actualización anterior: 2026-10-25 (nueva auditoría **14**: marcado de `## Referencias Verificadas` — envoltorio obligatorio `<div class="references"><ul><li>…</li></ul></div>`, aviso ante cualquier clase ajena a la hoja de estilos del sitio —`references-box` u otra— y aviso ante lista Markdown sin `<li>`; en modo `[AVISO]`, no retroactiva y sin cambios de código de salida. Censo sobre `672` posts en el HEAD `fbc8d8024f46`: **665** con el envoltorio normativo, **7** sin él y **11** avisos nuevos; `0` cambios de veredicto).
> Última actualización anterior: 2026-10-22 (calibración integral de la auditoría [AVISO] 12 en `awk` POSIX compatible con `bash 3.2` de macOS: audita todas las ocurrencias de `YAML` (`title`/`excerpt`), cuerpo y `Nota aclaratoria`, incluidos apócopes `un`/`veintiún`, `A X años de…`, aproximaciones `casi`/`más de`/`durante X años`, edad viva `cumple X años` y `Un siglo después` sin ancla; censo verificado sobre `663` posts: **117 posts** y **132 ocurrencias**; `0` cambios de código de salida). Actualización previa del mismo día: 2026-10-22 (nueva auditoría [AVISO] 13: títulos de realeza, nobleza y dignidades en minúscula ante nombre propio — Manual de Estilo v1.22, § 4.3, decisión D1-c; Plantilla Maestra v2.25, regla maestra 5; Instrucciones de Formato v2.24 —; no computa como fallo y no es retroactiva). Actualización anterior: 2026-10-21 (nueva auditoría [AVISO] 12: recuento de años anclado al presente, tras la derogación de la regla de cómputo — Manual de Estilo v1.20, § 5.9 —; no computa como fallo y no es retroactiva). > Última actualización: 2026-10-19 (la auditoría de imagen deja de bifurcar por categoría: el tamaño de casa es **1.200 × 675 para todas**, incluida `nacimiento`, conforme a la Plantilla Maestra v2.22 y su regla maestra 12; el código y el número de comprobaciones no cambian). Actualización anterior: 2026-10-06 (a partir de hoy el validador audita además las bandas por sección; se documenta esa auditoría y se corrige el localizador del bloque `Resumen Ejecutivo`). Actualización anterior: 2026-10-06 (reconciliación de los recuentos de extensión del corpus en dos fotografías verificadas; sin cambios de reglas ni de código ejecutable). Actualización anterior: 2026-10-02 (alineación de referencias con Plantilla Maestra v2.21, Instrucciones de Formato v2.20 e Instrucciones de Procesar v2.15; sin cambios de código ni auditorías nuevas).
> Corrección del 23-11-2026 (errata sobre la versión vigente, sin cambio de versión; §7.1.6 del Estado): el patrón canónico de los enlaces internos pasa a `https://www.efemeridesdeaviacion.com/…`, conforme a la Fase 2 de migración de dominio (§8.4). Solo se sustituye el prefijo; la fecha en barras, el slug sin guion terminal y el orden de categorías del YAML no cambian.
> Corrección del 25-11-2026 (errata de cifra, sin cambio de versión): se retira la cifra «61 comprobaciones» del ejemplo del caso `1943-10-26` (Do 335) —que caducó al añadirse comprobaciones— y se deja «`0` avisos y `0` fallos», que no caduca. Sin cambios de código ni de auditorías.

## Finalidad

`tools/efemerides-linter.sh` valida automáticamente la estructura editorial de un post antes de entregarlo. No sustituye la investigación, la lectura completa ni la revisión humana de fuentes, licencias, redacción y contexto.

## Archivos

- `tools/efemerides-linter.sh`: programa de validación.
- `tools/verifica-enlaces.py`: verificador de enlaces internos que alimenta la auditoría 11
  (`validar`, `buscar`, `sugerir` y `auditar-todos`). **Debe copiarse junto al linter**: si no
  está, la auditoría 11 se degrada a la comprobación de forma y lo advierte. Se ejecuta con
  `python3`; no requiere bibliotecas externas.
- `tools/efemerides-rangos-excepciones.txt`: cinco excepciones documentadas D1-a/D2-a legibles por máquina (cuatro de la tanda del 03-09-2026 —incluidas dos históricas sobre `Presidente` conservadas como registro— más una quinta añadida el 16-11-2026 para `1961-10-20`).
- `docs/excepciones-rangos-y-tratamientos.md`: explicación humana y normativa de esas excepciones.

El archivo de excepciones debe permanecer junto al script para que el validador pueda localizarlo después de clonar el repositorio.

## Uso

```bash
tools/efemerides-linter.sh /ruta/al/post.md /ruta/al/directorio/de/imagenes
```

Auditoría limitada a grados, tratamientos y cargos civiles:

```bash
tools/efemerides-linter.sh /ruta/al/post.md --solo-rangos
```

## Resultado

- Código `0` y `VEREDICTO: APROBADO`: las comprobaciones automáticas pasaron.
- Código `1` y `VEREDICTO: FALLECE`: debe corregirse al menos una infracción.
- Código `2`: invocación incorrecta o archivo inexistente.

Los avisos no equivalen por sí solos a una aprobación editorial. La imagen debe localizarse para que sus dimensiones sean comprobadas efectivamente.

Desde el 2026-10-19 la comprobación de la imagen aplica un único tamaño de casa, **1200x675**, a todas las categorías: el mensaje de aprobación reza `Imagen <dims> — tamaño de casa para [<categoría>] (1200x675)` y el de rechazo `Imagen <dims> — el tamaño de casa es 1200x675 para todas las categorías, incluida nacimiento (regla maestra 12)`. Antes de esta fecha la auditoría exigía 800x1000 a `nacimiento`; el cambio **no es retroactivo** y no reabre los cierres comunicados, de modo que las 103 imágenes de nacimiento publicadas a 800x1000 siguen aprobadas tal como quedaron registradas y solo fallarían si se re-auditaran. Su migración, si el editor la ordena, es una tanda aparte con recorte manual.

Desde el 2026-09-17 el validador emite además un `[AVISO]` léxico cuando el cuerpo del post contiene cualquier forma del verbo «adolecer» (adolece, adolecía, adolecer, adolezca…; Manual de Estilo v1.16, § 4.2): el verbo es correcto aplicado a personas, por lo que el aviso exige lectura humana y no computa como fallo.

Desde el 2026-09-17 las auditorías del principio de documento limpio (Metadatos y cuerpo) marcan `[FALLECE]` ante **cualquier aparición de la palabra «borrador»**, no solo ante la fórmula derogada «borrador preliminar»: las nueve menciones corregidas en el lote BORR-01 (commit `a62cfa0`) usaban variantes («borrador de la investigación preliminar», «borrador del investigador») que el radio anterior no detectaba. Rectores: Plantilla Maestra v2.18, reglas maestras 6 y 8; Manual de Estilo v1.16, § 8.3. El mensaje de fallo indica línea y fragmento.

Desde el 2026-09-23 el validador emite un `[AVISO]` cuando un cargo civil en minúscula (presidente, ministro, director, secretario, gobernador, superintendente, intendente y sus formas) encabeza una denominación en mayúsculas tras «de/del» (Manual de Estilo v1.17, § 4.3, decisión D1-b: el cargo debe capitalizarse cuando la denominación es institucional). El aviso incluye la clasificación heurística de la denominación (museo/archivo, militar, gobierno/estatal, empresa, organización o «revisar») y exige lectura humana, pues los topónimos, los países y los nombres propios quedan fuera de D1-b (regido por D1-a). En el corpus previo al 23-sep estos avisos documentan desviaciones congeladas (no-retroactividad de 2026-09-23); no computan como fallo.

Desde el 2026-09-23 el validador emite un `[AVISO]` ante cualquier enlace externo (http/https) en el cuerpo del post fuera de «## Referencias Verificadas» y de `<figcaption>` (Manual de Estilo v1.17, § 6.4; Instrucciones de Formato v2.17, ap. 5): los enlaces institucionales y documentales solo se colocan en referencias y en las leyendas de las figuras, con la única excepción del externo que sea objeto del relato (juicio humano). Los enlaces canónicos del propio sitio (https://www.efemeridesdeaviacion.com/…) no son externos (regla 18). No computa como fallo.

Desde el 2026-09-29 el validador informa de la **extensión narrativa** del post (Manual de Estilo v1.18, § 5.10; Plantilla Maestra v2.21, regla maestra 16): imprime `[OK]` hasta 1.500 palabras —banda óptima—, un `[AVISO]` entre 1.501 y 1.550 —por encima del óptimo, dentro del tope— y otro `[AVISO]` por encima de 1.550, indicando que procede condensar. La medición abarca del comentario del `Resumen Ejecutivo` al encabezado `## Referencias Verificadas`, descontadas las etiquetas HTML. El límite inferior de la banda (1.150 palabras) es orientativo y **no** se audita. En la fotografía del commit `3778d3c3b440` (2026-09-29; 608 posts), 228 posts quedaban por debajo de 1.150 y 167 superaban el tope recomendado de 1.550. En el HEAD `cbc4443e29e3` (2026-10-06; 624 posts), el mismo conteo arroja 272 por debajo de 1.150 y 70 por encima de 1.550. La banda rige para las nuevas altas desde el 29-09-2026 y es **no retroactiva**; estas cifras describen dos fotografías del corpus y no exigen sanear retroactivamente publicaciones anteriores.

En la misma fecha el validador emite un `[AVISO]` de **repeticiones entre secciones** (Manual de Estilo v1.18, § 5, «un dato, una sección»; Plantilla Maestra v2.21, regla maestra 16): compara los 7-gramas idénticos de cada par de secciones del propio post —mismo radio que el detector de ecos `tools/eco7.py`— excluyendo `Resumen Ejecutivo` (única sección que puede anticipar el contenido), `## Referencias Verificadas` y `## Metadatos de Control`. Informa del número de 7-gramas compartidos y muestra hasta cinco ejemplos con sus secciones. Los topónimos, las denominaciones institucionales y las citas de época repetidos pueden ser legítimos, de modo que el aviso exige lectura humana y no computa como fallo; los posts previos al 29-09-2026 quedan congelados (p. ej., 1914-10-05 registra 11 coincidencias de nombres geográficos entre `Datos verificados` y `Desarrollo Cronológico`).

También desde el 2026-09-29 el validador mide la extensión de `## Metadatos de Control` (Manual de Estilo v1.18, § 10; Plantilla Maestra v2.21, regla maestra 17): `[OK]` hasta 150 palabras y `[AVISO]` por encima, con la indicación de enumerar solo nombres breves de fuentes y resumir `Discrepancias resueltas` en una línea, sin duplicar títulos, autores ni signaturas de `## Referencias Verificadas`. La mediana del corpus es de 110 palabras y 141 posts superan el tope (los peores, entre 300 y 411); las altas recientes de investigación extensa (1914-10-05, 1931-10-05, 1967-10-03) se sitúan entre 236 y 308 palabras.

Desde el 2026-10-10 el validador mide la **extensión de cada sección** (Instrucciones de Formato v2.20,
apartado «Pautas de redacción para evitar repeticiones y extensión del post»; Manual de Estilo v1.18,
§ 5.10). Imprime `[OK]` cuando las seis secciones narrativas caen dentro de su banda —`Resumen
Ejecutivo` 100–130, `## Datos verificados del evento` 140–190, `## Contexto Histórico` 380–480,
`## Desarrollo Cronológico` 300–400 con **5–7 hitos fechados**, `## Consecuencias e Impacto` 150–210
y `## Legado` 110–160— y `[AVISO]` enumerando las desviaciones en caso contrario. La medición va de
la cabecera de la sección a la siguiente, sin divisores `<hr>`, sin etiquetas HTML y sin URLs, el mismo
recorte que la extensión narrativa; si el bloque del `Resumen Ejecutivo` no está localizado, esa
comprobación se omite en lugar de contar 0. La norma **no es retroactiva** y el aviso no computa como
fallo: un post del corpus publicado queda congelado. Las exenciones se anotan en
`tools/efemerides-rangos-excepciones.txt` con la forma `<archivo>|banda:<sección>|motivo`, y se
documentan a la vez en `docs/excepciones-rangos-y-tratamientos.md`.

Fotografía del corpus en el HEAD `4ca66a3b5066` (2026-10-10; 632 posts): 603 posts presentan al menos
una sección fuera de banda y 29 son conformes; por sección, fuera de banda: `Resumen Ejecutivo` 438,
`Datos verificados del evento` 465, `Contexto Histórico` 510, `Desarrollo Cronológico` 425 más 398 con recuento de hitos
fuera de 5–7, `Consecuencias e Impacto` 443 y `Legado` 433. La regresión completa del script con la
auditoría nueva dejó 0 diferencias ajenas a ella y ningún cambio de código de salida: los 10 posts con
`FALLECE` del corpus son los mismos de antes.
Desde el 2026-11-01 el validador mide la **extensión del pie de foto**
(comprobación 15; criterio de pie telegráfico del `01-11-2026`, elevado a norma en el
estado vigente §7.53). Toma cada bloque `<figcaption class="post-caption">` del cuerpo,
descuenta las etiquetas HTML —y con ellas las URL de los `href`, que no son texto
visible— y cuenta las palabras que quedan. Imprime `[OK]` cuando el pie cae entre **20 y
30 palabras** y `[AVISO]` cuando las supera —con la indicación de describir solo qué
muestra la imagen, cuándo y su fuente, sin crónica, datos técnicos ni proceso de
selección— o cuando no llega a 20. Si el cuerpo no tiene ningún `post-caption` localizable,
emite además el aviso correspondiente. Un post con varias figuras recibe un veredicto por
cada pie.

La norma **no es retroactiva** y el aviso **no computa como fallo**: los pies ya
publicados quedan congelados y solo los incumplirían si se re-auditaran, del mismo modo que
las demás auditorías de `[AVISO]`.

Fotografía del corpus en el HEAD `49b3f51e` (2026-11-01; **697 posts**): **134** pies en
banda (19,2 %), **538** por encima de 30 palabras (77,2 %) y **25** por debajo de 20 (3,6 %);
ningún post carece de `post-caption`. Mediana del corpus: `38` palabras; media, `39,2`;
percentiles 90 y 99, `53` y `80`; máximo, `131`; mínimo, `9`. La regresión completa con la
comprobación nueva deja **0 cambios de código de salida** y **0 diferencias ajenas a ella**:
los `697` posts devuelven código `0` y ningún `FALLECE` antes y después del cambio. La cifra
de partida confirma el motivo de la norma: el pie mediano del corpus duplica el máximo que
ahora se recomienda.

Desde el 2026-11-20 el validador emite la **comprobación 17**, un `[AVISO]` léxico cuando
el cuerpo del post emplea el verbo *tomar* —o el sustantivo *toma*— para el contacto de la
aeronave con la superficie (Manual de Estilo v1.27, § 4.2 y § 13; enmienda del editor del
20-11-2026). Lo correcto es **aterrizar** en tierra, **amerizar** en el agua y **apontar** en
la cubierta de un buque, con sus sustantivos *aterrizaje*, *amerizaje* y *apontaje*; en la
Antártida se conservan *anevizaje* y *anevizar*. El patrón cubre las formas del verbo
(*toma, toman, tomaba, tomó, tomaron, tomar, tomando*) seguidas de *tierra*, de preposición
más artículo más sustantivo de superficie (*aeropuerto, aeródromo, pista, base, campo,
cubierta, portaaviones, plataforma, agua, mar, río, ría*), o de la combinación *pista de
aterrizaje*.

Quedan exentas las locuciones figuradas y los usos no aeronáuticos (*tomar el mando, tomar
nota, tomar fotografías, tomar parte, toma de decisiones, toma de aire, toma de fuerza,
tomar altura*), que el patrón descarta antes de contar. El aviso **no computa como fallo**,
porque la voz es corriente y solo el contexto decide: es el mismo criterio de lectura humana
que el aviso de «adolecer», y no el binario de «borrador». Las exenciones puntuales se anotan
en `tools/efemerides-rangos-excepciones.txt` con el fragmento `verbo-contacto`.

La norma **no es retroactiva**. Fotografía del corpus en el HEAD
`111105ceb117801e4eeb0778aa6849349025ba55` (2026-11-20; **759 posts**): **50 posts con
aviso y 56 ocurrencias** (6,6 % del corpus); los 709 restantes pasan. La regresión completa
con la comprobación nueva deja **0 cambios de código de salida** y **0 diferencias ajenas a
ella**: los posts siguen devolviendo código `0` y ningún `FALLECE` antes y después del
cambio, porque el aviso se suma a la línea de `[OK]`/`[AVISO]` sin tocar el veredicto.

Desde el 2026-11-20 el validador emite también la **comprobación 18**, un `[AVISO]` de coherencia
entre el modelo de aeronave que cita el texto y el número de motores que le atribuye (Manual de
Estilo v1.27, § 4.10 y § 13). La auditoría recorre el cuerpo por oraciones —corte en punto, punto y
coma y dos puntos—, descuenta etiquetas y URL, y trabaja sobre una **tabla mínima de modelos
unívocos**: bimotores (787, 777, 767, 757, 737, 727, A320, A330, A350, DC-3), cuatrimotores (747,
707, 377, DC-4, DC-6, DC-8, B-17, B-29, RJ85/BAe 146, Concorde), trimotores (MD-11, L-1011) y
hexamotores (B-36, B-47, Stratolaunch, An-225); el Hughes H-4 figura con ocho.

Las cifras se reconocen en dos formas: el adjetivo (*bimotor, trimotor, cuatrimotor, hexamotor*) y
el numeral seguido del sustantivo (*dos motores, cuatro turborreactores, seis turbohélices*).

La comprobación **se abstiene** —para no marcar texto correcto— en seis supuestos: cuando la
oración nombra dos modelos distintos; cuando el modelo aparece como término de comparación (*al
B-29*, *que el 747*); cuando la cifra describe una pareja o una configuración y no el total (*dos
motores radiales en configuración propulsora*); cuando la oración suma motores (*se agregaron
cuatro turborreactores*); cuando los motores proceden de otra aeronave (*seis motores recuperados
de Boeing 747*); y cuando un adjetivo de recuento se aplica a otro sujeto de la frase (*el nuevo
hexamotor hacía parecer diminuto al bombardero B-29*). También neutraliza antes de medir los
recuentos de aparatos (*tres cuatrimotores Boeing B-29*), que no son recuentos de motores.

El aviso **no computa como fallo**. Fotografía en el HEAD `5ca32099` (2026-11-20): **0 avisos**
sobre los **759** posts del corpus de verificación y **0** también sobre el alta del día, ejecutada
por separado —**760** `.md` en `_posts/`—. Las seis pasadas de calibración dejaron falsos positivos sucesivos —B-29 de
1948, El Al 1992, Boeing 777 de 1994, B-36 de 1946, 737 de 1967 y Stratolaunch de 2019— que se
resolvieron ampliando la tabla y las abstenciones, sin excluir ningún post. La regresión completa
deja **0 cambios de código de salida**: el único `FALLECE` del corpus (1886-11-14) ya fallaba con
el linter anterior.

Desde el 2026-11-25 la **auditoría 11** (enlaces internos canónicos) verifica el destino y no
solo la forma de la URL. Hasta esa fecha se limitaba a contrastar la cadena contra una expresión
regular, de modo que un enlace con el prefijo de categoría equivocado, con la fecha de otro post o
apuntando a una efeméride inexistente pasaba como `[OK]`. Ahora delega en
`tools/verifica-enlaces.py`, que comprueba cuatro cosas por enlace:

1. **Patrón canónico** con uno o varios segmentos de categoría: `/:categoría/AAAA/MM/DD/:slug.html`,
   con fecha en barras y sin guion terminal. Un post con varias categorías en el YAML publica con un
   segmento por categoría, en el orden del YAML (`/espacial/accidente/1986/01/28/…`): enlazarlo con un
   solo segmento produce 404. En el corpus de trabajo hay **9 enlaces de este tipo**, todos correctos,
   y el patrón anterior ya los admitía; lo que faltaba era comprobar que la cadena completa coincidiera
   con las categorías del destino.
2. **Categoría.** El prefijo de la URL debe coincidir con las categorías del post de destino, en orden.
3. **Fecha.** La fecha de la URL debe ser la del destino; el mensaje indica la fecha real y la URL
   canónica que corresponde.
4. **Existencia y repetición.** El slug debe existir en el corpus —si existe con otra fecha, el mensaje
   lo dice— y un enlace repetido en el cuerpo se señala como `[AVISO]`, no como fallo.

El **autoenlace** y la **fecha unida por guiones** se siguen comprobando en el propio linter, porque
estas dos reglas valen también para un post que aún no está publicado y, por tanto, no figura en el
corpus. El mensaje del autoenlace no se cuenta dos veces.

**Degradación.** Si no hay `python3` en el `PATH`, si falta `tools/verifica-enlaces.py` o si no se
localiza el corpus de posts, la auditoría imprime un `[AVISO]` con el motivo, aplica la comprobación de
forma de la versión anterior y **no aprueba en falso**: el mensaje de `[OK]` indica «solo forma: ver
aviso». También hay una guarda contra el caso peor: si el verificador no llega a emitir su línea
`SALIDA:`, se considera no ejecutado y se degrada igual.

**Alcance de la comprobación.** El verificador coteja contra el corpus local de posts, que es el que el
validador tenga a la vista (`corpus/_posts`, `_posts` o el que se fije). No consulta la red: la
verificación en producción sigue siendo del editor en el navegador, conforme al protocolo de
continuidad. Para una comprobación opcional contra el sitio publicado existe
`python3 tools/verifica-enlaces.py validar <post> --http`, que no forma parte del veredicto del linter.

**Recuento.** La auditoría 11 sigue emitiendo una sola línea `[OK]`, de modo que el número de
comprobaciones por post no cambia. La fotografía del corpus de trabajo (774 posts, HEAD `d698a9d7`,
idénticos blob por blob) da **1.592 enlaces internos distintos** —evento 914, fundacion 229,
nacimiento 209, accidente 112, espacial 103, seguridad 14, espacial/accidente 9, conmemoracion 2—,
**0 fallos** de enlace y **0 diferencias de código de salida** respecto de la versión anterior del
linter en los 774 posts. La norma **no es retroactiva**: los
posts ya publicados no se reabren.

Desde el 2026-12-02 el validador incorpora cuatro auditorías nuevas (**15**, **16**, **17** y
**18**), las cuatro en modo `[AVISO]`, que ejecutan normas ya escritas en `docs/` y hasta hoy sin
comprobación alguna. Su origen es la «Ceguera del linter ante la geometría del documento» registrada
en el Estado del 01-12-2026: todas las auditorías previas leen líneas con `grep` y **una línea en
blanco no es un token**, de modo que la separación entre bloques, la posición de la nota aclaratoria,
la acreditación del pie y el contenido del YAML escapaban al script. Ninguna de las cuatro computa
como fallo ni es retroactiva: el bloque nuevo no contiene ni una llamada a `fail()`, de modo que no
puede alterar un veredicto. Verificado sobre una muestra de `132` posts de los `794` del HEAD
`dd82e2d`: **0 diferencias de código de salida**.

**Auditoría 15 — línea en blanco tras el `<hr>`** (Plantilla Maestra v2.28, regla 13, enmienda
ratificada del 02-12-2026; Instrucciones de Formato §8.3). Emite `[AVISO]` con el recuento y la línea
de cada caso cuando una línea divisoria no va seguida de línea en blanco. El motivo es de render y no
de estilo: `<hr>` abre un bloque HTML y CommonMark absorbe en él todo el texto posterior hasta la
primera línea vacía, con lo que la cabecera y la lista siguientes se publican como texto literal; es
lo que el lector ve como «títulos pegados» y «metadatos amontonados». La línea en blanco que precede
al `<hr>` no basta. **Fotografía:** `1.223` ocurrencias en `203` posts de los `792` del corpus de
sesión. **No se incluye** ninguna comprobación de cabecera seguida de prosa: un encabezado ATX no
abre bloque HTML, el patrón es válido y así lo declara la regla 1 de la Plantilla; se comprobó en
producción sobre `1893-09-20`, que tiene diez cabeceras así y renderiza correctamente sus `<h2>` y
`<h3>`. Una versión intermedia del script llegó a vigilarlo y **no debe publicarse**.

**Auditoría 16 — posición de la nota aclaratoria** (Plantilla Maestra v2.28, «Orden de secciones»:
la nota va entre `## Referencias Verificadas` y `## Metadatos de Control`). Emite `[AVISO]` indicando
la línea del `<div class="note-box">` y las de las dos secciones que deberían acotarla, también cuando
falta alguna de ellas. **Fotografía:** `20` posts de los `792` del corpus de sesión.

**Auditoría 17 — acreditación del pie de foto** (Plantilla Maestra v2.28, «Pie de foto: modelos
válidos», cuyos tres modelos escriben `Fuente: <a href="…">`; Manual de Estilo v1.27, § 5.2;
Instrucciones de Procesar v2.19, «con el enlace al archivo de origen»; Instrucciones de Formato v2.26,
ap. 5, que reservan los enlaces documentales a `## Referencias Verificadas` y al `<figcaption>`).
Emite `[OK]` cuando todos los `<figcaption class="post-caption">` enlazan y `[AVISO]` con el recuento
y el fragmento de cada pie que acredita la fuente en texto plano. **Fotografía:** `333` de los `792`
posts del corpus de sesión.

**Auditoría 18 — `excerpt` y claves del YAML en texto plano** (Plantilla Maestra v2.28, regla 16,
enmienda ratificada del 02-12-2026). Emite `[AVISO]` con la línea y el fragmento de cada clave del
front matter que contenga etiquetas HTML. El `excerpt` se publica en `<meta name="description">` y en
los listados, donde el marcado no se interpreta y aparece literal ante el lector; la misma prohibición
rige para `title:`, `pais:`, `operator:` y `author:`. **Fotografía:** `0` casos en los `794` posts del
HEAD `dd82e2d`.

**Auditoría 19 — texto ancla de enlaces cruzados** (Instrucciones de Formato v2.27, apartado 3;
Plantilla Maestra v2.29, apartado 3; Instrucciones de Procesar v2.20, paso 5; decisión del editor del
07-12-2026). Emite `[AVISO]` con línea, motivo y texto visible del ancla, solo para patrones
léxicos explícitos en enlaces internos del cuerpo narrativo antes de `## Referencias Verificadas`.
Ignora el `<figcaption>` y las referencias bibliográficas. El filtro revisa: (a) anclas genéricas
exactas como «aquí», «ver efeméride», «leer más» o «más información»; (b) anclas que nombran la
publicación —«efeméride del…», «entrada sobre…»—; y (c) llamadas de consulta o referencias al
recurso en los últimos 140 caracteres visibles **anteriores** al enlace. El contexto no se toma de la
línea completa ni del texto posterior al enlace. El analizador admite etiquetas HTML interiores y se
limita a enlaces inline en una misma línea.

Es una **heurística de revisión**, no una evaluación semántica: no determina si la oración conserva
sentido histórico, si la relación entre los dos posts es pertinente ni si la gramática es natural;
puede omitir variantes o señalar una excepción cuando la publicación misma sea el tema. El aviso no
llama a `fail()`, no modifica `FAILS` ni el código de salida y es **no retroactivo**. La cifra del
corpus es de candidatos, no de infracciones confirmadas.

**Fotografía exploratoria:** HEAD `f0144b55d48234ceff3ed497706dafecbb0f4534`, `807` posts: `40`
alertas candidatas en `31` posts —`26` anclas con etiqueta de publicación, `3` genéricas y `11`
contextuales (`5` referencias explícitas a la publicación y `6` marcos de consulta); tres anclas
exactamente «ver efeméride» aparecen en dos posts. Al retirar el chequeo que asociaba frases de la
línea completa, el post de 1947 con el ancla `RB-45C` dejó de recibir un aviso espurio. No se hizo
revisión manual exhaustiva de las `40` alertas. La regresión de salida sobre una muestra de ocho posts
representativos —incluido ese control— dejó **0 diferencias de código de salida** entre los linters
anterior y nuevo; no se ejecutó la regresión completa del linter sobre los `807` posts.

**Auditoría 20 — URL repetida dentro de un mismo compartimento** (Instrucciones de Formato v2.28, apartados 3
y 5; Manual de Estilo v1.28, §§ 6.3 y 6.4; Plantilla Maestra v2.30, regla maestra 5 y apartado de enlaces
cruzados; orden del editor del 12-12-2026). Emite `[AVISO]` cuando la misma URL aparece **dos veces dentro de
la lista de `## Referencias Verificadas`** o **dos veces dentro de un mismo `<figcaption>`**. Dos salidas `[OK]`
acompañan al resto de las comprobaciones: «sin URL repetida dentro de la lista» y «sin URL repetida dentro del
propio `<figcaption>`».

**No compara el pie con la lista de referencias.** Esa coincidencia la exige la norma —el pie acredita la fuente
de la imagen y la lista reúne las fuentes del post— y declararla duplicación fue justamente el error de lectura
que la enmienda corrige. El defecto que la auditoría nombra es el otro: repetir la misma fuente dentro de un mismo
compartimento. No llama a `fail()`, no altera `FAILS` ni el código de salida y es **no retroactivo**.

**Fotografía:** HEAD `be1b7eb3ea536a50360065980348451f6f53ed3e`, `823` posts: `0` con URL repetida en la lista
de referencias y `0` con URL repetida en un mismo pie. Regresión completa de los `823` posts contra el linter
anterior: **0 diferencias de código de salida**. El control sintético —duplicar un `<li>` en `1956-11-08`— dispara
el aviso con la URL duplicada, de modo que la comprobación discrimina.

**Nota sobre las cifras.** Las fotografías de 15, 16 y 17 se midieron sobre los `792` posts del corpus
de la sesión (`3c5a4b3`), que no incluye las altas de `1832-02-18` ni `1913-02-14`; ambas, auditadas
por separado, dan `[OK]` en las cuatro comprobaciones. El HEAD vigente es `dd82e2d`, con `794` posts.
Para reproducir cualquier cifra hay que construir un corpus que contenga HEAD completo, porque el
script resuelve `SCRIPT_DIR/../corpus/_posts` antes que otras rutas y un corpus incompleto produce
falsos `FALLECE` de enlace muerto.

Las cuatro admiten lectura humana y se documentan con sus cifras conforme a las normas de
mantenimiento 2 y 3. Su incorporación **no crea norma**: §7.2.11 establece que el linter es
herramienta de la Puerta de Entrega y no rector, de modo que las comprobaciones solo pueden nacer de
preceptos ya escritos, que es el caso una vez ratificada la enmienda de la Plantilla del 02-12-2026.

## Normas de mantenimiento

1. Todo cambio del script debe contrastarse con los seis rectores vigentes.
2. Si cambian nombres de cabeceras, categorías, gradientes, dimensiones, enlaces —incluido el criterio de texto ancla—, reglas D1-a/D2-a o las bandas de extensión y repetición, debe actualizarse el script en el mismo flujo autorizado por el editor. Toda auditoría nueva que afecte a normas no retroactivas nace en modo `[AVISO]` y se documenta aquí con sus cifras de corpus. Las demás normas de mantenimiento se conservan sin cambio.
3. El encabezado debe indicar las versiones rectoras contra las que fue auditado.
4. Las excepciones nuevas deben documentarse simultáneamente en el registro humano y en el archivo legible por máquina.
5. El linter debe ejecutarse después de la última edición. Si el post cambia luego, se renueva el timestamp y se vuelve a ejecutar.
6. `APROBADO` acredita conformidad estructural automatizada, no veracidad histórica ni suficiencia de licencias.

Desde el 2026-10-21 —y calibrada íntegramente el **2026-10-22** en `awk` POSIX
sin dependencias de `bash 4+` para garantizar compatibilidad nativa en macOS y
Linux— el validador emite un `[AVISO]` (auditoría 12) por **cada ocurrencia** en
`title:`/`excerpt:` del YAML, en el cuerpo del post o en la `Nota aclaratoria`
que exprese una **distancia temporal anclada al presente** (Manual de Estilo
v1.22, § 5.9; Plantilla Maestra v2.25, regla maestra 9). El analizador evalúa
todas las oraciones de cada sección (sin detenerse en la primera mención de
`años`), reconoce cifras en guarismos y en letra —incluidos los apócopes
masculinos `un` y `veintiún`, giros como «A X años de…», «casi / más de /
durante X años», edades vivas («cumple X años») y «Un siglo después» sin fecha
histórica—, descarta edades entre paréntesis, fallecimientos o jubilaciones
fechados, duraciones operativas cerradas, «X años antes» y conmemoraciones
pasadas con fecha completa explícita («los días 4 y 5 de enero de 2026»), y
admite exenciones expresas en `tools/efemerides-rangos-excepciones.txt`.
Fotografía verificada sobre el corpus completo en el HEAD `0c8d5eaf4e14`
(2026-10-22; **663 posts**): **117 posts** y **132 ocurrencias** detectadas
(`98` del núcleo base + `8` con apócope `un`/`veintiún` + `4` de edad viva/giro
directo/siglo + `6` aproximaciones por decena + `1` de cincuentenario en `2026`;
`0` falsos positivos en los otros `546` posts y **0 cambios de código de
salida** en los `663` posts). El aviso guía y verifica el saneamiento por
tandas del corpus sin computar como fallo estructural.

Desde el 2026-10-22 el validador emite un `[AVISO]` (auditoría 13) cuando el
`title:` o `excerpt:` del YAML o la prosa del post —incluida la `Nota
aclaratoria` y excluido el listado bibliográfico de `## Referencias
Verificadas`— contienen un **título de realeza, nobleza o dignidad
caballeresca/tradicional con mayúscula inicial ante nombre propio o
denominación nobiliaria** (*Rey*, *Reina*, *Emperador*, *Emperatriz*, *Zar*,
*Káiser*, *Príncipe*, *Princesa*, *Infante*, *Duque*, *Marqués*, *Conde*,
*Vizconde*, *Barón*, *Lord*, *Lady*, *Sir*, *Sultán*, *Emir*, *Jeque*…; Manual
de Estilo v1.22, § 4.3, decisión **D1-c**; Plantilla Maestra v2.25, regla
maestra 5; Instrucciones de Formato v2.24). El filtro descarta la mayúscula
posicional de inicio de enunciado, los sobrenombres antonomásticos (*Barón
Rojo*, *Rey del Café*, *Reina de los Cielos*, *Lady Lindy*), los nombres
propios de aeronaves, premios, instituciones o infraestructuras (*Lucky Lady*,
*Emperador Kanishka*, *Copa del Rey*, *Fundación Infante de Orleans*,
*Aeropuerto Reina Sofía*), los topónimos (*Puerto Príncipe*, *Duque de Caxias*,
*río Sir Daria*, *sector El Conde*) y los antropónimos homónimos, y admite
exenciones expresas en `tools/efemerides-rangos-excepciones.txt`. Fotografía
del corpus en el HEAD `ef6d75235e30` (2026-10-22; 661 posts): **14 posts** y
**34 ocurrencias** residuales (`Sir` 18 en 10 posts, `Lord` 8 en 3 posts,
`Lady` 4 en 2 posts y `Conde del Jarama` 4 en 1 post; 0 ocurrencias en
mayúscula de *rey*, *reina*, *emperador*, *zar*, *conde Zeppelin*, *marqués* o
*jeque*). La regresión completa sobre los 661 posts dejó **0 cambios de código
de salida** y **0 diferencias ajenas a la auditoría 13**; el post del
`1943-10-26` (Do 335) pasa con `0` avisos y `0` fallos.
La norma **no es retroactiva**: los 14 posts previos quedan congelados.

Desde el 2026-10-25 el validador comprueba además el **marcado de la sección de
referencias** (auditoría 14; Plantilla Maestra v2.25, regla maestra 14, y hoja de
estilos del sitio `assets/css/main.css`). Tres comprobaciones, todas en modo
`[AVISO]` y **no retroactivas**:

1. `[OK] Referencias: envoltorio normativo <div class="references">` cuando la
   sección abre con el envoltorio del patrón de la casa; en su defecto, aviso
   `Referencias sin el envoltorio`.
2. Aviso cuando el envoltorio usa una **clase ajena a la hoja de estilos**
   (`references-box` u otra): `main.css` solo define `.references`, de modo que
   la sección se publica sin caja ni borde y con viñetas. El escaneo abarca
   únicamente las clases que aparecen **antes de la primera entrada** de la
   lista, para no confundir el envoltorio con la `note-box` de la nota
   aclaratoria posterior.
3. Aviso cuando las entradas van en **lista Markdown** (viñeta o numeración) en
   lugar de `<li>` dentro de `<ul>`: el patrón de la casa es
   `<div class="references"><ul><li>…</li></ul></div>`.

Fotografía del corpus en el HEAD `fbc8d8024f46` (2026-10-25; **672 posts**):
**665** con el envoltorio normativo, **7** sin él —`1895-01-02`, `1907-10-10`,
`1927-10-15`, `1956-10-10`, `1967-10-18`, `1976-10-06` y `2019-10-18`, de los
que cuatro llevan además lista Markdown—, **0** con clase ajena y **11** avisos
nuevos en total. La regresión completa sobre los 672 posts deja **0 cambios de
código de salida** (662 con código 0 y los mismos 10 con código 1 que antes de
la auditoría) y **0 diferencias ajenas a la auditoría 14**. La corrección del
`1979-10-31` y de las tres altas afines del `24-10`, publicada en los commits
`f9c1e4dc` y `fbc8d80`, se adelantó a la herramienta y por eso ya no figura
entre los avisos. La norma **no es retroactiva**: los 7 posts previos quedan
congelados.

Desde el 2026-11-16 el validador incorpora la **enmienda presidencial de la regla D1-a**
(comprobación **16**, modo `[AVISO]`, **no retroactiva**; Manual de Estilo v1.26 § 4.3,
Plantilla Maestra v2.28 regla maestra 5, Instrucciones de Formato v2.26):

1. Retira `Presidente` de `CIVIL_RE` en la comprobación de cargos civiles en minúscula (D1-a),
   de modo que `Presidente` y `Presidenta` como jefes de Estado ante nombre propio dejan de
   emitir `[FALLECE]`. Los demás cargos civiles (`Vicepresidente`, `Ministro`, `Canciller`,
   `Gobernador`, `Alcalde`, `Secretario`, `Embajador`, `Senador`, `Diputado`, `Director`,
   `Gerente`) mantienen la exigencia de minúscula ante nombre propio salvo excepción D1-b.
2. Emite `[AVISO]` en comprobación **16** cuando `title:` o `excerpt:` del YAML, el cuerpo
   narrativo o la `Nota aclaratoria` —excluido el listado bibliográfico de
   `## Referencias Verificadas`, las etiquetas HTML y las URL— contienen `presidente` o
   `presidenta` en minúscula seguidos inmediatamente de palabra con mayúscula inicial, y
   permite excepciones en `tools/efemerides-rangos-excepciones.txt` para presidencias de
   entidades civiles no estatales.

Fotografía del corpus en el HEAD `5770364266e2` (2026-11-16; **744 posts**): **664** posts
`[OK]`, **80** posts con **118 ocurrencias** en minúscula de jefes de Estado (todas
`presidente [Nombre]`, `0` `presidenta`) y **1** ocurrencia exenta en
`1961-10-20-fundacion-ifatca-controladores-aereos.md` (`presidente Hans`, cargo directivo de
asociación civil en IFATCA). La regresión completa de la versión anterior contra la nueva en
los `744` posts arroja **0 cambios de código de salida** y **0 diferencias ajenas a la
enmienda**, con el efecto esperado en `1911-11-30-primer-presidente-en-vuelo.md`, donde
`Presidente Aviador` deja de activar la excepción de `CIVIL_RE` al salir `Presidente` de esa
lista y el pie de foto en línea 15 recibe el nuevo `[AVISO]` sobre `presidente Francisco`. La
norma **no es retroactiva**: los 80 posts previos quedan congelados hasta que se revisen por
otro motivo.

## Guardia de layout de workspace (2026-12-22)

Para evitar la creación accidental de `en-proceso/` dentro de `sesion-efemerides-XXXXXX/` o
la duplicación del directorio `_posts/` bajo `/home/user/` (`docs/protocolo-continuidad-sesiones.md`,
§ 7), `tools/efemerides-linter.sh` ejecuta antes del veredicto las comprobaciones siguientes:

1. **Ruta del post auditado (`[FALLECE]`):** si la ruta resuelta coincide con
   `*/sesion-efemerides-*/en-proceso/*`, falla en cualquier sistema operativo.
2. **Solo cuando existe `/home/user` (silencioso en macOS y CI):**
   - `[FALLECE]` si existe algún `/home/user/sesion-efemerides-*/en-proceso`.
   - `[FALLECE]` si `find /home/user -maxdepth 4 -type d -name '_posts' ! -path '*/.git/*' ! -path '*/node_modules/*'` devuelve más de un directorio.
   - `[AVISO]` si hay archivos o carpetas distintos de `post` e `img` directamente en `/home/user/en-proceso/`.
   - `[AVISO]` si quedan directorios residuales `/tmp/eco7-*` sin eliminar.

En un workspace limpio no imprime líneas adicionales (`0` cambios en el recuento de `[OK]` y
`0` cambios en los códigos de salida) y respeta `--solo-rangos` a través de `fail()`.
