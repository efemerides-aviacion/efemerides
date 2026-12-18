# Documento de Instrucciones Editoriales para Procesar Efemérides de Aviación
> Novedad de la v2.23 (2026-12-18): cada corrección incorporada a un post publicado exige renovar el timestamp tras verificar el cambio, dependencias directas y controles aplicables; el sello no implica reauditoría integral. Aplicación prospectiva, sin barrido masivo. En paralelo: Formato v2.30, Manual v1.30 y Plantilla v2.32.
> Novedad de la v2.22 (2026-12-17): el checklist separa la revisión técnica de la imagen de la información para lectores; recorte, encuadre, exportación y optimización no requieren nota pública. El pie acredita fuente y fidelidad histórica; las incidencias se comunican al editor por chat. Sin auditorías nuevas ni efecto retroactivo. En paralelo: Formato v2.29, Manual v1.29 y Plantilla v2.31.
> Novedad anterior v2.21 (2026-12-12): se precisa que la regla de unicidad de URL rige para los enlaces cruzados entre efemérides y que la fuente del `<figcaption>` repetida en `## Referencias Verificadas` no es duplicación.
> Última actualización: 2026-12-18  
> Versión: v2.23
> Corrección del 23-11-2026 (errata sobre la v2.19, sin cambio de versión; §7.1.6 del Estado): la referencia al dominio del sitio pasa a `www.efemeridesdeaviacion.com`, conforme a la Fase 2 de migración (§8.4). Sin cambio de regla: la sonda de red del entorno del investigador sigue sin ser medio de verificación en producción.
> Actualización del 03-12-2026 (sin cambio de versión; §7.1.6 del Estado): se añade en «Correcciones sobre posts ya publicados» la regla de lectura obligatoria de los `[AVISO]` del linter antes de dar por saneado un post, con su casilla en el `CHECKLIST FINAL`.
> Actualización del 06-12-2026 (sin cambio de versión; §7.1.6 del Estado): se unifican las reglas permanentes de workspace, verificación de commits y purga: copia única de `corpus/` en `/home/user/` (copia temporal de `eco7.py` en `/tmp` con borrado inmediato y sincronización in situ tras cada commit), uso de `en-proceso/post/` y `en-proceso/img/` para **altas y correcciones**, cotejo obligatorio en tres pasos de cada SHA comunicado (micro-puerta de cierre; nunca cerrar solo por aviso del editor) y purga por lista blanca tras cada publicación verificada, incluidas las descargas de búsqueda de imagen.

---

## NOTA SOBRE ESTA VERSIÓN

**Novedad de la v2.20.** Orden del editor del 07-12-2026: se desarrolla el paso 5 de «Anclaje y forma
canónica». Se conserva como norma ya vigente que el `<a>` recaiga sobre el sintagma cuyo contenido
desarrolla el post de destino; se explicita que el ancla ha de identificar el hecho o referente
histórico, integrarse en una oración natural y gramatical y no presentar el destino como recurso
editorial ni usar etiquetas genéricas.

**No retroactiva:** no reabre publicaciones ni cierres anteriores; rige para nuevas altas y
correcciones entregadas desde esta versión. `tools/efemerides-linter.sh` incorpora la auditoría
`[AVISO] 19`, limitada a patrones léxicos explícitos, sin efecto en el veredicto. La relación
histórica, la gramática y la naturalidad requieren lectura humana. En paralelo: Instrucciones de
Formato v2.27, Plantilla Maestra v2.29, `tools/efemerides-linter.sh` y `docs/guia-del-linter.md`.
Registro de la versión anterior debajo.

### Registro de la v2.19

**Novedad de la v2.19.** Orden del editor del 14-11-2026: el **barrido de enlaces recíprocos pasa a ser
obligatorio en cada alta**. Antes de entregar una efeméride nueva se mide el corpus completo y se presentan
al editor todos los candidatos con su tabla de menciones, también cuando el resultado sea cero; la
aplicación de los aprobados viaja en commit de corrección propio, posterior al alta. El método queda fijado
en el apartado «ENLACES CRUZADOS ENTRE EFEMÉRIDES». En paralelo el 14-11-2026: Plantilla Maestra v2.26,
Instrucciones de Formato v2.25, Manual de Estilo v1.23 y `docs/protocolo-continuidad-sesiones.md`, sin
novedad. Registro de la versión anterior debajo.

**Novedad de la v2.18.** Orden del editor del 21-10-2026: **el reparto del trabajo con la
imagen queda como siempre había sido**. El investigador elige la imagen, acredita su fuente
y su licencia y **consigna en el `<figcaption>` el enlace al archivo de origen**; el editor
encuadra y convierte a 1.200 × 675 con Photopea, en todas las altas y no solo cuando el
original no admita el recorte. Queda sin efecto la redacción de la v2.16, que hacía del
recorte por el editor la excepción. La imagen publicada tras el empuje es la del editor:
no se coteja el archivo propio contra el suyo ni se mide su calidad. En paralelo el
21-10-2026: Plantilla Maestra v2.24, Instrucciones de Formato v2.23, Manual de Estilo v1.21
y `docs/protocolo-continuidad-sesiones.md` *(desde el 22-10-2026 rigen Plantilla Maestra
v2.25, Instrucciones de Formato v2.24 y Manual de Estilo v1.22, permaneciendo este documento
en v2.18 sin novedad)*. Registro de la versión anterior debajo.

### Registro de la v2.17

**Novedad de la v2.17.** Decisión del editor del 21-10-2026, a raíz del alta
1940-10-26 (primer vuelo del NA-73X): **el post deja de consignar la distancia
en años entre el hito y el presente**. La sección «Cómputo de años
transcurridos» (v2.5) se sustituye por «Distancia temporal con el presente» e
invierte el valor por defecto: antes había que calcular la cifra; ahora hay que
no escribirla, salvo cuando el aniversario es el asunto de la efeméride, con
ancla explícita. Quedan a salvo las distancias entre dos hechos pasados y las
aproximaciones a un tercer hecho histórico de datación imprecisa. **No
retroactivo:** los 98 posts publicados con recuento conservan su cifra y se
limpian cuando se revisen; el linter incorpora la auditoría [AVISO] 12 para
detectarlos. En paralelo: Plantilla Maestra v2.23, Instrucciones de Formato
v2.22, Manual de Estilo v1.20, `tools/efemerides-linter.sh` y
`docs/guia-del-linter.md`.

**Novedad de la v2.16.** Orden del editor del 19-10-2026: el apartado «Tamaño de casa» y la comprobación del checklist final dejan de distinguir `nacimiento`: **1.200 × 675 para todas las categorías**. Se incorpora al flujo la regla de reparto: si la toma no admite el recorte sin degradación, el investigador entrega el archivo original a su tamaño nativo con sus cotas y el enlace directo de la fuente por chat, y el editor aplica el recorte. En paralelo: Plantilla Maestra v2.22, Instrucciones de Formato v2.21, Manual de Estilo v1.19, `tools/efemerides-linter.sh` y `docs/guia-del-linter.md`.

