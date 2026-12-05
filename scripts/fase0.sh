#!/usr/bin/env bash
# Fase 0 de router-audit (Linux/macOS): medidas de referencia de SOLO LECTURA.
# Uso: ./fase0.sh [carpeta_salida] [pings] [destino_internet]
set -euo pipefail
SALIDA="${1:-./auditoria-$(date +%Y%m%d)}"
PINGS="${2:-100}"
NET="${3:-1.1.1.1}"
mkdir -p "$SALIDA"

if [[ "$(uname)" == "Darwin" ]]; then
  GW="$(route -n get default 2>/dev/null | awk '/gateway/{print $2; exit}')"
else
  GW="$(ip route 2>/dev/null | awk '/^default/{print $3; exit}')"
fi
[[ -n "${GW:-}" ]] || { echo "No hay puerta de enlace: ¿hay conexión a la red?" >&2; exit 1; }

resumen() { ping -c "$PINGS" "$1" 2>/dev/null | tail -n 2 | tr '\n' ' '; }
echo "Ping a la puerta de enlace $GW ($PINGS paquetes)..."; P_GW="$(resumen "$GW")"
echo "Ping a internet $NET ($PINGS paquetes)...";           P_NET="$(resumen "$NET")"

if command -v nmcli >/dev/null; then
  SCAN="$(nmcli -f SSID,BSSID,CHAN,FREQ,SIGNAL,SECURITY dev wifi list 2>/dev/null || true)"
elif [[ "$(uname)" == "Darwin" ]]; then
  SCAN="$(system_profiler SPAirPortDataType 2>/dev/null | sed -n '/Other Local Wi-Fi Networks/,$p' || true)"
else
  SCAN="(sin nmcli: escaneo wifi no disponible)"
fi

ARCHIVO="$SALIDA/00-medidas.md"
cat > "$ARCHIVO" <<EOF
# Fase 0: medidas de referencia ($(date '+%Y-%m-%d %H:%M'))

## Este equipo
- Puerta de enlace: $GW
- Ping al router: $P_GW
- Ping a internet ($NET): $P_NET
- Velocidad (speedtest.net): bajada ___ / subida ___ / ping ___

## Medidas con el móvil por wifi
| Lugar | Distancia | Red / banda | Bajada | Subida | Ping | ¿Cortes? |
|---|---|---|---|---|---|---|
| Habitación del router | ~2 m | | | | | |
| Habitación más lejana | | | | | | |

## Redes vecinas (escaneo pasivo)
\`\`\`
$SCAN
\`\`\`
EOF
echo "Listo: $ARCHIVO"
