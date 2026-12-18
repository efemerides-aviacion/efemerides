# Instrucciones de formato de salida para efemérides
> Última actualización: 2026-12-18  
> Versión: v2.30
> Corrección del 23-11-2026 (errata sobre la v2.26, sin cambio de versión; §7.1.6 del Estado): el patrón canónico de los enlaces internos pasa a `https://www.efemeridesdeaviacion.com/…`, conforme a la Fase 2 de migración de dominio (§8.4). Solo se sustituye el prefijo; la fecha en barras, el slug sin guion terminal y el orden de categorías del YAML no cambian.

---

## NOTA SOBRE ESTA VERSIÓN

**Novedad de la v2.30 (2026-12-18).** Se establece que toda corrección incorporada a un post publicado renueva su timestamp después de verificar el cambio y sus dependencias directas; el sello no implica una reauditoría integral ni activa una actualización masiva del corpus. Aplicación prospectiva a correcciones desde esta fecha. En paralelo: Manual v1.30, Plantilla Maestra v2.32 e Instrucciones de Procesar v2.23.


**Novedad de la v2.29 (2026-12-17).** El pie de foto acredita la fuente y aclara la relación
histórica solo cuando haga falta para no inducir a error. No narra operaciones de producción ni
requiere informar de recorte, encuadre, retoque técnico, restauración, redimensionado, optimización,
compresión, conversión, exportación o diferencias de peso/bytes. Si una alteración material pudiera
presentar como evidencia algo no acreditado, se evita esa falsa apariencia con una etiqueta general
de ilustración/recreación no documental —solo cuando esté autorizada y sea suficiente— o no se usa
la imagen. No amplía la autorización para generar imágenes. Sin cambios de linter ni efecto retroactivo.
En paralelo: Plantilla Maestra v2.31, Manual de Estilo v1.29 e Instrucciones de Procesar v2.22.

**Novedad de la v2.28.** Orden del editor del 12-12-2026: se precisa el **ámbito de la regla de
unicidad de URL** y se declara expresamente que la acreditación de la fuente de la imagen **no es
un enlace cruzado**. El artículo «una misma URL, una sola vez por post» rige para los enlaces
cruzados entre efemérides —los que apuntan a otra efeméride del proyecto— y no alcanza a la
coincidencia entre la URL de la fuente citada en el `<figcaption>` y la misma fuente consignada en
`## Referencias Verificadas`, que la norma vigente exige en ambos lugares. Se añade al apartado 5
la regla de no duplicación de fuente dentro de cada compartimento. Motivo: el epígrafe del apartado
3, que habla solo de enlaces cruzados, inducía a aplicar la unicidad a todo el archivo; en el alta
`1917-10-24` esa lectura errónea llevó a suprimir una referencia legítima.

**No retroactiva:** no reabre publicaciones ni cierres anteriores. No añade auditorías a
`tools/efemerides-linter.sh` ni altera sus códigos de salida. En paralelo: Plantilla Maestra v2.30,
Manual de Estilo v1.28 e Instrucciones de Procesar v2.21. `docs/guia-del-linter.md`,
`docs/protocolo-continuidad-sesiones.md` y el resto de los anexos: sin novedad.

### Registro de la v2.27

**Novedad de la v2.27.** Orden del editor del 07-12-2026: se precisa la redacción del texto ancla de
los enlaces cruzados. El `<a>` recae sobre el sintagma descriptivo que identifica el destino y se
integra en una oración histórica, natural y gramatical; se excluyen las llamadas editoriales a abrir
la publicación y las anclas genéricas. La precisión se incorpora al apartado 3 de «Enlaces
cruzados entre efemérides».

**No retroactiva:** no reabre publicaciones ni cierres anteriores; rige para las nuevas altas y las
correcciones entregadas desde esta versión. `tools/efemerides-linter.sh` incorpora la auditoría
`[AVISO] 19`, limitada a patrones léxicos explícitos. No computa como fallo ni altera el código de
salida; la naturalidad y el sentido histórico siguen sujetos a lectura humana. En paralelo:
Plantilla Maestra v2.29, Instrucciones de Procesar v2.20, `tools/efemerides-linter.sh` y
`docs/guia-del-linter.md`. Manual de Estilo v1.27: sin cambios.

### Registro de la v2.26

**Novedad de la v2.26.** Decisión del editor del 16-11-2026 (**enmienda presidencial a D1-a**):
**«Presidente» y «Presidenta» referidos a un jefe o jefa de Estado se escriben con mayúscula
inicial ante nombre propio** (*el Presidente Juan Pablo Rojas Paúl*, *el Presidente Francisco I.
Madero*, *la Presidenta Claudia Sheinbaum*). Conservan la minúscula el uso genérico sin nombre
propio (*el propio presidente*), *vicepresidente*/*vicepresidenta*, *expresidente*/*expresidenta* y
la presidencia de empresas o asociaciones civiles (*su presidente Hans Thau*). **No retroactivo:**
`tools/efemerides-linter.sh` retira `Presidente` de `CIVIL_RE` y añade la comprobación `[AVISO] 16`
(80 posts y 118 ocurrencias sobre los 744 posts del HEAD `5770364266e2`, más 1 exención en
`1961-10-20`, con 0 cambios de código de salida). En paralelo: Plantilla Maestra v2.27, Manual de
Estilo v1.26, `tools/efemerides-linter.sh`, `tools/efemerides-rangos-excepciones.txt`,
`docs/excepciones-rangos-y-tratamientos.md`, `docs/guia-del-linter.md` y
`docs/protocolo-continuidad-sesiones.md`. Instrucciones de Procesar v2.19 y
`docs/anexo-comparacion-tratamientos-y-rangos.md`: sin novedad. Registro de la versión anterior
debajo.

### Registro de la v2.25

**Novedad de la v2.25.** Orden del editor del 14-11-2026: **la fecha canónica de la efeméride
—campo `date:`, título, nombre del archivo y URL— es siempre la del calendario gregoriano**, y el
doble cómputo calendárico queda reglado con su tabla de desfases por centuria, la regla de silencio
cuando la fuente no declara el calendario y la exclusión de las fechas anteriores al 15-10-1582
(§ «Fecha canónica y doble cómputo calendárico»). Cierra la laguna que obligaba a deducir el
criterio de los precedentes del corpus: hasta hoy ninguno de los once documentos de `docs/` y
`tools/` nombraba los calendarios. Sin auditorías nuevas en `tools/efemerides-linter.sh`, que solo
actualiza su cabecera de alineación. En paralelo: Plantilla Maestra v2.26, Manual de Estilo v1.23 y
`docs/protocolo-continuidad-sesiones.md`. Instrucciones de Procesar v2.18: sin novedad. Registro de
la versión anterior debajo.

### Registro de la v2.24

**Novedad de la v2.24.** Decisión del editor del 22-10-2026 (**D1-c**): **los títulos de realeza,
nobleza y dignidades caballerescas o tradicionales se escriben con minúscula inicial ante nombre
propio o denominación nobiliaria** (*el rey Alfonso XIII*, *la reina Guillermina*, *el conde
Ferdinand von Zeppelin*, *el marqués d'Arlandes*, *lord Brabazon of Tara*, *lady Grace
Drummond-Hay*, *sir Frank Whittle*, *el jeque Mohammed bin Rashid Al Maktoum*), conforme a la
*Ortografía* de la RAE y a D1-a, salvo en sobrenombres antonomásticos (*el Barón Rojo*), nombres
propios de aeronaves, premios o instituciones (*Lucky Lady II*, *Copa del Rey*, *Aeropuerto Reina
Sofía*), topónimos (*Puerto Príncipe*, *Duque de Caxias*) y títulos bibliográficos extranjeros en
`## Referencias Verificadas`. **No retroactivo:** `tools/efemerides-linter.sh` incorpora la
auditoría `[AVISO] 13` (14 posts y 34 ocurrencias sobre los 661 posts del HEAD `ef6d75235e30`, 0
cambios de veredicto). En paralelo: Plantilla Maestra v2.25, Manual de Estilo v1.22,
`tools/efemerides-linter.sh`, `docs/guia-del-linter.md` y
`docs/protocolo-continuidad-sesiones.md`. Instrucciones de Procesar v2.18: sin novedad. Registro
de la versión anterior debajo.

### Registro de la v2.23

**Novedad de la v2.23.** Orden del editor del 21-10-2026: **el reparto del trabajo
con la imagen queda como siempre había sido**. El investigador elige la imagen, acredita
su fuente y su licencia y **consigna en el `<figcaption>` el enlace al archivo de origen**;
el editor encuadra y convierte a 1.200 × 675 con Photopea, en todas las altas y no solo
cuando el original sea un retrato estrecho. Queda sin efecto la redacción de la v2.21, que
hacía del recorte por el editor la excepción. La imagen publicada tras el empuje es la del
editor: no se coteja el archivo propio contra el suyo ni se mide su calidad. En paralelo:
Plantilla Maestra v2.24, Instrucciones de Procesar v2.18, Manual de Estilo v1.21 y
`docs/protocolo-continuidad-sesiones.md`. Registro de la versión anterior debajo.

