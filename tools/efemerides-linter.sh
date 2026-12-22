#!/usr/bin/env bash
# ============================================================================
# efemerides-linter.sh — Validador estructural de posts de efemérides
# Normas auditadas: Plantilla Maestra v2.32 · Manual de Estilo v1.30 ·
# Instrucciones de Procesar v2.23 · Instrucciones de Formato v2.30 ·
# anexo y registro de excepciones de rangos/tratamientos.
# auditorías [AVISO] 15 (línea en blanco tras el <hr>), 16 (posición de la nota aclaratoria), 17
# (enlace a la fuente en el pie de foto), 18 (`excerpt` y demás claves del YAML en texto plano) y 19
# (patrones explícitos de ancla genérica o referencia metatextual en enlaces cruzados) y 20 (URL
# repetida dentro de un mismo compartimento: la lista de «## Referencias Verificadas» o un mismo pie
# de foto). La 20 obedece al alcance precisado en Formato v2.28 §3-§5: la unicidad de URL rige para
# los enlaces cruzados entre efemérides y no alcanza a la fuente del pie repetida en la lista. La 19 es
# heurística, no retroactiva y no computa como fallo ni altera el veredicto; ninguna de estas
# auditorías reabre cierres comunicados (§7.2.11: el script ejecuta la norma, no la crea). No incluye
# comprobación de cabecera seguida de prosa: es forma válida y no un defecto (Plantilla v2.29, regla 1).
# Reconstruido el 2026-09-03; alineado y preparado para versionado el 2026-09-05;
# alineado con Manual v1.16 (aviso léxico «adolecer», todas sus formas, § 4.2) el 2026-09-17;
# radio de las auditorías 9 y 10 ampliado a cualquier mención de «borrador» (reglas maestras 6 y 8) el 2026-09-17;
# alineado con Plantilla Maestra v2.19 · Manual de Estilo v1.17 · Instrucciones de Formato v2.17 el 2026-09-23
# (nuevas auditorías [AVISO]: cargo civil en minúscula ante denominación capitalizada — Manual v1.17 § 4.3,
# decisión D1-b — y reserva de enlaces externos — Manual v1.17 § 6.4);
# alineado con Plantilla Maestra v2.20 · Manual de Estilo v1.18 · Instrucciones de Formato v2.18 el 2026-09-29
# (nuevas auditorías [AVISO]: extensión narrativa 1.150–1.550 palabras — Manual v1.18 § 5.10 —, repeticiones
# de 7-gramas entre secciones fuera del Resumen Ejecutivo — Manual v1.18 § 5 — y extensión de los Metadatos
# de Control — Manual v1.18 § 10 —; las tres son no retroactivas y no computan como fallo);
# alineado con Instrucciones de Formato v2.19 el 2026-10-01
# (supresión del TXT en la entrega de los datos del commit; sin auditorías nuevas).
# alineado con Plantilla Maestra v2.21 · Instrucciones de Formato v2.20 · Instrucciones de Procesar v2.15 el 2026-10-02
# (corrección documental del flujo de commit; sin cambios de código ni auditorías nuevas).
# Recuento descriptivo de extensión actualizado el 2026-10-06; sin cambios funcionales.
# alineado con Instrucciones de Formato v2.20 (bandas por sección) el 2026-10-10
# (nueva auditoría [AVISO] 11: extensión de cada sección según las bandas de Formato v2.20 —Resumen 100–130,
#  Datos 140–190, Contexto 380–480, Desarrollo 300–400 con 5–7 hitos, Consecuencias 150–210, Legado 110–160—;
#  no retroactiva, no computa como fallo y admite exenciones en efemerides-rangos-excepciones.txt).
# alineado con Plantilla Maestra v2.22 · Instrucciones de Formato v2.21 · Instrucciones de Procesar v2.16 ·
# Manual de Estilo v1.19 el 2026-10-19
# (regla maestra 12: tamaño de casa único 1200x675 para todas las categorías, incluida nacimiento — cae la
#  bifurcación 800x1000 para nacimiento; cambio no retroactivo, no reabre los cierres comunicados).
# alineado con Plantilla Maestra v2.23 · Manual de Estilo v1.20 · Instrucciones de Procesar v2.17 ·
# Instrucciones de Formato v2.22 el 2026-10-21
# (derogada la regla de cómputo de años transcurridos — Manual v1.20 § 5.9 —: nueva auditoría
#  [AVISO] 12, que señala todo recuento anclado al presente; no retroactiva y no computa como fallo).
# alineado con Plantilla Maestra v2.24 · Instrucciones de Formato v2.23 · Instrucciones de Procesar v2.18 ·
# Manual de Estilo v1.21 el 2026-10-21 (reparto del trabajo con la imagen; sin cambios de código).
# alineado con Plantilla Maestra v2.25 · Manual de Estilo v1.22 · Instrucciones de Formato v2.24 el 2026-10-22
# (Instrucciones de Procesar v2.18: sin novedad; decisión D1-c — Manual v1.22 § 4.3, regla maestra 5 —:
#  nueva auditoría [AVISO] 13, que señala títulos de realeza, nobleza y dignidades capitalizados ante
#  nombre propio o denominación nobiliaria; no retroactiva y no computa como fallo).
# calibración de la auditoría [AVISO] 12 el 2026-10-22: reescrita en awk POSIX (compatible con
#  bash 3.2 de macOS sin arrays asociativos) para auditar todas las ocurrencias de YAML (title/excerpt),
#  cuerpo y Nota aclaratoria —incluidos apócopes un/veintiún, «A X años de…», «casi/más de X años»,
#  edad viva «cumple X años» y «Un siglo después» sin ancla—, descartando edades biográficas,
#  fallecimientos/jubilaciones fechados, duraciones cerradas y conmemoraciones con fecha completa.
# nueva comprobación 14 el 2026-10-25 (orden del editor tras el alta 1979-10-31): marcado de
#  «## Referencias Verificadas» — envoltorio obligatorio <div class="references">, aviso ante
#  cualquier clase ajena a la hoja de estilos del sitio (p. ej. references-box) y aviso ante lista
#  Markdown sin <li>; en modo [AVISO], no retroactiva y sin cambios de veredicto en el corpus.
# nueva comprobación 15 el 2026-11-01 (orden del editor: que el pie de foto breve se respete siempre):
#  extensión del <figcaption class="post-caption"> — banda de 20 a 30 palabras, contadas sobre el texto
#  visible una vez descontadas las etiquetas HTML y, con ellas, las URL; señala tanto el pie recargado
#  (crónica o ficha técnica) como el que no llega al mínimo descriptivo. En modo [AVISO], no retroactiva
#  y sin cambios de veredicto ni de código de salida en el corpus.
#
# alineado con Plantilla Maestra v2.26 · Instrucciones de Formato v2.25 · Manual de Estilo v1.23
#  el 2026-11-14 (regla de fecha canónica y doble cómputo calendárico; cambio documental:
#  sin auditorías nuevas, sin cambios de código y con 0 diferencias de veredicto en el corpus).
#
# realineado con Instrucciones de Procesar v2.19 · Manual de Estilo v1.24 el 2026-11-14
#  (regla permanente del barrido obligatorio de enlaces recíprocos; cambio documental:
#  sin auditorías nuevas, sin cambios de código y con 0 diferencias de veredicto en el corpus).
#
# alineado con Plantilla Maestra v2.28 · Manual de Estilo v1.27 · Instrucciones de Formato v2.26
#  el 2026-11-16 (orden del editor: enmienda presidencial de D1-a —«Presidente» y «Presidenta»
#  como jefes de Estado se escriben con mayúscula inicial ante nombre propio—; se retira
#  «Presidente» de CIVIL_RE y se añade la comprobación [AVISO] 16, no retroactiva, para señalar
#  «presidente/a» en minúscula ante nombre propio. Fotografía de corpus HEAD 5770364266e2:
#  80 posts y 118 ocurrencias de jefe/a de Estado + 1 exención en 1961-10-20; 0 cambios de salida).
# alineado con Manual de Estilo v1.27 el 2026-11-20 (léxico del contacto con la superficie:
#  aterrizar, amerizar y apontar en lugar de «tomar/toma»; comprobación [AVISO] 17, no
#  retroactiva, con exención de locuciones figuradas. Fotografía de corpus HEAD 111105ceb1:
#  50 posts con aviso y 56 ocurrencias sobre 759; 0 cambios de salida).
# alineado con Manual de Estilo v1.27 el 2026-11-20 (comprobación [AVISO] 18: recuento de
#  motores coherente con la configuración del modelo; tabla mínima de modelos unívocos; orden
#  del editor tras el error del alta 2023-11-28, que atribuyó cuatro Trent 1000 a un bimotor).
# auditoría 11 profundizada el 2026-11-25 (orden del editor): la comprobación de enlaces
#  internos deja de limitarse a la forma de la URL y delega en verifica-enlaces.py —que debe
#  copiarse junto a este script— la coherencia de categoría (incluidas las categorías dobles,
#  /espacial/accidente/…), la de fecha, la existencia del destino en el corpus y la repetición.
#  Conserva el autoenlace y la fecha con guiones para los posts no publicados; si falta el
#  script, python3 o el corpus, degrada a la comprobación anterior y lo advierte. No añade
#  comprobaciones: el recuento de [OK] y el veredicto del corpus no cambian.
# auditoría 9 («Discrepancias resueltas») afinada el 2026-12-06 (orden del editor, Opción B):
#  contextualiza 40[34] con marcadores HTTP/error/respuesta y acota «acceso» y «entorno» a
#  locuciones de incidencia de proceso, evitando falsos positivos en cifras aeronáuticas (como
#  «404–405 mph» en 1940-05-29 o «1.404» misiones en 1922-04-19), e imprime el fragmento
#  detectado en el mensaje [FALLECE]. No añade comprobaciones ni cambia el veredicto de los
#  804 posts del corpus.
# alineado con Plantilla Maestra v2.29 · Instrucciones de Formato v2.27 · Instrucciones de Procesar
#  v2.20 el 2026-12-07: nueva auditoría [AVISO] 19 para patrones explícitos de texto ancla en enlaces
#  cruzados, no retroactiva y sin efecto en el veredicto. La comprobación contextual se limita al
#  texto anterior al enlace: eliminada la asociación con la línea completa que marcaba falsamente
#  RB-45C. En HEAD f0144b55d482 (807 posts), 40 candidatos en 31 posts —no son infracciones
#  confirmadas—; regresión de salida en muestra de 8 posts, incluido ese control: 0 diferencias.
#  El bloque no llama a fail() ni modifica FAILS.
# guardia operativa de layout de workspace añadida el 2026-12-22 (orden del editor: evitar repetir
#  en-proceso/ dentro de sesion-efemerides-*/ o copias duplicadas de _posts/ en /home/user/):
#  en entorno limpio (o fuera de /home/user) no imprime nada ni altera el recuento de [OK] ni el
#  código de salida; respeta --solo-rangos a través de fail().
# Uso:   efemerides-linter.sh /ruta/al/post.md [ruta/al/directorio/img]
# Salidas: las comprobaciones estructurales imprimen [OK]/[FALLECE]; las heurísticas, [AVISO]. Exit 0 = aprobado.
# ============================================================================
set -u
export LC_ALL=C.UTF-8   # clases [áéíóú] por carácter, no por byte (corr. 2026-09-03: frag truncados y contaje de líneas)

FILE=""; SOLO=0; IMGARG=""
for a in "$@"; do
  case "$a" in
    --solo-rangos) SOLO=1 ;;
    *) if [ -z "$FILE" ]; then FILE="$a"; elif [ -z "$IMGARG" ]; then IMGARG="$a"; fi ;;
  esac
done
if [ -z "$FILE" ] || [ ! -f "$FILE" ]; then
  echo "USO: $0 /ruta/al/post.md [directorio-de-imagenes] [--solo-rangos]"
  exit 2
fi

BASENAME=$(basename "$FILE" .md)
BODY=$(sed -n '/^---$/,$p' "$FILE" | sed '1d;/^---$/,$d!' 2>/dev/null)
# Extrae el cuerpo (tras el segundo --- del YAML)
BODY=$(awk 'c==2{print} /^---$/{c++}' "$FILE")
YAML=$(awk 'c<2{print} /^---$/{c++}' "$FILE" | sed '1d')

FAILS=0
ok()   { printf '[OK]      %s\n' "$1"; }
RANGO_PAT='Grado o jerarquía en minúscula|Tratamiento en minúscula|Cargo civil capitalizado'
SKIPPED=0
GREP_ERR=""
EXC=''
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
for EXC_FILE in "$SCRIPT_DIR/efemerides-rangos-excepciones.txt" /home/user/efemerides-rangos-excepciones.txt; do
  if [ -f "$EXC_FILE" ]; then
    EXC=$(grep -vE '^[[:space:]]*(#|$)' "$EXC_FILE")
    break
  fi
done
exc_hit() { # $1=file basename, $2=frag: imprime motivo si hay excepción
  [ -z "$EXC" ] && return 1
  while IFS='|' read -r ef fg mo; do
    [ "$1" = "$ef" ] && case "$2" in *"$fg"*) echo "$mo"; return 0 ;; esac
  done <<< "$EXC"; return 1
}
fail() {
  printf '[FALLECE] %s\n' "$1"
  if [ "$SOLO" = 1 ] && ! grep -qE "$RANGO_PAT" <<<"$1"; then
    SKIPPED=$((SKIPPED+1))
  else
    FAILS=$((FAILS+1))
  fi
}

# ---------------------------------------------------------------- YAML (1)
grep -q "^layout: post$" <<<"$YAML" && ok "YAML: layout: post" || fail "YAML: falta layout: post"
grep -q "^title: " <<<"$YAML" && ok "YAML: title presente" || fail "YAML: falta title"
grep -q "^author: Enrique Pomares$" <<<"$YAML" && ok "YAML: autor Enrique Pomares" || fail "YAML: autor debe ser 'Enrique Pomares'"
grep -q "^pais: " <<<"$YAML" && ok "YAML: pais presente" || fail "YAML: falta pais"
grep -q "^excerpt: " <<<"$YAML" && ok "YAML: excerpt presente" || fail "YAML: falta excerpt"
DATE_LINE=$(grep -m1 "^date: " <<<"$YAML" | sed 's/date: //')
IMG_LINE=$(grep -m1 "^image: " <<<"$YAML" | sed 's/image: //')
CATS=$(grep -m1 "^categories: " <<<"$YAML" | sed -E 's/categories: \[([^]]*)\]/\1/' | tr -d ' ')

