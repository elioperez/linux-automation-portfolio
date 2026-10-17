#!/bin/bash

# Read each server from the servers.txt file.
# Lee cada servidor desde el archivo servers.txt.
while read -r server
do
    echo "================================================"
    echo "CREATING dev USERS on ${server}"

    # Connect to the remote Linux server and execute the user provisioning commands.
    # Se conecta al servidor Linux remoto y ejecuta los comandos de aprovisionamiento de usuarios.
    ssh -n "$server" '

        # Generate user numbers from 01 to 50.
        # Genera números de usuario desde 01 hasta 50.
        for i in $(seq -w 1 50)
        do

            # Build the username: dev01, dev02 ... dev50.
            # Construye el nombre de usuario: dev01, dev02 ... dev50.
            username="dev$i"

            # Check whether the user already exists.
            # Verifica si el usuario ya existe.
            if id "$username" &>/dev/null
            then
                echo "[SKIP] $username already exists"

            else

                # Create the user with a home directory and Bash shell.
                # Crea el usuario con directorio personal y shell Bash.
                sudo useradd -m -s /bin/bash "$username"

                # Check whether useradd completed successfully.
                # Verifica si useradd terminó correctamente.
                if [ $? -eq 0 ]
                then
                    echo "[OK] $username created"
                else
                    echo "[ERROR] Failed to create $username"
                fi
            fi

        done
    '
done < servers.txt