# Diario de viaje de Kelly: Edición Colombia

Un proyecto educativo para aprender Quarto creando un diario de viaje sobre Colombia.

## 🎯 Propósito

Este repositorio es un proyecto de práctica diseñado para enseñar cómo usar Quarto para crear sitios web de documentación. Aunque el contenido trata sobre viajes a Colombia, el objetivo real es aprender las herramientas y mejores prácticas del [IPA Research and Data Science Hub](https://data.poverty-action.org/).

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
├── index.qmd                 # Página de inicio (Kelly y Lima)
├── bogota/
│   └── index.qmd            # Recomendaciones de Bogotá
├── cali/
│   └── index.qmd            # Recomendaciones de Cali
├── medellin/
│   └── index.qmd            # Recomendaciones de Medellín
├── _quarto.yml              # Configuración del sitio
├── Justfile                 # Comandos de automatización
└── CLAUDE.md               # Guía para Claude Code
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
2. **Edita la página**: Agrega tus propias recomendaciones
3. **Usa elementos de Quarto**: Experimenta con callouts, tablas, tabs, etc.
4. **Valida tu contenido**: Usa las herramientas de calidad

### Comandos útiles

```bash
# Previsualizar el sitio
just preview-docs

# Verificar estilo de escritura
just vale-file bogota/index.qmd

# Formatear markdown
just fmt-md bogota/index.qmd

# Formatear todo el proyecto
just fmt-all

# Crear una nueva página
just new-page ruta/nueva-pagina.qmd
```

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
