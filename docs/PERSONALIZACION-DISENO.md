# Personalización del Diseño

Este documento explica cómo personalizar los colores y fuentes del sitio "Diario de viaje de Kelly".

## Fuentes utilizadas

El sitio usa una combinación de dos fuentes de Google Fonts:

### Lora (Serif)
- **Uso**: Títulos y encabezados
- **Estilo**: Elegante, con curvas suaves
- **Por qué**: Da un toque sofisticado y femenino sin perder formalidad

### Montserrat (Sans-serif)
- **Uso**: Cuerpo del texto, navegación
- **Estilo**: Moderna, limpia, legible
- **Por qué**: Excelente legibilidad y contraste con Lora

## Paleta de colores

Los colores están definidos como variables CSS en `assets/custom.css`:

```css
:root {
  --primary-color: #8B2635;      /* Granate principal */
  --secondary-color: #6B1F2A;    /* Granate oscuro */
  --accent-color: #A53545;       /* Granate medio */
  --text-color: #2d2d2d;         /* Gris oscuro para texto */
  --light-gray: #f5f5f5;         /* Gris claro para fondos */
  --border-color: #d4c5c5;       /* Beige rosado para bordes */
}
```

### Paleta de colores actual

| Color | Hex Code | Uso |
|-------|----------|-----|
| Granate principal | `#8B2635` | Enlaces, botones, acentos principales |
| Granate oscuro | `#6B1F2A` | Títulos, hover states |
| Granate medio | `#A53545` | Acentos secundarios |
| Gris oscuro | `#2d2d2d` | Texto principal |
| Gris claro | `#f5f5f5` | Fondos de tablas y secciones |
| Beige rosado | `#d4c5c5` | Bordes y separadores |

## Cómo cambiar los colores

Para cambiar la paleta de colores, edita el archivo `assets/custom.css` y modifica las variables CSS:

```css
:root {
  --primary-color: #tu-color-aqui;
  --secondary-color: #tu-color-aqui;
  /* etc... */
}
```

### Paletas alternativas sugeridas

#### Paleta 1: Rosa Vintage
```css
--primary-color: #d88aad;
--secondary-color: #b8739f;
--accent-color: #f0b3d2;
```

#### Paleta 2: Lavanda Dreams
```css
--primary-color: #b695c0;
--secondary-color: #8a6d9f;
--accent-color: #d4c5e0;
```

#### Paleta 3: Coral Soft
```css
--primary-color: #f08080;
--secondary-color: #cd7672;
--accent-color: #ffa5a5;
```

#### Paleta 4: Mint Fresh
```css
--primary-color: #88d8b0;
--secondary-color: #6bb88a;
--accent-color: #a8e6cf;
```

## Cómo cambiar las fuentes

### Cambiar a otras fuentes de Google Fonts

1. Ve a [Google Fonts](https://fonts.google.com/)
2. Selecciona tus fuentes favoritas
3. Copia el enlace de importación
4. Reemplaza en `assets/custom.css`:

```css
/* Ejemplo con otras fuentes */
@import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;600;700&family=Raleway:wght@300;400;500;600&display=swap');

body {
  font-family: 'Raleway', sans-serif;
}

h1, h2, h3, h4, h5, h6 {
  font-family: 'Playfair Display', serif;
}
```

### Fuentes recomendadas para un estilo "girly" pero formal

#### Para títulos (Serif):
- **Lora** (actual) - Elegante y moderna
- **Crimson Text** - Clásica y refinada
- **Playfair Display** - Sofisticada y llamativa
- **Cormorant Garamond** - Delicada y elegante

#### Para cuerpo de texto (Sans-serif):
- **Montserrat** (actual) - Moderna y limpia
- **Raleway** - Elegante y espaciosa
- **Quicksand** - Suave y redondeada
- **Nunito** - Amigable y legible

## Estructura del TOC (Tabla de Contenidos)

El diseño del TOC sigue el estilo del IPA Research and Data Science Hub:

```
En esta página
├─ Sección 1
├─ Sección 2
├─ Sección 3

Authors
• Nombre Autor

Contributors
• Contribuidor 1
• Contribuidor 2

Last Modified
January 21, 2026

License
CC BY-SA

🔗 Edit this page
🔗 Report an issue
```

## Personalizar el TOC

Para cambiar el estilo del TOC, edita las clases en `assets/custom.css`:

```css
.toc-metadata-section {
  margin-top: 1.5rem;
  padding-top: 0.5rem;
}

.toc-metadata-title {
  font-size: 0.875rem;
  font-weight: 600;
  margin-bottom: 0.5rem;
  color: var(--secondary-color);
}
```

## Modo oscuro

El sitio incluye soporte automático para modo oscuro. Los colores se ajustan según las preferencias del sistema del usuario.

### Colores en modo oscuro

```css
@media (prefers-color-scheme: dark) {
  :root {
    --primary-color: #e8a0bf;
    --secondary-color: #c49cc4;
    --accent-color: #c47ba1;
    --text-color: #e0e0e0;
    --light-gray: #2a2a2a;
    --border-color: #4a4a4a;
  }
}
```

## Consejos de diseño

### Mantener legibilidad
- Asegúrate de que haya suficiente contraste entre texto y fondo
- Usa herramientas como [WebAIM Contrast Checker](https://webaim.org/resources/contrastchecker/) para verificar contraste

### Consistencia
- Usa las variables CSS en lugar de colores hardcodeados
- Mantén una jerarquía visual clara con los tamaños de fuente

### Accesibilidad
- Prueba el sitio en modo oscuro
- Verifica que los enlaces sean claramente identificables
- Asegúrate de que el texto sea legible en todos los tamaños de pantalla

## Probar los cambios

Después de hacer cambios en `assets/custom.css`:

```bash
# Previsualizar el sitio
just preview-docs

# O renderizar una página específica
quarto render bogota/recomendacion-david.qmd
```

## Recursos adicionales

- [Google Fonts](https://fonts.google.com/) - Fuentes gratuitas
- [Coolors](https://coolors.co/) - Generador de paletas de colores
- [Adobe Color](https://color.adobe.com/) - Explorador de colores y armonías
- [Font Pair](https://fontpair.co/) - Combinaciones de fuentes
- [WebAIM](https://webaim.org/) - Herramientas de accesibilidad

---

¡Experimenta y diviértete personalizando tu sitio! 🎨✨