# Fecha coherente con el nombre de archivo
[[ "$BASENAME" == "$DATE_LINE"-* ]] && ok "YAML: date ($DATE_LINE) coincide con el nombre de archivo" \
  || fail "YAML: date '$DATE_LINE' no coincide con '$BASENAME'"

# Título con patrón "[día] de [mes] de [año] | ..."
YEAR=$(cut -d- -f1 <<<"$DATE_LINE"); MON=$(cut -d- -f2 <<<"$DATE_LINE"); DAY=$(cut -d- -f3 <<<"$DATE_LINE")
MONTHS=(x enero febrero marzo abril mayo junio julio agosto septiembre octubre noviembre diciembre)
MONNAME=$(printf '%s' "${MONTHS[$((10#$MON))]}")
DAYN=$((10#$DAY))
grep -q "^title: \"${DAYN} de ${MONNAME} de ${YEAR} | .*\"$" "$FILE" \
  && ok "YAML: título sigue el patrón «D de M de AAAA | …»" \
  || fail "YAML: el título no sigue el patrón «${DAYN} de ${MONNAME} de ${YEAR} | …»"

# Imagen: nombre = nombre del post
SLUG="${BASENAME#"$DATE_LINE"-}"
IMG_OK=0
for ext in webp jpg jpeg; do
  [ "$IMG_LINE" = "${DATE_LINE}-${SLUG}.${ext}" ] && IMG_OK=1
done
[ $IMG_OK -eq 1 ] && ok "YAML: image ('$IMG_LINE') coincide con el nombre del post" \
  || fail "YAML: image '$IMG_LINE' debe ser '${DATE_LINE}-${SLUG}.webp'"

# Categorías conocidas
case "$CATS" in
  nacimiento|evento|fundacion|accidente|seguridad|espacial|supervivencia|conmemoracion|"espacial,accidente")
    ok "YAML: categoría(s) válidas: [$CATS]" ;;
  *) fail "YAML: categoría(s) no reconocidas: [$CATS]" ;;
esac

# ------------------------------------------------------- Cabeceras rígidas (2)
REQ_H2=("## Datos verificados del evento" "## Contexto Histórico" "## Desarrollo Cronológico" "## Consecuencias e Impacto" "## Legado" "## Referencias Verificadas" "## Metadatos de Control")
ACTUAL=$(grep -E "^## " <<<"$BODY")
for h in "${REQ_H2[@]}"; do
  grep -qxF "$h" <<<"$ACTUAL" && ok "Cabecera presente: $h" || fail "Falta cabecera normativa: $h"
done
# Variantes: toda H2 distinta de las siete normativas se enumera (sección
# adicional legítima → AVISO; sustitución de una normativa → FALLECE por recuento/orden)
EXTRA_H2=$(grep -E "^## " <<<"$BODY" | grep -vxF -e "${REQ_H2[0]}" -e "${REQ_H2[1]}" -e "${REQ_H2[2]}" -e "${REQ_H2[3]}" -e "${REQ_H2[4]}" -e "${REQ_H2[5]}" -e "${REQ_H2[6]}" || true)
if [ -n "$EXTRA_H2" ]; then
  printf '[AVISO]   H2 no normativa presente (verificar que sea sección adicional legítima):\n'
  while IFS= read -r x; do printf '          %s\n' "$x"; done <<<"$EXTRA_H2"
else
  ok "Sin variantes ni secciones H2 adicionales"
fi
# Orden exacto
N_H2=$(grep -cE "^## " <<<"$BODY")
if [ "$N_H2" -ne 7 ]; then fail "Recuento de H2: se esperan 7, hay $N_H2"; else
  ORDER_OK=1; LAST=0
  for h in "${REQ_H2[@]}"; do
    POS=$(grep -nxF "$h" <<<"$BODY" | cut -d: -f1)
    [ -n "$POS" ] && [ "$POS" -gt "$LAST" ] || { ORDER_OK=0; break; }
    LAST=$POS
  done
  [ $ORDER_OK -eq 1 ] && ok "Las 7 H2 aparecen en el orden normativo" || fail "El orden de las H2 no es el normativo"
fi

# ------------------------------------------------- Resumen Ejecutivo (3)
if grep -qxF '<!-- ## Resumen Ejecutivo -->' <<<"$BODY"; then
  ok "Tag literal '<!-- ## Resumen Ejecutivo -->' presente"
  NEXT=$(grep -A1 -xF '<!-- ## Resumen Ejecutivo -->' <<<"$BODY" | tail -1)
  [ "$NEXT" = '<div class="highlight-box">' ] && ok "El tag va seguido de <div class=\"highlight-box\">" \
    || fail "Tras el tag debe ir exactamente <div class=\"highlight-box\"> (encontrado: '$NEXT')"
  grep -q '</div>' <<<"$BODY" && ok "highlight-box cerrado" || fail "highlight-box sin cierre </div>"
else
  fail "Falta el tag literal '<!-- ## Resumen Ejecutivo -->'"
fi

# --------------------------------------------- Contexto Histórico desglosado (4)
CTX=$(awk '/^## Contexto Histórico$/{f=1;next} /^## /{f=0} f' <<<"$BODY")
H3S=$(grep -E "^### " <<<"$CTX")
for h3 in "### Entorno social" "### Entorno tecnológico" "### Entorno cultural"; do
  grep -qxF "$h3" <<<"$H3S" && ok "Contexto Histórico: $h3 presente" || fail "Contexto Histórico: falta '$h3' (desglose obligatorio)"
done
N_H3=$(grep -cE "^### " <<<"$CTX")
[ "$N_H3" -eq 3 ] && ok "Contexto Histórico: exactamente 3 subsecciones" || fail "Contexto Histórico: se exigen 3 subsecciones H3 exactas, hay $N_H3"

# --------------------------------------------------- Figura inicial (5)
FIRST_BLOCK=$(grep -nE "^(<figure>|## |<div )" <<<"$BODY" | head -1 | cut -d: -f2-)
[ "$FIRST_BLOCK" = "<figure>" ] && ok "El cuerpo inicia con <figure>" || fail "El cuerpo debe iniciar con <figure> (encontrado: '$FIRST_BLOCK')"
grep -q 'class="post-image"' <<<"$BODY" && ok "<img class=\"post-image\">" || fail "Falta class=\"post-image\" en <img>"
grep -q 'class="post-caption"' <<<"$BODY" && ok "<figcaption class=\"post-caption\">" || fail "Falta class=\"post-caption\" en <figcaption>"
grep -q "assets/img/${IMG_LINE}" <<<"$BODY" && ok "src del <figure> apunta a la imagen del YAML" || fail "src del <figure> no coincide con '$IMG_LINE'"

# ------------------------------------------- Divisores y gradiente (regla 13) (6)
GRAD=""
case "$CATS" in
  nacimiento|fundacion)       GRAD="#1b5e20, #2e7d32" ;;
  evento)                     GRAD="#1565c0, #42a5f5" ;;
  accidente)                  GRAD="#b71c1c, #c62828" ;;
  espacial)                   GRAD="#0d47a1, #29b6f6" ;;
  seguridad)                 GRAD="#0d47a1, #546e7a" ;;
  supervivencia)              GRAD="#2e7d32, #ef6c00" ;;
  conmemoracion)              GRAD="#2e7d32, #66bb6a, #fbc02d, #f9a825" ;;
  "espacial,accidente")       GRAD="#0b2545, #134074, #e74c3c, #c0392b" ;;
esac
CANON_HR="<hr style=\"margin: 2rem 0; border: none; height: 2px; background: linear-gradient(to right, ${GRAD});\">"
TOTAL_HR=$(grep -c "^<hr" <<<"$BODY")
CORRECT_HR=$(grep -cxF "$CANON_HR" <<<"$BODY")
HAS_NOTE=$(grep -c '^<div class="note-box">' <<<"$BODY")
EXPECTED_HR=$(( N_H2 + HAS_NOTE + 1 ))
if [ $N_H2 -gt 0 ]; then
  [ "$TOTAL_HR" -eq "$EXPECTED_HR" ] && ok "Recuento de divisores: $TOTAL_HR (=$EXPECTED_HR esperados)" \
    || fail "Recuento de divisores: hay $TOTAL_HR, se esperan $EXPECTED_HR (figura|resumen + resumen|H2 + entre bloques)"
fi
[ "$TOTAL_HR" -eq "$CORRECT_HR" ] && ok "Todos los divisores usan el gradiente normativo de [$CATS]" \
  || fail "Hay $((TOTAL_HR-CORRECT_HR)) divisor(es) con gradiente ajeno, reversible o <hr> plano (categoría [$CATS] exige '${GRAD}')"

