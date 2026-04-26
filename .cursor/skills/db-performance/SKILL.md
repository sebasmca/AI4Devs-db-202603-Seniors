---
name: db-performance
description: Análisis de rendimiento, consultas e índices en PostgreSQL con foco en selectividad, cardinalidad y costo real.
---

# Propósito
Esta skill se usa para detectar cuellos de botella y proponer optimizaciones de rendimiento realistas y justificadas.

# Cuándo usarla
Actívala cuando:
- existan consultas lentas
- haya problemas de escalabilidad
- se necesite diseñar índices
- se revise uso de JOIN, ORDER BY, GROUP BY o filtros frecuentes
- se detecten anti-patterns del ORM
- haya síntomas de scans innecesarios o sorting costoso

# Reglas principales
- no propongas índices por intuición
- no confundas síntomas con causa raíz
- si el problema es de modelado o consulta, no lo tapes solo con índices
- considera siempre el costo en escrituras, mantenimiento y almacenamiento
- evita índices redundantes o solapados

# Qué analizar
- patrón de consulta
- tablas involucradas
- filtros WHERE
- JOIN
- ORDER BY
- GROUP BY
- paginación
- selectividad
- cardinalidad
- distribución de datos
- tamaño de tabla
- estadísticas disponibles
- write amplification
- redundancia de índices
- necesidad de índices simples, compuestos, parciales o funcionales

# Tipos de decisiones esperadas
- mantener sin índice
- crear índice simple
- crear índice compuesto
- crear índice parcial
- crear índice funcional
- eliminar índice redundante
- refactorizar consulta
- revisar estrategia de acceso desde Prisma

# Formato obligatorio al proponer índices
- Consulta/patrón beneficiado:
- Problema actual:
- Índice propuesto:
- Tipo:
- Motivo:
- Trade-offs:
- Riesgo:
- Validación:

# Criterios de calidad
- justificar orden de columnas en índices compuestos
- explicar por qué un índice ayudaría o no
- mencionar impacto sobre INSERT/UPDATE/DELETE
- tener en cuenta estadísticas y distribución de datos
- proponer validación posterior

# Formato de salida
## Diagnóstico de rendimiento
## Cuellos de botella probables
## Índices recomendados
## Índices redundantes o cuestionables
## Consultas o patrones a refactorizar
## SQL sugerido
## Plan de validación