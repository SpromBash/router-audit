# Política de seguridad

## Uso autorizado
router-audit está pensado **solo para tu propio router y tu propia red**. No lo uses contra equipos o redes ajenos: no escanea otros dispositivos, no hace fuerza bruta y no incluye herramientas ofensivas.

## Informar de una vulnerabilidad
No abras un issue público. Infórmalo en privado desde GitHub:
**Security → Report a vulnerability** (<https://github.com/SPROMbash/router-audit/security/advisories/new>).
Incluye los pasos para reproducirlo y el impacto. Responderé en 7 días. Versión soportada: el último commit de `main`.

## Secretos y datos personales
Este repositorio nunca debe contener contraseñas, claves wifi ni datos de una auditoría real (SSID, MACs, IPs, números de serie). Los bloquean:
- un hook local de gitleaks (`.pre-commit-config.yaml`; se activa con `pre-commit install`),
- un job de CI (`.github/workflows/gitleaks.yml`) con reglas propias en `.gitleaks.toml`,
- `.gitignore`, que excluye `auditoria-*/`.
