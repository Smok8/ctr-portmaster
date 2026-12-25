# Crash Team Racing — guía para preparar tu `gamedata` 🏁

Segundo documento del port v1.5: cómo preparar los datos de **tu copia**
para la RG. El zip del port no incluye ningún dato del juego; todo lo
de aquí sale de tus discos y va solo a tu SD.

Resumen rápido:

```text
ports/ctr/gamedata/ctr-u.bin                  ← disco NTSC-U (obligatorio)
ports/ctr/gamedata/mods/pal-voices/XA/...     ← voces ES desde tu PAL (opcional)
ports/ctr/gamedata/ctrds.cfg                  ← configuración del port
```

---

## 1. Disco de juego: NTSC-U revisión 926 (obligatorio)

El port nativo está construido sobre la descompilación de la versión
**NTSC-U revisión 926** (`SCUS-94426`). Esa es la copia que manda:

- Formato: **BIN raw MODE2/2352** (la pareja `.bin` + `.cue` típica de
  PS1), copiado a la SD con nombre exacto:

  ```text
  ports/ctr/gamedata/ctr-u.bin
  ```

  Sin carpeta extra dentro de `gamedata/`: el `.bin` directamente ahí.
- También vale un **CHD** hecho de ese mismo disco, como
  `ports/ctr/gamedata/ctr-u.chd`.
- Un **ISO de 2048** bytes/sector **no vale**: le faltan los sectores
  XA de voces y el formato no es el que espera el port.
- Un disco **PAL/EUR solo no sirve como disco de juego**. El europeo
  tiene otro papel: donante de voces en castellano (sección 2).
- Tamaño orientativo del BIN NTSC-U: unos 600 MB.

Los **textos en castellano** salen de este mismo disco NTSC-U, que ya
trae el archivo de idioma español. Por defecto el port pone
`language=6` en `ctrds.cfg`; si los quieres en inglés, `language=1`.

## 2. Voces en castellano desde tu disco PAL/EUR (opcional)

El NTSC-U solo trae voces en inglés. Para oír las voces XA en
castellano —ayuda de la máscara, Aku Aku/Uka Uka, jefes— se extraen
de **tu propio disco PAL/EUR** (`SCES-02105`) en el PC y se copia el
pack resultante a la SD. No se descarga ni se comparte ningún audio.

### Qué necesitas

1. Tu imagen EUR/PAL en **BIN raw MODE2/2352**. Se usa **solo el
   `.bin`**; el `.cue` es un índice en texto, no contiene audio. Un
   `.iso` 2048 tampoco vale, ha perdido los sectores XA.
2. **Python 3.11 o superior** para Windows:
   https://www.python.org/downloads/
   Al instalar, marca **“Add python.exe to PATH”**. Si ya tienes un
   Python viejo (por ejemplo 3.10), instala el nuevo encima sin
   desinstalar y cierra y abre de nuevo la ventana de comandos.
   Comprobación: `python --version` debe decir 3.11 o superior. Si
   `python` abre la Microsoft Store, apaga los alias de Python en
   Ajustes → Aplicaciones → Alias de ejecución de aplicaciones, o usa
   el lanzador `py -3`.
3. El extractor `extract_pal_voices.py` del proyecto High Octane
   (Rinnegatamante, GPL-3.0), el mismo que usa CTR-3D:
   https://github.com/Rinnegatamante/Crash-Team-Racing-High-Octane/raw/refs/heads/vita/tools/extract_pal_voices.py
   Si el navegador lo abre como texto, guárdalo comprobando que queda
   `.py`, no `.txt` ni `.py.txt`. Con el ayudante de abajo ni eso:
   lo descarga él si no está.

### Forma fácil: ayudante para Windows

Junto a esta guía van `extraer-voces-ctr.bat` y
`extraer-voces-ctr.ps1` (también en
`ctr-voces-castellano-windows.zip`):

1. Descomprime el zip en una carpeta de tu PC.
2. **Arrastra tu `.bin` EUR encima de `extraer-voces-ctr.bat`**, o
   doble clic y pega la ruta cuando la pida. No pide administrador.
3. El ayudante busca Python 3.11+, rechaza `.cue`/`.iso`, comprueba
   que el BIN sea múltiplo de 2352, descarga el extractor oficial si
   falta, extrae **solo castellano**, verifica la salida y, si le das
   la carpeta `ports` de tu SD, copia el pack ya en su sitio.

### Forma manual (lo mismo, a mano)

```bat
python extract_pal_voices.py "TU_DISCO_EUR.bin" --language SPN
```

Con el lanzador sería
`py -3 extract_pal_voices.py "TU_DISCO_EUR.bin" --language SPN`.
Las comillas importan si el nombre lleva espacios. Sin
`--language SPN` extrae los seis idiomas PAL y ocupa varias veces
más para nada. Al terminar imprime una línea tipo
`SPN: NN XA files, ... XX.X MiB`: decenas de MiB para un idioma;
reserva unos 100 MB y vas sobrado. Su mensaje final hablando de Vita
se ignora, tu destino es la SD.

