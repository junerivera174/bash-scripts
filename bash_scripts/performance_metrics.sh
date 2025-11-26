#!/bin/bash 

# this script will collect system metrics 

# store information in log file 

log_file="/var/log/system_metrics_$(date +'%Y-%m-%d')"

# create log file if it does not exist 

if [[ ! -f "$log_file" ]]; then 
   	echo "timestamp,cpu_usage(%),memory_usage(%),free_disk_space(GB)" >> $log_file 
fi 

# current timestamp 

timestamp=$(date +'%Y-%m-%d %H:%M:%S') 

# cpu_usage (100 - %idle) 

cpu_usage=$(iostat -c 1 2 | awk 'NR==9 {print 100 - $6}')

# memory_usage (% used) 

memory_usage=$(free | awk '/Mem/ {print $3/$2 * 100}') 

# free_disk_space (root partition) 

free_disk_space=$(df -h / | awk 'NR==2 {print $4}') 

# add variables to single line in log file 

echo "$timestamp,$cpu_usage,$memory_usage,$free_disk_space" >> $log_file 
