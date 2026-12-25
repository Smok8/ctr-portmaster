# Crash Team Racing — voces en castellano desde tu disco EUR/PAL (Windows)

Para el port PortMaster **v1.2**. Los textos ya salen en castellano desde
tu disco NTSC-U; esto añade las **voces XA en castellano** extrayéndolas
de **tu propio disco EUR/PAL**. No se descarga ni se comparte ningún
audio: el pack se genera en tu PC desde tu copia y va solo a tu SD.

## Qué necesitas

1. Tu imagen EUR/PAL en **BIN raw MODE2/2352** (la pareja `.bin` + `.cue`
   típica de PS1). El disco europeo es `SCES-02105`.
   - Se usa **solo el `.bin`**. El `.cue` es un índice de pistas en texto;
     no contiene audio y el extractor no lo acepta.
   - Un `.iso` de 2048 bytes/sector **no vale**: ha perdido los sectores
     XA que contienen las voces.
   - Si tu BIN es de varias pistas (un `.bin` por pista), usa el de la
     pista de datos, el grande. En CTR lo normal es un único BIN.
2. **Python 3.11 o superior** para Windows:
   https://www.python.org/downloads/
   Al instalar, marca **“Add python.exe to PATH”**.
3. El extractor `extract_pal_voices.py` del proyecto High Octane
   (Rinnegatamante, GPL-3.0), el mismo que usa CTR-3D:
   https://github.com/Rinnegatamante/Crash-Team-Racing-High-Octane/raw/refs/heads/vita/tools/extract_pal_voices.py
   Clic derecho → “Guardar enlace como…”. Si el navegador lo abre como
   texto, “Guardar página como…” y comprueba que queda `.py`, no `.txt`
   ni `.py.txt`.

## Forma fácil: ayudante incluido

En esta carpeta tienes:

- `extraer-voces-ctr.bat` — doble clic.
- `extraer-voces-ctr.ps1` — el trabajo de verdad; el `.bat` lo lanza
  sin pedir administrador y sin cambiar la política de PowerShell de
  forma permanente (`-ExecutionPolicy Bypass` solo para ese proceso).

Qué hace, en orden:

1. Busca Python (`py -3` o `python`) y exige 3.11+.
2. Te pide la ruta de tu BIN EUR/PAL. También puedes **arrastrar el
   `.bin` encima del `.bat`**.
3. Rechaza `.cue`/`.iso` y comprueba que el tamaño del BIN es múltiplo
   de 2352; si no, no es raw y para antes de tocar nada.
4. Si `extract_pal_voices.py` no está junto al ayudante, lo descarga
   del enlace oficial de arriba. Si ya lo descargaste tú, usa el tuyo.
