#!/bin/bash
set -e

echo "Ejecutando el entrypoint de WebLogic Server..."
env

# Ejecutamos el comando original de WebLogic Server
echo "Iniciando WebLogic Server..."
exec "$@"