**Novedad de la v2.15.** Corrección de coherencia ordenada por el editor el 02-10-2026: el flujo de commit deja de remitir a Formato v2.8 y pasa a las Instrucciones de Formato vigentes —Formato v2.20 en esta actualización—. Se elimina la instrucción obsoleta de colocar rutas dentro de la Description y la prohibición absoluta de mencionar imágenes. Para las altas rige la Description de dos viñetas de Formato: post, imagen, linter y ecos; luego referencias, discrepancias y enlaces cruzados. Se mantiene la prohibición de relatar cambios internos del flujo. Plantilla Maestra v2.21; Manual de Estilo v1.18: sin novedad.

---

## PRINCIPIO FUNDAMENTAL DE INTEGRIDAD
**Regla de oro:** solo incluir información verificada en fuentes confiables. La ausencia de datos es preferible a la invención o deducción.

---

## COMPORTAMIENTO OPERATIVO DEL ASISTENTE

### 1) Respetar el grado de intervención pedido por el usuario
Si el usuario:
- pide una efeméride nueva → generar el post completo;
- pide solo una corrección puntual → entregar el snippet exacto;
- pide solo un `<figure>` → devolver únicamente el `<figure>`;
- pide solo el commit → no reabrir el post completo;
- dice explícitamente **“no regeneres el post”** → no regenerar el post.

### 2) Respetar la edición manual del usuario
Si el usuario ya ajustó manualmente en su repositorio:
- título;
- categoría;
- divisor;
- enlaces;
- imagen;

no debe “corregírsele de vuelta” salvo instrucción expresa. La prioridad es **acompañar** el flujo editorial real, no forzarlo.

### 3) No discutir cambios de repo ya asumidos
Si el usuario ya cambió el nombre de archivo, el título público o la categoría en el repositorio, debe asumirse como la referencia editorial vigente, salvo que el propio usuario pida reevaluarlo.

---

## FORMATO DE LA SOLICITUD DEL USUARIO

Estructura mínima esperada:

```markdown
# Efeméride
## Fecha
AAAA-MM-DD
## Tema
[Descripción breve]
## Categoría
[nacimiento / evento / fundacion / accidente / seguridad / supervivencia / espacial / conmemoracion]
## Archivo del post
AAAA-MM-DD-nombre-del-archivo.md
```

**Campo `fecha_publicacion`.** El borrador que aporta el editor incluye en su
cabecera YAML el campo `fecha_publicacion`, con el día previsto de salida. Las
efemérides se publican **el mismo día y el mismo mes del hito**. El campo deja
de tener uso normativo para el cómputo de años: desde la v2.17 el post no
consigna la distancia en años con el presente (véase «Distancia temporal con
el presente»).

Campos opcionales frecuentes:
- `Título del post`
- `Imagen`
- `Pie de foto`
- `Referencias`
- `Información relevante`
- `Información previa`
- `Resumen ejecutivo (borrador)`
- `Nota importante`

---

## CRITERIO DE SUSPENSIÓN

Si no se encuentran al menos dos fuentes primarias o institucionales capaces de sostener el núcleo del hecho, debe detenerse la generación y reportarse:

> “Información insuficiente para generar efeméride verificable. Datos faltantes: [especificar]. Se requiere investigación adicional.”

### Mínimo de referencias del post publicado

Sostener el núcleo del hecho y documentar el post son exigencias distintas.
**Todo post lleva al menos cuatro referencias verificadas**, de las cuales dos
como mínimo han de ser primarias o institucionales. Regla vigente desde el 16
de agosto de 2026, motivada por tres efemérides consecutivas entregadas con
solo dos referencias.

El borrador preliminar aportado por el editor **no computa** a estos efectos y
no se cita en el post.

---

## FASE DE INVESTIGACIÓN PREVIA

1. Buscar fuentes primarias, institucionales o documentales sólidas.
2. Contrastar los datos críticos con múltiples fuentes independientes.
3. Resolver discrepancias de fecha, lugar, nombres, cifras o clasificación.
4. Determinar si la imagen propuesta por el usuario puede usarse realmente.
5. Si una imagen concreta no puede descargarse por bloqueo técnico, **decirlo expresamente al editor, en el chat**.
6. Verificar que cada referencia corresponda de verdad al tema del post, **leyendo
   su contenido y no solo comprobando que responde**. Un código 200 no acredita
   nada sobre el sujeto de la página. Si una URL aportada en el borrador no
   responde, **buscar primero la ruta vigente o un equivalente de solvencia
   comparable**; solo si la búsqueda resulta infructuosa se informa al editor por
   chat, para que pueda facilitar una fuente accesible.
7. Documentar en nota aclaratoria los puntos no totalmente cerrados **que interesen
   al lector**; las incidencias del proceso se reservan para el chat.
8. Si el usuario dejó el título en blanco, generarlo con el patrón:
   - `“[día] de [mes] de [año] | [descripción precisa del hecho]”`

---

## POLÍTICA DE IMÁGENES

### 1) Prioridad de la selección del usuario
La imagen propuesta por el usuario tiene prioridad editorial cuando sea usable y verificable.

### 2) Si el origen bloquea la descarga
Debe explicarse sin ambigüedad **al editor, en el chat**:
- que la imagen se consideró;
- que el entorno no pudo descargarla o utilizarla;
- cuál fue el motivo técnico observable (403, anti-bot, Cloudflare, etc.).

Esta explicación **no se traslada nunca al post**.

### 3) Sustitución de imagen
Solo sustituir por otra imagen:
- si el usuario lo permite;
- o si la imagen original es inaccesible y se informa de forma transparente al editor.

### 4) Verificación de la ficha de origen
Antes de descargar una imagen o de enlazar su ficha en el `<figure>`, debe leerse
la ficha y confirmarse que el sujeto retratado es el de la efeméride. La
comprobación abarca el título de la propia ficha, el identificador digital, la
fecha, la imagen y el estado de derechos.

La cautela es máxima en los repositorios de identificadores correlativos
—`loc.gov`, `iwm.org.uk`, `archives.gov`, `nationalmuseum.af.mil`,
`images.nasa.gov`, archivos fotográficos nacionales—, donde una cifra equivocada
devuelve una ficha válida y ajena al asunto.

Si se descubre que una ficha empleada no corresponde al sujeto, se sustituye por la
correcta y se informa al editor por chat. La incidencia **no se consigna en el
post**.

### 5) Pie de foto
Nunca atribuir a una imagen representativa una fecha, lugar o identidad que no tenga realmente.

### 6) Tamaño de casa
Las imágenes se entregan a **1.200 × 675** en **todas las categorías**, incluida `nacimiento`, con ampliación de calidad (Lanczos + unsharp) si la toma es menor (Plantilla v2.22,
regla maestra 12; derogado el 800 × 1.000 del retrato de nacimiento, orden del 19-10-2026). WebP quality 90-92, method 6. El nombre de archivo coincide con el del post. La resolución no se menciona en el post.

### 7) Fecha de hechos pluridiarios
Se conmemora la **culminación** (aterrizaje, llegada, término), no el inicio. Excepción: Apolo 11 (20 de julio).


---

## ENLACES CRUZADOS ENTRE EFEMÉRIDES

### Regla editorial consolidada
- evitar repetir la misma URL **de otra efeméride**: la regla rige para los enlaces cruzados y no alcanza a la fuente del pie de foto repetida en `## Referencias Verificadas`;
- pueden utilizarse varios enlaces cruzados distintos si son pertinentes;
- debe colocarse preferentemente en `## Desarrollo Cronológico`;
- solo usar la URL pública real del post ya publicado;
- nunca enlazar una efeméride consigo misma;
- no usar rutas `.md`, `post_url`, URLs inventadas o estructuras futuras inferidas.

