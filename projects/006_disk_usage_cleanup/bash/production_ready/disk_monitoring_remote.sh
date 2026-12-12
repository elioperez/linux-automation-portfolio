## Disk Monitoring
# This is one of the most useful Linux administration automations.

#!/bin/bash

while read -r server
do
    echo "======================================"
    echo "[INFO]: CONNECTING TO $server"
    echo "[INFO]: CHECKING SSH ACCESS..."
    if ssh -n -o connecttimeout=5 "$server" "hostname" &>/dev/null
        then
            echo "[OK SSH]: $server"
            # Check device-backed filesystem usage.
            # Verifica el uso de los sistemas de archivos respaldados por dispositivos.
            ssh -n "$server" '
                # Define the warning threshold.
                # Define el umbral de advertencia.
                WARNING=80

                # Define the critical threshold.
                # Define el umbral crítico.
                CRITICAL=90

                df -hP | grep "^/dev/" | awk "{print \$1, \$5, \$6}" |
                while read -r filesystem usage mountpoint
                    do
                        # Remove the percentage symbol from the usage value.
                        # Elimina el símbolo de porcentaje del valor de uso.
                        usage=${usage%\%}

                        # Check whether usage has reached the critical threshold.
                        # Verifica si el uso alcanzó el umbral crítico.
                        if [ "$usage" -ge  "$CRITICAL" ]
                            then
                                echo "[CRITICAL] $filesystem mounted on $mountpoint is ${usage}% full"
                        # Check whether usage has reached the warning threshold.
                        # Verifica si el uso alcanzó el umbral de advertencia.
                        
                        elif [ "$usage" -ge "$WARNING" ]
                            then
                                echo "[WARNING] $filesystem mounted on $mountpoint is ${usage}% full"

                        else
                             echo "[OK] $filesystem mounted on $mountpoint is ${usage}% full"
                        fi
                    done

            '
        
        else
        echo "[ERROR SSH]: $server"
    fi
done < servers.txt