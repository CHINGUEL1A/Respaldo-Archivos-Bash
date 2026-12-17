#!/usr/bin/env bash
set -Eeuo pipefail

usage() {
  echo "Uso: bash backup.sh CARPETA_ORIGEN [CARPETA_DESTINO]" >&2
  echo "Ejemplo: bash backup.sh ./documentos ./respaldos" >&2
}

if [[ $# -lt 1 || $# -gt 2 ]]; then
  usage
  exit 2
fi

source_input=$1
if [[ $# -eq 2 ]]; then
  backup_input=$2
else
  backup_input="$PWD/respaldos"
fi

if [[ ! -d "$source_input" ]]; then
  echo "Error: la carpeta de origen no existe: $source_input" >&2
  exit 1
fi

source_abs=$(cd -- "$source_input" && pwd -P)
mkdir -p -- "$backup_input"
backup_abs=$(cd -- "$backup_input" && pwd -P)

case "$backup_abs/" in
  "$source_abs/"*)
    echo "Error: la carpeta de respaldo debe estar fuera del origen." >&2
    exit 1
    ;;
esac

source_parent=$(dirname -- "$source_abs")
source_name=$(basename -- "$source_abs")
timestamp=$(date +"%Y%m%d_%H%M%S")
archive_path="$backup_abs/$source_name"_"$timestamp"_$$.tar.gz

tar -czf "$archive_path" -C "$source_parent" -- "$source_name"
echo "Respaldo creado: $archive_path"
