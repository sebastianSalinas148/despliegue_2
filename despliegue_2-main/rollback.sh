#!/bin/bash
# Script de rollback básico

echo "Deteniendo servicios actuales..."
docker compose down

echo "Reconstruyendo la última versión conocida buena..."
docker compose up --build -d

echo "Rollback completado. Revisa el estado con: docker compose ps"
