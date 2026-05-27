# Installation Guide

## Step 1 — Install Required Packages

sudo apt update
sudo apt install mailutils bc stress -y
sudo apt install stress -y  

## step 2 - Verify installaed packages 
   which mailutils
   which bc
   stress --version 
## step 3 - Create project folder structure
   mkdir -p Project_server_cpu_monitor/{scripts,logs,docs,screenshots}
## step 4 - Create cpu monitoring script 
   vim scripts/cpu_monitor.sh

   chmod +x scripts/cpu_monitor.sh 
   ls -ll scripts/cpu_monitor.sh   # verify permission
## step-5 Create cron job 
   crontab -e 
   */1 * * * * /home/subin/Project_server_cpu_monitor/scripts/cpu_monitor.sh
   crontab -l #verify cronjob
## step 6 - Stress test
   stress --cpu 4 --timeout 60 
   cat logs/cpu_alert.log    # verify logs 


 
