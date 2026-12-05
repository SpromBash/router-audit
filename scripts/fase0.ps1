<#
.SYNOPSIS
  Fase 0 de router-audit (Windows): medidas de referencia de SOLO LECTURA.
.DESCRIPTION
  Detecta la puerta de enlace, hace ping al router y a internet y escanea las redes wifi de forma pasiva.
  No cambia nada en el equipo ni en el router. Escribe 00-medidas.md en la carpeta de salida.
.EXAMPLE
  .\fase0.ps1 -Salida ..\auditoria-20261205 -Pings 100
#>
param(
  [string]$Salida = ".\auditoria-$(Get-Date -Format yyyyMMdd)",
  [int]$Pings = 100,
  [string]$Internet = '1.1.1.1'
)
$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Force $Salida | Out-Null

function Measure-Ping([string]$Destino, [int]$N) {
  $res = Test-Connection -ComputerName $Destino -Count $N -ErrorAction SilentlyContinue
  $lat = foreach ($r in $res) {
    if ($r.PSObject.Properties['Latency']) { if ("$($r.Status)" -eq 'Success') { [double]$r.Latency } }  # PowerShell 7
    elseif ($r.StatusCode -eq 0) { [double]$r.ResponseTime }                                              # PowerShell 5.1
  }
  $ok = @($lat).Count
  $perd = [math]::Round(100 * ($N - $ok) / $N, 1)
  if ($ok -gt 0) {
    $m = $lat | Measure-Object -Minimum -Maximum -Average
    return "$perd % de pérdida ($ok/$N), mín. $($m.Minimum) / media $([math]::Round($m.Average,1)) / máx. $($m.Maximum) ms"
  }
  return "100 % de pérdida (0/$N)"
}

$cfg = Get-NetIPConfiguration | Where-Object { $_.IPv4DefaultGateway -and $_.NetAdapter.Status -eq 'Up' } | Select-Object -First 1
if (-not $cfg) { throw 'No hay puerta de enlace IPv4: ¿hay conexión a la red?' }
$gw = $cfg.IPv4DefaultGateway.NextHop
$ad = Get-NetAdapter -InterfaceIndex $cfg.InterfaceIndex

Write-Host "Ping a la puerta de enlace $gw ($Pings paquetes)..."
$pGw = Measure-Ping $gw $Pings
Write-Host "Ping a internet $Internet ($Pings paquetes)..."
$pNet = Measure-Ping $Internet $Pings

$wifi = (netsh wlan show interfaces) -join "`n"
$scan = (netsh wlan show networks mode=bssid) -join "`n"

$md = @"
# Fase 0: medidas de referencia ($(Get-Date -Format 'yyyy-MM-dd HH:mm'))

## Este equipo
- Interfaz en uso: $($ad.Name) ($($ad.InterfaceDescription)), enlace $($ad.LinkSpeed)
- IP: $($cfg.IPv4Address.IPAddress) / puerta de enlace: $gw
- DNS: $($cfg.DNSServer.ServerAddresses -join ', ')
- Ping al router: $pGw
- Ping a internet ($Internet): $pNet
- Velocidad (speedtest.net): bajada ___ / subida ___ / ping ___

## Medidas con el móvil por wifi
| Lugar | Distancia | Red / banda | Bajada | Subida | Ping | ¿Cortes? |
|---|---|---|---|---|---|---|
| Habitación del router | ~2 m | | | | | |
| Habitación más lejana | | | | | | |

## Interfaz wifi de este equipo
``````
$wifi
``````

## Redes vecinas (escaneo pasivo)
``````
$scan
``````
"@
$archivo = Join-Path $Salida '00-medidas.md'
$md | Set-Content -Path $archivo -Encoding utf8
Write-Host "Listo: $archivo"
