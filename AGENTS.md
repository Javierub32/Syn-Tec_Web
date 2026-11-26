# Syn-Tec Web

<!-- codebase-memory-mcp:start -->
For structural codebase exploration, use the installed `codebase-memory` skill.
<!-- codebase-memory-mcp:end -->

Si `codebase-memory` no está instalado, descarga e instala Codebase Memory MCP para el cliente que estés usando (Codex o Claude Code) antes de explorar la estructura del repositorio. Sigue la [guía oficial de instalación](https://github.com/DeusData/codebase-memory-mcp#installation). Desde Claude Code también puedes pedir «Instala este servidor MCP: https://github.com/DeusData/codebase-memory-mcp» y seguir las [instrucciones para Claude Code](https://github.com/DeusData/codebase-memory-mcp#install-via-claude-code).

## Estructura del portfolio

- Usa Astro en modo estático y Tailwind CSS. Mantén los estilos globales en `src/styles/global.css`.
- Define la portada en `src/pages/index.astro` y el índice de obras en `src/pages/proyectos/index.astro`.
- Usa `src/pages/proyectos/[slug].astro` como plantilla compartida. Genera una ruta estática por obra con `getStaticPaths()`.
- Guarda una ficha Markdown por obra en `src/content/proyectos/`. Define y valida la colección en `src/content.config.ts`. Incluye título, descripción, año, ubicación, portada y galería. Guarda la URL pública de Cloudinary y el texto alternativo de cada foto.
- Usa `src/layouts/BaseLayout.astro` para la cabecera, la navegación y el pie compartidos. Coloca las tarjetas y galerías reutilizables en `src/components/`.
- Reserva `public/` para recursos que Astro sirve tal cual, como el favicon. Aloja las fotos del portfolio en Cloudinary.

## Imágenes de Cloudinary

- Al añadir una foto, pide a Cloudinary una miniatura si se muestra en una tarjeta, un listado u otro espacio pequeño. Pide una versión más grande cuando la foto ocupe el primer plano, por ejemplo en la portada de una obra o en una vista ampliada.
- Elige el ancho de entrega según el espacio que indique el desarrollador y el tamaño que tendrá la foto en cada pantalla. Usa `w_<ancho>` en la URL. Los anchos de 480, 800 y 1200 px son ejemplos que puedes ajustar al diseño.
- Sirve siempre las fotos del portfolio en WebP con `f_webp` y usa `q_auto` para la calidad. Ejemplo de transformación tras `/upload/`: `f_webp,q_auto,w_800/`.
- Cuando una misma imagen se muestre a diferentes tamaños según la pantalla, ofrece variantes WebP con `srcset` y declara con `sizes` el ancho que ocupa en el diseño. En una galería con miniaturas y vista ampliada, solicita la variante grande al abrir la foto.

## Publicación de cambios

- Cuando el usuario pida subir cambios, publica los commits directamente en la rama remota `main` con `git push`. No abras pull requests.
