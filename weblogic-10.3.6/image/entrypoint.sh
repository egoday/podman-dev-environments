#!/bin/bash
set -e

WLS_HOME=/root/Oracle/Middleware/wlserver_10.3
BASE_DOMAIN=/root/Oracle/Middleware/user_projects/domains/base_domain

# Añadimos librerías adicionales al classpath de WebLogic Server
if [ -d "/extra-libs" ]; then
    echo "Añadiendo librerías adicionales al classpath de WebLogic Server..."
    cp /extra-libs/*.jar $BASE_DOMAIN/lib/
fi

# Aplicar configuración de DataSources usando WLST
if [ -d "/datasources" ]; then
    for ds_file in /datasources/*.py; do
        if [ -f "$ds_file" ]; then
            echo "Aplicando configuración de DataSource desde $ds_file..."
            $WLS_HOME/common/bin/wlst.sh "$ds_file"
        fi
    done
fi

# Ejecutamos el comando original de WebLogic Server
echo "Iniciando WebLogic Server..."
exec "$@"