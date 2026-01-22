# Diario de viaje de Kelly: Edición Colombia

Un proyecto educativo para aprender Quarto a través de un diario de viaje.

## 🎯 Propósito

Este repositorio es un proyecto de práctica diseñado para enseñar cómo usar Quarto para crear sitios web de documentación. Aunque el contenido trata sobre viajes, el objetivo real es aprender las herramientas y mejores prácticas del [IPA Research and Data Science Hub](https://data.poverty-action.org/).

## 📚 ¿Qué aprenderás?

- Crear y editar documentos Quarto (`.qmd`)
- Usar características de Quarto: callouts, tablas, tabs, layouts
- Configurar y personalizar un sitio web con `_quarto.yml`
- Aplicar herramientas de calidad: Vale, markdownlint
- Trabajar con YAML frontmatter
- Organizar contenido siguiendo el framework Diátaxis

## 🏗️ Estructura del proyecto

```
diario-viaje-kelly-colombia/
├── index.qmd                      # Página principal: Presentación y bienvenida
├── lima.qmd                       # Sobre Kelly y su ciudad (Lima)
├── bogota/
│   ├── recomendacion-david.qmd   # Recomendaciones de David
│   └── [más archivos aquí]       # Pueden agregar más recomendaciones
├── cali/
│   ├── recomendaciones-equipo.qmd
│   └── [más archivos aquí]       # Pueden agregar más recomendaciones
├── medellin/
│   ├── recomendaciones-equipo.qmd
│   └── [más archivos aquí]       # Pueden agregar más recomendaciones
├── docs/
│   └── ejemplo-ciudad.qmd        # Plantilla de referencia (no se renderiza)
├── _quarto.yml                   # Configuración del sitio
├── Justfile                      # Comandos de automatización
└── CLAUDE.md                     # Guía para Claude Code
```

## 🚀 Inicio rápido

### Prerrequisitos

Necesitas tener instalado:

- [Quarto](https://quarto.org/docs/get-started/)
- [Just](https://github.com/casey/just) (opcional, pero recomendado)
- [Node.js](https://nodejs.org/) (para markdownlint)
- [Vale](https://vale.sh/) (para verificación de estilo)

### Instalación

1. Clona el repositorio:

```bash
git clone <url-del-repo>
cd diario-viaje-kelly-colombia
```

2. Instala las dependencias:

```bash
just get-started
```

### Previsualizar el sitio

```bash
just preview-docs
```

O directamente con Quarto:

```bash
quarto preview
```

El sitio se abrirá en tu navegador en `http://localhost:XXXX`

## 📝 Cómo contribuir

### Tu tarea

1. **Elige una ciudad**: Bogotá, Cali o Medellín
2. **Crea tu archivo de recomendaciones**: Dentro de la carpeta de la ciudad, crea un nuevo archivo con tu nombre (ej: `bogota/recomendacion-maria.qmd`)
3. **Consulta el ejemplo**: Revisa `docs/ejemplo-ciudad.qmd` para ver todas las opciones de formato
4. **Usa elementos de Quarto**: Experimenta con callouts, tablas, tabs, etc.
5. **Valida tu contenido**: Usa las herramientas de calidad

**Nota**: Pueden haber múltiples personas contribuyendo a la misma ciudad. Cada persona crea su propio archivo dentro de la carpeta correspondiente.

### Comandos útiles

```bash
# Previsualizar el sitio
just preview-docs

# Verificar estilo de escritura (ejemplo con Bogotá)
just vale-file bogota/recomendacion-david.qmd

# Formatear markdown
just fmt-md bogota/recomendacion-maria.qmd

# Formatear todo el proyecto
just fmt-all

# Crear una nueva página de recomendaciones
# Por ejemplo, si tu nombre es María y elegiste Bogotá:
just new-page bogota/recomendacion-maria.qmd

# Ver el archivo de ejemplo
# El archivo docs/ejemplo-ciudad.qmd tiene todas las opciones de formato
```

## ✨ Características del diseño

Este sitio incluye:

- **Tipografía elegante**: Combinación de Lora (serif) para títulos y Montserrat (sans-serif) para texto
- **Paleta de colores profesional**: Tonos granate que dan elegancia y seriedad (granate `#8B2635`, granate oscuro `#6B1F2A`)
- **Metadatos en el TOC lateral**: Muestra automáticamente autor, contribuidores, fecha de modificación y licencia en el lado derecho
- **Modo oscuro**: Soporte automático según las preferencias del sistema
- **Diseño responsivo**: Se adapta a diferentes tamaños de pantalla

### Personalizar el diseño

Para cambiar colores y fuentes, consulta [docs/PERSONALIZACION-DISENO.md](docs/PERSONALIZACION-DISENO.md)

## 🎨 Elementos de Quarto para practicar

Asegúrate de experimentar con:

### Callouts

```markdown
::: {.callout-note}
Esto es una nota
:::

::: {.callout-tip}
Esto es un consejo
:::

::: {.callout-warning}
Esto es una advertencia
:::
```

### Tablas

```markdown
| Columna 1 | Columna 2 |
|-----------|-----------|
| Dato 1    | Dato 2    |
```

### Tabs

```markdown
::: {.panel-tabset}

## Tab 1

Contenido del tab 1

## Tab 2

Contenido del tab 2

:::
```

### Layouts

```markdown
::: {layout="[[1,1]]"}

Contenido columna 1

Contenido columna 2

:::
```

## 📖 Recursos adicionales

- [Documentación de Quarto](https://quarto.org/)
- [IPA Research and Data Science Hub](https://data.poverty-action.org/)
- [Framework Diátaxis](https://diataxis.fr/)
- [Guía de Markdown](https://www.markdownguide.org/)

## 🤝 Soporte

Si tienes preguntas:

1. Consulta `CLAUDE.md` para guía detallada
2. Revisa las páginas existentes como ejemplos
3. Pregunta a los instructores del taller

## 📄 Licencia

Este proyecto educativo está bajo licencia CC BY-SA (Creative Commons Attribution-ShareAlike).

---

**¡Diviértete aprendiendo Quarto!** 🎉
