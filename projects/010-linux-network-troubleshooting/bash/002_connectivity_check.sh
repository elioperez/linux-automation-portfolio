#!/bin/bash

# Linux Connectivity Check
# Verificación de conectividad de Linux

echo "========================================"
echo " Linux Connectivity Check"
echo " Verificación de Conectividad de Linux"
echo "========================================"

while read -r server
do
    ssh -n "${server}" '
        # Define the external destination used for connectivity testing
        # Definir el destino externo utilizado para probar la conectividad

        EXTERNAL_IP="1.1.1.1"

        # Define a remote Linux host for the connectivity test
        # Definir un host Linux remoto para la prueba de conectividad

        REMOTE_HOST="192.168.56.122"

        # Display the local hostname
        # Mostrar el nombre del host local

        echo
        echo "Local Host:"
        echo "Host local:"
        hostname

        # Test the local TCP/IP stack
        # Probar la pila TCP/IP local

        echo
        echo "Test 1 - Localhost Connectivity"
        echo "Prueba 1 - Conectividad con localhost"

        if ping -c 2 -W 2 127.0.0.1 >/dev/null 2>&1; then
            echo "PASS: Localhost is reachable."
            echo "PASS: Localhost es alcanzable."
        else
            echo "FAIL: Localhost is not reachable."
            echo "FAIL: Localhost no es alcanzable."
        fi

        # Identify the default gateway
        # Identificar la puerta de enlace predeterminada

        GATEWAY=$(ip route | awk "/^default/ {print \$3; exit}")

        echo
        echo "Default Gateway:"
        echo "Puerta de enlace predeterminada:"

        if [ -n "$GATEWAY" ]; then
            echo "$GATEWAY"
        else
            echo "No default gateway detected."
            echo "No se detectó una puerta de enlace predeterminada."
        fi

        # Test connectivity to the default gateway
        # Probar la conectividad con la puerta de enlace predeterminada

        echo
        echo "Test 2 - Default Gateway Connectivity"
        echo "Prueba 2 - Conectividad con la puerta de enlace"

        if [ -n "$GATEWAY" ]; then

            if ping -c 2 -W 2 "$GATEWAY" >/dev/null 2>&1; then
                echo "PASS: Default gateway is reachable."
                echo "PASS: La puerta de enlace es alcanzable."
            else
                echo "FAIL: Default gateway is not reachable."
                echo "FAIL: La puerta de enlace no es alcanzable."
            fi

        else
            echo "SKIP: No default gateway available for testing."
            echo "OMITIDO: No hay puerta de enlace disponible para la prueba."
        fi

        # Test connectivity to a remote Linux host
        # Probar la conectividad con un host Linux remoto

        echo
        echo "Test 3 - Remote Linux Host Connectivity"
        echo "Prueba 3 - Conectividad con un host Linux remoto"

        echo "Remote Host:"
        echo "Host remoto:"
        echo "$REMOTE_HOST"

        if ping -c 2 -W 2 "$REMOTE_HOST" >/dev/null 2>&1; then
            echo "PASS: Remote Linux host is reachable."
            echo "PASS: El host Linux remoto es alcanzable."
        else
            echo "FAIL: Remote Linux host is not reachable."
            echo "FAIL: El host Linux remoto no es alcanzable."
        fi

        # Test connectivity to an external IP address
        # Probar la conectividad con una dirección IP externa

        echo
        echo "Test 4 - External Connectivity"
        echo "Prueba 4 - Conectividad externa"

        echo "External Destination:"
        echo "Destino externo:"
        echo "$EXTERNAL_IP"

        if ping -c 2 -W 2 "$EXTERNAL_IP" >/dev/null 2>&1; then
            echo "PASS: External destination is reachable."
            echo "PASS: El destino externo es alcanzable."
        else
            echo "FAIL: External destination is not reachable."
            echo "FAIL: El destino externo no es alcanzable."
        fi

        # Display the final connectivity test status
        # Mostrar el estado final de las pruebas de conectividad

        echo
        echo "========================================"
        echo " Connectivity testing completed."
        echo " Pruebas de conectividad completadas."
        echo "========================================"

    
    '
done < servers.txt