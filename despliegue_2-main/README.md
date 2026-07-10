#3 MiCV - Proyecto de despliegue

Aplicación PHP para administrar CVs con entorno contenerizado.

![CI](https://github.com/OWNER/REPO/actions/workflows/ci.yml/badge.svg)

#3 Estructura del repositorio

- `index.php` - Página de inicio
- `catalogo.php` - Página de plantillas
- `conexion.php` - Configuración de MySQL
- `health.php` - Endpoint de salud
- `Dockerfile` - Imagen para la aplicación PHP
- `docker-compose.yml` - Orquestación con web y base de datos
- `.env.example` - Variables de entorno de ejemplo
- `.gitignore` - Archivos ignorados por Git

## Requisitos

- Docker
- Docker Compose

## Uso local

1. Copiar el archivo de ejemplo a `.env`

   ```bash
   cp .env.example .env
   ```

2. Construir y levantar los servicios:

   ```bash
   docker compose up --build
   ```

3. Acceder en el navegador:

   ```text
   http://localhost:8080
   ```

4. Verificar healthcheck:

   ```bash
   curl http://localhost:8080/health
   ```

   ## CI

   Se incluye un workflow de GitHub Actions en `.github/workflows/ci.yml` que realiza:
   - Checkout
   - Validación rápida de sintaxis PHP (`php -l`)
   - Construcción de la imagen Docker y verificación del endpoint `/health`

   Reemplaza `OWNER/REPO` en la URL del badge por tu usuario/organización y repositorio para que el badge funcione.

## Seguridad

- No subir `.env`
- Usar `.env.example`
- No exponer puertos innecesarios
- Las credenciales de MySQL están en variables de entorno, no en la aplicación

## Observabilidad

- Endpoint `/health.php` responde estado 200 con JSON
- Los logs de Apache y MySQL se revisan en contenedores con `docker compose logs`

## Rollback

Estrategia básica de rollback:

- Usar la última imagen conocida buena
- Volver a la versión anterior con:

  ```bash
  docker compose down
  docker compose up --build
  ```

- Criterio de rollback: fallo en healthcheck, error 500 en la app o pérdida de datos en la base de datos.

## Pipeline CI

- `checkout`
- `php -l` validación de sintaxis
- `docker build`

## Notas

- Ajustar `conexion.php` si usas otra base de datos o credenciales.
- Para producción, reemplazar `example` por secretos seguros y no montar la aplicación con `volumes`.