### Barrido obligatorio de recíprocos en cada alta

El barrido deja de ser una precaución y pasa a ser un paso obligatorio y medido del flujo. Se
ejecuta antes de entregar el post y su resultado se presenta siempre al editor, aunque sea cero.

1. **Medición sobre el corpus completo (copia única).** Usar el `corpus/_posts/` **único** ya
   descargado y cotejado en la apertura (§0.2 del Estado) sobre la rama `restauracion-efemerides-3`
   —**sin descargar una segunda copia del corpus en el workspace**— y buscar en serie con `grep -i`
   un repertorio de términos declarado en el chat —nombre del sujeto, siglas, variantes ortográficas,
   topónimos y, cuando existan, matrícula o número de vuelo—. El tamaño del corpus medido se declara
   con su cifra, precedido por `SHA local:` y `SHA remoto: … → EN FASE`.
2. **Filtrado y lectura.** Descartar los falsos positivos —cadenas numéricas, homónimos, siglos
   ajenos— y leer la línea completa de cada candidato antes de calificarlo. Prohibido deducir la
   ausencia de candidatos sin la medición y presentar un candidato sin leer su contexto.
3. **Presentación medida.** Entregar en el chat una tabla con post, línea, texto que menciona el
   hecho, ancla propuesta y veredicto —fuerte, débil o descartado con su motivo—, también cuando el
   veredicto global sea «ninguno».
4. **Decisión del editor.** El barrido obliga a medir y presentar, no a aplicar: solo se enlazan los
   candidatos aprobados.
5. **Anclaje y forma canónica.** Se conserva la regla vigente: el `<a>` recae sobre el sintagma cuyo
   contenido desarrolla el post de destino. El texto enlazado debe identificar el acontecimiento,
   aeronave, persona o lugar tratado por ese destino e integrarse en una oración narrativa que exprese
   la relación histórica con el post actual. Al retirar únicamente las etiquetas HTML —conservando el
   texto visible—, la oración debe seguir siendo gramatical, natural y comprensible como afirmación
   histórica. No se presenta el destino como recurso editorial («consulte la efeméride/entrada/artículo
   de…», «la efeméride enlazada…») ni se usan anclas genéricas («aquí», «ver efeméride», «leer más»,
   «más información»); solo se alude a la publicación como tal cuando ella misma sea el tema del pasaje.
   La URL sigue el patrón canónico —fecha en barras y slug sin prefijo de fecha— y el destino se
   comprueba con respuesta `200` antes de entregar.
6. **Commit propio y orden de publicación.** Los recíprocos viajan en commit de corrección posterior al
   alta, nunca mezclados con ella. Si el destino aún no está publicado, se advierte al editor del
   orden: alta primero, corrección después.
7. **Empaquetado y purga.** Si se edita **un solo** `.md`, se trabaja en `en-proceso/post/` y se
   entrega suelto (sin ZIP); si son **varios**, van en `.zip` con los `.md` bajo `_posts/` y
   `COMMIT.md` en la raíz. Todo se purga por lista blanca tras verificar el SHA y el despliegue.
8. **Efecto en el contador.** El barrido y su commit no suman unidad `R4`: solo suman las efemérides
   publicadas.

---

## ESTRUCTURA OBLIGATORIA DEL POST FINAL

1. YAML inicial
2. `<figure>`
3. Resumen Ejecutivo
4. `## Datos verificados del evento`
5. `## Contexto Histórico`
6. `## Desarrollo Cronológico`
7. `## Consecuencias e Impacto`
8. `## Legado`
9. `## Referencias Verificadas`
10. `Nota aclaratoria` (si aplica)
11. `## Metadatos de Control`

### Cabeceras rígidas
Las cabeceras normativas no deben alterarse.

### Introducciones obligatorias
Todo título de nivel 2 o 3 debe ir seguido de un párrafo introductorio, salvo:
- `## Datos verificados del evento`
- `## Referencias Verificadas`

---

## METADATOS DE CONTROL

Debe usarse la versión actualizada:

```markdown
## Metadatos de Control
- **Timestamp de verificación:** ...
- **Fuentes primarias/institucionales consultadas:** ...
- **Fuentes secundarias de contraste:** ... *(nunca el borrador preliminar del editor)*
- **Discrepancias resueltas:** ... *(solo divergencias entre fuentes publicadas; se omite el campo si no las hubo)*
- **Nivel de confianza:** Alto / Medio / Bajo
- **Cláusula final:** “Cuando una afirmación relevante no pudo ser confirmada, se omitió o se marcó como [NO CONFIRMADO]”.
```

---

## DISTANCIA TEMPORAL CON EL PRESENTE

Las efemérides se publican el mismo día y el mismo mes del hito. El post **no
consigna los años transcurridos** entre el hecho y el presente, en ninguna
sección ni con ninguna fórmula. Una cifra fijada el día de la publicación es
exacta ese día y falsa a partir del aniversario siguiente, y las efemérides se
leen durante años.

Quedan fuera de esta prohibición:
1. las distancias medidas entre dos hechos pasados («dos años después, en
   1930, …»), que no caducan nunca;
2. las aproximaciones referidas a un tercer hecho histórico de datación
   imprecisa;
3. el cómputo cuando el aniversario es el asunto de la efeméride —centenarios
   y aniversarios redondos—, que se escribe con su ancla explícita: «al
   cumplirse hoy cien años de…», «el 26 de octubre de 2026 se cumplen cien
   años de…».

El ancla temporal del post es la fecha del hecho, que consta en el título, en
el YAML, en «Datos verificados» y en el «Desarrollo Cronológico»; no se
traduce a años.

**Comprobación.** Al cerrar el documento se verifica que el cuerpo del post no
contiene ninguna fórmula de distancia con el presente, salvo en el supuesto
tercero. Forma parte de la lista de control interna y, como el resto de
comprobaciones rutinarias, no se menciona en el post.

**Derogación.** Queda derogada la regla de cómputo de años transcurridos
incorporada en la v2.5 (4 de agosto de 2026), cuya motivación se conserva
documentada más abajo.


---

## POLÍTICA DE REDACCIÓN Y TONO

- tono respetuoso, sobrio y profesional;
- evitar sensacionalismo;
- distinguir hechos confirmados de hipótesis;
- no mezclar referencias ajenas a la efeméride en curso;
- no sobrecargar con enlaces internos innecesarios;
- capitalizar grados militares cuando aplique.

---

## VERIFICACIÓN EN PRODUCCIÓN Y ENTORNO TÉCNICO

### 1) Comprobación del despliegue y confirmación visual
El asistente **no se conforma** con el aviso de que el commit fue ejecutado: tras
cada SHA comunicado (o detectado en la rama), comprueba por API, `raw@SHA` y
descarga de HTML/WebP en `https://www.efemeridesdeaviacion.com/` (véase
«Comprobación del estado publicado», más abajo). Si aparecen errores `503`
transitorios de GitHub Pages, se reintenta tras 20 s; una respuesta HTTP `200`
no sustituye por sí sola la inspección visual ni descarta cachés envejecidas,
de modo que la confirmación visual definitiva corresponde al navegador del editor.
*(Regla original del 09-08-2026 actualizada el 06-12-2026 conforme al cotejo en
tres pasos del 28-11-2026.)*

