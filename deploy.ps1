# Script de despliegue rápido para JMRIFA en Netlify (PowerShell)
# Ejecutar: .\deploy.ps1

Write-Host "🚀 Iniciando despliegue de JMRIFA..." -ForegroundColor Green

# Verificar que estamos en el directorio correcto
if (-not (Test-Path "package.json")) {
    Write-Host "❌ Error: No se encontró package.json. Ejecuta este script desde la raíz del proyecto." -ForegroundColor Red
    exit 1
}

# Verificar que el build funciona
Write-Host "🔨 Verificando build..." -ForegroundColor Yellow
npm run build

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Build exitoso!" -ForegroundColor Green
} else {
    Write-Host "❌ Error en el build. Revisa los errores arriba." -ForegroundColor Red
    exit 1
}

# Verificar archivos de configuración de Netlify
Write-Host "📋 Verificando configuración de Netlify..." -ForegroundColor Yellow

if (Test-Path "netlify.toml") {
    Write-Host "✅ netlify.toml encontrado" -ForegroundColor Green
} else {
    Write-Host "❌ netlify.toml no encontrado" -ForegroundColor Red
    exit 1
}

if (Test-Path "public/_redirects") {
    Write-Host "✅ _redirects encontrado" -ForegroundColor Green
} else {
    Write-Host "❌ _redirects no encontrado" -ForegroundColor Red
    exit 1
}

if (Test-Path "netlify.env") {
    Write-Host "✅ Variables de entorno encontradas" -ForegroundColor Green
} else {
    Write-Host "❌ Variables de entorno no encontradas" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "🎉 ¡JMRIFA está listo para Netlify!" -ForegroundColor Green
Write-Host ""
Write-Host "📋 Próximos pasos:" -ForegroundColor Cyan
Write-Host "1. Sube el código a GitHub:"
Write-Host "   git init"
Write-Host "   git add ."
Write-Host "   git commit -m 'JMRIFA - Sistema de Rifas Completo'"
Write-Host "   git branch -M main"
Write-Host "   git remote add origin https://github.com/tu-usuario/jmrifa.git"
Write-Host "   git push -u origin main"
Write-Host ""
Write-Host "2. Ve a netlify.com y conecta tu repositorio"
Write-Host ""
Write-Host "3. Configura las variables de entorno desde netlify.env"
Write-Host ""
Write-Host "4. ¡Tu aplicación estará lista en producción!"
Write-Host ""
Write-Host "📞 Contacto: +58 424 237 9561" -ForegroundColor Magenta
Write-Host "📧 Email: jmcreaciones722@gmail.com" -ForegroundColor Magenta
Write-Host "Empresa: JMrifas" -ForegroundColor Magenta
