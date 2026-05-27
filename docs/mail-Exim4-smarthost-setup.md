# Exim4 Gmail Smarthost Configuration

## Installation and configuration of Exim4
   sudo apt install exim4 

   sudo dpkg-reconfigure exim4-config 
      ## select "mail sent by smarthost " 

   sudo update-exim4.conf   # update the actual config file that Exim4 will use

   sudo systemctl restart exim4  # After config estart the exim4

   sudo service exim4 start      # Start the exim4 daemon
## Enabling TLS 
   sudo /usr/share/doc/exim4-base/examples/exim-gencert 
     # 'server anme' - must qualify FQDN  
## Configure Exim4 for TLS
    nano /etc/exim4/conf.d/main/03_exim4-config_tlsoptions 
     # add following in above file "MAIN_TLS_ENABLE = yes"  
## Configure Authentication 
    sudo nano /etc/exim4/passwd.client 
       #add following "smtp.gmail.com:mail address:APP_PASSWORD" 
## Secure password file 
    sudo chmod 640 /etc/exim4/passwd.client
    sudo chown root:Debian-exim /etc/exim4/passwd.client  
## Apply Configuration 
    sudo update-exim4.conf
    sudo systemctl restart exim4  
## Test mail 
    echo "Mail Test" | mail -s "Test" mymail@gmail.com 
## Verify logs
    sudo tail -f /var/log/exim4/mainlog 
