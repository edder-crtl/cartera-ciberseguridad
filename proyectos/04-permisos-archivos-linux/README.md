# 04. Gestión de permisos de archivos y directorios en Linux

**Entregables:**
- [aplicar_permisos.sh](aplicar_permisos.sh) — Script de referencia con los comandos `ls` y `chmod`.
- [Informe_profesional_permisos_Linux.docx](Informe_profesional_permisos_Linux.docx) — Informe técnico completo.

## Objetivo
Aplicar el principio de **mínimo privilegio** sobre `/home/researcher2/projects` inspeccionando permisos (incluidos archivos ocultos) y corrigiendo asignaciones excesivas con `chmod`.

## Cambios aplicados

| Elemento | Permisos iniciales | Acción | Resultado esperado |
|---|---|---|---|
| `project_k.txt` | `-rw-rw-rw-` (`666`) | `chmod 644` | `-rw-r--r--` |
| `project_m.txt` | `-rw-r-----` (`640`) | Sin cambio (ya cumplía) | `-rw-r-----` |
| `project_r.txt` | `-rw-rw-r--` (`664`) | `chmod 644` | `-rw-r--r--` |
| `project_t.txt` | `-rw-rw-r--` (`664`) | `chmod 644` | `-rw-r--r--` |
| `.project_x.txt` | `-rw--w----` (`620`) | `chmod 440` | `-r--r-----` |
| `drafts/` | `drwx--x---` (`710`) | `chmod 700` | `drwx------` |
