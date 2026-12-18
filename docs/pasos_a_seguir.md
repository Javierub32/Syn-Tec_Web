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

## Despliegue automático con GitHub Actions y Docker Hub

Cada push a `main` construye la imagen y publica la etiqueta del commit en GitHub Container Registry. La etiqueta `main` sigue al último commit publicado de la rama. Al configurar Docker Hub, el workflow publica esas mismas etiquetas en `docker.io/<usuario>/syn-tec-web`. Esto permite usar Docker como origen en Dokploy y descargar la imagen ya compilada desde Docker Hub.

### Publica la imagen en Docker Hub

1. Crea el repositorio `syn-tec-web` en tu cuenta de Docker Hub. Puedes elegir **Public** para que Dokploy descargue la imagen sin credenciales.
2. Crea un token de Docker Hub con acceso de lectura y escritura. En GitHub, abre **Settings → Secrets and variables → Actions**. En **Variables** crea `DOCKERHUB_USERNAME` con tu usuario de Docker Hub. En **Secrets** crea `DOCKERHUB_TOKEN` con el token.
3. En **Actions → Publish and deploy Syn-Tec Web**, pulsa **Run workflow**, elige `main` y verifica que el paso de publicación termina correctamente.
4. En Dokploy, abre **frontend → General → Provider → Docker**. En **Docker Image** pon `docker.io/<usuario>/syn-tec-web:main`. Deja **Registry URL** vacío para Docker Hub. Si el repositorio es público, deja **Username** y **Password** vacíos. Si es privado, usa tu usuario y un token de solo lectura.
5. Pulsa **Save** y **Deploy** para probar el primer pull. En **Domains**, el dominio de la web apunta al puerto `80` del contenedor y al path `/`.

### Permite que Actions dispare el despliegue por SSH

1. Genera una clave SSH Ed25519 dedicada a esta tarea con `ssh-keygen -t ed25519 -C syntec-actions -f ./syntec-actions-key`. Guarda la clave fuera del repositorio. Usa una clave dedicada sin frase de paso para que Actions pueda usarla de forma no interactiva.
2. Copia al directorio `~/.ssh/` de tu usuario en el servidor de Dokploy los archivos `scripts/dokploy-deploy.sh` y `syntec-actions-key.pub` usando tu acceso SSH habitual. Conserva la clave privada en tu equipo para el paso de los secretos.
3. En tu sesión SSH del servidor, ejecuta este bloque. El ID de aplicación se toma de la URL de `frontend` en Dokploy. Este bloque añade una clave que solo puede ejecutar la llamada de despliegue de esa aplicación.

   ```sh
   app_id='ID_DE_LA_APLICACION'
   chmod 700 "$HOME/.ssh"
   chmod 600 "$HOME/.ssh/dokploy-deploy.sh"
   touch "$HOME/.ssh/authorized_keys"
   chmod 600 "$HOME/.ssh/authorized_keys"
   entry=$(printf 'restrict,command="/bin/sh %s/.ssh/dokploy-deploy.sh %s" %s' \
     "$HOME" "$app_id" "$(cat "$HOME/.ssh/syntec-actions-key.pub")")
   grep -qxF -- "$entry" "$HOME/.ssh/authorized_keys" ||
     printf '%s\n' "$entry" >> "$HOME/.ssh/authorized_keys"
   ```

4. Genera un token API en tu perfil de Dokploy. Vuelve a **Settings → Secrets and variables → Actions** en GitHub y configura estos valores.

   | Tipo | Nombre | Valor |
   | --- | --- | --- |
   | Variable | `DOKPLOY_SSH_HOST` | Host del servidor |
   | Variable | `DOKPLOY_SSH_PORT` | Puerto SSH del servidor |
   | Variable | `DOKPLOY_SSH_USER` | Usuario SSH del servidor |
   | Secret | `DOKPLOY_SSH_KEY` | Contenido de `syntec-actions-key`, la clave privada dedicada |
   | Secret | `DOKPLOY_SSH_KNOWN_HOSTS` | Entrada de host previamente verificada |
   | Secret | `DOKPLOY_API_TOKEN` | Token API generado en tu perfil de Dokploy |
   | Variable | `DOKPLOY_DEPLOY_ENABLED` | `true`, después de configurar todo lo anterior |

   Para recuperar la entrada de host desde el equipo que ya conecta por SSH, ejecuta `ssh-keygen -F '[HOST]:PUERTO'` con tu host y puerto, y copia las líneas de clave, omitiendo los comentarios que comienzan con `#`. Para el puerto por defecto (`22`), usa `ssh-keygen -F 'HOST'`.

5. Ejecuta el workflow otra vez con **Run workflow** en `main`. La tarea **Trigger Dokploy over SSH** debe terminar correctamente y debe aparecer un despliegue nuevo en **frontend → Deployments**. Los siguientes pushes a `main` iniciarán el mismo flujo.

GitHub Actions conecta por SSH. El comando del servidor llama a la API de Dokploy en `127.0.0.1:3000`, por lo que este método mantiene el panel privado y usa la API para iniciar el despliegue. Docker necesita acceso a Docker Hub para descargar las capas.

