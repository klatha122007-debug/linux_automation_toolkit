#!/bin/bash

while true
do
    clear

    echo "=================================="
    echo "         FILE ENCRYPTOR"
    echo "=================================="
    echo "1. Encrypt File"
    echo "2. Decrypt File"
    echo "3. Exit"
    echo "=================================="

    read -p "Enter your choice: " choice

    case $choice in

        1)
            read -p "Enter file name: " filename

            if [ -f "$filename" ]; then

                openssl enc -aes-256-cbc -pbkdf2 -salt \
                -in "$filename" -out "$filename.enc"

                if [ $? -eq 0 ]; then
                    echo "File encrypted successfully!"
                    echo "Output: $filename.enc"
                else
                    echo "Encryption failed!"
                fi

            else
                echo "File not found!"
            fi
            ;;

        2)
            read -p "Enter encrypted file name: " filename

            if [[ "$filename" == *.enc && -f "$filename" ]]; then

                output="${filename%.enc}"

                if [ -e "$output" ]; then
                    echo "Original file already exists!"
                    echo "Choose another output name."
                    read -p "Enter output file name: " output
                fi

                openssl enc -d -aes-256-cbc -pbkdf2 \
                -in "$filename" -out "$output"

                if [ $? -eq 0 ]; then
                    echo "File decrypted successfully!"
                    echo "Output: $output"
                else
                    echo "Decryption failed! Check your password."
                    rm -f "$output"
                fi

            else
                echo "Encrypted file not found or invalid!"
            fi
            ;;

        3)
            echo "Thank you!"
            exit 0
            ;;

        *)
            echo "Invalid choice!"
            ;;

    esac

    echo ""
    read -p "Press Enter to continue..."

done
