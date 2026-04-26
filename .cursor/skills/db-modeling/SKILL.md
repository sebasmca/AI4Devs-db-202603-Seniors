---
name: db-modeling
description: Evaluación y diseño de modelos relacionales con foco en normalización, integridad y mantenibilidad.
---

# Propósito
Esta skill se usa para diseñar, revisar o refactorizar modelos relacionales de alta calidad.

# Cuándo usarla
Actívala cuando:
- haya que diseñar tablas nuevas
- se revise un modelo existente
- existan dudas sobre normalización
- aparezcan redundancias, ambigüedades o problemas semánticos
- haya que mejorar integridad o claridad del esquema

# Marco de análisis
Evalúa siempre:
- entidades y límites del dominio
- atomicidad de atributos
- dependencias funcionales
- 1FN, 2FN, 3FN y FNBC
- redundancias evitables
- tablas puente
- claves candidatas
- natural keys vs surrogate keys
- nulabilidad justificada
- uso de catálogos y enumeraciones
- consistencia semántica
- naming conventions
- tipos de datos apropiados

# Reglas
- prioriza integridad y claridad del modelo
- no sacrifiques calidad relacional por comodidad del ORM
- no aceptes optionalidad sin justificación de negocio
- documenta cuándo una desnormalización sería una excepción razonable
- verifica siempre impacto sobre integridad y mantenibilidad

# Señales de alerta
- columnas multiuso o ambiguas
- atributos no atómicos
- duplicación de datos
- relaciones implícitas no declaradas
- tablas que mezclan responsabilidades
- uso excesivo de nullable
- dependencia transitiva o parcial no resuelta
- catálogos mal definidos
- uso incorrecto de enums frente a tablas lookup

# Formato de salida
## Diagnóstico de modelado
## Problemas detectados
## Normalización evaluada
## Riesgos de integridad y mantenimiento
## Propuesta de rediseño
## SQL sugerido
## Impacto y trade-offs