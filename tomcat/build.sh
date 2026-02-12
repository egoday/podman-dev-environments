#!/bin/bash

CONFIG_PATH=./.config

IMAGE_NAME=${IMAGE_NAME:-egoday-tomcat8:8.5.99}

echo "Construyendo la imagen de Tomcat $IMAGE_NAME con la configuración personalizada..."
echo "Ruta del archivo de contexto y librerías adicionales: $CONFIG_PATH"
echo ""
echo ""

podman build -t $IMAGE_NAME --build-arg CONFIG_PATH=$CONFIG_PATH .