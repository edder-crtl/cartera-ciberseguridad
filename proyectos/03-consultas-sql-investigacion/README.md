# 03. Consultas SQL para investigación de seguridad

**Entregables:**
- [consultas_seguridad.sql](consultas_seguridad.sql) — Archivo con las 6 consultas listas para usar.
- [Aplicacion_de_filtros_SQL_informe_profesional.docx](Aplicacion_de_filtros_SQL_informe_profesional.docx) — Informe técnico completo.

## Objetivo
Aplicar filtros SQL sobre `log_in_attempts` y `employees` para investigar eventos de autenticación sospechosos y segmentar empleados según criterios operativos, manteniendo privacidad sobre resultados.

## Resumen de consultas

| # | Propósito | Operadores clave |
|---|---|---|
| 1 | Intentos fallidos después de las 18:00 | `=`, `>`, `AND` |
| 2 | Eventos del 8 y 9 de mayo de 2022 | `BETWEEN` |
| 3 | Accesos originados fuera de México (`MEX`/`MEXICO`) | `NOT LIKE`, `%` |
| 4 | Empleados de Marketing en el edificio Este | `LIKE`, `AND` |
| 5 | Empleados de Ventas o Finanzas | `=`, `OR` |
| 6 | Empleados fuera de Tecnología de la Información | `NOT LIKE`, `%` |

## Nota de privacidad
El portafolio documenta la lógica de filtrado; no incluye datos personales, credenciales ni resultados de bases de datos reales.
