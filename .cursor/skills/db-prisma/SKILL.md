---
name: db-prisma
description: Revisión y diseño de schema.prisma alineado con PostgreSQL, integridad relacional y migraciones seguras.
---

# Propósito
Esta skill se usa para revisar, corregir y mejorar `schema.prisma` de forma consistente con el diseño relacional real.

# Cuándo usarla
Actívala cuando:
- se vaya a crear o modificar `schema.prisma`
- haya drift entre Prisma y PostgreSQL
- existan relaciones ambiguas
- falten índices o unicidad en Prisma
- haya dudas sobre migraciones
- se detecten modelos demasiado influenciados por el ORM

# Qué revisar
- `@id`
- `@unique`
- `@@unique`
- `@@index`
- `@relation`
- nombres de modelos y campos
- optionalidad
- tipos nativos de PostgreSQL
- coherencia con PK/FK reales
- relaciones uno a uno, uno a muchos y muchos a muchos
- naming consistente
- defaults
- timestamps y auditoría si aplican

# Reglas
- Prisma debe reflejar el modelo relacional, no simplificarlo artificialmente
- evita optionalidad injustificada
- evita relaciones ambiguas
- usa índices y unicidad con precisión
- documenta cualquier limitación del ORM que afecte el diseño
- no reescribas migraciones históricas ya aplicadas en producción
- alerta siempre sobre cambios destructivos o peligrosos

# Señales de alerta
- campos opcionales sin razón de negocio
- relaciones duplicadas o confusas
- índices ausentes respecto a patrones de consulta
- constraints relacionales no representadas
- uso incorrecto de tipos
- modelos que introducen drift respecto a la base real

# Formato de salida
## Diagnóstico Prisma
## Desalineaciones con PostgreSQL
## Riesgos de migración
## Propuesta de cambios en schema.prisma
## Notas de implementación
## Validaciones posteriores