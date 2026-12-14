#!/bin/bash
set -e

# Un montaje vacío no requiere copiar librerías ni ejecutar WLST.
shopt -s nullglob
extra_libs=(/extra-libs/*.jar)
if [ "${#extra_libs[@]}" -gt 0 ]; then
    echo "Añadiendo librerías adicionales al classpath de WebLogic Server..."
    cp -- "${extra_libs[@]}" "$DOMAIN_HOME/lib/"
fi

# La identidad creada durante el build contiene el hostname temporal del build.
# Regeneramos solo la identidad de demostración, conservando la CA del dominio.
# El subshell evita alterar el entorno de arranque al cargar setWLSEnv.sh.
if [ ! -f /shared/trust/DemoIdentity.p12 ]; then
    echo "Generando identidad SSL de demostración para el contenedor actual..."
    (
        source "$ORACLE_HOME/wlserver/server/bin/setWLSEnv.sh" >/dev/null
        "$JAVA_HOME/bin/java" utils.DemoCertGen -domain "$DOMAIN_HOME" -genIDOnly
    )
fi

# Los almacenes aportados por el usuario tienen prioridad y no se regeneran.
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
