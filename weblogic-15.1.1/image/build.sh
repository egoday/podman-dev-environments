#!/bin/bash
set -euo pipefail

IMAGE_NAME="egoday-weblogic:15.1.1.0"

usage() {
  echo "Uso: $0 [--image-name <nombre_de_la_imagen>] [--help]"
  echo ""
  echo "Opciones:"
  echo " --image-name Nombre de la imagen a construir (por defecto '$IMAGE_NAME')."
  echo " -h, --help Mostrar esta ayuda."
}

OPTIONS=$(getopt --name "$0" --long image-name:,help --options h -- "$@")
eval set -- "$OPTIONS"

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
  esac
done

if [ "$#" -ne 0 ]; then
  usage >&2
  exit 1
fi

cd -- "$(dirname -- "$0")"
echo "Construyendo la imagen de WebLogic $IMAGE_NAME con WebLogic Server 15.1.1.0"
# El formato Docker conserva el HEALTHCHECK de la imagen de Oracle.
podman build --format docker -t "$IMAGE_NAME" .