### Registro de la v2.22

**Novedad de la v2.22.** Decisión del editor del 21-10-2026, a raíz del alta
1940-10-26 (primer vuelo del NA-73X): **el post deja de consignar la distancia
en años entre el hito y el presente**. El apartado «Años transcurridos desde el
hito» se sustituye por «Distancia temporal con el presente» e invierte el valor
por defecto: antes había que calcular la cifra; ahora hay que no escribirla,
salvo cuando el aniversario es el asunto de la efeméride, con ancla explícita.
Quedan a salvo las distancias entre dos hechos pasados y las aproximaciones a
un tercer hecho histórico de datación imprecisa. En la lista de errores
frecuentes, el redondeo de la cifra se sustituye por la inclusión indebida del
recuento. **No retroactivo:** los 98 posts publicados con recuento conservan su
cifra; el linter incorpora la auditoría [AVISO] 12 para detectarlos. En
paralelo: Plantilla Maestra v2.23, Instrucciones de Procesar v2.17, Manual de
Estilo v1.20, `tools/efemerides-linter.sh` y `docs/guia-del-linter.md`.

**Novedad de la v2.21.** Orden del editor del 19-10-2026: el apartado «Tamaño de casa; se permite ampliar» deja de bifurcar por categoría —**1.200 × 675 para todas, incluida `nacimiento`**— y queda derogado el 800 × 1.000 del retrato. Se añade la regla de reparto del trabajo con la imagen: el investigador entrega la imagen al tamaño de casa cuando la toma lo permite; cuando el original es un retrato estrecho, entrega el archivo nativo con sus cotas y su enlace de origen por chat y el editor decide el recorte. En paralelo: Plantilla Maestra v2.22, Instrucciones de Procesar v2.16, Manual de Estilo v1.19, `tools/efemerides-linter.sh` y `docs/guia-del-linter.md`.

**Novedad de la v2.20.** Corrección de coherencia ordenada por el editor el 02-10-2026: una viñeta histórica de la actualización v2.1 que prohibía mencionar imágenes en el commit inicial queda marcada expresamente como superada. La regla vigente permanece en «Mensajes de commit para GitHub Desktop»: en las altas, la primera viñeta de la Description describe post, imagen, linter y ecos; la segunda, referencias, discrepancias y enlaces cruzados. Las rutas, bytes, SHA y blobs se entregan en la tabla file-a-file del chat y no dentro del mensaje; no se genera TXT. En paralelo: Plantilla Maestra v2.21, Instrucciones de Procesar v2.15, `tools/efemerides-linter.sh`, `docs/guia-del-linter.md` y `docs/protocolo-continuidad-sesiones.md`. Manual de Estilo v1.18: sin novedad.

---

## POLÍTICA DE IDIOMAS

### Uso de términos, frases y referencias en otros idiomas

1. **Idioma principal del post:** el post final debe redactarse íntegramente en **español neutro**.

2. **Excepciones permitidas para mantener idioma original:**
   - nombres propios de personas;
   - nombres oficiales de aeronaves;
   - matrículas y códigos técnicos;
   - nombres de unidades militares o agencias cuando su forma original sea editorialmente preferible;
   - topónimos oficiales de uso ampliamente reconocido;
   - siglas universalmente conocidas.

3. **Obligación de traducir:**
   - títulos, subtítulos y descripciones narrativas;
   - citas completas, que deben traducirse al español;
   - términos técnicos cuando exista equivalente claro en español.

4. **Idiomas permitidos en `## Referencias Verificadas`:** español e inglés.  
   Excepción: una fuente en otro idioma solo podrá usarse si el dato es indispensable y no existe alternativa razonable, y deberá quedar matizada en nota aclaratoria.

---

## FORMATO GENERAL DE ENTREGA

1. El producto final debe entregarse dentro de un bloque Markdown cuando se solicite en chat como texto final.
2. No incluir marcadores automáticos del tipo `[citation:X]`, `[1]`, `[2]`, etc.
3. No incluir la etiqueta `[VERIFICADO]` en el texto visible.
4. Solo se admite `[NO CONFIRMADO]` cuando la línea editorial decida mantener un dato de alto valor contextual pese a no estar plenamente cerrado.

---

## FECHA CANÓNICA Y DOBLE CÓMPUTO CALENDÁRICO

La fecha canónica de la efeméride —campo `date:` del YAML, título, nombre del archivo y URL
publicada— es siempre la del **calendario gregoriano**.

Cuando la fuente primaria consigne la fecha en **calendario juliano** —el vigente en el Imperio
ruso y en los territorios bajo su administración hasta el 14 de febrero de 1918—, se convierte al
gregoriano para el campo `date:`, el título y el nombre del archivo, y la equivalencia se declara
en la primera mención del cuerpo con la fórmula «6 de junio de 1889 —25 de mayo del calendario
juliano—» o, en su variante entre paréntesis, «28 de marzo de 1912 (calendario juliano: 15 de
marzo)» (Manual de Estilo v1.23, § 4.8).

La diferencia entre ambos cómputos **no es constante** y depende del siglo:

| Fecha juliana | Desfase | Precedente verificado en el corpus |
|---|---:|---|
| 15-10-1582 a 28-02-1700 | +10 días | — |
| 01-03-1700 a 28-02-1800 | +11 días | — |
| 01-03-1800 a 28-02-1900 | **+12 días** | 25-05-1889 → 06-06-1889 |
| 01-03-1900 a 13-02-1918 | **+13 días** | 15-03-1912 → 28-03-1912; 27-04-1909 → 10-05-1909 |

La tabla es normativa. Aplicar a una fecha el desfase de otra centuria introduce un error de un
día, de modo que no se admiten reglas mnemotécnicas ni el desfase «habitual» del siglo XX.

Si la fuente institucional publica una fecha **sin declarar el calendario**, no se presume la
equivalencia: se conserva la fecha publicada como referencia de la efeméride y la Nota aclaratoria
deja constancia de que no se establece conversión.

Las fechas anteriores al 15 de octubre de 1582 no se convierten ni se glosan: el calendario
gregoriano no existía aún.

---

## ENLACES: NORMA EDITORIAL VIGENTE

### 1) Enlaces dentro del cuerpo del texto
Todo enlace insertado en párrafos narrativos debe usar HTML inline con este estilo:

```html
<a href="https://ejemplo.com" style="color: #315fea; text-decoration: none;">texto del enlace</a>
```

### 2) Prohibiciones
- No usar `href="[URL](URL)"`.
- No dejar enlaces subrayados por defecto en el cuerpo, salvo causa excepcional.
- No inventar URLs de publicación futura.
- No usar nombres de archivo `.md` como si fueran URLs públicas.
- No usar `post_url` ni estructuras inferidas si el contenido aún no está publicado.

### 3) Enlaces cruzados entre efemérides
**Ámbito.** Esta regla rige para los enlaces cruzados, es decir, los que apuntan a otra efeméride del
proyecto. La expresión «una misma URL, una sola vez por post» se refiere a ellos y **no** a la
totalidad de los enlaces del archivo.
- evitar repetir la misma URL de otra efeméride;
- pueden utilizarse varios enlaces cruzados distintos si son pertinentes;
- preferir su ubicación en `## Desarrollo Cronológico`;
- usar exclusivamente la URL pública real del post ya publicado;
- nunca enlazar una efeméride consigo misma;
- **no existe tope numérico de salientes**: la norma admite todos los enlaces cruzados pertinentes; el criterio es el aporte a la comprensión. Lo prohibido es repetir la misma URL, enlazarse a una misma y enlazar lo que nada aporta. (Aclaración de 2026-08-28: unas notas de trabajo de sesiones previas imponían por error un máximo de uno o dos enlaces, y por ellas llegó a suprimirse un enlace pertinente en el alta del Varig 254, restaurado en la ronda del editor.)
- **texto ancla:** el `<a>` recae sobre un sintagma descriptivo que identifique el acontecimiento, aeronave, persona o lugar desarrollado por el destino. Se integra en una oración narrativa que exprese la relación histórica y que, al retirar solo las etiquetas HTML —conservando el texto enlazado—, siga siendo gramatical, natural y comprensible. No se presenta el destino como recurso editorial («consulte la efeméride/entrada/artículo de…», «la efeméride enlazada…») ni se usan anclas genéricas («aquí», «ver efeméride», «leer más», «más información»). Solo se alude a la publicación como tal cuando ella misma sea el tema del pasaje.

### 4) Forma canónica de los enlaces internos

La URL de toda efeméride publicada sigue el patrón canónico de Jekyll:

```
https://www.efemeridesdeaviacion.com/:categoria/:año/:mes/:día/:slug.html
```