5. Ejecuta la extracción solo en castellano (ver comando abajo) y
   genera `pal-voices\` junto al ayudante.
6. Verifica que existen `pal-voices\XA\SPN.XNF` y archivos `.XA` en
   `GAME` y `EXTRA`, y te dice cuántos y cuánto ocupan.
7. Te pregunta, opcional, la carpeta `ports` de tu SD; si se la das,
   copia el pack a `ports\ctr\gamedata\mods\pal-voices\`. Si pulsas
   Intro sin escribir nada, no copia y lo haces tú a mano.

## Forma manual (lo mismo, a mano)

1. Crea una carpeta, por ejemplo `C:\CTR-voces\`.
2. Mete ahí `extract_pal_voices.py` y tu BIN EUR/PAL.
3. Abre esa carpeta en el Explorador, escribe `cmd` en la barra de
   direcciones y pulsa Intro.
4. Comprueba Python:

   ```bat
   python --version
   ```

   Debe decir 3.11 o superior. Si `python` abre la Microsoft Store o
   dice que no se reconoce, reinstala marcando “Add python.exe to PATH”
   o prueba con el lanzador `py -3 --version`.

5. Extrae **solo castellano**:

   ```bat
   python extract_pal_voices.py "TU_DISCO_EUR.bin" --language SPN
   ```

   Con `py` sería `py -3 extract_pal_voices.py "TU_DISCO_EUR.bin" --language SPN`.
   Las comillas importan si el nombre lleva espacios.
   Sin `--language SPN` extrae los seis idiomas PAL: funciona, pero
   ocupa varias veces más en la SD para nada.

6. Al terminar imprime algo como:

   ```text
   SPN: NN XA files, NNNNN raw sectors, XX.X MiB
   Done. Copy this directory to ux0:data/ctr/mods/pal-voices on the Vita.
   ```

   Ese último mensaje es del proyecto Vita; ignóralo, tu destino es la
   SD de la RG (abajo). El tamaño exacto te lo dice esa línea `SPN:`:
   es del orden de **decenas de MiB** para un idioma. Reserva unos
   100 MB libres y vas sobrado; si te salen cientos de MiB, casi seguro
   extrajiste todos los idiomas.

## Copiar a la SD (destino exacto v1.2)

Copia la carpeta generada `pal-voices` entera a:

```text
ports\ctr\gamedata\mods\pal-voices\
```

Quedando así, con `XA` directamente dentro de `pal-voices` (sin una
carpeta `pal-voices` dentro de otra):

```text
ports\ctr\gamedata\mods\pal-voices\XA\SPN.XNF
ports\ctr\gamedata\mods\pal-voices\XA\SPN\GAME\S01.XA
ports\ctr\gamedata\mods\pal-voices\XA\SPN\EXTRA\Sxx.XA
```

No borres tu `ctr-u.bin`: el juego sigue siendo el NTSC-U; el pack PAL
solo sustituye las voces XA. Tampoco copies el BIN EUR a la SD, no hace
falta y ocupa lo suyo.

## Comprobar que ha entrado

1. Lanza el port v1.2. En `ports\ctr\log.txt` debe salir:
   - `voces PAL: pack detectado en gamedata/mods/pal-voices/XA`
   - `[CTR Native] XA voices: mods/pal-voices/XA/SPN (language=6)`
2. En el juego, con textos en castellano (`language=6`, defecto en
   v1.2), las voces XA —menús, Aku Aku/Uka Uka, jefes— deben sonar en
   castellano.
3. Matiz honesto: algunas voces muestreadas de personaje viven en
   `KART.HWL` del disco NTSC-U y pueden seguir en inglés. Eso no es
   fallo de la extracción; el pack PAL cubre las pistas XA.

## Errores típicos

- **`is not a raw 2352-byte-sector BIN`**: le diste el `.cue`, un `.iso`
  2048 o un BIN recortado. Usa el `.bin` raw de tu EUR.
- **`ISO9660 primary volume descriptor not found` / `invalid raw CD
  sector`**: ese BIN no empieza en la pista de datos o está dañado;
  vuelve a volcar tu disco en BIN/CUE raw.
- **`XA/ENG.XNF` / `FileNotFoundError`**: no es un disco PAL de CTR
  (¿le diste el NTSC-U, que solo trae ENG, u otro juego?).
- **`python` no se reconoce / se abre la Store**: Python sin PATH;
  reinstala con “Add python.exe to PATH” o usa `py -3`.
- **El extractor se guardó como `.txt`**: renómbralo a
  `extract_pal_voices.py` o deja que el ayudante lo descargue.
- **En la RG siguen en inglés**: revisa que no haya doble carpeta
  (`pal-voices\pal-voices\XA`), que `language=6` en
  `gamedata\ctrds.cfg`, y las dos líneas del log de arriba.
- **SmartScreen / antivirus protesta del `.bat`**: es un script de texto,
  ábrelo con el Bloc de notas y léelo; no pide administrador ni toca
  nada fuera de su carpeta y, si se lo indicas, de `ports\ctr\` en tu SD.

## Créditos y licencia

Extractor de Rinnegatamante (Crash Team Racing: High Octane, GPL-3.0),
usado también por CTR-3D. El ayudante de esta carpeta es nuestro y no
incluye audio ni datos del juego.