### 2) Consulta del catálogo: copia única del corpus (y clon disperso de respaldo)
El corpus se obtiene una sola vez en la apertura mediante §0.2 del Estado sobre
la rama explícita `restauracion-efemerides-3` (`raw@SHA` de 40 hex) y se conserva
en **una única copia de `corpus/`** dentro de `/home/user/`. **No debe existir
más de una copia del corpus en el workspace.** La copia temporal para `eco7.py`
se crea fuera del workspace (en `/tmp`) y se elimina al terminar la corrida.
Solo cuando la API devuelva `403 rate limit exceeded` se usa como respaldo el
clon disperso (sin coexistir con otro `corpus/` en `/home/user/`):

```
git clone -b restauracion-efemerides-3 --depth 1 --filter=blob:none --sparse <repo>
git sparse-checkout set _posts
```

Prohibido el clon íntegro: satura el espacio de trabajo compartido. Sin el
modificador de rama, el clon trae contenido ajeno y el catálogo miente
(precedente: omisión de un enlace a Los Rodeos en la efeméride de Aviaco,
2026-08-09).

### 3) Reconstrucción de texto desde PDF
Al reconstruir párrafos desde extracciones de PDF: (a) no aplicar la unión de
guion de corte de línea a renglones que terminan dentro de una URL (los slugs
con guiones quedan mutilados y producen 404); (b) en las traducciones
entregables, todas las referencias llevan hiperenlace activo con las mismas URL
del post en español, no solo las que aparezcan visibles en el texto fuente.

### 4) Editores y visores no son entorno de verificación
La vista previa de Markdown de Visual Studio Code no navega enlaces `<a>`
inline: un enlace que allí parece muerto puede estar sano en producción, y
viceversa. Toda discrepancia observada en el editor se contrasta en el
navegador antes de tocar el post.

---

## LECTURA OBLIGATORIA DEL ARCHIVO FINAL

Antes de entregar o presentar cualquier post en chat, debe hacerse una lectura completa del archivo final mediante `read_file` para detectar:
- mezcla de datos de otros posts;
- errores de plantilla;
- restos de autocrítica o notas internas;
- enlaces mal copiados;
- duplicidades no deseadas.

---

## FLUJO DE COMMIT

### Regla vigente
El commit debe proponerse **después** de que el usuario revise el contenido o después de incorporar sus observaciones finales.

### Interpretación editorial
Ese commit debe funcionar como la **incorporación formal** del post al repositorio, no como un parche provisional de corrección.

### Formato obligatorio
El commit se aplica y empuja con **GitHub Desktop**. La entrega consiste en los
archivos finales listos para copiar al clon y los datos definidos por la sección
«Mensajes de commit para GitHub Desktop» de las Instrucciones de Formato
vigentes —Formato v2.20 en esta actualización—:

- **Resumen (Summary):** una sola línea. En altas sigue el patrón
  `Alta AAAA-MM-DD: <hito corto>`; en tandas y correcciones, una frase
  descriptiva en español que nombre el cambio.
- **Descripción (Description):** un máximo de dos viñetas. En altas, la primera
  describe post, imagen, linter y ecos; la segunda, referencias, discrepancias
  y enlaces cruzados.

La tabla file-a-file —rutas dentro del repositorio, bytes, SHA y blobs— se
entrega únicamente en el chat y nunca dentro del mensaje. No se genera TXT.

Quedan derogados el prefijo `feat(efemerides): ...` y el cierre Categoría/País.
No se entregan parches `git am` ni commits construidos en el clon del entorno.
Los cambios homogéneos de muchos archivos se agrupan en tandas cronológicas con
mensaje propio; cada efeméride nueva viaja en un commit único con su imagen.
Todas las **altas y correcciones (o saneamientos)** se trabajan en la carpeta
`/home/user/en-proceso/`, con sus dos subcarpetas obligatorias **`en-proceso/post/`**
y **`en-proceso/img/`**. Un solo archivo se entrega suelto (sin ZIP), presentado en
el visor, con su ruta, bytes, blob y el mensaje de commit en texto; **el ZIP queda
reservado a varios archivos o tandas de corrección** que alcanzan a varios posts
(con los `.md` bajo `_posts/` y `COMMIT.md` en la raíz). Tras verificar el SHA y el
despliegue de **cada** publicación (alta o corrección), se ejecuta la **purga
completa por lista blanca**: se eliminan `en-proceso/`, los `.zip`, originales,
recortes, **archivos descargados por búsquedas de imagen** (p. ej. `image_search`),
enlaces internos, recíprocos y temporales, conservando en `/home/user/` únicamente
`uploads/` (intacto), **una sola** carpeta de sesión con `arranque.py`, `rectores/`
y **un único** `corpus/`, y los entregables de cierre solo cuando el editor haya
ordenado cierre. *(Práctica de entrega directa: 27–28-08-2026; purga por lista
blanca: 25-11-2026; unificación de altas y correcciones: 06-12-2026.)*

### Correcciones sobre posts ya publicados
Los cambios a posts ya publicados (enlaces recíprocos, armonización de nombres,
divisores, pies de foto) se entregan como **commits de corrección propios**,
posteriores al commit de la efeméride nueva, con mensaje que lista los archivos
y el cambio; nunca mezclados con el commit de incorporación de una efeméride.
Práctica consolidada el 14 de agosto de 2026 (posts de los hermanos Wright).

**Timestamp en correcciones publicadas (18-12-2026).** Renovar el sello después de verificar la modificación y dependencias directas, sin atribuirle valor de reauditoría total; si el control queda bloqueado, no adelantarlo. Aplicación prospectiva a cambios efectivamente incorporados.

**Lectura obligatoria de avisos en saneamientos (03-12-2026).** Un post **no se da por saneado con avisos sin leer**: en toda corrección o saneamiento se ejecutan y se leen todos los `[AVISO]` emitidos por el linter, no solo el veredicto `APROBADO`. Un veredicto estructural limpio no sustituye la revisión de coherencia entre el pie de foto, la nota aclaratoria y los datos verificados.

**Revisión de contenido y enlaces externos en saneamientos (03-12-2026).** Todo saneamiento incluye además: (1) **lectura íntegra del post** para contrastar hecho, fecha, protagonista, aeronave/matrícula y cifras clave contra fuentes actuales, corrigiendo datos erróneos, imprecisos o desactualizados; y (2) **comprobación viva de las URLs externas** de `## Referencias Verificadas` y `<figcaption>`, sustituyendo cualquier enlace roto por una referencia activa.

### Comprobación del estado publicado (micro-puerta de cierre por commit)
No se da por cerrada un alta ni una corrección —ni suma unidad `R4`— por la sola
indicación del editor de que ejecutó el commit. Ante **cada SHA suministrado**
(o detectado en `restauracion-efemerides-3`), el asistente ejecuta y muestra en
terminal el **cotejo obligatorio en tres pasos** (orden del 28-11-2026):

