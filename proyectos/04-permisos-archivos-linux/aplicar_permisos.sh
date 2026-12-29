#!/usr/bin/env bash
# Referencia de comandos para aplicar mínimo privilegio en /home/researcher2/projects
# Autor: Edder Alexander Robayo Castillo

set -euo pipefail

cd /home/researcher2/projects

# 1. Inspección inicial (incluye archivos ocultos)
ls -la

# 2. Retirar permisos de escritura a grupo y otros en archivos del proyecto
chmod 644 project_k.txt project_r.txt project_t.txt

# 3. Configurar archivo oculto .project_x.txt (solo lectura para propietario y grupo)
chmod 440 .project_x.txt

# 4. Restringir directorio drafts únicamente al propietario
chmod 700 drafts

# 5. Verificación final
ls -l project_k.txt project_m.txt project_r.txt project_t.txt
ls -la .project_x.txt
ls -ld drafts
