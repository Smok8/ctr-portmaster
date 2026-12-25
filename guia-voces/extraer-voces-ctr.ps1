# Extrae las voces XA en castellano de TU disco EUR/PAL de Crash Team
# Racing para el port PortMaster v1.2. Sin datos del juego: el pack se
# genera en tu PC desde tu copia y va solo a tu SD.
# Extractor: Rinnegatamante, Crash Team Racing: High Octane (GPL-3.0).
param([string]$PalBin = "")

$ErrorActionPreference = "Stop"
$Here = Split-Path -Parent $MyInvocation.MyCommand.Path
$Extractor = Join-Path $Here "extract_pal_voices.py"
$ExtractorUrl = "https://github.com/Rinnegatamante/Crash-Team-Racing-High-Octane/raw/refs/heads/vita/tools/extract_pal_voices.py"
$Output = Join-Path $Here "pal-voices"

function Fail($msg) { Write-Host ""; Write-Host "ERROR: $msg" -ForegroundColor Red; Read-Host "Pulsa Intro para salir"; exit 1 }

Write-Host "Crash Team Racing - voces en castellano desde tu disco EUR/PAL"
Write-Host ""

# 1) Python 3.11+ (py -3 o python)
$Python = $null; $PythonArgs = @()
foreach ($cand in @(@("py", @("-3")), @("python", @()))) {
    $exe = Get-Command $cand[0] -ErrorAction SilentlyContinue
    if (-not $exe) { continue }
    try {
        $a = $cand[1]; $ver = & $cand[0] @a -c "import sys; print('%d.%d' % sys.version_info[:2])" 2>$null
        if ($ver -match '^(\d+)\.(\d+)$' -and ([int]$Matches[1] -gt 3 -or ([int]$Matches[1] -eq 3 -and [int]$Matches[2] -ge 11))) {
            $Python = $cand[0]; $PythonArgs = $cand[1]
            Write-Host "Python $ver encontrado ($Python $($PythonArgs -join ' '))"
            break
        }
    } catch { }
}
if (-not $Python) {
    Fail "No encuentro Python 3.11+. Instalalo de https://www.python.org/downloads/ marcando 'Add python.exe to PATH' y vuelve a intentarlo."
}

# 2) BIN EUR/PAL (argumento, arrastrar al .bat, o preguntar)
if (-not $PalBin) { $PalBin = Read-Host "Ruta de tu BIN EUR/PAL (solo el .bin, no el .cue)" }
$PalBin = $PalBin.Trim().Trim('"')
if (-not (Test-Path -LiteralPath $PalBin -PathType Leaf)) { Fail "No existe ese archivo: $PalBin" }
$ext = [IO.Path]::GetExtension($PalBin).ToLowerInvariant()
if ($ext -eq ".cue") { Fail "Eso es el .cue, un indice en texto sin audio. Dame el .bin de al lado." }
if ($ext -eq ".iso") { Fail "Un .iso de 2048 ha perdido las voces XA. Necesito el .bin raw MODE2/2352 de tu EUR." }
if ($ext -ne ".bin") { Fail "Espero un .bin raw de PS1 y me has dado '$ext'." }
$size = (Get-Item -LiteralPath $PalBin).Length
if ($size % 2352 -ne 0) { Fail "El tamano ($size bytes) no es multiplo de 2352: no es un BIN raw MODE2/2352." }
Write-Host ("BIN OK: {0} ({1:N1} MiB, sectores de 2352)" -f $PalBin, ($size / 1MB))

# 3) Extractor oficial (el tuyo si ya esta; si no, se descarga)
if (-not (Test-Path -LiteralPath $Extractor)) {
    Write-Host "Descargando extract_pal_voices.py de High Octane (GPL-3.0)..."
    try { Invoke-WebRequest -Uri $ExtractorUrl -OutFile $Extractor -UseBasicParsing }
    catch { Fail "No pude descargarlo. Bajalo tu de $ExtractorUrl y dejalo junto a este script." }
}

# 4) Extraer solo castellano
Write-Host ""
Write-Host "Extrayendo voces SPN (tarda un poco, sin transcodificar)..."
& $Python @PythonArgs $Extractor $PalBin --language SPN --output $Output
if ($LASTEXITCODE -ne 0) { Fail "El extractor fallo (mira el mensaje de arriba). Causas tipicas: BIN que no es el EUR/PAL de CTR o volcado danado." }

# 5) Verificar salida
$xnf = Join-Path $Output "XA\SPN.XNF"
if (-not (Test-Path -LiteralPath $xnf)) { Fail "No se genero $xnf; algo fue mal." }
$xa = Get-ChildItem -LiteralPath (Join-Path $Output "XA\SPN") -Recurse -Filter "*.XA"
$total = ($xa | Measure-Object Length -Sum).Sum + (Get-Item -LiteralPath $xnf).Length
Write-Host ""
Write-Host ("Pack listo: {0} archivos .XA + SPN.XNF, {1:N1} MiB en {2}" -f $xa.Count, ($total / 1MB), $Output) -ForegroundColor Green

# 6) Copia opcional a la SD
Write-Host ""
$ports = Read-Host "Carpeta 'ports' de tu SD para copiarlo ya (Intro para no copiar)"
$ports = $ports.Trim().Trim('"')
if ($ports) {
    if (-not (Test-Path -LiteralPath $ports -PathType Container)) { Fail "No existe esa carpeta: $ports" }
    $dest = Join-Path $ports "ctr\gamedata\mods\pal-voices"
    New-Item -ItemType Directory -Force -Path $dest | Out-Null
    Copy-Item -LiteralPath (Join-Path $Output "XA") -Destination $dest -Recurse -Force
    if (-not (Test-Path -LiteralPath (Join-Path $dest "XA\SPN.XNF"))) { Fail "La copia no quedo donde debe: $dest\XA\SPN.XNF" }
    Write-Host "Copiado a $dest" -ForegroundColor Green
} else {
    Write-Host "Copia tu la carpeta 'pal-voices' a ports\ctr\gamedata\mods\ en la SD,"
    Write-Host "quedando ports\ctr\gamedata\mods\pal-voices\XA\SPN.XNF (sin doble pal-voices)."
}
Write-Host ""
Write-Host "Al lanzar el port v1.2, en ports\ctr\log.txt debe salir:"
Write-Host "  [CTR Native] XA voices: mods/pal-voices/XA/SPN (language=6)"
Read-Host "Pulsa Intro para salir"
