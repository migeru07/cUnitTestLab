#!/usr/bin/env bash

# Detiene el script si un comando falla
set -eo pipefail

# Colores para la consola
GREEN='\033[0;32m'
RED='\033[0;31m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

log_info() { echo -e "${BLUE}[INFO] $(date +'%H:%M:%S') - $1${NC}"; }
log_success() { echo -e "${GREEN}[OK] $(date +'%H:%M:%S') - $1${NC}"; }
log_error() { echo -e "${RED}[ERROR] $(date +'%H:%M:%S') - $1${NC}"; }

# Trampa de errores
trap 'log_error "El flujo falló catastróficamente. Revisa los logs de arriba."; exit 1' ERR

# Forzar a que el script corra parado en su propia carpeta
cd "$(dirname "$0")"

echo -e "${YELLOW}===============================================${NC}"
echo -e "${YELLOW}   INICIANDO FLUJO CI/CD MANUAL ADAPTADO       ${NC}"
echo -e "${YELLOW}===============================================${NC}"

# Paso 1: Restaurar dependencias de ambos proyectos de forma global
log_info "Paso 1: Restaurar dependencias..."
dotnet restore MyApp.Api/
dotnet restore MyApp.Api.Tests/
log_success "Dependencias restauradas."

# Paso 2: Compilar ambos proyectos 
log_info "Paso 2: Compilando proyectos..."
dotnet build MyApp.Api/ --configuration Debug --no-restore
dotnet build MyApp.Api.Tests/ --configuration Debug --no-restore
log_success "Compilación exitosa."

# Paso 3: Ejecutar pruebas apuntando a la ruta exacta
log_info "Paso 3: Ejecutando pruebas unitarias..."
dotnet test MyApp.Api.Tests/MyApp.Api.Tests.csproj --configuration Debug --no-build
log_success "¡Todas las pruebas pasaron con éxito!"

# FLUJO CD
# Paso 4: Publicar el artefacto listo para producción
log_info "Paso 4: Publicando aplicación API..."
dotnet publish MyApp.Api/ --configuration Release --output ./publish --no-restore
log_success "Artefactos generados con éxito en la carpeta ./dist"

echo -e "${GREEN}===============================================${NC}"
echo -e "${GREEN}   ¡FLUJO COMPLETADO CON ÉXITO!                ${NC}"
echo -e "${GREEN}===============================================${NC}"