La fecha va **en barras** (`/1897/01/06/`), nunca unida por guiones
(`/1897-01-06/`): esa ruta no existe y devuelve 404. El slug es el nombre del
archivo sin el prefijo de fecha; si el nombre termina en guion, el slug
publicado lo pierde (Jekyll elimina guiones terminales) y el enlace se escribe
sin él. Antes de entregar el post, cada enlace interno se comprueba contra este
patrón, no contra el nombre del archivo.

**Categorías dobles.** Un post con varias categorías en el YAML publica bajo
**una ruta que contiene un segmento por categoría, en el orden del YAML**:

```
https://www.efemeridesdeaviacion.com/espacial/accidente/1986/01/28/accidente-challenger-sts51l.html
```

El resto del patrón no cambia (fecha en barras, slug sin guion terminal); enlazar
una categoría doble con un solo segmento produce 404. Verificado contra los tres
posts reales del corpus (`1971-06-29` Soyuz 11, `1986-01-28` Challenger,
`2003-02-01` Columbia) y los cuatro enlaces internos de dos segmentos ya
publicados.

Motivo: en agosto de 2026 se entregaron varios posts con fechas en guiones y el
editor sustituyó los enlaces a mano copiándolos del navegador.

---

### 5) Enlaces externos en el cuerpo
Los enlaces a museos, archivos, repositorios, instituciones y fuentes documentales se reservan a `## Referencias Verificadas` y al `<figcaption>` que acredita la fuente de la imagen. En el cuerpo narrativo solo se admiten enlaces internos a otras efemérides del proyecto y, excepcionalmente, un enlace externo cuando el destino sea el objeto mismo del relato (página oficial del aparato, del organismo o de la norma citada) y no una fuente de contraste.

**Acreditación de la fuente de la imagen.** El `<figcaption>` y `## Referencias Verificadas` son
compartimentos distintos y complementarios: el pie acredita la procedencia de la imagen para quien
la está viendo y la lista reúne las fuentes del post. Que una misma fuente figure en los dos **no es
un enlace cruzado repetido** ni infringe la regla de unicidad del apartado 3: la norma vigente pide
expresamente el enlace de origen en el pie. Lo que sí se evita es la **duplicación dentro de un
mismo compartimento**: la misma URL no se repite entre dos `<li>` de `## Referencias Verificadas`
ni entre dos enlaces del mismo `<figcaption>`.

Motivo: observación del editor del 22-09-2026 sobre enlaces a Museum of Flying y NASM insertos en prosa; adoptada como norma el 23-09-2026. Precisión del ámbito de unicidad y de la no duplicación por compartimento: orden del editor del 12-12-2026.

## FORMATO DE CIFRAS NUMÉRICAS

- miles con **punto**;
- decimales con **coma**.

**Correcto ✅**
- `2.408 millas`
- `18,15 horas`
- `4.000 km`

**Incorrecto ❌**
- `2,408 millas`
- `18.15 horas`
- `4,000 km`

### Distancia temporal con el presente

Las efemérides se publican **el mismo día y el mismo mes del hecho**. El post
**no consigna los años transcurridos** entre el hito y el presente, en ninguna
sección ni con ninguna fórmula: la cifra sería exacta el día de la publicación
y falsa a partir del aniversario siguiente.

**Correcto ✅**
- «Dos años después, en 1930, …» — distancia entre dos hechos pasados.
- «El 26 de octubre de 2026 se cumplen cien años de…» — el aniversario es el
  asunto de la efeméride y lleva ancla explícita.

**Incorrecto ❌**
- «Ciento cincuenta y cinco años después de su nacimiento, Orville Wright
  sigue siendo…» — recuento anclado al presente; será falso en 2027.
- «Hace 92 años…», «se cumplen 103 años…», «X décadas más tarde», «un siglo
  después» y toda referencia a un aniversario como medida de la distancia con
  el presente.

Quedan a salvo las distancias entre dos hechos pasados y las aproximaciones a
un tercer hecho histórico de datación imprecisa.


---

## RANGOS, NOMBRES Y ESTILO HISTÓRICO

### Grados, jerarquías y tratamientos
- Grados militares de cualquier arma, país y época —lista enunciativa: `Teniente`, `Subteniente`, `Capitán`, `Mayor`, `Teniente Coronel`, `Coronel`, `Alférez`, `Teniente de Navío`, `Comodoro`, `Sargento`, `General de Brigada`…— y jerarquías de aviación civil (`Capitán`, `Primer Oficial`…): **mayúscula inicial al preceder inmediatamente al nombre propio**; minúscula sin él.
- El plural que encabeza una lista de nombres conserva la mayúscula: `los Tenientes Gómez y Ramírez`.
- Tratamientos honoríficos y académicos (`Doctor`, `Licenciado`, `Señor`, `Señora`, `Señorita` y femeninos): mayúscula al preceder inmediatamente al nombre propio (`Doctor Juan Pablo Rojas Paúl`), minúscula en cualquier otro uso —decisión D2-a del editor, 2026-09-03—.
- Cargos y oficios civiles: minúscula siempre, incluso con nombre propio (`el ingeniero civil Gustavo Heny`, `el vicepresidente Richard M. Nixon`, `el ministro Alberto Adriani`, `su presidente Hans Thau` en una asociación civil) —decisión D1-a—, con la salvedad presidencial siguiente:
- **Excepción presidencial (enmienda a D1-a, decisión del editor del 16-11-2026):** `Presidente` y `Presidenta` referidos a un jefe o jefa de Estado llevan **mayúscula inicial ante nombre propio** (`el Presidente Juan Pablo Rojas Paúl`, `el Presidente Francisco I. Madero`, `la Presidenta Claudia Sheinbaum`); conservan minúscula el uso genérico sin nombre propio (`el propio presidente`), `vicepresidente`/`vicepresidenta`, `expresidente`/`expresidenta` y la presidencia de entidades privadas o asociaciones civiles. No retroactivo; el linter lo audita en modo `[AVISO]` (comprobación 16).
- **Excepción institucional (D1-b, decisión del editor del 23-09-2026):** mayúscula inicial del cargo civil cuando encabeza una denominación institucional capitalizada (`Presidente de la República`, `Ministro de Guerra y Marina`, `Inspector General de Aviación`), en cualquier posición respecto al nombre propio, incluida la aposición posterior; minúscula en todo otro uso, conforme a D1-a.
- **Títulos de realeza, nobleza y dignidades (D1-c, decisión del editor del 22-10-2026):** minúscula inicial siempre, incluso ante nombre propio o denominación nobiliaria (`el rey Alfonso XIII`, `el conde Ferdinand von Zeppelin`, `el marqués d'Arlandes`, `sir Frank Whittle`, `el jeque Mohammed bin Rashid Al Maktoum`), conforme a la Ortografía de la RAE y a D1-a; solo conservan mayúscula en sobrenombres antonomásticos (`el Barón Rojo`), nombres propios de aeronaves, premios o instituciones (`Lucky Lady II`, `Copa del Rey`, `Aeropuerto Reina Sofía`), topónimos (`Puerto Príncipe`) y títulos bibliográficos extranjeros en `## Referencias Verificadas`. No retroactivo; el linter lo audita en modo `[AVISO]` (auditoría 13).
- La capitalización de grados y tratamientos se aparta deliberadamente de la Ortografía de la RAE por el protocolo venezolano de referencia; fundamento y tabla comparativa: `docs/anexo-comparacion-tratamientos-y-rangos.md`. Rige el Manual de Estilo § 4.3 (v1.22); el linter lo audita.

### Precisión nominal
Si una fuente usa variantes de nombre, apellido, matrícula o designación:
- elegir la forma mejor respaldada;
- explicar la discrepancia en nota aclaratoria cuando sea relevante;
- **coherencia entre posts relacionados:** una misma persona conserva la misma
  forma nominal en todos los posts que la mencionan (caso «Susan Koerner»,
  14 de agosto de 2026); si se cambia, se armonizan en el mismo commit de
  corrección todos los posts afectados.

---

## FIGURAS, PIE DE FOTO E IMÁGENES

### 1) Pie de foto
Debe identificar qué muestra la imagen y acreditar su fuente. Se indica fecha o periodo y si es
exacta, anterior, posterior o representativa cuando esa información sea necesaria para no inducir a
error sobre su relación con el hecho.

El pie no explica cómo se produjo el archivo final: no se añade una nota por recorte, encuadre,
retoque técnico, restauración, redimensionado, remuestreo, optimización, compresión, conversión de
formato, exportación ni por diferencias de peso o bytes entre versiones. Si una alteración material
pudiera hacer pasar la imagen por evidencia histórica no acreditada, se usa, cuando esté autorizada
y baste para evitar el engaño, una etiqueta general de «ilustración» o «recreación no documental»;
no se enumeran las operaciones. Si la etiqueta no basta, no se usa la imagen.

