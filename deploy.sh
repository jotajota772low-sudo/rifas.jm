#!/bin/bash

# Script de despliegue rápido para JMRIFA en Netlify
# Ejecutar: chmod +x deploy.sh && ./deploy.sh

echo "🚀 Iniciando despliegue de JMRIFA..."

# Verificar que estamos en el directorio correcto
if [ ! -f "package.json" ]; then
    echo "❌ Error: No se encontró package.json. Ejecuta este script desde la raíz del proyecto."
    exit 1
fi

# Verificar que el build funciona
echo "🔨 Verificando build..."
npm run build

if [ $? -eq 0 ]; then
    echo "✅ Build exitoso!"
else
    echo "❌ Error en el build. Revisa los errores arriba."
    exit 1
fi

# Verificar archivos de configuración de Netlify
echo "📋 Verificando configuración de Netlify..."

if [ -f "netlify.toml" ]; then
    echo "✅ netlify.toml encontrado"
else
    echo "❌ netlify.toml no encontrado"
    exit 1
fi

if [ -f "public/_redirects" ]; then
    echo "✅ _redirects encontrado"
else
    echo "❌ _redirects no encontrado"
    exit 1
fi

if [ -f "netlify.env" ]; then
    echo "✅ Variables de entorno encontradas"
else
    echo "❌ Variables de entorno no encontradas"
    exit 1
fi

echo ""
echo "🎉 ¡JMRIFA está listo para Netlify!"
echo ""
echo "📋 Próximos pasos:"
echo "1. Sube el código a GitHub:"
echo "   git init"
echo "   git add ."
echo "   git commit -m 'JMRIFA - Sistema de Rifas Completo'"
echo "   git branch -M main"
echo "   git remote add origin https://github.com/tu-usuario/jmrifa.git"
echo "   git push -u origin main"
echo ""
echo "2. Ve a netlify.com y conecta tu repositorio"
echo ""
echo "3. Configura las variables de entorno desde netlify.env"
echo ""
echo "4. ¡Tu aplicación estará lista en producción!"
echo ""
echo "📞 Contacto: +58 424 237 9561"
echo "📧 Email: jmcreaciones722@gmail.com"
echo "🏢 Empresa: JMrifas"
