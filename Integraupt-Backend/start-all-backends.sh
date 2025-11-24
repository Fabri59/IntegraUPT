#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="$ROOT_DIR/.logs"
mkdir -p "$LOG_DIR"

declare -a SERVICES=()
while IFS= read -r dir; do
  SERVICES+=("$dir")
done < <(find "$ROOT_DIR" \
  -mindepth 1 -maxdepth 1 -type d \
  -name 'Backend*' ! -name 'BackendGoogle' \
  -exec test -f '{}/pom.xml' \; -print | sort)

if [ ${#SERVICES[@]} -eq 0 ]; then
  echo "No se encontraron servicios backend con pom.xml en $ROOT_DIR" >&2
  exit 1
fi

pids=()
service_names=()

cleanup() {
  trap - INT TERM
  set +e
  echo "\nDeteniendo servicios..."
  for pid in "${pids[@]}"; do
    if kill -0 "$pid" 2>/dev/null; then
      kill "$pid" 2>/dev/null || true
    fi
  done
  wait
}

trap cleanup INT TERM

echo "Iniciando ${#SERVICES[@]} servicios backend (excepto BackendGoogle)..."


for service_dir in "${SERVICES[@]}"; do
  service_name="$(basename "$service_dir")"
  log_file="$LOG_DIR/${service_name}.log"
  echo "Lanzando $service_name (logs: $log_file)"
  (
    cd "$service_dir"
    mvn -DskipTests spring-boot:run
  ) &> "$log_file" &
  pid=$!
  pids+=("$pid")
  service_names+=("$service_name")
  echo "  → $service_name iniciado con PID $pid"
done

echo "Todos los servicios fueron lanzados. Presiona Ctrl+C para detenerlos."

set +e
wait -n "${pids[@]}"
status=$?
if [ $status -ne 0 ]; then
  echo "Un servicio finalizó con estado $status."
fi
cleanup
exit $status