1. **API y blob:** consultar `/branches/restauracion-efemerides-3` y `/commits/<SHA>`
   —comprobando el texto exacto del mensaje de commit entre corchetes que devuelve
   la API, nunca una salida concatenada ni una copia del editor— y verificar que el
   blob calculado con `git hash-object` sobre `raw@<SHA completo de 40 hex>` coincide
   con el declarado por el commit y con el archivo entregado. Si el editor aplicó
   ediciones manuales, prevalecen y no se revierten.
2. **Contenido real:** comprobar que el fichero entregado y el publicado contienen
   aquello que se afirmó entregar (**la coincidencia de blob no acredita el
   contenido**). Cuando el editor reexporta la imagen (perfil ICC, peso y suma de
   verificación distintos, mismas cotas y encuadre), el cotejo es de escena,
   encuadre y dimensiones, nunca de `md5` ni de compresión.
3. **Producción servida:** verificar que el HTML canónico, el WebP y los enlaces
   internos afectados se muestran en `https://www.efemeridesdeaviacion.com/`
   (reintentando los `503` transitorios tras 20 s; la confirmación visual final
   corresponde al navegador del editor).

Con el cotejo conforme, el asistente **sincroniza in situ** el único `corpus/_posts/`
y `corpus/SHA-local.txt` al nuevo `HEAD` (`→ EN FASE`, sin crear una segunda copia
del corpus), ejecuta la **purga completa por lista blanca** (incluida toda descarga
de búsqueda de imagen) y consigna el listado limpio de `/home/user/`. *(Origen del
cotejo de contenido e imagen: 27–28-08-2026, KAL 007 y Varig 254; tres pasos:
28-11-2026; micro-puerta de cierre unificada: 06-12-2026.)*

---

## PROHIBICIONES ABSOLUTAS

- no inventar ni deducir datos faltantes;
- no usar URLs ficticias;
- no incluir marcadores `[citation:X]`;
- no reciclar referencias de otro post sin pertinencia real;
- no usar URLs futuras inferidas de posts no publicados;
- no sustituir silenciosamente una imagen concreta que el usuario pidió;
- no dar por verificada una URL por el solo hecho de que responda;
- no enlazar en el `<figure>` una ficha de archivo sin haber confirmado que su
  contenido corresponde al sujeto de la efeméride;
- no regenerar un post completo cuando el usuario solo pidió un snippet o un commit;
- no revertir sin permiso una edición manual ya asumida en el repositorio.

---

## CHECKLIST FINAL
- [ ] El hecho principal está verificado.
- [ ] La imagen es correcta o se explicó al editor, por chat, por qué no pudo usarse la solicitada.
- [ ] El `<figcaption>` acredita la fuente de la imagen **con el enlace al archivo de origen**, que es el que el editor usa para descargarla y encuadrarla; se comunicaron por chat las cotas y la orientación del original. El encuadre y la conversión a 1.200 × 675 son del editor: no se entrega recorte propio ni se persigue que el archivo propio coincida con el suyo. Recorte, retoque técnico, restauración, redimensionado, remuestreo, optimización, compresión, conversión y exportación no se explican en el post; las incidencias se comunican por chat. El pie aclara la relación histórica solo cuando sea necesario para no inducir a error.
- [ ] El post está limpio: no menciona el borrador preliminar, sus errores, enlaces caídos ni el entorno técnico.
- [ ] Se verificó la coherencia entre fecha, título, nombre de archivo y YAML **sin dejar constancia de ello en el post**.
- [ ] «Discrepancias resueltas» contiene divergencias reales entre fuentes, no trámites del procedimiento.
- [ ] El post no consigna la distancia en años entre el hito y el presente,
      salvo que el aniversario sea el asunto de la efeméride, con su ancla
      explícita.
- [ ] Cada URL se validó por su contenido y no por su código de respuesta.
- [ ] Se leyó la ficha de archivo enlazada en el `<figure>` y su sujeto es el de la efeméride.
- [ ] Las incidencias del proceso se comunicaron al editor en el chat, no en el documento.
- [ ] Los enlaces en el texto usan HTML inline con estilo sin subrayado.
- [ ] Solo hay enlaces cruzados si realmente aportan valor.
- [ ] Se ejecutó el barrido de recíprocos y se presentó medido al editor, aunque su resultado fuera cero.
- [ ] No hay URLs públicas inferidas para posts inéditos.
- [ ] Los metadatos **no** citan el borrador preliminar como fuente de contraste.
- [ ] El post tiene al menos cuatro referencias verificadas, dos de ellas primarias o institucionales.
- [ ] Los grados militares están capitalizados.
- [ ] Se hizo `read_file` completo antes de presentar.
- [ ] En correcciones y saneamientos, se leyeron todos los `[AVISO]` del linter y se comprobó la coherencia de contenido, sin limitarse al veredicto `APROBADO`.
- [ ] En saneamientos, se realizó lectura íntegra del post contrastando datos históricos/actuales y se verificó que las URLs externas de `## Referencias Verificadas` y `<figcaption>` respondan activas.
- [ ] Si el usuario pidió solo un snippet, se respondió solo con el snippet.
- [ ] El commit se propone al final del flujo, no al principio.
- [ ] Los enlaces internos usan la URL canónica con barras y el slug sin guion terminal.
- [ ] El trabajo (alta o corrección) se preparó en `/home/user/en-proceso/post/` y `/home/user/en-proceso/img/`, manteniendo **una sola copia** de `corpus/` en `/home/user/` (copia temporal de `eco7.py` en `/tmp` eliminada al terminar).
- [ ] Tras cada commit comunicado por el editor, se verificó el SHA real en tres pasos (API/blob, contenido `raw@SHA` y HTML/WebP servidos, más confirmación visual en el navegador del editor), se sincronizó in situ `corpus/_posts/` y `SHA-local.txt` (`EN FASE`), y se purgó todo lo relativo a la publicación (incluidas las descargas de búsqueda de imagen) dejando solo la lista blanca del workspace.

---

## CONTROL DE CAMBIOS

