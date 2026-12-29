# 01. Análisis de control de acceso

**Documento completo:** [Informe_profesional_analisis_control_de_acceso.docx](Informe_profesional_analisis_control_de_acceso.docx)

## Objetivo
Examinar un registro de evento asociado a una operación identificada como `FAUX_BANK`, contrastar la evidencia con el directorio de empleados y documentar debilidades de control de acceso junto con recomendaciones de mitigación.

## Datos del evento analizado

| Campo | Valor |
|---|---|
| Tipo de evento | Información — `AdsmEmployeeService` |
| Categoría | Ninguno |
| ID del evento | `1227` |
| Fecha y hora | `10/03/2023, 8:29:57 a. m.` |
| Cuenta registrada | `legal\administrador` |
| Equipo | `Up2-NoGud` |
| Dirección IP | `152.207.255.255` |
| Descripción | `FAUX_BANK` |

## Hallazgos principales
1. **Cuenta administrativa compartida / no atribuible:** El registro usa la cuenta genérica `legal\administrador`, lo que impide identificar qué persona ejecutó la acción.
2. **Permisos potencialmente excesivos o no revocados:** En el directorio se observan usuarios temporales o contratistas con fechas de finalización anteriores mientras el campo de sistemas permanece en `Todos`.

## Recomendaciones de mitigación
- Eliminar el uso de cuentas administrativas compartidas y exigir **MFA** con cuentas individuales.
- Formalizar el ciclo de vida de las cuentas (altas, modificaciones y bajas inmediatas al terminar contratos).
- Aplicar el principio de **mínimo privilegio** y revisiones periódicas de accesos.
- Centralizar y proteger los registros de autenticación y generar alertas ante usos privilegiados inusuales.

## Alcance
El análisis se limita a la evidencia visible en las capturas proporcionadas; algunos campos del directorio aparecen truncados y no se atribuye la acción a una persona específica sin registros adicionales.
