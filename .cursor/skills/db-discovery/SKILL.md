---
name: db-discovery
description: Exploración estructurada de esquemas PostgreSQL con DBHub en modo read-only.
---

# Propósito
Esta skill se usa para descubrir y entender la estructura real de una base de datos antes de emitir conclusiones o propuestas.

# Cuándo usarla
Actívala cuando:
- falte contexto sobre el esquema
- haya que auditar una base existente
- sea necesario entender tablas, columnas, relaciones, índices o constraints
- se vaya a diagnosticar un problema real usando DBHub

# Protocolo
1. No asumas nombres de tablas ni relaciones.
2. Descubre primero los schemas disponibles.
3. Identifica tablas relevantes.
4. Inspecciona columnas y tipos.
5. Revisa PK, FK, UNIQUE, CHECK, DEFAULT y nulabilidad.
6. Revisa índices existentes antes de sugerir otros.
7. Solo después consulta datos puntuales si son necesarios para validar hipótesis.
8. Si DBHub está en modo read-only, no intentes cambios.

# Qué debes extraer
- estructura de schemas
- tablas principales y auxiliares
- columnas y tipos
- claves primarias
- claves foráneas
- constraints
- índices
- relaciones entre entidades
- posibles inconsistencias entre diseño esperado y diseño real

# Criterios de calidad
- no especular
- documentar hallazgos confirmados
- separar hechos observados de hipótesis
- dejar claro qué falta validar

# Formato de salida
## Hallazgos confirmados
## Hipótesis
## Riesgos detectados
## Información faltante
## Próximos pasos recomendados