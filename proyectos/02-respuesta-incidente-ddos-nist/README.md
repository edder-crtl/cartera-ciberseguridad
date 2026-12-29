# 02. Plan de respuesta a incidente DDoS (NIST CSF)

**Documento completo:** [plan_respuesta_incidente_ddos_nist.pdf](plan_respuesta_incidente_ddos_nist.pdf)

## Resumen del incidente
Una organización multimedia sufrió un ataque distribuido de denegación de servicio (**DDoS**) por inundación **ICMP (pings)** durante aproximadamente dos horas. La ausencia de reglas de filtrado ICMP en el firewall saturó la red interna e impidió el acceso legítimo a los recursos.

## Plan de acción organizado según NIST CSF
- **Identificar:** Inventario actualizado de activos de red, auditorías de topología y reglas de firewall, clasificación de criticidad y revisión de accesos administrativos.
- **Proteger:** Política de denegación predeterminada en firewall, límites de tasa para ICMP, filtros *antispoofing*, coordinación de mitigación DDoS con el proveedor de Internet, segmentación y control de cambios.
- **Detectar:** Monitoreo continuo de tráfico/ancho de banda/latencia/CPU, alertas sobre línea base normal, IDS/IPS y correlación centralizada en SIEM.
- **Responder:** Activación formal del incidente, contención mediante límites de tasa y filtros ICMP, priorización de servicios críticos, preservación de evidencias y comunicación a dirección y equipos técnicos.
- **Recuperar:** Restauración gradual iniciando por servicios críticos, verificación de configuraciones aprobadas e integridad, monitoreo reforzado posterior y pruebas periódicas de recuperación.

## Aprendizaje clave
La mitigación no requiere necesariamente bloquear todo el tráfico ICMP: resulta preferible aplicar reglas específicas, limitación de tasa, validación de origen y monitoreo continuo para conservar el tráfico legítimo.
