#!/bin/bash

# Linux Network Baseline
# Línea base de red de Linux

# Display the system hostname
# Mostrar el nombre del sistema

while read -r server 
do
    echo "========================================"
    echo " Linux Network Baseline"
    echo " Línea Base de Red de Linux"
    echo "========================================"

    ssh -n "${server}" '
        echo
        echo "Hostname:"
        echo "Nombre del sistema:"
        hostname


        # Display network interfaces and IP addresses
        # Mostrar las interfaces de red y las direcciones IP

        echo
        echo "Network Interfaces and IP Addresses:"
        echo "Interfaces de red y direcciones IP:"
        ip -br addr show


        # Display the routing table
        # Mostrar la tabla de enrutamiento

        echo
        echo "Routing Table:"
        echo "Tabla de enrutamiento:"
        ip route


        # Display DNS resolver configuration
        # Mostrar la configuración del resolvedor DNS

        echo
        echo "DNS Configuration:"
        echo "Configuración DNS:"

        if command -v resolvectl >/dev/null 2>&1; then
            resolvectl status
        else
            cat /etc/resolv.conf
        fi


        # Display listening TCP and UDP sockets
        # Mostrar los sockets TCP y UDP en escucha

        echo
        echo "Listening TCP/UDP Sockets:"
        echo "Sockets TCP/UDP en escucha:"
        ss -tuln


        # Display a final baseline message
        # Mostrar un mensaje final de la línea base

        echo
        echo "========================================"
        echo " Network baseline collection completed."
        echo " Recolección de línea base completada."
        echo "========================================"
    '
done < servers.txt