#!/bin/bash
while true
do
    echo "1. List files"
    echo "2. Create file"
    echo "3. Copy file"
    echo "4. Move file"
    echo "5. Delete file"
    echo "6. Exit"
    read -p "Enter choice: " choice
    case $choice in
        1)
            ls
            ;;
        2)
            read -p "Enter file name: " filename
            touch "$filename"
            echo "File created"
            ;;
        3)
            read -p "Enter source file name: " source
            read -p "Enter destination file name: " destination
            cp "$source" "$destination"
            echo "File copied"
            ;;
        4)
            read -p "Enter source file name: " source
            read -p "Enter destination file name: " destination
            mv "$source" "$destination"
            echo "File moved"
            ;;
        5)
            read -p "Enter file name: " filename
            rm -i "$filename"
            echo "File deleted"
            ;;
        6)
            echo "Exiting"
            break
            ;;
        *)
            echo "Invalid choice"
            ;;
    esac
done