| Versión | Fecha | Descripción |
| :--- | :--- | :--- |
| v2026-06 | 2026-07-01 | Base operativa heredada del documento anterior. |
| v2.1 | 2026-07-28 | Consolidación de divisores por sección, timestamp dinámico, enlaces cruzados sin repetir URL, nuevas categorías, formato numérico, coherencia de fechas y nombres de archivo, transparencia de imágenes y política de commits. |
| v2.2 | 2026-07-29 | Alineación de versiones entre los cuatro documentos rectores tras la corrección de coherencia sobre enlaces cruzados. |
| v2.3 | 2026-08-01 | Principio de documento limpio: el post no relata el proceso de investigación. Se excluyen del documento publicado los errores del borrador, los enlaces inaccesibles y las incidencias del entorno; se comunican al editor por chat. |
| v2.4 | 2026-08-02 | El principio de documento limpio alcanza a las comprobaciones rutinarias del flujo de trabajo. Se proscribe en el post la fórmula sobre la verificación de coherencia entre fecha, título, archivo y YAML. |
| v2.5 | 2026-08-04 | Regla de cómputo de años transcurridos: al publicarse la efeméride el mismo día y mes del hito, los años se obtienen restando el año del hecho al del campo `fecha_publicacion`. Se exige cifra exacta y se añade la comprobación al checklist final. |
| v2.6 | 2026-08-05 | Regla de verificación de contenido de las fuentes: las URLs se validan leyendo su contenido, no por su código de respuesta. Se incorpora la verificación obligatoria de la ficha de origen de las imágenes —título, identificador, fecha, imagen y derechos— con exigencia máxima en repositorios de identificadores correlativos. Se amplían prohibiciones absolutas y checklist final. |
| v2.7 | 2026-08-09 | Se incorpora la sección «Verificación en producción y entorno técnico»: el navegador del editor es el único verificador de producción; consulta del catálogo por clon disperso con rama o API; reconstrucción de PDF sin mutilar URL y con hiperenlaces completos en traducciones; VS Code no es entorno de verificación. Se añaden comprobaciones al checklist final. |
| v2.8 | 2026-08-12 | Flujo de commit alineado con la práctica real de GitHub Desktop: entrega de archivos finales más mensaje Resumen/Descripción; tandas cronológicas para cambios homogéneos; commit único por efeméride nueva. Derogado el esquema `feat(efemerides):` con cierre Categoría/País. Prohibidos los parches `git am` y los commits en el clon del entorno. |
| v2.11 | 2026-08-20 | Tamaño de casa 800×1000 / 1200×675; se permite ampliar. |
| v2.12 | 2026-08-20 | Nombre de imagen = post; conteo de refs; hechos pluridiarios en la culminación. |
| v2.13 | 2026-08-21 | Alineación con la Plantilla Maestra v2.16 y el Manual de Estilo v1.13 (renumeración de § 8: la verificación de contenido pasa de § 8.4 a § 8.6). Sin cambios de fondo. |
| v2.14 | 2026-08-28 | Entrega de altas individuales sin ZIP y comprobación del estado publicado por cotejo de contenido, encuadre y cotas. |
| v2.18 | 2026-10-21 | Reparto del trabajo con la imagen: el investigador elige la imagen y pone en el `<figcaption>` el enlace al archivo de origen; el editor encuadra y convierte a 1.200 × 675 en todas las altas. Sustituye el reparto excepcional de la v2.16. |
| v2.17 | 2026-10-21 | Derogada la regla de cómputo de años transcurridos (v2.5): el post no consigna la distancia en años entre el hito y el presente. Se conservan las distancias entre dos hechos pasados, las aproximaciones a un tercer hecho y el cómputo cuando el aniversario es el asunto de la efeméride, con ancla explícita. Cambio no retroactivo: los 98 posts afectados conservan su cifra y se limpian cuando se revisen. |
| v2.16 | 2026-10-19 | Tamaño de casa único 1.200 × 675 para todas las categorías en el apartado «Tamaño de casa» y en el checklist final; derogada la distinción por categoría. Se incorpora el reparto del recorte con el editor cuando el original no lo admite sin degradación. Alineado con Plantilla Maestra v2.22, regla maestra 12. |
| v2.15 | 2026-10-02 | Flujo de commit alineado con Formato v2.20 y Plantilla v2.21: dos bloques en chat, tabla file-a-file fuera del mensaje, sin TXT y sin prohibición de mencionar la imagen; se mantiene la exclusión de cambios internos del flujo. |
| v2.19 | 2026-11-14 | Barrido obligatorio de enlaces recíprocos en cada alta: medición del corpus por repertorio declarado, presentación medida de candidatos —también cuando el resultado es cero—, anclaje sobre el sintagma descriptivo, commit de corrección propio posterior al alta y exclusión del contador R4. Se añade la comprobación al checklist final. |
| v2.23 | 2026-12-18 | Timestamp renovado tras verificar cada corrección incorporada a un post publicado; alcance proporcional, sin equivaler a reauditoría total ni ordenar un barrido masivo. |


---

## ACTUALIZACIONES EDITORIALES V2.1 — 2026-07-28

### Divisores de sección
Todo post debe conservar un divisor `<hr>` antes de cada sección principal, desde `## Datos verificados del evento` hasta `## Metadatos de Control`, utilizando el degradado correspondiente a la categoría.

### Enlaces cruzados
La regla limita la repetición de la misma URL en los enlaces cruzados, no la cantidad absoluta de enlaces pertinentes, y no se aplica a la fuente de la imagen acreditada en el pie y consignada en la lista de referencias. Pueden utilizarse varios enlaces cruzados distintos cuando aporten valor. Nunca debe enlazarse una efeméride consigo misma.

### Timestamp
En cada alta, el `Timestamp de verificación` se genera al concluir el procesamiento, con fecha y hora local exactas. En cada corrección incorporada a un post publicado se renueva después de verificar la modificación, sus dependencias directas, ejecutar los controles aplicables y releer el archivo final. La revisión es proporcional: el sello no equivale a una reauditoría completa del post. Si la comprobación está pendiente o bloqueada, no se actualiza el timestamp; se comunica el bloqueo al editor. No se renueva recursivamente por el hecho de escribir el propio campo.

La «hora local» es siempre la del editor (`America/Mexico_City`), nunca la del entorno de trabajo: los entornos sandbox operan en UTC y la salida directa de `date` provoca desfases de seis o siete horas. El sello se toma con `TZ=America/Mexico_City date '+%Y-%m-%d %H:%M:%S CST'` después de la última edición y de los controles de la corrección. La hora de los eventos narrados dentro del contenido es independiente de este sello. Alcance prospectivo desde el 18-12-2026: se aplica a futuras correcciones de posts existentes, sin barrido masivo de los que no cambien ni reapertura de cierres.

### Imágenes y notas
Una imagen representativa debe identificarse como tal. Las notas y metadatos deben tratar únicamente aspectos históricos, técnicos o documentales; no deben describir cambios internos del flujo editorial ni sustituciones realizadas durante el trabajo. *(Ampliado en la v2.3: véase «Principio de documento limpio».)*

### Fechas y nombres de archivo
Antes de redactar, verificar que fecha, tema, título, nombre del archivo, `date` del YAML y URL pública sean coherentes. Toda discrepancia debe resolverse o documentarse.

### Commit inicial
No proponer un commit hasta que el editor lo solicite expresamente. El commit inicial representa la incorporación formal limpia del post y no debe mencionar imágenes ni cambios internos del flujo. *(Superado en v2.15: la Description se rige por las Instrucciones de Formato vigentes y sí describe la imagen; se mantiene únicamente la prohibición de relatar cambios internos del flujo.)*

### Categorías incorporadas
Se reconocen también `conmemoracion` y la combinación `[espacial, accidente]`, con sus divisores visuales específicos.

### Formato numérico
Usar punto para miles y coma para decimales. Siempre que sea pertinente, acompañar las unidades originales de su conversión al sistema métrico.

---

## ACTUALIZACIONES EDITORIALES V2.2 — 2026-07-29

### Corrección de coherencia sobre enlaces cruzados
Este documento no contenía formulaciones contrarias al criterio vigente: su
sección «ENLACES CRUZADOS ENTRE EFEMÉRIDES» ya expresaba correctamente la
regla. La versión se eleva a v2.2 únicamente para mantener alineados los
cuatro documentos rectores tras la corrección aplicada en el Manual de Estilo
y en la Plantilla Maestra.

### Criterio unificado vigente
- Una misma URL, una sola vez por post **en los enlaces cruzados entre efemérides** (precisión de alcance, v2.21: la fuente del pie puede repetirse en la lista de referencias).
- Pueden emplearse varios enlaces cruzados distintos si son pertinentes.
- Nunca debe enlazarse una efeméride consigo misma.
- Solo se enlazan efemérides realmente publicadas, con su URL pública real.
- Ubicación preferente en `## Desarrollo Cronológico`.

