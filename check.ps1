# Script de despliegue para JMRIFA en Netlify
Write-Host "Iniciando verificacion de JMRIFA..." -ForegroundColor Green

# Verificar build
Write-Host "Verificando build..." -ForegroundColor Yellow
npm run build

if ($LASTEXITCODE -eq 0) {
    Write-Host "Build exitoso!" -ForegroundColor Green
} else {
    Write-Host "Error en el build" -ForegroundColor Red
    exit 1
}

# Verificar archivos
$files = @("netlify.toml", "public/_redirects", "netlify.env")
foreach ($file in $files) {
    if (Test-Path $file) {
        Write-Host "OK: $file" -ForegroundColor Green
    } else {
        Write-Host "ERROR: $file no encontrado" -ForegroundColor Red
        exit 1
    }
}

Write-Host ""
Write-Host "JMRIFA esta listo para Netlify!" -ForegroundColor Green
Write-Host ""
Write-Host "Proximos pasos:" -ForegroundColor Cyan
Write-Host "1. Subir codigo a GitHub"
Write-Host "2. Conectar con Netlify"
Write-Host "3. Configurar variables de entorno"
Write-Host "4. Desplegar!"
Write-Host ""
Write-Host "Contacto: +58 424 237 9561" -ForegroundColor Magenta
Write-Host "Email: jmcreaciones722@gmail.com" -ForegroundColor Magenta
