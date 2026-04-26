# Sesión: Modelos de datos LTI: Cursor + DBHub (mcp)

## Prompt 1

Transforma el archivo @prompts/erd.md a un script SQL y guardalo en la misma ruta.

## Prompt 2

Analiza @backend/prisma/schema.prisma y el script @prompts/erd.sql adjunto para extender el modelo actual sin destruir datos existentes.

Propón los modelos Prisma para Company, Employee, Position, InterviewFlow, InterviewStep, InterviewType, Candidate, Application e Interview, manteniendo coherencia con el esquema actual.

Incluye:
- propuesta de diseño
- bloque de `schema.prisma`
- índices y unicidad recomendados
- estrategia de migración no destructiva
- supuestos o ambigüedades detectadas

## Prompt 3

Partiendo del análisis realizado anteriormente, procede a sustituir @backend/prisma/schema.prisma  y generar la migración concreta siguiendo la estrategia de migración no destructiva propuesta:

 - No ejecutar prompts/erd.sql tal cual sobre la misma base que usa Prisma
 - Sustituir o fusionar schema.prisma con el bloque anterior (solo añadir modelos y el campo applications en Candidate; no tocar columnas existentes de Candidate si no es imprescindible).
 - Generar migración: npx prisma migrate dev --name add_recruitment_domain. Prisma solo debe emitir CREATE TABLE para las tablas nuevas y ALTER TABLE ... ADD CONSTRAINT para FKs nuevas; no DROP de Candidate/Education/etc.
 - Creación ordenada según dependencias (Company → InterviewFlow / InterviewType → Employee → InterviewStep → Position → Application → Interview).
 - Datos: tablas nuevas vacías; filas actuales de Candidate (y relacionadas) intactas. Las nuevas relaciones son opcionales hasta que insertes Application/Interview.

## Prompt 4

Usa el MCP DBHub para inspeccionar la base de datos PostgreSQL local.
Verifica que las tablas nuevas existen, que las claves foráneas están creadas y que hay índices sobre las foreign keys y campos de búsqueda principales.
Devuelve un resumen de inconsistencias si las hay.

## Prompt 5

Usa la la skill de db-verification para audita los índices del esquema actual (tablas nuevas + legacy).
Detecta carencias, redundancias y oportunidades de mejora.

No asumas datos ficticios: usa introspección real si es posible.

Devuelve:
- problemas detectados
- recomendaciones priorizadas
- SQL sugerido
- cambios en Prisma (si aplica)

## Prompt 6

Añade un candidato a la base de datos usando @post-candidate-body.json  y DBHub MCP

## Prompt 7

Audita la seguridad de la base de datos usando la skill db-security

## Prompt 8

De los resultados de la auditoría, de momento sólo implementaremos logging mínimo de seguridad: conexiones/desconexiones y consultas lentas.
