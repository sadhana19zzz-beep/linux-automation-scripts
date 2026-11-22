#!/bin/bash

while true
do
    echo ""
    echo "=============================="
    echo "   LINUX AUTOMATION MENU"
    echo "=============================="
    echo "1. System Info"
    echo "2. Backup"
    echo "3. Disk Monitor"
    echo "4. Process Monitor"
    echo "5. Log Analysis"
    echo "6. Exit"
    echo "=============================="

    read -p "Enter your choice: " choice

    case $choice in
        1)
            ./system_info.sh
            ;;
        2)
            read -p "Enter folder path: " path
            ./backup.sh "$path"
            ;;
        3)
            ./disk_monitor.sh
            ;;
        4)
            ./process_monitor.sh
            ;;
        5)
            ./log_analysis.sh
            ;;
        6)
            echo "Exiting... Goodbye!"
            break
            ;;
        *)
            echo "Invalid option. Try again!"
            ;;
    esac
done