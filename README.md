# Linux Server Load Monitoring and Email Alert Automation

## Project Overview

I built this project to monitor CPU usage on a Linux server and send an automatic email alert whenever CPU utilization goes above 80%. It’s a simple but practical monitoring setup that uses Bash scripting, cron jobs, and Exim4 with Gmail SMTP relay.

---------

## Technologies Used

- Ubuntu 22.04
- Bash Shell Scripting
- Cron Jobs
- Exim4 Mail Server
- Gmail SMTP Smarthost Relay
- Linux Monitoring Tools
- Mailutils

--------

## What This Project Does

- Monitors CPU usage in real time
- Sends email alerts automatically during high CPU usage
- Runs checks every minute using cron
- Stores alert logs for troubleshooting and tracking
- Uses stress testing to simulate high CPU load
- Integrates Gmail SMTP with Exim4 for notifications

-------

## Project folder Structure

~/Project_server_cpu_monitor

├── docs
│   ├── installation.md
│   ├── mail-Exim4-smarthost-setup.md
│   ├── project-architecture.md
│   └── troubleshooting.md
├── logs
│   └── cpu_alert.log
├── README.md
├── screenshots
│   ├── cpu-alert-log.png
│   ├── cron-config.png
│   ├── Email-alert-received.png
│   ├── exim-status.png
│   ├── mail-success-log.png
│   ├── script-execution.png
│   └── stress.png
└── scripts
    └── cpu_monitor.sh


-------------

 WORKFLOW

Linux Server
↓
Cron Job
↓
CPU Monitoring Script
↓
CPU Threshold Check
↓
Email Alert Trigger
↓
Exim4 Gmail Relay
↓
Email Notification Sent  

----------
Key Concepts Demonstrated 

Linux Administration
Shell Scripting
Monitoring Automation
Cron Scheduling
SMTP Mail Configuration
Exim4 Smarthost Configuration
Logging and Troubleshooting

----------
Verification Commands 

Check cpu
  top
check mail logs
  sudo tail -f /var/log/Exim4/mainlogs 
check cron logs
 grep CRON /var/log/syslog  
 

--------------- 
