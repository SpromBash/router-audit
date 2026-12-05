# Informe de auditoría wifi: ZTE H3600 V9, Digi (ejemplo anonimizado)
> Caso real con los datos personales eliminados (nombres de red, MACs, número de serie, nombres de dispositivos).

## Resumen
1. Causa principal de la lentitud: los dos SSID estaban ocultos y el móvil no veía el 5 GHz, así que todo iba por 2,4 GHz (31 Mb a 2 m).
2. Causa probable de los cortes: el 5 GHz estaba en el canal 52 (DFS), donde un radar obliga al router a callarse y cambiar de canal. Se fijó en el canal 36.
3. Resultado: **528 Mb a 2 m** (antes 31) y **193 Mb en la habitación más lejana**. Por cable, 745 Mb.
4. Seguridad: ya estaba bien (WPA3-SAE, cortafuegos Alto, UPnP/DMZ/puertos apagados, CGNAT).
5. Cinco cambios, todos reversibles. Sin restablecer ni tocar el firmware.

## Medidas antes y después
| Lugar | Antes | Después |
|---|---|---|
| Móvil a 2 m del router | 31,5 Mb (2,4 GHz; el 5 GHz no se veía) | **528,6 Mb** (5 GHz, canal 36) |
| Habitación más lejana, tras varios muros | no medible en 5 GHz | **192,9 Mb** (5 GHz) |
| Cable: ping al router / internet | 0 % de pérdida, 0 ms / 25 ms | igual |
| Cable: velocidad (speedtest.net) | 745 bajada / 776 subida | igual |

## Hallazgos de seguridad
| Hallazgo | Gravedad | Estado |
|---|---|---|
| WPA3-SAE (AES) en las dos bandas | ok | Se mantiene |
| SSID ocultos (no protegen, dan problemas) | baja / alta para el rendimiento | Corregido |
| Contraseña del panel cambiada | ok | — |
| UPnP, DMZ, puertos, FTP, Samba | ok | Apagados |
| Exposición WAN | ok | CGNAT |
| WPS, firmware, administración remota | ? | No visibles con la cuenta `user` |
| Aparato sin nombre con MAC privada | baja | Se cambió la clave wifi para expulsar a todos |

## Cambios hechos
| # | Cambio | Cómo revertirlo |
|---|---|---|
| 1 | Canal 5 GHz: Auto (52, DFS) → 36 | Canal = Auto |
| 2 | SSID de 5 GHz visible | Ocultar SSID = Activado |
| 3 | SSID de 2,4 GHz visible | Ocultar SSID = Activado |
| 4 | Clave wifi nueva (la escribió el usuario) | Volver a cambiarla |
| 5 | Canal 2,4 GHz: Auto (había saltado al 8) → 1 | Canal = Auto |

## Límites del router del operador
- La cuenta `user` no da acceso a WPS, firmware, copia de configuración, registros ni administración remota.
- 5 GHz: 80 MHz como máximo, canales hasta el 112.

## Hardware
- No hace falta comprar nada: 193 Mb en la habitación más lejana es suficiente.
