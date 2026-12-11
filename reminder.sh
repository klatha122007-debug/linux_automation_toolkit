#!/bin/bash

clear

echo "=================================="
echo "         SIMPLE REMINDER"
echo "=================================="

echo ""

read -p "What should I remind you? " message

read -p "After how many seconds? " seconds

if [[ -z "$message" || ! "$seconds" =~ ^[0-9]+$ ]]; then
    echo "Invalid input!"
    exit 1
fi

echo ""
echo "Reminder set successfully!"
echo "Waiting for $seconds seconds..."

sleep "$seconds"

echo ""
echo "=================================="
echo "          YOUR REMINDER"
echo "=================================="
echo "$message"
echo "=================================="
