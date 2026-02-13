#!/bin/bash

usage() {
  echo "Uso: $0 [--jboss-version <version_de_jboss>] [--image-name <nombre_de_la_imagen>] [--help]"
  echo ""
  echo "Opciones:"
  echo " --jboss-version Versión de JBoss a usar (por defecto, 7.2.0)."
  echo " --image-name Nombre de la imagen a construir (por defecto 'egoday-jboss-eap:7.2.0')."
  echo " -h, --help Mostrar esta ayuda."
}

set -euo pipefail

LONGOPTS=jboss-version:,image-name:,help
OPTIONS=$(getopt --name "$0" --long "$LONGOPTS" --options h -- "$@")

if [ $? -ne 0 ]; then
  echo "Argumentos incorrectos"
  usage
  exit 1
fi

eval set -- "$OPTIONS"

JBOSS_VERSION="7.2.0"
IMAGE_NAME="egoday-jboss-eap:7.2.0"

while true; do
  case "$1" in
    --jboss-version)
      JBOSS_VERSION="$2"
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

echo "Construyendo la imagen de JBoss $IMAGE_NAME con JBoss versión $JBOSS_VERSION"
echo ""
echo ""

podman build -t $IMAGE_NAME --build-arg JBOSS_VERSION=$JBOSS_VERSION .

echo ""
echo "Imagen $IMAGE_NAME construida exitosamente con JBoss versión $JBOSS_VERSION"
echo ""