### 2) Cuando el usuario pide una imagen concreta
Si la imagen señalada por el usuario no puede descargarse por 403, anti-bot, Cloudflare o restricción similar:
- debe informarse de forma explícita **al editor, en el chat**;
- no debe reemplazarse silenciosamente por otra;
- **no debe consignarse en el post**: el pie de foto solo indica qué muestra la
  imagen finalmente empleada y si corresponde o no al hecho exacto.

### 3) Si el usuario pide solo un snippet de figura
Entregar **solo** el bloque `<figure>...</figure>` corregido, sin regenerar el resto del post, salvo que pida algo más.

### 4) Tamaño de casa; se permite ampliar
Las imágenes se entregan a **1.200 × 675** en **todas las categorías**, incluida `nacimiento`: **1.200 × 675** (derogado el 800 × 1.000 de `nacimiento`; Plantilla v2.22, regla maestra 12, orden del 19-10-2026). Si la toma es menor, se amplía con remuestreo de calidad (Lanczos) y unsharp ligero; si es mayor, se reduce. **El encuadre y la conversión a WebP (quality 90-92, method 6) los aplica el editor** (v2.23), que se sirve del **enlace al archivo de origen consignado en el `<figcaption>`**; el investigador comunica además por chat las cotas y la orientación del original. Si el recorte a 16:9 de un retrato estrecho degrada el rostro, no se fuerza: se advierte antes de publicar. El **nombre de archivo de la imagen es el del post** (sin `.md`). La resolución
**no se menciona en el post**: es nota de trabajo y se comunica al editor por chat.
Queda derogada la fórmula «no se amplían / resolución nativa». El 678 era errata.

---

## REFERENCIAS VERIFICADAS

### Número mínimo de referencias

**Todo post lleva al menos cuatro referencias verificadas**, y al menos dos de
ellas han de ser primarias o institucionales. Regla vigente desde el 16 de
agosto de 2026.

**Cómo contar:** entradas `<li>`, viñetas `-` y numeración `1.` en la sección de referencias. Contar solo `<li>` da falsos positivos.

Motivo: tres efemérides consecutivas se publicaron con solo dos referencias, un
aparato documental insuficiente para sostener el núcleo del hecho y para que el
lector pueda contrastarlo.

Si tras agotar la investigación no se alcanzan cuatro referencias pertinentes y
verificadas por contenido, se aplica el criterio de suspensión de las
Instrucciones de Procesamiento y se informa al editor por chat.

### Revisión obligatoria de URLs
Antes de incluir una URL:
1. abrir la página y **leer su contenido**, no limitarse a comprobar que responde;
2. confirmar que el título y el cuerpo corresponden al tema real de la efeméride;
3. descartar enlaces genéricos, páginas rotas o temas no aeronáuticos.

**Un código 200 no valida una fuente.** Acredita que el servidor devuelve algo, no
que ese algo trate del sujeto de la efeméride. La validación es de contenido.

### Fichas de archivo, museo y biblioteca
Los repositorios documentales identifican sus fondos con códigos correlativos, de
modo que un dígito equivocado devuelve una ficha válida y ajena al asunto. Antes de
emplear una de estas fichas —como referencia, como `href` del `<figure>` o como
origen de una imagen— deben confirmarse:

1. el **título o leyenda de la ficha misma**, no el del resultado de búsqueda que
   llevó hasta ella;
2. el **identificador digital** y la signatura, que han de coincidir con los del
   archivo de imagen descargado;
3. la **fecha** de la toma o del documento, contrastada con la cronología del hecho;
4. la **imagen**, examinada visualmente cuando la ficha la ofrezca;
5. el **estado de derechos**, si la imagen va a reproducirse.

Sitios de riesgo habitual: `loc.gov`, `iwm.org.uk`, `archives.gov`,
`nationalmuseum.af.mil`, `images.nasa.gov`, hemerotecas y archivos fotográficos
nacionales.

El enlace del `<figure>` es el más sensible: un error ahí atribuye al lector una
identidad falsa sobre la imagen que está viendo.

### Regla de pertinencia
No transferir referencias de una efeméride a otra solo porque parezcan parecidas.  
Cada referencia debe ser **realmente pertinente** al post en curso.

---

## NOTAS ACLARATORIAS

### Cuándo deben incluirse
- discrepancias entre **fuentes publicadas y solventes**;
- imágenes representativas en vez de exactas;
- diferencias entre fecha de fundación, activación, inauguración o entrada en servicio;
- cambio entre reclamaciones de época y cifras revisadas;
- cualquier matiz esencial para no inducir a error.

### Cuándo NO deben incluirse
La nota aclaratoria **nunca** menciona:
- errores, fechas equivocadas o enlaces rotos del borrador preliminar del investigador;
- URLs que devolvieron 403, 404 o bloqueo anti-bot;
- sustituciones de fuentes o imágenes motivadas por problemas de acceso;
- el entorno técnico de trabajo o su flujo de verificación.

Todo lo anterior se comunica **al editor por chat**. Véase «Principio de documento
limpio» en la Plantilla Maestra, regla maestra 8.

### Formato obligatorio
```html
<div class="note-box">
  <p><strong>Nota aclaratoria:</strong> [Texto de la aclaración].</p>
</div>
```

### Ubicación
Inmediatamente después de `## Referencias Verificadas` y antes de `## Metadatos de Control`.

---

## METADATOS DE CONTROL

### Timestamp de verificación en correcciones de posts publicados

Cada cambio que se incorpore a un post ya publicado —aunque sea puntual y afecte solo texto, enlaces, referencias, imagen, pie, texto alternativo, YAML o metadatos— exige renovar el `Timestamp de verificación` al cerrar la corrección. Antes de sellarlo, se verifica el cambio y sus dependencias directas, se ejecutan los controles aplicables y se relee el archivo final. El sello se genera una sola vez, con la hora local del editor, después de la última edición y de esos controles.

El alcance de la comprobación es proporcional al cambio: renovar el timestamp **no afirma que se haya reauditado íntegramente todo el contenido histórico**. Si el cambio afecta o pone en duda otras afirmaciones, se amplía la revisión en esa medida. Si la verificación queda bloqueada o pendiente, no se adelanta el timestamp: se informa el impedimento al editor. La actualización del propio campo timestamp, como parte del cierre, no desencadena una renovación recursiva.

**Alcance prospectivo:** desde el 18-12-2026, la regla rige para las correcciones que se incorporen en adelante, también en posts publicados anteriormente. No ordena modificar timestamps en bloque ni reabre cierres de posts que no se estén corrigiendo.

### El borrador aportado por el editor no se cita en el post

**Regla vigente desde el 16 de agosto de 2026.** El borrador preliminar **no se
menciona en ninguna sección del post**, tampoco en los metadatos. Queda
derogada la fórmula `borrador preliminar del investigador` como fuente de
contraste.

**Motivo.** El borrador es un insumo **opcional, no preferible**: procede de
modelos generativos que han introducido datos erróneos y atribuciones
inventadas. Citarlo entre las fuentes le confiere una solvencia que no tiene y
compromete la credibilidad del aparato de referencias.

**Tratamiento correcto.** El borrador se usa como punto de partida y toda
afirmación que aporte se verifica en fuente publicada; en el post se cita
**esa** fuente, nunca el borrador. Las discrepancias detectadas entre el
borrador y la investigación se comunican al editor por chat.

Sigue proscrita, con mayor razón, toda línea independiente de estado del
documento («borrador preliminar», «pendiente de revisión del editor» y
equivalentes).

### Campo «Discrepancias resueltas»
Recoge **exclusivamente** divergencias entre fuentes publicadas: cifras, fechas,
husos horarios, denominaciones. Queda prohibido consignar en él errores del
borrador, enlaces caídos, rutas obsoletas, incidencias del entorno o
comprobaciones rutinarias del flujo de trabajo.

**Fórmula proscrita:** «se verificó la coherencia entre la fecha del hecho, el
título, el nombre del archivo y el YAML». La comprobación es obligatoria; su
mención en el post, no.

Cuando no haya divergencias entre fuentes, el campo se omite.

### Nivel de confianza
Debe ser explícito y justificado por la robustez de las fuentes:
- `Alto`
- `Medio`
- `Bajo`

### Brevedad de las viñetas (máximo 150 palabras)
`## Metadatos de Control` debe mantenerse en formato telegráfico (orientativamente **65 a 120 palabras**, máximo recomendado **150 palabras**):
- **`Fuentes primarias/institucionales consultadas` y `Fuentes secundarias de contraste`:** consignan únicamente los nombres breves de las instituciones, archivos, museos o publicaciones separados por comas o punto y coma, sin repetir títulos de artículos, nombres de autores, signaturas detalladas ni descripciones ya incluidos en `## Referencias Verificadas`.
- **`Discrepancias resueltas`:** se resume en **una sola línea concisa** (máximo ≈40 palabras) para dejar constancia telegráfica de divergencias numéricas, de fecha o de denominación entre fuentes publicadas; si la divergencia principal ya se explicó en la `Nota aclaratoria`, basta remitir a ella brevemente sin duplicarla.