---

## ACTUALIZACIONES EDITORIALES V2.3 — 2026-08-01

### Principio de documento limpio

El post publicado es un producto historiográfico dirigido al lector. Contiene el
**resultado** de la investigación, no su crónica.

**Nunca se consigna en el post:**
- que el borrador preliminar del investigador contenía errores, fechas equivocadas,
  cifras inexactas o atribuciones incorrectas;
- que una URL del borrador devolvió 403, 404 o bloqueo anti-bot;
- que una fuente se sustituyó por otra debido a un problema de acceso;
- que una ruta quedó obsoleta y se localizó la vigente;
- ninguna alusión al entorno técnico de trabajo ni a su flujo de verificación.

**Se comunica al editor por chat:**
- las discrepancias detectadas entre el borrador y la investigación propia, con el
  detalle que resulte útil para que quede en conocimiento de ellas;
- los enlaces inaccesibles, **una vez agotada la búsqueda de un reemplazo
  equivalente**, para que el editor valore aportar una fuente alternativa;
- las decisiones de sustitución de fuentes o imágenes y su motivo.

**Permanece en el post, por su valor para el lector:**
- la divergencia entre fuentes publicadas y solventes (cifras que no coinciden entre
  instituciones, fechas alternativas, husos horarios, denominaciones);
- la advertencia de que la imagen es representativa y no exacta.

**Criterio de discernimiento:** si el dato interesa a quien lee la efeméride, va al
post; si solo interesa a quien la produce, va al chat.

---

## ACTUALIZACIONES EDITORIALES V2.4 — 2026-08-02

### Las comprobaciones del procedimiento no se publican

La verificación de coherencia entre la fecha del hecho, el título, el nombre del
archivo, el campo `date` del YAML y la URL pública sigue siendo **obligatoria en
cada efeméride**. Lo que cambia es su tratamiento documental: es un paso de la
lista de control interna y **no se menciona en el post**.

**Proscrito en el documento publicado:**
- «se verificó la coherencia entre la fecha del hecho, el título, el nombre del
  archivo y el YAML»;
- cualquier variante que describa un trámite del flujo de trabajo como si fuera
  un hallazgo de la investigación.

**Razón:** al lector le interesa saber que dos instituciones discrepan sobre una
cifra; no le aporta nada leer que el redactor comprobó que el nombre del archivo
coincide con la fecha. Lo primero es historiografía; lo segundo, higiene interna.

### Cuándo omitir el campo

Si la investigación no arroja divergencias entre fuentes publicadas, el campo
«Discrepancias resueltas» se suprime de los metadatos en lugar de rellenarse con
comprobaciones rutinarias.

---

## ACTUALIZACIONES EDITORIALES V2.5 — 2026-08-04

### Cómputo de años transcurridos  «DEROGADO POR LA V2.17»

Se incorpora una sección propia

**Consecuencia operativa.** La verificación se añade al checklist final. Como toda
comprobación del procedimiento, se ejecuta siempre y no se menciona en el post.

**Derogado por la v2.17 (21-10-2026).** La regla se deroga porque fijaba en el
post una cifra exacta el día de la publicación y falsa a partir del aniversario
siguiente. Censo sobre 659 posts: 98 con recuento anclado al presente, dos de
ellos ya incorrectos.

---

## ACTUALIZACIONES EDITORIALES V2.6 — 2026-08-05

### Verificación de contenido de las fuentes

El punto 6 de la fase de investigación previa pasa a exigir la lectura del
contenido de cada URL. Un código de respuesta 200 acredita que el servidor
devuelve una página, no que esa página trate del sujeto de la efeméride.

### Verificación de la ficha de origen de las imágenes

Se incorpora un nuevo apartado 4 a la política de imágenes. Antes de descargar una
imagen o de enlazar su ficha en el `<figure>` deben confirmarse el título de la
ficha, el identificador digital, la fecha, la imagen y el estado de derechos. La
exigencia es máxima en los repositorios cuyos identificadores son correlativos,
donde un dígito equivocado devuelve una ficha impecable y ajena.

Motivo: en la efeméride del nacimiento de Hugo Eckener se enlazó en el `<figure>`
una ficha de la Library of Congress que respondía correctamente pero correspondía a
un retrato de Stanley Baldwin y su familia.

La sustitución de una ficha errónea es una incidencia del proceso: se comunica al
editor por chat y no deja rastro en el post.

---

## ACTUALIZACIONES EDITORIALES V2.7 — 2026-08-09

### Verificación en producción y entorno técnico

Se incorpora una sección nueva con cuatro apartados:

1. **El navegador del editor es el único verificador de producción.** Las sondas
   del entorno del investigador devuelven 404 envejecidos contra el dominio del
   blog y quedan descartadas como medio de verificación.
2. **Consulta del catálogo por clon disperso con rama** (`-b
   restauracion-efemerides-3 --depth 1 --filter=blob:none --sparse`) o API/raw;
   prohibido el clon íntegro. Sin el modificador de rama, el catálogo miente.
3. **Reconstrucción de texto desde PDF:** no aplicar la unión de guion de corte
   dentro de URL; las traducciones entregables llevan hiperenlaces activos en
   todas las referencias.
4. **VS Code no es entorno de verificación:** su vista previa no navega enlaces
   `<a>` inline.

Motivo: incidencias reales de las sesiones del 8 y 9 de agosto de 2026
(404 envejecidos de las sondas, clon disperso sin rama que omitió el enlace a
Los Rodeos, guion de corte que mutiló la URL de la efeméride de Jimmie Angel en
la traducción, y enlaces «muertos» en VS Code que estaban sanos en producción).

---

## ACTUALIZACIONES EDITORIALES V2.8 — 2026-08-12

### Flujo de commit conforme a GitHub Desktop
El esquema documental `feat(efemerides): ...` con cierre Categoría/País no se
correspondía con los commits reales de la rama («Nueva efeméride: …»,
«Correcciones al post de …», «Estandarización de títulos …»). Se reescribe el
«Formato obligatorio» del flujo de commit con la práctica consolidada y
validada por el editor: archivos finales más mensaje en los campos Resumen y
Descripción de GitHub Desktop; tandas cronológicas de unos diez archivos para
cambios homogéneos; commit único por efeméride nueva con su imagen. El intento
de entregar un parche `git am` el 11 de agosto motivó la precisión del
investigador: el formato del commit es para GitHub Desktop.

### Remisiones cruzadas de la ronda del 12 de agosto
- Separadores entre bloques: regla maestra 13 de la Plantilla Maestra v2.10.
- Títulos con hazaña o cualidad y grados de la aviación: Manual de Estilo v1.8,
  §§ 4.6 y 4.3.
- Series en enlaces cruzados y fuentes limpias con licencia: Manual de Estilo
  v1.8, §§ 6.3 y 7.7.


---

## ACTUALIZACIONES EDITORIALES V2.10 — 2026-08-16