# ------------------------- Párrafo introductorio tras títulos (regla del editor 2026-09-03)
# Ningún título puede quedar seguido de otro título: debe abrir con párrafo introductorio
# (o, si la sección representa una lista cronológica/de viñetas, con el primer elemento de lista).
NO_INTRO=$(awk '
  /^#{2,4} /{
    t=$0
    while ((getline l) > 0) {
      if (l ~ /^[[:space:]]*$/) continue
      if (l ~ /^#{1,6} /) print substr(t,1,60) "  →  " substr(l,1,44)
      break
    }
  }' "$FILE")
if [ -z "$NO_INTRO" ]; then
  ok "Todo título abre con párrafo introductorio o contenido de lista"
else
  while IFS= read -r ln; do
    fail "Título sin párrafo introductorio: «${ln}» (regla del editor 2026-09-03; solo eximen las secciones que abren con lista)"
  done <<< "$NO_INTRO"
fi

# -------------------------------------- Enlaces HTML con estilo (regla 2) (7)
BAD_A=$(grep -oE '<a [^>]*>' <<<"$BODY" | grep -vc 'style="color: #315fea; text-decoration: none;"')
[ "${BAD_A:-0}" -eq 0 ] && ok "Todo <a> del cuerpo usa el estilo sin subrayado" \
  || fail "$BAD_A enlace(s) <a> carecen de style=\"color: #315fea; text-decoration: none;\""
grep -qE 'href="\[https?:[^]]*\]\(' <<<"$BODY" && fail "Enlace mal formado href=\"[URL](URL)\"" || ok "Sin enlaces href=\"[URL](URL)\""
grep -qE '\[[^]]+\]\(https?://' <<<"$BODY" && fail "Hay enlaces Markdown en el cuerpo (deben ser HTML)" || ok "Sin enlaces Markdown en el cuerpo"

# ------------------------------------------------ Referencias (regla 14) (8)
REFS=$(awk '/^## Referencias Verificadas$/{f=1;next} /^## /{f=0} f' <<<"$BODY")
NREFS=$(grep -cE '^\s*(<li>|[-*] |[0-9]+\. )' <<<"$REFS")
[ "$NREFS" -ge 4 ] && ok "Referencias verificadas: $NREFS (mínimo 4, contando <li>/viñeta/numeradas)" \
  || fail "Referencias verificadas: solo $NREFS — se exigen al menos 4"
[ "$NREFS" -eq 0 ] && fail "La sección de referencias está vacía"

# --------------------------------------- Marcado de Referencias (regla 14-bis) (8-bis)
# Aviso, no fallo (no retroactiva): la Plantilla Maestra fija el patrón
# <div class="references"><ul><li>…</li></ul></div> y la hoja de estilos del sitio
# (assets/css/main.css) solo define .references; una clase ajena —p. ej. «references-box»—
# no tiene regla asociada y deja la sección sin caja. Números y clases: docs/guia-del-linter.md.
# El bloque termina en el primer divisor: así la nota aclaratoria posterior (note-box)
# no se confunde con el envoltorio de las referencias.
REFS_BLOQUE=$(printf '%s\n' "$REFS" | awk '/^<hr/{exit} {print}')
if grep -q '<div class="references">' <<<"$REFS_BLOQUE"; then
  ok "Referencias: envoltorio normativo <div class=\"references\">"
else
  printf '[AVISO]   Referencias sin el envoltorio <div class="references"> (Plantilla Maestra: la hoja de estilos solo define .references; no retroactivo)\n'
fi
# Solo cuenta el envoltorio: las clases que aparecen ANTES de la primera entrada de la lista.
# Así la nota aclaratoria posterior (note-box) no se confunde con el envoltorio de las referencias.
REFS_PRE=$(printf '%s\n' "$REFS_BLOQUE" | awk '/^[[:space:]]*(<li>|[-*] |[0-9]+\. )/{exit} {print}')
REFS_CLASES=$(grep -oE 'class="[^"]*"' <<<"$REFS_PRE" | sed -e 's/^class="//' -e 's/"$//' | tr ' ' '\n' | grep -vx 'references' | sort -u | tr '\n' ' ' || true)
if [ -n "${REFS_CLASES:-}" ]; then
  printf '[AVISO]   Referencias: clase de envoltorio ajena a la hoja de estilos: «%s» (usar <div class="references">; no retroactivo)\n' "$(printf '%s' "$REFS_CLASES" | sed -e 's/[[:space:]]*$//')"
fi
if grep -qE '^[[:space:]]*([-*] |[0-9]+\. )' <<<"$REFS_BLOQUE" && ! grep -q '<li>' <<<"$REFS_BLOQUE"; then
  printf '[AVISO]   Referencias en lista Markdown (viñeta o numeración) en lugar de <li> dentro de <ul> (Plantilla Maestra: patrón <div class="references"><ul><li>; no retroactivo)\n'
fi

# ------------------------------------------------- Metadatos de Control (9)
META=$(awk '/^## Metadatos de Control$/{f=1;next} f' <<<"$BODY")
for f in "Timestamp de verificación" "Fuentes primarias/institucionales consultadas" "Nivel de confianza" "Cláusula final"; do
  grep -q "\*\*$f" <<<"$META" && ok "Metadatos: campo '$f' presente" || fail "Metadatos: falta el campo '$f'"
done
grep -qE '\*\*Nivel de confianza:\*\* (Alto|Medio|Bajo)' <<<"$META" && ok "Metadatos: nivel de confianza válido" || fail "Metadatos: Nivel de confianza debe ser Alto / Medio / Bajo"
grep -qi "años transcurridos" <<<"$META" && fail "Metadatos: contiene 'Años transcurridos' (campo derogado — Manual v1.20 § 5.9: el post no consigna la distancia en años con el presente)" || ok "Metadatos: sin campo 'Años transcurridos'"
grep -qi "borrador" <<<"$META" && fail "Metadatos: cita el borrador preliminar (regla maestra 6; radio: la palabra «borrador» en cualquier formulación)" || ok "Metadatos: no cita el borrador preliminar"
# Discrepancias: solo divergencias entre fuentes publicadas — advertencia de revisión
# Afinada el 2026-12-06 (Opción B): exige contexto HTTP/error para 403/404 y contexto de
# proceso para «acceso» y «entorno», evitando falsos positivos en cifras aeronáuticas.
DISC=$(grep '\*\*Discrepancias resueltas:\*\*' <<<"$META")
if [ -n "$DISC" ]; then
  DISC_PAT='\bborrador(es)?\b|\b(http(/[0-9.]+)?|error(es)?|c[oó]digos?|status|estados?|respuestas?|devolvi[oó]|retorn[oó]|arroj[oó])[[:space:]:-]{1,3}40[34]\b|\b40[34][[:space:]]+(forbidden|not[[:space:]]+found|en[[:space:]]+(la[[:space:]]+)?(web|url|fuente|p[aá]gina|enlace))\b|\b(sin|problemas?[[:space:]]+de|bloqueos?[[:space:]]+de|(restricci[oó]n|restricciones)[[:space:]]+de|imposibilidad[[:space:]]+de|fallos?[[:space:]]+de|error(es)?[[:space:]]+de)[[:space:]]+acceso\b|\bacceso[[:space:]]+(denegado|bloqueado|restringido|directo[[:space:]]+a[[:space:]]+la[[:space:]]+(web|url|fuente))\b|\b(en[[:space:]]+este|por[[:space:]]+el|desde[[:space:]]+el|(limitaci[oó]n|limitaciones|restricci[oó]n|restricciones)[[:space:]]+del)[[:space:]]+entorno\b|\bentorno[[:space:]]+(de[[:space:]]+(red|ejecuci[oó]n|verificaci[oó]n|trabajo|pruebas)|sandbox|aislado|restringido|local)\b|verific[oó] la coherencia'
  DISC_HIT=$(grep -oiE "$DISC_PAT" <<<"$DISC" | head -1 || true)
  if [ -n "$DISC_HIT" ]; then
    fail "«Discrepancias resueltas» documenta incidencias del proceso («${DISC_HIT}»), no divergencias entre fuentes"
  else
    ok "«Discrepancias resueltas» presente (revisar que refleje solo divergencias entre fuentes publicadas)"
  fi
else
  ok "«Discrepancias resueltas» omitido (correcto si no hubo divergencias entre fuentes)"
fi

# --------------------------------------------- Principio de documento limpio (10)
# Radio: la palabra «borrador» en cualquier formulación («borrador de la investigación preliminar», «borrador del investigador»…), no solo la fórmula derogada (corr. 2026-09-17, lote BORR-01).
BORR=$(grep -niE 'borrador' <<<"$BODY" || true)
if [ -n "$BORR" ]; then
  while IFS= read -r l; do
    n="${l%%:*}"; frag=$(sed 's/^[0-9]*://' <<<"$l" | grep -oiE '.{0,40}borrador.{0,40}' | head -1)
    fail "El post menciona el borrador preliminar (línea $n del cuerpo): «$frag» — regla maestra 8, Manual v1.16 § 8.3"
  done <<<"$BORR"
else
  ok "Sin menciones al borrador preliminar"
fi
grep -qE '\[citation:[0-9]+\]|\[VERIFICADO\]' <<<"$BODY" && fail "Marcadores automáticos presentes ([citation:X] / [VERIFICADO])" || ok "Sin marcadores automáticos"
grep -qiE "pendiente de revisi[oó]n|mayor resoluci[oó]n disponible" <<<"$BODY" && fail "Hay líneas de estado del documento o notas de resolución (prohibidas)" || ok "Sin líneas de estado ni notas de resolución"

# ------------------------------------------ Enlaces internos canónicos (11)
# Hasta el 2026-11-25 esta auditoría contrastaba solo la FORMA de la URL con una
# expresión regular: no miraba el destino. Desde esa fecha delega la verificación
# profunda en verifica-enlaces.py, que debe estar junto a este script, y comprueba
# además: (a) patrón canónico con uno o varios segmentos de categoría —los posts
# con categorías dobles publican bajo /espacial/accidente/AAAA/MM/DD/, y enlazarlos
# con un solo segmento da 404—; (b) que el prefijo de categoría coincida con las
# categorías del destino y en el orden del YAML; (c) que la fecha de la URL sea la
# del destino; (d) que el destino exista en el corpus (enlace muerto) y que no se
# repita. El autoenlace y la fecha con guiones se siguen comprobando aquí, porque
# estas dos reglas valen también para posts aún no publicados, que no están en el
# corpus. Si falta python3, falta el script o no se localiza el corpus, la
# auditoría se degrada a la comprobación de forma anterior y lo advierte: nunca
# calla ni aprueba en falso.
INTERNAL=$(grep -oE 'https://www\.efemeridesdeaviacion\.com/[^")]*' <<<"$BODY" | sort -u)
LINK_FAIL=0
ENL_SCRIPT="$SCRIPT_DIR/verifica-enlaces.py"
CORPUS_DIR=""
for C in "$SCRIPT_DIR/../corpus/_posts" "$PWD/corpus/_posts" "$PWD/_posts" "$SCRIPT_DIR/corpus/_posts"; do
  [ -d "$C" ] && { CORPUS_DIR="$C"; break; }
done
PYBIN=$(command -v python3 2>/dev/null || true)

if [ -n "$INTERNAL" ]; then
  SELF_PATH="/$(printf '%04d' "$((10#$YEAR))")/$(printf '%02d' "$((10#$MON))")/$(printf '%02d' "$((10#$DAY))")/${SLUG}.html"
  while IFS= read -r u; do
    [[ "$u" == *"$SELF_PATH"* ]] && { fail "El post se enlaza a sí mismo: $u"; LINK_FAIL=1; }
    [[ "$u" == *"${DATE_LINE}-"* ]] && { fail "Enlace interno con fecha unida por guiones: $u"; LINK_FAIL=1; }
  done <<<"$INTERNAL"

  if [ -n "$PYBIN" ] && [ -f "$ENL_SCRIPT" ] && [ -n "$CORPUS_DIR" ]; then
    ENL_OUT=$("$PYBIN" "$ENL_SCRIPT" --corpus "$CORPUS_DIR" validar "$FILE" 2>&1) || true
    # guarda: si el verificador no llegó a emitir su línea de salida, no se aprueba nada
    if ! grep -q '^SALIDA: ' <<<"$ENL_OUT"; then
      printf '[AVISO]   Enlaces internos: el verificador no terminó correctamente; se degrada a la comprobación de forma.\n'
      printf '%s\n' "$ENL_OUT" | sed -n '1,3p' | sed 's/^/           · /'
      ENL_OUT=""
    fi
    while IFS= read -r l; do
      [ -z "$l" ] && continue
      case "$l" in
        *'[FALLO] '*)
          msg="${l#*\[FALLO\] }"
          case "$msg" in
            "El post se enlaza a sí mismo"*) continue ;;   # ya emitido arriba, no se cuenta dos veces
          esac
          fail "Enlaces internos: $msg"; LINK_FAIL=1 ;;
        *'[AVISO] '*)
          printf '[AVISO]   Enlaces internos: %s\n' "${l#*\[AVISO\] }" ;;
      esac
    done <<<"$ENL_OUT"
    if ! grep -q '^SALIDA: ' <<<"$ENL_OUT"; then
      while IFS= read -r u; do
        [[ "$u" =~ ^https://www\.efemeridesdeaviacion\.com/[a-z]+(/[a-z]+)?/[0-9]{4}/[0-9]{2}/[0-9]{2}/[^/-][^/]*\.html$ ]] \
          || { fail "Enlace interno fuera del patrón canónico (fecha en barras, slug sin guion terminal): $u"; LINK_FAIL=1; }
      done <<<"$INTERNAL"
    fi
    N_ENL=$(grep -c '' <<<"$INTERNAL")
    if grep -q '^SALIDA: ' <<<"$ENL_OUT"; then
      [ $LINK_FAIL -eq 0 ] && ok "Enlaces internos conformes al patrón canónico de Jekyll ($N_ENL enlace(s): categoría, fecha y destino verificados)"
    else
      [ $LINK_FAIL -eq 0 ] && ok "Enlaces internos conformes al patrón canónico de Jekyll ($N_ENL enlace(s); solo forma: ver aviso)"
    fi
  else
    if [ -z "$PYBIN" ]; then MOTIVO="python3 no disponible en el PATH"
    elif [ ! -f "$ENL_SCRIPT" ]; then MOTIVO="falta $ENL_SCRIPT (debe copiarse junto al linter)"
    else MOTIVO="no se localizó el corpus de posts (usar --corpus en verifica-enlaces.py)"; fi
    printf '[AVISO]   Enlaces internos: verificación de categoría, fecha y destino NO ejecutada — %s. Solo se comprobó la forma de la URL.\n' "$MOTIVO"
    while IFS= read -r u; do
      [[ "$u" =~ ^https://www\.efemeridesdeaviacion\.com/[a-z]+(/[a-z]+)?/[0-9]{4}/[0-9]{2}/[0-9]{2}/[^/-][^/]*\.html$ ]] \
        || { fail "Enlace interno fuera del patrón canónico (fecha en barras, slug sin guion terminal): $u"; LINK_FAIL=1; }
    done <<<"$INTERNAL"
    [ $LINK_FAIL -eq 0 ] && ok "Enlaces internos conformes al patrón canónico de Jekyll (solo forma: ver aviso)"
  fi
else
  ok "Sin enlaces internos (nada que auditar)"
fi

# ------------------------------------------ Reserva de enlaces externos (Manual v1.17 § 6.4)
# Aviso, no fallo: los enlaces externos institucionales/documentales solo van en
# «## Referencias Verificadas» y en <figcaption>; excepción: el externo que sea objeto del relato.
# El canónico absoluto https://www.efemeridesdeaviacion.com/... es interno (regla 18).
SITE_INTERNAL='https://www.efemeridesdeaviacion.com/'
EXT_RAW=$(grep -noE '<a href="[^"]+"' <<<"$BODY" || true)
if [ -n "$EXT_RAW" ]; then
  REFS_LN=$(grep -nxF '## Referencias Verificadas' <<<"$BODY" | head -1 | cut -d: -f1)
  REFS_END=$(awk -v s="${REFS_LN:-0}" 'NR>s && /^## /{print NR; exit}' <<<"$BODY")
  [ -z "$REFS_END" ] && REFS_END=$(grep -c '' <<<"$BODY")
  FC_RANGES=""; FC_START=""
  while IFS= read -r fc_l; do
    [ -z "$fc_l" ] && continue
    fc_n="${fc_l%%:*}"; fc_t="${fc_l#*:}"
    case "$fc_t" in *'<figcaption'*) FC_START="$fc_n" ;; esac
    case "$fc_t" in *'</figcaption>'*) [ -n "$FC_START" ] && FC_RANGES="${FC_RANGES}${FC_START}:${fc_n} "; FC_START="" ;; esac
  done <<<"$(grep -n -e '<figcaption' -e '</figcaption>' <<<"$BODY")"
  EXT_N=0
  while IFS= read -r m; do
    [ -z "$m" ] && continue
    e_ln="${m%%:*}"; e_tag="${m#*:}"
    e_url="${e_tag#<a href=\"}"; e_url="${e_url%\"}"
    case "$e_url" in
      "$SITE_INTERNAL"*) continue ;;
      http://*|https://*) ;;
      *) continue ;;
    esac
    e_ok=0
    if [ -n "${REFS_LN:-}" ] && [ "$e_ln" -ge "$REFS_LN" ] && [ "$e_ln" -le "$REFS_END" ]; then e_ok=1; fi
    if [ "$e_ok" -eq 0 ]; then
      for r in $FC_RANGES; do
        a="${r%%:*}"; b="${r##*:}"
        [ "$e_ln" -ge "$a" ] && [ "$e_ln" -le "$b" ] && { e_ok=1; break; }
      done
    fi
    if [ "$e_ok" -eq 0 ]; then
      EXT_N=$((EXT_N+1))
      # línea +1: alineada con el censo de detección (23-sep); ver nota en la auditoría D1-b
      printf '[AVISO]   Enlace externo en el cuerpo fuera de «Referencias Verificadas» y <figcaption> (línea %s del cuerpo): %s — (Manual v1.17 § 6.4: externo institucional/documental solo en referencias y leyendas; excepción: el externo que sea objeto del relato)\n' "$((e_ln+1))" "$e_url"
    fi
  done <<<"$EXT_RAW"
  [ "$EXT_N" -eq 0 ] && ok "Sin enlaces externos en el cuerpo fuera de referencias y <figcaption> (Manual v1.17 § 6.4)"
fi

# ------------------------------------------------- Grados militares (regla 5)
RANK_RE='teniente de nav[ií]o|tenient[ea]s?|subtenient[ea]s?|alférez|alfereces?|capitanes?|capitán|capitan|coronel(es)?|mayor(es)?|general(es)?|brigadier(es)?|almirantes?|sargent[oa]s?|cab[oa]s?|comodor[oa]s?|primer oficial|oficial(es)? primero'
BAD_RANK=$(grep -nE "(^|[^A-Za-zÁÉÍÓÚáéíóúÑñ])($RANK_RE) +(\([A-Za-záéíóúñÑÁÉÍÓÚ.]+\) +)?[A-ZÁÉÍÓÚ][a-záéíóú]+" "$FILE" || { [ $? -ge 2 ] && GREP_ERR="$GREP_ERR grep"; true; })
if [ -n "$BAD_RANK" ]; then
  while IFS= read -r l; do
    n="${l%%:*}"; frag=$(sed 's/^[0-9]*://' <<<"$l" | grep -oE "($RANK_RE) +(\([A-Za-záéíóúñÑÁÉÍÓÚ.]+\) +)?[A-ZÁÉÍÓÚ][a-záéíóú]+" | head -1)
        BFILE=$(basename "$FILE")
    if MOT=$(exc_hit "$BFILE" "$frag"); then printf '[AVISO]   Excepción D1-a/D2-a en línea %s: «%s» — %s\n' "$n" "$frag" "$MOT"; continue; fi
