# Metadatos en el Table of Contents (TOC)

## ¿Qué es esto?

Este proyecto ahora incluye una funcionalidad que muestra metadatos importantes en la sección derecha de cada página, justo debajo del "outline" (tabla de contenidos).

## ¿Qué información se muestra?

Los siguientes metadatos aparecen automáticamente en el TOC si están definidos en el frontmatter YAML de tu archivo `.qmd`:

1. **Autor(es)**: De la variable `authors-ipa`
2. **Contribuidores**: De la variable `contributors`
3. **Fecha de creación**: Obtenida automáticamente desde git (primer commit)
4. **Última modificación**: Obtenida automáticamente desde git (último commit)
5. **Licencia**: De la variable `license`

## Cómo usar en tus páginas

### Ejemplo de frontmatter

```yaml
---
title: "Mi página sobre Medellín"
abstract: |
  Descripción breve de la página para búsqueda.
authors-ipa:
  - "Tu Nombre"
contributors:
  - "Otro Colaborador"
  - "Otro más"
keywords: ["Medellín", "Colombia", "viajes"]
license:
  text: "CC BY-SA"
  url: https://creativecommons.org/licenses/by-sa/4.0/
---
```

### Variables importantes

- **`authors-ipa`**: Lista de autores (uno o más)
- **`contributors`**: Lista de contribuidores adicionales (opcional)
- **`license`**: Información de licencia con texto y URL (opcional)

## Fechas automáticas desde Git

Las fechas se obtienen automáticamente usando el historial de git:

- **Creado**: Fecha del primer commit que incluyó el archivo
- **Última modificación**: Fecha del commit más reciente que modificó el archivo

### Importante sobre las fechas

- Las fechas **solo aparecen** después de que hagas commit del archivo
- Archivos nuevos sin commits no mostrarán fechas
- El formato de fecha es: `YYYY-MM-DD` (ej: 2026-01-21)

### Para que aparezcan las fechas

```bash
# Agregar el archivo al staging area
git add ruta/a/tu-archivo.qmd

# Hacer commit
git commit -m "Agregar página sobre Medellín"
```

Después de hacer commit, la próxima vez que renderices la página, las fechas aparecerán automáticamente.

## Componentes técnicos

Esta funcionalidad se implementa usando:

1. **Template personalizado**: `assets/design-styles/toc.html`
2. **Filtro Lua**: `_extensions/git-dates/git-dates.lua`
3. **Estilos CSS**: `assets/custom.css` (sección `.toc-metadata`)
4. **Configuración**: `_quarto.yml` (secciones `filters` y `template-partials`)

## Personalización de estilos

Los estilos se pueden personalizar editando la sección `.toc-metadata` en [assets/custom.css](../assets/custom.css):

```css
/* Metadatos en el TOC */
.toc-metadata {
  margin-top: 1.5rem;
  padding-top: 1rem;
  border-top: 1px solid #dee2e6;
  font-size: 0.875rem;
}
```

## Preguntas frecuentes

### ¿Por qué no veo las fechas?

Las fechas solo aparecen si el archivo está en git. Haz commit del archivo primero.

### ¿Puedo cambiar el formato de las fechas?

Sí, editando el filtro Lua en `_extensions/git-dates/git-dates.lua`. Busca la sección que formatea las fechas.

### ¿Puedo agregar más metadatos?

Sí, editando el template `assets/design-styles/toc.html`. Agrega nuevas secciones siguiendo el patrón existente.

### ¿Funciona en modo oscuro?

Sí, el CSS incluye estilos para modo oscuro usando `@media (prefers-color-scheme: dark)`.

## Ejemplo visual

Cuando renderizas tu página, verás algo así en el lado derecho:

```
En esta página
├─ Sección 1
├─ Sección 2
└─ Sección 3

─────────────────
Autor(es)
Tu Nombre

Contribuidores
Otro Colaborador, Otro más

Creado
2026-01-21

Última modificación
2026-01-21

Licencia
CC BY-SA
```

## Inspiración

Esta funcionalidad está inspirada en el [IPA Research and Data Science Hub](https://data.poverty-action.org/), adaptada para este proyecto educativo.
