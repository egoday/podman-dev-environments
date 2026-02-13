#!/bin/bash

echo "Iniciando el contenedor de JBoss EAP ${JBOSS_VERSION}..."
env

# Si se han proporcionado variables de entorno para el usuario, las configuramos
if [ -n "$JBOSS_USER" ] && [ -n "$JBOSS_PASS" ]; then
    echo "Configurando usuario de administración: $JBOSS_USER"
    $JBOSS_HOME/bin/add-user.sh $JBOSS_USER $JBOSS_PASS --silent
else
    echo "No se han proporcionado credenciales de usuario. Se recomienda configurar JBOSS_USER y JBOSS_PASS para la administración."
fi

# Si tenemos modulos personalizados, los copiamos al directorio de módulos de JBoss
if [ -d "/custom-modules" ]; then
    echo "Copiando módulos personalizados..."
    cp -r /custom-modules/* $JBOSS_HOME/modules/
fi

# Ejecutamos el comando principal de JBoss (pasado por CMD en el Dockerfile)
exec "$@"