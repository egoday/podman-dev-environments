#!/bin/bash

usage() {
  echo "Uso: $0 [--image-name <nombre_de_la_imagen>] [--help]"
  echo ""
  echo "Opciones:"
  echo " --image-name Nombre de la imagen a construir (por defecto 'egoday-weblogic:14.1.1.0')."
  echo " -h, --help Mostrar esta ayuda."
}

set -euo pipefail

LONGOPTS=image-name:,help
OPTIONS=$(getopt --name "$0" --long "$LONGOPTS" --options h -- "$@")

if [ $? -ne 0 ]; then
  echo "Argumentos incorrectos"
  usage
  exit 1
fi

eval set -- "$OPTIONS"

IMAGE_NAME="egoday-weblogic:14.1.1.0"

while true; do
  case "$1" in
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

echo "Construyendo la imagen de WebLogic $IMAGE_NAME con WebLogic Server versión 14.1.1.0"
echo ""
echo ""

podman build -t $IMAGE_NAME .

echo ""
echo "Imagen $IMAGE_NAME construida exitosamente con WebLogic Server versión 14.1.1.0"
echo ""