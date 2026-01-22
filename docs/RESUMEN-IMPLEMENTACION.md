# Resumen de Implementación: Diseño Personalizado

## ✨ Lo que se implementó

### 1. TOC con metadatos estilo IPA Hub

El Table of Contents ahora muestra información adicional debajo del outline:

```
En esta página
├─ Sección 1
├─ Sección 2
└─ Sección 3

Authors
• David Torres

Contributors
• Kelly Montano
• Equipo IPA Colombia

Last Modified
2026-01-21

License
CC BY-SA

🔗 Edit this page
🔗 Report an issue
```

### 2. Tipografía elegante y femenina

- **Lora** (serif) para títulos - Elegante con curvas suaves
- **Montserrat** (sans-serif) para texto - Moderna y legible

### 3. Paleta de colores personalizada

| Elemento | Color | Hex |
|----------|-------|-----|
| Rosa principal | Enlaces, botones | `#c47ba1` |
| Morado suave | Títulos | `#9b6b94` |
| Rosa claro | Acentos | `#e8a0bf` |
| Gris oscuro | Texto | `#4a4a4a` |
| Lila claro | Bordes | `#e8d5e8` |

### 4. Fechas automáticas desde Git

El filtro Lua personalizado obtiene automáticamente:
- Fecha de creación (primer commit)
- Fecha de última modificación (commit más reciente)

### 5. Enlaces de GitHub

Los enlaces "Edit this page" y "Report an issue" se generan automáticamente y apuntan al repositorio correcto.

### 6. Soporte para modo oscuro

Los colores se ajustan automáticamente según las preferencias del sistema.

## 📁 Archivos creados/modificados

### Nuevos archivos

1. **`assets/design-styles/toc.html`**
   - Template personalizado para el TOC
   - Muestra metadatos en formato lista

2. **`_extensions/git-dates/`**
   - `_extension.yml` - Configuración de la extensión
   - `git-dates.lua` - Filtro que obtiene fechas de Git

3. **`docs/PERSONALIZACION-DISENO.md`**
   - Guía completa para personalizar colores y fuentes
   - Incluye paletas alternativas sugeridas

4. **`docs/METADATOS-TOC.md`**
   - Documentación sobre el sistema de metadatos
   - Explica cómo usar el frontmatter YAML

### Archivos modificados

1. **`_quarto.yml`**
   - Agregado `template-partials` para TOC personalizado
   - Agregado filtro `git-dates`
   - Configurado `repo-url` y `repo-actions`

2. **`assets/custom.css`**
   - Importación de Google Fonts
   - Variables CSS para colores
   - Estilos para metadatos del TOC
   - Estilos para enlaces de acción
   - Soporte para modo oscuro

3. **`README.md`**
   - Sección sobre características del diseño
   - Enlace a documentación de personalización

4. **`bogota/recomendacion-david.qmd`**
   - Actualizado contributors de lista vacía a lista con nombres

## 🎯 Funcionalidades

### Metadatos que se pueden usar

En el frontmatter YAML de cada página:

```yaml
---
title: "Título de la página"
abstract: |
  Descripción para búsqueda y SEO
authors-ipa:
  - "Nombre Autor 1"
  - "Nombre Autor 2"
contributors:
  - "Contribuidor 1"
  - "Contribuidor 2"
keywords: ["palabra1", "palabra2"]
license:
  text: "CC BY-SA"
  url: https://creativecommons.org/licenses/by-sa/4.0/
---
```

### Cómo funcionan las fechas

1. El filtro `git-dates.lua` se ejecuta automáticamente al renderizar
2. Consulta el historial de Git para el archivo
3. Obtiene fecha del primer commit (creación)
4. Obtiene fecha del último commit (modificación)
5. Las inyecta en los metadatos como `git-dates.created` y `git-dates.modified`

**Importante**: Las fechas solo aparecen después de hacer commit del archivo.

### Cómo funcionan los enlaces de GitHub

1. El filtro extrae el path relativo del archivo
2. El template `toc.html` construye los URLs:
   - **Edit**: `https://github.com/{user}/{repo}/edit/main/{file-path}`
   - **Issue**: `https://github.com/{user}/{repo}/issues/new`

## 🎨 Personalización rápida

### Cambiar colores principales

Edita en `assets/custom.css`:

```css
:root {
  --primary-color: #tu-color;
  --secondary-color: #tu-color;
}
```

### Cambiar fuentes

Edita en `assets/custom.css`:

```css
@import url('https://fonts.googleapis.com/...');

body {
  font-family: 'TuFuente', sans-serif;
}

h1, h2, h3, h4, h5, h6 {
  font-family: 'OtraFuente', serif;
}
```

## 📊 Comparación antes/después

### Antes
- ❌ TOC solo con outline
- ❌ Sin información de autoría
- ❌ Sin fechas de modificación
- ❌ Fuente genérica (sistema)
- ❌ Colores por defecto de Cosmo

### Después
- ✅ TOC con metadatos completos
- ✅ Autores y contribuidores visibles
- ✅ Fechas automáticas desde Git
- ✅ Tipografía elegante (Lora + Montserrat)
- ✅ Paleta personalizada rosa/morado
- ✅ Enlaces de GitHub integrados
- ✅ Soporte para modo oscuro

## 🧪 Probar el resultado

```bash
# Renderizar una página
quarto render bogota/recomendacion-david.qmd

# Ver el sitio completo
just preview-docs

# Ver el archivo renderizado
# Se encuentra en: _site/bogota/recomendacion-david.html
```

## 📚 Recursos

- [Google Fonts](https://fonts.google.com/)
- [Coolors - Generador de paletas](https://coolors.co/)
- [WebAIM Contrast Checker](https://webaim.org/resources/contrastchecker/)
- [Quarto Templates](https://quarto.org/docs/output-formats/html-themes.html)

## 💡 Próximos pasos sugeridos

1. **Agregar imágenes**: Incluye fotos de las ciudades en las recomendaciones
2. **Crear páginas de autor**: Biografías de los contribuidores
3. **Agregar mapas**: Integra mapas interactivos de las ubicaciones
4. **Galería de fotos**: Crea una galería usando el layout de Quarto
5. **RSS Feed**: Genera un feed para seguir actualizaciones

---

¡El sitio ahora tiene un diseño elegante y profesional! 🎉✨
