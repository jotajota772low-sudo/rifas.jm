# 🚀 Guía de Despliegue en Netlify - JMRIFA

## 📋 Pasos para Desplegar en Netlify

### 1. Preparación del Proyecto
El proyecto ya está configurado con todos los archivos necesarios para Netlify:
- ✅ `netlify.toml` - Configuración de build y redirects
- ✅ `public/_redirects` - Redirects para React Router
- ✅ `netlify.env` - Variables de entorno de ejemplo

### 2. Opción A: Despliegue desde GitHub (Recomendado)

1. **Subir el código a GitHub:**
   ```bash
   git init
   git add .
   git commit -m "Initial commit - JMRIFA"
   git branch -M main
   git remote add origin https://github.com/tu-usuario/jmrifa.git
   git push -u origin main
   ```

2. **Conectar con Netlify:**
   - Ve a [netlify.com](https://netlify.com)
   - Haz clic en "New site from Git"
   - Conecta tu cuenta de GitHub
   - Selecciona el repositorio `jmrifa`
   - Netlify detectará automáticamente la configuración

3. **Configurar variables de entorno:**
   - Ve a Site settings > Environment variables
   - Agrega las variables del archivo `netlify.env`

### 3. Opción B: Despliegue Manual

1. **Build del proyecto:**
   ```bash
   npm run build
   ```

2. **Subir a Netlify:**
   - Ve a [netlify.com](https://netlify.com)
   - Arrastra la carpeta `build` a la zona de deploy
   - O usa Netlify CLI:
   ```bash
   npm install -g netlify-cli
   netlify deploy --prod --dir=build
   ```

### 4. Configuración de Variables de Entorno en Netlify

Ve a **Site settings > Environment variables** y agrega:

```
REACT_APP_NAME=JMRIFA
REACT_APP_VERSION=1.0.0
REACT_APP_WHATSAPP_NUMBER=+584242379561
REACT_APP_EMAIL=jmcreaciones722@gmail.com
REACT_APP_PAGO_MOVIL_TELEFONO=04242623977
REACT_APP_PAGO_MOVIL_CEDULA=14649840
REACT_APP_PAGO_MOVIL_BANCO=Banco de Venezuela
REACT_APP_TRANSFERENCIA_BANCO=Banco de Venezuela
REACT_APP_TRANSFERENCIA_CUENTA=0102-14649840
REACT_APP_TRANSFERENCIA_CEDULA=14649840
REACT_APP_ZELLE_EMAIL=jmcreaciones722@gmail.com
REACT_APP_ZELLE_NOMBRE=Jose Manuel
REACT_APP_ADMIN_USERNAME=admin
REACT_APP_ADMIN_PASSWORD=admin123
REACT_APP_EMPRESA_NOMBRE=JMrifas
REACT_APP_EMPRESA_DIRECCION=Venezuela
```

### 5. Configuración de Dominio Personalizado (Opcional)

1. Ve a **Domain settings**
2. Agrega tu dominio personalizado
3. Configura los DNS records según las instrucciones de Netlify

### 6. Configuración de SSL

Netlify proporciona SSL automático, pero puedes configurarlo en:
- **Site settings > Domain management > HTTPS**

## 🔧 Configuración Avanzada

### Build Settings
- **Build command:** `npm run build`
- **Publish directory:** `build`
- **Node version:** `18`

### Redirects y Rewrites
El archivo `netlify.toml` ya incluye:
- Redirects para React Router
- Headers de seguridad
- Cache headers para assets estáticos

### Formularios de Contacto
Para habilitar formularios de Netlify:
1. Agrega `netlify` al atributo del formulario
2. Ve a **Forms** en el dashboard de Netlify

## 📊 Monitoreo y Analytics

### Netlify Analytics
- Activa en **Site settings > Analytics**
- Proporciona métricas de visitantes y rendimiento

### Google Analytics (Opcional)
Agrega tu tracking ID en las variables de entorno:
```
REACT_APP_GA_TRACKING_ID=GA-XXXXXXXXX
```

## 🚨 Troubleshooting

### Problemas Comunes:

1. **Build falla:**
   - Verifica que todas las dependencias estén en `package.json`
   - Revisa los logs de build en Netlify

2. **Rutas no funcionan:**
   - Verifica que `_redirects` esté en `public/`
   - Confirma la configuración en `netlify.toml`

3. **Variables de entorno no cargan:**
   - Verifica que empiecen con `REACT_APP_`
   - Revisa la configuración en Netlify dashboard

4. **Imágenes no cargan:**
   - Usa rutas relativas
   - Verifica que estén en `public/`

## 🔄 Actualizaciones Automáticas

Con GitHub conectado:
- Cada push a `main` desplegará automáticamente
- Los pull requests generan previews
- Puedes configurar branches específicos

## 📱 Optimizaciones para Producción

### Performance
- ✅ Code splitting automático
- ✅ Minificación de assets
- ✅ Compresión gzip
- ✅ Cache headers optimizados

### SEO
- ✅ Meta tags dinámicos
- ✅ Sitemap automático
- ✅ Robots.txt incluido

### Seguridad
- ✅ Headers de seguridad configurados
- ✅ HTTPS forzado
- ✅ CSP headers

## 🎯 Checklist Pre-Despliegue

- [ ] Código subido a GitHub
- [ ] Variables de entorno configuradas
- [ ] Build local funciona (`npm run build`)
- [ ] Tests pasan (`npm test`)
- [ ] Dominio personalizado configurado (opcional)
- [ ] Analytics configurado (opcional)
- [ ] SSL verificado
- [ ] Redirects funcionando
- [ ] Formularios funcionando (si aplica)

## 📞 Soporte

Si tienes problemas con el despliegue:
1. Revisa los logs de build en Netlify
2. Verifica la configuración de variables de entorno
3. Confirma que todos los archivos estén presentes
4. Contacta soporte de Netlify si es necesario

---

**¡Tu aplicación JMRIFA estará lista para producción en Netlify! 🎉**
