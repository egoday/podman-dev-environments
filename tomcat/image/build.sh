#!/bin/bash

usage() {
  echo "Uso: $0 [--tomcat-version <version_de_tomcat>] [--image-name <nombre_de_la_imagen>] [--help]"
  echo ""
  echo "Opciones:"
  echo " --tomcat-version Versión de Tomcat a usar (por defecto, 8.5.99)."
  echo " --image-name Nombre de la imagen a construir (por defecto 'egoday-tomcat8:8.5.99')."
  echo " -h, --help Mostrar esta ayuda."
}

set -euo pipefail

LONGOPTS=tomcat-version:,image-name:,help
OPTIONS=$(getopt --name "$0" --long "$LONGOPTS" --options h -- "$@")

if [ $? -ne 0 ]; then
  echo "Argumentos incorrectos"
  usage
  exit 1
fi

eval set -- "$OPTIONS"

TOMCAT_VERSION="8.5.99"
IMAGE_NAME="egoday-tomcat8:8.5.99"

while true; do
  case "$1" in
    --tomcat-version)
      TOMCAT_VERSION="$2"
      shift 2
      ;;
    --image-name)
      IMAGE_NAME="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    --)
      shift
      break
      ;;
    *)
      echo "Error interno, opción no reconocida: $1"
      exit 1
      ;;
  esac
done

echo "Construyendo la imagen de Tomcat $IMAGE_NAME con Tomcat versión $TOMCAT_VERSION"
echo ""
echo ""

podman build -t $IMAGE_NAME --build-arg TOMCAT_VERSION=$TOMCAT_VERSION .

echo ""
echo "Imagen $IMAGE_NAME construida exitosamente con Tomcat versión $TOMCAT_VERSION"
echo ""