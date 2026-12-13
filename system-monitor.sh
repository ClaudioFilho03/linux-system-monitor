#!/bin/bash

echo "========================================="
echo  "INFORMACOES SYSTEM MONITOR"
echo "========================================"

echo ""
echo "INFORMACOES DE MEMORIA RAM"

free -h




echo ""

RAM_USO=$(free | awk 'NR==2 {printf "%.0f", $3/$2 * 100}')

echo "Uso de memoria RAM: $RAM_USO%"

if [ "$RAM_USO" -ge 90 ]; then
    RAM_STATUS="CRITICO"
    echo "ALERTA CRITICO: RAM acima de 90%"

elif [ "$RAM_USO" -ge 80 ]; then
   RAM_STATUS="ATENCAO" 
   echo "ATENCAO: RAM acima de 80%"

else
    RAM_STATUS="NORMAL"
    echo "STATUS: Memoria RAM normal"

fi



echo ""
echo "INFORMACOES DE ARMAZENAMENTO"


df -h


DISCO_USO=$(df -P / | awk 'NR==2 {gsub(/%/, "", $5); print $5}')

echo ""
echo "USO DE ARMAZENAMENTO: $DISCO_USO%"

if [ "$DISCO_USO" -ge 90 ]; then
    DISCO_STATUS="CRITICO"
    echo "ALERTA CRITICO: Disco acima de 90%"

elif [ "$DISCO_USO" -ge 80 ]; then
    DISCO_STATUS="ATENCAO"
    echo "ATENCAO: Disco acima de 80%"

else
    DISCO_STATUS="NORMAL"
    echo "STATUS: Armazenamento normal"
fi


echo ""
echo "INFORMACOES DE DISPONIBILIDADE"

echo "Tempo de atividade:"

 uptime -p

echo ""
echo "Carga media do sistema:"

 uptime | awk -F'load average:' '{print $2}'



echo ""
echo "INFORMACOES DE PROCESSOS E CPU"

echo ""
echo "USO DE CPU:"

CPU_USO=$(LC_ALL=C top -bn2 | grep -i "cpu(s)" | tail -n1 | LC_ALL=C awk '{printf "%.0f", 100 - $8}')

echo "CPU utilizada: $CPU_USO%"

if [ "$CPU_USO" -ge 90 ]; then
    CPU_STATUS="CRITICO"
    echo "STATUS: CRITICO"

elif [ "$CPU_USO" -ge 80 ]; then
    CPU_STATUS="ATENCAO"
    echo "STATUS: ATENCAO"

else
    CPU_STATUS="NORMAL"
    echo "STATUS: NORMAL"
fi

top -b -n 1 | head -n 15


echo ""
echo "REGISTRANDO INFORMACOES EM LOG..."

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="$SCRIPT_DIR/logs"

mkdir -p "$LOG_DIR"

LOG_FILE="$LOG_DIR/system-monitor.log"

ALERT_FILE="$LOG_DIR/alerts.log"

{
    echo "==========================================="
    echo "DATA: $(date)"
    echo "==========================================="

    echo ""
    echo "MEMORIA RAM:"
    echo "Uso: ${RAM_USO}%"
    echo "STATUS: $RAM_STATUS"
    free -h

    echo ""
    echo "ARMAZENAMENTO:"
    echo "Uso: ${DISCO_USO}%"
    echo "STATUS: $DISCO_STATUS"
    df -h /

    echo ""
    echo "CPU:"
    echo "Uso: ${CPU_USO}%"
    echo "STATUS: $CPU_STATUS"

    echo ""
    echo "DISPONIBILIDADE:"
    uptime

    echo ""
    echo "PROCESSOS:"
    top -b -n 1 | head -n 12

    echo ""
} >> "$LOG_FILE"


{
    echo "==========================================="
    echo "DATA: $(date)"
    echo "==========================================="

    if [ "$RAM_STATUS" != "NORMAL" ]; then
        echo "RAM: $RAM_STATUS - Uso: ${RAM_USO}%"
    fi

    if [ "$DISCO_STATUS" != "NORMAL" ]; then
        echo "DISCO: $DISCO_STATUS - Uso: ${DISCO_USO}%"
    fi

    if [ "$CPU_STATUS" != "NORMAL" ]; then
        echo "CPU: $CPU_STATUS - Uso: ${CPU_USO}%"
    fi

} >> "$ALERT_FILE"




echo "LOG SALVO COM SUCESSO!"
