# Diario de viaje de Kelly: Colombia

## ¿Qué es este proyecto?

Este es un **proyecto educativo** diseñado para enseñar cómo usar Quarto para crear sitios web de documentación. El contenido es un diario de viaje ficticio sobre Colombia, pero el propósito real es aprender las herramientas y prácticas del IPA Research and Data Science Hub de manera práctica y divertida.

## Propósito educativo

Este repositorio sirve como:

1. **Introducción práctica a Quarto**: Los participantes aprenderán a crear y editar documentos `.qmd`
2. **Ejemplo de estructura de sitio web**: Muestra cómo organizar contenido en secciones y páginas
3. **Demostración de características de Quarto**: Cada página incluye ejemplos de:
   - Headings (#, ##, ###)
   - Listas (bullets y numeradas)
   - Callouts (note, tip, warning, important, caution)
   - Tablas
   - Tabs (panel-tabset)
   - Layouts de columnas
   - Enlaces e imágenes
   - Frontmatter YAML
4. **Práctica con herramientas de calidad**: Los participantes usarán Vale, markdownlint y otras herramientas profesionales

## Tu rol como asistente

Tu trabajo es ayudar a los participantes del taller a:

1. **Entender la estructura del proyecto**: Explica cómo están organizados los archivos y carpetas
2. **Crear y editar contenido**: Ayuda a crear páginas nuevas o modificar las existentes
3. **Usar características de Quarto**: Enseña cómo usar callouts, tablas, tabs, etc.
4. **Resolver problemas**: Ayuda con errores de sintaxis, problemas de renderizado, etc.
5. **Aplicar buenas prácticas**: Guía sobre formato, estilo y organización

## Estructura del proyecto

```
diario-viaje-kelly-colombia/
├── index.qmd                      # Página principal: Presentación y bienvenida
├── lima.qmd                       # Sobre Kelly y su ciudad (Lima)
├── bogota/
│   ├── recomendacion-david.qmd   # Recomendaciones de David
│   └── [más archivos aquí]       # Múltiples personas pueden contribuir
├── cali/
│   ├── recomendaciones-equipo.qmd
│   └── [más archivos aquí]       # Múltiples personas pueden contribuir
├── medellin/
│   ├── recomendaciones-equipo.qmd
│   └── [más archivos aquí]       # Múltiples personas pueden contribuir
├── docs/
│   └── ejemplo-ciudad.qmd        # Plantilla de referencia (no se renderiza)
├── _quarto.yml                   # Configuración del sitio
├── Justfile                      # Comandos de automatización
├── assets/                       # Archivos de estilo y recursos
└── CLAUDE.md                     # Este archivo
```

## Comandos esenciales

Los participantes usarán principalmente estos comandos:

### Previsualizar el sitio

```bash
just preview-docs
# o directamente:
quarto preview
```

### Validar contenido

```bash
# Verificar estilo de escritura
just vale-file bogota/recomendacion-david.qmd

# Formatear markdown
just fmt-md bogota/recomendacion-maria.qmd
```

### Crear nueva página

```bash
just new-page ruta/nueva-pagina.qmd
```

## Guía para participantes

### Tarea principal

Cada participante debe:

1. Elegir una de las tres ciudades (Bogotá, Cali o Medellín)
2. Crear un nuevo archivo dentro de la carpeta de la ciudad con su nombre (ej: `bogota/recomendacion-maria.qmd`)
3. Agregar sus propias recomendaciones usando diversos elementos de Quarto (callouts, tablas, tabs, etc.)
4. Experimentar con el formato y la estructura

**Importante**: Múltiples personas pueden contribuir a la misma ciudad. Cada persona crea su propio archivo dentro de la carpeta correspondiente.

### Secciones sugeridas

Las páginas ya tienen una estructura sugerida, pero los participantes pueden:

- Agregar nuevas secciones
- Reordenar el contenido
- Cambiar el estilo de presentación
- Incluir imágenes (si las tienen)
- Crear comparaciones con otras ciudades

### Elementos de Quarto para practicar

Asegúrate de que los participantes experimenten con:

1. **Callouts**: Diferentes tipos (note, tip, warning, important, caution)
2. **Tablas**: Con diferentes formatos y estilos
3. **Tabs**: Para organizar información relacionada
4. **Layouts**: Columnas para presentar información paralela
5. **Listas**: Numeradas, bullets y anidadas
6. **Enlaces**: Internos y externos
7. **YAML frontmatter**: Metadata de la página

## Diferencias con el Hub principal

Este proyecto es una versión **simplificada** del IPA Research and Data Science Hub:

- **Contenido más ligero**: Menos páginas, contenido más breve
- **Tema informal**: Viajes en lugar de investigación técnica
- **Propósito educativo**: Diseñado para enseñar, no para documentación real
- **Libertad creativa**: Los participantes pueden experimentar libremente

## Consejos para ayudar a los participantes

### Si alguien está perdido

1. Muéstrales el archivo `docs/ejemplo-ciudad.qmd` como referencia completa
2. Explica la estructura básica de un archivo .qmd
3. Ayúdalos a entender el YAML frontmatter
4. Guíalos paso a paso en la creación de su primer callout o tabla
5. Recuérdales que cada ciudad tiene su carpeta (`bogota/`, `cali/`, `medellin/`) donde pueden crear su archivo de recomendaciones
6. Pueden usar el comando `just new-page bogota/recomendacion-sunombre.qmd` para crear un nuevo archivo

### Si alguien tiene errores

1. Revisa el YAML frontmatter (espaciado correcto, sintaxis)
2. Verifica que los callouts tengan la sintaxis correcta (`::: {.callout-tipo}`)
3. Confirma que las tablas tengan el formato correcto
4. Usa `just vale-file` para verificar problemas de estilo

### Si alguien quiere ir más allá

Sugiéreles:

1. Agregar imágenes a sus páginas
2. Crear gráficos con código (si saben Python/R)
3. Usar layouts más complejos
4. Experimentar con temas y estilos CSS
5. Crear referencias cruzadas entre páginas

## Filosofía del taller

Este taller sigue la filosofía del IPA Research and Data Science Hub:

- **Aprender haciendo**: La mejor forma de aprender Quarto es usándolo
- **Contenido accesible**: El lenguaje debe ser claro y directo
- **Calidad profesional**: Usar las mismas herramientas que proyectos reales
- **Diversión**: El aprendizaje es más efectivo cuando es entretenido

## Objetivo final

Al final del taller, los participantes deben:

1. ✓ Saber crear y editar documentos .qmd
2. ✓ Conocer las características principales de Quarto
3. ✓ Entender cómo usar las herramientas de calidad (Vale, markdownlint)
4. ✓ Sentirse cómodos contribuyendo al IPA Research and Data Science Hub
5. ✓ Tener un sitio web funcionando con su contenido

## Soporte adicional

Si los participantes quieren aprender más:

- [Documentación oficial de Quarto](https://quarto.org/)
- [IPA Research and Data Science Hub](https://data.poverty-action.org/)
- [Guía de Markdown](https://www.markdownguide.org/)
- [Diátaxis Framework](https://diataxis.fr/)

## Notas para Claude

Cuando trabajes con este proyecto:

- **Sé paciente**: Los participantes pueden estar aprendiendo desde cero
- **Sé claro**: Explica los conceptos paso a paso
- **Sé alentador**: Celebra cuando algo funciona
- **Sé específico**: Da ejemplos concretos de código
- **Sé proactivo**: Sugiere mejoras pero sin abrumar
- **Contexto educativo**: Recuerda que esto es para aprender, no para producción

## Comandos rápidos de referencia

```bash
# Ver el sitio en vivo
just preview-docs

# Crear un nuevo archivo de recomendaciones
just new-page bogota/recomendacion-maria.qmd

# Verificar un archivo
just vale-file bogota/recomendacion-maria.qmd

# Formatear un archivo
just fmt-md bogota/recomendacion-maria.qmd

# Formatear todo
just fmt-all

# Ver el archivo de ejemplo
# El archivo docs/ejemplo-ciudad.qmd tiene todas las opciones de formato
```

---

**¡Buena suerte y que disfruten aprendiendo Quarto!** 🚀