fail "Grado o jerarquía en minúscula ante nombre propio (línea $n): «$frag» — debe ir capitalizado (regla maestra 5)"
  done <<<"$BAD_RANK"
else
  ok "Grados militares capitalizados ante nombre propio"
fi

# ------------------------------------- Tratamientos honoríficos (D2-a, 2026-09-03)
TRAT_RE='señorit[ae]s?|doctor(a|es|as)?|licenciad[oa]s?|señor(es)?|señoras?'
BAD_TRAT=$(grep -nE "(^|[^A-Za-zÁÉÍÓÚáéíóúÑñ])($TRAT_RE) +[A-ZÁÉÍÓÚ][a-záéíóú]+" "$FILE" || { [ $? -ge 2 ] && GREP_ERR="$GREP_ERR grep"; true; })
if [ -n "$BAD_TRAT" ]; then
  while IFS= read -r l; do
    n="${l%%:*}"; frag=$(sed 's/^[0-9]*://' <<<"$l" | grep -oE "($TRAT_RE) +[A-ZÁÉÍÓÚ][a-záéíóú]+" | head -1)
        BFILE=$(basename "$FILE")
    if MOT=$(exc_hit "$BFILE" "$frag"); then printf '[AVISO]   Excepción D1-a/D2-a en línea %s: «%s» — %s\n' "$n" "$frag" "$MOT"; continue; fi
fail "Tratamiento en minúscula ante nombre propio (línea $n): «$frag» — mayúscula inicial (Manual v1.16 § 4.3, decisión D2-a)"
  done <<<"$BAD_TRAT"
else
  ok "Tratamientos honoríficos capitalizados ante nombre propio (D2-a)"
fi

# -------------------------------------- Cargos civiles en minúscula (D1-a)
CIVIL_RE='Vicepresidente|Ministro|Ministra|Canciller|Gobernador|Gobernadora|Alcalde|Alcaldesa|Secretario|Secretaria|Embajador|Embajadora|Senador|Senadora|Diputado|Diputada|Director|Directora|Gerente'
BAD_CIVIL=$(grep -nE "(^|[ .;:»)\"])(El|La|Los|Las|Un|Una)? ?($CIVIL_RE) +[A-ZÁÉÍÓÚ][a-záéíóú]+" "$FILE" | grep -vE "^[0-9]+:(El|La|Los|Las) $CIVIL_RE" || { [ $? -ge 2 ] && GREP_ERR="$GREP_ERR grep"; true; })
if [ -n "$BAD_CIVIL" ]; then
  while IFS= read -r l; do
    n="${l%%:*}"; frag=$(sed 's/^[0-9]*://' <<<"$l" | grep -oE "($CIVIL_RE) +[A-ZÁÉÍÓÚ][a-záéíóú]+" | head -1)
        BFILE=$(basename "$FILE")
    if MOT=$(exc_hit "$BFILE" "$frag"); then printf '[AVISO]   Excepción D1-a/D2-a en línea %s: «%s» — %s\n' "$n" "$frag" "$MOT"; continue; fi
fail "Cargo civil capitalizado ante nombre propio (línea $n): «$frag» — minúscula (Manual v1.26 § 4.3, decisión D1-a)"
  done <<<"$BAD_CIVIL"
else
  ok "Cargos civiles en minúscula ante nombre propio (D1-a)"
fi

