# Guion de presentación (7 minutos)

1. (0:00-0:30) Presentación: nombre del proyecto `MiCV` y problema que resuelve.
2. (0:30-1:30) Arquitectura y herramientas: PHP + Apache en contenedor, MySQL en servicio separado, Docker Compose, GitHub Actions.
3. (1:30-2:30) Repositorio y estructura: mostrar `index.php`, `conexion.php`, `health.php`, `Dockerfile`, `docker-compose.yml`, `.env.example`.
4. (2:30-3:30) Docker / Compose: explicar `Dockerfile`, volumenes en desarrollo, healthcheck en `docker-compose.yml`.
5. (3:30-4:30) Pipeline y automatización: explicar `/.github/workflows/ci.yml` (checkout, php -l, docker build, healthcheck).
6. (4:30-5:30) Seguridad y observabilidad: `.env.example`, `.gitignore`, no subir `.env`, revisar logs con `docker compose logs`, endpoint `/health`.
7. (5:30-6:30) Rollback: `rollback.sh` (detener, levantar versión conocida), criterio de activación (healthcheck fallando, errores 500, pérdida de datos).
8. (6:30-7:00) Conclusiones y mejoras futuras: hardening, orquestación en Kubernetes, monitorización (Prometheus) y backup de BD.

Checklist de evidencia a compartir:
- URL del repositorio
- `README.md` completo
- Demostración local: `docker compose up --build`
- Mostrar logs y `curl /health`
- Mostrar pipeline en GitHub Actions (ejecución exitosa)
- Mostrar `rollback.sh` funcionando (explicación)
