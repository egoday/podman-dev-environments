#!/bin/bash
set -e

# Un montaje vacío no requiere copiar librerías ni ejecutar WLST.
shopt -s nullglob
extra_libs=(/extra-libs/*.jar)
if [ "${#extra_libs[@]}" -gt 0 ]; then
    echo "Añadiendo librerías adicionales al classpath de WebLogic Server..."
    cp -- "${extra_libs[@]}" "$DOMAIN_HOME/lib/"
fi

# Conservamos los almacenes generados para el dominio si no se aportan otros.
for keystore in /shared/trust/Demo{Identity,Trust}.p12; do
    if [ -f "$keystore" ]; then
        cp -- "$keystore" "$DOMAIN_HOME/security/"
    fi
done

for ds_file in /datasources/*.py; do
    echo "Aplicando configuración de DataSource desde $ds_file..."
    "$ORACLE_HOME/oracle_common/common/bin/wlst.sh" "$ds_file"
done

echo "Iniciando WebLogic Server..."
exec "$@"
