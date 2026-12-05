# ZTE ZXHN H3600 V9 (Digi España)
Verificado con el firmware V9.0.0P12_DIGI y la cuenta `user` (2026-12).

## Acceso
- Panel: http://192.168.1.1. La sesión caduca a los **5 min** de inactividad (Gestión y diagnóstico > Tiempo de espera inactivo; ajustable de 1 a 30).
- La cuenta `user` **no ve**: WPS, actualización de firmware, copia o exportación de la configuración, registros, administración remota, telnet/SSH, TR-069. Anótalos como «no visibles / no modificables».

## Rutas de menú
| Qué | Ruta |
|---|---|
| Estado wifi (canal en uso por banda, SSID, cifrado, clientes) | Red local > Estado |
| Radios, canal, modo, ancho de canal, potencia | Red local > WLAN > WLAN básica > Configuración global de WLAN > 2.4GHz / 5GHz |
| SSID, ocultar, cifrado, clave | Red local > WLAN > WLAN básica > Configuración SSID WLAN > SSIDn |
| Filtrado MAC | Red local > WLAN > WLAN avanzada |
| Band steering | Red local > WLAN > WLAN Band Steering |
| Redes vecinas | Red local > WLAN > Radar WLAN |
| DHCP | Red local > LAN > IPv4 |
| UPnP / FTP / DMS / Samba | Red local > (cada uno) |
| WAN, IP, DNS | Internet > Estado > Ethernet |
| Cortafuegos / DMZ / puertos / filtros | Internet > Seguridad |
| Modelo y firmware | Gestión y diagnóstico > Estado |

## Detalles técnicos útiles (automatización del navegador)
- Los menús son `<p>` con `id`: `localnet`, `localNetStatus`, `wlanConfig`, `wlanBasic`, `wlanAdvanced`, `wlanbandsteer`, `wifiRadar`, `lanConfig`, `upnp`, `internet`, `internetStatus`, `security`, `mgrAndDiag`, `statusMgr`, `accountMgr`, `devMgr`.
- Las secciones se pliegan con su `<h1>`: hay que desplegarlas antes de leer.
- SSID: el índice va de 0 a 7 (SSID1-4 = 2,4 GHz → 0-3; SSID5-8 = 5 GHz → 4-7). Ocultar: `ESSIDHideEnable0:<i>` (sí) / `ESSIDHideEnable1:<i>` (no). Aplicar: `Btn_apply_WLANSSIDConf:<i>`.
- Banda (0 = 2,4 GHz, 1 = 5 GHz): `UI_Channel:<b>`, `UI_Standard:<b>`, `UI_BandWidth:<b>`, `TxPower:<b>`. Aplicar: `Btn_apply_WlanBasicAdConf:<b>`.
- Los campos de clave aparecen enmascarados en el árbol de accesibilidad. Aun así, usa capturas en esas pantallas y no leas nunca su valor.

## Límites y comportamientos
- 2,4 GHz: canales 1-13, 20/40 MHz. 5 GHz: canales 36-64 y 100-112, hasta **80 MHz** (no 160).
- En automático, el 5 GHz puede quedarse en un canal DFS (52-64, 100-112) → cortes por radar. Fijar 36-48.
- Al aplicar cambios en un SSID, la radio se reinicia y **el canal automático puede cambiar** (visto: el 2,4 GHz pasó del 1 al 8). Mejor fijar los canales.
- WAN por PPPoE con IP de CGNAT (100.64/10) y una conexión de VoIP aparte: no la toques.
- Ofrece WPA3-SAE, WPA2/WPA3 (transición), WPA2-AES y WPA/WPA2-TKIP (no usar).