### Copiar a la SD (destino exacto)

Copia la carpeta generada `pal-voices` entera a:

```text
ports\ctr\gamedata\mods\pal-voices\
```

Quedando `XA` directamente dentro de `pal-voices`, sin una carpeta
`pal-voices` dentro de otra:

```text
ports\ctr\gamedata\mods\pal-voices\XA\SPN.XNF
ports\ctr\gamedata\mods\pal-voices\XA\SPN\GAME\S01.XA
ports\ctr\gamedata\mods\pal-voices\XA\SPN\EXTRA\Sxx.XA
```

No borres tu `ctr-u.bin`: el juego sigue siendo el NTSC-U y el pack
PAL solo sustituye las voces XA. Tampoco copies el BIN EUR a la SD,
no hace falta. Para probar sin pack, renombra la carpeta a
`pal-voices.off` y renómbrala de vuelta cuando quieras; es reversible
y no se borra nada.

### Comprobar que ha entrado

Al lanzar el port, en `ports\ctr\log.txt` debe salir:

- `voces PAL: pack detectado en gamedata/mods/pal-voices/XA`
- `[CTR Native] XA voices: mods/pal-voices/XA/SPN (language=6)`

Matices honestos: el locutor de intro/final de carrera sigue en
inglés (ese audio viene del NTSC-U a propósito, mezclarlo con el
manifiesto PAL hacía esperar un minuto a música y voces), y algunas
voces muestreadas de personaje viven en otro banco del NTSC-U y
pueden seguir en inglés. El pack cubre las pistas XA.

### Errores típicos

- **`is not a raw 2352-byte-sector BIN`**: le diste el `.cue`, un
  `.iso` 2048 o un BIN recortado. Usa el `.bin` raw de tu EUR.
- **`ISO9660 primary volume descriptor not found`**: ese BIN no
  empieza en la pista de datos o está dañado; vuelve a volcar tu
  disco en BIN/CUE raw.
- **`XA/ENG.XNF` / `FileNotFoundError`**: no es un disco PAL de CTR
  (¿le diste el NTSC-U u otro juego?).
- **`python` no se reconoce / se abre la Store**: Python sin PATH;
  reinstala marcando “Add python.exe to PATH” o usa `py -3`.
- **En la RG siguen en inglés**: revisa que no haya doble carpeta
  (`pal-voices\pal-voices\XA`), que `language=6` en `ctrds.cfg` y
  las dos líneas del log de arriba.
- **SmartScreen protesta del `.bat`**: es un script de texto, ábrelo
  con el Bloc de notas y léelo; no pide administrador ni toca nada
  fuera de su carpeta y, si se lo indicas, de `ports\ctr\` en tu SD.

## 3. Configuración recomendada en H700 (`ctrds.cfg`)

La configuración vive en `ports/ctr/gamedata/ctrds.cfg` y casi todo
se toca desde el **menú del port con Select** (en carrera pausa):
resolución interna, límite de FPS, **SHOW FPS**, aspecto, filtros
FXAA/CRT/dither, distancia de dibujo, multiplicadores de
jugabilidad y desbloqueos de personajes, puertas y portales.

Ajuste probado en RG40XX H/Knulli para que se vea bonito y aguante:

- **RESOLUTION 480p (2X)** y **FPS CAP 30**: estable en torno a
  30 fps en carrera y mucho más nítido que el original.
- En `ctrds.cfg`, añade o deja esta línea:

  ```text
  pgxp_textures=0
  ```

  Apaga la corrección de perspectiva de texturas, que en la H700
  cuesta CPU; las texturas ondulan un poco estilo PS1 y se ganan
  los fps que hacen falta para el 2X. Para volver atrás, `=1` o
  borra la línea.
- **DRAW DISTANCE NORMAL** (la lejana dibuja unas 3× más y lastra),
  **FXAA/CRT OFF** y **ASPECT 4:3**.
- A 1X/30 va sobrado pero más borroso; a 3X o límite 60 la media en
  carrera baja según los logs, aunque a 60 puede sentirse más fluido
  a ratos. Tu configuración no se pisa al actualizar el port.

## 4. Coop/VS y HDMI (falta probarlo)

El coop/VS es el original de PS1: **pantalla partida en la misma
consola, un mando por jugador** (2 mitades, 3-4 cuadrantes); el
integrado es el jugador 1 y los extra USB/Bluetooth serían 2-4 si
Knulli los enumera. Para TV, conecta el mini-HDMI **antes** de lanzar
el port para que se reporte la resolución de la tele. Aún sin probar
con varios mandos ni HDMI: la idea es jugar en la TV con mandos
Bluetooth/USB, como en la PS1. Si lo pruebas, el `log.txt` dice qué mandos
se abrieron y en qué jugador.

---

Créditos: extractor de voces de Rinnegatamante (Crash Team Racing:
High Octane, GPL-3.0), usado también por CTR-3D. El ayudante Windows
es nuestro y no incluye audio ni datos del juego.
