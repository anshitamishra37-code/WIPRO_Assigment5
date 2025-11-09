#!/bin/bash

echo "=============================="
echo "  SYSTEM UPDATE & CLEANUP"
echo "=============================="
echo "1) Update package list"
echo "2) Upgrade all packages"
echo "3) Remove unused packages"
echo "4) Clean package cache"
echo "5) Exit"
echo "=============================="
read -p "Enter your choice: " choice

case $choice in
  1)
    echo "Updating package list..."
    sudo apt update -y
    ;;
  2)
    echo "Upgrading packages..."
    sudo apt upgrade -y
    ;;
  3)
    echo "Removing unused packages..."
    sudo apt autoremove -y
    ;;
  4)
    echo "Cleaning package cache..."
    sudo apt clean
    ;;
  5)
    echo "Exiting..."
    exit 0
    ;;
  *)
    echo "Invalid option!"
    ;;
esac