---

## PAUTAS DE REDACCIÓN PARA EVITAR REPETICIONES Y EXTENSIÓN DEL POST

### Jerarquía de la información
- **Excerpt (YAML):** la versión más breve (≈30–45 palabras).
- **Resumen Ejecutivo:** síntesis ejecutiva ampliada (100–130 palabras).
- **Cuerpo:** desarrollo interpretativo y cronológico con **asignación única por sección**.

### Principio de asignación única («un dato, una sección»)
Fuera de la síntesis inicial del `Resumen Ejecutivo`, **ningún hecho, cifra técnica, modificación de aeronave, episodio del viaje ni premio o distinción se repite en otra sección del post**:
- **Excerpt:** no incluir datos secundarios.
- **Pie de foto (`<figcaption>`):** describe solo la escena de la imagen y acredita su fuente, sin adelantar la crónica técnica ni el relato del vuelo.
- **Resumen Ejecutivo:** condensa el núcleo del hito sin repetir literalmente el excerpt.
- **Datos verificados del evento (140–190 palabras):** ficha telegráfica de identificación y cifras oficiales, sin prosa explicativa.
- **Contexto Histórico (380–480 palabras entre introducción y las tres subsecciones):** expone los antecedentes previos (introducción), la trayectoria previa de los protagonistas (`### Entorno social`), el diseño y las modificaciones técnicas del aparato **antes** del suceso (`### Entorno tecnológico`, donde se concentran las cifras de capacidad, pesos y modificaciones para no repetirlas en la cronología) y el marco deportivo, mediático o político previo (`### Entorno cultural`), sin narrar por adelantado episodios del viaje ni el cobro de premios.
- **Desarrollo Cronológico (300–400 palabras, 5 a 7 hitos fechados):** concentra en orden temporal las etapas y maniobras del evento hasta su culminación, sin reexplicar el diseño técnico del avión ni los antecedentes biográficos.
- **Consecuencias e Impacto (150–210 palabras):** efectos inmediatos o de corto plazo (recompensas recibidas, destino ulterior del ejemplar, apertura de rutas o cambios normativos inmediatos).
- **Legado (110–160 palabras):** trayectoria posterior de los protagonistas hasta su fallecimiento y memoria material o institucional vigente (museos, archivos, aeropuertos, monumentos).

### Extensión orientativa para lectura móvil (no retroactiva)
El cuerpo narrativo (desde `<!-- ## Resumen Ejecutivo -->` hasta el final de `## Legado`, descontadas etiquetas HTML y URLs) se sitúa en una banda de **1.150 a 1.500 palabras** (óptimo ≈1.300 palabras, tope recomendado de **1.550 palabras**), equivalente a un archivo `.md` completo de **14 a 18 KB**. Esta norma rige para las nuevas altas a partir del 29-09-2026 y no obliga a editar el corpus ya publicado.

### Regla de oro
> Fuera del `Resumen Ejecutivo`, cada dato, modificación técnica, episodio cronológico o consecuencia vive en una sola sección del post.

---

## MENSAJES DE COMMIT PARA GITHUB DESKTOP

El editor aplica y empuja los commits con **GitHub Desktop**. El investigador
no construye commits ni parches `git am` en su clon: su entrega consiste en
los archivos finales listos para copiar al clon del editor.

### Formato obligatorio de los datos del commit (normalizado el 20-09-2026)

Los datos del commit se entregan en el chat en **dos bloques de texto**
separados y etiquetados, siempre con la misma forma:

- **Bloque 1 — Summary:** una sola línea. En altas, con el patrón
  `Alta AAAA-MM-DD: <hito corto>`; en tandas y correcciones, frase
  descriptiva en español que nombra el cambio.
- **Bloque 2 — Description:** un máximo de dos viñetas. En altas: la primera
  describe post, imagen, linter y ecos; la segunda, referencias,
  discrepancias y enlaces cruzados.

La tabla file-a-file (rutas dentro del repo, bytes, SHAs, blobs) se entrega
solo en el chat de la entrega, nunca dentro del mensaje. Quedan
derogados el prefijo `feat(efemerides):`, el cierre Categoría/País y la
redacción del 12-08-2026 que incluía rutas de archivo en la Description.

### Momento de entrega

Los datos del commit se entregan **únicamente cuando el editor los pide**,
tras revisar el post y una vez respondidas sus observaciones o sugerencias,
si las hubo. Proponerlos antes o por iniciativa propia queda prohibido. El
commit representa así la **incorporación inicial limpia** del post al
repositorio, no una sucesión de microajustes.

Tandas: cuando un cambio homogéneo alcance muchos archivos (auditorías de
títulos, normalización de separadores), se agrupa en tandas cronológicas de
alrededor de diez archivos, cada una con su propio mensaje; la efeméride nueva
viaja siempre en un commit único con su imagen.

---

## ERRORES FRECUENTES QUE INVALIDAN LA SALIDA

- marcadores `[citation:X]` sin limpiar;
- enlaces HTML mal formados;
- URLs no verificadas o ajenas al tema;
- uso de URLs públicas inferidas para posts aún no publicados;
- referencias recicladas de otro post sin pertinencia real;
- grados militares en minúscula en contextos donde deben ir capitalizados;
- pies de foto que atribuyen al día o al lugar equivocados una imagen representativa;
- mencionar en el post el borrador preliminar, sus errores, los enlaces
  inaccesibles o el entorno técnico de trabajo;
- consignar en «Discrepancias resueltas» comprobaciones rutinarias del
  procedimiento en lugar de divergencias reales entre fuentes;
- consignar la distancia en años entre el hito y el presente fuera del caso en
  que el aniversario sea el asunto de la efeméride, o escribir el cómputo de
  un centenario sin su ancla explícita;
- validar una URL por su código de respuesta sin leer su contenido;
- enlazar en el `<figure>` una ficha de archivo cuyo sujeto no es el de la
  efeméride.
- enlaces internos con la fecha unida por guiones en lugar de la forma
  canónica con barras, o con el guion terminal del nombre de archivo
  conservado en el slug;
- líneas de estado del documento o notas sobre resolución de imágenes en el
  post;
- citar el borrador preliminar entre las fuentes de contraste de los metadatos;
- entregar un post con menos de cuatro referencias verificadas;
- escribir en minúscula `Presidente` o `Presidenta` como jefe/a de Estado ante nombre propio, escribir en minúscula un cargo civil que encabeza una denominación institucional capitalizada o capitalizar otro cargo civil fuera de ambos supuestos (D1-a, enmendada el 16-11-2026, y D1-b);
- capitalizar títulos de realeza, nobleza o dignidades (`rey`, `reina`, `príncipe`, `conde`, `marqués`, `barón`, `lord`, `lady`, `sir`, `jeque`…) ante nombre propio o denominación nobiliaria, fuera de apodos antonomásticos, nombres propios de aeronaves o instituciones y topónimos (D1-c);
- insertar en el cuerpo narrativo enlaces externos a museos, archivos, repositorios o instituciones que deben vivir en `## Referencias Verificadas` o en el `<figcaption>` (apartado 5 de «Enlaces»);
- repetir fuera del `Resumen Ejecutivo` hechos, cifras técnicas, episodios cronológicos o premios entre distintas secciones del post, o superar las 1.550 palabras narrativas;
- redactar `## Metadatos de Control` con textos largos (>150 palabras) o duplicando en sus listas de fuentes los títulos, autores y descripciones de `## Referencias Verificadas`.

---

## CAMBIOS INCORPORADOS EN ESTA V2
- normalización del estilo de enlaces HTML sin subrayado;
- regla de un solo enlace cruzado y solo con URL pública real; *(Superado en v2.1: la restricción se refiere a no repetir la misma URL.)*
- capitalización obligatoria de grados militares;
- uso de “borrador preliminar del investigador”; *(Derogado en v2.10: el borrador no se cita en el post.)*
- obligación de explicar bloqueos técnicos en imágenes propuestas por el usuario;
- precisión sobre cuándo devolver solo snippets y cuándo regenerar contenido completo;
- formalización del momento adecuado para proponer el commit.


---

## ACTUALIZACIONES DE PROCESAMIENTO V2.1 — 2026-07-28

- Verificar coherencia entre la fecha solicitada, el hecho, el título, el archivo y la fecha pública.
- Mantener divisores `<hr>` antes de cada sección principal.
- Tratar como distintas las URLs cruzadas diferentes; evitar únicamente repetir la misma URL o enlazar el post consigo mismo.
- Generar un timestamp local dinámico y no reutilizado al terminar cada documento.
- Separar con claridad hecho confirmado, reclamación histórica, hipótesis y dato no confirmado.
- Si la imagen no corresponde al instante exacto, declararlo en el pie y, cuando sea necesario, en la nota aclaratoria.
- No mencionar sustituciones de imagen ni detalles internos del flujo en notas o metadatos.
- No proponer commits antes de la solicitud expresa del editor; el commit inicial debe representar incorporación formal, sin mencionar imágenes. *(Superado en v2.20: la Description sí describe la imagen conforme al formato obligatorio vigente; se mantiene la prohibición de relatar cambios internos del flujo.)*
- Aplicar miles con punto, decimales con coma y conversiones métricas pertinentes.