# ------------------- Cargo civil en minúscula ante denominación capitalizada (D1-b)
# Aviso, no fallo: la regla exige juicio (¿denominación institucional, topónimo, país u otro?).
# Escaneo sobre el cuerpo completo: la denominación puede saltar de línea (fidelidad al censo
# de detección del 23-sep, donde \s incluye el salto de línea); cada ocurrencia de cargo se
# evalúa independientemente y la denominación se recorta si desborda sobre otro cargo.
# Números de línea alineados con el censo: su cuerpo arranca con el salto de línea que cierra
# el frontmatter, de modo que la 1.ª línea de contenido es la línea 2 (saltos previos al cargo + 2).
# Corpus pre-23-sep: desviaciones congeladas y documentadas (no-retroactividad) — el aviso las hace visibles.
CARGOS_RE='presidente|presidentes|presidenta|presidentas|ministro|ministros|ministra|ministras|director|directores|directora|directoras|secretario|secretarios|secretaria|secretarias|gobernador|gobernadores|gobernadora|gobernadoras|superintendente|superintendentes|intendente|intendentes'
CARGOS_PLAIN='presidente presidentes presidenta presidentas ministro ministros ministra ministras director directores directora directoras secretario secretarios secretaria secretarias gobernador gobernadores gobernadora gobernadoras superintendente superintendentes intendente intendentes'
RE_D1B_SCAN="(^|[^a-zA-Z])($CARGOS_RE)([[:space:]]|$)"
RE_D1B_TAIL="^[[:space:]]+(de|del)([[:space:]]+(la|el|los|las|un|una))?[[:space:]]+([A-ZÁÉÍÓÚÜÑ][A-Za-zÁÉÍÓÚÜÑa-záéíóúüñ0-9'’-]*)([[:space:]]+[A-Za-zÁÉÍÓÚÜÑa-záéíóúüñ0-9'’&-]{1,30})?([[:space:]]+[A-Za-zÁÉÍÓÚÜÑa-záéíóúüñ0-9'’&-]{1,30})?([[:space:]]+[A-Za-zÁÉÍÓÚÜÑa-záéíóúüñ0-9'’&-]{1,30})?([[:space:]]+[A-Za-zÁÉÍÓÚÜÑa-záéíóúüñ0-9'’&-]{1,30})?"
K_MUS='museo|archivo|biblioteca|galería|galeria|memoriam|colección|coleccion'
K_MIL='fuerza aérea|fuerza aerea|ejército|ejercito|armada|air force|army|navy|corps|escuadrill|marina'
K_GOB='república|gobiern|congreso|senado|corte|palacio|nación|estado|distrito|ministerio|intendencia|municipal|alcald|prefectur|provincia|comuna|departament|presidencia|concejo|cámara|guerra|defensa|relaciones exteriores|asuntos exteriores|exterior|transporte|comunicaciones|consejo|corona|cementerio|nasa|naca'
K_EMP='company|corp|inc|ltd|& son|aerol[ií]nea|airline|airways|corporation|aviasa|conviasa|aviaco|varig|viasa|panam|pan am|delta|united|boeing|goodyear|douglas|mcdonnell|eastern|bea|orient'
K_ORG='club|league|association|sociedad|federaci[oó]n|comisi[oó]n|comit[eé]|academia|universidad|instituto|hospital|banco|gazette|observatorio|académica|escuela|servicio|sección|society|detachment|aéronautique|ninety|skies|birch'
trunc_cargo() { # recorta la denominación si desborda sobre otro cargo (fidelidad al censo)
  local w out=""
  for w in $1; do
    case " $CARGOS_PLAIN " in *" $w "*) break ;; esac
    out+="${out:+ }$w"
  done
  [ -n "$out" ] || out="${1%% *}"
  printf '%s' "$out"
}
D1B_N=0
d1b_consumed=0
rest="$BODY"
while [[ -n "$rest" && "$rest" =~ $RE_D1B_SCAN ]]; do
  d1b_full="${BASH_REMATCH[0]}"; d1b_cargo="${BASH_REMATCH[2]}"
  d1b_prefix="${rest%%"$d1b_full"*}"
  d1b_adv=$(( ${#d1b_prefix} + ${#d1b_full} ))
  d1b_tail="${rest:$d1b_adv}"
  # el patrón de escaneo consumió el espacio (o salto de línea) tras el cargo;
  # el censo evalúa el texto a partir de ese carácter, así que se reintroduce
  [ "$d1b_adv" -lt "${#rest}" ] && d1b_tail=" $d1b_tail"
  if [[ "$d1b_tail" =~ $RE_D1B_TAIL ]]; then
    D1B_N=$((D1B_N+1))
    # grupos: 1=de/del 2=« art» 3=artículo 4=1.ª palabra 5-8=palabras 2-5 (el artículo es grupo capturante)
    d1b_denom="${BASH_REMATCH[4]}${BASH_REMATCH[5]}${BASH_REMATCH[6]}${BASH_REMATCH[7]}${BASH_REMATCH[8]}"
    d1b_denom=$(trunc_cargo "$d1b_denom")
    # línea (conv. censo) = saltos de línea previos al inicio del cargo + 2
    # (posición absoluta en el cuerpo, no en el resto ya consumido)
    d1b_blen=0
    [[ "$d1b_full" != "${d1b_cargo}"* ]] && d1b_blen=1
    d1b_pre="${BODY:0:$(( d1b_consumed + ${#d1b_prefix} + d1b_blen ))}"
    d1b_nls="${d1b_pre//[!$'\n']/}"
    d1b_low=$(tr 'ABCDEFGHIJKLMNOPQRSTUVWXYZÁÉÍÓÚÜÑ' 'abcdefghijklmnopqrstuvwxyzáéíóúüñ' <<<"$d1b_denom")
    d1b_tipo="REVISAR (topónimo u otro)"
    if [[ " $d1b_low " =~ $K_MUS ]]; then d1b_tipo="museo/archivo"
    elif [[ " $d1b_low " =~ $K_MIL ]]; then d1b_tipo="militar"
    elif [[ " $d1b_low " =~ $K_GOB ]] || [[ " $d1b_low " == *" cia "* ]]; then d1b_tipo="gobierno/estatal"
    elif [[ " $d1b_low " =~ $K_EMP ]] || [[ "$d1b_low" == *"s.a."* ]] || [[ " $d1b_low " == *" nnaa "* ]]; then d1b_tipo="empresa"
    elif [[ " $d1b_low " =~ $K_ORG ]]; then d1b_tipo="organización"
    fi
    printf '[AVISO]   Cargo civil en minúscula ante denominación capitalizada (línea %s del cuerpo): «%s %s» — %s (Manual v1.17 § 4.3, decisión D1-b: capitalizar el cargo ante denominación institucional)\n' "$(( ${#d1b_nls} + 2 ))" "$d1b_cargo" "$d1b_denom" "$d1b_tipo"
  fi
  d1b_consumed=$(( d1b_consumed + d1b_adv ))
  rest="$d1b_tail"
done
[ "$D1B_N" -eq 0 ] && ok "Sin cargo civil en minúscula ante denominación capitalizada (D1-b, Manual v1.17 § 4.3)"

# ------------------------------- Léxico: «adolecer» aplicado a máquinas (Manual v1.16 § 4.2)
# Aviso, no fallo: la regla es léxica y exige lectura humana (el verbo es válido para personas).
ADOLECE=$(grep -niE 'adolec|adolezc' <<<"$BODY" || true)   # todas las formas del verbo
if [ -n "$ADOLECE" ]; then
  while IFS= read -r l; do
    n="${l%%:*}"; frag=$(sed 's/^[0-9]*://' <<<"$l" | grep -oiE '[a-záéíóú]*adole[cz][a-záéíóú]*' | head -1)
    printf '[AVISO]   Verbo «adolecer» en el cuerpo (línea %s del cuerpo): «%s» — reservado a personas, no a aeronaves ni sistemas (Manual v1.16 § 4.2)\n' "$n" "$frag"
  done <<<"$ADOLECE"
else
  ok "Sin formas de «adolecer» aplicadas a máquinas (Manual v1.16 § 4.2)"
fi

# ------------------------------------------------------ Imagen al tamaño (12)
IMGDIR="${IMGARG:-}"
IMG_FILE=""
for d in "$IMGDIR" "/home/user/en-proceso/img" "$(dirname "$FILE")/../img" "/home/user/efemerides/assets/img"; do
  [ -n "$d" ] && [ -f "${d}/${IMG_LINE}" ] && { IMG_FILE="${d}/${IMG_LINE}"; break; }
done
if [ -n "$IMG_FILE" ] && command -v identify >/dev/null 2>&1; then
  DIMS=$(identify -format "%wx%h" "$IMG_FILE")
  WANT="1200x675"   # tamaño de casa único para todas las categorías — Plantilla v2.22, regla maestra 12 (19-10-2026)
  [ "$DIMS" = "$WANT" ] && ok "Imagen $DIMS — tamaño de casa para [$CATS] ($WANT)" \
    || fail "Imagen $DIMS — el tamaño de casa es $WANT para todas las categorías, incluida nacimiento (regla maestra 12)"
else
  printf '[AVISO]   Imagen no localizada en el entorno (auditar dims. manualmente: %s)\n' "${IMG_LINE}"
fi

# ------------------------- 15. Extensión del pie de foto (criterio de pie telegráfico, 01-11-2026)
# Aviso, no fallo: el <figcaption class="post-caption"> es una línea descriptiva, no una
# crónica. Banda de 20 a 30 palabras, contadas sobre el texto visible (las etiquetas y, con
# ellas, las URL quedan descontadas). Rige para las altas nuevas desde el 01-11-2026 y NO es
# retroactiva: un [AVISO] en un post anterior no computa como fallo ni reabre su cierre.
CAP_FLAT=$(tr '\n' ' ' <<<"$BODY")
CAP_LIST=$(sed 's|</figcaption>|\n|g' <<<"$CAP_FLAT" \
  | grep -F '<figcaption' \
  | sed -e 's/<[^>]*>//g' -e 's/&nbsp;/ /g' -e 's/  */ /g' -e 's/^ *//' -e 's/ *$//' || true)
if [ -z "${CAP_LIST:-}" ]; then
  printf '[AVISO]   Pie de foto: no se localizó ningún <figcaption class="post-caption"> en el cuerpo (revisar el <figure>)\n'
else
  CAP_N=0; CAP_BAD=0
  while IFS= read -r cap; do
    [ -z "$cap" ] && continue
    CAP_N=$((CAP_N+1))
    CAP_WC=$(wc -w <<<"$cap" | tr -d ' ')
    if [ "$CAP_WC" -ge 20 ] && [ "$CAP_WC" -le 30 ]; then
      ok "Pie de foto: $CAP_WC palabras (banda 20–30, criterio de pie telegráfico)"
    elif [ "$CAP_WC" -gt 30 ]; then
      CAP_BAD=$((CAP_BAD+1))
      printf '[AVISO]   Pie de foto: %s palabras — supera el máximo de 30; describir solo qué muestra la imagen, cuándo y su fuente, sin crónica, datos técnicos ni proceso de selección (criterio de pie telegráfico del 01-11-2026; no retroactivo)\n' "$CAP_WC"
    else
      CAP_BAD=$((CAP_BAD+1))
      printf '[AVISO]   Pie de foto: %s palabras — por debajo del mínimo de 20; completar con la fecha y la fuente del archivo de origen (criterio de pie telegráfico del 01-11-2026; no retroactivo)\n' "$CAP_WC"
    fi
  done <<<"$CAP_LIST"
  [ "$CAP_N" -gt 1 ] && [ "$CAP_BAD" -eq 0 ] && printf '[OK]      Pie de foto: %s figuras en banda (20–30 palabras cada una)\n' "$CAP_N"
fi

# --------------------------------- Extensión narrativa (Manual v1.18 § 5.10)
# Aviso, no fallo: la banda de 1.150–1.500 palabras narrativas (tope recomendado
# de 1.550) rige para las nuevas altas desde el 29-09-2026 y no tiene efecto
# retroactivo sobre el corpus publicado.
# Con este método, la fotografía del commit 3778d3c3b440 (2026-09-29; 608 posts)
# registra 167 posts por encima de 1.550; el HEAD cbc4443e29e3 (2026-10-06;
# 624 posts) registra 70.
# Medición: del comentario del Resumen Ejecutivo al encabezado «## Referencias
# Verificadas», descontadas las etiquetas HTML.
NARR=$(awk '/<!-- *## Resumen Ejecutivo/{f=1} f && /^## Referencias Verificadas$/{f=0} f' <<<"$BODY")
if [ -n "$NARR" ]; then
  NARR_WC=$(sed -e 's/<[^>]*>//g' <<<"$NARR" | wc -w)
  if [ "$NARR_WC" -le 1500 ]; then
    ok "Extensión narrativa: $NARR_WC palabras (banda 1.150–1.500, Manual v1.18 § 5.10)"
  elif [ "$NARR_WC" -le 1550 ]; then
    printf '[AVISO]   Extensión narrativa: %s palabras — por encima del óptimo de 1.500, dentro del tope recomendado de 1.550 (Manual v1.18 § 5.10; no retroactivo)\n' "$NARR_WC"
  else
    printf '[AVISO]   Extensión narrativa: %s palabras — supera el tope recomendado de 1.550; condensar según «un dato, una sección» (Manual v1.18 § 5.10; no retroactivo: el corpus anterior al 29-09-2026 queda congelado)\n' "$NARR_WC"
  fi
else
  printf '[AVISO]   Extensión narrativa: no se localizó el bloque del Resumen Ejecutivo (revisar la cabecera del cuerpo)\n'
fi

# ------------------ Repeticiones entre secciones (Manual v1.18 § 5, «un dato, una sección»)
# Aviso, no fallo: mide los 7-gramas idénticos compartidos por dos o más secciones
# del propio post, excluidas «Resumen Ejecutivo» (síntesis permitida y única sección
# que puede anticipar el contenido), «Referencias Verificadas» y «Metadatos de Control».
# El radio de 7 palabras es el mismo del detector de ecos de la casa (tools/eco7.py).
# Los topónimos, denominaciones institucionales y citas de época repetidos pueden ser
# legítimos: el aviso exige lectura humana y no computa como fallo.
REP_RAW=$(awk '
  /^## /{ sec=$0; sub(/^## /,"",sec); next }
  { if (sec!="Referencias Verificadas" && sec!="Metadatos de Control" && sec!="Resumen Ejecutivo" && sec!="") print sec "|" $0 }
' <<<"$BODY" \
  | sed -e 's/<[^>]*>//g' -e 's/[^A-Za-zÁÉÍÓÚÜÑáéíóúüñ |]/ /g' -e 's/  */ /g' \
  | awk -F'|' '{ n=split($2,a," "); for(i=1;i<=n-6;i++){ s=""; for(j=i;j<i+7;j++) s=s" "a[j]; print $1 "|"s } }' \
  | sort -u \
  | awk -F'|' '{ c[$2]=c[$2] "|" $1; n[$2]++ } END{ for(g in n) if(n[g]>=2) print n[g] "|" g "|" c[g] }' \
  | sort -t'|' -k1,1rn)
REP_N=0
[ -n "$REP_RAW" ] && REP_N=$(grep -c . <<<"$REP_RAW")
if [ "$REP_N" -eq 0 ]; then
  ok "Sin repeticiones entre secciones (7-gramas idénticos fuera del Resumen Ejecutivo, Manual v1.18 § 5)"
else
  printf '[AVISO]   Repeticiones entre secciones: %s 7-grama(s) compartido(s) fuera del Resumen Ejecutivo — revisar si son repeticiones reales o denominaciones legítimas (Manual v1.18 § 5, «un dato, una sección»; no retroactivo)\n' "$REP_N"
  head -5 <<<"$REP_RAW" | while IFS='|' read -r r_cnt r_gram r_secs; do
    printf '           ×%s «%s» — secciones: %s\n' "$r_cnt" "${r_gram# }" "$(tr '|' ',' <<<"${r_secs#|}" | sed 's/^,//')"
  done
  [ "$REP_N" -gt 5 ] && printf '           … y %s 7-grama(s) más con el mismo criterio\n' "$((REP_N-5))"
fi

# ----------------------- Extensión de «Metadatos de Control» (Manual v1.18 § 10)
# Aviso, no fallo: tope recomendado de 150 palabras para las viñetas telegráficas
# (mediana del corpus: 110 palabras; altas recientes de investigación extensa: 236–308).
if [ -n "$META" ]; then
  META_WC=$(sed -e 's/<[^>]*>//g' <<<"$META" | wc -w)
  if [ "$META_WC" -le 150 ]; then
    ok "Metadatos de Control: $META_WC palabras (≤150 recomendado, Manual v1.18 § 10)"
  else
    printf '[AVISO]   Metadatos de Control: %s palabras — superan el tope recomendado de 150; enumerar solo nombres breves de fuentes y resumir «Discrepancias resueltas» en una línea, sin duplicar «Referencias Verificadas» (Manual v1.18 § 10)\n' "$META_WC"
  fi
fi


# ------------- 11. Bandas por sección (Instrucciones de Formato v2.20, «un dato, una sección»)
# Aviso, no fallo: comprueba que cada sección obligatoria cae dentro de su banda de
# palabras y que «Desarrollo Cronológico» tiene entre 5 y 7 hitos fechados. Rige para
# las altas nuevas desde el 29-09-2026 y NO es retroactiva: un [AVISO] en un post del
# corpus publicado es información, no una deuda.
# Medición por sección: desde su cabecera (o desde el comentario del Resumen Ejecutivo)
# hasta la siguiente H2, sin divisores <hr>, sin etiquetas HTML y sin URLs (mismo
# criterio de recorte que la extensión narrativa), wc -w.
# Exenciones por post: efemerides-rangos-excepciones.txt, con el fragmento «banda:<sección>».
TMPB="$FILE.bandas.$$"; : > "$TMPB"
awk -v OFS='|' '
  /^<hr/ {next}
  /^## / {t=$0; sub(/^## /,"",t); print "@@" t; sec=t; next}
  /^<!-- *## Resumen Ejecutivo/ {sec="Resumen Ejecutivo"; print "@@" sec; next}
  {if (sec!="") print sec OFS $0}
' <<<"$BODY" > "$TMPB"
secs_list() {
  awk -v S="$1" '
    index($0,"@@")==1 {cur=substr($0,3); next}
    cur==S {sub(/^[^|]*\|/,""); print}
  ' < "$TMPB"
}
NBAD=0; BAD=""
while IFS='|' read -r sec lo hi; do
  [ -z "$sec" ] && continue
  RAW=$(secs_list "$sec")
  [ -z "$(printf '%s' "$RAW" | tr -d '[:space:]')" ] && continue   # sección no localizada: nada que auditar
  N=$(printf '%s\n' "$RAW" | sed -e 's/<[^>]*>//g' -e 's#https\?://[^ )>"]*##g' | wc -w)
  if [ "$N" -lt "$lo" ] || [ "$N" -gt "$hi" ]; then
    MOT=$(exc_hit "$BASENAME" "banda:$sec")
    if [ -n "$MOT" ]; then
      printf '           · %-26s %s palabras (%s–%s) — exenta: %s\n' "$sec" "$N" "$lo" "$hi" "$MOT"
    else
      BAD="${BAD}${sec}: ${N} palabras (banda ${lo}-${hi})\n"; NBAD=$((NBAD+1))
    fi
  fi
done <<'BANDS'
Resumen Ejecutivo|100|130
Datos verificados del evento|140|190
Contexto Histórico|380|480
Desarrollo Cronológico|300|400
Consecuencias e Impacto|150|210
Legado|110|160
BANDS
HITOS=$(awk 'index($0,"@@")==1{cur=substr($0,3); next} cur=="Desarrollo Cronológico" && $0 ~ /\|- \*\*/ {c++} END{print c+0}' < "$TMPB")
if [ "$HITOS" -lt 5 ] || [ "$HITOS" -gt 7 ]; then
  BAD="${BAD}Desarrollo Cronológico: ${HITOS} hitos fechados (norma 5–7)\n"; NBAD=$((NBAD+1))
fi
rm -f "$TMPB"
if [ "$NBAD" -eq 0 ]; then
  ok "Bandas por sección: 6 secciones dentro de su banda y $HITOS hitos fechados (Formato v2.20)"
else
  printf '[AVISO]   Bandas por sección: %s desviación(es) respecto de las bandas de Formato v2.20 (no retroactivo; condensar con «un dato, una sección» o anotar la exención en el archivo de excepciones):\n' "$NBAD"
  printf '%b' "$BAD"
fi

# --------------------------------------------- Distancia temporal con el presente (12)
# Calibrada el 2026-10-22 en awk POSIX (compatible con bash 3.2 en macOS y Linux):
# audita todas las ocurrencias en YAML (title/excerpt), cuerpo y Nota aclaratoria,
# incluidos apócopes masculinos (un, veintiún), «A X años de…», aproximaciones
# ancladas al presente («casi / más de / durante X años»), edades vivas («cumple X años»)
# y «Un siglo después» sin ancla pasada. Excluye edades de tripulantes entre paréntesis,
# fallecimientos/jubilaciones fechados, duraciones operativas cerradas, «X años antes»
# y conmemoraciones pasadas con fecha completa explícita (Manual v1.22 § 5.9).
ANIO_HITO=$(grep -m1 -oE '^date:[[:space:]]*[0-9]{4}' <<<"$YAML" | grep -oE '[0-9]{4}')
ANIO_HOY=$(date +%Y)
if [ -n "$ANIO_HITO" ]; then
  ANIOS_HITS=$(awk -v YH="$ANIO_HITO" -v YN="$ANIO_HOY" '
    BEGIN {
      v["un"]=1; v["uno"]=1; v["una"]=1; v["dos"]=2; v["tres"]=3; v["cuatro"]=4;
      v["cinco"]=5; v["seis"]=6; v["siete"]=7; v["ocho"]=8; v["nueve"]=9; v["diez"]=10;
      v["once"]=11; v["doce"]=12; v["trece"]=13; v["catorce"]=14; v["quince"]=15;
      v["dieciséis"]=16; v["dieciseis"]=16; v["diecisiete"]=17; v["dieciocho"]=18; v["diecinueve"]=19;
      v["veinte"]=20; v["veintiuno"]=21; v["veintiún"]=21; v["veintiun"]=21;
      v["veintidós"]=22; v["veintidos"]=22; v["veintitrés"]=23; v["veintitres"]=23;
      v["veinticuatro"]=24; v["veinticinco"]=25; v["veintiséis"]=26; v["veintiseis"]=26;
      v["veintisiete"]=27; v["veintiocho"]=28; v["veintinueve"]=29;
      v["treinta"]=30; v["cuarenta"]=40; v["cincuenta"]=50; v["sesenta"]=60;
      v["setenta"]=70; v["ochenta"]=80; v["noventa"]=90;
      v["cien"]=100; v["ciento"]=100; v["doscientos"]=200; v["doscientas"]=200;
      v["trescientos"]=300; v["trescientas"]=300;
      months="(enero|febrero|marzo|abril|mayo|junio|julio|agosto|septiembre|setiembre|octubre|noviembre|diciembre)";
    }
    function tl(s,   r) {
      r = tolower(s);
      gsub(/Á/,"á",r); gsub(/É/,"é",r); gsub(/Í/,"í",r); gsub(/Ó/,"ó",r); gsub(/Ú/,"ú",r); gsub(/Ü/,"ü",r); gsub(/Ñ/,"ñ",r);
      return r;
    }
    function clean(s,   r) {
      r = s;
      gsub(/<[^>]*>/, " ", r);
      gsub(/https?:\/\/[^ )">'\'']*/, " ", r);
      gsub(/\*\*|\*/, "", r);
      return r;
    }
    /^---$/ { yc++; in_yaml = (yc == 1); next }
    in_yaml {
      if ($0 !~ /^(title|excerpt):/) next;
      sec = "YAML";
    }
    !in_yaml {
      if ($0 ~ /^<!-- *## Resumen Ejecutivo/) { sec = "Resumen Ejecutivo"; next }
      if ($0 ~ /^## /) {
        sec = substr($0, 4); sub(/[[:space:]]+$/, "", sec);
        if (sec == "Metadatos de Control") exit;
        next;
      }
      if (sec == "" || sec == "PRE") next;
      if (sec == "Referencias Verificadas") {
        if ($0 !~ /Estado actual|Nota aclaratoria/) next;
      }
    }
    {
      raw_ln = clean($0);
      low_ln = tl(raw_ln);
      if (low_ln ~ /(^|[.!?][[:space:]]+)un siglo después,/ && (YH + 100) <= YN && low_ln !~ ("de " months " de [0-9]{4}")) {
        print NR "|Un siglo después|" (YH + 100) "|100";
      }
      if (index(low_ln, "años") == 0) next;
      ns = split(raw_ln, sents, /[.!?]+/);
      for (si = 1; si <= ns; si++) {
        snt = sents[si];
        lsnt = tl(snt);
        if (index(lsnt, "años") == 0) continue;
        tmp = snt;
        gsub(/[^A-Za-zÁÉÍÓÚÜÑáéíóúüñ0-9]+/, " ", tmp);
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", tmp);
        nt = split(tmp, tk, /[[:space:]]+/);
        for (i = 1; i <= nt; i++) {
          if (tl(tk[i]) != "años") continue;
          val = 0; j = i - 1; ph = "";
          while (j >= 1) {
            w = tl(tk[j]);
            if (w == "y" && ph != "") { ph = tk[j] " " ph; j--; continue }
            if (w ~ /^[0-9]+$/ && (w + 0) >= 1 && (w + 0) <= 300) {
              val += (w + 0); ph = (ph == "" ? tk[j] : tk[j] " " ph); j--;
            } else if (w in v) {
              val += v[w]; ph = (ph == "" ? tk[j] : tk[j] " " ph); j--;
            } else {
              break;
            }
          }
          if (val <= 0) continue;
          tot = YH + val;
          if (tot < (YN - 2) || tot > (YN + 2)) continue;
          phrase = ph " años";
          w1 = (i + 1 <= nt ? tl(tk[i + 1]) : "");
          p1 = (j >= 1 ? tl(tk[j]) : "");
          if (w1 == "antes") continue;
          if (snt ~ "\\([[:space:]]*" val "[[:space:]]+años") continue;
          if ((lsnt ~ /fallece|falleció|fallecimiento/) && (lsnt ~ /202[0-9]/)) continue;
          if (lsnt ~ /jubilación/) continue;
          if (lsnt ~ /historial operativo de la flota|acumulados en microgravedad|años de operaciones/) continue;
          if (snt ~ /100 años[”"»]/) continue;
          if (lsnt ~ ("[0-9]{1,2} de " months " de 202[0-9]") && lsnt ~ /conmemor|celebr|ceremonia|seminario|homenaje/) continue;
          disp = phrase;
          if (w1 == "después") disp = phrase " después";
          else if (w1 == "más" && i + 2 <= nt && tl(tk[i + 2]) == "tarde") disp = phrase " más tarde";
          if (p1 == "a" || p1 == "hace" || p1 == "cumple" || p1 == "durante") disp = tk[j] " " disp;
          else if (p1 == "de" && j >= 2 && (tl(tk[j-1]) == "más" || tl(tk[j-1]) == "mas")) disp = tk[j-1] " de " disp;
          else if (p1 == "casi") disp = tk[j] " " disp;
          print NR "|" disp "|" tot "|" val;
        }
      }
    }
  ' "$FILE")
  if [ -n "$ANIOS_HITS" ]; then
    ANIOS_N=0
    BFILE_A=$(basename "$FILE")
    while IFS='|' read -r a_ln a_ph a_tot a_val; do
      [ -z "$a_ln" ] && continue
      if MOT=$(exc_hit "$BFILE_A" "$a_ph"); then
        printf '[AVISO]   Excepción distancia temporal en línea %s: «%s» — %s\n' "$a_ln" "$a_ph" "$MOT"
        continue
      fi
      ANIOS_N=$((ANIOS_N + 1))
      printf '[AVISO]   Recuento de años anclado al presente (línea %s): «%s» (%s + %s = %s) — caduca con el calendario (Manual v1.22 § 5.9)\n' "$a_ln" "$a_ph" "$ANIO_HITO" "$a_val" "$a_tot"
    done <<<"$ANIOS_HITS"
    [ "$ANIOS_N" -eq 0 ] && ok "Distancia temporal: sin recuento anclado al presente"
  else
    ok "Distancia temporal: sin recuento anclado al presente"
  fi
fi

# -------------------- Títulos de realeza, nobleza y dignidades (13, D1-c)
# Aviso, no fallo: títulos reales, nobiliarios y dignidades caballerescas o tradicionales
# siguen la minúscula de la Ortografía de la RAE (decisión D1-c del editor, 2026-10-22;
# Manual v1.22 § 4.3; Plantilla Maestra v2.25, regla maestra 5; Formato v2.24).
# Se auditan YAML (title/excerpt) y prosa hasta «## Metadatos de Control», saltando
# únicamente el listado de «## Referencias Verificadas» (títulos bibliográficos externos),
# e incluyendo la «Nota aclaratoria». No retroactivo: no computa como fallo.
REAL_TIT_RE="(^|[^A-Za-zÁÉÍÓÚÜÑáéíóúüñ])(Rey|Reina|Emperador|Emperatriz|Zar|Zarina|K[áa]iser|Pr[íi]ncipe|Princesa|Infante|Infanta|Archiduque|Archiduquesa|Duque|Duquesa|Marqu[ée]s|Marquesa|Conde|Condesa|Vizconde|Vizcondesa|Bar[óo]n|Baronesa|Lord|Lady|Sir|Sult[áa]n|Emir|Jeque)([[:space:]]+(de([[:space:]]+(la|los|las))?|del|von|van|d['’])?[[:space:]]*[A-ZÁÉÍÓÚÜÑ][A-Za-zÁÉÍÓÚÜÑa-záéíóúüñ'’-]+)"
REAL_PRE_INIT="(^[[:space:]]*|[.!?;:|(\[«\"“‘—–-][[:space:]]*|\*\*[[:space:]]*)$"
REAL_PRE_EXCL="(^|[^A-Za-zÁÉÍÓÚÜÑáéíóúüñ])(Aeropuerto|Puerto|Fuerte|fuerte|R[íi]o|r[íi]o|Isla|isla|Canal|canal|Bah[íi]a|bah[íi]a|Estrecho|estrecho|Cabo|cabo|Monte|monte|Valle|valle|Sector|sector|Parque|parque|Puente|puente|Avenida|avenida|Plaza|plaza|Calle|calle|Base|base|Estaci[óo]n|estaci[óo]n|Fundaci[óo]n|Museo|Museu|Centro|centro|m[ée]dico|M[ée]dico|Ci[èe]ncies|Ciencias|Arte|Universidad|Instituto|Hospital|Teatro|Palacio|Castillo|Hotel|Copa|Premio|Trofeo|Orden|Medalla|Cruz|Menci[óo]n|Señor|Señora|Señorita|Don|Doña|Lucky|Dragon|First|Red|Iron|Leading|bautizado|bautizada|apodado|apodada)[[:space:]]+$"
REAL_FRAG_EXCL="^(Bar[óo]n[[:space:]]+Rojo|Rey[[:space:]]+del?[[:space:]]+(los[[:space:]]+|las[[:space:]]+)?(Cielos?|cielo|Caf[ée]|Planeadores)|Reina[[:space:]]+de[[:space:]]+los[[:space:]]+Cielos|Duquesa[[:space:]]+de[[:space:]]+la[[:space:]]+Aviaci[óo]n|Lady[[:space:]]+Lindy|Emperador[[:space:]]+Kanishka|Reina[[:space:]]+Pennington)($|[^A-Za-zÁÉÍÓÚÜÑáéíóúüñ])"
REAL_CANDS=$(awk '
  /^---$/ { yc++; in_yaml = (yc == 1); next }
  in_yaml { if ($0 ~ /^(title|excerpt):/) print NR "|" $0; next }
  /^## Referencias Verificadas[[:space:]]*$/ { in_refs = 1; next }
  /^## Metadatos de Control[[:space:]]*$/ { exit }
  in_refs { if ($0 ~ /^<hr/ || $0 ~ /^## /) in_refs = 0; else next }
  { print NR "|" $0 }
' "$FILE" | sed -e 's/<[^>]*>//g' -e 's#https\?://[^ )>"]*##g' \
  | grep -E "(Rey|Reina|Emperador|Emperatriz|Zar|Zarina|K[áa]iser|Pr[íi]ncipe|Princesa|Infante|Infanta|Archiduque|Archiduquesa|Duque|Duquesa|Marqu[ée]s|Marquesa|Conde|Condesa|Vizconde|Vizcondesa|Bar[óo]n|Baronesa|Lord|Lady|Sir|Sult[áa]n|Emir|Jeque)[[:space:]]" || true)
REAL_N=0
if [ -n "$REAL_CANDS" ]; then
  BFILE=$(basename "$FILE")
  while IFS= read -r r_row; do
    [ -z "$r_row" ] && continue
    r_ln="${r_row%%|*}"; r_rest="${r_row#*|}"
    while [[ -n "$r_rest" && "$r_rest" =~ $REAL_TIT_RE ]]; do
      r_full="${BASH_REMATCH[0]}"; r_lead="${BASH_REMATCH[1]}"
      r_tit="${BASH_REMATCH[2]}"; r_tail="${BASH_REMATCH[3]}"
      r_frag="${r_tit}${r_tail}"
      r_pref="${r_rest%%"$r_full"*}${r_lead}"
      r_adv=$(( ${#r_pref} + ${#r_tit} ))
      r_rest="${r_rest:$r_adv}"
      [[ "$r_pref" =~ $REAL_PRE_INIT ]] && continue
      [[ "$r_pref" =~ $REAL_PRE_EXCL ]] && continue
      [[ "$r_frag" =~ $REAL_FRAG_EXCL ]] && continue
      if MOT=$(exc_hit "$BFILE" "$r_frag"); then
        printf '[AVISO]   Excepción D1-c en línea %s: «%s» — %s\n' "$r_ln" "$r_frag" "$MOT"
        continue
      fi
      REAL_N=$((REAL_N+1))
      printf '[AVISO]   Título de realeza/nobleza capitalizado ante nombre propio (línea %s): «%s» — minúscula inicial según RAE (Manual v1.22 § 4.3, decisión D1-c; no retroactivo)\n' "$r_ln" "$r_frag"
    done
  done <<<"$REAL_CANDS"
fi
[ "$REAL_N" -eq 0 ] && ok "Títulos de realeza y nobleza: sin mayúscula indebida ante nombre propio (D1-c, Manual v1.22 § 4.3)"

# ------------------------- 16. Cargo presidencial en minúscula ante nombre propio (D1-a)
# Aviso, no fallo: por enmienda del 2026-11-16 a la decisión D1-a, «Presidente» y «Presidenta»
# como jefes de Estado se escriben con mayúscula inicial ante nombre propio. Se auditan
# YAML (title/excerpt) y prosa hasta «## Metadatos de Control» (saltando «## Referencias
# Verificadas» e incluyendo «Nota aclaratoria»). No retroactivo: no computa como fallo.
PRES_LOW_RE="(^|[^A-Za-zÁÉÍÓÚÜÑáéíóúüñ])(president[ea])([[:space:]]+[A-ZÁÉÍÓÚÜÑ][A-Za-zÁÉÍÓÚÜÑa-záéíóúüñ'’-]+)"
PRES_CANDS=$(awk '
  /^---$/ { yc++; in_yaml = (yc == 1); next }
  in_yaml { if ($0 ~ /^(title|excerpt):/) print NR "|" $0; next }
  /^## Referencias Verificadas[[:space:]]*$/ { in_refs = 1; next }
  /^## Metadatos de Control[[:space:]]*$/ { exit }
  in_refs { if ($0 ~ /^<hr/ || $0 ~ /^## /) in_refs = 0; else next }
  { print NR "|" $0 }
' "$FILE" | sed -e 's/<[^>]*>//g' -e 's#https\?://[^ )>"]*##g' \
  | grep -E "(^|[^A-Za-zÁÉÍÓÚÜÑáéíóúüñ])president[ea][[:space:]]+[A-ZÁÉÍÓÚÜÑ]" || true)
PRES_N=0
if [ -n "$PRES_CANDS" ]; then
  BFILE=$(basename "$FILE")
  while IFS= read -r p_row; do
    [ -z "$p_row" ] && continue
    p_ln="${p_row%%|*}"; p_rest="${p_row#*|}"
    while [[ -n "$p_rest" && "$p_rest" =~ $PRES_LOW_RE ]]; do
      p_full="${BASH_REMATCH[0]}"; p_lead="${BASH_REMATCH[1]}"
      p_tit="${BASH_REMATCH[2]}"; p_tail="${BASH_REMATCH[3]}"
      p_frag="${p_tit}${p_tail}"
      p_pref="${p_rest%%"$p_full"*}${p_lead}"
      p_adv=$(( ${#p_pref} + ${#p_tit} ))
      p_rest="${p_rest:$p_adv}"
      if MOT=$(exc_hit "$BFILE" "$p_frag"); then
        printf '[AVISO]   Excepción D1-a en línea %s: «%s» — %s\n' "$p_ln" "$p_frag" "$MOT"
        continue
      fi
      PRES_N=$((PRES_N+1))
      printf '[AVISO]   Cargo presidencial en minúscula ante nombre propio (línea %s): «%s» — mayúscula inicial como jefe/a de Estado (Manual v1.26 § 4.3, enmienda D1-a; no retroactivo)\n' "$p_ln" "$p_frag"
    done
  done <<<"$PRES_CANDS"
fi
[ "$PRES_N" -eq 0 ] && ok "Cargo presidencial: sin «presidente/a» en minúscula ante nombre propio (D1-a, Manual v1.26 § 4.3)"

# --------------------------------------------------- 17. Verbo de contacto (T1)
# Aviso, no fallo: «tomar/toma» es voz corriente con usos legítimos (tomar el mando,
# tomar nota, toma de decisiones). Solo el contexto decide si designa el contacto de la
# aeronave con la superficie, que se nombra aterrizar, amerizar o apontar (Manual v1.27
# § 4.2 y § 13; enmienda del editor del 20-11-2026). No retroactivo.
TOMA_N=0
TOMA_PAT='\b(toma|tomas|toma|tomamos|toman|tomaba|tomaban|tomó|tomaron|tomar|tomando)[[:space:]]+(tierra|(en|sobre|sobre[[:space:]]+la|en[[:space:]]+la|en[[:space:]]+el)?[[:space:]]*(el|la|los|las|un|una)?[[:space:]]*(aeropuerto|aeródromo|aerodromo|pista|pistas|base|bases|campo|cubierta|portaaviones|plataforma|agua|mar|río|rio|ría|pista[[:space:]]+de[[:space:]]+aterrizaje))\b'
while IFS= read -r Row; do
  [ -z "$Row" ] && continue
  Rln="${Row%%:*}"; Rtxt="${Row#*:}"
  # exenciones: locuciones figuradas y usos no aeronáuticos
  if printf '%s' "$Rtxt" | grep -qiE 'tom(a|as|amos|an|aba|aban|ó|aron|ar|ando)[[:space:]]+(el[[:space:]]+mando|nota|notas|fotograf|una[[:space:]]+decisi|decisiones|parte|cartas|tiempo|fuerza|aire|el[[:space:]]+sol|asiento|posici|forma|el[[:space:]]+relevo|vuelo|altura|cuerpo)'; then continue; fi
  if printf '%s' "$Rtxt" | grep -qiE '(la|una|su|esta|esa)[[:space:]]+toma[[:space:]]+(de|del)[[:space:]]+(decisi|aire|fuerza|tierra|imagen|fotograf|mando|nota|relevo|posici|vuelo)'; then continue; fi
  if MOT=$(exc_hit "$BASENAME" "verbo-contacto"); then
    printf '[AVISO]   Excepción de léxico del contacto: «%s» — %s\n' "$(printf '%s' "$Rtxt" | grep -oiE "$TOMA_PAT" | head -1)" "$MOT"
    continue
  fi
  TOMA_N=$((TOMA_N+1))
  printf '[AVISO]   Léxico del contacto con la superficie (línea %s): «%s» — se escribe aterrizar, amerizar o apontar, no «tomar/toma» (Manual v1.27 § 4.2 y § 13, enmienda 20-11-2026; no retroactivo)\n' "$Rln" "$(printf '%s' "$Rtxt" | grep -oiE "$TOMA_PAT" | head -1)"
done < <(grep -nEi "$TOMA_PAT" <<<"$BODY" || true)
[ "$TOMA_N" -eq 0 ] && ok "Léxico del contacto: sin «tomar/toma» por aterrizar, amerizar o apontar (Manual v1.27 § 4.2)"

# ------------------------------------------- 18. Recuento de motores (T2, v1.27)
# Aviso, no fallo. Comprueba que el recuento de motores que el texto atribuye a un modelo no
# contradiga su configuración. Reglas, para no marcar lo que es correcto:
#   · analiza por oraciones (corte en punto, punto y coma y dos puntos);
#   · si la oración nombra más de un modelo, se abstiene (el recuento puede ser del otro);
#   · admite la cifra en forma de adjetivo (bimotor, trimotor, cuatrimotor, hexamotor) o de
#     numeral seguido de motores/turbofanes/reactores/turbohélices;
#   · si la ficha declara la cifra junto a un motor con familia reconocible, la toma como del
#     aparato del post.
# Manual de Estilo v1.27 § 4.10. No retroactivo.
MOT_OUT=$(python3 - "$FILE" <<'PYMOT'
import re, sys
try:
    t = open(sys.argv[1], encoding='utf-8').read()
except Exception:
    sys.exit(0)
parts = t.split('---')
body = '---'.join(parts[2:]) if len(parts) > 2 else t
body = re.sub(r'<[^>]+>', ' ', body)
body = re.sub(r'https?://\S+', ' ', body)

MODELOS = [
    ('Boeing 787', 2, r'(?<![0-9A-Za-z])(787-?[0-9]?|Dreamliner)'),
    ('Airbus A330', 2, r'(?<![0-9A-Za-z])A330'),
    ('Airbus A350', 2, r'(?<![0-9A-Za-z])A350'),
    ('Boeing 777', 2, r'(?<![0-9A-Za-z])(?<![0-9.])777(?![0-9.,])'),
    ('Boeing 767', 2, r'(?<![0-9A-Za-z])(?<![0-9.])767(?![0-9.,])'),
    ('Boeing 757', 2, r'(?<![0-9A-Za-z])(?<![0-9.])757(?![0-9.,])'),
    ('Boeing 737', 2, r'(?<![0-9A-Za-z])(?<![0-9.])737(?![0-9.,])'),
    ('Airbus A320', 2, r'(?<![0-9A-Za-z])A3(19|20|21)(?![0-9])'),
    ('Airbus A380', 4, r'(?<![0-9A-Za-z])A380'),
    ('Boeing 747', 4, r'(?<![0-9A-Za-z])(?<![0-9.])747(?![0-9.,])'),
    ('Boeing B-36', 6, r'(?<![0-9A-Za-z])B-36(?![0-9])'),   # seis de pistón; las series D añaden cuatro reactores y la oración se abstiene
    ('Boeing 707', 4, r'(?<![0-9A-Za-z])(?<![0-9.])707(?![0-9.,])'),
    ('Boeing B-17', 4, r'(?<![0-9A-Za-z])B-17(?![0-9])'),
    ('Boeing B-29', 4, r'(?<![0-9A-Za-z])B-29(?![0-9])'),   # cuatrimotor; en la misma oración con un hexamotor se abstiene
    ('Avro RJ85', 4, r'(RJ-?85|(?<![0-9A-Za-z])BAe 146|Avro 146)'),
    ('Concorde', 4, r'Concorde'),
    ('Douglas DC-8', 4, r'(?<![0-9A-Za-z])DC-?8(?![0-9])'),
    ('Boeing B-47', 6, r'(?<![0-9A-Za-z])B-47(?![0-9])'),
    ('Boeing 727', 3, r'(?<![0-9A-Za-z])(?<![0-9.])727(?![0-9.,])'),
    ('Stratolaunch Roc', 6, r'(Stratolaunch|Roc\b)'),
    ('Antonov An-225', 6, r'(An-225|An-225 Mriya)'),
    ('Hughes H-4', 8, r'(H-4 Hercules|Spruce Goose|Hughes H-4)'),
    ('Boeing 377', 4, r'(?<![0-9A-Za-z])377(?![0-9.,])'),
    ('Douglas DC-4', 4, r'(?<![0-9A-Za-z])DC-?4(?![0-9])'),
    ('Douglas DC-6', 4, r'(?<![0-9A-Za-z])DC-?6(?![0-9])'),
    ('Douglas DC-3', 2, r'(?<![0-9A-Za-z])DC-?3(?![0-9])'),
    ('Lockheed L-1011', 3, r'(L-1011|Tristar|TriStar)'),
    ('McDonnell Douglas MD-11', 3, r'(MD-11|MD-11)'),
    ('Boeing 727', 3, r'(?<![0-9A-Za-z])727(?![0-9.,])'),
]
ADJ = {'monomotor':1,'bimotor':2,'trimotor':3,'cuatrimotor':4,'cuadrimotor':4,
       'tetramotor':4,'pentamotor':5,'hexamotor':6}
NUM = {'un':1,'una':1,'dos':2,'tres':3,'cuatro':4,'cinco':5,'seis':6,
       '1':1,'2':2,'3':3,'4':4,'5':5,'6':6}
SUST = r'(motores?|turbofanes?|turborreactores?|reactores?|turboh[eé]lices?|propulsores?)'

# «tres Boeing B-29» o «dos 787» cuentan aparatos, no motores: se neutralizan antes de medir
body = re.sub(r'\b(dos|tres|cuatro|cinco|seis|\d+)\s+([A-Za-zÁÉÍÓÚáéíóúñ]+\s+)?(Boeing|Airbus|Avro|Douglas)',
              r'\1 aparatos de la familia \2', body, flags=re.I)
oraciones = re.split(r'(?<=[.;:])\s+', body)
vistos = []
for o in oraciones:
    modelos = []
    for etq, n, rx in MODELOS:
        if re.search(rx, o, re.I) and etq not in [m[0] for m in modelos]:
            modelos.append((etq, n))
    if len(modelos) != 1:
        continue
    # comparación explícita: el modelo es término de referencia, no sujeto del recuento
    ult = modelos[0][0].split()[-1]
    if re.search(r'\b(al|que el|que la|frente al|respecto al|del|como el)\b[^.;]{0,40}' + re.escape(ult), o, re.I) \
       and re.search(r'\b(al|que el|frente al)\b[^.;]{0,40}' + re.escape(ult), o, re.I):
        continue
    # el modelo citado como término de comparación no es el sujeto del recuento
    if re.search(r'\b(al|que el|que la|frente al|respecto al|en comparación con el)\s+([A-Za-zÁÉÍÓÚáéíóúñ0-9-]+\s+){0,3}$', o[:o.lower().find(modelos[0][0].split()[-1].lower()) if modelos[0][0].split()[-1].lower() in o.lower() else 0], re.I):
        continue
    # dos menciones del mismo modelo con cifras distintas: el texto compara dos versiones
    menciones = len(re.findall(MODELOS[[m[0] for m in MODELOS].index(modelos[0][0])][2], o, re.I))
    if menciones > 1:
        continue
    etq, esperado = modelos[0]
    if re.search(r'\b(sus|sus propios|los|las)\s+(seis|cuatro|dos|tres|cinco)\b', o, re.I) and \
       re.search(r'\b(recuperad|recicl|procedente|heredad|reutiliz|adaptad|modificad|originalmente|derivad)', o, re.I):
        continue   # motores de otra aeronave reutilizados: no describen al modelo citado
    # suma de cifras (p. ej. cuatro turborreactores añadidos a los motores de pistón): no es el total
    if re.search(r'\b(agreg|añad|sum|incorpor|instal|adicion)', o, re.I):
        continue
    # adjetivo de recuento aplicado a otro sujeto de la misma oración («el nuevo hexamotor hacía
    # parecer diminuto al bombardero B-29»): la cifra no describe al modelo de la tabla
    if re.search(r'\b(mono|bi|tri|cuatri|cuadri|tetra|penta|hexa|octo)motors?\b', o, re.I) and \
       not re.search(r'\b(mono|bi|tri|cuatri|cuadri|tetra|penta|hexa|octo)motors?\b[^.;]{0,30}' + re.escape(ultimos := modelos[0][0].split()[-1]), o, re.I):
        continue
    cifras = set()
    for a, n in ADJ.items():
        if re.search(r'\b'+a+r's?\b', o, re.I):
            cifras.add(n)
    for m in re.finditer(r'\b('+'|'.join(NUM)+r')\s+'+SUST, o, re.I):
        cola = o[m.end():m.end()+45]
        if re.match(r'\s+(radiales|en línea|en configuraci|de h[eé]lice|de estrella|de cilindros|de veintiocho|del ala|de cada)', cola, re.I):
            continue      # descripción de una pareja o de una configuración, no del total
        cifras.add(NUM[m.group(1).lower()])
    if not cifras or esperado in cifras:
        continue
    vistos.append(f"{etq}: recomienda {esperado} motores y el texto dice «{sorted(cifras)[0]}»")
if vistos:
    print('\n'.join(dict.fromkeys(vistos)))
PYMOT
)
if [ -n "$MOT_OUT" ]; then
  printf '[AVISO]   Recuento de motores: la cifra citada no coincide con la configuración del modelo (Manual v1.27 § 4.10; no retroactivo):\n'
  printf '%s\n' "$MOT_OUT" | sed 's/^/           · /'
else
  ok "Recuento de motores: coherente con la configuración del modelo citado (Manual v1.27 § 4.10)"
fi

# ======================= Geometría del documento (15–17) =====================
# Las tres normas están escritas en docs/ desde el 01-12-2026 (§8.3 de las
# Instrucciones de Formato y «Orden de secciones» de la Plantilla v2.29) y
# ninguna comprobación las vigilaba: todas las auditorías leen líneas con grep
# y una línea en blanco no es un token. Nacen en modo [AVISO], no computan
# como fallo y no son retroactivas (§7.2.11: el script ejecuta la norma, no
# la crea). Cifras de corpus en el HEAD 4ca66a3b (2026-12-02; 792 posts):
# <hr> pegado 1.223 en 203 posts · cabecera pegada a prosa 1.229 en 277 posts
# · nota aclaratoria fuera de su ventana 20 posts · pie de foto sin enlace 333.

# ------------------------------------- Línea en blanco tras el <hr> (15)
# Un <hr> abre un bloque HTML que absorbe el texto siguiente hasta la primera
# línea en blanco: si no la hay, CommonMark deja de interpretar cabeceras y listas.
GEO_HR=$(awk '
  pend && /^[[:space:]]*$/ { pend=0 }
  pend { printf "%d: %s\n", nr, substr($0,1,54); pend=0 }
  /^[[:space:]]*<hr/ { pend=1; nr=NR+1 }
' "$FILE")
GEO_HR_N=$(printf '%s' "$GEO_HR" | grep -c . || true)
if [ "${GEO_HR_N:-0}" -eq 0 ]; then
  ok "Geometría: todo <hr> va seguido de línea en blanco"
else
  printf '[AVISO]   Geometría del documento: %s <hr> sin línea en blanco detrás (Plantilla v2.29, regla 13, enmienda 02-12-2026; Instrucciones de Formato §8.3; no retroactivo):\n' "${GEO_HR_N:-0}"
  printf '%s\n' "$GEO_HR" | sed 's/^/           · <hr> seguido de texto en línea /'
  printf '           Sin esa línea, CommonMark absorbe el bloque siguiente en el <hr>\n'
  printf '           y el render publica títulos y listas como texto literal.\n'
fi

# -------------------------------------- Nota aclaratoria entre Referencias y Metadatos (16)
NOTA_POS=$(awk '
  /^## Referencias Verificadas/ { ref=NR }
  /^## Metadatos de Control/    { met=NR }
  /^<div class="note-box">/     { nota=NR }
  END {
    if (nota) {
      if (!ref || !met) printf "%d: nota sin sección de referencia o cierre\n", nota
      else if (!(ref < nota && nota < met)) printf "%d: nota entre %s y %s\n", nota, (ref?ref:"-"), (met?met:"-")
    }
  }
' "$FILE")
if [ -z "$NOTA_POS" ]; then
  ok "Nota aclaratoria en su posición normativa (entre Referencias y Metadatos)"
else
  printf '[AVISO]   Nota aclaratoria fuera de su posición (Plantilla v2.29, «Orden de secciones»; no retroactivo):\n'
  printf '%s\n' "$NOTA_POS" | sed 's/^/           · nota-box en línea /'
fi

# ---------------------------------------------------- Acreditación del pie de foto (17)
CAP_N=0; CAP_NO_A=0; CAP_DET=""
while IFS= read -r cap; do
  CAP_N=$((CAP_N+1))
  if ! printf '%s' "$cap" | grep -q '<a '; then
    CAP_NO_A=$((CAP_NO_A+1)); CAP_DET="${CAP_DET}${cap:0:78}\n"
  fi
done < <(awk '
  /<figcaption class="post-caption">/ {
    line=$0
    while (line !~ /<\/figcaption>/ && (getline nl) > 0) line = line " " nl
    print line
  }
' "$FILE")
if [ "$CAP_N" -eq 0 ]; then
  ok "Pie de foto: sin <figcaption class=\"post-caption\"> que auditar"
elif [ "$CAP_NO_A" -eq 0 ]; then
  ok "Pie de foto: los $CAP_N <figcaption> enlazan a su fuente (Manual v1.27 § 5.2)"
else
  printf '[AVISO]   Pie de foto: %s de %s <figcaption> acreditan la fuente sin enlace al archivo de origen (Plantilla v2.29, «Modelos válidos»; Manual v1.27 § 5.2; Instrucciones de Procesar v2.20; no retroactivo):\n' "$CAP_NO_A" "$CAP_N"
  printf '%b' "$CAP_DET" | sed 's/^/           · /'
fi

# ------------------------------------------- `excerpt` en texto plano (18)
# Plantilla v2.29, regla 16 (novedad del 02-12-2026): el excerpt y
# las demás claves de texto del YAML no admiten etiquetas HTML porque se
# publican en <meta name="description"> y en los listados, donde el marcado
# aparece literal. [AVISO]; no computa como fallo.
YAML_HTML=$(awk '
  NR==1 && /^---$/ { inf=1; next }
  inf && /^---$/    { exit }
  inf && /^[a-zA-Z_]+:.*<[a-zA-Z!]/ { printf "%d: %s\n", NR, substr($0,1,64) }
' "$FILE")
if [ -z "$YAML_HTML" ]; then
  ok "YAML en texto plano: sin etiquetas HTML en las claves del front matter"
else
  printf '[AVISO]   YAML con etiquetas HTML (Plantilla v2.29, regla 16, enmienda 02-12-2026; no retroactivo):\n'
  printf '%s\n' "$YAML_HTML" | sed 's/^/           · clave con marcado en línea /'
  printf '           El excerpt se publica en <meta name="description"> y en los listados,\n'
  printf '           donde el marcado no se interpreta. Los enlaces van al cuerpo o al <figcaption>.\n'
fi


# ==================== Texto ancla de enlaces cruzados (19) ====================
# Filtro léxico deliberadamente limitado. Revisa enlaces internos del cuerpo y
# solo señala etiquetas genéricas o marcos editoriales explícitos. No evalúa la
# relación histórica, la gramática ni la naturalidad; no llama a fail() y no
# altera FAILS ni el código de salida. La norma y el aviso no son retroactivos.
# ------------------------------------------- URLs repetidas por compartimento (Manual v1.28 § 6.4) (20)
# Aviso, no fallo (no retroactiva). Audita el defecto que la enmienda del 12-12-2026 nombra: la misma
# URL repetida DENTRO de un mismo compartimento. No compara el pie con la lista de referencias: esa
# coincidencia la exige la norma y no es duplicación.
DUP_REFS=$(grep -oE 'href="[^"]+"' <<<"$REFS_BLOQUE" | sed 's/^href="//;s/"$//' | sort | uniq -d)
if [ -z "$DUP_REFS" ]; then
  ok "Referencias: sin URL repetida dentro de la lista (una por fuente)"
else
  printf '[AVISO]   Referencias: URL repetida dentro de la lista (Manual v1.28 § 6.4: la misma fuente no se repite entre dos entradas; no retroactivo):\n'
  while IFS= read -r d_url; do [ -n "$d_url" ] && printf '           · %s\n' "$d_url"; done <<< "$DUP_REFS"
fi
FECHA_TMP=$(mktemp); trap 'rm -f "$FECHA_TMP"' EXIT
awk '/<figcaption/ { inf=1 } inf { print } /<\/figcaption>/ { inf=0 }' "$FILE" > "$FECHA_TMP" 2>/dev/null || true
DUP_PIE=$(grep -oE 'href="[^"]+"' "$FECHA_TMP" | sed 's/^href="//;s/"$//' | sort | uniq -d)
if [ -z "$DUP_PIE" ]; then
  ok "Pie de foto: sin URL repetida dentro del propio <figcaption>"
else
  printf '[AVISO]   Pie de foto: URL repetida dentro del mismo <figcaption> (Manual v1.28 § 6.4: no retroactivo):\n'
  while IFS= read -r d_url; do [ -n "$d_url" ] && printf '           · %s\n' "$d_url"; done <<< "$DUP_PIE"
fi
rm -f "$FECHA_TMP"; trap - EXIT

ANCHOR_WARN=$(awk '
function visible(s) {
  gsub(/<[^>]*>/, " ", s)
  gsub(/&nbsp;/, " ", s)
  gsub(/&amp;/, "&", s)
  gsub(/[[:space:]]+/, " ", s)
  sub(/^[[:space:]]+/, "", s)
  sub(/[[:space:]]+$/, "", s)
  return s
}
function generic_anchor(s) {
  s = tolower(visible(s))
  sub(/^[[:space:][:punct:]]+/, "", s)
  sub(/[[:space:][:punct:]]+$/, "", s)
  return s ~ /^(aqui|aquí|ver|ver[[:space:]]+(aqui|aquí|la[[:space:]]+)?(efeméride|efemeride)|efeméride|efemeride|leer[[:space:]]+(más|mas)|ver[[:space:]]+(más|mas)|((más|mas)[[:space:]]+(información|informacion|detalles))|este[[:space:]]+enlace|enlace|esta[[:space:]]+(página|pagina)|haga[[:space:]]+clic[[:space:]]+(aqui|aquí)|pulse[[:space:]]+(aqui|aquí)|clic[[:space:]]+(aqui|aquí))$/
}
function editorial_anchor(s) {
  s = tolower(visible(s))
  sub(/^(puede consultarse|puede consultar|consulte[[:space:]]+también|consulte|consulta|consultar|ver|vea|lea|leer)[[:space:]]+/, "", s)
  return s ~ /^((la|el|esta|esa|una|un|dicha)[[:space:]]+)?(efeméride|efemeride|entrada|artículo|articulo|página|pagina)[[:space:]]+(de|del|sobre|acerca[[:space:]]+de|dedicada[[:space:]]+a(l)?|dedicado[[:space:]]+a(l)?|enlazada|enlazado|vinculada|vinculado|completa|completo|correspondiente|oficial)/
}
function editorial_context(prefix, local_text) {
  prefix = tolower(visible(prefix))
  local_text = prefix
  if (length(local_text) > 140) local_text = substr(local_text, length(local_text) - 139)
  if (local_text ~ /(consulte|consulta|consultar|puede consultarse|puede consultar|se puede consultar|podrá consultar|podra consultar)[^.!?]{0,100}(efeméride|efemeride|entrada|artículo|articulo|página|pagina)/)
    return "marco editorial de consulta"
  if (local_text ~ /(efeméride|efemeride)[[:space:]]+(del?|sobre|dedicada|dedicado|enlazada|enlazado)[^.!?]*$/)
    return "referencia explícita a la publicación"
  if (local_text ~ /entrada[[:space:]]+(sobre|acerca[[:space:]]+de|dedicada|dedicado|enlazada|enlazado)[^.!?]*$/)
    return "referencia explícita a la publicación"
  if (local_text ~ /(consulte|consulta|consultar|puede consultar|puede consultarse|se puede consultar|vea|ver|lea|leer)[[:space:]]+(también[[:space:]]+)?(la[[:space:]]+|el[[:space:]]+|esta[[:space:]]+|este[[:space:]]+|un[[:space:]]+|una[[:space:]]+)?$/)
    return "llamada de navegación antes del enlace"
  if (local_text ~ /para[[:space:]]+(más|mas)[[:space:]]+(detalles|información|informacion)([[:space:]]+sobre)?[[:space:]]*$/)
    return "llamada editorial de consulta"
  return ""
}
/^## Referencias Verificadas$/ { exit }
/<figcaption/ { next }
{
  raw = $0
  remaining = raw
  prefix_raw = ""
  while ((pos = index(remaining, "<a")) > 0) {
    before = substr(remaining, 1, pos - 1)
    tail = substr(remaining, pos)
    if (substr(tail, 3, 1) !~ /[[:space:]>]/) {
      prefix_raw = prefix_raw before substr(tail, 1, 2)
      remaining = substr(tail, 3)
      continue
    }
    open_end = index(tail, ">")
    if (!open_end) break
    open_tag = substr(tail, 1, open_end)
    after_open = substr(tail, open_end + 1)
    close_at = index(after_open, "</a>")
    if (!close_at) break
    inner = substr(after_open, 1, close_at - 1)
    rest = substr(after_open, close_at + 4)
    if (index(open_tag, "https://www.efemeridesdeaviacion.com/") > 0) {
      reason = ""
      if (generic_anchor(inner)) reason = "ancla genérica"
      else if (editorial_anchor(inner)) reason = "ancla que presenta el destino como publicación"
      else reason = editorial_context(prefix_raw before)
      if (reason != "") printf "%d|%s|%s\n", NR, reason, substr(visible(inner), 1, 160)
    }
    prefix_raw = prefix_raw before open_tag inner "</a>"
    remaining = rest
  }
}
' "$FILE")
if [ -z "$ANCHOR_WARN" ]; then
  ok "Texto ancla: sin patrones heurísticos explícitos (no certifica naturalidad ni sentido histórico)"
else
  ANCHOR_WARN_N=$(printf '%s\n' "$ANCHOR_WARN" | grep -c . || true)
  printf '[AVISO]   Texto ancla de enlaces cruzados: %s candidato(s) léxico(s) para revisión humana (Formato v2.27 §3; Plantilla v2.29 §3; Procesar v2.20, paso 5; no retroactivo):\n' "$ANCHOR_WARN_N"
  while IFS='|' read -r a_ln a_reason a_anchor; do
    printf '           · línea %s, %s: «%s»\n' "$a_ln" "$a_reason" "$a_anchor"
  done <<< "$ANCHOR_WARN"
  printf '           El aviso no juzga la naturalidad, la gramática ni la relación histórica y no computa como fallo.\n'
fi

# ---------------------------------------- Guardia de layout de workspace
# En entorno limpio o fuera de /home/user no imprime nada (0 efecto en [OK] o exit).
FILE_DIR=$(CDPATH= cd -- "$(dirname -- "$FILE")" 2>/dev/null && pwd || dirname -- "$FILE")
FILE_ABS="${FILE_DIR}/$(basename -- "$FILE")"
case "$FILE_ABS" in
  */sesion-efemerides-*/en-proceso/*)
    fail "Layout prohibido: el post está dentro de sesion-efemerides-*/en-proceso/ (debe residir en /home/user/en-proceso/post/)" ;;
esac
if [ -d /home/user ]; then
  for bad_ep in /home/user/sesion-efemerides-*/en-proceso; do
    if [ -e "$bad_ep" ] || [ -L "$bad_ep" ]; then
      fail "Layout prohibido: existe $bad_ep (en-proceso/ debe ir en /home/user/en-proceso/, fuera de la carpeta de sesión)"
    fi
  done
  POSTS_DIRS=$(find /home/user -maxdepth 4 -type d -name '_posts' ! -path '*/.git/*' ! -path '*/node_modules/*' 2>/dev/null | sort || true)
  if [ -n "$POSTS_DIRS" ]; then
    N_POSTS_DIRS=$(printf '%s\n' "$POSTS_DIRS" | wc -l | tr -d ' ')
    if [ "$N_POSTS_DIRS" -gt 1 ]; then
      POSTS_FLAT=$(tr '\n' ' ' <<<"$POSTS_DIRS")
      fail "Layout prohibido: se detectaron $N_POSTS_DIRS directorios _posts/ en /home/user/ (copia única obligatoria): ${POSTS_FLAT}"
    fi
  fi
  if [ -d /home/user/en-proceso ]; then
    EP_STRAY=$(find /home/user/en-proceso -mindepth 1 -maxdepth 1 ! -name post ! -name img 2>/dev/null | sort || true)
    if [ -n "$EP_STRAY" ]; then
      EP_FLAT=$(tr '\n' ' ' <<<"$EP_STRAY")
      printf '[AVISO]   Layout: elemento(s) fuera de post/ e img/ en /home/user/en-proceso/: %s\n' "$EP_FLAT"
    fi
  fi
  TMP_ECO_LEFT=""
  for t_eco in /tmp/eco7-*; do
    if [ -e "$t_eco" ] || [ -L "$t_eco" ]; then
      TMP_ECO_LEFT="${TMP_ECO_LEFT} ${t_eco}"
    fi
  done
  if [ -n "$TMP_ECO_LEFT" ]; then
    printf '[AVISO]   Layout: temporal(es) residual(es) en /tmp sin purgar:%s\n' "$TMP_ECO_LEFT"
  fi
fi

# ------------------------------------------------------------------ Veredicto
if [ -n "$GREP_ERR" ]; then fail "Auditoría(s) de rangos estropeadas (error de grep en: $GREP_ERR) — no se puede certificar ninguna ausencia de violaciones"; fi
echo
if [ "$SOLO" = 1 ]; then
  echo "MODO --solo-rangos: el veredicto pesa solo las auditorías D1-a/D2-a (grados, tratamientos, cargos civiles); $SKIPPED fallo(s) estructural(es) ajeno(s) listado(s) sin computar."
fi
if [ $FAILS -eq 0 ]; then
  if [ "$SOLO" = 1 ]; then
    echo "════ VEREDICTO: APROBADO (solo-rangos) — $FILE sin violaciones de grados/tratamientos/cargos. ════"
  else
    echo "════ VEREDICTO: APROBADO — $FILE pasa todas las auditorías estructurales. ════"
  fi
  exit 0
else
  echo "════ VEREDICTO: FALLECE — $FAILS auditoría(s) con fallo. Corregir antes de presentar al editor. ════"
  exit 1
fi
