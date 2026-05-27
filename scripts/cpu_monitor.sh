#!/bin/bash 

THRESHOLD=80
Hostname=$(hostname)
EMAIL="subin.sasi@akumenbyq.com Manoop.M@akumenbyq.com"
LOGFILE="/home/subin/Project_server_cpu_monitor/logs/cpu_alert.log"
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100-$8}')
CPU_INT=$(printf "%.0f" "$CPU_USAGE")
DATE=$(date)
if [ "$CPU_INT"  -ge "$THRESHOLD" ] 
then 
echo " $DATE : CPU usage reached ${CPU_INT} %" >>$LOGFILE 
echo " Server Alert
       HOSTNAME= ${Hostname} 
       Time= $DATE
       Usage= ${CPU_INT}%
       Please check the system immediately." | mail -s "Server Alert  cpu usage is above 80% " $EMAIL
fi