---

## ACTUALIZACIONES DE PROCESAMIENTO V2.2 — 2026-07-29

### Corrección de coherencia sobre enlaces cruzados
En la sección «CAMBIOS INCORPORADOS EN ESTA V2» se conserva la redacción
original «regla de un solo enlace cruzado» por tratarse de un registro
histórico, acompañada de una nota que advierte de su superación.

La sección «ENLACES: NORMA EDITORIAL VIGENTE» de este mismo documento ya
recogía correctamente el criterio actual y no requirió modificación.

### Criterio unificado vigente
*(Registro histórico del estado a 2026-07-29. El alcance de la primera viñeta quedó precisado en la v2.28: la unicidad rige para los enlaces cruzados entre efemérides y no alcanza a la fuente del pie de foto repetida en la lista de referencias.)*
- Una misma URL, una sola vez por post **en los enlaces cruzados entre efemérides**.
- Pueden emplearse varios enlaces cruzados distintos si son pertinentes.
- Nunca debe enlazarse una efeméride consigo misma.
- Solo se enlazan efemérides realmente publicadas, con su URL pública real.
- Ubicación preferente en `## Desarrollo Cronológico`.

---

## ACTUALIZACIONES DE PROCESAMIENTO V2.3 — 2026-08-01

- **Principio de documento limpio.** El post publicado contiene el resultado de la
  investigación, no su crónica. Queda prohibido mencionar en cualquier sección del
  post el borrador preliminar del investigador, sus errores, los enlaces que no
  pudieron consultarse (403, 404, anti-bot) y las incidencias del entorno técnico.
- Esas incidencias se comunican **al editor por chat**. En el caso de los enlaces
  inaccesibles, solo después de haber buscado sin éxito un reemplazo equivalente,
  para que el editor pueda aportar una fuente alternativa.
- El campo «Discrepancias resueltas» y la nota aclaratoria conservan su función
  historiográfica: recogen divergencias entre fuentes publicadas y solventes, y la
  advertencia de imagen representativa.

---

## ACTUALIZACIONES DE PROCESAMIENTO V2.4 — 2026-08-02

- El campo «Discrepancias resueltas» registra **solo divergencias entre fuentes
  publicadas**. Las comprobaciones rutinarias del flujo de trabajo no se
  mencionan en el post, aunque deban ejecutarse siempre.
- Queda proscrita la fórmula «se verificó la coherencia entre la fecha del
  hecho, el título, el nombre del archivo y el YAML» y cualquier variante.
- Si la investigación no arroja divergencias entre fuentes, el campo se omite.

---

## ACTUALIZACIONES DE PROCESAMIENTO V2.5 — 2026-08-04

- Se incorpora a «Formato de cifras numéricas» el apartado **años transcurridos
  desde el hito**. Las efemérides se publican el mismo día y mes del hecho, de
  modo que los años transcurridos se obtienen restando el año del hito al año de
  publicación, tomado del campo `fecha_publicacion` del borrador.
- Se exige la cifra exacta, no la redondeada.
- Se añade a la lista de errores frecuentes el redondeo de esa cifra.

**Derogado por la v2.22 el 21-10-2026:** el post no consigna la distancia en
años con el presente.

---

## ACTUALIZACIONES DE PROCESAMIENTO V2.6 — 2026-08-05

- Se reescribe «Revisión obligatoria de URLs»: la validación de una fuente es de
  **contenido**, no de disponibilidad. Un código 200 no acredita que la página
  trate del sujeto de la efeméride.
- Se incorpora el apartado **Fichas de archivo, museo y biblioteca**, con los cinco
  extremos que deben confirmarse —título de la ficha, identificador, fecha, imagen
  y derechos— y la advertencia sobre los repositorios de identificadores
  correlativos.
- Se añaden a la lista de errores frecuentes la validación por código de respuesta
  y el enlace de una ficha ajena al sujeto en el `<figure>`.

---

## ACTUALIZACIONES DE PROCESAMIENTO V2.7 — 2026-08-09

- Se incorpora a «Enlaces: norma editorial vigente» el apartado 4, **forma
  canónica de los enlaces internos**: fecha en barras, slug sin guion terminal,
  comprobación contra el patrón y no contra el nombre del archivo.
- Se incorpora a «Figuras, pie de foto e imágenes» el apartado 4, **resolución
  nativa sin ampliaciones**, con la resolución fuera del post.
- Se precisa en «Metadatos de Control» que la fórmula «borrador preliminar del
  investigador» va solo como fuente de contraste y queda proscrita toda línea
  independiente de estado del documento. *(Derogado en la v2.10: el borrador ya
  no se cita como fuente.)*
- Se añaden a la lista de errores frecuentes los enlaces internos con fecha en
  guiones y las líneas de estado o resolución en el post.

Motivo: reglas acordadas entre el investigador y el editor en las sesiones del
8 y 9 de agosto de 2026.

---

## ACTUALIZACIONES DE PROCESAMIENTO V2.8 — 2026-08-12

### Commit para GitHub Desktop, formato real de trabajo
Se reescribe la sección «Mensajes de commit para GitHub Desktop» conforme a la
práctica consolidada: entrega de archivos finales más mensaje en los campos
Resumen (Summary) y Descripción (Description) de GitHub Desktop. Se deroga el
esquema `feat(efemerides): …` con cierre Categoría/País, que no se usaba en los
commits reales de la rama. Se documenta la política de tandas cronológicas para
cambios homogéneos de muchos archivos y el commit único para cada efeméride
nueva con su imagen.

### Norma de separadores entre bloques
Remisión a la regla maestra 13 de la Plantilla Maestra (v2.10): un separador del
degradado de la categoría por frontera entre bloques; `fundacion` con el verde
de `nacimiento`. Precedente: normalización de 40 de 41 posts de la categoría el
12 de agosto de 2026, en cuatro tandas.


---

## ACTUALIZACIONES DE PROCESAMIENTO V2.10 — 2026-08-16

### El borrador preliminar deja de citarse como fuente
Se deroga la fórmula `borrador preliminar del investigador` en «Metadatos de
Control». El borrador es un insumo opcional, no preferible, procedente de
modelos generativos que introdujeron datos erróneos; citarlo le atribuía una
solvencia de la que carece. Todo dato que aporte debe verificarse en fuente
publicada, y es esa fuente la que se cita. La mención del borrador se añade a
la lista de errores frecuentes.

### Mínimo de cuatro referencias verificadas
Se incorpora a «Referencias Verificadas» el apartado «Número mínimo de
referencias»: cuatro como suelo, de las cuales al menos dos primarias o
institucionales. Motivo: los tres posts anteriores al del BAe Hawk se
entregaron con solo dos referencias.


---

## ACTUALIZACIONES DE PROCESAMIENTO V2.11 — 2026-08-20

- Se reescribe el apartado de imágenes: tamaño de casa **800 × 1.000** (`nacimiento`) y **1.200 × 675** (resto). Se permite ampliar con remuestreo de calidad. Derogado «resolución nativa sin ampliaciones». Errata 678 → 675. La resolución sigue fuera del post.
- Alineado con la Plantilla Maestra v2.14, regla maestra 12.

---

## ACTUALIZACIONES DE PROCESAMIENTO V2.12 — 2026-08-20

- El nombre de archivo de la imagen coincide con el del post (sin `.md`).
- Las referencias se cuentan por `<li>`, viñeta `-` y numeración `1.`.
- Alineado con la Plantilla Maestra v2.15, reglas 12, 14 y 15. *(Vigente hoy: v2.16.)*


---

## ACTUALIZACIONES DE PROCESAMIENTO V2.13 — 2026-08-21

### Alineación con los rectores corregidos
Pasada de coherencia entre los cuatro documentos, sin cambios de fondo.

- **Plantilla Maestra v2.16.** Segunda corrección de coherencia interna de los
  ejemplos: cabeceras al nivel 2 y con la capitalización canónica de la regla
  maestra 1, ejemplo de `seguridad` saneado (`## Referencias` →
  `## Referencias Verificadas`, `Metadatos de control` → `Metadatos de
  Control`, `alto` → `Alto`, `</div` sin cerrar) y cuatro ejemplos elevados al
  mínimo de cuatro referencias de la regla maestra 14.
- **Manual de Estilo v1.13.** § 8 renumerada en orden correlativo: el borrador
  pasa a § 8.3, el mínimo de cuatro referencias a § 8.4, la verificación mínima
  a § 8.5 y la verificación de contenido a § 8.6.
- **Instrucciones de Procesamiento v2.13.** Misma alineación.

