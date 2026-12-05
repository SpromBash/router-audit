# router-audit

Skill para [Claude Code](https://claude.com/claude-code) que **audita y optimiza el wifi de tu router doméstico** (seguridad, cortes y lentitud) de forma segura:

- **Primero solo lee.** No cambia nada sin tu OK.
- **Un cambio cada vez**: qué / por qué / cómo se deshace → verificar → medir otra vez.
- **Las contraseñas no salen nunca de tus manos**: las escribes tú en el panel.
- Todo queda **documentado y reversible** (configuración original, registro de cambios, informe final).

Caso real: un wifi pasó de **31 Mb a 528 Mb** con tres ajustes (ver [`ejemplo/informe.md`](ejemplo/informe.md)).

## Instalación
```bash
git clone https://github.com/SPROMbash/router-audit ~/.claude/skills/router-audit
```
En Windows: `git clone https://github.com/SPROMbash/router-audit "$env:USERPROFILE\.claude\skills\router-audit"`

## Uso
En Claude Code, conectado al router (mejor por cable):
> Audita mi router. Es un <modelo> de <operador>. El wifi va lento y se corta.

Para que pueda leer el panel, Claude necesita un navegador que pueda controlar (por ejemplo, el servidor MCP de Chrome DevTools). Si no lo tiene, te pedirá capturas.

### Solo las medidas (sin IA)
```powershell
# Windows
.\scripts\fase0.ps1 -Salida .\auditoria-hoy -Pings 100
```
```bash
# Linux / macOS
./scripts/fase0.sh ./auditoria-hoy 100
```
Generan `00-medidas.md`: puerta de enlace, latencia y pérdida hacia el router e internet, y escaneo wifi pasivo.

## Contenido
| Ruta | Qué es |
|---|---|
| `SKILL.md` | Método, reglas de seguridad y listas de comprobación |
| `scripts/` | Fase 0 de solo lectura (PowerShell y bash) |
| `plantillas/` | Configuración original, registro de cambios e informe |
| `routers/` | Notas por modelo: rutas de menú, límites, IDs del panel |
| `ejemplo/` | Informe real anonimizado |

## Qué NO hace
No escanea otros equipos ni redes (más allá de listar redes vecinas de forma pasiva), no usa fuerza bruta, no restablece el router, no actualiza el firmware y no toca los ajustes del operador (TR-069, voz, TV) sin tu permiso explícito.

## Privacidad
Las carpetas `auditoria-*/` contienen datos de tu casa (SSID, MACs, IPs, número de serie). Están en `.gitignore`: **no las subas**.

## Contribuir
¿Tu router no está en `routers/`? Abre un PR con `routers/<fabricante>-<modelo>.md` siguiendo el de ZTE, **sin datos personales**.

## Licencia
MIT
