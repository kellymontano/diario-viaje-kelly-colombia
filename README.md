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

```text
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

## 🚀 Inicio rápido para participantes del taller

### Paso 1: Prerrequisitos de software

Antes de comenzar, necesitas tener instalado el siguiente software:

#### Esencial (mínimo requerido)

- **Git**: Para clonar el repositorio y gestionar versiones
    - Windows: [Descargar Git](https://git-scm.com/download/win)
    - Mac: Ya viene instalado, o usa `brew install git`
    - Linux: `sudo apt-get install git` (Ubuntu/Debian) o `sudo yum install git` (Fedora/RHEL)

- **Quarto**: Para renderizar el sitio web
    - [Descargar Quarto](https://quarto.org/docs/get-started/) (todas las plataformas)
    - Verifica la instalación: `quarto --version`

#### Recomendado (para mejor experiencia)

- **Just**: Para ejecutar comandos comunes más fácilmente
    - Windows: `winget install Casey.Just`
    - Mac/Linux: `brew install just`

- **VS Code o Positron**: Editor de código recomendado
    - [VS Code](https://code.visualstudio.com/)
    - [Positron](https://github.com/posit-dev/positron) (IDE de Posit)

- **Extensiones recomendadas para VS Code**:
    - Quarto
    - markdownlint
    - Code Spell Checker (español)

### Paso 2: Clonar el repositorio

Abre tu terminal (Command Prompt, PowerShell, Terminal) y ejecuta:

```bash
# Clonar el repositorio
git clone https://github.com/kellymontano/diario-viaje-kelly-colombia.git

# Entrar al directorio del proyecto
cd diario-viaje-kelly-colombia
```

**Nota**: Si usas Windows y Git Bash, los comandos son los mismos.

### Paso 3: Instalar dependencias (opcional)

Si instalaste Just, puedes ejecutar:

```bash
just get-started
```

Esto instalará automáticamente todas las dependencias necesarias (Node.js, Vale, etc.).

**Si no tienes Just**, simplemente continúa con el paso 4. Quarto funcionará sin problemas.

### Paso 4: Visualizar el sitio existente

Antes de crear tu propio contenido, familiarízate con el sitio:

```bash
# Opción 1: Con Just (recomendado)
just preview-docs

# Opción 2: Directamente con Quarto
quarto preview
```

Esto abrirá el sitio en tu navegador (usualmente en `http://localhost:XXXX`).

**¿Qué verás?**

- La página de inicio con la presentación
- La página de Lima con ejemplos de todos los elementos de Quarto
- La página de Bogotá con recomendaciones de David

**Explora el sitio**:

- Navega por las diferentes páginas
- Observa los callouts, tablas, tabs y otros elementos
- Nota cómo se ve el TOC lateral con los metadatos (autor, licencia, etc.)

### Paso 5: Entender la estructura del repositorio

Abre el proyecto en tu editor de código y familiarízate con la estructura:

```text
diario-viaje-kelly-colombia/
├── index.qmd                      # ← Página de inicio
├── lima.qmd                       # ← Ejemplo completo de página
├── bogota/
│   ├── recomendacion-david.qmd   # ← Ejemplo de recomendaciones
│   └── [aquí crearás tu archivo] # ← Tu archivo irá aquí
├── cali/
│   ├── recomendaciones-equipo.qmd # ← Template para copiar
│   └── [aquí crearás tu archivo]
├── medellin/
│   ├── recomendaciones-equipo.qmd # ← Template para copiar
│   └── [aquí crearás tu archivo]
├── assets/
│   ├── custom.css                 # ← Estilos del sitio
│   └── images/                    # ← Imágenes del sitio
├── _quarto.yml                    # ← Configuración del sitio
└── recomendaciones-equipo.qmd     # ← Template base
```

**Archivos clave que debes revisar**:

1. `recomendaciones-equipo.qmd` - Template con instrucciones en español
2. `lima.qmd` - Ejemplo completo con todos los elementos de Quarto
3. `bogota/recomendacion-david.qmd` - Ejemplo de recomendaciones con tono personal

### Paso 6: Crear tu propia página

Ahora es tu turno de crear contenido. Sigue estos pasos:

#### 6.1. Elige tu ciudad

Decide en qué ciudad te enfocarás: **Bogotá**, **Cali** o **Medellín**.

#### 6.2. Copia el template

```bash
# Opción 1: Usar Just (crea el archivo automáticamente)
just new-page bogota/recomendacion-tunombre.qmd

# Opción 2: Copiar manualmente
# Windows (PowerShell)
Copy-Item recomendaciones-equipo.qmd bogota/recomendacion-tunombre.qmd

# Mac/Linux
cp recomendaciones-equipo.qmd bogota/recomendacion-tunombre.qmd
```

**Reemplaza `tunombre`** con tu nombre real (ej: `recomendacion-maria.qmd`).

#### 6.3. Edita el archivo

Abre tu nuevo archivo en tu editor de código y:

1. **Actualiza el YAML frontmatter** (las primeras líneas entre `---`):
   ```yaml
   title: "Bogotá: Un título atractivo"  # Cambia esto
   authors-ipa:
     - "Tu Nombre"  # Pon tu nombre
   ```

2. **Escribe tu contenido**:
   - Sigue la estructura del template
   - Lee los comentarios que explican cada sección
   - Usa los ejemplos de Quarto que ves en el template

#### 6.4. Previsualiza tu página

Mientras editas, mantén el preview activo para ver los cambios en tiempo real:

```bash
quarto preview
```

Cada vez que guardes el archivo, el navegador se actualizará automáticamente.

### Paso 7: Aprender Quarto mientras trabajas

El template `recomendaciones-equipo.qmd` incluye:

- **Comentarios explicativos** en cada sección
- **Ejemplos de todos los elementos** de Quarto
- **Guía rápida al final** con sintaxis de referencia

**Elementos para practicar**:

- ✅ Callouts (note, tip, warning, important, caution)
- ✅ Tablas con formato Markdown
- ✅ Tabs para organizar contenido
- ✅ Layouts de columnas
- ✅ Listas (numeradas y con bullets)
- ✅ Enlaces e imágenes

**Consulta también**:

- `lima.qmd` para ver un ejemplo completo
- `bogota/recomendacion-david.qmd` para ver un ejemplo con tono personal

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