Las reglas de este documento no cambian. Se recuerda que la sección
«Fichas de archivo, museo y biblioteca» de estas Instrucciones se corresponde
con la § 8.6 del Manual de Estilo y con la regla maestra 10 de la Plantilla.

## ACTUALIZACIONES DE FORMATO V2.14 — 2026-08-28

### Forma canónica de los enlaces internos: categorías dobles (apartado 4)
Se incorpora el párrafo «Categorías dobles»: un post con varias categorías en el
YAML enlaza con un segmento de ruta por categoría, en el orden del YAML. Motivo:
pendiente del 27-08-2026, documentado en el estado de la jornada bajo la
moratoria de rectores del 21-08; decisión del editor de 2026-08-28 de actualizar
los rectores afectados.

### Aclaración de tope en los enlaces cruzados (apartado 3)
Se enuncia expresamente que no existe tope numérico de salientes y que rige la
pertinencia. Motivo: unas notas de sesión imponían un máximo de 1–2 que la norma
nunca tuvo, y causaron la supresión y posterior restauración de un enlace
pertinente en el alta del Varig 254 (2026-08-28).

Alineadas en la misma fecha: Plantilla Maestra v2.17, Manual de Estilo v1.14 e
Instrucciones de Procesar v2.14.

---

## ACTUALIZACIONES DE FORMATO V2.15 — 2026-09-03

### Reescritura del apartado de rangos (decisiones D1-a y D2-a del editor)
«Grados militares» pasa a «Grados, jerarquías y tratamientos»: lista enunciativa de grados (ya no cerrada a seis ejemplos), regla expresa para el plural de grado ante lista de nombres propios, capitalización de los tratamientos honoríficos y académicos al preceder inmediatamente al nombre (D2-a) y reconfirmación de la minúscula de los cargos y oficios civiles (D1-a). Motivo: la redacción anterior, cerrada y muda en los tratamientos, era fuente de discrepancia recurrente; la auditoría del corpus del 03-09-2026 contó ≈34 residuos de grados en minúscula, 18 plurales sin norma escrita y 13 tratamientos divergentes entre posts.

### Incorporación del anexo comparativo (D3)
El documento del editor «Comparación de tratamientos y rangos» (pautas RAE / uso periodístico / protocolo venezolano) queda anexado a `docs/` como referencia normativa, citado desde la Plantilla Maestra v2.18 (regla maestra 5), el Manual de Estilo v1.15 (§ 4.3) y este apartado, como fundamento de la desviación expresa frente a la pauta RAE.

Alineadas en la misma fecha: Plantilla Maestra v2.18 y Manual de Estilo v1.15; Instrucciones de Procesar v2.14, sin novedad.

## ACTUALIZACIONES DE FORMATO V2.16 — 2026-09-20

### Normalización de los datos del commit (sección «Mensajes de commit para GitHub Desktop»)

La sección se reescribe con el formato vigente: dos bloques de texto en el
chat —Summary (una línea) y Description (máx. dos viñetas)— con contenido fijo
por bloque, y entrega únicamente a petición del editor tras su revisión y la
respuesta a sus observaciones. La tabla file-a-file queda fuera del mensaje
(chat/TXT). Motivo: el investigador entregaba los datos del commit con formas
distintas en cada sesión; orden del editor del 20-09-2026, que levanta la
moratoria solo para esta enmienda. Queda derogada la redacción del 12-08-2026
que incluía rutas de archivo en la Description.

Demás rectores: sin novedad.

---

## ACTUALIZACIONES DE FORMATO V2.17 — 2026-09-23

### Excepción institucional D1-b (apartado «Rangos, nombres y estilo histórico»)
Se incorpora la viñeta D1-b: el cargo civil se capitaliza cuando encabeza una denominación institucional capitalizada, en cualquier posición respecto al nombre propio; fuera de ese supuesto rige íntegra la minúscula de D1-a. Decisión del editor del 23-09-2026 al resolver la propuesta del 22-09, motivada por su propia corrección en el alta 1912-09-29 («Presidente de la República, General Juan Vicente Gómez»).

### Enlaces externos en el cuerpo (apartado 5 de «Enlaces: norma editorial vigente»)
Se reserva los enlaces a museos, archivos, repositorios, instituciones y fuentes documentales a `## Referencias Verificadas` y al `<figcaption>` que acredita la imagen; en el cuerpo narrativo solo se admiten enlaces internos y, excepcionalmente, el externo que sea el objeto mismo del relato. Se añaden dos viñetas a la lista de errores frecuentes y dos comprobaciones al Manual v1.17 (§ 14).

Alineadas en la misma fecha: Plantilla Maestra v2.19 y Manual de Estilo v1.17; Instrucciones de Procesar v2.14, sin novedad.

---

## ACTUALIZACIONES DE FORMATO V2.18 — 2026-09-29

### Asignación única por sección y banda de extensión para lectura móvil (apartado «Pautas de redacción para evitar repeticiones y extensión del post»)
Se codifica el principio «un dato, una sección» fuera del `Resumen Ejecutivo`, delimitando la función exclusiva de cada bloque, y se fija la banda orientativa no retroactiva de 1.150–1.500 palabras narrativas (tope de 1.550 palabras; 14–18 KB por archivo `.md`) para lectura ágil en smartphone. Decisión del editor del 29-09-2026 tras el alta 1931-10-05 (*Miss Veedol*).

### Brevedad de las viñetas en «Metadatos de Control» (máximo 150 palabras)
`## Metadatos de Control` recupera su formato telegráfico (65–120 palabras, tope de 150): las listas de fuentes consignan solo nombres cortos de instituciones o medios sin duplicar `## Referencias Verificadas`, y `Discrepancias resueltas` se resume en una sola línea concisa.

Alineadas en la misma fecha: Plantilla Maestra v2.20, Manual de Estilo v1.18, `tools/efemerides-linter.sh` y `docs/guia-del-linter.md`; Instrucciones de Procesar v2.14, sin novedad.

---

## ACTUALIZACIONES DE FORMATO V2.19 — 2026-10-01

### Supresión del TXT en la entrega de los datos del commit (apartado «Mensajes de commit para GitHub Desktop»)
El TXT de entrega queda suprimido: la tabla file-a-file (rutas dentro del repo, bytes, SHAs, blobs) se entrega únicamente en el chat, junto con los dos bloques del mensaje. Orden del editor del 01-10-2026, que levanta la moratoria solo para esta enmienda; motivo: el editor no descarga los TXT, no forman parte del repositorio y desaparecen al limpiar el espacio de trabajo del asistente.

Alineadas en la misma fecha: `tools/efemerides-linter.sh` (cabecera, sin auditorías nuevas), `docs/guia-del-linter.md` y `docs/protocolo-continuidad-sesiones.md`; Plantilla Maestra v2.20, Manual de Estilo v1.18 e Instrucciones de Procesar v2.14, sin novedad.

---

## ACTUALIZACIONES DE FORMATO V2.20 — 2026-10-02

### Coherencia de la política de commits

La prohibición absoluta de mencionar imágenes, conservada en el registro histórico de la v2.1, queda marcada como superada. La sección normativa vigente «Mensajes de commit para GitHub Desktop» no cambia de fondo: en las altas, la primera viñeta de la Description describe post, imagen, linter y ecos; la segunda, referencias, discrepancias y enlaces cruzados. La tabla file-a-file permanece fuera del mensaje y se entrega únicamente en el chat, sin TXT. Continúa prohibido relatar sustituciones, incidencias y otros cambios internos del flujo editorial.

### Alineación

Plantilla Maestra v2.21, Instrucciones de Procesar v2.15, `tools/efemerides-linter.sh`, `docs/guia-del-linter.md` y `docs/protocolo-continuidad-sesiones.md`. Manual de Estilo v1.18: sin novedad.

---

## ACTUALIZACIONES DE FORMATO V2.21 — 2026-10-19

- Tamaño de casa **único**: 1.200 × 675 para todas las categorías, incluida `nacimiento`. Derogado el 800 × 1.000 del retrato de nacimiento.
- Nuevo reparto del trabajo con la imagen: el investigador entrega al tamaño de casa si la toma lo permite; si el original es un retrato estrecho o no llega a las cotas, entrega el archivo nativo, comunica por chat sus dimensiones y el enlace directo a la fuente, y el recorte lo decide el editor. *(Sustituido por la v2.23, que atribuye el encuadre al editor en todas las altas.)*
- Comprobación del checklist y de la auditoría de imagen alineadas con la Plantilla Maestra v2.22, regla maestra 12. Aplicación hacia delante: no reabre cierres comunicados.

### Alineación

Plantilla Maestra v2.22, Instrucciones de Procesar v2.16, Manual de Estilo v1.19, `tools/efemerides-linter.sh`, `docs/guia-del-linter.md` y `docs/protocolo-continuidad-sesiones.md`.

---

## ACTUALIZACIONES DE FORMATO V2.22 — 2026-10-21

- Derogada la regla de cómputo de años transcurridos (v2.5). El post no
  consigna la distancia en años entre el hito y el presente.