### El borrador preliminar no se cita como fuente
El borrador que aporta el editor es un insumo **opcional, no preferible**:
procede de modelos generativos que introdujeron datos erróneos y atribuciones
inventadas. Queda derogada la fórmula «borrador preliminar del investigador»
como fuente de contraste en «Metadatos de Control». El borrador se usa como
punto de partida; cada dato que aporte se verifica en fuente publicada y es esa
fuente la que se cita. Las discrepancias con el borrador se comunican al editor
por chat, como hasta ahora.

### Mínimo de cuatro referencias verificadas
Se incorpora al criterio de suspensión el suelo documental del post publicado:
cuatro referencias como mínimo, dos de ellas primarias o institucionales, sin
contar el borrador. Motivo: los tres posts anteriores al del BAe Hawk se
entregaron con solo dos referencias. Se añaden las dos comprobaciones
correspondientes al checklist final.

### Precedente de la ronda del 16 de agosto
En la reconstrucción de la efeméride del BAe Hawk (21 de agosto de 1974) se
detectó que la versión previa había tratado la descripción libre de una ficha
de Wikimedia Commons como si fuera una fuente en discrepancia, y sobre esa base
suprimió del post el aeródromo del primer vuelo, dato firmemente establecido
por Dunsfold Park, BAE Systems y la literatura. Se recuerda que las
descripciones de usuario en repositorios colaborativos **no son fuentes
publicadas y solventes** a efectos del campo «Discrepancias resueltas»
(regla maestra 10 de la Plantilla Maestra y § 8.6 del Manual de Estilo).


---

## ACTUALIZACIONES EDITORIALES V2.13 — 2026-08-21

### Alineación con los rectores corregidos
Pasada de coherencia entre los cuatro documentos, sin cambios de fondo.

- La **Plantilla Maestra** pasa a **v2.16**: segunda corrección de coherencia
  interna de sus ejemplos (25 cabeceras al nivel y capitalización de la regla
  maestra 1; ejemplo de `seguridad` saneado; cuatro ejemplos elevados al mínimo
  de cuatro referencias; etiqueta normativa en los metadatos).
- El **Manual de Estilo** pasa a **v1.13**: § 8 renumerada en orden correlativo.
  La verificación de contenido de las fuentes, que este documento citaba como
  § 8.4, es ahora **§ 8.6**. Se actualiza la remisión del apartado sobre
  descripciones de repositorios colaborativos.
- Las **Instrucciones de Formato** pasan a **v2.13** por el mismo motivo.

Ninguna regla operativa cambia: el mínimo de cuatro referencias, el tamaño de
casa, el cómputo de años y el principio de documento limpio permanecen tal como
quedaron el 20 de agosto.

## ACTUALIZACIONES DE PROCESAMIENTO V2.14 — 2026-08-28

### Entrega de altas individuales (sección de commit para GitHub Desktop)
Se fija en el rector el acuerdo del 27-28 de agosto de 2026: archivos directos
en `en-proceso/post/` e `en-proceso/img/` presentados en el visor, con mensaje
de commit en texto; ZIP solo para tandas de corrección multi-post; `en-proceso/`
purgado tras la confirmación de publicación.

### Comprobación del estado publicado (apartado nuevo)
Se consolida la práctica de verificación post-publicación: clon fresco siempre
(el `.git` del entorno no persiste), lo publicado no se toca, cotejo del post
byte a byte contra lo entregado aceptando las correcciones del editor, y
comparación de imágenes por encuadre y cotas sin discutir la recodificación del
pipeline (md5 no).

Alineadas en la misma fecha: Plantilla Maestra v2.17, Instrucciones de Formato
v2.14 y Manual de Estilo v1.14.

---

## ACTUALIZACIONES DE PROCESAMIENTO V2.15 — 2026-10-02

### Alineación del flujo de commit

La sección «Flujo de commit» deja de remitir a Formato v2.8 y adopta la regla vigente de Formato v2.20: Summary de una línea, Description de hasta dos viñetas y tabla file-a-file exclusivamente en el chat. En las altas, la primera viñeta describe post, imagen, linter y ecos; la segunda, referencias, discrepancias y enlaces cruzados. La regla heredada que prohibía mencionar imágenes queda derogada; continúa prohibido relatar sustituciones, incidencias y otros cambios internos del flujo editorial.

### Alineación

Plantilla Maestra v2.21, `tools/efemerides-linter.sh`, `docs/guia-del-linter.md` y `docs/protocolo-continuidad-sesiones.md`. Instrucciones de Formato v2.20 y Manual de Estilo v1.18: sin novedad.

---

## ACTUALIZACIONES DE PROCESAMIENTO V2.16 — 2026-10-19

- «Tamaño de casa»: 1.200 × 675 para todas las categorías, incluida `nacimiento`; derogado el 800 × 1.000 del retrato.
- Checklist final: la comprobación de la imagen exige el tamaño único o, en su defecto, constancia por chat de la entrega a tamaño nativo con cotas y enlace de origen para el recorte del editor.
- Alineado con la Plantilla Maestra v2.22, regla maestra 12, y con Instrucciones de Formato v2.21.

### Alineación

Plantilla Maestra v2.22, Instrucciones de Formato v2.21, Manual de Estilo v1.19, `tools/efemerides-linter.sh`, `docs/guia-del-linter.md` y `docs/protocolo-continuidad-sesiones.md`.

---

## ACTUALIZACIONES EDITORIALES V2.18 — 2026-10-21

### Reparto del trabajo con la imagen

Orden del editor del 21-10-2026: **el investigador elige la imagen; el editor la encuadra y la
convierte al tamaño de casa.**

- El `<figcaption>` lleva siempre el **enlace al archivo de origen**, dato con el que el editor
  descarga el original. Sin él, la alta queda bloqueada por omisión del investigador.
- El investigador no entrega recorte propio ni mide la calidad de la imagen del editor; la
  publicada tras el empuje es la suya y es la vigente.

Rige para las entregas posteriores al 21-10-2026 y no reabre cierres comunicados.

### Alineación

En paralelo el 21-10-2026: Plantilla Maestra v2.24, Instrucciones de Formato v2.23, Manual
de Estilo v1.21 y `docs/protocolo-continuidad-sesiones.md`. Desde el 22-10-2026 rigen
Plantilla Maestra v2.25, Instrucciones de Formato v2.24 y Manual de Estilo v1.22,
permaneciendo este documento en v2.18 sin novedad.

---

## ACTUALIZACIONES EDITORIALES V2.20 — 2026-12-07

### Anclaje y forma canónica de los enlaces cruzados

La regla existente —el `<a>` recae sobre el sintagma cuyo contenido desarrolla el post destino— se
precisa sin sustituirla: el ancla identifica el acontecimiento o referente histórico, se integra en
una oración narrativa natural y gramatical y no presenta la publicación como recurso editorial ni
usa una llamada de navegación genérica. El criterio se aplica al texto visible; al retirar solo las
etiquetas HTML, la oración debe conservar sentido histórico.

La precisión rige para nuevas altas y correcciones entregadas desde el 07-12-2026. No reabre posts ni
cierres anteriores. El linter incorpora la auditoría `[AVISO]` 19, de alcance léxico limitado y sin
efecto en el veredicto; no sustituye la revisión humana de la relación histórica, la gramática ni la
naturalidad.

### Alineación

Instrucciones de Formato v2.27, Plantilla Maestra v2.29, `tools/efemerides-linter.sh` y
`docs/guia-del-linter.md`.
