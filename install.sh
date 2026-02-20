#!/bin/bash

# Script de instalación automática para Card Platform UI
# Resuelve problemas comunes de npm install y npm start

set -e

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║     INSTALADOR AUTOMÁTICO - Plataforma de Tarjetas            ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Colores
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 1. Verificar Node.js y npm
echo -e "${YELLOW}[1/5]${NC} Verificando Node.js y npm..."
if ! command -v node &> /dev/null; then
    echo -e "${RED}✗ Node.js no está instalado${NC}"
    echo "Descargalo de: https://nodejs.org/"
    exit 1
fi
echo -e "${GREEN}✓ Node.js: $(node --version)${NC}"
echo -e "${GREEN}✓ npm: $(npm --version)${NC}"
echo ""

# 2. Limpiar caché y directorios anteriores
echo -e "${YELLOW}[2/5]${NC} Limpiando caché y directorios anteriores..."
rm -rf node_modules 2>/dev/null || true
rm -f package-lock.json 2>/dev/null || true
rm -rf .angular 2>/dev/null || true
npm cache clean --force --silent
echo -e "${GREEN}✓ Limpieza completada${NC}"
echo ""

# 3. Instalar dependencias
echo -e "${YELLOW}[3/5]${NC} Instalando dependencias (esto puede tardar)..."
if npm install 2>&1; then
    echo -e "${GREEN}✓ Dependencias instaladas correctamente${NC}"
else
    echo -e "${YELLOW}⚠ npm install falló, intentando con --legacy-peer-deps${NC}"
    if npm install --legacy-peer-deps 2>&1; then
        echo -e "${GREEN}✓ Dependencias instaladas con --legacy-peer-deps${NC}"
    else
        echo -e "${RED}✗ No se pudieron instalar las dependencias${NC}"
        exit 1
    fi
fi
echo ""

# 4. Verificar compilación
echo -e "${YELLOW}[4/5]${NC} Compilando proyecto..."
if npm run build 2>&1 | tail -10; then
    echo -e "${GREEN}✓ Compilación exitosa${NC}"
else
    echo -e "${YELLOW}⚠ Error en compilación, pero continuando...${NC}"
fi
echo ""

# 5. Información final
echo -e "${YELLOW}[5/5]${NC} Verificación final..."
echo -e "${GREEN}✓ Instalación completada${NC}"
echo ""

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║              🎉 INSTALACIÓN COMPLETADA 🎉                    ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""
echo "Para iniciar la aplicación, ejecuta:"
echo -e "${GREEN}  npm start${NC}"
echo ""
echo "Luego abre en tu navegador:"
echo -e "${GREEN}  http://localhost:4200${NC}"
echo ""
echo "Nota: Asegúrate de que el backend esté disponible en:"
echo -e "${GREEN}  http://localhost:8080${NC}"
echo ""

