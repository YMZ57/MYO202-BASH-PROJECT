#!/bin/bash

# Ahmet Emin Yılmaz

# 2420191027

# Docker Temelleri

# https://www.btkakademi.gov.tr/portal/certificate/validate?certificateId=GoDfmPwaW6

# Siber Güvenlikte Linux İşletim Sistemleri

# https://www.btkakademi.gov.tr/portal/certificate/validate?certificateId=lK1hwq4MAb

# Linux Bash Script Eğitimi

# https://credsverse.com/credentials/e5bb0d2b-d4d0-40fc-8d5e-87cc22cfefb5

LOG_FILE="report.log"

echo "===== RAPOR BASLANGICI =====" > "$LOG_FILE"
date -Iseconds >> "$LOG_FILE"

echo "" >> "$LOG_FILE"
echo "===== CPU =====" >> "$LOG_FILE"
powershell.exe -Command "Get-CimInstance Win32_Processor | Select-Object -ExpandProperty Name" >> "$LOG_FILE"

echo "" >> "$LOG_FILE"
echo "===== RAM =====" >> "$LOG_FILE"
powershell.exe -Command "Get-CimInstance Win32_PhysicalMemory | Select-Object -ExpandProperty Capacity" >> "$LOG_FILE"

echo "" >> "$LOG_FILE"
echo "===== ANAKART =====" >> "$LOG_FILE"
powershell.exe -Command "Get-CimInstance Win32_BaseBoard | Format-Table Manufacturer,Product -HideTableHeaders" >> "$LOG_FILE"

echo "" >> "$LOG_FILE"
echo "===== UUID =====" >> "$LOG_FILE"
powershell.exe -Command "Get-CimInstance Win32_ComputerSystemProduct | Select-Object -ExpandProperty UUID" >> "$LOG_FILE"

echo "" >> "$LOG_FILE"
echo "===== DISK =====" >> "$LOG_FILE"
powershell.exe -Command "Get-CimInstance Win32_DiskDrive | Format-Table Model,Size -HideTableHeaders" >> "$LOG_FILE"

echo "" >> "$LOG_FILE"
echo "===== MAC =====" >> "$LOG_FILE"
getmac >> "$LOG_FILE" 2>&1

echo ""
read -sp "Parola Giriniz (MYO+202): " PAROLA
echo ""

gpg --batch --yes --passphrase "$PAROLA" --symmetric --cipher-algo AES256 "$LOG_FILE"

if [ $? -eq 0 ]; then
rm "$LOG_FILE"
echo "Sifreleme basarili."
echo "report.log.gpg olusturuldu."
else
echo "Sifreleme hatasi."
fi

