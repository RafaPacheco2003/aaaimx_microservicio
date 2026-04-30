#!/usr/bin/env bash
# -------------------------------------------------------
#  micro1.sh  —  Levanta o baja el microservicio micro1
#
#  REQUISITO: el stack principal (AAAIMX) debe estar
#  corriendo para que la red aaaimx-net exista.
#
#  Uso (desde la carpeta aaaimx_micro1/):
#    ./micro1.sh up      Construye imagen y levanta el servicio
#    ./micro1.sh down    Baja el contenedor
#    ./micro1.sh logs    Logs en tiempo real
#    ./micro1.sh rebuild Reconstruye la imagen sin caché
# -------------------------------------------------------

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

case "$1" in
  up)
    echo "Levantando micro1 en la red aaaimx-net..."
    docker compose up --build -d
    echo ""
    docker compose ps
    echo ""
    echo "  micro1  →  http://localhost:3000"
    echo "  via gateway  →  http://localhost:8080/micro1/**"
    ;;
  down)
    echo "Bajando micro1..."
    docker compose down
    echo "Listo."
    ;;
  logs)
    docker compose logs -f
    ;;
  rebuild)
    echo "Reconstruyendo micro1 sin cache..."
    docker compose build --no-cache
    docker compose up -d
    echo "Listo."
    ;;
  *)
    echo "Uso: $0 {up|down|logs|rebuild}"
    exit 1
    ;;
esac
