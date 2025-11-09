#!/bin/bash

while true; do
  clear
  echo "=============================="
  echo "     SYSTEM TOOLKIT MENU"
  echo "=============================="
  echo "1) Run Backup"
  echo "2) Monitor Logs"
  echo "3) System Update & Cleanup"
  echo "4) Exit"
  echo "=============================="
  read -p "Enter choice: " choice

  case $choice in
    1) ./backup.sh ;;
    2) ./log_monitor.sh ;;
    3) ./system_update_and_cleanup.sh ;;
    4) echo "Goodbye!"; exit 0 ;;
    *) echo "Invalid option!"; sleep 1 ;;
  esac
done