- Se mantienen las distancias entre dos hechos pasados, las aproximaciones a
  un tercer hecho y el cómputo cuando el aniversario es el asunto de la
  efeméride, que debe llevar ancla explícita.
- Se sustituye en la lista de errores frecuentes el redondeo de la cifra por
  la inclusión indebida del recuento.
- No retroactivo: los 98 posts publicados con recuento conservan su cifra.

---

## ACTUALIZACIONES DE FORMATO V2.23 — 2026-10-21

### Reparto del trabajo con la imagen

Orden del editor del 21-10-2026: **el investigador elige la imagen; el editor la encuadra y la
convierte al tamaño de casa.**

- El `<figcaption>` lleva siempre el **enlace al archivo de origen**: es el dato con el que el
  editor descarga el original para encuadrarlo él mismo.
- El investigador **no entrega recorte propio** ni persigue que su archivo sea idéntico al del
  editor; la imagen publicada tras el empuje es la del editor y es la vigente.
- No se miden nitidez ni calidad de la imagen del editor, ni se preparan alternativas, salvo
  petición expresa.

Rige para las entregas posteriores al 21-10-2026 y no reabre cierres comunicados.

### Alineación

Plantilla Maestra v2.24, Instrucciones de Procesar v2.18, Manual de Estilo v1.21 y
`docs/protocolo-continuidad-sesiones.md`. Sin cambios en `tools/efemerides-linter.sh` ni en
`docs/guia-del-linter.md`: la imagen publicada sigue debiendo medir 1.200 × 675.

---

## ACTUALIZACIONES DE FORMATO V2.24 — 2026-10-22

### Títulos de realeza, nobleza y dignidades en minúscula (D1-c)

Decisión del editor del 22-10-2026: **los títulos reales, nobiliarios y dignidades caballerescas o
tradicionales van en minúscula inicial ante nombre propio o denominación nobiliaria**, conforme a
la *Ortografía* de la RAE y a D1-a (*el rey Alfonso XIII*, *el conde Ferdinand von Zeppelin*, *el
marqués d'Arlandes*, *sir Frank Whittle*, *el jeque Mohammed bin Rashid Al Maktoum*).

- Se añade la viñeta D1-c en «Rangos, nombres y estilo histórico» y el error correlativo en la
  lista de errores frecuentes.
- Quedan excluidos los sobrenombres antonomásticos (*el Barón Rojo*), las denominaciones propias de
  aeronaves, premios o instituciones (*Lucky Lady II*, *Copa del Rey*, *Aeropuerto Reina Sofía*),
  los topónimos (*Puerto Príncipe*, *Duque de Caxias*) y los títulos bibliográficos de
  `## Referencias Verificadas`.
- No retroactivo: `tools/efemerides-linter.sh` incorpora la auditoría `[AVISO] 13` (14 posts y 34
  ocurrencias residuales sobre los 661 posts del HEAD `ef6d75235e30`, con 0 cambios de veredicto).

### Alineación

Plantilla Maestra v2.25, Manual de Estilo v1.22, `tools/efemerides-linter.sh`,
`docs/guia-del-linter.md` y `docs/protocolo-continuidad-sesiones.md`. Instrucciones de Procesar
v2.18: sin novedad.

---

## ACTUALIZACIONES DE FORMATO V2.25 — 2026-11-14

### Fecha canónica y doble cómputo calendárico

Orden del editor del 14-11-2026: la fecha de la efeméride es la del calendario gregoriano y el paso
desde el juliano se rige por la tabla de desfases por centuria, con tres reglas de cierre: la
equivalencia se declara en el cuerpo, no se presume cuando la fuente no declara calendario y no se
convierte nada anterior al 15-10-1582.

- Se añade la sección «Fecha canónica y doble cómputo calendárico» antes de «Enlaces: norma
  editorial vigente».
- Motivo documentado: la convención regía de hecho en el corpus —1912-03-28 (Raskova) y 1909-05-10
  (Grizodúbova) la aplican—, pero no constaba en ninguno de los once documentos de `docs/` y
  `tools/`, de modo que su aplicación dependía de la interpretación de los precedentes.
- Alcance no retroactivo: no reabre cierres comunicados ni exige reconvertir fechas ya publicadas.
  La primera alta sujeta a la regla explícita es 1889-06-06 (Sikorsky), publicada en el commit
  `a1fe32abd`.

### Alineación

Plantilla Maestra v2.26, Manual de Estilo v1.23 y `docs/protocolo-continuidad-sesiones.md`.
`tools/efemerides-linter.sh` actualiza solo su cabecera de alineación, sin auditorías nuevas.
Instrucciones de Procesar v2.18: sin novedad.

---

## ACTUALIZACIONES DE FORMATO V2.26 — 2026-11-16

### Enmienda presidencial a D1-a («Presidente» y «Presidenta» ante nombre propio)

Decisión del editor del 16-11-2026: dentro de la regla D1-a sobre cargos civiles, **«Presidente» y
«Presidenta» referidos a un jefe o jefa de Estado van con mayúscula inicial ante nombre propio**
(*el Presidente Juan Pablo Rojas Paúl*, *el Presidente Francisco I. Madero*, *la Presidenta Claudia
Sheinbaum*).

- Se actualiza la viñeta de cargos civiles en «Rangos, nombres y estilo histórico» (sustituyendo el
  ejemplo presidencial previo de D1-a) y el error correlativo en la lista de errores frecuentes.
- Permanecen en minúscula el uso genérico sin nombre propio (*el propio presidente*),
  *vicepresidente*/*vicepresidenta* (*el vicepresidente Richard M. Nixon*),
  *expresidente*/*expresidenta* (*el expresidente Adolfo Suárez*) y la presidencia de empresas o
  asociaciones civiles (*su presidente Hans Thau* en IFATCA).
- No retroactivo: `tools/efemerides-linter.sh` retira `Presidente` de `CIVIL_RE` e incorpora la
  comprobación `[AVISO] 16` (**80 posts y 118 ocurrencias** residuales sobre los 744 posts del HEAD
  `5770364266e2`, más 1 exención en `1961-10-20` registrada en `tools/efemerides-rangos-excepciones.txt`
  y `docs/excepciones-rangos-y-tratamientos.md`, con **0 cambios de código de salida**).

### Alineación

Plantilla Maestra v2.27, Manual de Estilo v1.26, `tools/efemerides-linter.sh`,
`tools/efemerides-rangos-excepciones.txt`, `docs/excepciones-rangos-y-tratamientos.md`,
`docs/guia-del-linter.md` y `docs/protocolo-continuidad-sesiones.md`. Instrucciones de Procesar
v2.19 y `docs/anexo-comparacion-tratamientos-y-rangos.md`: sin novedad.

---

## ACTUALIZACIONES DE FORMATO V2.27 — 2026-12-07

### Texto ancla de enlaces cruzados (apartado 3)

Orden del editor del 07-12-2026: el enlace cruzado se integra en una oración histórica, natural y
gramatical; el ancla identifica el acontecimiento o referente desarrollado por el post de destino.
Se prohíben las llamadas editoriales a consultar la publicación y las anclas genéricas, salvo cuando
la publicación misma sea el tema del pasaje. Al retirar solo el marcado HTML, conservando el texto
visible, la oración debe seguir siendo una afirmación histórica comprensible.

La regla desarrolla —no sustituye— el criterio ya vigente en Instrucciones de Procesar v2.20, paso 5:
el `<a>` recae sobre el sintagma cuyo contenido desarrolla el destino. No altera la ubicación
preferente, la pertinencia, el tope numérico ni la forma canónica de la URL.

**No retroactiva:** no reabre publicaciones ni cierres anteriores. `tools/efemerides-linter.sh`
incorpora la auditoría `[AVISO] 19`, limitada a patrones léxicos explícitos, sin efecto en el veredicto;
la gramática, la naturalidad y la relación histórica exigen revisión humana.

### Alineación

Plantilla Maestra v2.29, Instrucciones de Procesar v2.20, `tools/efemerides-linter.sh` y
`docs/guia-del-linter.md`. Manual de Estilo v1.27: sin cambios.

---

## ACTUALIZACIONES DE FORMATO V2.30 — 2026-12-18

### Renovación del timestamp en correcciones

Toda corrección incorporada a un post publicado renueva el `Timestamp de verificación` al cierre, después de verificar la modificación y sus dependencias directas, ejecutar los controles aplicables y releer el archivo final. La revisión es proporcional: el sello no afirma que se haya reauditado todo el contenido histórico. Si la comprobación queda pendiente, el timestamp no se adelanta. La regla rige prospectivamente desde el 18-12-2026 para futuras correcciones, sin barrido masivo ni reapertura de posts no modificados.

### Alineación

Manual de Estilo v1.30, Plantilla Maestra v2.32 e Instrucciones de Procesar v2.23. No requiere cambios de linter ni auditoría retroactiva del corpus.
