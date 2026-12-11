#!/bin/bash

while true
do
    clear

    echo "=================================="
    echo "        WIFI NETWORK VIEWER"
    echo "=================================="

    echo ""
    echo "1. List Saved WiFi Networks"
    echo "2. Show Connected WiFi"
    echo "3. Show Network Details"
    echo "4. Exit"

    echo ""
    read -p "Enter your choice: " choice

    case $choice in

        1)
            echo ""
            echo "Saved WiFi Networks:"
            nmcli -t -f NAME,TYPE connection show | grep ':802-11-wireless$'
            ;;

        2)
            echo ""
            echo "Currently Connected WiFi:"
            nmcli -t -f ACTIVE,NAME connection show --active
            ;;

        3)
            echo ""
            read -p "Enter WiFi network name: " wifi

            if nmcli connection show "$wifi" > /dev/null 2>&1
            then
                echo ""
                echo "Network Details:"
                nmcli connection show "$wifi" |
                grep -E 'connection.id|connection.type|802-11-wireless.ssid|802-11-wireless-security.key-mgmt'
            else
                echo "Network not found!"
            fi
            ;;

        4)
            echo "Exiting WiFi Viewer..."
            exit 0
            ;;

        *)
            echo "Invalid choice!"
            ;;

    esac

    echo ""
    read -p "Press Enter to continue..."

done
