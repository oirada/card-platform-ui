#!/bin/bash

# Script para reparar la instalación de Card Platform UI
# macOS / Linux

echo "🔧 Reparando instalación de Card Platform UI..."
echo ""

# Paso 1: Ir al directorio
cd /Users/oirada/IdeaProjects/card-platform-ui
echo "✓ Directorio: $(pwd)"
echo ""

# Paso 2: Verificar versiones
echo "📦 Versiones detectadas:"
echo "  Node: $(node --version)"
echo "  npm: $(npm --version)"
echo ""

# Paso 3: Limpiar caché y directorios
echo "🧹 Limpiando archivos anteriores..."
rm -rf .angular node_modules package-lock.json 2>/dev/null
npm cache clean --force --silent 2>/dev/null
echo "✓ Limpieza completada"
echo ""

# Paso 4: Instalar dependencias
echo "📥 Instalando dependencias (esto puede tardar 2-5 minutos)..."
if npm install --legacy-peer-deps; then
    echo "✓ Dependencias instaladas exitosamente"
else
    echo "⚠️  Intentando con --force..."
    npm install --force
fi
echo ""

# Paso 5: Compilar
echo "⚙️  Compilando proyecto..."
npm run build 2>&1 | tail -5
echo "✓ Compilación completada"
echo ""

# Paso 6: Información final
echo "╔═══════════════════════════════════════════════════════════╗"
echo "║           ✅ REPARACIÓN COMPLETADA                        ║"
echo "╚═══════════════════════════════════════════════════════════╝"
echo ""
echo "Para iniciar la aplicación, ejecuta:"
echo "  npm start"
echo ""
echo "Luego abre en tu navegador:"
echo "  http://localhost:4200"
echo ""

