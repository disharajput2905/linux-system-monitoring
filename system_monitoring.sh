#!/bin/bash

# LINUX SYSTEM MONITORING SCRIPT PROJECT
#---------------------------------------

# SET THRESHOLD
#---------------------------------------
CPU_th=80
RAM_th=85
DISK_th=80

logfile="system_monitoring.log"

# FUNCTION: LOGFILE TIMESTAMP
#---------------------------------------
log() {
     echo "$(date '+%Y-%M-%d %H:%M:%S') - $1 "  >> "$logfile"
}

#FUNCTION : CPU CHECK
#----------------------------------------
cpu_check() {

     cpu=$(vmstat 1 2 | tail -1 | awk '{print int(100-$15)}')

     echo "CPU usage: $cpu%"

     if [ "$cpu" -gt "$CPU_th" ]; then
          echo  "WARNING! High CPU Usage"
          log "CPU ALERT!:$cpu%"
    else
          echo "CPU usage Normal"
          log "CPU usage normal:$cpu%"
    fi
}

# FUNCTION : RAM CHECK
#-----------------------------------------
ram_check() {

      ram=$(free | awk '/Mem:/ {print int($3/$2*100)'})

     echo "RAM usage: $ram%"

    if [ "$ram" -gt "$RAM_th" ]; then
         echo "WARNING! High RAM Usage"
        log "RAM ALERT!:$ram%"
   else
        echo "RAM Usage Normal"
        log "RAM usage normal: $ram%"
   fi

}

#FUNCTION : DISK CHECK
#---------------------------------------
disk_check() {

            disk=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')

            echo "DISK usage: $disk%"

           if [ "$disk" -gt "$DISK_th" ]; then
                echo "WARNING!:High DISK Usage"
                log "DISK ALERT!:$disk%"
           else
                echo "DISK usage Normal"
                log "DISK usage normal: $disk%"
           fi

}

#FUNCTION : SERVICE CHECK
#--------------------------------------------
nginx_check() {

               nginx=$(systemctl is-active nginx)

               if [ "$nginx" = "active" ]; then
                    echo "Nginx is: running"
                    log "Nginx is: running"
              else
                    echo "WARNING! Nginx is down "
                    log "WARNING! Nginx is down"
              fi

}

# MAIN EXECUTION
#------------------------------------------
echo "======================================================"
echo "================ SYSTEM MONITORING ==================="
echo "======================================================"

log "MONITORING STARTED"

cpu_check
ram_check
disk_check
nginx_check

log "MONITORING COMPLETED"

echo "======================================================"
echo "============= MONITORING COMPLETED ==================="
echo "======================================================"

        
        log "RAM usage normal: $ram%"
