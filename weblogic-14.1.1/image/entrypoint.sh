#!/bin/bash
set -e

WLS_HOME=/u01/oracle/
BASE_DOMAIN=/u01/oracle/user_projects/domains/base_domain

# Añadimos librerías adicionales al classpath de WebLogic Server
if [ -d "/extra-libs" ]; then
    echo "Añadiendo librerías adicionales al classpath de WebLogic Server..."
    cp /extra-libs/*.jar $BASE_DOMAIN/lib/
fi

# Copiamos almacenes SSL

echo "Copiando almacenes SSL"

cp /shared/trust/DemoTrust.jks $WLS_HOME/wlserver/server/lib/
cp /shared/trust/DemoIdentity.jks $BASE_DOMAIN/security/

# Aplicar configuración de DataSources usando WLST
if [ -d "/datasources" ]; then
    for ds_file in /datasources/*.py; do
        if [ -f "$ds_file" ]; then
            echo "Aplicando configuración de DataSource desde $ds_file..."
            $WLS_HOME/oracle_common/common/bin/wlst.sh "$ds_file"
        fi
    done
fi

# Ejecutamos el comando original de WebLogic Server
echo "Iniciando WebLogic Server..."
exec "$@"
