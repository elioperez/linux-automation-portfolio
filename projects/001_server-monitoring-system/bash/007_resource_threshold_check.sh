#!/bin/bash

# ==========================================================
# Project 001 - Resource Threshold Check
# Proyecto 001 - Verificación de Umbrales de Recursos
# ==========================================================

# Define monitoring thresholds.
# Define los umbrales de monitoreo.

CPU_WARNING=80
MEMORY_WARNING=80
DISK_WARNING=85

# Define the output directory.
# Define el directorio de salida.

OUTPUT_DIR="../output"

# Create the output directory if it does not exist.
# Crea el directorio de salida si no existe.

mkdir -p "$OUTPUT_DIR"

# Generate a timestamp for the report.
# Genera una marca de tiempo para el reporte.

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

# Get CPU usage.
# Obtiene el uso de CPU.

CPU_USAGE=$(top -bn1 | awk '/Cpu\(s\)/ {print 100 - $8}' | cut -d. -f1)

# Get memory usage percentage.
# Obtiene el porcentaje de uso de memoria.

MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')

# Get root filesystem usage.
# Obtiene el uso del sistema de archivos raíz.

DISK_USAGE=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')

# Determine CPU status.
# Determina el estado de CPU.

if [ "$CPU_USAGE" -ge "$CPU_WARNING" ]; then
    CPU_STATUS="WARNING"
else
    CPU_STATUS="OK"
fi

# Determine memory status.
# Determina el estado de memoria.

if [ "$MEMORY_USAGE" -ge "$MEMORY_WARNING" ]; then
    MEMORY_STATUS="WARNING"
else
    MEMORY_STATUS="OK"
fi

# Determine disk status.
# Determina el estado del disco.

if [ "$DISK_USAGE" -ge "$DISK_WARNING" ]; then
    DISK_STATUS="WARNING"
else
    DISK_STATUS="OK"
fi

# Display the monitoring result.
# Muestra el resultado del monitoreo.

echo "=========================================================="
echo "RESOURCE THRESHOLD CHECK"
echo "=========================================================="
echo "Timestamp: $TIMESTAMP"
echo "Hostname:  $(hostname)"
echo
echo "CPU Usage:    ${CPU_USAGE}%    [$CPU_STATUS]"
echo "Memory Usage: ${MEMORY_USAGE}%    [$MEMORY_STATUS]"
echo "Disk Usage:   ${DISK_USAGE}%    [$DISK_STATUS]"
echo

# Save structured results.
# Guarda resultados estructurados.

{
    echo "timestamp,hostname,cpu_usage,cpu_status,memory_usage,memory_status,disk_usage,disk_status"
    echo "$TIMESTAMP,$(hostname),$CPU_USAGE,$CPU_STATUS,$MEMORY_USAGE,$MEMORY_STATUS,$DISK_USAGE,$DISK_STATUS"
} > "$OUTPUT_DIR/resource_threshold_report.csv"

echo "Report saved to:"
echo "$OUTPUT_DIR/resource_threshold_report.csv"
