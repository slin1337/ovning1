#!/bin/bash

echo "===== System information ====="
uname -a
echo ""

echo "===== Universiell crontab ====="
cat /etc/crontab
echo ""

echo "===== Lokal användares crontab ====="
crontab -l
echo ""

echo "===== Filer med SUID bit satt ====="
find / -perm -u=s -type f 2>/dev/null
echo ""

echo "===== Valfri programvara installerad (/opt) ====="
ls /opt
echo ""

echo "===== Användarnamn och grupper ======"
id
echo ""
