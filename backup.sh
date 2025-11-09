#!/bin/bash

backup_dir="/mnt/backups"
src_dir="/home"
timestamp=$(date +"%Y%m%d_%H%M%S")
backup_file="$backup_dir/backup_$timestamp.tar.gz"

mkdir -p "$backup_dir"

echo "=============================="
echo "       SYSTEM BACKUP"
echo "=============================="
echo "1) Backup home directory"
echo "2) Backup custom directory"
echo "3) Exit"
echo "=============================="
read -p "Enter your choice: " choice

case $choice in
  1)
    echo "Backing up /home ..."
    tar -czf "$backup_file" "$src_dir" >/dev/null 2>&1
    echo "Backup completed: $backup_file"
    ;;
  2)
    read -p "Enter directory path to backup: " custom_dir
    if [ -d "$custom_dir" ]; then
      backup_file="$backup_dir/custom_backup_$timestamp.tar.gz"
      tar -czf "$backup_file" "$custom_dir" >/dev/null 2>&1
      echo "Backup completed: $backup_file"
    else
      echo "Invalid directory!"
    fi
    ;;
  3)
    echo "Exiting backup script..."
    exit 0
    ;;
  *)
    echo "Invalid choice!"
    ;;
esac

