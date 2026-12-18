1. Descarga codex / claude code

2. Instala el Complemento (MCP) de Github en tu agente de IA (Claude o Codex) y inicia sesión con tu cuenta de Github.

3. Instala Complemento (MCP) de Cloudinary en tu agente de IA (Claude o Codex) y inicia sesión con el correo de heysynctec@gmail.com

4. Clona el proyecto de Syn-Tec Web en tu escritorio con git clone https://github.com/Javierub32/Syn-Tec_Web.git (se te debería crear una carpeta llamada Syn-Tec_Web en tu escritorio)

5. Abre la carpeta Syn-Tec_Web en tu agente de IA (Claude o Codex), en Codex hay un botón para crear un proyecto y seleccionas la carpeta Syn-Tec_Web, en Claude Code revisa como se hace. Esto es imprescindible tanto para que la IA trabaje bien como para que cada vez que le pidais algo, lea las instrucciones que hemos creado.

6. Ya puedes empezar a crear cambios en el proyecto y cuando termines, puedes pedirle a tu agente de IA que suba los cambios al repositorio en la nube (no olvides hacerlo cada vez que dejes de trabajar para que tus compañeros no tengan conflictos con tus cambios).


Notaciones:
- Puedes pasarle a tu agente de IA las imágenes que quieras meter en la web y que este las suba a la base de datos y luego las ponga en la web sin necesidad de meterte tú en la base de datos. 

Para ello, llama al complemento de Cloudinary con "@Cloudinary" (en codex funciona así, en Claude revisa como se hace), le pasas las imágenes y le dices que las suba a una carpeta X y que las meta en el proyecto X de la web. 
	
Ej: "@Cloudinary sube estas imágenes a la carpeta "Noche en blanco" y mételas en el proyecto "Noche en blanco" de la web"

- Si te diese error al subir los cambios, usa el complemento de Github con "@Github" (en codex funciona así, en Claude revisa como se hace). Ej: "@Github sube los cambios al repositorio de Syn-Tec Web"

- Ahora mismo la web tiene un diseño provisional para ver que todo funcionaba bien, hay libertad creativa para cambiar lo que sea necesario.

- La web es accesible desde: https://syn-tec-web.vercel.app/

## Despliegue en Dokploy

Crea un servicio de tipo **Application** y selecciona el repositorio `Javierub32/Syn-Tec_Web` como fuente de GitHub.

| Campo | Valor |
| --- | --- |
| Branch | `main` |
| Build Path | `/` |
| Build Type | `Dockerfile` |
| Dockerfile Path | `Dockerfile` |
| Docker Context Path | `.` |
| Docker Build Stage | Dejar vacío |
| Domains → Container Port | `80` |

El Dockerfile instala las dependencias con `npm ci`, compila Astro con Node 24 y sirve el contenido de `dist/` con Nginx. La web no requiere variables de entorno para compilar ni para arrancar.

Configura un dominio en **Domains** y pulsa **Deploy**. Si quieres que Dokploy publique automáticamente los cambios de `main`, comprueba que **Auto Deploy** esté activado.

