#!/bin/bash

clear

echo "=================================="
echo "       SIMPLE FILE DOWNLOADER"
echo "=================================="

read -p "Enter file URL: " url

if [[ -z "$url" ]]; then
    echo "Error: URL cannot be empty!"
    exit 1
fi

echo ""
echo "Starting Download..."

wget -c "$url"

if [ $? -eq 0 ]; then
    echo ""
    echo "=================================="
    echo "File Downloaded Successfully!"
    echo "=================================="
else
    echo ""
    echo "Download Failed!"
    echo "Please check the URL and try again."
fi
