#!/bin/bash

log_file="/var/log/syslog"

echo "=============================="
echo "       LOG MONITOR"
echo "=============================="
echo "1) View last 20 lines"
echo "2) Follow log live (Ctrl+C to stop)"
echo "3) Search for keyword"
echo "4) Exit"
echo "=============================="
read -p "Enter your choice: " choice

case $choice in
  1)
    tail -n 20 "$log_file"
    ;;
  2)
    tail -f "$log_file"
    ;;
  3)
    read -p "Enter keyword to search: " keyword
    grep -i "$keyword" "$log_file" | tail -n 20
    ;;
  4)
    echo "Exiting log monitor..."
    exit 0
    ;;
  *)
    echo "Invalid option!"
    ;;
esac

