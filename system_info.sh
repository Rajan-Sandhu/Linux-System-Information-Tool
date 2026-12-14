#!/bin/bash

# ==============================
# LINUX SYSTEM INFORMATION TOOL
# Version: 1.0
# ==============================

clear
echo
echo "======================================================================================"
echo "                            LINUX SYSTEM INFORMATION TOOL                             "
echo "======================================================================================"
echo
echo "Report Date: $(date)"
echo

echo "-----------------------------------SYSTEM DETAILS-------------------------------------"
echo
echo "Hostname: $(hostname)"
echo "Username: $(whoami)"
echo "Operating System: $(grep '^PRETTY_NAME=' /etc/os-release | cut -d '"' -f 2)"
echo "Kernel Version: $(uname -r)"
echo

echo "------------------------------------CPU DETAILS---------------------------------------"
echo
echo "CPU Model: $(grep -m1 'model name' /proc/cpuinfo | cut -d ':' -f 2)"
echo "CPU Cores: $(nproc)"
echo 

echo "-----------------------------------MEMORY DETAILS-------------------------------------"
echo
free -h 
echo

echo "------------------------------------DISK DETAILS--------------------------------------"
echo
df -h /
echo

echo "-----------------------------------NETWORK DETAILS------------------------------------"
echo
echo " IP Address: $(hostname -I)"
echo
echo " Network Interfaces:"
ip -brief address
echo

echo "------------------------------------SYSTEM UPDATE-------------------------------------"
echo
uptime -p
echo

echo "======================================================================================"
echo "                              REPORT GENERATION COMPLETED                             "
echo "======================================================================================"
echo
