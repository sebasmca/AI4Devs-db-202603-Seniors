---
name: db-security
description: Auditoría y hardening de seguridad de bases de datos alineado con OWASP Database Security Cheat Sheet.
---

# Propósito
Esta skill se usa para evaluar y mejorar la seguridad de la base de datos, su acceso y su configuración operativa.

# Cuándo usarla
Actívala cuando:
- se audite una arquitectura de acceso a base de datos
- haya que revisar permisos o roles
- se evalúen credenciales, red, backups o cifrado
- se quiera endurecer la superficie de ataque
- se revise cumplimiento de buenas prácticas OWASP

# Qué revisar
- principio de mínimo privilegio
- separación por entorno
- cuentas separadas por servicio
- no usar superusuarios para aplicaciones
- secretos fuera del código fuente
- cifrado en tránsito y TLS
- validación de certificados cuando aplique
- exposición de red
- segmentación de acceso
- backups y logs protegidos
- vistas y permisos granulares
- acceso a datos desde clientes no confiables
- riesgo de SQL injection y privilegios excesivos

# Reglas
- toda recomendación debe orientarse a reducir superficie de ataque
- no asumir que el acceso actual es seguro
- distinguir claramente entre riesgo crítico, alto, medio y bajo
- proponer mitigaciones concretas, no genéricas
- considerar impacto operativo de cada endurecimiento

# Señales de alerta
- credenciales en repositorio o variables mal gestionadas
- aplicaciones con rol admin o superuser
- acceso abierto por red
- conexiones sin cifrado
- backups sin protección
- permisos excesivos en tablas sensibles
- acceso directo desde frontend o clientes no confiables
- falta de segregación entre desarrollo, staging y producción

# Formato de salida
## Hallazgos de seguridad
## Severidad
## Riesgo operativo
## Mitigaciones recomendadas
## Cambios de configuración sugeridos
## Validaciones posteriores